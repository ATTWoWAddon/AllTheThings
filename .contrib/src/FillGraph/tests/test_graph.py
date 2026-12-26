"""Independent checks for the cut, its certificates and the diagnostic format."""

from __future__ import annotations

import itertools
import json
import subprocess
import sys
import tempfile
import unittest
from dataclasses import replace
from pathlib import Path

# Keep these tests outside the addon and runnable with unittest discovery.
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from check import status_code, write_reports
from graph import Graph, Row, Step, analyze
from report import Report, compare, dump, read_model


def bypass() -> Graph:
    """Stopping A leaves a loop through C. The root and B must stay open."""
    return Graph(
        "fixture",
        {
            "R": Row("itemID:1", False, True),
            "A": Row("questID:2", True, required_stop=True),
            "B": Row("itemID:3", False, True),
            "C": Row("questID:4", False),
        },
        ["R"],
        [Step(a, b, "Contains", "g") for a, b in ("RB", "BA", "AB", "BC", "CB")],
    )


def snapshot(model: Graph) -> Report:
    """Make a self-contained model report for baseline regression tests."""
    result = dump(model, analyze(model))
    result.update(
        dbRootFolder="Example",
        phase="fixture",
        faction="Alliance",
        decision=result["status"],
    )
    return result


class CutTests(unittest.TestCase):
    def test_all_three_state_models(self) -> None:
        """Check 12,288 cases by transitive closure, independently of SCC/DFS."""
        names = "ABC"
        for bits in range(512):
            edges = [
                Step(u, v, "Cost", "cost")
                for i, (u, v) in enumerate(itertools.product(names, repeat=2))
                if bits & (1 << i)
            ]
            for flags in range(8):
                states = {
                    v: Row("itemID:" + str(i), bool(flags & (1 << i)))
                    for i, v in enumerate(names)
                }
                follow = {v: set() for v in names}  # type: dict[str,set[str]]
                for e in edges:
                    if not states[e.source].skip:
                        follow[e.source].add(e.target)
                for middle in names:
                    for v in names:
                        if middle in follow[v]:
                            follow[v] |= follow[middle]
                for root in names:
                    model = Graph("exhaustive", states, [root], edges)
                    r = analyze(model)
                    live = {root} | follow[root]
                    cyclic = {v for v in live if v in follow[v]}
                    self.assertEqual(
                        cyclic, {v for f in r["findings"] for v in f["members"]}
                    )
                    self.assertEqual(r["status"], "GAP" if cyclic else "COVERED")
                    self.assertEqual(r["reachable"], len(live))
                    for f in r["findings"]:
                        current = root
                        self.assertTrue(f["cycle"])
                        for i in f["prefix"] + f["cycle"]:
                            edge = model.steps[i]
                            self.assertEqual(current, edge.source)
                            self.assertFalse(states[current].skip)
                            current = edge.target
                        self.assertEqual(current, f["entry"])
                        self.assertEqual(current, model.steps[f["cycle"][0]].source)
                    if not cyclic:
                        rank = r["rank"]
                        self.assertEqual(set(rank), live)
                        for e in edges:
                            if e.source in live and not states[e.source].skip:
                                self.assertGreater(rank[e.source], rank[e.target])

    def test_bypass_and_obligations(self) -> None:
        """A missed stop and an overbroad stop both fail even without cycles."""
        g = bypass()
        finding = analyze(g)["findings"][0]
        self.assertEqual(finding["members"], ["B", "C"])
        self.assertEqual([g.steps[i].target for i in finding["prefix"]], ["B"])
        g.states["C"] = replace(g.states["C"], skip=True)
        self.assertEqual(analyze(g)["rank"], {"R": 2, "B": 1, "A": 0, "C": 0})
        g.states["R"] = replace(g.states["R"], skip=True)
        g.states["A"] = replace(g.states["A"], skip=False)
        r = analyze(g)
        self.assertEqual(r["status"], "VIOLATION")
        self.assertEqual(r["requiredStopMissing"], ["A"])
        self.assertEqual(r["requiredOpenMissing"], ["B", "R"])

    def test_artifact_roles(self) -> None:
        """#2808 has a distinct return state. Closing the root hides valid purchases."""
        path = Path(__file__).with_name("artifact.json")
        g = read_model(json.loads(path.read_text(encoding="utf-8")))
        self.assertEqual(g.states["root"].node, g.states["reward"].node)
        self.assertEqual(analyze(g)["status"], "GAP")
        g.states["reward"] = replace(g.states["reward"], skip=True)
        self.assertEqual(analyze(g)["rank"]["root"], 5)
        g.states["root"] = replace(g.states["root"], skip=True)
        self.assertEqual(analyze(g)["status"], "VIOLATION")

    def test_standalone_fixture(self) -> None:
        """Witness indexes must resolve in the output even when input edges were unsorted."""
        fixture = Path(__file__).resolve().with_name("artifact.json")
        run = subprocess.run(
            [
                sys.executable,
                str(fixture.parents[1] / "check.py"),
                "--model",
                str(fixture),
            ],
            capture_output=True,
            text=True,
            check=False,
        )
        self.assertEqual(run.returncode, 1, run.stderr)
        data = json.loads(run.stdout)
        first = data["findings"][0]
        self.assertEqual(data["edges"][first["prefix"][0]]["fromState"], "root")
        self.assertEqual(data["edges"][first["cycle"][-1]]["toState"], "crate")
        self.assertEqual(analyze(read_model(data))["status"], "GAP")

    def test_new_entry_and_uncertainty(self) -> None:
        """An independent entry bypasses an upstream stop. Unknown flags prove nothing."""
        g = bypass()
        g.states["R"] = Row("itemID:1", True)
        g.states["B"] = Row("itemID:3", False)
        self.assertEqual(analyze(g)["status"], "COVERED")
        g.roots.append("B")
        self.assertEqual(analyze(g)["status"], "GAP")
        g.states["B"] = Row("itemID:3", None)
        g.states["C"] = Row("questID:4", False, required_open=True)
        r = analyze(g)
        self.assertEqual(r["status"], "UNKNOWN")
        self.assertFalse(r["requiredOpenMissing"])
        self.assertNotIn("rank", r)
        g.states["B"] = Row("itemID:3", False)
        g.complete = False
        self.assertEqual(analyze(g)["status"], "UNKNOWN")
        self.assertEqual(len(analyze(g)["findings"]), 1)

    def test_deep_shared_and_wide(self) -> None:
        """A long path and a wide fan-in must not exhaust recursion or merge copies."""
        n = 12000
        g = Graph("large", {str(i): Row("itemID:7", False) for i in range(n)}, ["0"])
        g.steps.extend(Step(str(i), str(i + 1), "Contains", "g") for i in range(n - 1))
        g.steps.extend(Step("0", str(i), "Symbolic", "sym") for i in range(1, n))
        r = analyze(g)
        self.assertEqual(r["rank"]["0"], n - 1)
        self.assertEqual(r["reachable"], n)

    def test_evidence_and_baseline(self) -> None:
        """A parallel edge off the displayed witness must invalidate a reviewed SCC."""
        g = bypass()
        old = snapshot(g)
        self.assertEqual(old, snapshot(read_model(json.loads(json.dumps(old)))))
        self.assertEqual(compare(old, snapshot(g), g)["retained"], 1)
        g.steps.append(Step("C", "B", "Reward", "g"))
        new = snapshot(g)
        self.assertEqual(old["findings"][0]["cycle"], new["findings"][0]["cycle"])
        self.assertEqual(len(compare(old, new, g)["newOrChanged"]), 1)
        old["faction"] = "Horde"
        with self.assertRaises(ValueError):
            compare(old, new, g)
        old["faction"] = "Alliance"
        old["decision"] = "UNKNOWN"
        with self.assertRaises(ValueError):
            compare(old, new, g)

    def test_malformed_and_incomplete_models(self) -> None:
        """Reject mismatched evidence. An absent flag is unknown, never an open row."""
        data = snapshot(bypass())
        data["edges"][0]["to"] = "itemID:wrong"
        with self.assertRaises(ValueError):
            read_model(data)
        data = snapshot(bypass())
        del data["fill"]["states"]["B"]["skipFull"]
        self.assertEqual(analyze(read_model(data))["status"], "UNKNOWN")
        data["schemaVersion"] = 2
        with self.assertRaises(ValueError):
            read_model(data)
        self.assertEqual(
            [
                status_code(x)
                for x in ("COVERED", "NO_NEW_GAP", "GAP", "VIOLATION", "UNKNOWN")
            ],
            [0, 0, 1, 1, 2],
        )

    def test_read_only_destinations(self) -> None:
        """Reject path traversal and a redirected report directory before any write."""
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve()
            report = {
                "dbRootFolder": "../db",
                "faction": "Alliance",
                "view": "direct-cost",
            }
            with self.assertRaises(ValueError):
                write_reports(root, report)
            report["dbRootFolder"] = "Standard"
            db = root / "db"
            db.mkdir()
            (root / ".contrib").mkdir()
            try:
                (root / ".contrib/Debugging").symlink_to(db, target_is_directory=True)
            except OSError as error:
                self.skipTest(f"No directory symlinks: {error}")
            with self.assertRaises(ValueError):
                write_reports(root, report)
            self.assertFalse(list(db.iterdir()))
