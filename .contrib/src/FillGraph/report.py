"""Deterministic Fill graph dumps, local Mermaid witnesses and reviewed baselines."""

from __future__ import annotations

import hashlib
import json
from collections import Counter
from typing import Any

from graph import HASH_FIELDS, Graph, HashContext, Row, Step, analyze, hash_context

Report = dict[str, Any]
# Version 1 collapsed rank=0 into an absent rank and omitted secondary
# OBJECT lookups. Its model can still be inspected as a static graph.
HASH_CONTEXT_VERSION = 2


def dump(model: Graph, result: Report) -> Report:
    """Keep typed endpoints compatible with the quest dump. Index edges per view."""
    rows = {}
    for k, r in sorted(model.states.items()):
        row: Report = {"node": r.node, "skipFull": r.skip}
        if r.required_open:
            row["requiredOpen"] = True
        if r.required_stop:
            row["requiredStop"] = True
        if r.nomerge:
            row["nomerge"] = True
        if r.item:
            row["itemID"] = r.item
        if r.object_id is not None:
            row["objectID"] = r.object_id
        if r.matched_objectives:
            # Preserve the incoming selection when round-tripping a debug model.
            row["matchedObjectives"] = list(r.matched_objectives)
        if r.node.partition(":")[0] in HASH_FIELDS:
            # Distinguish a verified lack of modifiers ({}) from missing
            # evidence (null) and from reports predating this projection.
            row["hashContext"] = (
                None
                if r.hash_context is None
                else {
                    name: list(value) if isinstance(value, tuple) else value
                    for name, value in r.hash_context
                }
            )
        if r.skip_fill != "-":
            row["skipFill"] = r.skip_fill
        rows[k] = row
    # Null means explicitly unrestricted. Older snapshots omitted both
    # endpoints, so they cannot establish that an OBJECT lookup was legal.
    for step in model.steps:
        if step.field == "providers.object":
            for endpoint in (step.source, step.target):
                rows[endpoint]["objectDifficulty"] = model.states[
                    endpoint
                ].object_difficulty
    edges = [
        {
            "from": model.states[e.source].node,
            "to": model.states[e.target].node,
            "fromState": e.source,
            "toState": e.target,
            "type": e.kind,
            "field": e.field,
            "origin": e.origin,
        }
        for e in model.steps
    ]
    return dict(
        schemaVersion=1,
        kind="fillGraph",
        view=model.view,
        mode="Full",
        nodes=sorted({r.node for r in model.states.values()}),
        edges=edges,
        fill={
            "roots": model.roots,
            "states": rows,
            "queries": model.queries,
            "hashContextVersion": HASH_CONTEXT_VERSION,
        },
        # The overall check may still be incomplete because of local evidence
        # or a missed replay. Preserve the input scope when re-reading a model.
        scopeComplete=model.complete,
        constructors=model.constructors,
        unresolved=model.unresolved,
        **result,
    )


