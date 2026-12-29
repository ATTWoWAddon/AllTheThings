"""Integration probes for the projection that uses ATT's Lua 5.1 resolver."""

from __future__ import annotations

import hashlib
import json
import sys
import tempfile
import unittest
from pathlib import Path
from string import Template
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from check import inspect, status_code
from graph import Graph, analyze
from projection import ROOT, inventory, lua, project
from replay import encode, replay
from report import (
    Report,
    compare,
    dump,
    markdown,
    read_model,
    state_label,
    unresolved_lookups,
)


def fixture(
    body: str, side: str = "Alliance", slots: str = "", database: str = "Standard"
) -> Graph:
    """Run a temporary category script. The checked-out DB stays read-only."""
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp, "relationships.lua")
        path.write_text(
            """local _,a=...
a.AddEventHandler("OnBuildDataCache",function()
local i,q,n,h=a.CreateItem,a.CreateQuest,a.CreateNPC,a.CreateCustomHeader
"""
            + body
            + "\nend)\n",
            encoding="utf-8",
        )
        mode = "sym-items" if slots else "sym"
        lines = lua(ROOT, "project.lua", database, side, mode, str(path), stdin=slots)
        # The temporary directory changes between runs. Use the same source
        # location so a baseline can detect a change in the fields alone.
        return project([line.replace(str(path), path.name) for line in lines], True)


def linked(model: Graph, node: str, kind: str = "Symbolic") -> list[str]:
    """Count actual final objects, without popout references or intermediate hits."""
    return sorted(
        model.states[e.target].node
        for e in model.steps
        if e.kind == kind and model.states[e.source].node == node
    )


def inspect_fixture(
    model: Graph,
    prior: Report | None = None,
    database: str = "Standard",
    side: str = "Alliance",
) -> Report:
    """Isolate a projected fixture from unrelated guard probes in a full report."""
    guards = {
        "status": "COVERED",
        "complete": True,
        "boundaries": 0,
        "phases": 0,
        "siteChanges": {},
        "requiredStopMissing": [],
        "requiredOpenMissing": [],
        "visitViolations": [],
        "unknownFlags": [],
    }
    with patch("check.load", return_value=(model, {})):
        return inspect(ROOT, database, side, True, guards, prior)


def hash_cycle(
    factory: str, left: str, right: str, database: str = "Standard"
) -> Graph:
    """Keep the same two rows and fresh item copies while changing only ATT hash inputs."""
    body = Template("""
local function side(owner, attrs, item, other)
    attrs.g={i(item,{nomerge=true,sym={{"select","achievementID",other},{"where","key","achievementID"}}})}
    a.CreateAchievement(owner,{g={a.Create$factory(99,attrs)}})
end
side(21,{$left},5,22)
side(22,{$right},6,21)
""")
    return fixture(
        body.substitute(factory=factory, left=left, right=right), database=database
    )


