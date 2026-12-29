"""Integration and mutation tests. Only temporary copies of Lua source are changed."""

from __future__ import annotations

import re
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

import boundaries
from graph import analyze
from projection import ROOT, TOOL, lua, project
from replay import MODES, replay


def checkout(path: Path) -> None:
    """Copy only the runtime and harness. No database is needed for controls."""
    for folder in ("lib", "src"):
        shutil.copytree(ROOT / folder, path / folder)
    shutil.copyfile(ROOT / "AllTheThings.lua", path / "AllTheThings.lua")
    scripts = path / TOOL.relative_to(ROOT)
    scripts.mkdir(parents=True)
    shutil.copyfile(TOOL / "harness.lua", scripts / "harness.lua")


def change(line: str) -> str:
    """Break one stop, lookup or reset without disabling the other protections."""
    changes = [
        ("local skipFill = group.skipFull", "local skipFill = nil"),
        ('app.GetRelativeRawWithField(group, "skipFull")', "nil"),
        ("if skipFull then return end", "if false then return end"),
        ('app.GetRelativeValue(group, "skipFull")', "nil"),
        (
            "data.skipFull, data.SortType = nil, nil",
            "data.skipFull, data.SortType = true, nil",
        ),
        ("skipFull = skipFull", "skipFull = nil"),
        ("skipFull = true", "skipFull = nil"),
        ("skipFull = nil", "skipFull = true"),
    ]
    for before, after in changes:
        if before in line:
            return line.replace(before, after, 1)
    raise AssertionError("Unreviewed guard: " + line)


