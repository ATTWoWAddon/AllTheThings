# mypy: ignore-errors
"""Offline tests for the real Python generator output boundaries.

Run from the repository root with Python 3.11 or newer:
    python -m pip install -r .contrib/generator-tests/requirements.txt
    python -m unittest discover -s .contrib/generator-tests -p test_python_generators.py -v

Network entry points are blocked. Each generator writes only temporary fixtures.
The Harvester's manual driver is commented out in source. If re-enabled, the
loader omits only that exact top-level call when loading its functions.
"""

import ast
import asyncio
import importlib.util
import os
import shutil
import subprocess
import sys
import tempfile
import types
import unittest
from contextlib import contextmanager, redirect_stdout
from io import BytesIO, StringIO
from pathlib import Path
from unittest.mock import AsyncMock, patch

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
HARVESTERS = ROOT / ".contrib/Harvesters/Database Harvester"
LOCALIZATION = ROOT / ".contrib/.tools/Localization/object_localization.py"
EXPLORATION = ROOT / ".contrib/Harvesters/Exploration Mapping/ExplorationMapping.py"
CONDUITS = ROOT / ".contrib/.db/standard/00 - Item DB/Conduits"
sys.path.insert(0, str(HARVESTERS))


def load_generator(name, path, skip_driver=None):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    if skip_driver is None:
        spec.loader.exec_module(module)
    else:
        tree = ast.parse(path.read_text(encoding="utf-8-sig"), filename=str(path))
        drivers = [
            node
            for node in tree.body
            if isinstance(node, ast.Expr)
            and isinstance(node.value, ast.Call)
            and isinstance(node.value.func, ast.Name)
            and node.value.func.id == skip_driver
        ]
        if len(drivers) > 1:
            raise AssertionError("Expected at most one harvester driver invocation")
        if drivers:
            tree.body = [node for node in tree.body if node not in drivers]
        exec(compile(tree, str(path), "exec"), module.__dict__)
    return module


output = load_generator("TextOutput", HARVESTERS / "TextOutput.py")
localization = load_generator("fixture_localization", LOCALIZATION)
reagents = load_generator("fixture_reagents", HARVESTERS / "ReagentsDB.py")
harvester = load_generator(
    "fixture_harvester", HARVESTERS / "Harvester.py", "create_missing_files"
)
quests = sys.modules["QuestNames"]
exploration = load_generator("fixture_exploration", EXPLORATION)


@contextmanager
def working_directory(path):
    previous = Path.cwd()
    os.chdir(path)
    try:
        yield
    finally:
        os.chdir(previous)


