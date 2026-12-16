import sys
import tempfile
import unittest
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / ".contrib" / "db-sync"))
from stabilize_criteria import stabilize_criteria


def sample(flavor, ids, amount=10, translation="Ten", duplicate=False):
    flavor.mkdir()
    locales = flavor / "Locales"
    locales.mkdir()
    records, definitions, names = [], [], []
    for index, key in enumerate(ids):
        ach = 6 if duplicate else 6 + index
        records.append(f"\t[{ach}] = {{\n\t\tcriteria = {{{key},10}},\n\t}},\n")
        definitions.append((key, f"\t[{key}] = {{\n\t\tname = \"-1\",\n\t\tamount = {amount},\n\t\ttype = 5,\n\t}},\n"))
        names.append((key, f"\t[{key}] = \"{translation} -1\",\n"))
    if duplicate:
        records = [f"\t[6] = {{\n\t\tcriteria = {{{ids[0]},{ids[1]}}},\n\t}},\n"]
    unrelated = "local untouched = { [-1] = -2 }\n"
    data = (unrelated + "local achievements = {\n" + "".join(records)
            + "} L.ACHIEVEMENT_DATA = achievements\nlocal achievementCriterias = {\n"
            + "".join(value for _, value in sorted(definitions))
            + "} L.ACHIEVEMENT_CRITERIA_DATA = achievementCriterias\n")
    locale = (unrelated + "for key,value in pairs({\n" + "".join(value for _, value in sorted(names))
                + "})\ndo achievementCriterias[key].name = value; end\n")
    (flavor / "NameDB.lua").write_bytes(data.replace("\n", "\r\n").encode())
    (locales / "test.lua").write_bytes(locale.encode())


def files(folder):
    return {p.relative_to(folder): p.read_bytes() for p in folder.rglob("*.lua")}


class StabilizeCriteriaTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.tracked, self.generated = (Path(temp.name) / name for name in ("tracked", "generated"))

    def test_id_permutation_preserves_all_other_bytes(self):
        sample(self.tracked, (-1, -2))
        sample(self.generated, (-2, -1))
        stabilize_criteria(self.generated, self.tracked)
        self.assertEqual(files(self.generated), files(self.tracked))

    def assert_keeps_generated(self, reason):
        before = files(self.generated)
        with redirect_stdout(StringIO()) as log:
            stabilize_criteria(self.generated, self.tracked)
        self.assertIn(reason, log.getvalue())
        self.assertEqual(files(self.generated), before)

    def test_changed_generated_amount_is_preserved(self):
        sample(self.tracked, (-1, -2))
        sample(self.generated, (-2, -1), amount=20)
        self.assert_keeps_generated("differs after renumbering")

    def test_changed_translation_leaves_even_name_table_untouched(self):
        sample(self.tracked, (-1, -2))
        sample(self.generated, (-2, -1), translation="Twenty")
        self.assert_keeps_generated("differs after renumbering")

    def test_added_achievement_keeps_generated_ids(self):
        sample(self.tracked, (-1,))
        sample(self.generated, (-2, -1))
        self.assert_keeps_generated("identities changed")

    def test_ambiguous_identity_keeps_native_export(self):
        sample(self.tracked, (-1, -2))
        sample(self.generated, (-2, -1), duplicate=True)
        self.assert_keeps_generated("Ambiguous private criteria")
