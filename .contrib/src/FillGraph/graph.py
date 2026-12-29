"""Finite Fill models. Only a true skipFull removes steps from this graph."""

from __future__ import annotations

from collections import deque
from dataclasses import dataclass, field
from math import isfinite
from typing import Any, NamedTuple

# Only these classes need extra CreateHash inputs beyond the node and backing
# item. Keep them on the occurrence so they never split a returning Thing.
HASH_FIELDS = {
    "npcID": {"difficultyID"},
    "creatureID": {"difficultyID"},
    "encounterID": {"npcID", "difficultyID", "cr", "crs"},
    "difficultyID": {"instanceID", "headerID"},
    "headerID": {"c", "r", "races"},
}
HashContext = tuple[tuple[str, int | float | tuple[int, ...]], ...]


def hash_context(node: str, data: Any) -> HashContext | None:
    """Validate projected or saved fields. Null means no reliable replay."""
    if data is None:
        return None
    allowed = HASH_FIELDS.get(node.partition(":")[0], set())
    if not isinstance(data, dict) or not data.keys() <= allowed:
        raise ValueError(f"Invalid hash context for {node}")
    if any(
        a in data and b in data
        for a, b in (("cr", "crs"), ("instanceID", "headerID"), ("r", "races"))
    ):
        raise ValueError(f"Conflicting hash inputs for {node}")
    fields: list[tuple[str, int | float | tuple[int, ...]]] = []
    for name, value in sorted(data.items()):
        if name in {"crs", "c", "races"}:
            if (
                not isinstance(value, list)
                or not value
                or (name == "crs" and len(value) > 3)
                or any(type(i) is not int for i in value)
            ):
                raise ValueError(f"Invalid hash list {name} for {node}")
            # ATT concatenates IDs in traversal order, including repeats.
            value = tuple(value)
        elif type(value) is not int and not (
            name == "headerID" and type(value) is float and isfinite(value)
        ):
            raise ValueError(f"Invalid hash field {name} for {node}")
        fields.append((name, value))
    return tuple(fields)


@dataclass(frozen=True, slots=True)
class Row:
    """One expansion state. Several states can represent the same Thing."""

    node: str
    skip: bool | None
    required_open: bool = False
    required_stop: bool = False
    nomerge: bool = False
    skip_fill: str = "-"
    item: int = 0
    # Only a COST entry through matching objectives restricts the quest's g.
    # This is expansion context, never part of the quest's node identity.
    matched_objectives: tuple[int, ...] = ()
    # An empty tuple is a known absence of modifiers. None is inconclusive.
    hash_context: HashContext | None = ()
    # Effective restriction at an OBJECT endpoint, independent of CreateHash.
    # None permits any difficulty. Uncertain lookups stay in unresolved.
    object_difficulty: int | None = None
    # A secondary OBJECT selector never replaces the primary node identity.
    # Primary objects already carry their ID in node.
    object_id: int | None = None


class Step(NamedTuple):
    """State endpoints stay separate from identity and the lookup that linked them."""

    source: str
    target: str
    kind: str
    field: str
    origin: str = "ParserDB"


