# mypy: ignore-errors
"""Offline tests for the real Python generator output boundaries.

Run from the repository root with Python 3.11 or newer:
    python -m pip install -r .contrib/generator-tests/requirements.txt
    python -m unittest discover -s .contrib/generator-tests -p test_python_generators.py -v

Block network access during imports and tests. Exercise the scripts' manual
commands in temporary copies so local build selections stay untouched.
"""

import asyncio
import importlib.util
import multiprocessing
import os
import shutil
import subprocess
import sys
import tempfile
import types
import unittest
from concurrent.futures import ProcessPoolExecutor
from contextlib import ExitStack, contextmanager, redirect_stdout
from io import StringIO
from pathlib import Path
from unittest.mock import AsyncMock, Mock, patch

sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parents[2]
LOCALIZATION = ROOT / ".contrib/.tools/Localization/object_localization.py"
HARVESTERS = ROOT / ".contrib/Harvesters/Database Harvester"
EXPLORATION = ROOT / ".contrib/Harvesters/Exploration Mapping/ExplorationMapping.py"
CONDUITS = ROOT / ".contrib/.db/standard/00 - Item DB/Conduits"
sys.path.insert(0, str(HARVESTERS))


@contextmanager
def block_network():
    """Fail on real download attempts and restore the clients on exit."""
    with ExitStack() as stack:
        for target in (
            "requests.get",
            "aiohttp.ClientSession.get",
            "urllib.request.urlopen",
        ):
            error = AssertionError(f"Network is disabled in generator fixtures ({target})")
            stack.enter_context(patch(target, side_effect=error))
        yield


def load_generator(name, path):
    """Import the unmodified script offline, including during test discovery."""
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    with block_network():
        spec.loader.exec_module(module)
    return module


localization = load_generator("fixture_localization", LOCALIZATION)
output = load_generator("TextOutput", HARVESTERS / "TextOutput.py")
reagents = load_generator("fixture_reagents", HARVESTERS / "ReagentsDB.py")
harvester = load_generator("fixture_harvester", HARVESTERS / "Harvester.py")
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
        """Isolate generated files and keep network access blocked for each test."""
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.directory = Path(temporary.name)
        self.enterContext(block_network())
        self.enterContext(redirect_stdout(StringIO()))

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

    def test_overlapping_raw_writers_require_a_retry(self):
        """A second process with the same snapshot must not silently lose a row."""
        path = self.directory / "raw.txt"
        original = b"1.0.0.1\n123@@@Old\n"
        first = b"1.0.0.2\n456@@@One\n"
        second = b"1.0.0.3\n789@@@Two\n"
        # Spawn a fresh interpreter so the other writer inherits no open handles.
        context = multiprocessing.get_context("spawn")
        with ProcessPoolExecutor(max_workers=1, mp_context=context) as pool:
            for append in (True, False):
                with self.subTest(append=append):
                    path.write_bytes(original)
                    with path.open("r+b") as file:
                        read = file.read

                        def read_and_compete():
                            """Hold the first writer after reading, before changing any bytes."""
                            snapshot = read()
                            other = pool.submit(
                                output._write_update, path, original, second, append=True
                            )
                            with self.assertRaisesRegex(RuntimeError, "retry"):
                                other.result(timeout=30)
                            return snapshot

                        # Intercept only the parent's read. Both handles are real.
                        parent_path = Mock(wraps=path)
                        parent_path.open.return_value = file
                        with patch.object(file, "read", side_effect=read_and_compete) as check:
                            output._write_update(parent_path, original, first, append=append)
                        check.assert_called_once()

                    # Retrying against the new snapshot must succeed after release.
                    saved = original + first if append else first
                    self.assertEqual(path.read_bytes(), saved)
                    pool.submit(output._write_update, path, saved, second, append=True).result(
                        timeout=30
                    )
                    self.assertEqual(path.read_bytes(), saved + second)

    def test_plain_append_respects_raw_update_lock(self):
        """An append prepared before another writer took the lock must also retry."""
        path = self.directory / "raw.txt"
        path.write_bytes(b"old\n")
        with path.open("r+b") as writer:
            with ExitStack() as locks:
                with self.assertRaisesRegex(RuntimeError, "retry"):
                    with output.text_output(path, "a", preserve_existing_format=True) as file:
                        file.write("second\n")
                        locks.enter_context(output._exclusive_write(writer))
                        writer.seek(0, os.SEEK_END)
                        writer.write(b"first\n")
            # The first writer is still open. Releasing its lock must flush it.
            self.assertEqual(path.read_bytes(), b"old\nfirst\n")

    def test_update_rejects_a_change_to_only_the_line_endings(self):
        """Both append and rewrite must compare the bytes before newline conversion."""
        path = self.directory / "raw.txt"
        saved = b"old\n"
        for append in (True, False):
            with self.subTest(append=append):
                path.write_bytes(b"old\r\n")
                with self.assertRaisesRegex(RuntimeError, "retry"):
                    with output.text_output(path, "r+", preserve_existing_format=True) as file:
                        # Read to EOF for an append, or edit the first row in place.
                        if append:
                            file.read()
                        file.write("new\n")
                        path.write_bytes(saved)
                self.assertEqual(path.read_bytes(), saved)

    def test_update_does_not_recreate_a_deleted_file(self):
        """Neither a pending append nor a replacement may revive a removed Raw file."""
        path = self.directory / "raw.txt"
        for append in (True, False):
            with self.subTest(append=append):
                path.write_bytes(b"old\n")
                with self.assertRaisesRegex(FileNotFoundError, "retry"):
                    with output.text_output(path, "r+", preserve_existing_format=True) as file:
                        if append:
                            file.read()
                        file.write("new\n")
                        path.unlink()
                self.assertFalse(path.exists())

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


