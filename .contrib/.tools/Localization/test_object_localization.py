"""Exercise Lua file updates without making Wowhead requests.

Keep the async test doubles' signatures in sync with the lookups they replace.
Run python -m unittest test_object_localization from this directory.
"""

import tempfile
import unittest
from pathlib import Path
from unittest.mock import Mock, patch

import object_localization as localization
from aiohttp.client import ClientSession
from object_localization import GameFlavor, LangCode, Object


class LocalizationTests(unittest.IsolatedAsyncioTestCase):
    """Simulate a second editor saving while a name lookup is pending."""

    def setUp(self) -> None:
        folder = tempfile.TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        self.path = Path(folder.name, "fr.lua")
        self.session = Mock(spec=ClientSession)
        self.language = LangCode.FRENCH
        self.source = b'-- start\nObjectNames = {\n-- names\n\t--TODO: [42] = "",\n}\n'
        self.path.write_bytes(self.source)

    async def localize(self) -> None:
        await localization.localize_objects(self.session, self.path, self.language, {})

    async def test_unchanged_input(self) -> None:
        """Keep spaces inside names and normalize the BOM, CRLF and missing LF."""
        raw = self.source.rstrip().replace(b"\n", b"\r\n")
        self.path.write_bytes(b"\xef\xbb\xbf" + raw)
        names = [("Épée  ", GameFlavor.RETAIL), ("Sword", GameFlavor.RETAIL)]
        with patch.object(localization, "get_localized_obj_name", side_effect=names):
            await self.localize()
        expected = self.source.replace(
            b'--TODO: [42] = "",', '[42] = "Épée  ",\t-- Sword'.encode()
        )
        self.assertEqual(self.path.read_bytes(), expected)

    async def test_edits_during_either_lookup(self) -> None:
        """Protect both same-length edits and changes that move the TODO."""
        edits = [
            self.source.replace(b"start", b"other"),
            b"-- inserted\n" + self.source,
            self.source.replace(b"[42]", b"[43]"),
            self.source.replace(b"\n", b"\r\n"),
        ]
        for edited in edits:
            for lookup in (self.language, LangCode.ENGLISH):
                with self.subTest(lookup=lookup, edited=edited):
                    self.path.write_bytes(self.source)

                    async def lookup_name(
                        session: ClientSession,
                        obj_id: int,
                        lang_code: LangCode = LangCode.ENGLISH,
                    ) -> tuple[str, GameFlavor]:
                        if lang_code == lookup:
                            self.path.write_bytes(edited)
                        return "Sword", GameFlavor.RETAIL

                    with patch.object(
                        localization, "get_localized_obj_name", lookup_name
                    ):
                        with self.assertRaisesRegex(RuntimeError, "fr.lua.*changed"):
                            await self.localize()
                    self.assertEqual(self.path.read_bytes(), edited)

    async def test_deleted_input(self) -> None:
        """A file removed during a lookup must stay deleted."""

        async def remove_file(
            session: ClientSession, todo_dict: dict[int, int], lang_code: LangCode
        ) -> dict[int, tuple[str, GameFlavor]]:
            self.path.unlink()
            return {}

        with patch.object(localization, "get_localized_names", remove_file):
            with self.assertRaises(FileNotFoundError):
                await self.localize()
        self.assertFalse(self.path.exists())

    async def test_edit_during_missing_name_lookup(self) -> None:
        """The source object table can change while an English name is missing."""
        edited = self.source.replace(b'""', b'"Filled manually"')

        async def fill_name(
            session: ClientSession,
            obj_id: int,
            lang_code: LangCode = LangCode.ENGLISH,
            game_flavor: GameFlavor = GameFlavor.RETAIL,
        ) -> str:
            self.path.write_bytes(edited)
            return "Sword"

        with patch.object(localization, "get_localized_obj_name_flavor", fill_name):
            with self.assertRaisesRegex(RuntimeError, "fr.lua.*changed"):
                await localization.get_objects_info(self.session, self.path)
        self.assertEqual(self.path.read_bytes(), edited)

    async def test_save_between_parse_and_sync(self) -> None:
        """Reject both shifted rows and a translation saved at the same line."""
        source = b'-- start\nObjectNames = {\n-- names\n\t[42] = "Avant",\n}\n'
        parse = localization.get_objects_info
        for edited in (b"-- inserted\n" + source, source.replace(b"Avant", b"Apres")):
            with self.subTest(edited=edited):
                self.path.write_bytes(source)

                async def save_after_parse(
                    session: ClientSession, path: Path
                ) -> localization.ObjectsInfo:
                    # Save after the parser has committed any changes of its own.
                    info = await parse(session, path)
                    path.write_bytes(edited)
                    return info

                with patch.object(localization, "get_objects_info", save_after_parse):
                    with self.assertRaisesRegex(RuntimeError, "fr.lua.*changed"):
                        await localization.sync_objects(
                            self.session, [Object(42, "Sword", "")], self.path, self.language
                        )
                self.assertEqual(self.path.read_bytes(), edited)

    async def test_sync_after_parser_writes_name(self) -> None:
        """A name filled by the parser belongs to the snapshot used for sync."""
        self.path.write_bytes(self.source)
        with patch.object(
            localization, "get_localized_obj_name_flavor", return_value="Sword"
        ):
            await localization.sync_objects(
                self.session, [Object(42, "Sword", "")], self.path, self.language
            )
        self.assertEqual(self.path.read_bytes(), self.source.replace(b'""', b'"Sword"'))

    async def test_edit_during_sync(self) -> None:
        """A new line above ObjectNames must not redirect a pending sync."""
        source = self.source.replace(b'""', b'"Sword"')
        self.path.write_bytes(source)
        edited = b"-- inserted\n" + source
        objects = [Object(42, "Sword", ""), Object(43, "Bow", "")]

        async def add_line(
            session: ClientSession, obj_id: int, obj_name: str, lang_code: LangCode
        ) -> str:
            self.path.write_bytes(edited)
            return '\t[43] = "Arc",\t-- Bow\n'

        with patch.object(localization, "get_new_object_line", add_line):
            with self.assertRaisesRegex(RuntimeError, "fr.lua.*changed"):
                await localization.sync_objects(
                    self.session, objects, self.path, self.language
                )
        self.assertEqual(self.path.read_bytes(), edited)

    async def test_sync_removes_old_tail(self) -> None:
        """A shorter object table must not leave old bytes after the closing brace."""
        source = self.source.replace(b'""', b'"Sword"')
        self.path.write_bytes(source.replace(b"}\n", b'\t[43] = "Arc",\n}\n'))
        await localization.sync_objects(
            self.session, [Object(42, "Sword", "")], self.path, self.language
        )
        self.assertEqual(self.path.read_bytes(), source)