@dataclass
class Graph:
    """One view and phase. Missing transitions prevent a coverage certificate."""

    view: str
    states: dict[str, Row] = field(default_factory=dict)
    roots: list[str] = field(default_factory=list)
    steps: list[Step] = field(default_factory=list)
    unresolved: list[dict[str, str]] = field(default_factory=list)
    complete: bool = True
    queries: dict[str, str] = field(default_factory=dict)
    constructors: dict[str, int] = field(default_factory=dict)

    def validate(self) -> None:
        """Reject inconsistent models before interpreting a missing edge as a leaf."""
        if (
            not isinstance(self.view, str)
            or not self.view
            or not self.roots
            or not self.states
        ):
            raise ValueError("A view, states and at least one entry are required")
        if type(self.complete) is not bool or any(
            not isinstance(u, dict) for u in self.unresolved
        ):
            raise ValueError("Invalid scope or unresolved evidence")
        if any(r not in self.states for r in self.roots):
            raise ValueError("Unknown entry state")
        for key, row in self.states.items():
            if (
                not isinstance(key, str)
                or not key
                or not isinstance(row.node, str)
                or not row.node
            ):
                raise ValueError(f"Missing state or identity at {key}")
            if row.skip is not None and type(row.skip) is not bool:
                raise ValueError(f"Bad skipFull at {key}")
            if row.object_id is not None and (
                type(row.object_id) is not int
                or row.object_id <= 0
                or row.node.startswith("objectID:")
            ):
                raise ValueError(f"Invalid secondary objectID at {key}")
            if (
                row.object_difficulty is not None
                and type(row.object_difficulty) is not int
            ):
                raise ValueError(f"Invalid OBJECT difficulty at {key}")
            if any(
                type(x) is not bool
                for x in (row.required_open, row.required_stop, row.nomerge)
            ):
                raise ValueError(f"Non-boolean requirement at {key}")
            if row.required_open and row.required_stop:
                raise ValueError(f"Contradictory requirements at {key}")
            if row.matched_objectives and (
                any(type(i) is not int or i < 1 for i in row.matched_objectives)
                or tuple(sorted(set(row.matched_objectives))) != row.matched_objectives
            ):
                raise ValueError(f"Invalid matched objectives at {key}")
        for edge in self.steps:
            if edge.source not in self.states or edge.target not in self.states:
                raise ValueError(f"Unknown endpoint in {edge}")
            if not all(isinstance(x, str) and x for x in edge):
                raise ValueError(f"Incomplete step {edge}")
            # Imported models and baselines must not contain an OBJECT edge
            # which the two recorded restrictions would have ruled out.
            if edge.field == "providers.object":
                row = self.states[edge.source]
                if not row.node.startswith("objectID:") and row.object_id is None:
                    raise ValueError(f"Missing secondary objectID in {edge}")
                source = row.object_difficulty
                target = self.states[edge.target].object_difficulty
                if source is not None and target is not None and source != target:
                    raise ValueError(f"Conflicting OBJECT difficulties in {edge}")
        self.roots = sorted(set(self.roots))
        self.steps.sort()


# Keep the local index of every edge, including parallel edges with different evidence.
Adjacency = dict[str, list[int]]
Parents = dict[str, int | None]


def reachable(
    model: Graph, out: Adjacency, stopped: set[str]
) -> tuple[Parents, Adjacency]:
    """Start a BFS at every allowed entry. A stopped row remains visible."""
    parents: Parents = dict.fromkeys(model.roots)
    todo = deque(model.roots)
    live = {}
    while todo:
        key = todo.popleft()
        live[key] = [] if key in stopped else out[key]
        for i in live[key]:
            child = model.steps[i].target
            if child not in parents:
                parents[child] = i
                todo.append(child)
    return parents, live


def components(model: Graph, live: Adjacency) -> tuple[list[list[str]], list[str]]:
    """Iterative Kosaraju on the reachable subgraph, including single-node loops.

    The finish order also gives a bottom-up order for a DAG certificate.
    """
    reverse: dict[str, list[str]] = {v: [] for v in live}
    for u, indexes in live.items():
        for i in indexes:
            reverse[model.steps[i].target].append(u)
    seen: set[str] = set()
    order = []
    for root in live:
        if root in seen:
            continue
        seen.add(root)
        stack = [(root, iter(live[root]))]
        while stack:
            v, edges = stack[-1]
            index = next(edges, None)
            if index is None:
                order.append(v)
                stack.pop()
            else:
                w = model.steps[index].target
                if w not in seen:
                    seen.add(w)
                    stack.append((w, iter(live[w])))
    seen.clear()
    cycles = []
    for root in reversed(order):
        if root in seen:
            continue
        seen.add(root)
        todo, group = [root], []
        while todo:
            v = todo.pop()
            group.append(v)
            for w in reverse[v]:
                if w not in seen:
                    seen.add(w)
                    todo.append(w)
        if len(group) > 1 or root in reverse[root]:
            cycles.append(sorted(group))
    return sorted(cycles), order


def path(model: Graph, parents: Parents, end: str) -> list[int]:
    """Recover a path of local edge indexes from a BFS predecessor tree."""
    result = []
    while (i := parents[end]) is not None:
        result.append(i)
        end = model.steps[i].source
    return result[::-1]


def loop(model: Graph, internal: Adjacency, first: int) -> list[int]:
    """Close a chosen edge by a shortest path inside its SCC, without recursion."""
    start, end = model.steps[first].target, model.steps[first].source
    prev: Parents = {start: None}
    todo = deque([start])
    while todo and end not in prev:
        for i in internal[todo.popleft()]:
            child = model.steps[i].target
            if child not in prev:
                prev[child] = i
                todo.append(child)
    if end not in prev:
        raise ValueError("Missing return path in a cyclic component")
    return [first, *path(model, prev, end)]