class LoaderTests(GeneratorTestCase):
    def test_loader_blocks_requests_before_test_setup(self):
        """Imports run before setUp, so the loader needs its own network guard."""
        source = self.directory / "driver.py"
        source.write_text(
            "import requests\nrequests.get('https://example.invalid/')\n",
            encoding="utf-8",
        )
        # Replace the fixture guard with a harmless fallback to isolate the loader.
        with patch("requests.get") as fallback, patch.dict(sys.modules):
            with self.assertRaisesRegex(AssertionError, "Network is disabled"):
                load_generator("fixture_unexpected_request", source)
            fallback.assert_not_called()

    def check_manual_commands(self, path, *commands):
        """Enable the documented calls in a copy without changing local arguments."""
        source = path.read_text(encoding="utf-8")
        for name in commands:
            source = source.replace(f"# {name}(", f"{name}(")
        script = self.directory / path.name
        script.write_text(source, encoding="utf-8")
        report = self.directory / "ExplorationMapping.txt"
        report.write_bytes(b"Existing report\n")

        with working_directory(self.directory), patch.dict(sys.modules):
            loaded = load_generator("fixture_manual", script)
            self.assertEqual(report.read_bytes(), b"Existing report\n")
            self.assertEqual(set(self.directory.iterdir()), {script, report})

            # DEFAULT gives each command its own mock to check what main() calls.
            with patch.multiple(
                loaded, **dict.fromkeys(commands, unittest.mock.DEFAULT)
            ) as calls:
                loaded.main()
                for command in calls.values():
                    command.assert_called_once()

    def test_harvester_import_skips_enabled_commands(self):
        """Importing the Harvester must not require build, recipe or report inputs."""
        self.check_manual_commands(
            HARVESTERS / "Harvester.py",
            "add_latest_data",
            "sort_raw_file_recipes",
            "create_missing_files",
        )

    def test_exploration_import_skips_enabled_command(self):
        """Importing the mapping script must not fetch CSVs or overwrite a report."""
        self.check_manual_commands(EXPLORATION, "exploration_mapping")


class ReagentTests(GeneratorTestCase):
    """A name with trailing spaces must not reintroduce them in generated Lua."""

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

    def test_raw_update_preserves_a_concurrent_build(self):
        """A concurrent save must not acquire a duplicate header that hides its rows."""
        legacy = self.legacy_functions()
        legacy["get_thing_data"] = lambda thing, build: ["456@@@New\n"]
        with working_directory(self.directory):
            Path("Builds").mkdir()
            Path("Builds/Achievements.txt").write_bytes(b"1.0.0.2\n")
            Path("Raw").mkdir()
            raw = Path("Raw/Achievements.txt")
            raw.write_bytes(b"1.0.0.1\n123@@@Old\n")
            saved = raw.read_bytes() + b"1.0.0.2\n789@@@Manual\n"
            replacement = Path("saved.txt")
            replacement.write_bytes(saved)

            def save_before_sort(rows, **kwargs):
                """Replace the file after the caller reads it, before it appends."""
                replacement.replace(raw)
                return sorted(rows, **kwargs)

            legacy["sorted"] = save_before_sort
            with self.assertRaisesRegex(RuntimeError, "retry"):
                legacy["create_raw_file"](harvester.Achievements)
            self.assertEqual(raw.read_bytes(), saved)
            blocks = harvester.create_patch_dict_from_raw(harvester.Achievements, "Retail")
            self.assertEqual([row["id"] for row in blocks["1.0.0.2"]], ["789"])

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