class RuntimeTests(unittest.TestCase):
    def test_actual_flags_and_mutations(self) -> None:
        """Every reviewed skipFull use must fail a semantic probe when inverted."""
        _, report = boundaries.check(ROOT)
        self.assertEqual(report["status"], "COVERED")
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            checkout(root)
            total = 0
            for file in [
                root / "AllTheThings.lua",
                *sorted((root / "src").rglob("*.lua")),
            ]:
                original = file.read_text(encoding="utf-8")
                lines = original.splitlines(keepends=True)
                for i, line in enumerate(lines):
                    if not re.search(r"\bskipFull\b", line.partition("--")[0]):
                        continue
                    with self.subTest(file=file.name, line=i + 1):
                        file.write_text(
                            "".join(lines[:i] + [change(line)] + lines[i + 1 :]),
                            encoding="utf-8",
                        )
                        try:
                            # Ignore the source inventory: detection must come from
                            # observing rows and Fill visits, not a changed line.
                            _, result = boundaries.observe(lua(root, "contracts.lua"))
                            self.assertEqual(result["status"], "VIOLATION")
                        finally:
                            file.write_text(original, encoding="utf-8")
                    total += 1
            self.assertEqual(total, 32)

    def test_unreviewed_entry(self) -> None:
        """A new entry with no flag at all still prevents a clean certificate."""
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            checkout(root)
            (root / "src/New.lua").write_text(
                "app.FillGroups(other)\n", encoding="utf-8"
            )
            _, result = boundaries.check(root)
            self.assertEqual(result["status"], "UNKNOWN")
            self.assertNotIn("rank", result)

    def test_hash_controls(self) -> None:
        """#2808: reach the reward. A fresh merge key must expose reattachment."""
        walk = (
            "itemID:87399,cost,0,-\titemID:117387,g,0,-\t"
            "currencyID:677,cost,0,-\titemID:89176,qs,0,-\tquestID:31793,g,0,-"
        )
        fresh = walk.replace("87399,cost,0", "87399,cost,1")
        included = "if included[groupHash] then return true; end"
        ancestor = "if parent.hash == groupHash then return true; end"
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            checkout(root)
            fill = root / "src/Modules/Fill.lua"
            source = fill.read_text(encoding="utf-8")
            for remove in ((), (included,), (ancestor,), (included, ancestor)):
                text = source
                for rule in remove:
                    self.assertEqual(text.count(rule), 1)
                    text = text.replace(rule, "-- disabled on the test copy")
                fill.write_text(text, encoding="utf-8")
                results = lua(root, "replay.lua", stdin=walk + "\n" + fresh + "\n")
                expected = "reexpanded" if len(remove) == 2 else "stopped-at-return"
                self.assertEqual(
                    results,
                    [f"1\t{m}\t{expected}\t5" for m in MODES]
                    + [f"2\t{m}\treexpanded\t5" for m in MODES],
                )

    def test_generated_relationships(self) -> None:
        """Exercise the real cache and cost converters on tiny generated-style rows."""
        source = """local _,app=...
app.AddEventHandler("OnBuildDataCache",function()
local i,q,s,o=app.CreateItem,app.CreateQuest,app.CreateItemSource,app.CreateObject
local reward=i(1)
q(2,{qs=1,g={reward}})
q(3,{qss={1,4}})
i(4,{spellID=123})
i(5,{providers={{"s",123},{"n",4},{"o",9}}})
i(6,{modID=5})
i(6)
i(7,{cost={{"i",6.005,1}}})
i(8,{cost={{"i",6,1}}})
o(9,{providers={{"o",9}},sym={{"gather","itemID",4}}})
s(230297,232526,{providers={{"i",232805}}})
s(230430,232805,{providers={{"i",232526}}})
i(20,{sym={{"select","itemID",4}}})
i(21,{sym={{"select","itemID",4},{"pop"}}})
i(22,{sym={{"select","itemID",9999}}})
end)
"""
        with tempfile.TemporaryDirectory() as tmp:
            fixture = Path(tmp) / "categories.lua"
            fixture.write_text(source, encoding="utf-8")
            lines = lua(
                ROOT, "project.lua", "Standard", "Alliance", "sym", str(fixture)
            )
        g = project(lines, True)
        steps = [
            (g.states[e.source].node, e.field, g.states[e.target].node) for e in g.steps
        ]
        for expected in [
            ("itemID:1", "qs", "questID:2"),
            ("questID:2", "g", "itemID:1"),
            ("itemID:1", "qss", "questID:3"),
            ("itemID:4", "qss", "questID:3"),
            ("itemID:4", "providers", "itemID:5"),
            ("objectID:9", "providers.object", "itemID:5"),
            ("itemID:6:modID:5", "cost", "itemID:7"),
            ("itemID:6", "cost", "itemID:8"),
            ("sourceID:230297", "providers", "sourceID:230430"),
            ("sourceID:230430", "providers", "sourceID:230297"),
            ("objectID:9", "sym.gather.itemID", "itemID:4"),
            ("itemID:20", "sym.select.itemID", "itemID:4"),
        ]:
            self.assertIn(expected, steps)
        self.assertEqual(len(steps), 15)
        self.assertEqual(sum(e.kind == "SourceReference" for e in g.steps), 2)
        self.assertEqual(len(analyze(g)["stopped"]), 1)
        # The pop after selecting a childless item now resolves to an empty
        # list, so only the genuinely missing target is incomplete.
        self.assertEqual([u["target"] for u in g.unresolved], ["itemID:9999"])
        self.assertEqual(analyze(g)["status"], "UNKNOWN")
        restricted = project(lines, False)
        result = analyze(restricted)
        self.assertEqual(result["status"], "GAP")
        self.assertEqual(len(result["findings"]), 2)
        summary = replay(ROOT, "Standard", restricted, result["findings"])
        self.assertEqual(summary["status"], "STOPPED")
        self.assertEqual(summary["internalEdges"], 4)

    def test_replay_symbolic_and_non_merge(self) -> None:
        """Use the real SYMLINK, gathering and OBJECT fillers with both schedulers."""
        cases = [
            "itemID:1,sym.select.itemID,0,-\titemID:2,cost,0,-",
            "objectID:5,sym.gather.itemID,0,-\titemID:2,cost,0,-",
            "objectID:5,providers.object,0,-\titemID:2,cost,0,-",
            "itemID:1,cost,1,-\tquestID:2,g,0,-",
        ]
        rows = lua(ROOT, "replay.lua", stdin="\n".join(cases) + "\n")
        for i in range(1, len(cases) + 1):
            expected = "reexpanded" if i == 4 else "stopped-at-return"
            for mode in MODES:
                self.assertIn(f"{i}\t{mode}\t{expected}\t2", rows)