def read_model(data: Report) -> Graph:
    """Accept only explicit Fill states. A relation dump cannot define the cut."""
    if (
        type(data.get("schemaVersion")) is not int
        or data["schemaVersion"] != 1
        or data["kind"] != "fillGraph"
        or not isinstance(data.get("complete"), bool)
    ):
        raise ValueError("Expected a version 1 fillGraph with explicit completeness")
    fill = data["fill"]
    # Legacy models can still describe the static cut, but cannot prove
    # which context-dependent ATT hash a replay would have observed.
    legacy = "hashContextVersion" not in fill
    if not legacy and (
        type(fill["hashContextVersion"]) is not int
        or fill["hashContextVersion"] not in (1, HASH_CONTEXT_VERSION)
    ):
        raise ValueError("Unsupported Fill hash context version")
    if not all(
        isinstance(data[name], list) for name in ("nodes", "edges", "unresolved")
    ):
        raise TypeError("Expected node, edge and unresolved lists")
    if not isinstance(fill["roots"], list) or not isinstance(fill["states"], dict):
        raise TypeError("Expected an entry list and state mapping")
    if data.get("mode", "Full") != "Full":
        raise ValueError("A partial dump cannot define the full view")
    scope = data.get("scopeComplete", data["complete"])
    if not isinstance(scope, bool):
        raise TypeError("Invalid graph scope")
    model = Graph(
        data["view"],
        roots=fill["roots"],
        unresolved=data["unresolved"],
        complete=scope,
        queries=fill.get("queries", {}),
        constructors=data.get("constructors", {}),
    )
    if not isinstance(model.constructors, dict) or any(
        not isinstance(k, str) or type(n) is not int or n < 1
        for k, n in model.constructors.items()
    ):
        raise ValueError("Invalid constructor counts")
    if not isinstance(model.queries, dict) or any(
        k not in fill["states"] or not isinstance(v, str)
        for k, v in model.queries.items()
    ):
        raise ValueError("Invalid symbolic query")
    for key, row in fill["states"].items():
        node = row["node"]
        if not isinstance(node, str):
            raise TypeError(f"Missing node at {key}")
        requires_context = node.partition(":")[0] in HASH_FIELDS
        if requires_context and not legacy and "hashContext" not in row:
            raise ValueError(f"Missing hash context at {key}")
        model.states[key] = Row(
            node,
            row.get("skipFull"),
            row.get("requiredOpen", False),
            row.get("requiredStop", False),
            row.get("nomerge", False),
            row.get("skipFill", "-"),
            row.get("itemID", 0),
            tuple(row.get("matchedObjectives", ())),
            hash_context(
                node, row.get("hashContext", None if requires_context else {})
            ),
            row.get("objectDifficulty"),
            row.get("objectID"),
        )
    if sorted(data["nodes"]) != sorted({r.node for r in model.states.values()}):
        raise ValueError("Typed nodes disagree with Fill states")
    for edge in data["edges"]:
        u, v = edge["fromState"], edge["toState"]
        if (model.states[u].node, model.states[v].node) != (edge["from"], edge["to"]):
            raise ValueError("Step and typed edge disagree")
        model.steps.append(Step(u, v, edge["type"], edge["field"], edge["origin"]))
    return model


def signatures(model: Graph, result: Report) -> Counter[str]:
    """Include each internal edge instance and its endpoints, even off the witness."""

    def label(
        key: str,
    ) -> tuple[str, str, bool, str, int, tuple[int, ...], HashContext | None]:
        row = model.states[key]
        # Keep signatures stable for unrelated cycles. Include the restriction
        # in the signed evidence only, never in the hash computed by ATT.
        context = row.hash_context
        if context is not None and row.object_id is not None:
            context = (*context, ("objectID", row.object_id))
        if context is not None and row.object_difficulty is not None:
            context = (*context, ("objectDifficulty", row.object_difficulty))
        return (
            key,
            row.node,
            row.nomerge,
            row.skip_fill,
            row.item,
            row.matched_objectives,
            context,
        )

    counts: Counter[str] = Counter()
    for finding in result["findings"]:
        edges = [model.steps[i] for i in finding["internalEdges"]]
        evidence = sorted(
            (
                label(e.source),
                e.kind,
                e.field,
                e.origin,
                label(e.target),
                model.queries.get(e.source, ""),
            )
            for e in edges
        )
        text = json.dumps(evidence, separators=(",", ":"))
        finding["signature"] = hashlib.sha256(text.encode()).hexdigest()
        counts[finding["signature"]] += 1
    return counts


