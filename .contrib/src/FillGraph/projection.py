"""Build a bounded view of generated ATT categories, without invoking the Parser."""

from __future__ import annotations

import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path
from xml.etree import ElementTree

from graph import Graph, Row, Step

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


def project(lines: list[str], symbolic: bool) -> Graph:
    """Index direct occurrences first, then join lookups without merging their children.

    A location and ordinal distinguish occurrences. ID plus relevant variants
    identify a Thing even if the merge hash changes or the incoming edge differs.
    """
    graph = Graph("direct-cost-sym" if symbolic else "direct-cost")
    occurrences: Counter[str] = Counter()
    keys: dict[str, str] = {}
    matches: dict[str, list[str]] = defaultdict(list)
    links = []
    for line in lines:
        kind, index, *data = line.split("\t")
        if kind != "N":
            links.append((kind, index, data))
            continue
        node, at, skip, fresh, skip_fill, *variants, item = data
        if (
            index in keys
            or skip not in {"0", "1"}
            or fresh not in {"0", "1"}
            or skip_fill not in {"-", "true", "1", "2"}
            or not re.fullmatch(r"(item|quest|currency|source|object)ID:\d+", node)
        ):
            raise ValueError(f"Unexpected occurrence: {line}")
        occurrences[at] += 1
        key = keys[index] = f"{at}#{occurrences[at]}"
        matches[node].append(key)
        if int(item):
            matches[f"itemID:{item}"].append(key)
        for field, value in zip(VARIANTS, variants, strict=True):
            if not value.isdecimal():
                raise ValueError(f"Invalid {field} in {line}")
            if value != "0":
                node += f":{field}:{value}"
        graph.states[key] = Row(
            node, skip == "1", nomerge=fresh == "1", skip_fill=skip_fill, item=int(item)
        )
        # Each row may be selected independently. A previous Fill does not
        # carry its Included table into the next one.
        graph.roots.append(key)

    for kind, index, data in links:
        key = keys[index]
        if kind == "G":
            child = keys[data[0]]
            reward = graph.states[key].node.startswith("questID:") and graph.states[
                child
            ].node.startswith(("itemID:", "currencyID:", "sourceID:"))
            graph.steps.append(
                Step(key, child, "Reward" if reward else "Contains", "g")
            )
        elif kind == "R":
            target, field = data
            # OBJECT excludes references to the same object by ID, even
            # when the records occur at two different source locations.
            if (
                field == "providers.object"
                and graph.states[key].node == graph.states[keys[target]].node
            ):
                continue
            graph.steps.append(Step(key, keys[target], PURCHASE[field], field))
        elif kind == "P":
            if not symbolic:
                continue
            ref, stop, leaf_stop = data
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
            graph.states[child] = Row(graph.states[keys[ref]].node, leaf_stop == "1")
            graph.steps.append(
                Step(head, child, "SourceReference", "sym", "RuntimeDerived")
            )
        elif kind in ("U", "S"):
            if not symbolic:
                continue
            if kind == "U":
                graph.unresolved.append(
                    {
                        "state": key,
                        "field": "sym",
                        "reason": "unsupported command sequence",
                        "command": data[0],
                    }
                )
                continue
            target, cmd = data
            if target not in matches:
                graph.unresolved.append(
                    {
                        "state": key,
                        "field": "sym",
                        "reason": "no direct target",
                        "target": target,
                    }
                )
            selector = target.split(":")[0]
            for child in matches.get(target, ()):
                # The resolver always discards the identical source object.
                # Leave hash-dependent exclusions to the separate replay.
                if child != key:
                    graph.steps.append(
                        Step(key, child, "Symbolic", f"sym.{cmd}.{selector}")
                    )
        else:
            raise ValueError(f"Unknown projection record: {kind}")
    return graph


def load(
    root: Path, database: str, faction: str, symbolic: bool
) -> tuple[Graph, dict[str, list[str]]]:
    """Run constructors for one faction. The view intentionally excludes hidden categories."""
    files, excluded = categories(root, database)
    lines = lua(
        root, "project.lua", database, faction, "sym" if symbolic else "cost", *files
    )
    return project(lines, symbolic), {"categories": files, "hidden": excluded}
