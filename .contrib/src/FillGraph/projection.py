"""Build a bounded view of generated ATT categories, without invoking the Parser."""

from __future__ import annotations

import csv
import hashlib
import io
import json
import re
import subprocess
from collections import Counter, defaultdict
from dataclasses import replace
from pathlib import Path
from typing import Any
from xml.etree import ElementTree

from graph import Graph, Row, Step, hash_context

TOOL = Path(__file__).resolve().parent
ROOT = TOOL.parents[2]
PHASES = {
    "Standard": "MID",
    "Camelot": "FOREVER",
    "Vanilla": "CLASSIC",
    "VanillaSOD": "SEASON_OF_DISCOVERY",
    "TBC": "TBC",
    "Wrath": "WRATH",
    "Cata": "CATA",
    "Mists": "MOP",
}
PURCHASE = {
    "cost": "Cost",
    "providers": "Provider",
    "providers.object": "Provider",
    "qs": "QuestStarter",
    "qss": "QuestStarter",
}
VARIANTS = ("modID", "bonusID", "extraID", "rank")
# Headers can have negative or fractional IDs. The Parser also generates
# negative criterion IDs. An owner or an explicit location is mandatory
# for the two kinds of local index emitted by project.lua.
NODE = re.compile(r"[a-zA-Z]+ID:-?\d+(?:\.\d+)?")
OWNED_NODES = {
    "objectiveID": re.compile(r"objectiveID:\d+:(?:questID|occurrence):\d+"),
    "criteriaID": re.compile(r"criteriaID:-?\d+:(?:achievementID|occurrence):\d+"),
}


def lua(root: Path, script: str, *args: str, stdin: str = "") -> list[str]:
    """Execute only Lua 5.1. Never consume a partial or timed-out projection."""
    result = subprocess.run(
        ["lua5.1", str(TOOL / script), *args],
        cwd=root,
        text=True,
        input=stdin,
        encoding="utf-8",
        capture_output=True,
        check=False,
        timeout=90,
    )
    if result.returncode or result.stderr:
        raise ValueError(f"{script} failed: {result.stderr.strip()[:900]}")
    return result.stdout.splitlines()


def categories(root: Path, database: str) -> tuple[list[str], list[str]]:
    """Check the manifest so a sparse or missing input cannot look like an empty DAG."""
    folder = Path("db", database)
    manifest = ElementTree.parse(root / folder / "Database.xml")
    paths = {
        folder / name
        for node in manifest.getroot()
        if (name := node.get("file", "").replace("\\", "/")).startswith("Categories/")
    }
    disk = {p.relative_to(root) for p in (root / folder / "Categories").glob("*.lua")}
    if not paths or paths != disk:
        raise ValueError(
            f"Category files disagree with {folder}/Database.xml: {sorted(paths ^ disk)[:3]}"
        )
    visible, hidden = [], []
    for path in sorted(paths):
        text = (root / path).read_text(encoding="utf-8-sig")
        if '"OnBuildDataCache"' in text:
            visible.append(path.as_posix())
        elif '"OnBuildHiddenDataCache"' in text:
            hidden.append(path.as_posix())
        else:
            raise ValueError(f"Unrecognized category handler in {path}")
    if not visible:
        raise ValueError("No visible categories")
    return visible, hidden


def objective_purchases(
    graph: Graph, hits: dict[tuple[str, str], set[tuple[str, int]]]
) -> dict[tuple[str, str], str]:
    """Materialize COST's filtered copies after all quest steps are available.

    One collectible can pay for several objectives on the same quest. Share a
    filtered state only for the same original occurrence and set of indices.
    Return one payer per copy for the OBJECT lookup on its retained children.
    Direct selection and other purchases keep their own children.
    """
    selected: dict[tuple[str, str], str] = {}
    if not hits:
        return selected
    copies: dict[str, list[str]] = defaultdict(list)
    for (source, quest), matches in hits.items():
        indices = tuple(sorted({index for _, index in matches}))
        key = quest + "@objectives@" + ":".join(map(str, indices))
        if key not in graph.states:
            graph.states[key] = replace(graph.states[quest], matched_objectives=indices)
            copies[quest].append(key)
            selected[source, quest] = key
            if quest in graph.queries:
                graph.queries[key] = graph.queries[quest]
        for field in sorted({field for field, _ in matches}):
            graph.steps.append(
                Step(source, key, PURCHASE[field], field, "RuntimeDerived")
            )

    # Costs.lua prunes only direct objective children. Rewards and dynamic
    # steps still apply to the copy, as do any unresolved symbolic lookups.
    extra = []
    for step in graph.steps:
        for key in copies.get(step.source, ()):
            node = graph.states[step.target].node
            if (
                step.field == "g"
                and node.startswith("objectiveID:")
                and int(node.split(":", 2)[1])
                not in graph.states[key].matched_objectives
            ):
                continue
            extra.append(step._replace(source=key, origin="RuntimeDerived"))
    graph.steps.extend(extra)
    graph.unresolved.extend(
        {**gap, "state": key}
        for gap in list(graph.unresolved)
        for key in copies.get(gap["state"], ())
    )
    return selected