class GeneratorTestCase(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.directory = Path(temporary.name)
        for target in (
            "requests.get",
            "aiohttp.ClientSession.get",
            "urllib.request.urlopen",
        ):
            blocker = patch(
                target,
                side_effect=AssertionError("Network is disabled in generator fixtures"),
            )
            blocker.start()
            self.addCleanup(blocker.stop)
        silence = redirect_stdout(StringIO())
        silence.__enter__()
        self.addCleanup(silence.__exit__, None, None, None)

    def assert_stable(self, run, expected):
        """Compare independent byte literals and detect same-content rewrites on retry."""
        for path in expected:
            self.assertTrue(path.resolve().is_relative_to(self.directory.resolve()), str(path))
        run()
        timestamps = {}
        for path, data in expected.items():
            self.assertEqual(path.read_bytes(), data, str(path))
            # A fixed old time works even on file systems with coarse timestamps.
            os.utime(path, (946684800, 946684800))
            timestamps[path] = path.stat().st_mtime_ns
        files = set(self.directory.rglob("*"))
        run()
        self.assertEqual(set(self.directory.rglob("*")), files)
        for path, data in expected.items():
            self.assertEqual(path.read_bytes(), data, str(path))
            self.assertEqual(path.stat().st_mtime_ns, timestamps[path], str(path))

    def assert_canonical(self, path, expected=None):
        contents = path.read_bytes()
        self.assertFalse(contents.startswith(b"\xef\xbb\xbf"))
        self.assertNotIn(b"\r", contents)
        contents.decode("utf-8", errors="strict")
        if contents:
            self.assertTrue(contents.endswith(b"\n"))
        if expected is not None:
            self.assertEqual(contents, expected.encode("utf-8"))
        return contents

    def assert_native_crlf(self, path, expected=None, expect_bom=True):
        contents = path.read_bytes()
        bom = b"\xef\xbb\xbf"
        has_bom = contents.startswith(bom)
        self.assertEqual(has_bom, expect_bom)
        payload = contents[len(bom) :] if has_bom else contents
        self.assertNotIn(b"\n", payload.replace(b"\r\n", b""))
        self.assertNotIn(b"\r", payload.replace(b"\r\n", b""))
        payload.decode("utf-8", errors="strict")
        if expected is not None:
            expected_bytes = (bom if expect_bom else b"") + expected.encode("utf-8")
            self.assertEqual(contents, expected_bytes)
        return contents


class LoaderTests(GeneratorTestCase):
    def test_loader_keeps_module_body_when_manual_driver_is_absent(self):
        source = self.directory / "driver.py"
        source.write_text("marker = ['ran']\n", encoding="utf-8")
        loaded = load_generator("fixture_driver_absent", source, "create_missing_files")
        self.assertEqual(loaded.marker, ["ran"])

    def test_loader_omits_only_one_known_top_level_driver_call(self):
        source = self.directory / "driver.py"
        source.write_text(
            "marker = ['before']\n"
            "def create_missing_files(flavor):\n"
            "    marker.append(flavor)\n"
            "create_missing_files('networked')\n"
            "marker.append('after')\n",
            encoding="utf-8",
        )
        loaded = load_generator("fixture_driver_present", source, "create_missing_files")
        self.assertEqual(loaded.marker, ["before", "after"])


class TextOutputTests(GeneratorTestCase):
    def test_boundary_cases_preserve_content_and_empty_files(self):
        cases = (
            ("", ""),
            (" \t\r\n\r\n", " \t\n\n"),
            ("name  ", "name  \n"),
            (
                "繁體\r\n\r\nvalue \t\r\n   \r\n\r\n",
                "繁體\n\nvalue \t\n   \n\n",
            ),
            ("first\rsecond\nthird\r\n", "first\nsecond\nthird\n"),
        )
        path = self.directory / "output.txt"
        for incoming, expected in cases:
            with self.subTest(incoming=incoming):
                with output.text_output(path) as file:
                    file.write(incoming)
                self.assert_canonical(path, expected)
                before = path.read_bytes()
                with output.text_output(
                    path, "r+", preserve_existing_format=True
                ) as file:
                    file.read()
                self.assertEqual(path.read_bytes(), before)

    def test_update_preserves_seek_truncate_and_existing_text(self):
        path = self.directory / "raw.txt"
        path.write_bytes(b"\xef\xbb\xbffirst\r\nold tail\r\n\r\n")
        with output.text_output(path, "r+", preserve_existing_format=True) as file:
            self.assertEqual(file.readline(), "first\n")
            file.write("new  \n")
            file.truncate()
        self.assert_native_crlf(path, "first\r\nnew  \r\n")
        with output.text_output(path, "r+", preserve_existing_format=True) as file:
            self.assertEqual(file.readlines(), ["first\n", "new  \n"])
            file.write("Étoile\r\n")
        self.assert_native_crlf(path, "first\r\nnew  \r\nÉtoile\r\n")

    def test_append_preserves_mixed_bom_prefix_and_appends_in_profile(self):
        path = self.directory / "names.txt"
        original = b"\xef\xbb\xbf" + "1\tfirst  \r\n2\tsecond\n".encode("utf-8")
        path.write_bytes(original)
        with output.text_output(
            path, "a", preserve_existing_format=True
        ) as file:
            file.write("3\tthird\n")
        expected = original + b"3\tthird\r\n"
        self.assertEqual(path.read_bytes(), expected)
        path.read_bytes()[3:].decode("utf-8", errors="strict")

    def test_empty_append_and_noop_update_keep_bytes_and_mtime(self):
        path = self.directory / "mixed.txt"
        original = b"\xef\xbb\xbf" + "1\tfirst  \r\n2\tsecond\n".encode("utf-8")
        path.write_bytes(original)
        timestamp = 1_600_000_000_000_000_000
        os.utime(path, ns=(timestamp, timestamp))
        with output.text_output(path, "a", preserve_existing_format=True):
            pass
        self.assertEqual(path.read_bytes(), original)
        self.assertEqual(path.stat().st_mtime_ns, timestamp)

        with output.text_output(path, "r+", preserve_existing_format=True) as file:
            self.assertEqual(file.read(), "1\tfirst  \n2\tsecond\n")
        self.assertEqual(path.read_bytes(), original)
        self.assertEqual(path.stat().st_mtime_ns, timestamp)

    def test_append_when_path_was_missing(self):
        """An empty append does nothing. A competing writer keeps its bytes."""
        path = self.directory / "new.txt"
        with output.text_output(path, "a", preserve_existing_format=True):
            pass
        self.assertFalse(path.exists())

        with output.text_output(path, "a", preserve_existing_format=True) as file:
            path.write_bytes(b"first writer\n")
            file.write("second writer")
        self.assertEqual(path.read_bytes(), b"first writer\nsecond writer\n")

    def test_append_preserves_bom_state_and_uniform_eol(self):
        plain_path = self.directory / "plain.txt"
        plain_path.write_bytes("existing\r\n".encode("utf-8"))
        with output.text_output(
            plain_path, "a", preserve_existing_format=True
        ) as file:
            file.write("next\n")
        self.assert_native_crlf(
            plain_path, "existing\r\nnext\r\n", expect_bom=False
        )

        new_path = self.directory / "new.txt"
        with output.text_output(
            new_path, "a", preserve_existing_format=True
        ) as file:
            file.write("created")
        self.assert_canonical(new_path, "created\n")


class LocalizationTests(GeneratorTestCase):
    """Convert BOM/CRLF inputs to UTF-8/LF while retaining localized text."""

    def fixture(self, entries):
        path = self.directory / "ObjectDB.lua"
        path.write_bytes(
            (
                "\ufeff-- Header with intentional spaces  \r\n\r\n"
                "local ObjectNames = {\r\n" + entries + "}\t \r\n\r\n \t\r\n"
            ).encode("utf-8")
        )
        return path

    def test_sort_and_get_objects_info_preserve_localized_values(self):
        path = self.fixture('\t[20] = "Étoile  ",\t-- keep  \r\n\t[10] = "繁體中文",\r\n')
        info = asyncio.run(localization.get_objects_info(None, path))
        self.assertEqual(
            [(item.id, item.name) for item in info.objects],
            [(10, "繁體中文"), (20, "Étoile  ")],
        )
        before = self.assert_canonical(
            path,
            (
                "-- Header with intentional spaces  \n\nlocal ObjectNames = {\n"
                '\t[10] = "繁體中文",\n\t[20] = "Étoile  ",\t-- keep  \n'
                "}\t \n\n \t\n"
            ),
        )
        asyncio.run(localization.get_objects_info(None, path))
        self.assertEqual(path.read_bytes(), before)

    def test_localize_objects_updates_todo_and_is_stable(self):
        path = self.fixture('\t--TODO: [10] = "Original",\t-- Original\r\n')
        names = AsyncMock(return_value={3: ("本地化  ", localization.GameFlavor.CLASSIC)})
        with patch.object(localization, "get_localized_names", names):
            original = asyncio.run(
                localization.localize_objects(
                    None, path, localization.LangCode.CHINESE, {10: "Original"}
                )
            )
        self.assertEqual(original, {10: "Original"})
        before = self.assert_canonical(path)
        text = before.decode("utf-8", errors="strict")
        self.assertIn('"本地化  "', text)
        self.assertIn(
            "--TODO: This was taken from classic Wowhead", text
        )
        with patch.object(
            localization, "get_localized_names", AsyncMock(return_value={})
        ):
            asyncio.run(
                localization.localize_objects(
                    None, path, localization.LangCode.CHINESE, original
                )
            )
        self.assertEqual(path.read_bytes(), before)

    def test_get_objects_info_fills_empty_name_at_canonical_boundary(self):
        path = self.fixture('\t[10] = "",\r\n')
        with patch.object(
            localization,
            "get_localized_obj_name_flavor",
            AsyncMock(return_value="Étoile  "),
        ):
            info = asyncio.run(localization.get_objects_info(None, path))
        self.assertEqual(info.objects[0].name, "Étoile  ")
        self.assert_canonical(path)
        self.assertIn('"Étoile  "', path.read_text(encoding="utf-8"))

    def test_sync_objects_inserts_and_deletes_without_changing_existing_name(self):
        path = self.fixture('\t[10] = "現有  ",\r\n\t[20] = "Old",\r\n')
        desired = [
            localization.Object(10, "Existing", ""),
            localization.Object(15, "New", ""),
        ]
        with patch.object(
            localization,
            "get_localized_obj_name",
            AsyncMock(return_value=("新增  ", localization.GameFlavor.RETAIL)),
        ):
            asyncio.run(
                localization.sync_objects(
                    None, desired, path, localization.LangCode.CHINESE
                )
            )
        before = self.assert_canonical(path)
        text = before.decode("utf-8", errors="strict")
        self.assertIn('"現有  "', text)
        self.assertIn('[15] = "新增  "', text)
        self.assertNotIn("[20]", text)
        asyncio.run(
            localization.sync_objects(
                None, desired, path, localization.LangCode.CHINESE
            )
        )
        self.assertEqual(path.read_bytes(), before)

    def test_empty_localization_boundary_stays_empty(self):
        # A missing file means someone deleted it during a lookup. Start from an
        # existing empty input so this case only exercises the newline policy.
        path = self.directory / "empty.lua"
        path.write_bytes(b"")
        source, lines = localization._read_lines(path)
        localization._write_lines(path, source, lines)
        self.assertEqual(path.read_bytes(), b"")


class ReagentTests(GeneratorTestCase):
    """Check the reagent generator's CSV input and Lua comment boundaries."""

    def test_wago_response_keeps_csv_field_boundaries(self):
        """The streamed reagent CSV accepts a BOM and preserves an embedded CRLF."""
        source = b'\xef\xbb\xbfID,Description\r\n7,"two  \r\nlines"\r\n'
        with patch("urllib.request.urlopen", return_value=BytesIO(source)):
            self.assertEqual(
                list(reagents.table("SpellEffect", "12.1.0.68412")),
                [{"ID": "7", "Description": "two  \r\nlines"}],
            )

    def test_reagent_export_keeps_multiline_names_on_one_comment_line(self):
        """Generate a small Retail table twice using only synthetic local sources."""
        wago = self.directory / ".contrib/.db/standard/.config/.wago/12 - Midnight"
        compiled = self.directory / "db/Standard/Categories/Recipes.lua"
        output = self.directory / ".contrib/.db/standard/00 - DB/ReagentsDB.Retail.lua"
        for folder in (wago, compiled.parent, output.parent):
            folder.mkdir(parents=True)
        compiled.write_bytes(b"r(9)\r\n")
        # Only the SpellEffect filename supplies the build for the table requests.
        (wago / "SpellEffect.12.1.0.68412.csv").write_bytes(b"ID\r\n")
        effects = wago / "ItemEffect.12.1.0.68412.csv"
        csv_bytes = b"\xef\xbb\xbfID,SpellID,TriggerType,ParentItemID\r\n1,17,0,6\r\n"
        effects.write_bytes(csv_bytes)
        # Wago supplies eight pairs. Only the first slot contributes to recipe 9.
        row = {"SpellID": "9"}
        for i in range(8):
            row[f"Reagent_{i}"] = "7" if i == 0 else "0"
            row[f"ReagentCount_{i}"] = "2" if i == 0 else "0"
        tables = {
            "ItemSparse": [{"ID": "7", "Display_lang": "Étoile\r\n星  "}],
            "SpellEffect": [{"Effect": "24", "EffectItemType": "8", "SpellID": "9"}],
            "SpellReagents": [row],
        }
        expected = (
            "-- #if NOT ANYCLASSIC\n"
            "-- WARNING: THIS DOCUMENT IS DYNAMICALLY GENERATED. DO NOT MANUALLY UPDATE!\n"
            "-- (see .contrib/Harvesters/Database Harvester/ReagentsDB.py)\n"
            "-- [reagentItemID] = { [recipeID] = { craftedItemID, reagentCount } }\n"
            "ExportDB._Compressed.ReagentsDB = true\nExportDB.ReagentsDB = {\n"
            "\t[7] = {\t-- Étoile 星\n\t\t[9] = { 8, 2 },\t-- ?\n\t},\n}\n-- #endif\n"
        ).encode("utf-8")
        with (
            patch.object(reagents, "ROOT", str(self.directory)),
            patch.object(reagents, "table", side_effect=lambda name, build: tables.get(name, [])),
        ):
            self.assert_stable(
                lambda: reagents.build_flavour("Retail"), {effects: csv_bytes, output: expected}
            )

    def test_only_generated_comment_ends_are_trimmed(self):
        names = {1: "Étoile  brillante\t ", 246604: "Deactivated Atomic Recalibrator "}
        original = names.copy()
        lines = []
        reagents.write_db(
            lines, "ReagentsDB", {1: {1260349: (246604, 16), 2: (3, 1)}}, names
        )
        self.assertEqual(
            lines,
            [
                "ExportDB._Compressed.ReagentsDB = true",
                "ExportDB.ReagentsDB = {",
                "\t[1] = {\t-- Étoile  brillante",
                "\t\t[2] = { 3, 1 },\t-- ?",
                "\t\t[1260349] = { 246604, 16 },\t-- Deactivated Atomic Recalibrator",
                "\t},",
                "}",
            ],
        )
        self.assertEqual(names, original)


class HarvesterTests(GeneratorTestCase):
    def legacy_functions(self):
        """Load the legacy entry points with their normal Harvester dependencies."""
        namespace = harvester.__dict__.copy()
        source = HARVESTERS / "Deprecated Functions.py"
        exec(compile(source.read_bytes(), str(source), "exec"), namespace)
        return namespace

    def test_raw_update_preserves_mixed_newlines(self):
        """The real r+ caller must leave the old bytes intact on append and retry."""
        legacy = self.legacy_functions()
        legacy["get_thing_data"] = lambda thing, build: ["456@@@New\n"]
        with working_directory(self.directory):
            Path("Builds").mkdir()
            Path("Builds/Achievements.txt").write_bytes(b"1.0.0.2\r\n")
            Path("Raw").mkdir()
            raw = Path("Raw/Achievements.txt")
            original = b"\xef\xbb\xbf1.0.0.1\r\n123@@@Old\n"
            raw.write_bytes(original)
            for _ in range(2):
                legacy["create_raw_file"](harvester.Achievements)
                self.assertEqual(raw.read_bytes(), original + b"1.0.0.2\r\n456@@@New\r\n")

    def test_legacy_append_separates_unterminated_records(self):
        """Fix both append boundaries without replacing the historical BOM or CRLF."""
        legacy = self.legacy_functions()
        legacy["get_thing_data"] = lambda thing, build: ["123@@@Old  \n", "456@@@New\n"]
        with working_directory(self.directory):
            builds = Path("Builds/Achievements.txt")
            raw = Path("Raw/Achievements.txt")
            builds.parent.mkdir()
            raw.parent.mkdir()
            builds.write_bytes(b"\xef\xbb\xbf1.0.0.2")
            raw.write_bytes(b"\xef\xbb\xbf1.0.0.1\r\n123@@@Old  ")
            self.assert_stable(
                lambda: legacy["create_raw_file"](harvester.Achievements),
                {
                    builds: b"\xef\xbb\xbf1.0.0.2",
                    raw: b"\xef\xbb\xbf1.0.0.1\r\n123@@@Old  \r\n1.0.0.2\r\n456@@@New\r\n",
                },
            )

    def test_legacy_reports_do_not_copy_raw_bom(self):
        """The BOM must not be part of the first build or either generated report."""
        legacy = self.legacy_functions()
        legacy["DATAS_FOLDER"] = self.directory
        with working_directory(self.directory), patch.object(
            harvester, "DEBUGGING_FOLDER", self.directory
        ):
            for folder in ("Raw", "Named", "Exclusion", "00 - Missing DB"):
                Path(folder).mkdir()
            raw = Path("Raw/Achievements.txt")
            raw.write_bytes(b"\xef\xbb\xbf1.0.0.1\r\n123@@@Name\r\n")
            # An empty debug database and no exclusions keep ID 123 in both reports.
            Path("achID_DebugDB.json").write_bytes(b"{}\n")
            Path("Exclusion/Achievements.txt").write_bytes(b"")
            self.assertEqual(harvester.extract_nth_column(raw, 0), ["1.0.0.1\n", "123\n"])
            legacy["create_named_file"](harvester.Achievements)
            legacy["create_missing_file"](harvester.Achievements)
            self.assert_canonical(Path("Named/Achievements.txt"), "1.0.0.1\n123@@@Name\n")
            self.assert_canonical(
                Path("00 - Missing DB/MissingAchievements.txt"), "1.0.0.1\n123\n"
            )

    def test_named_keeps_first_id_order_and_alternate_label_spacing(self):
        """The deprecated Named export joins newer names first without editing Raw."""
        legacy = self.legacy_functions()
        with working_directory(self.directory):
            raw = Path("Raw/Achievements.txt")
            named = Path("Named/Achievements.txt")
            raw.parent.mkdir()
            named.parent.mkdir()
            source = "\ufeff1.0.0.1\r\n7@@@  Étoile  \n8@@@--\r\n1.0.0.2\n7@@@光@@@月  \t".encode("utf-8")
            raw.write_bytes(source)
            expected = "1.0.0.1\n7@@@光@@@月  \t \\\\   Étoile\n8@@@\n1.0.0.2\n".encode("utf-8")
            self.assert_stable(
                lambda: legacy["create_named_file"](harvester.Achievements),
                {raw: source, named: expected},
            )

    def test_report_has_final_newline_and_repeat_is_byte_identical(self):
        path = self.directory / "MissingAchievements.txt"
        data = {"12.0.1.12345": [{"id": "123", "name": "中文"}]}
        for _ in range(2):
            harvester.write_missing_file(
                "Achievements",
                data,
                harvester.Achievements,
                {"123"},
                [],
                [],
                ["123"],
                path,
                "Achievements.lua",
            )
            actual = self.assert_canonical(
                path,
                "12.0.1.12345\n123@@@中文\n\n\nNothing is Missing in Achievements.lua! Good Work!\n",
            )
            if _ == 0:
                before = actual
            else:
                self.assertEqual(actual, before)

    def test_builds_and_recipe_outputs_use_canonical_format(self):
        with working_directory(self.directory):
            builds = Path("Builds.txt")
            builds.write_bytes(b"1.0.0.1\r\n1.0.0.3")
            harvester.add_latest_build("1.0.0.2")
            self.assert_canonical(builds, "1.0.0.1\n1.0.0.2\n1.0.0.3\n")
            recipes = Path("Raw/Recipes.txt")
            recipes.parent.mkdir()
            recipes.write_bytes(b"1.0.0.1\r\n123@@@99\r\n")
            profession = Path("Raw/Professions/Fixture.txt")
            profession.parent.mkdir()
            profession.write_bytes(b"")
            with patch.object(
                harvester, "build_profession_dict", return_value={"Fixture": ["99"]}
            ):
                harvester.sort_raw_file_recipes("Retail")
            self.assert_canonical(profession, "1.0.0.1\n123\n")
            before = profession.read_bytes()
            with patch.object(
                harvester, "build_profession_dict", return_value={"Fixture": ["99"]}
            ):
                harvester.sort_raw_file_recipes("Retail")
            self.assertEqual(profession.read_bytes(), before)

    def test_registered_build_normalizes_legacy_line_endings(self):
        """Retrying a known build must repair the registry without adding a header."""
        with working_directory(self.directory):
            builds = Path("Builds.txt")
            for original in (b"1.0.0.1\r\n1.0.0.2", b"\xef\xbb\xbf1.0.0.1\r1.0.0.2\r"):
                with self.subTest(original=original):
                    builds.write_bytes(original)
                    self.assertEqual(harvester.add_latest_build("1.0.0.2"), [])
                    self.assert_canonical(builds, "1.0.0.1\n1.0.0.2\n")

    def test_registered_build_leaves_canonical_registry_untouched(self):
        """A clean retry preserves historical duplicates and returns only later builds."""
        with working_directory(self.directory):
            builds = Path("Builds.txt")
            original = b"1.0.0.1\n1.0.0.1\n1.0.0.2\n"
            builds.write_bytes(original)
            # A fixed old timestamp exposes even a rewrite within the same clock tick.
            os.utime(builds, (946684800, 946684800))
            before = builds.stat().st_mtime_ns
            self.assertEqual(harvester.add_latest_build("1.0.0.1"), ["1.0.0.2\n"])
            self.assertEqual(builds.read_bytes(), original)
            self.assertEqual(builds.stat().st_mtime_ns, before)

    def test_add_latest_data_migrates_legacy_raw_format_and_is_idempotent(self):
        """Replaying the newest build must keep the older Raw rows and one header."""
        build = "12.0.1.12345"

        class FixtureThing:
            pass

        with working_directory(self.directory):
            # Use the real list so the second run sees an already registered build.
            builds = Path("Builds.txt")
            builds.write_bytes(b"1.0.0.1\r\n")
            raw_path = Path("Raw/FixtureThing.txt")
            raw_path.parent.mkdir(parents=True)
            raw_path.write_bytes(
                b"\xef\xbb\xbf" + b"1.0.0.1\r\n123@@@Existing  \r\n"
            )
            patches = (
                patch.object(harvester, "things_version", return_value=[FixtureThing]),
                patch.object(
                    harvester,
                    "get_thing_data",
                    return_value=["456@@@Étoile  \n"],
                ),
            )
            for mocked in patches:
                mocked.start()
                self.addCleanup(mocked.stop)

            expected = (
                b"1.0.0.1\n123@@@Existing  \n"
                + build.encode("ascii")
                + b"\n456@@@\xc3\x89toile  \n"
            )
            for _ in range(2):
                harvester.add_latest_data(build)
                self.assert_canonical(builds, f"1.0.0.1\n{build}\n")
                self.assertEqual(raw_path.read_bytes(), expected)

    def test_retry_backfills_only_missing_rows_in_a_registered_build(self):
        """A partial harvest can leave a build listed but missing from one Raw file."""
        with working_directory(self.directory), patch.object(
            harvester, "things_version", return_value=[harvester.Items]
        ):
            builds = Path("Builds.txt")
            history = b"1.0.0.1\n1.0.0.2\n1.0.0.3\n"
            builds.write_bytes(history)
            Path("Raw").mkdir()
            raw = Path("Raw/Items.txt")
            earlier = b"1.0.0.1\n100@@@Old\n"
            later = b"1.0.0.3\n300@@@Later\n"
            # Backfilling moves ID 200 to its first build without duplicating it.
            raw.write_bytes(earlier + b"1.0.0.3\n200@@@New\n300@@@Later\n")
            rows = ["100@@@Old\n", "200@@@New\n"]
            with patch.object(harvester, "get_thing_data", return_value=rows):
                harvester.add_latest_data("1.0.0.2")
                self.assertEqual(
                    raw.read_bytes(), earlier + b"1.0.0.2\n200@@@New\n" + later
                )
                self.assertEqual(builds.read_bytes(), history)

                # A retry can discover more items. Only those belong in FastItem.
                rows.append("201@@@Recovered\n")
                harvester.add_latest_data("1.0.0.2")
                self.assertEqual(
                    raw.read_bytes(),
                    earlier + b"1.0.0.2\n200@@@New\n201@@@Recovered\n" + later,
                )
                self.assertEqual(builds.read_bytes(), history)
                self.assert_canonical(Path("FastItem.txt"), "i(201),\t-- Recovered\n")

    def test_quest_name_append_and_report_are_offline_and_stable(self):
        with working_directory(self.directory):
            raw_directory = Path("Raw/QuestNames")
            raw_directory.mkdir(parents=True)
            for expansion in (
                "Retail",
                "CLASSIC",
                "TBC",
                "WOTLK",
                "CATA",
                "MOP",
                "PTR",
                "PTR2",
                "BETA",
            ):
                (raw_directory / f"{expansion}.txt").write_bytes(b"")
            retail = raw_directory / "Retail.txt"
            retail.write_bytes(b"9@@@Existing")
            report = self.directory / "00 - Missing DB/99 - Midnight/MissingQuests.txt"
            report.parent.mkdir(parents=True)
            with patch.object(quests, "STANDARD_FOLDER", self.directory), patch.object(
                quests, "get_available_expansions", return_value={"Retail": ""}
            ), patch.object(quests, "get_name", return_value="新任務  ") as download:
                report.write_bytes(b"12.0.1.12345\r\n123")
                quests.get_quest_names("Retail")
                self.assertEqual(download.call_count, 1)
                before = self.assert_canonical(
                    retail, "9@@@Existing\n123@@@新任務  \n"
                )
                report_before = self.assert_canonical(
                    report, "12.0.1.12345\nq(123),\t-- 新任務\n"
                )
                report.write_bytes(b"12.0.1.12345\r\n123")
                quests.get_quest_names("Retail")
                self.assertEqual(download.call_count, 1)
                self.assertEqual(retail.read_bytes(), before)
                self.assertEqual(report.read_bytes(), report_before)

    def test_deprecated_report_also_gets_final_newline(self):
        namespace = self.legacy_functions()
        fixture_thing = types.SimpleNamespace(
            __name__="Fixture",
            real_collectible=True,
            db_path=Path("Existing.lua"),
            extract_existing_info=lambda line: "123",
        )
        with working_directory(self.directory):
            Path("Existing.lua").write_bytes(b"123\r\n")
            Path("00 - Missing DB").mkdir()
            namespace.update(
                {
                    "DATAS_FOLDER": self.directory,
                    "extract_nth_column": lambda path, n: ["123\n"]
                    if path.parts[0] == "Raw"
                    else [],
                    "get_existing_ids": lambda thing: [],
                    # Legacy reports predate the current nonempty-only build filter.
                    "remove_empty_builds": lambda lines: lines,
                }
            )
            namespace["create_missing_file"](fixture_thing)
            self.assert_canonical(
                Path("00 - Missing DB/MissingFixture.txt"),
                "123\n\n\nNothing is Missing in Existing.lua! Good Work!\n",
            )


class CurrencyRetryTests(GeneratorTestCase):
    """Keep the mixed flavor order from Raw/Currencies.txt in a small offline fixture."""

    def setUp(self):
        """Run build registration and report parsing against a small local registry."""
        super().setUp()
        self.enterContext(working_directory(self.directory))
        self.enterContext(
            patch.object(harvester, "things_version", return_value=[harvester.Currencies])
        )
        Path("Builds.txt").write_bytes(
            b"2.5.5.68575\n3.80.1.68318\n5.5.4.68317\n5.5.4.69155\n12.1.0.68301\n12.1.0.68412\n"
        )
        self.raw = Path("Raw/Currencies.txt")
        self.raw.parent.mkdir()
        # The first two sections are newer than the WotLK section that follows.
        self.original = (
            b"5.5.4.69155\n12.1.0.68301\n3570@@@Wave Multiplier\n2.5.5.68575\n"
            b"3.80.1.68318\n104@@@\n3403@@@Titanic Ember\n3406@@@Titanic Fragment\n"
            b"5.5.4.68317\n12.1.0.68412\n"
        )
        self.raw.write_bytes(self.original)

    def harvest(self, build, rows, expected):
        """Check the exact Raw bytes after both the first harvest and its retry."""
        with patch.object(harvester, "get_thing_data", return_value=rows):
            for _ in range(2):
                harvester.add_latest_data(build)
                self.assertEqual(self.raw.read_bytes(), expected)

    def ids(self, flavor, build):
        """Check the IDs visible to the downstream Missing report."""
        blocks = harvester.create_patch_dict_from_raw(harvester.Currencies, flavor)
        return [entry["id"] for entry in blocks[build]]

    def test_retry_keeps_one_readable_wotlk_section(self):
        """A duplicate header would reset the reader's list of WotLK currencies."""
        build = "3.80.1.68318"
        rows = ["104@@@\n", "3403@@@Titanic Ember\n", "3406@@@Titanic Fragment\n"]
        self.harvest(build, rows, self.original)
        self.assertEqual(self.ids("WotLK", build), ["104", "3403", "3406"])

    def test_recovered_retail_row_stays_in_its_section(self):
        """A missing Retail row belongs before the next physical header, even if older."""
        row = "3570@@@Wave Multiplier\n"
        self.raw.write_bytes(self.original.replace(row.encode(), b""))
        self.harvest("12.1.0.68301", [row], self.original)
        self.assertEqual(self.ids("Retail", "12.1.0.68301"), ["3570"])
        self.assertEqual(self.ids("MoP", "5.5.4.68317"), [])

    def test_backfill_uses_version_order_for_deduplication(self):
        """Move a newer row back, retain an older bare ID and keep alternate names."""
        self.raw.write_bytes(
            b"12.1.0.68301\n200@@@New\n200@@@Renamed\n3.80.1.68318\n2.5.5.68575\n100\n"
        )
        self.harvest(
            "3.80.1.68318",
            ["100\n", "200@@@New\n"],
            b"12.1.0.68301\n200@@@Renamed\n3.80.1.68318\n200@@@New\n2.5.5.68575\n100\n",
        )


class HarvesterIOTests(GeneratorTestCase):
    """Exercise the manual Harvester entry points inside an isolated working tree."""

    def setUp(self):
        """Keep relative Raw, Exclusion and report paths inside this test's directory."""
        super().setUp()
        # The real driver resolves Debugging and .db two directories above its cwd.
        work = self.directory / ".contrib/Harvesters/Database Harvester"
        work.mkdir(parents=True)
        self.enterContext(working_directory(work))

    def test_build_comparison_is_read_only_and_keeps_input_order(self):
        """The optional Wago dropdown is an external list, never a migration target."""
        inputs = {
            Path("dropdown-options.txt"): b"\xef\xbb\xbf1.0.0.4\r\n1.0.0.1\r\n1.0.0.2\r\n\r\n",
            Path("Builds.txt"): b"1.0.0.1\n1.0.0.3",
        }
        for path, data in inputs.items():
            path.write_bytes(data)
        expected = (
            b"Items in dropdown-options.txt but not in Builds.txt:\n1.0.0.4\n1.0.0.2\n"
            b"\nItems in Builds.txt but not in dropdown-options.txt:\n1.0.0.3\n"
        )
        self.assert_stable(
            harvester.check_build_difference, inputs | {Path("comparison_result.txt"): expected}
        )

    def test_csv_to_raw_and_fast_item_preserves_fields(self):
        """Read a quoted CSV with a BOM and keep label spacing in both flavors' caches."""
        for build, folder, label in (
            ("12.1.0.68412", "Raw", "Display_lang"),
            ("1.60.1.69876", "Raw - Forever", "Field_1_60_1_69876_004_lang"),
        ):
            with self.subTest(folder=folder):
                registry = Path("Builds.txt")
                registry.write_bytes(b"")
                raw = Path(folder, "Items.txt")
                raw.parent.mkdir()
                raw.write_bytes(b"\xef\xbb\xbf")
                Path("FastItem.txt").write_bytes(b"previous checklist\r\n")
                # Embedded CRLF in the unused column must not start a new CSV row.
                source = (
                    f'\ufeffID,{label},Other\r\n42,"  Étoile, 星\t ","a\r\nb"\r\n43,,c\r\n'
                ).encode("utf-8")
                with (
                    patch.object(harvester, "things_version", return_value=[harvester.Items]),
                    patch.object(harvester.requests, "get") as download,
                ):
                    download.return_value.content = source
                    self.assert_stable(
                        lambda: harvester.add_latest_data(build),
                        {
                            registry: f"{build}\n".encode("ascii"),
                            raw: f"{build}\n42@@@  Étoile, 星\t \n43@@@\n".encode("utf-8"),
                            Path("FastItem.txt"): "i(42),\t--   Étoile, 星\ni(43),\t--\n".encode("utf-8"),
                        },
                    )
                    self.assertEqual(download.return_value.content, source)
                entries = harvester.create_patch_dict_from_raw(
                    harvester.Items, "Retail" if folder == "Raw" else "Forever"
                )
                self.assertEqual(entries[build], [
                    {"id": "42", "name": "  Étoile, 星\t "},
                    {"id": "43", "name": ""},
                ])

    def test_multiline_name_cannot_inject_a_raw_header(self):
        """A quoted newline in a selected field cannot be encoded as a single Raw row."""
        with patch.object(harvester.requests, "get") as download:
            download.return_value.content = b'ID,Display_lang\r\n42,"name\r\n1.0.0.1"\r\n'
            with self.assertRaisesRegex(ValueError, "Multiline Raw record"):
                harvester.get_thing_data(harvester.Items, "12.1.0.68412")

    def test_currency_retry_changes_only_the_encoding(self):
        """Mixed build order, a bare ID and an empty name must survive conversion."""
        registry = Path("Builds.txt")
        registry.write_bytes(b"\xef\xbb\xbf3.80.1.68318\r\n12.1.0.68301\r\n\r\n")
        raw = Path("Raw/Currencies.txt")
        raw.parent.mkdir()
        raw.write_bytes(
            "\ufeff12.1.0.68301\r\n3570@@@  水晶  \r\n3.80.1.68318\n104@@@\r\n105".encode("utf-8")
        )

        def parse():
            """Read the entries and their assigned builds through both report filters."""
            return [
                harvester.create_patch_dict_from_raw(harvester.Currencies, flavor)
                for flavor in ("Retail", "WotLK")
            ]

        before = parse()
        with (
            patch.object(harvester, "things_version", return_value=[harvester.Currencies]),
            patch.object(harvester, "get_thing_data", return_value=["104@@@\n", "105\n"]),
        ):
            self.assert_stable(
                lambda: harvester.add_latest_data("3.80.1.68318"),
                {
                    registry: b"3.80.1.68318\n12.1.0.68301\n",
                    raw: "12.1.0.68301\n3570@@@  水晶  \n3.80.1.68318\n104@@@\n105\n".encode("utf-8"),
                },
            )
        self.assertEqual(parse(), before)
        self.assertEqual(before[0]["12.1.0.68301"], [{"id": "3570", "name": "  水晶  "}])
        self.assertEqual(before[1]["3.80.1.68318"], [
            {"id": "104", "name": ""}, {"id": "105", "name": None},
        ])
        self.assertFalse(Path("FastItem.txt").exists())

    def test_backfill_keeps_equal_id_variants_in_csv_order(self):
        """Backfill exact rows once without moving earlier IDs or sorting existing blocks."""
        registry = Path("Builds.txt")
        registry.write_bytes(b"2.5.5.68575\r\n12.1.0.68301")
        raw = Path("Raw/Currencies.txt")
        raw.parent.mkdir()
        raw.write_bytes(
            b"12.1.0.68301\r\n202@@@New  \r\n202@@@New\r\n2.5.5.68575\r\n101@@@Old"
        )
        csv_bytes = b"ID,Name_lang\n101,Old\n202,Second\n202,New  \n202,Second"
        with (
            patch.object(harvester, "things_version", return_value=[harvester.Currencies]),
            patch.object(harvester.requests, "get") as download,
        ):
            download.return_value.content = csv_bytes
            self.assert_stable(
                lambda: harvester.add_latest_data("3.80.1.68318"),
                {
                    registry: b"2.5.5.68575\n3.80.1.68318\n12.1.0.68301\n",
                    raw: (
                        b"3.80.1.68318\n202@@@Second\n202@@@New  \n"
                        b"12.1.0.68301\n202@@@New\n2.5.5.68575\n101@@@Old\n"
                    ),
                },
            )
        patches = harvester.create_patch_dict_from_raw(harvester.Currencies, "WotLK")
        self.assertEqual(patches["3.80.1.68318"], [
            {"id": "202", "name": "Second"}, {"id": "202", "name": "New  "},
        ])

    def test_backfill_does_not_leave_a_blank_record_at_eof(self):
        """Moving the only later row must not require a second pass to fix its separator."""
        Path("Builds.txt").write_bytes(b"3.80.1.68318\n12.1.0.68301\n")
        raw = Path("Raw/Currencies.txt")
        raw.parent.mkdir()
        raw.write_bytes(b"12.1.0.68301\r\n\r\n101@@@Value")
        with (
            patch.object(harvester, "things_version", return_value=[harvester.Currencies]),
            patch.object(harvester, "get_thing_data", return_value=["101@@@Value\n"]),
        ):
            self.assert_stable(
                lambda: harvester.add_latest_data("3.80.1.68318"),
                {raw: b"3.80.1.68318\n101@@@Value\n12.1.0.68301\n"},
            )

    def test_recipe_split_reads_skill_lists_without_editing_them(self):
        """Use BOM-prefixed skill IDs and an unterminated last recipe in both trees."""
        for flavor, suffix in (("Retail", ""), ("Forever", " - Forever")):
            with self.subTest(flavor=flavor):
                raw = Path("Raw" + suffix)
                excluded = Path("Exclusion" + suffix)
                professions = raw / "Professions"
                professions.mkdir(parents=True)
                excluded.mkdir()
                inputs = {
                    raw / "SkillLines.txt": b"\xef\xbb\xbf7@@@Alchemy\r\n8@@@Skip",
                    excluded / "SkillLines.txt": b"\xef\xbb\xbf8@@@Keep  \r\n",
                    excluded / "SkillLineOther.txt": b"\xef\xbb\xbf9@@@Special\t",
                    raw / "Recipes.txt": b"\xef\xbb\xbf1.60.1.69876\r\n\r\n22@@@7\r\n11@@@7\n33@@@9",
                }
                for path, data in inputs.items():
                    path.write_bytes(data)
                expected = {
                    professions / "Alchemy.txt": b"1.60.1.69876\n22\n11\n",
                    professions / "Other.txt": b"1.60.1.69876\n33\n",
                }
                if flavor == "Retail":
                    expected[professions / "Runeforging.txt"] = b""
                self.assert_stable(lambda: harvester.sort_raw_file_recipes(flavor), inputs | expected)
                self.assertFalse((professions / "Skip.txt").exists())

    def test_empty_recipes_produce_empty_profession_files(self):
        """An empty cache has neither an initial header nor a newline to copy."""
        raw = Path("Raw/Recipes.txt")
        target = raw.parent / "Professions/Alchemy.txt"
        target.parent.mkdir(parents=True)
        raw.write_bytes(b"")
        with patch.object(harvester, "build_profession_dict", return_value={"Alchemy": ["7"]}):
            self.assert_stable(
                lambda: harvester.sort_raw_file_recipes("Retail"), {raw: b"", target: b""}
            )

    def test_quest_cache_miss_and_duplicate_ids(self):
        """Read the first BOM-prefixed ID and append each new name once in lookup order."""
        cache = Path("Raw/QuestNames/Retail.txt")
        cache.parent.mkdir(parents=True)
        cache.write_bytes("\ufeff1@@@  初  星 \t\r\n2@@@\n3@@@--\r\n4@@@Old".encode("utf-8"))
        report = self.directory / ".contrib/.db/standard/00 - Missing DB/99 - Midnight/MissingQuests.txt"
        report.parent.mkdir(parents=True)
        report.write_bytes(b"\xef\xbb\xbf7.3.0.24473\r\n1\r\n2\n3\n6\r\n6\n5")
        before = quests.create_dict_from_raw("Retail.txt")
        self.assertEqual(before["1"], ["  初  星 \t"])
        self.assertEqual(before["2"], [""])
        expected_cache = (
            "1@@@  初  星 \t\n2@@@\n3@@@--\n4@@@Old\n6@@@新增  名稱  \n5@@@Café\n"
        ).encode("utf-8")
        expected_report = (
            "7.3.0.24473\nq(1),\t--   初  星\nq(2),\t--\nq(3),\t--\n"
            "q(6),\t-- 新增  名稱\nq(6),\t-- 新增  名稱\nq(5),\t-- Café\n"
        ).encode("utf-8")
        with patch.object(quests, "get_name", side_effect=["新增  名稱  ", "Café"]) as lookup:
            self.assert_stable(
                lambda: quests.get_quest_names("Retail"),
                {cache: expected_cache, report: expected_report},
            )
            self.assertEqual([c.args for c in lookup.call_args_list], [("", "6"), ("", "5")])
        self.assertEqual(
            quests.create_dict_from_raw("Retail.txt"), before | {"6": ["新增  名稱  "], "5": ["Café"]}
        )

    def test_forever_uses_shared_quest_caches(self):
        """Only selected expansions are read. Preserve other caches and report separators."""
        root = Path("Raw/QuestNames")
        root.mkdir(parents=True)
        inactive = root / "BETA.txt"
        inactive.write_bytes(b"\xef\xbb\xbf7@@@Unused\r\n")
        for expansion in ("Retail", "CLASSIC", "TBC", "WOTLK", "CATA", "MOP"):
            label = {"Retail": "Lune", "CLASSIC": "月"}.get(expansion, "--")
            (root / f"{expansion}.txt").write_bytes(f"\ufeff7@@@{label}\r\n".encode("utf-8"))
        report = self.directory / ".contrib/.db/forever/00 - Missing DB/MissingQuests.txt"
        report.parent.mkdir(parents=True)
        report.write_bytes(b"1.60.1.69876\r\n7\r\n\r\n")
        with patch.object(quests, "get_name", side_effect=AssertionError("Cached ID")):
            self.assert_stable(
                lambda: quests.get_quest_names("Forever"),
                {
                    report: "1.60.1.69876\nq(7),\t-- Lune\t CLASSIC:月\n".encode("utf-8"),
                    root / "Retail.txt": b"7@@@Lune\n",
                    inactive: b"\xef\xbb\xbf7@@@Unused\r\n",
                },
            )

    def test_quest_lookup_keeps_an_intervening_append(self):
        """The on-disk cache can gain a row while a missing name is being resolved."""
        cache = Path("Raw/QuestNames/Retail.txt")
        cache.parent.mkdir(parents=True)
        cache.write_bytes(b"")
        report = self.directory / ".contrib/.db/standard/00 - Missing DB/99 - Midnight/MissingQuests.txt"
        report.parent.mkdir(parents=True)
        report.write_bytes(b"7.3.0.24473\n8\n")

        def lookup(expansion, quest_id):
            with cache.open("ab") as other:
                other.write(b"7@@@Other writer\n")
            return "New"

        with patch.object(quests, "get_name", side_effect=lookup):
            self.assert_stable(
                lambda: quests.get_quest_names("Retail"),
                {cache: b"7@@@Other writer\n8@@@New\n", report: b"7.3.0.24473\nq(8),\t-- New\n"},
            )

    def test_missing_driver_respects_manual_exclusions_and_debug_ids(self):
        """Only collectible types get reports. Unchanged final comments need no rewrite."""
        for flavor, suffix, build, output in (
            ("Retail", "", "12.1.0.68412", "standard/00 - Missing DB/99 - Midnight"),
            ("Forever", " - Forever", "1.60.1.69876", "forever/00 - Missing DB"),
        ):
            with self.subTest(flavor=flavor):
                report = self.directory / ".contrib/.db" / output / "MissingAchievements.txt"
                report.parent.mkdir(parents=True)
                inputs = {
                    Path("Raw" + suffix, "Achievements.txt"): (
                        f"\ufeff{build}\r\n61@@@  Old  \r\n99@@@Excluded\r\n"
                        "62@@@Existing\n61@@@新  名\n63@@@"
                    ).encode("utf-8"),
                    Path("Exclusion" + suffix, "Achievements.txt"): b"\xef\xbb\xbf99@@@Skip \t",
                    self.directory / ".contrib/Debugging/achID_DebugDB.json": b'\xef\xbb\xbf{\r\n"62": {}\r\n}',
                }
                for path, data in inputs.items():
                    path.parent.mkdir(parents=True, exist_ok=True)
                    path.write_bytes(data)
                expected = f"{build}\nach(61),\t-- 新  名 \\\\   Old\nach(63),\t--\n".encode("utf-8")
                # SpellNames provides labels to other reports and has no debug DB of its own.
                with patch.object(
                    harvester.Thing, "__subclasses__", return_value=[harvester.Achievements, harvester.SpellNames]
                ):
                    self.assert_stable(
                        lambda: harvester.create_missing_files(flavor), inputs | {report: expected}
                    )

    def test_standalone_report_and_annotation_remain_repeatable(self):
        """The manual two-step workflow must not parse digits inside rendered comments."""
        raw = Path("Raw/Items.txt")
        inputs = {
            raw: b"\xef\xbb\xbf12.1.0.68412\r\n007@@@  Tier 2  Set \t\r\n8@@@",
            Path("Exclusion/Items.txt"): b"",
            self.directory / ".contrib/Debugging/itemID_DebugDB.json": b"{}\n",
        }
        for path, data in inputs.items():
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        report = self.directory / ".contrib/.db/standard/00 - Missing DB/99 - Midnight/MissingItems.txt"
        self.assert_stable(
            lambda: harvester.create_missing_file(harvester.Items, "Retail"),
            inputs | {report: b"12.1.0.68412\n007@@@  Tier 2  Set\n8@@@\n"},
        )
        self.assert_stable(
            lambda: harvester.post_process(harvester.Items, "Retail"),
            inputs | {report: b"12.1.0.68412\ni(007),\t--   Tier 2  Set\ni(8),\t--\n"},
        )

    def test_report_lookups_use_their_own_id_columns(self):
        """Indirect lookups keep both follower columns and item/source IDs across retries."""
        folder = self.directory / ".contrib/.db/standard/00 - Missing DB/99 - Midnight"
        folder.mkdir(parents=True)
        Path("Raw").mkdir()
        inputs = {
            Path("Raw/Followers.txt"): b"\xef\xbb\xbf9@@@21@@@21",
            Path("Raw/Creatures.txt"): "\ufeff21@@@守衛  2\r\n".encode("utf-8"),
            Path("Raw/Pets.txt"): b"9@@@21\r\n",
            Path("Raw/SpellItems.txt"): b"9@@@Gleam\n",
            Path("Raw/Transmog.txt"): b"9@@@17\n",
            Path("Raw/Items.txt"): b"9@@@Top\r\n17@@@Cloak",
        }
        for path, data in inputs.items():
            path.write_bytes(data)
        for thing, expected in (
            (harvester.Followers, "follower(9),\t-- 守衛  2\n"),
            (harvester.Pets, "pet(9),\t-- 守衛  2\n"),
            (harvester.Illusions, "ill(9),\t-- Gleam\n"),
            (harvester.Toys, "i(9),\t-- Top\n"),
            (harvester.Transmog, "s(9)/i(17),\t-- Cloak\n"),
        ):
            with self.subTest(thing=thing.__name__):
                report = folder / f"Missing{thing.__name__}.txt"
                report.write_bytes(b"\xef\xbb\xbf12.1.0.68412\r\n9")
                self.assert_stable(
                    lambda: harvester.post_process(thing, "Retail"),
                    inputs | {report: b"12.1.0.68412\n" + expected.encode("utf-8")},
                )

    def test_recipe_report_preserves_db_section_and_skips_empty_reports(self):
        """A recipe can be missing from either source. Retain the blank section separators."""
        root = self.directory / ".contrib"
        reports = root / ".db/forever/00 - Missing DB/Professions"
        reports.mkdir(parents=True)
        obsolete = reports / "Other.txt"
        obsolete.write_bytes(b"stale\n")
        inputs = {
            Path("Raw - Forever/SkillLines.txt"): b"7@@@Alchemy\n",
            Path("Exclusion - Forever/SkillLines.txt"): b"",
            Path("Exclusion - Forever/SkillLineOther.txt"): b"",
            Path("Raw - Forever/Professions/Alchemy.txt"): b"\xef\xbb\xbf1.60.1.69876\r\n42\r\n43\n44",
            Path("Raw - Forever/Professions/Other.txt"): b"",
            Path("Exclusion - Forever/Professions/Alchemy.txt"): b"\xef\xbb\xbf44@@@Skip  \r\n",
            Path("Exclusion - Forever/Professions/Other.txt"): b"",
            Path("Raw - Forever/SpellNames.txt"): "\ufeff42@@@火花  \r\n43@@@Éclat".encode("utf-8"),
            root / "Debugging/recipeID_DebugDB.json": b'{"43":{}}',
            root / ".db/forever/profession db/alchemy.lua": b"\xef\xbb\xbfi(1,42);\r\n",
        }
        for path, data in inputs.items():
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        expected = (
            "1.60.1.69876\nr(42),\t-- 火花\n\n\n\n\nMissing in Alchemy\n\n"
            "1.60.1.69876\nr(43),\t-- Éclat\n"
        ).encode("utf-8")
        with patch.object(harvester.Thing, "__subclasses__", return_value=[harvester.Recipes]):
            self.assert_stable(
                lambda: harvester.create_missing_files("Forever"),
                inputs | {reports / "Alchemy.txt": expected},
            )
        self.assertFalse(obsolete.exists())

    def test_quest_driver_filters_both_factions_and_keeps_the_report_stable(self):
        """The first run fills a cache gap. Subsequent full runs reuse the saved name."""
        root = self.directory / ".contrib"
        report = root / ".db/standard/00 - Missing DB/99 - Midnight/MissingQuests.txt"
        report.parent.mkdir(parents=True)
        cache = Path("Raw/QuestNames/Retail.txt")
        cache.parent.mkdir(parents=True)
        cache.write_bytes(b"\xef\xbb\xbf4@@@Old")
        inputs = {
            Path("Raw/Quests.txt"): b"7.3.0.24473\r\n1\r\n2\r\n3\r\n4\r\n5",
            Path("Exclusion/Quests.txt"): b"\xef\xbb\xbf3@@@Excluded  ",
            root / "Debugging/questID_DebugDB.json": b'\xef\xbb\xbf{"1":{"questIDH":2}}\r\n',
        }
        for path, data in inputs.items():
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        with (
            patch.object(harvester.Thing, "__subclasses__", return_value=[harvester.Quests]),
            patch.object(quests, "get_name", return_value="星@@@月  ") as lookup,
        ):
            self.assert_stable(
                lambda: harvester.create_missing_files("Retail"),
                inputs | {
                    report: "7.3.0.24473\nq(4),\t-- Old\nq(5),\t-- 星@@@月\n".encode("utf-8"),
                    cache: "4@@@Old\n5@@@星@@@月  \n".encode("utf-8"),
                },
            )
            lookup.assert_called_once_with("", "5")

    def test_delimiter_in_final_label_survives_parsing_and_annotation(self):
        """Only structural delimiters split fields. A repeated marker can be label text."""
        raw = Path("Raw/Items.txt")
        raw.parent.mkdir()
        raw.write_bytes(b"12.1.0.68412\r\n7@@@A@@@B")
        data = harvester.create_patch_dict_from_raw(harvester.Items, "Retail")
        self.assertEqual(data["12.1.0.68412"], [{"id": "7", "name": "A@@@B"}])
        report = self.directory / ".contrib/.db/standard/00 - Missing DB/99 - Midnight/MissingItems.txt"
        report.parent.mkdir(parents=True)
        report.write_bytes(b"12.1.0.68412\n7@@@A@@@B\n")
        self.assert_stable(
            lambda: harvester.post_process(harvester.Items, "Retail"),
            {report: b"12.1.0.68412\ni(7),\t-- A@@@B\n"},
        )


class ExplorationAndConduitTests(GeneratorTestCase):
    def test_exploration_outputs_empty_table_and_unicode_fixtures(self):
        tables = {
            "AreaTable": ["ID,ParentAreaID,ContinentID,AreaName_lang", "10,0,1,區域  "],
            "Map": ["ID,MapName_lang,ExpansionID,InstanceType", "1,Étoile,10,0"],
        }
        with working_directory(self.directory):
            with patch.object(
                exploration,
                "download_csv",
                side_effect=lambda table, build: tables[table],
            ):
                exploration.exploration_mapping("12.0.1.12345")
                path = Path("ExplorationMapping.txt")
                before = self.assert_canonical(path)
                self.assertIn("-- 區域  \n", before.decode("utf-8"))
                exploration.exploration_mapping("12.0.1.12345")
                self.assertEqual(path.read_bytes(), before)
            with patch.object(
                exploration,
                "download_csv",
                side_effect=lambda table, build: tables[table][:1],
            ):
                exploration.exploration_mapping("12.0.1.12345")
                contents = self.assert_canonical(path)
                self.assertTrue(contents.endswith(b"Total explorations: 0\n\n"))

    def test_conduit_outputs_are_repeatable_and_empty_input_stays_empty(self):
        # Both scripts resolve CSVs beside __file__. Copy them together so the
        # test exercises the real class lookup without rewriting tracked output.
        directory = self.directory / "Conduits"
        directory.mkdir()
        for name in ("class_info.py", "conduits.py"):
            shutil.copyfile(CONDUITS / name, directory / name)
        fixtures = {
            "soulbindconduititem.csv": "ID,ItemID,ConduitID\r\n1,100,10\r\n",
            "soulbindconduit.csv": "ID,Unused,CovenantID,SpecSetID,Unused2\r\n10,0,1,99,0\r\n",
            "chrspecialization.csv": "A,B,C,SpecID,ClassID\r\n0,0,0,1000,3\r\n0,0,0,2000,1\r\n",
            "specsetmember.csv": "ID,SpecID,SetID\r\n1,1000,99\r\n2,2000,99\r\n",
        }
        for name, contents in fixtures.items():
            (directory / name).write_bytes(contents.encode("utf-8"))

        def run_conduits():
            subprocess.run(
                [sys.executable, str(directory / "conduits.py")],
                cwd=self.directory,
                check=True,
            )

        path = directory / "conduits_info.txt"
        run_conduits()
        before = self.assert_canonical(path, '{10,100,{1,3},"SL_COV_KYR"},\n')
        run_conduits()
        self.assertEqual(path.read_bytes(), before)
        for name in ("soulbindconduititem.csv", "soulbindconduit.csv"):
            header = fixtures[name].split("\r\n")[0]
            (directory / name).write_bytes((header + "\r\n").encode("utf-8"))
        run_conduits()
        self.assertEqual(path.read_bytes(), b"")


if __name__ == "__main__":
    unittest.main()