def compare(prior: Report, current: Report, model: Graph) -> Report:
    """Use only a reviewed, complete snapshot from the same scope and version.

    Recompute the old SCCs from evidence instead of trusting stored summaries.
    A baseline never suppresses a boundary failure or an incomplete replay.
    """
    if (
        prior.get("complete") is not True
        or prior.get("graphCompleteness") != "COMPLETE"
    ):
        raise ValueError("Incomplete baseline")
    if prior.get("inputs", {}).get("retailItems") != current.get("inputs", {}).get(
        "retailItems"
    ):
        raise ValueError("Baseline uses a different Retail Item snapshot")
    if bool(prior.get("constructors")) != bool(current.get("constructors")):
        raise ValueError("Baseline uses a different constructor scope")
    for field in ("view", "dbRootFolder", "phase", "faction"):
        if prior[field] != current[field]:
            raise ValueError("Baseline mismatch: " + field)
    if prior["decision"] not in {"GAP", "COVERED", "NEW_GAP", "NO_NEW_GAP"}:
        raise ValueError("Baseline has a violation or incomplete checks")
    if prior["fill"].get("hashContextVersion") != HASH_CONTEXT_VERSION:
        raise ValueError(
            "Baseline lacks current hash context. Regenerate and review it."
        )
    before = read_model(prior)
    if any(
        "objectDifficulty" not in prior["fill"]["states"][key]
        for edge in before.steps
        if edge.field == "providers.object"
        for key in (edge.source, edge.target)
    ):
        raise ValueError("Baseline lacks OBJECT difficulty. Regenerate and review it.")
    if prior["fill"].get("objectChildrenChecked") is not True:
        # An old provider edge alongside g may have been a duplicate. It
        # cannot authorize a later lookup after the matching child changes.
        parents = {edge.source for edge in before.steps if edge.field == "g"}
        if any(
            edge.field == "providers.object" and edge.source in parents
            for edge in before.steps
        ):
            raise ValueError(
                "Baseline lacks OBJECT child checks. Regenerate and review it."
            )
    result = analyze(before)
    if result["status"] not in {"GAP", "COVERED"}:
        raise ValueError("Unverified baseline model")
    if any(
        before.states[key].hash_context is None
        for finding in result["findings"]
        for key in finding["members"]
    ):
        raise ValueError("Incomplete hash context in baseline cycle")
    old = signatures(before, result)
    new = signatures(model, current)
    return {
        "newOrChanged": sorted((new - old).elements()),
        "retained": sum((new & old).values()),
        "resolvedOrChanged": sum((old - new).values()),
    }


def state_label(report: Report, key: str) -> str:
    """Show why occurrences of one Thing can behave differently in Fill."""
    row = report["fill"]["states"][key]
    item = f" (itemID {row['itemID']})" if "itemID" in row else ""
    objectives = row.get("matchedObjectives", [])
    selection = ""
    if objectives:
        noun = "objective" if len(objectives) == 1 else "objectives"
        selection = f" ({noun} {', '.join(map(str, objectives))})"
    if "objectID" in row:
        selection += f" (OBJECT objectID={row['objectID']})"
    context = row.get("hashContext", {})
    if row.get("objectDifficulty") is not None and (
        not context or "difficultyID" not in context
    ):
        selection += f" (OBJECT difficultyID={row['objectDifficulty']})"
    if context is None:
        return f"{row['node']}{item}{selection} (unknown hash context)"
    fields = ", ".join(f"{k}={v}" for k, v in sorted(context.items()))
    suffix = f" ({fields})" if fields else ""
    return f"{row['node']}{item}{selection}{suffix}"


def unresolved_lookups(report: Report) -> list[Report]:
    """Count a lookup once in both summaries, keeping inherited gaps in JSON."""
    states = report["fill"]["states"]
    return [
        row
        for row in report["unresolved"]
        if "matchedObjectives" not in states.get(row.get("state"), {})
    ]


