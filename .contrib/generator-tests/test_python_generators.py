# mypy: ignore-errors
"""Offline tests for the real Python generator output boundaries.

Run from the repository root with Python 3.11 or newer:
    python -m pip install -r .contrib/generator-tests/requirements.txt
    python -m unittest discover -s .contrib/generator-tests -p test_python_generators.py -v

Block network access during imports and tests.
"""

import asyncio
import importlib.util
import multiprocessing
import os
import sys
import tempfile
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


if __name__ == "__main__":
    unittest.main()