def object_provider(
    graph: Graph,
    key: str,
    child: str,
    origin: str,
    source_id: str,
    target_id: str,
    children: str,
) -> None:
    """Record a provider or lookup gap only on the occurrence that ran OBJECT."""
    # A known difficulty mismatch rules out a candidate even
    # when its direct-child hash could not be reconstructed.
    if children not in {"open", "unknown"}:
        raise ValueError(f"Unknown OBJECT child check: {children}")
    unknown_difficulty = "?" in (source_id, target_id)
    if (
        not unknown_difficulty
        and "-" not in (source_id, target_id)
        and source_id != target_id
    ):
        return
    if unknown_difficulty or children == "unknown":
        graph.unresolved.append(
            {
                "state": key,
                "field": "providers.object",
                "reason": "unknown OBJECT difficulty"
                if unknown_difficulty
                else "unknown OBJECT child hash",
                "target": graph.states[child].node,
                "command": "OBJECT",
            }
        )
        return
    for endpoint, value in ((key, source_id), (child, target_id)):
        if value != "-":
            graph.states[endpoint] = replace(
                graph.states[endpoint], object_difficulty=int(value)
            )
    graph.steps.append(Step(key, child, "Provider", "providers.object", origin))


def project(lines: list[str], symbolic: bool) -> Graph:
    """Index direct occurrences first, then join lookups without merging their children.

    A location and ordinal distinguish occurrences. ID plus relevant variants
    identify a Thing even if the merge hash changes or the incoming edge differs.
    """
    graph = Graph("direct-cost-sym" if symbolic else "direct-cost")
    occurrences: Counter[str] = Counter()
    keys: dict[str, str] = {}
    constructors: Counter[str] = Counter()
    ensembles: set[str] = set()
    derived: set[str] = set()
    hits: dict[tuple[str, str], set[tuple[str, int]]] = defaultdict(set)
    objects: list[tuple[str, str, str, list[str]]] = []
    links = []
    for line in lines:
        kind, index, *data = line.split("\t")
        if kind not in ("N", "D"):
            links.append((kind, index, data))
            continue
        if kind == "D" and not symbolic:
            # Tests and callers may request the cost-only subgraph of a
            # combined stream. Do not retain derived results or their steps.
            derived.add(index)
            continue
        (
            node,
            at,
            skip,
            fresh,
            skip_fill,
            *variants,
            item,
            object_id,
            constructor,
            context,
        ) = data
        if (
            index in keys
            or skip not in {"0", "1"}
            or fresh not in {"0", "1"}
            or skip_fill not in {"-", "true", "1", "2"}
            or not OWNED_NODES.get(node.partition(":")[0], NODE).fullmatch(node)
            or (kind == "N" and not re.fullmatch("Create[A-Za-z]+", constructor))
        ):
            raise ValueError(f"Unexpected occurrence: {line}")
        if kind == "D":
            # A synthetic parent or a modified clone is a separate state even
            # if its Thing also occurs in a direct category.
            base = keys[constructor] if constructor != "0" else node
            at = f"{keys[at]}@result@{base}"
            derived.add(index)
            if constructor in ensembles:
                ensembles.add(index)
        else:
            constructors[constructor] += 1
            if constructor in ("CreateEnsemble", "CreateEnsembleSpell"):
                ensembles.add(index)
        occurrences[at] += 1
        key = keys[index] = f"{at}#{occurrences[at]}"
        for field, value in zip(VARIANTS, variants, strict=True):
            # ATT appends a zero rank to its hash. The other three
            # item modifiers retain their existing zero-as-absent encoding.
            if field == "rank" and value == "-":
                continue
            if not value.isdecimal():
                raise ValueError(f"Invalid {field} in {line}")
            if field == "rank" or value != "0":
                node += f":{field}:{value}"
        if object_id == "?":
            graph.unresolved.append(
                {
                    "state": key,
                    "field": "providers.object",
                    "reason": "unknown OBJECT selector",
                    "target": "objectID",
                    "command": "OBJECT",
                }
            )
        graph.states[key] = Row(
            node,
            skip == "1",
            nomerge=fresh == "1",
            skip_fill=skip_fill,
            item=int(item),
            object_id=None if object_id in {"-", "?"} else int(object_id),
            hash_context=hash_context(node, json.loads(context)) if context else (),
        )
        # Each row may be selected independently. A previous Fill does not
        # carry its Included table into the next one.
        if kind == "N":
            graph.roots.append(key)

    graph.constructors = dict(constructors)
    for kind, index, data in links:
        if not symbolic and (kind in ("Q", "S", "U", "P") or index in derived):
            continue
        key = keys[index]
        origin = "RuntimeDerived" if index in derived else "ParserDB"
        if kind in ("G", "S"):
            target = data[0]
            child = keys[target]
            if target in derived:
                origin = "RuntimeDerived"
            # Fill.lua only descends from an ensemble into another ensemble.
            # Keep the displayed item without giving this copy an entry.
            if index in ensembles and target not in ensembles:
                leaf = key + "@display@" + child
                graph.states[leaf] = graph.states[child]
                child = leaf
                origin = "RuntimeDerived"
        if kind == "G":
            reward = graph.states[key].node.startswith("questID:") and (
                graph.states[child].node.startswith(
                    ("itemID:", "currencyID:", "sourceID:")
                )
                or graph.states[child].item != 0
            )
            graph.steps.append(
                Step(key, child, "Reward" if reward else "Contains", "g", origin)
            )
        elif kind == "O":
            parent, field, objective = data
            hits[key, keys[parent]].add((field, int(objective)))
        elif kind == "R":
            target, field, *filters = data
            child = keys[target]
            if field == "providers.object":
                # Wait for the COST copies. Each has its own direct children.
                objects.append((key, child, origin, filters))
                continue
            if filters:
                raise ValueError(f"Unexpected purchase fields: {data}")
            graph.steps.append(Step(key, child, PURCHASE[field], field, origin))
        elif kind == "P":
            ref, stop, leaf_stop, context = data
            if stop not in ("0", "1") or leaf_stop not in ("0", "1"):
                raise ValueError("Missing popout observation")
            # Only a new popout constructs this header. Its copied children
            # are separate states and cannot invoke OnNewPopoutGroup.
            root, head = key + "@popout", key + "@references"
            if root not in graph.states:
                graph.roots.append(root)
                graph.states[root] = graph.states[key]
                graph.states[head] = Row(
                    "header:references", stop == "1", required_stop=True
                )
                graph.steps.append(
                    Step(root, head, "Header", "references", "RuntimeDerived")
                )
            child = root + "@" + keys[ref]
            # A reference copy belongs to the new header. Its inherited
            # hash inputs need not match those of the original row.
            reference = graph.states[keys[ref]]
            graph.states[child] = replace(
                reference,
                skip=leaf_stop == "1",
                hash_context=hash_context(reference.node, json.loads(context))
                if context
                else (),
            )
            graph.steps.append(
                Step(head, child, "SourceReference", "sym", "RuntimeDerived")
            )
        elif kind in ("U", "S", "Q"):
            if kind == "Q":
                (query,) = data
                graph.queries[key] = query
            elif kind == "U":
                reason, target = data
                graph.unresolved.append(
                    {
                        "state": key,
                        "field": "sym",
                        "reason": reason,
                        "target": target,
                        "command": graph.queries[key],
                    }
                )
            else:
                # Symlink.lua chose the final occurrence. Rejoining on the
                # selected ID would lose filters, modifiers and pop semantics.
                _, field = data
                graph.steps.append(Step(key, child, "Symbolic", field, origin))
        else:
            raise ValueError(f"Unknown projection record: {kind}")
    selected = objective_purchases(graph, hits)
    for key, child, origin, filters in objects:
        source_id, target_id, children, via = filters
        if via != "-":
            # Several payments can produce the same filtered copy. Resolve
            # it only once, excluding payers omitted in cost-only mode.
            if not symbolic and via in derived:
                continue
            pair = (keys[via], key)
            if pair not in selected:
                continue
            key = selected[pair]
            origin = "RuntimeDerived"
        object_provider(graph, key, child, origin, source_id, target_id, children)
    return graph