def internal_edges(model: Graph, indexes: list[int]) -> Adjacency:
    """Index all internal steps, never only those in the displayed witness."""
    out: Adjacency = {}
    for i in indexes:
        out.setdefault(model.steps[i].source, []).append(i)
    return out


def incomplete_paths(model: Graph, live: Adjacency, uncertain: set[str]) -> Parents:
    """Find a shortest route to missing evidence in the open graph.

    One reverse BFS covers every SCC. A stopped row cannot pass its missing
    outgoing lookups back to its ancestors. Keep unknown flags as endpoints.
    """
    missing = {
        row["state"]
        for row in model.unresolved
        if row.get("state") in live and model.states[row["state"]].skip is not True
    }
    seeds = (missing | uncertain) & live.keys()
    if not seeds:
        return {}
    incoming: Adjacency = {}
    for edges in live.values():
        for i in edges:
            incoming.setdefault(model.steps[i].target, []).append(i)
    via: Parents = dict.fromkeys(sorted(seeds))
    todo = deque(via)
    while todo:
        for i in incoming.get(todo.popleft(), ()):
            source = model.steps[i].source
            if source not in via:
                via[source] = i
                todo.append(source)
    return via


def analyze(model: Graph) -> dict[str, Any]:
    """Check both obligations and the skipFull-only cut, independently of hashes.

    Close unknown flags for definite witnesses. Open them for possible reachability
    so an unobserved flag cannot prove a required path unreachable.
    """
    model.validate()
    out: Adjacency = {k: [] for k in model.states}
    for i, edge in enumerate(model.steps):
        out[edge.source].append(i)
    stopped = {k for k, r in model.states.items() if r.skip is True}
    unknown = {k for k, r in model.states.items() if r.skip is None}
    keep = {k for k, r in model.states.items() if r.required_open}
    stop = {k for k, r in model.states.items() if r.required_stop}
    parents, live = reachable(model, out, stopped | unknown)
    possible = reachable(model, out, stopped)[1] if unknown else live
    uncertain = unknown & (possible.keys() | keep | stop)
    missing = not model.complete or bool(model.unresolved)
    blocked = (keep & stopped) | (set() if missing else keep - possible.keys())
    unguarded = stop - stopped - unknown
    cycles, order = components(model, live)
    position = {k: i for i, k in enumerate(live)}
    findings = []
    via = incomplete_paths(model, live, uncertain) if cycles else {}
    unlocated = not model.complete or any(
        row.get("state") not in model.states for row in model.unresolved
    )
    for group in cycles:
        members = set(group)
        edges = [i for k in group for i in live[k] if model.steps[i].target in members]
        entry = min(group, key=position.__getitem__)
        inside = internal_edges(model, edges)
        # Report the reach of missing information independently of whether
        # the known cycle was stopped under the two Lua runners.
        gap = next((v for v in group if v in via), None)
        route = []
        while gap is not None and (next_edge := via[gap]) is not None:
            route.append(next_edge)
            gap = model.steps[next_edge].target
        findings.append(
            {
                "graphCompleteness": "INCOMPLETE" if unlocated or gap else "COMPLETE",
                "unresolvedState": gap,
                "unresolvedPath": route,
                "members": group,
                "internalEdges": edges,
                "entry": entry,
                "prefix": path(model, parents, entry),
                "cycle": loop(model, inside, inside[entry][0]),
            }
        )
    # Keep known gaps even when another part of the view is incomplete.
    status = "COVERED"
    if blocked or unguarded:
        status = "VIOLATION"
    elif missing or uncertain:
        status = "UNKNOWN"
    elif findings:
        status = "GAP"
    result: dict[str, Any] = {
        "status": status,
        "graphCompleteness": "INCOMPLETE" if missing or uncertain else "COMPLETE",
        # A definite cycle remains a gap even in a partial projection.
        "manualCut": "GAP" if findings and status != "VIOLATION" else status,
        "reachable": len(live),
        "stopped": sorted(stopped & live.keys()),
        "requiredOpenMissing": sorted(blocked),
        "requiredStopMissing": sorted(unguarded),
        "unknownFlags": sorted(uncertain),
        "complete": not (missing or uncertain),
        "findings": findings,
    }
    if status == "COVERED":
        # Every remaining step strictly decreases this integer, including steps
        # to visible stopped leaves. This certifies only the supplied model.
        rank: dict[str, int] = {}
        for key in order:
            rank[key] = max(
                (rank[model.steps[i].target] + 1 for i in live[key]), default=0
            )
        result["rank"] = rank
    return result
