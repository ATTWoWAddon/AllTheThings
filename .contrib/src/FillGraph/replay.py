"""Choose closed walks covering SCC edges, then measure actual Lua 5.1 traversal."""

from __future__ import annotations

from collections import Counter
from collections.abc import Iterator
from pathlib import Path
from typing import Any

from graph import Graph, internal_edges, loop
from projection import lua

MODES = ("direct", "fifo")
STOPS = {"stopped-at-return", "stopped-at-earlier-identity"}
OUTCOMES = STOPS | {
    "reexpanded",
    "ended-earlier",
    "filtered-by-cost-hash",
    "entered-without-attachment",
}


def walks(model: Graph, indexes: list[int]) -> Iterator[list[int]]:
    """Cover each internal edge without enumerating all simple cycles.

    Start with a dynamic filler, never a static child whose subtree would
    need to contain its parent at construction time. A hash guard may stop
    earlier, so keep scheduling edges beyond the first repeated entity.
    """
    internal = internal_edges(model, indexes)
    pending = set(indexes)
    for index in indexes:
        if index not in pending:
            continue
        route = loop(model, internal, index)
        # A missing owner or unreconstructable hash cannot establish a
        # stop. Leave these edges uncovered without blocking other walks.
        if any(
            ":occurrence:" in row.node or row.hash_context is None
            for row in (model.states[model.steps[i].source] for i in route)
        ):
            continue
        if model.steps[index].field == "g":
            starts = [j for j, i in enumerate(route) if model.steps[i].field != "g"]
            if not starts:
                # Do not feed an already cyclic table into recursive Lua cloning.
                # Any unreplayed edge makes the measured coverage incomplete.
                continue
            j = starts[-1]
            route = route[j:] + route[:j]
        seen = set()
        for i in route:
            node = model.states[model.steps[i].source].node
            if node in seen:
                break
            seen.add(node)
            pending.discard(i)
        yield route


def encode(model: Graph, route: list[int]) -> str:
    """Serialize the selected steps as data, retaining variant and clone flags."""
    fields = []
    for i in route:
        step = model.steps[i]
        row = model.states[step.source]
        if row.skip is not False or row.hash_context is None:
            raise ValueError("Witness crosses a stopped or unknown row")
        node = row.node + (f":itemID:{row.item}" if row.item else "")
        # Carry the incoming objective set apart from the returning Thing.
        # COST needs the actual objective hits to select the quest's children.
        matches = model.states[step.target].matched_objectives
        selection = "," + ":".join(map(str, matches)) if matches else ""
        # Restore fields on the ATT object, never on the key used to
        # recognize an earlier occurrence of the same Thing.
        # The replay builds fresh objects without their original parents.
        # Restore OBJECT restrictions on both the source and its candidate.
        values = dict(row.hash_context)
        # OBJECT reads the lookup field on the cloned group, including
        # quests and encounters whose return identity uses a different key.
        if row.object_id is not None:
            values["objectID"] = row.object_id
        if row.object_difficulty is not None:
            values["difficultyID"] = row.object_difficulty
        context = "".join(
            f"|{name}="
            + (":".join(map(str, value)) if isinstance(value, tuple) else str(value))
            for name, value in values.items()
        )
        fields.append(
            f"{node},{step.field},{int(row.nomerge)},{row.skip_fill}{selection}{context}"
        )
    return "\t".join(fields)


def component_safety(finding: dict[str, Any]) -> str:
    """Classify only the known internal edges, including off-witness branches."""
    cases = finding["walks"]
    if any(c[m]["status"] == "reexpanded" for c in cases for m in MODES):
        return "VIOLATION"
    if any(
        c["direct"] != c["fifo"] or c["direct"]["status"] not in STOPS for c in cases
    ):
        return "UNKNOWN"
    reached = {i for c in cases for i in c["edges"][: c["direct"]["steps"]]}
    return "STOPPED" if reached == set(finding["internalEdges"]) else "UNKNOWN"


def replay(
    root: Path, database: str, model: Graph, findings: list[dict[str, Any]]
) -> dict[str, Any]:
    """Measure actual edge coverage in both modes. A stopped walk is not a proof."""
    cases = []
    all_edges = set()
    for finding in findings:
        edges = finding["internalEdges"]
        all_edges.update(edges)
        finding["walks"] = [{"edges": route} for route in walks(model, edges)]
        cases.extend(finding["walks"])
    reached: dict[str, set[int]] = {mode: set() for mode in MODES}
    counts: dict[str, Counter[str]] = {mode: Counter() for mode in MODES}
    if cases:
        data = "".join(encode(model, case["edges"]) + "\n" for case in cases)
        for line in lua(root, "replay.lua", database, stdin=data):
            raw, mode, outcome, n = line.split("\t")
            if (
                not 1 <= int(raw) <= len(cases)
                or mode not in MODES
                or outcome not in OUTCOMES
            ):
                raise ValueError(f"Unknown replay result: {line}")
            case = cases[int(raw) - 1]
            if mode in case or not 0 <= int(n) <= len(case["edges"]):
                raise ValueError(f"Invalid replay result: {line}")
            case[mode] = {"status": outcome, "steps": int(n)}
            counts[mode][outcome] += 1
            reached[mode].update(case["edges"][: int(n)])
    if any(sum(c.values()) != len(cases) for c in counts.values()):
        raise ValueError("Incomplete replay output")
    differences = sum(c["direct"] != c["fifo"] for c in cases)
    missed = {mode: sorted(all_edges - seen) for mode, seen in reached.items()}
    for finding in findings:
        finding["cycleSafety"] = component_safety(finding)
    safety = Counter(f["cycleSafety"] for f in findings)
    status = "STOPPED" if findings else "NONE"
    if safety["VIOLATION"]:
        status = "VIOLATION"
    elif safety["UNKNOWN"]:
        status = "UNKNOWN"
    return {
        "components": safety,
        "status": status,
        "walks": len(cases),
        "internalEdges": len(all_edges),
        "counts": counts,
        "missed": missed,
        "modeDifferences": differences,
    }