# GetItemInfoInstant's fourth result uses ItemEquipLoc tokens. These are
# zero-based DB2 InventoryType values, not character equipment slot numbers.
# https://warcraft.wiki.gg/wiki/Enum.InventoryType
INVENTORY_TYPES = (
    "NON_EQUIP_IGNORE",  # 0
    "HEAD",  # 1
    "NECK",  # 2
    "SHOULDER",  # 3
    "BODY",  # 4
    "CHEST",  # 5
    "WAIST",  # 6
    "LEGS",  # 7
    "FEET",  # 8
    "WRIST",  # 9
    "HAND",  # 10
    "FINGER",  # 11
    "TRINKET",  # 12
    "WEAPON",  # 13
    "SHIELD",  # 14
    "RANGED",  # 15
    "CLOAK",  # 16
    "2HWEAPON",  # 17
    "BAG",  # 18
    "TABARD",  # 19
    "ROBE",  # 20
    "WEAPONMAINHAND",  # 21
    "WEAPONOFFHAND",  # 22
    "HOLDABLE",  # 23
    "AMMO",  # 24
    "THROWN",  # 25
    "RANGEDRIGHT",  # 26
    "QUIVER",  # 27
    "RELIC",  # 28
    "PROFESSION_TOOL",  # 29
    "PROFESSION_GEAR",  # 30
    "EQUIPABLESPELL_OFFENSIVE",  # 31
    "EQUIPABLESPELL_UTILITY",  # 32
    "EQUIPABLESPELL_DEFENSIVE",  # 33
    "EQUIPABLESPELL_WEAPON",  # 34
)


