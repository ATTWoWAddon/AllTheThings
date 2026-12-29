"""Verify manual stops on constructed rows, independently of the DB projection."""

from __future__ import annotations

import re
from collections import Counter
from pathlib import Path
from typing import Any

from graph import Graph, Row, Step, analyze
from projection import TOOL, lua
from replay import MODES

HEADERS = [
    "Cost",
    "Provider",
    "QuestStarter",
    "TotalCost",
    "Reagents",
    "QuestItems",
    "QuestMobs",
    "Objectives",
    "RequiredAchievements",
    "GearSet",
    "SharedAppearance",
    "UniqueAppearance",
    "Reference.select.itemID",
    "Reference.gather.itemID",
    "Reference.select.symselector",
    "Sources",
    "RelatedThings",
    "QuestChain.nested",
    "QuestChain.normal",
    "QuestChain.flat",
    "UponCompletion",
    "DynamicNested",
    "DynamicSimple",
    "NewWithPatch",
    "FutureUnobtainables",
    "AddedWithPatch",
]


def sites(root: Path) -> list[str]:
    """Lexical review tripwire, not evidence that a flag executes or blocks Fill."""
    markers = re.compile(r"\b(?:skipFull|OnNewPopoutGroup|AddFiller|FillGroups)\b")
    rows = []
    for path in [root / "AllTheThings.lua", *sorted((root / "src").rglob("*.lua"))]:
        for line in path.read_text(encoding="utf-8-sig").splitlines():
            code = line.partition("--")[0].strip()
            if markers.search(code):
                rows.append(
                    path.relative_to(root).as_posix() + " | " + " ".join(code.split())
                )
    return rows


def drift(root: Path) -> dict[str, list[str]]:
    """New or removed entry points and guard uses require manual scope review."""
    reviewed = Counter((TOOL / "reviewed.txt").read_text(encoding="utf-8").splitlines())
    current = Counter(sites(root))
    return {
        "added": sorted((current - reviewed).elements()),
        "removed": sorted((reviewed - current).elements()),
    }


def flag(raw: str) -> bool:
    """Lua emits explicit booleans. A missing observation is never false."""
    if raw not in {"true", "false"}:
        raise ValueError(f"Not a boolean: {raw}")
    return raw == "true"


def phases() -> dict[str, bool]:
    """Expected flag by lifecycle stage, independent of the observed value."""
    expected = {
        "DynamicLayout.1": False,
        "DynamicLayout.2": False,
        "PopoutCopy.true": True,
        "PopoutCopy.false": False,
    }
    for kind in ("item", "currency"):
        for setting in ("allowed", "off", "spam"):
            for timing in ("ready", "delayed"):
                key = f"WorldQuest.{kind}.{setting}.{timing}"
                if timing == "delayed":
                    expected[key + ".waiting"] = True
                expected[key + ".before"] = False
                expected[key + ".after"] = True
                expected[key + ".reward"] = setting != "allowed"
    return expected


def observe(lines: list[str]) -> tuple[Graph, dict[str, Any]]:
    """Model a fresh descendant entry separately from normal traversal.

    A header must block both. Independent positive controls in contracts.lua
    remove the test flag to prove that another guard did not mask the test.
    """
    model = Graph("constructed-rows")
    expected = phases()
    pending = {(name, mode) for name in HEADERS for mode in MODES}
    violations = []
    gear = None
    for line in lines:
        kind, *values = line.split("\t")
        if kind == "boundary":
            (
                name,
                mode,
                closed,
                parent_seen,
                entered,
                child_seen,
                reentry,
                parent,
                child,
                inherited,
            ) = values
            pending.remove((name, mode))
            base = name + "/" + mode
            start, head, leaf, fresh = (
                base + "/" + k for k in ("root", "header", "child", "entry")
            )
            model.roots.extend([start, fresh])
            model.states[start] = Row(
                "fixture:" + name, flag(parent), required_open=True
            )
            model.states[head] = Row("header:" + name, flag(closed), required_stop=True)
            model.states[leaf] = Row("itemID:999901", flag(child))
            model.states[fresh] = Row(
                "itemID:999901", flag(inherited), required_stop=True
            )
            edge = (
                "SourceReference"
                if name.startswith(("Reference.", "Sources"))
                else "Header"
            )
            model.steps.extend(
                [
                    Step(start, head, edge, name, "RuntimeDerived"),
                    Step(head, leaf, "Contains", "g", "RuntimeDerived"),
                ]
            )
            if (
                not flag(parent_seen)
                or flag(entered)
                or flag(child_seen)
                or int(reentry)
            ):
                violations.append(base)
        elif kind == "phase":
            name, rule, observed, visits = values
            stop = expected.pop(name)
            if rule != ("stop" if stop else "open"):
                raise ValueError(f"Unexpected phase: {name}")
            model.roots.append(name)
            model.states[name] = Row(
                "fixture:" + name,
                flag(observed),
                required_open=not stop,
                required_stop=stop,
            )
            if int(visits) != int(not stop):
                violations.append(name)
        elif kind == "gear" and gear is None:
            # A set member is a new leaf, not a new OnNewPopoutGroup event.
            source, group, member, *flags = values
            gear = [
                ("source", "sourceID:" + source),
                ("set", "setID:" + group),
                ("member", "sourceID:" + member),
            ]
            model.roots.append("source")
            for (key, node), raw in zip(gear, flags, strict=True):
                model.states[key] = Row(
                    node,
                    flag(raw),
                    required_open=key == "source",
                    required_stop=key == "set",
                )
            model.steps.extend(
                [
                    Step("source", "set", "MemberOf", "setID", "RuntimeDerived"),
                    Step("set", "member", "Contains", "g", "RuntimeDerived"),
                ]
            )
        else:
            raise ValueError(f"Unexpected probe: {line}")
    if expected or pending or gear is None:
        raise ValueError(
            f"Missing boundary probes: {sorted(pending)} {sorted(expected)}"
        )
    result = analyze(model)
    result.update(
        boundaries=len(HEADERS) * len(MODES),
        phases=len(phases()),
        visitViolations=sorted(violations),
    )
    if violations:
        result["status"] = "VIOLATION"
    return model, result


def check(root: Path) -> tuple[Graph, dict[str, Any]]:
    """Run all known probes even if the source inventory has changed."""
    model, result = observe(lua(root, "contracts.lua"))
    changes = result["siteChanges"] = drift(root)
    if any(changes.values()):
        result["complete"] = False
        result.pop("rank", None)
        if result["status"] != "VIOLATION":
            result["status"] = "UNKNOWN"
    return model, result
