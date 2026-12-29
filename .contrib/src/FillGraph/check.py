"""Check ATT Fill offline. Run from the repository root with Python 3.11+ and lua5.1."""

from __future__ import annotations

import argparse
import csv
import json
import subprocess
import sys
import tempfile
from pathlib import Path
from xml.etree.ElementTree import ParseError

import boundaries
from graph import analyze
from projection import PHASES, ROOT, load
from replay import replay
from report import (
    Report,
    compare,
    dump,
    markdown,
    read_model,
    signatures,
    unresolved_lookups,
)

FACTIONS = ("Alliance", "Horde")
ERRORS = (
    OSError,
    subprocess.SubprocessError,
    ParseError,
    csv.Error,
    ValueError,
    KeyError,
    TypeError,
    IndexError,
    AttributeError,
)


def status_code(status: str) -> int:
    """An incomplete inspection never exits successfully."""
    if status in ("COVERED", "NO_NEW_GAP"):
        return 0
    return 2 if status == "UNKNOWN" else 1


def inspect(
    root: Path,
    database: str,
    faction: str,
    symbolic: bool,
    guards: Report,
    prior: Report | None = None,
    retail_items: Path | None = None,
) -> Report:
    """Keep the proof, runtime observations and final disposition separate."""
    model, inputs = load(root, database, faction, symbolic, retail_items)
    result = analyze(model)
    signatures(model, result)
    runs = replay(root, database, model, result["findings"])
    report = dump(model, result)
    # Only a live projection saw the original children and their ATT copies.
    # Re-serializing a saved --model cannot establish that OBJECT checked them.
    report["fill"]["objectChildrenChecked"] = True
    report.update(
        dbRootFolder=database,
        phase=PHASES[database],
        faction=faction,
        dataRevision=None,
        inputs=inputs,
        guards=guards,
        replay=runs,
    )
    # This measures known cycles only. Keep the conservative exit gate
    # separate so a clean replay cannot certify a partial graph or baseline.
    report["cycleSafety"] = (
        "NO_KNOWN_CYCLES" if runs["status"] == "NONE" else runs["status"]
    )
    statuses = {result["status"], guards["status"], runs["status"]}
    if "VIOLATION" in statuses:
        decision = "VIOLATION"
    elif "UNKNOWN" in statuses:
        decision = "UNKNOWN"
    elif prior is not None:
        delta = report["comparison"] = compare(prior, report, model)
        decision = "NEW_GAP" if delta["newOrChanged"] else "NO_NEW_GAP"
    else:
        decision = result["status"]
    report["decision"] = decision
    report["complete"] = (
        result["complete"] and guards["complete"] and runs["status"] != "UNKNOWN"
    )
    return report


def write_reports(root: Path, report: Report) -> Path:
    """Use only fixed diagnostic paths. Never follow a redirect into a database.

    Replacing a temporary file also avoids truncating an existing hard link.
    There is no output path option, Parser invocation or DB export in this tool.
    """
    database, faction, view = report["dbRootFolder"], report["faction"], report["view"]
    if (
        database not in PHASES
        or faction not in FACTIONS
        or view not in ("direct-cost", "direct-cost-sym", "direct-cost-sym-items")
    ):
        raise ValueError("Unexpected output scope")
    directory = root.resolve()
    for part in (".contrib", "Debugging", "Graph", database):
        directory = directory / part
        if directory.is_symlink() or directory.resolve() != directory:
            raise ValueError(f"Refusing redirected diagnostic folder: {directory}")
        directory.mkdir(exist_ok=True)
    name = f"fill-{view}-{faction}"
    with tempfile.TemporaryDirectory(dir=directory) as tmp:
        md = Path(tmp, name + ".md")
        data = Path(tmp, name + ".json")
        md.write_text(markdown(report), encoding="utf-8", newline="\n")
        data.write_text(
            json.dumps(
                report, ensure_ascii=False, sort_keys=True, separators=(",", ":")
            )
            + "\n",
            encoding="utf-8",
            newline="\n",
        )
        for path in (data, md):
            path.replace(directory / path.name)
    return directory / md.name