def inventory(path: Path) -> tuple[str, dict[str, str | int]]:
    """Pass the optional Retail Item table as data only. Never infer from f."""
    content = path.read_bytes()
    table = csv.DictReader(io.StringIO(content.decode("utf-8-sig")), strict=True)
    fields = table.fieldnames or []
    if fields.count("ID") != 1 or fields.count("InventoryType") != 1:
        raise ValueError("Expected a Wago Item CSV with ID and InventoryType")
    rows: dict[int, int] = {}
    for row in table:
        if None in row or not row.get("ID") or not row.get("InventoryType"):
            raise ValueError(f"Missing or extra Item column at row {table.line_num}")
        item = int(row["ID"])
        slot = int(row["InventoryType"])
        if item <= 0 or item in rows or not 0 <= slot < len(INVENTORY_TYPES):
            raise ValueError(f"Invalid or duplicate Item row {table.line_num}")
        rows[item] = slot
    if not rows:
        raise ValueError("Empty Item table")
    text = "".join(
        f"{item}\tINVTYPE_{INVENTORY_TYPES[slot]}\n" for item, slot in rows.items()
    )
    return text, {
        "file": path.name,
        "sha256": hashlib.sha256(content).hexdigest(),
        "rows": len(rows),
    }


def load(
    root: Path,
    database: str,
    faction: str,
    symbolic: bool,
    retail_items: Path | None = None,
) -> tuple[Graph, dict[str, Any]]:
    """Run constructors for one faction. The view intentionally excludes hidden categories."""
    files, excluded = categories(root, database)
    inputs: dict[str, Any] = {"categories": files, "hidden": excluded}
    data = ""
    mode = "sym" if symbolic else "cost"
    if retail_items and database == "Standard" and symbolic:
        data, inputs["retailItems"] = inventory(retail_items)
        mode = "sym-items"
    lines = lua(root, "project.lua", database, faction, mode, *files, stdin=data)
    graph = project(lines, symbolic)
    if data:
        graph.view = "direct-cost-sym-items"
    return graph, inputs