class SymlinkTests(unittest.TestCase):
    def test_classic_encounter_keys_and_secondary_search(self) -> None:
        """The first provider wins over NPC data, then ATT falls back to creature or giver IDs."""
        body = """
a.CreateEncounter(99,{npcID=17,providers={{"o",9},{"n",18}}})
a.CreateEncounter(100,{npcID=17,providers={{"n",10}}})
a.CreateEncounter(101,{npcID=11,cr=20})
a.CreateEncounter(102,{cr=12,qg=20})
a.CreateEncounter(103,{crs={13,20}})
a.CreateEncounter(104,{qg=14})
a.CreateEncounter(105,{qgs={15,20}})
i(5,{providers={{"o",9}},sym={{"select","encounterID",99}}})
"""
        for database in (
            "Vanilla",
            "VanillaSOD",
            "Camelot",
            "TBC",
            "Wrath",
            "Cata",
            "Mists",
        ):
            with self.subTest(database=database):
                model = fixture(body, database=database)
                self.assertFalse(model.unresolved)
                self.assertEqual(model.constructors["CreateEncounter"], 7)
                self.assertEqual(
                    [model.states[k].node for k in model.roots],
                    ["objectID:9", *(f"npcID:{i}" for i in range(10, 16)), "itemID:5"],
                )
                self.assertEqual(linked(model, "itemID:5"), ["objectID:9"])
                self.assertEqual(linked(model, "objectID:9", "Provider"), ["itemID:5"])
        retail = fixture(body)
        self.assertEqual(linked(retail, "itemID:5"), ["encounterID:99"])
        self.assertFalse(linked(retail, "objectID:9", "Provider"))
        with self.assertRaisesRegex(ValueError, "Unmodeled Classic encounter"):
            fixture("a.CreateEncounter(99,{})", database="Vanilla")

    def test_classic_encounter_provider_changes_replay(self) -> None:
        """The same journal ID can refer to two different Classic objects."""
        first = 'npcID=17,providers={{"o",179703}}'
        other = 'npcID=17,providers={{"o",179704}}'
        prior = inspect_fixture(
            hash_cycle("Encounter", first, first, "Vanilla"), database="Vanilla"
        )
        self.assertEqual(prior["decision"], "GAP")
        current = inspect_fixture(
            hash_cycle("Encounter", first, other, "Vanilla"), prior, "Vanilla"
        )
        self.assertEqual(current["decision"], "VIOLATION")
        for report, status, steps in (
            (prior, "stopped-at-earlier-identity", 5),
            (current, "reexpanded", 6),
        ):
            walks = report["findings"][0]["walks"]
            self.assertTrue(walks)
            for walk in walks:
                for mode in ("direct", "fifo"):
                    self.assertEqual(walk[mode], {"status": status, "steps": steps})

    def test_secondary_object_replay(self) -> None:
        """OBJECT opens a quest or encounter loop. Fresh hashes allow a second attachment."""
        quest = Template("""
q(31,{$flag $selector})
i(5,{$flag providers={{"o",9}},sym={{"select","questID",31}}})
""")
        # Retail 1626 selects the faction's object after construction.
        # Only the provider item and its return query are synthetic.
        encounter = Template("""
local e=a.CreateEncounter(1626,{$flag crs={36939,36948},providers={{"o",201873},{"o",202180}}})
e.objectID=e.providers[a.FactionID==Enum.FlightPathFaction.Horde and 2 or 1][2]
e.providers=nil
i(5,{$flag providers={{"o",$selector}},sym={{"select","encounterID",1626}}})
""")
        for body, side, node, value, before, after in (
            (quest, "Alliance", "questID:31", 9, "", "objectID=9"),
            (encounter, "Alliance", "encounterID:1626", 201873, "202180", "201873"),
            (encounter, "Horde", "encounterID:1626", 202180, "201873", "202180"),
        ):
            for flag in ("", "nomerge=true,"):
                with self.subTest(node=node, side=side, flag=flag):
                    closed = fixture(body.substitute(flag=flag, selector=before), side)
                    prior = inspect_fixture(closed, side=side)
                    self.assertEqual(prior["decision"], "COVERED")
                    model = fixture(body.substitute(flag=flag, selector=after), side)
                    report = inspect_fixture(model, prior, side=side)
                    self.assertEqual(linked(model, node, "Provider"), ["itemID:5"])
                    (edge,) = [e for e in model.steps if e.field == "providers.object"]
                    self.assertEqual(model.states[edge.source].object_id, value)
                    self.assertIn(f"objectID={value}", state_label(report, edge.source))
                    self.assertIn(
                        f"|objectID={value}", encode(model, [model.steps.index(edge)])
                    )
                    self.assertEqual(read_model(json.loads(json.dumps(report))), model)
                    self.assertEqual(
                        report["decision"], "VIOLATION" if flag else "NEW_GAP"
                    )
                    self.assertEqual(status_code(report["decision"]), 1)
                    (walk,) = report["findings"][0]["walks"]
                    for mode in ("direct", "fifo"):
                        self.assertEqual(
                            walk[mode],
                            {
                                "status": "reexpanded" if flag else "stopped-at-return",
                                "steps": 2,
                            },
                        )

    def test_secondary_object_evidence(self) -> None:
        """Changing a selector must trigger review even if the same two Things still match."""
        body = Template("""
q(31,{objectID=$value})
i(5,{providers={{"o",9},{"o",10}},sym={{"select","questID",31}}})
""")
        prior = inspect_fixture(fixture(body.substitute(value=9)))
        model = fixture(body.substitute(value=10))
        report = inspect_fixture(model, prior)
        self.assertEqual(prior["nodes"], report["nodes"])
        self.assertEqual(prior["edges"], report["edges"])
        self.assertEqual(report["decision"], "NEW_GAP")
        self.assertEqual(inspect_fixture(model, report)["decision"], "NO_NEW_GAP")
        (edge,) = [e for e in model.steps if e.field == "providers.object"]
        row = report["fill"]["states"][edge.source]
        del row["objectID"]
        with self.assertRaisesRegex(ValueError, "Missing secondary objectID"):
            inspect_fixture(model, report)
        for invalid in (0, True, "10", 9.5):
            row["objectID"] = invalid
            with self.assertRaisesRegex(ValueError, "Invalid secondary objectID"):
                inspect_fixture(model, report)
        unknown = fixture(body.substitute(value='"bad"'))
        self.assertEqual(inspect_fixture(unknown)["decision"], "UNKNOWN")
        self.assertEqual(unknown.unresolved[0]["reason"], "unknown OBJECT selector")

    def test_secondary_object_filters(self) -> None:
        """COST still runs. OBJECT skips self, mismatched difficulties and direct children."""
        model = fixture("""
i(4,{objectID=9,difficultyID=1,providers={{"o",9}},g={i(7)}})
q(6,{cost={{"i",4,1}}})
i(5,{difficultyID=1,providers={{"o",9}}})
i(7,{providers={{"o",9}}})
i(8,{difficultyID=2,providers={{"o",9}}})
""")
        self.assertEqual(linked(model, "itemID:4", "Cost"), ["questID:6"])
        self.assertEqual(linked(model, "itemID:4", "Provider"), ["itemID:5"])
        self.assertEqual(linked(model, "itemID:4", "Contains"), ["itemID:7"])
        # A pruned symbolic copy no longer has its original lookup.
        pruned = fixture("""
q(31,{objectID=9})
i(5,{providers={{"o",9}}})
i(6,{sym={{"select","questID",31},{"prune","objectID"}}})
""")
        (lookup,) = [e for e in pruned.steps if e.field == "providers.object"]
        (clone,) = [e for e in pruned.steps if e.field == "sym.resolved"]
        self.assertNotEqual(lookup.source, clone.target)
        self.assertIsNone(pruned.states[clone.target].object_id)

    def test_object_after_cost_filters_objectives(self) -> None:
        """Only a COST copy missing objective 2 can reattach it through OBJECT."""
        model = fixture("""
i(4) i(7) i(8)
q(31,{objectID=9,g={
    a.CreateQuestObjective(1,{cost={{"i",4,1},{"i",7,1},{"i",8,1}}}),
    a.CreateQuestObjective(2,{providers={{"o",9}},cost={{"i",8,1}}})
}})
""")
        purchases = {
            model.states[e.source].node: e.target
            for e in model.steps
            if e.kind == "Cost"
        }
        (lookup,) = [e for e in model.steps if e.field == "providers.object"]
        self.assertEqual(lookup.source, purchases["itemID:4"])
        self.assertEqual(lookup.source, purchases["itemID:7"])
        self.assertNotEqual(lookup.source, purchases["itemID:8"])
        self.assertEqual(model.states[lookup.source].matched_objectives, (1,))
        self.assertEqual(model.states[lookup.target].node, "objectiveID:2:questID:31")
        self.assertEqual(read_model(inspect_fixture(model)), model)

    def test_object_difficulty_filters_replay_and_baseline(self) -> None:
        """Only matching or unrestricted endpoints can close this two-step loop."""

        def pair(source: str, target: str, fresh: bool = False) -> Graph:
            flag = "nomerge=true," if fresh else ""
            return fixture(
                "a.CreateObject(9,{" + flag + source + "})\n"
                'i(5,{providers={{"o",9}},sym={{"select","objectID",9}},'
                + flag
                + target
                + "})"
            )

        one, two = "difficultyID=1", "difficultyID=2"
        prior = inspect_fixture(pair(one, two))
        self.assertEqual(prior["decision"], "COVERED")
        self.assertEqual(inspect_fixture(pair(one, two, True))["decision"], "COVERED")
        same = pair(one, one)
        changed = inspect_fixture(same, prior)
        self.assertEqual(changed["decision"], "NEW_GAP")
        self.assertEqual(read_model(json.loads(json.dumps(changed))), same)
        self.assertEqual(inspect_fixture(same, changed)["decision"], "NO_NEW_GAP")
        self.assertEqual(
            inspect_fixture(pair(two, two), changed)["decision"], "NEW_GAP"
        )
        for source, target in ((one, one), (one, ""), ("", two)):
            model = pair(source, target, True)
            report = inspect_fixture(model)
            self.assertEqual(report["decision"], "VIOLATION")
            walk = report["findings"][0]["walks"][0]
            wire = encode(model, walk["edges"])
            self.assertEqual(wire.count("|difficultyID="), bool(source) + bool(target))
            for mode in ("direct", "fifo"):
                self.assertEqual(walk[mode], {"status": "reexpanded", "steps": 2})
        for source, target in ((one, 'difficultyID="?"'), ("difficultyID=true", two)):
            report = inspect_fixture(pair(source, target, True))
            self.assertEqual(report["decision"], "UNKNOWN")
            self.assertEqual(
                report["unresolved"][0]["reason"], "unknown OBJECT difficulty"
            )
        # Reject contradictory evidence, and require a fresh review when
        # a pre-fix baseline has no record of one endpoint's restriction.
        changed["fill"]["states"][same.roots[0]]["objectDifficulty"] = 2
        with self.assertRaisesRegex(ValueError, "Conflicting OBJECT"):
            inspect_fixture(same, changed)
        del changed["fill"]["states"][same.roots[0]]["objectDifficulty"]
        with self.assertRaisesRegex(ValueError, "Baseline lacks OBJECT difficulty"):
            inspect_fixture(same, changed)

    def test_object_child_filters_replay_and_baseline(self) -> None:
        """Removing a matching child opens a new path, even with a fresh object hash."""
        body = Template("""
a.CreateObject(9,{$flag $restriction g={i(7),i($child)}})
i(5,{$restriction providers={{"o",9}},sym={{"select","objectID",9}}})
""")
        for restriction in ("", "difficultyID=1,"):
            for flag in ("", "nomerge=true,"):
                with self.subTest(restriction=restriction, flag=flag):
                    options = {"flag": flag, "restriction": restriction}
                    closed = fixture(body.substitute(options, child=5))
                    self.assertEqual(
                        linked(closed, "objectID:9", "Contains"),
                        ["itemID:5", "itemID:7"],
                    )
                    self.assertFalse(linked(closed, "objectID:9", "Provider"))
                    prior = inspect_fixture(closed)
                    self.assertEqual(prior["decision"], "COVERED")
                    self.assertEqual(prior["cycleSafety"], "NO_KNOWN_CYCLES")
                    opened = fixture(body.substitute(options, child=6))
                    current = inspect_fixture(opened, prior)
                    self.assertEqual(
                        current["decision"], "VIOLATION" if flag else "NEW_GAP"
                    )
                    self.assertEqual(status_code(current["decision"]), 1)
                    walk = current["findings"][0]["walks"][0]
                    for mode in ("direct", "fifo"):
                        self.assertEqual(
                            walk[mode],
                            {
                                "status": "reexpanded" if flag else "stopped-at-return",
                                "steps": 2,
                            },
                        )
                    if not flag:
                        # A pre-fix report could have counted this same loop
                        # even when the matching child made it unreachable.
                        self.assertEqual(
                            inspect_fixture(opened, current)["decision"], "NO_NEW_GAP"
                        )
                        del current["fill"]["objectChildrenChecked"]
                        with self.assertRaisesRegex(
                            ValueError, "Baseline lacks OBJECT child checks"
                        ):
                            inspect_fixture(opened, current)

    def test_object_child_uses_each_occurrences_current_hashes(self) -> None:
        """Check the immediate children of the selected row, including pruned copies."""
        original = fixture('a.CreateObject(9,{g={i(5,{providers={{"o",9}}})}})')
        self.assertEqual([edge.field for edge in original.steps], ["g"])
        for child in ("i(7,{g={i(5)}})", "i(5,{rank=2})", "i(5,{nomerge=true})"):
            # A grandchild or distinct hash cannot hide this external candidate.
            model = fixture(
                "a.CreateObject(9,{g={" + child + '}})\ni(5,{providers={{"o",9}}})'
            )
            self.assertEqual(linked(model, "objectID:9", "Provider"), ["itemID:5"])
        pruned = fixture("""
a.CreateObject(9,{g={i(5)}})
i(5,{providers={{"o",9}}})
i(6,{sym={{"select","objectID",9},{"prune","g"}}})
""")
        (provider,) = [e for e in pruned.steps if e.field == "providers.object"]
        self.assertNotIn(provider.source, pruned.roots)
        self.assertEqual(pruned.states[provider.target].node, "itemID:5")

    def test_object_child_hash_and_quest_ownership_are_independent(self) -> None:
        """Object 188367 already contains ob:1:0, but can still add ob:1:12014."""
        model = fixture("""
q(12014,{g={
    a.CreateQuestObjective(1,{providers={{"o",188367}}}),
    a.CreateObject(188367,{g={
        a.CreateQuestObjective(1,{providers={{"o",188367}}})
    }})
}})
""")
        self.assertFalse(model.unresolved)
        self.assertEqual(
            linked(model, "objectID:188367", "Provider"),
            ["objectiveID:1:questID:12014"],
        )
        (child,) = linked(model, "objectID:188367", "Contains")
        self.assertTrue(child.startswith("objectiveID:1:occurrence:"))

    def test_object_ambiguous_child_hash_is_inconclusive(self) -> None:
        """A nomerge child can match itself in the original but miss on an ATT copy."""
        for body in (
            'a.CreateObject(9,{g={i(5,{providers={{"o",9}},nomerge=true})}})',
            'a.CreateObject(9,{g={i(5)}})\na.CreateQuestObjective(1,{providers={{"o",9}}})',
            """
a.CreateObject(9,{g={a.CreateAchievementCriteria(1,{})}})
i(5,{providers={{"o",9}}})
""",
        ):
            model = fixture(body)
            self.assertEqual([edge.field for edge in model.steps], ["g"])
            report = inspect_fixture(model)
            self.assertEqual(report["decision"], "UNKNOWN")
            self.assertEqual(
                report["unresolved"][0]["reason"], "unknown OBJECT child hash"
            )

    def test_object_difficulty_uses_each_occurrences_parents(self) -> None:
        """Independent inherited restrictions apply until a symbolic copy detaches."""
        model = fixture("""
a.CreateDifficulty(1,{g={a.CreateObject(9,{})}})
a.CreateDifficulty(2,{g={i(5,{providers={{"o",9}}})}})
i(6,{sym={{"select","objectID",9}}})
""")
        (provider,) = [e for e in model.steps if e.field == "providers.object"]
        self.assertNotIn(provider.source, model.roots)
        self.assertIsNone(model.states[provider.source].object_difficulty)
        self.assertEqual(model.states[provider.target].object_difficulty, 2)
        self.assertEqual(model.states[provider.target].node, "itemID:5")

    def test_classic_object_provider_obeys_difficulty(self) -> None:
        """SoD encounter 1527 and its three indexed candidates are in different difficulties."""
        for target in (201, 9):
            body = """
a.CreateDifficulty(9,{g={
    a.CreateEncounter(1527,{npcID=12018,providers={{"o",179703}}})
}})
a.CreateDifficulty(TARGET,{g={
    n(228437,{providers={{"o",179703}}}),
    i(228461,{providers={{"o",179703}}}),
    i(228701,{providers={{"o",179703}}})
}})
"""
            model = fixture(body.replace("TARGET", str(target)), database="VanillaSOD")
            expected = (
                ["itemID:228461", "itemID:228701", "npcID:228437"]
                if target == 9
                else []
            )
            self.assertEqual(linked(model, "objectID:179703", "Provider"), expected)
            self.assertFalse(model.unresolved)

    def test_explicit_zero_rank_changes_replay_and_baseline(self) -> None:
        """CreateHash appends .0 for rank zero. Missing ranks never acquire that suffix."""
        prior = inspect_fixture(hash_cycle("Recipe", "", ""))
        self.assertEqual(prior["cycleSafety"], "STOPPED")
        for left, right in (("", "rank=0"), ("rank=0", "")):
            with self.subTest(left=left, right=right):
                model = hash_cycle("Recipe", left, right)
                report = inspect_fixture(model, prior)
                self.assertEqual(report["decision"], "VIOLATION")
                self.assertEqual(read_model(json.loads(json.dumps(report))), model)
                for walk in report["findings"][0]["walks"]:
                    for mode in ("direct", "fifo"):
                        self.assertEqual(
                            walk[mode], {"status": "reexpanded", "steps": 6}
                        )
        same = hash_cycle("Recipe", "rank=0", "rank=0")
        report = inspect_fixture(same, prior)
        self.assertEqual(report["cycleSafety"], "STOPPED")
        self.assertEqual(report["decision"], "NEW_GAP")
        self.assertEqual(inspect_fixture(same, report)["decision"], "NO_NEW_GAP")

    def test_hash_context_changes_replay_and_baseline(self) -> None:
        """A changed hash permits an extra attachment even when the Thing ID is unchanged."""
        for factory, field in (
            ("NPC", "difficultyID"),
            ("Difficulty", "instanceID"),
            ("Difficulty", "headerID"),
            ("Encounter", "npcID"),
            ("Encounter", "difficultyID"),
            ("Encounter", "cr"),
            ("Encounter", "crs"),
            ("CustomHeader", "r"),
            ("CustomHeader", "c"),
            ("CustomHeader", "races"),
        ):
            with self.subTest(factory=factory, field=field):
                value = "{%d}" if field in ("crs", "c", "races") else "%d"
                left, right = (field + "=" + value % i for i in (1, 2))
                before = hash_cycle(factory, left, left)
                prior = json.loads(json.dumps(inspect_fixture(before)))
                self.assertEqual(prior["cycleSafety"], "STOPPED")
                for walk in prior["findings"][0]["walks"]:
                    self.assertEqual(
                        walk["direct"],
                        {"status": "stopped-at-earlier-identity", "steps": 5},
                    )
                    self.assertEqual(walk["direct"], walk["fifo"])
                self.assertEqual(
                    inspect_fixture(before, prior)["decision"], "NO_NEW_GAP"
                )
                after = hash_cycle(factory, left, right)
                current = inspect_fixture(after, prior)
                self.assertEqual(current["nodes"], prior["nodes"])
                self.assertEqual(current["edges"], prior["edges"])
                self.assertEqual(current["decision"], "VIOLATION")
                self.assertEqual(status_code(current["decision"]), 1)
                restored = read_model(json.loads(json.dumps(current)))
                self.assertEqual(restored, after)
                self.assertEqual(
                    len(compare(prior, current, restored)["newOrChanged"]), 1
                )
                (finding,) = current["findings"]
                self.assertEqual(len(finding["walks"]), 2)
                for walk in finding["walks"]:
                    for mode in ("direct", "fifo"):
                        self.assertEqual(
                            walk[mode], {"status": "reexpanded", "steps": 6}
                        )

    def test_hash_changes_without_a_violation_need_review(self) -> None:
        """Moving both NPCs together keeps the stop but changes the reviewed evidence."""
        prior = inspect_fixture(hash_cycle("NPC", "difficultyID=1", "difficultyID=1"))
        current = inspect_fixture(
            hash_cycle("NPC", "difficultyID=2", "difficultyID=2"), prior
        )
        self.assertEqual(current["cycleSafety"], "STOPPED")
        self.assertEqual(current["decision"], "NEW_GAP")
        self.assertEqual(current["comparison"]["retained"], 0)
        self.assertIn("difficultyID=2", markdown(current))

    def test_pruning_a_hash_field_creates_a_derived_state(self) -> None:
        """The query result and original NPC keep distinct contexts for replay."""
        g = fixture("""
n(99,{difficultyID=2})
i(9,{sym={{"select","npcID",99},{"prune","difficultyID"}}})
""")
        (edge,) = g.steps
        self.assertEqual(edge.origin, "RuntimeDerived")
        self.assertNotIn(edge.target, g.roots)
        original = next(k for k in g.roots if g.states[k].node == "npcID:99")
        self.assertEqual(g.states[original].node, g.states[edge.target].node)
        self.assertEqual(g.states[original].hash_context, (("difficultyID", 2),))
        self.assertEqual(g.states[edge.target].hash_context, ())

    def test_detached_query_loses_inherited_difficulty(self) -> None:
        """A selected encounter runs its own query after Symlink clears its parent."""
        g = fixture("""
i(7)
a.CreateDifficulty(1,{g={a.CreateEncounter(9,{sym={{"select","itemID",7}}})}})
i(8,{sym={{"select","encounterID",9}}})
""")
        self.assertFalse(g.unresolved)
        copies = {
            k: g.states[k] for k in g.queries if g.states[k].node == "encounterID:9"
        }
        self.assertEqual(len(copies), 2)
        for key, row in copies.items():
            expected = (("difficultyID", 1),) if key in g.roots else ()
            self.assertEqual(row.hash_context, expected)
            self.assertTrue(
                any(
                    e.source == key
                    and e.kind == "Symbolic"
                    and g.states[e.target].node == "itemID:7"
                    for e in g.steps
                )
            )

    def test_repeated_detachment_is_bounded(self) -> None:
        """Mutually selecting NPCs may not enqueue an infinite series of copies."""
        g = fixture("""
a.CreateDifficulty(1,{g={
    n(8,{sym={{"select","npcID",9}}}),
    n(9,{sym={{"select","npcID",8}}})
}})
""")
        self.assertEqual(len(g.queries), 4)
        self.assertEqual(len(g.unresolved), 2)
        for lookup in g.unresolved:
            self.assertEqual(lookup["reason"], "transformed query")
            self.assertNotIn(lookup["state"], g.roots)
            self.assertIn(lookup["state"], g.queries)
        self.assertEqual(inspect_fixture(g)["decision"], "UNKNOWN")

    def test_hash_context_uses_effective_inputs(self) -> None:
        """Inherit difficulty and instance. Respect EachID and faction precedence."""
        g = fixture("""
a.CreateInstance(46,{g={a.CreateDifficulty(3,{g={
    n(99),a.CreateEncounter(87,{npcID=111,cr=9,crs={7,6,5,4}})
}})}})
h(-7,{r=2,races={8,9},c={3,2,1}})
h(-8,{g={a.CreateDifficulty(4)}})
a.CreateDifficulty(5,{symParent={instanceID=47}})
n(100,{sourceParent={difficultyID=6},parent={difficultyID=7}})
""")
        data = json.loads(json.dumps(dump(g, analyze(g))))
        contexts = {
            r["node"]: r.get("hashContext") for r in data["fill"]["states"].values()
        }
        self.assertEqual(contexts["npcID:99"], {"difficultyID": 3})
        self.assertEqual(contexts["difficultyID:3"], {"instanceID": 46})
        self.assertEqual(contexts["difficultyID:4"], {"headerID": -8})
        self.assertEqual(contexts["difficultyID:5"], {"instanceID": 47})
        self.assertEqual(contexts["npcID:100"], {"difficultyID": 6})
        self.assertEqual(
            contexts["encounterID:87"],
            {"npcID": 111, "difficultyID": 3, "crs": [7, 6, 5]},
        )
        self.assertEqual(contexts["headerID:-7"], {"r": 2, "c": [3, 2, 1]})
        self.assertEqual(read_model(data), g)

    def test_missing_hash_context_is_inconclusive(self) -> None:
        """An invalid variant cannot prove a stop or qualify for baseline acceptance."""
        prior = inspect_fixture(hash_cycle("NPC", "difficultyID=1", "difficultyID=1"))
        bad = hash_cycle("NPC", "difficultyID=1", 'difficultyID="bad"')
        report = inspect_fixture(bad, prior)
        self.assertEqual(report["cycleSafety"], "UNKNOWN")
        self.assertEqual(report["decision"], "UNKNOWN")
        self.assertEqual(report["replay"]["walks"], 0)
        self.assertIn("hash context", markdown(report))
        self.assertEqual(read_model(report), bad)

    def test_criteria_replay_distinguishes_achievements(self) -> None:
        """The second criterion 1 is new. A fresh item hash permits one extra attachment."""
        g = fixture("""
local function achievement(id, item, other)
    a.CreateAchievement(id,{g={a.CreateAchievementCriteria(1,{g={
        i(item,{nomerge=true,sym={{"select","achievementID",other},{"where","key","achievementID"}}})
    }})}})
end
achievement(21,5,22)
achievement(22,6,21)
""")
        report = inspect_fixture(g)
        (finding,) = report["findings"]
        self.assertEqual(report["manualCut"], "GAP")
        self.assertEqual(finding["cycleSafety"], "VIOLATION")
        self.assertEqual(report["decision"], "VIOLATION")
        self.assertTrue(finding["walks"])
        for walk in finding["walks"]:
            for mode in ("direct", "fifo"):
                self.assertEqual(walk[mode], {"status": "reexpanded", "steps": 6})
        self.assertEqual(read_model(report), g)
        for owner in (21, 22):
            self.assertIn(f"criteriaID:1:achievementID:{owner}", report["nodes"])

    def test_criteria_owner_survives_pruning(self) -> None:
        """An explicit achID wins. A detached symbolic copy keeps the original owner."""
        g = fixture("""
a.CreateAchievement(30,{g={a.CreateAchievementCriteria(1,{achID=40,g={i(10)}})}})
a.CreateGuildAchievement(31,{g={a.CreateGuildAchievementCriteria(-2)}})
i(9,{sym={{"partial_achievement",40},{"prune","g","parent","achID","achievementID"}}})
""")
        original = "criteriaID:1:achievementID:40"
        self.assertEqual(linked(g, "achievementID:30", "Contains"), [original])
        self.assertEqual(
            linked(g, "achievementID:31", "Contains"),
            ["criteriaID:-2:achievementID:31"],
        )
        (copy,) = [e.target for e in g.steps if e.kind == "Symbolic"]
        self.assertNotIn(copy, g.roots)
        self.assertEqual(g.states[copy].node, original)
        self.assertFalse(any(e.source == copy for e in g.steps))
        self.assertEqual(read_model(dump(g, analyze(g))), g)

    def test_criteria_without_owner_cannot_prove_a_stop(self) -> None:
        """Unowned criteria keep distinct locations without implying a shared identity."""
        g = fixture("""
n(99,{g={a.CreateAchievementCriteria(1,{sym={{"select","npcID",99}}})}})
n(98,{g={a.CreateAchievementCriteria(1)}})
""")
        report = inspect_fixture(g)
        self.assertEqual(report["cycleSafety"], "UNKNOWN")
        self.assertEqual(report["decision"], "UNKNOWN")
        self.assertEqual(report["replay"]["walks"], 0)
        self.assertEqual(len(report["replay"]["missed"]["direct"]), 2)
        owners = [
            n for n in report["nodes"] if n.startswith("criteriaID:1:occurrence:")
        ]
        self.assertEqual(len(owners), 2)
        self.assertIn("A criterion lacks an achievement ID", markdown(report))

    def test_objective_cost_keeps_only_matching_children(self) -> None:
        """Buying 1582 with 4239 keeps objective 1 and the recipe. Direct entry keeps all."""
        g = fixture("""
i(4239)
i(2309)
q(1582,{g={
    a.CreateQuestObjective(1,{cost={{"i",4239,1}}}),
    a.CreateQuestObjective(2,{cost={{"i",2309,5}}}),
    a.CreateQuestObjective(3,{cost={{"i",2310,5}}}),
    a.CreateRecipe(8322,{itemID=6710})
}})
""")
        (direct,) = [k for k in g.roots if g.states[k].node == "questID:1582"]
        purchases = {
            g.states[e.source].node: e.target for e in g.steps if e.kind == "Cost"
        }

        def children(key: str) -> set[str]:
            return {g.states[e.target].node for e in g.steps if e.source == key}

        recipe = "recipeID:8322"
        objectives = [f"objectiveID:{i}:questID:1582" for i in (1, 2, 3)]
        self.assertEqual(children(direct), {recipe, *objectives})
        for item, index in [("itemID:4239", 1), ("itemID:2309", 2)]:
            key = purchases[item]
            self.assertNotIn(key, g.roots)
            self.assertEqual(g.states[key].node, g.states[direct].node)
            self.assertEqual(children(key), {recipe, objectives[index - 1]})
        result = analyze(g)
        self.assertEqual(read_model(dump(g, result)), g)

    def test_unrelated_objective_cannot_close_a_purchase_cycle(self) -> None:
        """An unrelated objective contains the paying item, but COST removes that branch."""
        g = fixture("""
q(20, {g={
    a.CreateQuestObjective(1, {cost={{"i",1,1}}}),
    a.CreateQuestObjective(2, {g={i(1)}})
}})
""")
        self.assertEqual(analyze(g)["status"], "COVERED")

    def test_matching_objectives_replay_through_cost(self) -> None:
        """COST groups both hits by their quest and still traverses either branch."""
        g = fixture("""
q(20, {g={
    a.CreateQuestObjective(1, {cost={{"i",1,1}},g={i(1)}}),
    a.CreateQuestObjective(2, {cost={{"i",1,1}},g={i(1)}}),
    a.CreateQuestObjective(3, {g={i(1)}})
}})
""")
        result = analyze(g)
        (finding,) = result["findings"]
        self.assertEqual(len(finding["members"]), 5)
        self.assertEqual(len(finding["internalEdges"]), 6)
        summary = replay(ROOT, "Standard", g, result["findings"])
        self.assertEqual(summary["status"], "STOPPED")
        self.assertEqual(summary["missed"], {"direct": [], "fifo": []})
        # A deliberately inconsistent walk must be pruned by the Lua filler,
        # even when the supplied parent lists this unrelated third objective.
        walk = (
            "itemID:1,cost,0,-,1:2\tquestID:20,g,0,-\tobjectiveID:3:questID:20,g,0,-\n"
        )
        self.assertEqual(
            lua(ROOT, "replay.lua", stdin=walk),
            [f"1\t{mode}\tended-earlier\t1" for mode in ("direct", "fifo")],
        )

    def test_objective_identity_includes_quest(self) -> None:
        """The two first objectives differ. Both runners must reach the full return."""
        g = fixture("""
q(21, {g={a.CreateQuestObjective(1, {sym={{"select","questID",22}}})}})
q(22, {g={a.CreateQuestObjective(1, {sym={{"select","questID",21}}})}})
n(99, {g={a.CreateQuestObjective(1, {questID=23})}})
""")
        self.assertEqual(
            {
                g.states[k].node
                for k in g.roots
                if g.states[k].node.startswith("objectiveID:")
            },
            {f"objectiveID:1:questID:{q}" for q in (21, 22, 23)},
        )
        result = analyze(g)
        summary = replay(ROOT, "Standard", g, result["findings"])
        self.assertEqual(summary["status"], "STOPPED")
        self.assertEqual(summary["internalEdges"], 4)
        for case in result["findings"][0]["walks"]:
            for mode in ("direct", "fifo"):
                self.assertEqual(
                    case[mode], {"status": "stopped-at-return", "steps": 4}
                )

    def test_objective_without_owner_cannot_prove_a_stop(self) -> None:
        """An NPC has no quest ID here. Its objective's index cannot identify a repeat."""
        g = fixture("""
n(99,{g={a.CreateQuestObjective(1,{sym={{"select","npcID",99}}})}})
""")
        report = inspect_fixture(g)
        self.assertEqual(report["cycleSafety"], "UNKNOWN")
        self.assertEqual(report["decision"], "UNKNOWN")
        self.assertEqual(report["replay"]["walks"], 0)
        self.assertEqual(len(report["replay"]["missed"]["direct"]), 2)
        self.assertIn("An objective lacks a quest ID", markdown(report))

    def test_objective_provider_inherits_query_evidence(self) -> None:
        """An item enters COST, an object enters OBJECT. Count the shared query once."""
        g = fixture("""
i(9)
q(8,{sym={{"select","itemID",9,99999}},g={
    a.CreateQuestObjective(1,{providers={{"i",9},{"o",7}}})
}})
a.CreateObject(7)
""")
        self.assertEqual(
            linked(g, "objectID:7", "Provider"), ["objectiveID:1:questID:8"]
        )
        self.assertEqual(linked(g, "itemID:9", "Provider"), ["questID:8"])
        report = inspect_fixture(g)
        (finding,) = report["findings"]
        self.assertEqual(finding["graphCompleteness"], "INCOMPLETE")
        self.assertEqual(finding["cycleSafety"], "STOPPED")
        self.assertEqual(g.states[finding["unresolvedState"]].matched_objectives, (1,))
        self.assertEqual(len(report["unresolved"]), 2)
        self.assertEqual(len(unresolved_lookups(report)), 1)
        self.assertIn("1/1. Unresolved lookups · 1.", markdown(report))

    def test_constructor_failures(self) -> None:
        """Never certify a leaf when a new class or untyped child was dropped."""
        with self.assertRaisesRegex(ValueError, "Unmodeled constructor"):
            fixture("a.CreateFutureType(5)")
        with self.assertRaisesRegex(ValueError, "Unmodeled child"):
            fixture("q(6,{g={{itemID=5}}})")

    def test_faction_constructors(self) -> None:
        """Resolve faction data before indexing. A typed header reuses its NPC slot."""
        body = """
i(1)
i(2)
q(7,a.ResolveQuestData({aqd={sym={{"select","itemID",1}}},hqd={sym={{"select","itemID",2}}}}))
h(-3,a.ResolveQuestData({aqd=n(4,{sym={{"select","itemID",1}}}),
    hqd=n(5,{sym={{"select","itemID",2}}}),g={q(8)}}))
"""
        for side, wanted in [("Alliance", "itemID:1"), ("Horde", "itemID:2")]:
            with self.subTest(faction=side):
                model = fixture(body, side)
                self.assertEqual(model.constructors["CreateNPC"], 1)
                self.assertEqual(model.constructors["CreateCustomHeader"], 1)
                self.assertEqual(linked(model, "questID:7"), [wanted])
                self.assertEqual(linked(model, "headerID:-3"), [wanted])
                self.assertEqual(
                    linked(model, "headerID:-3", "Contains"), ["questID:8"]
                )

    def test_cost_only_excludes_resolver_output(self) -> None:
        """A pushed header and derived purchase cannot leak into the cost view."""
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp, "category.lua")
            path.write_text(
                """local _,a=...
a.AddEventHandler("OnBuildDataCache",function()
a.CreateItem(10)
a.CreateItem(20,{sym={{"select","itemID",10},{"modID",7},{"push","headerID",-7}}})
a.CreateItem(30,{cost={{"i",10,1}}})
end)
""",
                encoding="utf-8",
            )
            combined = lua(
                ROOT, "project.lua", "Standard", "Alliance", "sym", str(path)
            )
            direct = lua(ROOT, "project.lua", "Standard", "Alliance", "cost", str(path))
        self.assertTrue(any(row.startswith("D\t") for row in combined))
        self.assertEqual(project(combined, False), project(direct, False))

    def test_lookup_without_item_purchases(self) -> None:
        """An item ID can be searchable even if the class has no purchase filler."""
        g = fixture("""
a.CreateArtifact(5,{itemID=71})
a.CreateAchievementCriteria(50,{itemID=70,achID=40})
i(1,{sym={{"select","itemID",70,71}}})
i(2,{sym={{"select","modItemID",71.005}}})
i(3,{cost={{"i",70,1},{"i",71,1}}})
""")
        self.assertFalse(g.unresolved)
        self.assertEqual(
            linked(g, "itemID:1"), ["artifactID:5", "criteriaID:50:achievementID:40"]
        )
        self.assertEqual(linked(g, "itemID:2"), ["artifactID:5"])
        self.assertFalse(any(e.kind == "Cost" for e in g.steps))
        body = """
a.CreateMount(21,{itemID=41})
a.CreateSpecies(22,{itemID=42})
i(23,{cost={{"i",41,1},{"i",42,1}}})
i(24,{sym={{"select","itemID",41,42}}})
"""
        for db in ("Vanilla", "VanillaSOD", "TBC", "Wrath", "Camelot", "Standard"):
            with self.subTest(database=db):
                g = fixture(body, database=db)
                self.assertEqual(linked(g, "itemID:24"), ["mountID:21", "speciesID:22"])
                expected = 0 if db in ("Vanilla", "VanillaSOD", "TBC") else 2
                self.assertEqual(sum(e.kind == "Cost" for e in g.steps), expected)

    def test_secondary_item_fields(self) -> None:
        """Item selectors and rewards keep the type and variant of their source."""
        g = fixture("""
q(1,{g={a.CreateMount(11,{itemID=501}),a.CreateSpecies(22,{itemID=502}),
    a.CreateRecipe(33,{itemID=503}),a.CreateToy(504),
    a.CreateCharacterUnlockQuest(55,{itemID=505}),
    a.CreateCharacterUnlockSpell(66,{itemID=506})}})
i(7,{sym={{"select","itemID",501,502,503,504,505,506}}})
a.CreateObject(8,{sym={{"gather","itemID",504}}})
i(9,{cost={{"i",503,1}}})
""")
        expected = sorted(
            [
                "mountID:11",
                "speciesID:22",
                "recipeID:33",
                "toyID:504",
                "questID:55",
                "spellID:66",
            ]
        )
        self.assertEqual(linked(g, "itemID:7"), expected)
        self.assertEqual(linked(g, "questID:1", "Reward"), expected)
        self.assertEqual(linked(g, "objectID:8"), ["toyID:504"])
        self.assertEqual(linked(g, "recipeID:33", "Cost"), ["itemID:9"])
        self.assertFalse(g.unresolved)
        self.assertEqual(g.constructors["CreateRecipe"], 1)

    def test_result_not_selector(self) -> None:
        """pop resolves nested sym. A real vendor subroutine selects children only."""
        g = fixture("""
i(2)
i(3)
i(4,{sym={{"select","itemID",2}},g={i(5)}})
i(6,{sym={{"select","itemID",4},{"pop"},{"exclude","itemID",5}}})
n(9,{g={q(10),i(11)}})
i(12,{sym={{"sub","common_vendor",9}}})
h(-1,{symselector=16,g={n(99,{g={i(13,{f=6}),i(14,{f=7})}})}})
i(15,{sym={{"select","symselector",16},{"find","npcID",99},{"pop"},{"where","f",6}}})
i(16,{sym={{"select","npcID",9}}})
""")
        self.assertFalse(g.unresolved)
        self.assertEqual(linked(g, "itemID:6"), ["itemID:2"])
        self.assertEqual(linked(g, "itemID:12"), ["itemID:11", "questID:10"])
        self.assertEqual(linked(g, "itemID:15"), ["itemID:13"])
        self.assertEqual(linked(g, "itemID:16"), ["npcID:9"])
        self.assertIn("select itemID 4 + pop + exclude itemID 5", g.queries.values())

    def test_parent_and_pruned_copy(self) -> None:
        """selectparent uses the owning occurrence. Pruned achievements lose g."""
        g = fixture("""
h(-3,{g={i(30),i(31,{sym={{"selectparent"},{"pop"},{"exclude","itemID",31}}})}})
a.CreateAchievement(40,{g={i(41)}})
a.CreateAchievement(42,{sym={{"meta_achievement",40}}})
i(43,{sym={{"select","achievementID",40}}})
""")
        self.assertEqual(linked(g, "itemID:31"), ["itemID:30"])
        self.assertFalse(g.unresolved)
        targets = {
            g.states[e.source].node: e.target for e in g.steps if e.kind == "Symbolic"
        }
        pruned = targets["achievementID:42"]
        original = targets["itemID:43"]
        self.assertNotEqual(pruned, original)
        self.assertEqual(g.states[pruned].node, g.states[original].node)
        self.assertFalse(any(e.source == pruned for e in g.steps))
        self.assertTrue(any(e.source == original and e.field == "g" for e in g.steps))
        self.assertNotIn(pruned, g.roots)

    def test_object_provider_groupfill(self) -> None:
        """Raw object providers belong to groupfill, never the direct selection."""
        g = fixture("""
a.CreateObject(1)
i(2,{providers={{"o",1}}})
i(3,{sym={{"select","objectID",1},{"groupfill",1},{"pop"}}})
i(4,{sym={{"select","objectID",1}}})
""")
        self.assertFalse(g.unresolved)
        self.assertEqual(linked(g, "objectID:1", "Provider"), ["itemID:2"])
        self.assertEqual(linked(g, "itemID:3"), ["itemID:2"])
        self.assertEqual(linked(g, "itemID:4"), ["objectID:1"])

    def test_real_groupfill(self) -> None:
        """Nested Fill supplies a purchase for pop. A finalized copy cannot refill."""
        g = fixture("""
i(1)
i(2,{cost={{"i",1,3}}})
i(3,{sym={{"select","itemID",1},{"groupfill",1},{"pop"}}})
i(4,{sym={{"select","itemID",1},{"groupfill"}}})
""")
        self.assertFalse(g.unresolved)
        self.assertEqual(linked(g, "itemID:3"), ["itemID:2"])
        leaf = next(
            e.target
            for e in g.steps
            if e.kind == "Symbolic" and g.states[e.source].node == "itemID:4"
        )
        self.assertEqual(g.states[leaf].skip_fill, "2")
        self.assertFalse(g.states[leaf].skip)
        self.assertNotIn(leaf, g.roots)
        self.assertFalse(any(e.source == leaf for e in g.steps))

    def test_query_isolation(self) -> None:
        """The same merge key can own different commands. Missing IDs stay visible."""
        g = fixture("""
i(1)
i(2)
i(3,{sym={{"select","itemID",1,998}}})
i(3,{sym={{"select","itemID",2}}})
i(4,{sym={{"usemodID",7},{"not_a_real_command"}}})
i(1,{modID=7})
i(5,{sym={{"select","itemID",1}}})
i(6,{sym={{"select","itemID",2},{"invtype","INVTYPE_WAIST"}}})
i(7,{sym={{"sub","missing_subroutine"}}})
""")
        self.assertEqual(linked(g, "itemID:3"), ["itemID:1", "itemID:2"])
        self.assertEqual(linked(g, "itemID:5"), ["itemID:1"])
        self.assertEqual(
            {r["target"] for r in g.unresolved},
            {
                "itemID:998",
                "not_a_real_command",
                "GetItemInfoInstant",
                "missing_subroutine",
            },
        )
        self.assertEqual(analyze(g)["graphCompleteness"], "INCOMPLETE")

    def test_complex_replay(self) -> None:
        """A replay uses the projected result, never a fabricated direct selection."""
        g = fixture("""
i(5,{sym={{"select","npcID",6},{"pop"}}})
n(6,{g={i(7,{sym={{"select","itemID",5}}})}})
""")
        result = analyze(g)
        self.assertEqual(len(result["findings"]), 1)
        self.assertEqual(linked(g, "itemID:5"), ["itemID:7"])
        evidence = replay(ROOT, "Standard", g, result["findings"])
        self.assertEqual(evidence["status"], "STOPPED")
        self.assertEqual(evidence["internalEdges"], 2)
        restored = read_model(dump(g, result))
        self.assertEqual(g.queries, restored.queries)
        self.assertEqual(g.constructors, restored.constructors)

    def test_secondary_spells_and_criteria(self) -> None:
        """ATT indexes recipes and mounts by spell, and criteria by achievement."""
        g = fixture("""
a.CreateRecipe(20,{itemID=21})
a.CreateMount(30,{itemID=31})
a.CreateAchievement(40,{g={a.CreateAchievementCriteria(50,{achID=40})}})
i(1,{sym={{"select","spellID",20,30}}})
i(2,{sym={{"partial_achievement",40}}})
i(3,{sym={{"partial_achievement",41}}})
i(4,{providers={{"s",20}}})
""")
        self.assertEqual(linked(g, "itemID:1"), ["mountID:30", "recipeID:20"])
        self.assertEqual(linked(g, "itemID:2"), ["criteriaID:50:achievementID:40"])
        self.assertEqual(linked(g, "recipeID:20", "Provider"), ["itemID:4"])
        self.assertEqual([r["target"] for r in g.unresolved], ["achievementID:41"])

    def test_recursive_pop_and_lookups(self) -> None:
        """A recursive resolver cannot poison the next command or collapse variants."""
        g = fixture("""
i(80,{sym={{"select","itemID",80},{"pop"}}})
i(10)
i(11,{sym={{"select","itemID",10}}})
a.CreateItemSource(22,20)
i(12,{sym={{"select","itemID",20},{"modID",4}}})
i(200385,{modID=4,bonusID=451})
i(13,{sym={{"select","modItemID",200385.00400451,21,22,23}}})
""")
        # The literal in a four-value select and ATT's arithmetic differ
        # by one rounding step on Lua 5.1. Never link an approximate match.
        self.assertIn("resolver limit", {r["reason"] for r in g.unresolved})
        self.assertIn("GetSourceID", {r["target"] for r in g.unresolved})
        self.assertIn(
            "modified ID precision mismatch", {r["reason"] for r in g.unresolved}
        )
        self.assertEqual(linked(g, "itemID:13"), [])
        self.assertEqual(linked(g, "itemID:11"), ["itemID:10"])

    def test_ensemble_and_pushed_header(self) -> None:
        """Ordinary ensemble children are display leaves. Pushed headers keep their children."""
        g = fixture("""
a.CreateEnsemble(1,{g={i(2),a.CreateEnsemble(3)}})
i(4,{cost={{"i",1,3},{"i",2,1}}})
i(5,{sym={{"select","itemID",2},{"push","headerID",-7}}})
""")
        self.assertFalse(g.unresolved)
        self.assertEqual(linked(g, "itemID:1", "Cost"), [])
        self.assertEqual(linked(g, "itemID:2", "Cost"), ["itemID:4"])
        self.assertEqual(linked(g, "itemID:5"), ["headerID:-7"])
        self.assertEqual(linked(g, "headerID:-7", "Contains"), ["itemID:2"])
        children = {
            g.states[e.target].node: e.target
            for e in g.steps
            if e.field == "g" and g.states[e.source].node == "itemID:1"
        }
        self.assertNotIn(children["itemID:2"], g.roots)
        self.assertIn(children["itemID:3"], g.roots)
        self.assertFalse(any(e.source == children["itemID:2"] for e in g.steps))

    def test_inventory_snapshot(self) -> None:
        """Supply only the fourth item API result. A missing row is still unknown."""
        body = """
i(101)
i(102)
i(103)
i(1,{sym={{"select","itemID",101,102},{"invtype","INVTYPE_HEAD"}}})
i(2,{sym={{"select","itemID",103},{"invtype","INVTYPE_HEAD"}}})
"""
        self.assertEqual(
            {r["target"] for r in fixture(body).unresolved}, {"GetItemInfoInstant"}
        )
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp, "Item.test.csv")
            path.write_bytes(b"ID,InventoryType\r\n101,1\r\n102,3\r\n")
            slots, info = inventory(path)
            self.assertEqual(
                info,
                {
                    "file": path.name,
                    "rows": 2,
                    "sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
                },
            )
            g = fixture(body, slots=slots)
            self.assertEqual(linked(g, "itemID:1"), ["itemID:101"])
            self.assertEqual([r["target"] for r in g.unresolved], ["itemID:103"])
            for bad in ["", "1,1\n1,2", "2,999", "2,-1", "0,1", "1,", "2,3,4"]:
                with self.subTest(bad=bad), self.assertRaises(ValueError):
                    path.write_text("ID,InventoryType\n" + bad, encoding="utf-8")
                    inventory(path)
            path.write_text("ID,Name\n1,Head", encoding="utf-8")
            with self.assertRaises(ValueError):
                inventory(path)

    def test_known_cycle_on_partial_graph(self) -> None:
        """A real replay can stop despite an unrelated gap. The gate stays closed."""
        g = fixture("""
i(1,{sym={{"select","itemID",2}}})
i(2,{sym={{"select","itemID",1}}})
i(3,{sym={{"select","itemID",999}}})
""")
        report = inspect_fixture(g)
        self.assertEqual(report["cycleSafety"], "STOPPED")
        self.assertEqual(report["manualCut"], "GAP")
        self.assertEqual(report["graphCompleteness"], "INCOMPLETE")
        self.assertEqual(report["findings"][0]["graphCompleteness"], "COMPLETE")
        self.assertEqual(report["decision"], "UNKNOWN")
        self.assertEqual(status_code(report["decision"]), 2)
        self.assertFalse(report["complete"])
        summary = markdown(report)
        self.assertIn("Graph completeness **INCOMPLETE**", summary)
        self.assertIn("Cycle safety **STOPPED**", summary)
        self.assertIn("no direct target", summary)

    def test_cost_same_hash_does_not_prove_coverage(self) -> None:
        """Distinct item-backed unlocks can share a Quest hash. Neither edge is reached."""
        g = fixture("""
a.CreateCharacterUnlockQuest(55,{itemID=501,providers={{"i",502}}})
a.CreateCharacterUnlockQuest(55,{itemID=502,providers={{"i",501}}})
""")
        result = analyze(g)
        self.assertEqual(result["graphCompleteness"], "COMPLETE")
        self.assertEqual(result["manualCut"], "GAP")
        evidence = replay(ROOT, "Standard", g, result["findings"])
        self.assertEqual(evidence["status"], "UNKNOWN")
        self.assertEqual(evidence["components"], {"UNKNOWN": 1})
        # Both sides of the witness must be distinguishable in Markdown.
        report = dump(g, result)
        self.assertEqual(
            {state_label(report, k) for k in result["findings"][0]["members"]},
            {"questID:55 (itemID 501)", "questID:55 (itemID 502)"},
        )
        for mode in ("direct", "fifo"):
            self.assertEqual(evidence["counts"][mode], {"filtered-by-cost-hash": 2})
            self.assertEqual(len(evidence["missed"][mode]), 2)