def main() -> int:
    """Run the requested scopes sequentially, retaining failures across flavors."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--database",
        choices=sorted(PHASES),
        help="Generated database folder (default Standard)",
    )
    parser.add_argument(
        "--faction", choices=FACTIONS, help="Resolve faction data (default Alliance)"
    )
    parser.add_argument(
        "--all", action="store_true", help="Check both factions of every database"
    )
    parser.add_argument(
        "--guards-only",
        action="store_true",
        help="Run the constructed-row contracts without reading db/",
    )
    parser.add_argument(
        "--cost-only",
        action="store_true",
        help="Exclude symbolic queries from the direct database view",
    )
    parser.add_argument(
        "--retail-items",
        type=Path,
        metavar="CSV",
        help="Use an explicit Wago Item snapshot for Retail invtype queries only",
    )
    parser.add_argument(
        "--baseline",
        type=Path,
        help="Previously reviewed complete JSON report for this scope",
    )
    parser.add_argument(
        "--model",
        type=Path,
        help="Only analyze an explicit fillGraph JSON model, writing results to stdout",
    )
    args = parser.parse_args()
    if args.retail_items and (
        args.cost_only or args.database not in (None, "Standard")
    ):
        parser.error("--retail-items requires Retail symbolic queries")
    if (args.model or args.guards_only) and (
        args.database
        or args.faction
        or args.baseline
        or args.retail_items
        or args.all
        or args.cost_only
        or (args.model and args.guards_only)
    ):
        parser.error("--model and --guards-only are separate standalone checks")
    if args.model:
        # The solver orders steps deterministically. Return the resulting
        # edge table too, so indexes always refer to this output file.
        model = read_model(json.loads(args.model.read_text(encoding="utf-8-sig")))
        result = analyze(model)
        result["cycleSafety"] = "NOT_REPLAYED"
        print(json.dumps(dump(model, result), sort_keys=True))
        return status_code(result["status"])
    if args.all and (args.database or args.faction or args.baseline):
        parser.error("--all cannot select a single database, faction or baseline")
    prior = None
    if args.baseline:
        name = "direct-cost" if args.cost_only else "direct-cost-sym"
        if args.retail_items:
            name += "-items"
        destination = (
            ROOT
            / ".contrib/Debugging/Graph"
            / (args.database or "Standard")
            / f"fill-{name}-{args.faction or 'Alliance'}.json"
        )
        if args.baseline.resolve() == destination.resolve():
            parser.error(
                "Keep the reviewed baseline separate from the generated report"
            )
        prior = json.loads(args.baseline.read_text(encoding="utf-8-sig"))
    guards = dump(*boundaries.check(ROOT))
    print(
        f"Constructed rows {guards['status']} · {guards['boundaries']} boundaries, {guards['phases']} phase checks"
    )
    for label in ("requiredOpenMissing", "requiredStopMissing", "visitViolations"):
        for key in guards[label]:
            print(f"  {label} {key}")
    for change, sites in guards["siteChanges"].items():
        for site in sites:
            print(f"  Review {change} site {site}")
    if args.guards_only:
        return status_code(guards["status"])
    scopes = (
        [(db, side) for db in PHASES for side in FACTIONS]
        if args.all
        else [(args.database or "Standard", args.faction or "Alliance")]
    )
    code = status_code(guards["status"])
    violation = guards["status"] == "VIOLATION"
    for db, side in scopes:
        try:
            report = inspect(
                ROOT, db, side, not args.cost_only, guards, prior, args.retail_items
            )
            path = write_reports(ROOT, report)
            runs = report["replay"]
            print(
                f"{db}/{side} Graph completeness {report['graphCompleteness']} · "
                f"Cycle safety {report['cycleSafety']} · skipFull {report['manualCut']} · "
                f"gate {report['decision']} · {len(report['findings'])} cyclic components "
                f"({runs['components']['STOPPED']} stopped, {runs['components']['UNKNOWN']} unknown, "
                f"{runs['components']['VIOLATION']} violations) · {len(unresolved_lookups(report))} unresolved, "
                f"{runs['walks']} walks per mode · {path.relative_to(ROOT)}",
                flush=True,
            )
            violation = violation or report["decision"] == "VIOLATION"
            code = max(code, status_code(report["decision"]))
            # Release the full graph before constructing the next faction.
            del report
        except ERRORS as exc:
            print(f"{db}/{side} UNKNOWN · {exc}", file=sys.stderr)
            code = 2
    return 1 if violation else code


if __name__ == "__main__":
    try:
        sys.exit(main())
    except ERRORS as error:
        print(f"UNKNOWN · {error}", file=sys.stderr)
        sys.exit(2)