def markdown(report: Report) -> str:
    """Render only the entry and a closed subpath for each affected component."""
    guards = report["guards"]
    replay = report["replay"]
    findings = report["findings"]
    components = replay["components"]
    downstream = sum(f["graphCompleteness"] == "INCOMPLETE" for f in findings)
    # A filtered purchase can inherit a query and its gaps. Count the
    # actual resolver calls once, retaining each affected state in JSON.
    states = report["fill"]["states"]
    queries = sum(
        "matchedObjectives" not in states[k] for k in report["fill"]["queries"]
    )
    unresolved = unresolved_lookups(report)
    sources = len({row["state"] for row in unresolved})
    lines = [
        f"# Fill coverage ({report['dbRootFolder']}, {report['faction']}, {report['view']})",
        "",
        (
            f"{len(report['fill']['states']):,} states, "
            f"{len(report['edges']):,} steps, {len(findings)} cyclic "
            f"component{'s' if len(findings) != 1 else ''}."
        ),
        "",
        (
            f"- Graph completeness **{report['graphCompleteness']}** · "
            f"{len(report['constructors'])} constructors. "
            f"Symbolic queries with missing results · {sources:,}/{queries:,}. "
            f"Unresolved lookups · {len(unresolved):,}. "
            f"Components with incomplete downstream coverage · {downstream}."
        ),
        (
            f"- Cycle safety **{report['cycleSafety']}** on known cycles only · "
            f"{components.get('STOPPED', 0)} stopped, {components.get('UNKNOWN', 0)} unknown, "
            f"{components.get('VIOLATION', 0)} violations."
        ),
        (
            f"- Manual skipFull coverage **{report['manualCut']}** · "
            f"conservative exit gate **{report['decision']}**."
        ),
        "",
        (
            "A gap means a cycle survives manual stops. A stopped replay covers only "
            "the observed steps. Missing lookups can still hide cycles."
        ),
        "",
        (
            f"- Constructed rows **{guards['status']}** · {guards['boundaries']} boundary "
            f"checks and {guards['phases']} phase checks."
        ),
        (
            f"- Lua replay **{replay['status']}** · {replay['walks']} walks per mode, "
            f"{replay['modeDifferences']} mode differences."
        ),
    ]
    for mode, missed in replay["missed"].items():
        total = replay["internalEdges"]
        counts = ", ".join(
            f"{n} {k}" for k, n in sorted(replay["counts"][mode].items())
        )
        lines.append(
            f"- {mode} reached {total - len(missed)}/{total} internal edges. {counts}".rstrip()
        )
    if items := report["inputs"].get("retailItems"):
        lines.append(
            f"- Retail Item snapshot `{items['file']}` · {items['rows']:,} rows · SHA-256 `{items['sha256']}`."
        )
    if report["view"].startswith("direct-cost-sym"):
        count = sum(e["type"] == "SourceReference" for e in report["edges"])
        headers = sum(e["type"] == "Header" for e in report["edges"])
        lines.append(
            f"- Popouts contain {count:,} reverse references under {headers:,} headers."
        )
    delta = report.get("comparison")
    if delta:
        lines += [
            "",
            (
                f"Compared with the reviewed baseline, {len(delta['newOrChanged'])} "
                f"components are new or changed, {delta['retained']} match, and "
                f"{delta['resolvedOrChanged']} were removed or changed."
            ),
        ]
    for label in ("requiredStopMissing", "requiredOpenMissing", "unknownFlags"):
        for key in report[label]:
            lines.append(f"- {label} `{key}`")
    for label in (
        "requiredStopMissing",
        "requiredOpenMissing",
        "visitViolations",
        "unknownFlags",
    ):
        for key in guards[label]:
            lines.append(f"- {label} `{key}`")
    for change, sites in guards["siteChanges"].items():
        for site in sites:
            lines.append(f"- Review {change} site `{site}`")
    if unresolved:
        # Show one example per cause. Hundreds of API-dependent lookups
        # must not crowd out a single unsupported command or missing field.
        examples: dict[tuple[str, str], Report] = {}
        counts_by_reason: Counter[tuple[str, str]] = Counter()
        for row in unresolved:
            reason = row["reason"]
            key = (reason, row["target"].partition(":")[0])
            counts_by_reason[key] += 1
            examples.setdefault(key, row)
        lines.extend(
            [
                "",
                "## Incomplete lookups",
                "",
                "One query can have multiple missing targets. See the JSON for all commands and locations.",
                "",
                "| Reason | Field or dependency | Count | Example source |",
                "| --- | --- | ---: | --- |",
            ]
        )
        for key, n in sorted(counts_by_reason.items()):
            lines.append(
                f"| {key[0]} | `{key[1]}` | {n:,} | `{examples[key]['state']}` |"
            )
    if unknown := [
        i for i, f in enumerate(findings, 1) if f["cycleSafety"] == "UNKNOWN"
    ]:
        lines.extend(["", "## Inconclusive replays", ""])
        for i in unknown:
            members = findings[i - 1]["members"]
            labels_for_group = sorted({state_label(report, key) for key in members})
            lines.append(
                f"- Component {i} · "
                + ", ".join(f"`{node}`" for node in labels_for_group[:5])
            )
            if any(states[key].get("hashContext", {}) is None for key in members):
                lines.append(
                    "  ATT hash context could not be reconstructed. Affected walks were skipped."
                )
            # A location keeps unowned rows distinct but cannot prove identity.
            for kind, reason in (
                ("objectiveID", "An objective lacks a quest ID"),
                ("criteriaID", "A criterion lacks an achievement ID"),
            ):
                if any(
                    states[key]["node"].startswith(kind + ":")
                    and ":occurrence:" in states[key]["node"]
                    for key in members
                ):
                    lines.append(f"  {reason}. Its index alone cannot prove a return.")
        if replay["counts"]["direct"].get("filtered-by-cost-hash") or replay["counts"][
            "fifo"
        ].get("filtered-by-cost-hash"):
            lines.extend(
                [
                    "",
                    "COST rejected a same-hash candidate before attachment. The edge remains unreached.",
                ]
            )
    for n, f in enumerate(findings, 1):
        changed = delta and f["signature"] in delta["newOrChanged"]
        lines.extend(
            [
                "",
                f"## {n}. {len(f['members'])} states, {len(f['internalEdges'])} internal edges"
                + (" (new or changed)" if changed else ""),
                "",
            ]
        )
        lines.append(
            f"Downstream graph **{f['graphCompleteness']}** · "
            f"cycle safety **{f['cycleSafety']}**."
        )
        if f["unresolvedState"]:
            route = [report["edges"][i]["fromState"] for i in f["unresolvedPath"]]
            lines.append(
                "Unresolved via "
                + " → ".join(
                    f"`{state_label(report, k)}`"
                    for k in route + [f["unresolvedState"]]
                )
                + f" at `{f['unresolvedState']}`."
            )
        lines.append("")
        # Edge coverage is measured at execution, not inferred from routes.
        missing = {
            mode: len(set(indexes).intersection(f["internalEdges"]))
            for mode, indexes in replay["missed"].items()
        }
        count = len(f["walks"])
        lines.extend(
            [f"Each mode attempted {count} closed walk{'s' if count != 1 else ''}.", ""]
        )
        for mode in ("direct", "fifo"):
            outcomes = Counter(w[mode]["status"] for w in f["walks"])
            summary = ", ".join(
                f"{count} {label}" for label, count in sorted(outcomes.items())
            )
            lines.append(
                f"- {mode} · {summary or 'no replay'} · {missing[mode]} unreached edges"
            )
        lines.append("")
        failed = [
            w
            for w in f["walks"]
            if any(w[m]["status"] == "reexpanded" for m in ("direct", "fifo"))
        ]
        # Prefer the actual failing path when a selected replay reattaches children.
        route = f["prefix"] + f["cycle"]
        if failed:
            route = failed[0]["edges"]
            lines.extend([f"**Repeated attachment** on {len(failed)} walk(s).", ""])
        lines.extend(["```mermaid", "flowchart LR"])
        labels: dict[str, str] = {}
        for i in route:
            edge = report["edges"][i]
            for side in ("from", "to"):
                key = edge[side + "State"]
                if key not in labels:
                    labels[key] = f"n{len(labels)}"
                    lines.append(f'    {labels[key]}["{state_label(report, key)}"]')
            lines.append(
                f"    {labels[edge['fromState']]} -->|{edge['type']}| {labels[edge['toState']]}"
            )
        lines.extend(["```", ""])
        for key in labels:
            lines.append(f"- `{state_label(report, key)}` at `{key}`")
    return "\n".join(lines) + "\n"
