"""Build the commit-matched developer DB bundle using the Windows Parser."""

import argparse
from datetime import datetime
import hashlib
import json
import os
import posixpath
import re
import shutil
import subprocess
import tempfile
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path

from stabilize_criteria import stabilize_criteria
from sync_db import FILE_HASH, FILE_HASH_ALGORITHM, current_identity, git, hash_file, manifest_name


BASE_CONFIG = "standard/.config/retail/retail.config"
FLAVORS = {
    "Standard": BASE_CONFIG,
    "Vanilla": "standard/.config/classic/01 - Classic Era.config",
    "VanillaSOD": "season of discovery/.config/season of discovery.config",
    "TBC": "standard/.config/classic/02 - TBC.config",
    "Wrath": "standard/.config/classic/03 - Wrath.config",
    "Cata": "standard/.config/classic/04 - Cataclysm.config",
    "Mists": "standard/.config/classic/05 - Mists of Pandaria.config",
    "Camelot": "forever/.config/forever.config",
}
PREVIEWS = (".beta", ".ptr")
EVENT_CALENDAR_CLOCK = re.compile(
    rb'(?m)^[ \t]*if data\.eventSchedule then\r?\n[ \t]*local schedule = "\{";\r?\n'
    rb'[ \t]*local currentDate = os\.date\("\*t"(?=\);)'
)


def checkout(repo, commit, scratch):
    # Parser also writes into .contrib/.db. Use an isolated checkout of exactly
    # this commit, including Git's normal checkout filters and line endings.
    env = dict(os.environ, GIT_INDEX_FILE=str(scratch / "index"))
    subprocess.run(["git", "read-tree", commit], cwd=repo, env=env, check=True)
    tree = scratch / "source"
    tree.mkdir()
    subprocess.run(
        ["git", "checkout-index", "--all", f"--prefix={tree.as_posix()}/"],
        cwd=repo, env=env, check=True,
    )
    return tree


def calendar_epoch(repo, commit, flavor):
    path = f"db/{flavor}/NameDB.lua"
    if git(repo, "rev-parse", "--is-shallow-repository") == "false":
        timestamp = git(repo, "log", "-1", "--no-show-signature", "--format=%ct", commit, "--", path)
        if not timestamp:
            raise ValueError(f"No Git history for {path} at {commit}")
        return int(timestamp)

    # At a shallow boundary Git reports the checkout itself as the last edit.
    # Ask for the same path-limited history without downloading the full repo.
    repository = os.environ.get("GITHUB_REPOSITORY", "")
    if not re.fullmatch(r"[\w.-]+/[\w.-]+", repository):
        raise ValueError(f"Set GITHUB_REPOSITORY=owner/repo or use a full clone to date {path} at {commit}")
    query = urllib.parse.urlencode({"sha": commit, "path": path, "per_page": 1})
    request = urllib.request.Request(f"https://api.github.com/repos/{repository}/commits?{query}",
                                    headers={"Accept": "application/vnd.github+json"})
    token = os.environ.get("GH_TOKEN")
    if token:
        request.add_header("Authorization", f"Bearer {token}")
    try:
        with urllib.request.urlopen(request, timeout=30) as response:
            date = json.load(response)[0]["commit"]["committer"]["date"]
        if not isinstance(date, str):
            raise ValueError(f"Invalid GitHub committer date {date!r}")
        timestamp = datetime.fromisoformat(date.replace("Z", "+00:00"))
        if timestamp.tzinfo is None:
            raise ValueError(f"Missing timezone in {date!r}")
        return int(timestamp.timestamp())
    except (OSError, IndexError, KeyError, OverflowError, TypeError, ValueError) as error:
        raise ValueError(f"Cannot date {path} at {commit} in {repository}: {error}. "
                        "Check the GitHub repository and access, or use a full clone.") from error


def parse_flavors(tree, repo, commit):
    tools = tree / ".contrib" / ".tools"
    calendar = tree / ".contrib" / ".db" / "shared" / "functions" / "Shortcuts.lua"
    source = calendar.read_bytes() if calendar.is_file() else b""
    clocks = list(EVENT_CALENDAR_CLOCK.finditer(source))
    if len(clocks) > 1:
        raise ValueError("Multiple event schedule clocks found in Shortcuts.lua")
    # The development DB encodes Lua os.time() phase dates in US Central time.
    env = dict(os.environ, TZ="CST6CDT")
    env.pop("GH_TOKEN", None)
    print(f"Parser time zone: {env['TZ']}", flush=True)
    for flavor, config in FLAVORS.items():
        print(f"Building {flavor}", flush=True)
        if clocks:
            # Only the relative event schedules depend on the date of export.
            # Recompute them from the source rules at this NameDB's last edit.
            epoch = calendar_epoch(repo, commit, flavor)
            offset = clocks[0].end()
            calendar.write_bytes(source[:offset] + f", {epoch}".encode("ascii") + source[offset:])
            print(f"Event calendar reference for {flavor}: {epoch}", flush=True)
        # Contributor builds use the configured category line breaks. Passing
        # auto would suppress those line breaks on every generated category.
        command = [str(tools / "Parser.exe"), f"baseconfig=../.db/{BASE_CONFIG}"]
        if config != BASE_CONFIG:
            command.append(f"config=../.db/{config}")
        subprocess.run(command, cwd=tools, env=env, stdin=subprocess.DEVNULL, check=True, timeout=600)
        # Parser writes its contributor-mode trace beside the runtime files.
        (tree / "db" / flavor / "log.txt").unlink(missing_ok=True)


def relative_files(directory):
    return {p.relative_to(directory).as_posix() for p in directory.rglob("*") if p.is_file()}


def validate_db(db, toc):
    flavors = set(FLAVORS) | set(PREVIEWS)
    if {item.name for item in db.iterdir()} != flavors:
        raise ValueError(f"Expected these DB directories: {', '.join(sorted(flavors))}")
    files = relative_files(db)

    def require(name):
        if name not in files or (db / name).stat().st_size == 0:
            raise ValueError(f"Missing or empty DB file: {name}")

    # Expand the same [Game] entries WoW loads and check explicit SoD and
    # wowhack paths as well. XML files can include a sibling flavor's loader.
    for line in toc.read_text(encoding="utf-8-sig").splitlines():
        entry = line.strip().replace("\\", "/").split(" [", 1)[0]
        if entry.startswith("db/"):
            for flavor in flavors:
                require(entry[3:].replace("[Game]", flavor))
    for flavor in flavors:
        loader = f"{flavor}/Database.xml"
        require(loader)
        for entry in ET.parse(db / loader).getroot():
            ref = entry.get("file")
            if ref:
                require(posixpath.normpath(posixpath.join(flavor, ref.replace("\\", "/"))))
    return files


def write_bundle(db, baseline, files, output, key):
    original_files = relative_files(baseline)
    differences = sorted(original_files - files)
    manifest = []
    archive = output / f"db-{key}.zip"
    with zipfile.ZipFile(archive, "w") as bundle:
        for name in sorted(files):
            data = (db / name).read_bytes()
            tracked = (baseline / name).read_bytes() if name in original_files else None
            # Only historical CRLF checkouts need the Windows Parser's embedded
            # LF converted. Compare current LF exports, XML and previews verbatim.
            if (name.split("/", 1)[0] in FLAVORS and name.endswith(".lua")
                    and tracked is not None and b"\r\n" in tracked):
                data = data.replace(b"\r\n", b"\n").replace(b"\n", b"\r\n")
            if data != tracked:
                differences.append(name)
            # Fixed ZIP metadata makes retries of an identical build byte-identical.
            entry = zipfile.ZipInfo(name)
            entry.create_system = 3
            entry.external_attr = 0o100644 << 16
            bundle.writestr(entry, data, compress_type=zipfile.ZIP_DEFLATED)
            manifest.append(f"{FILE_HASH(data).hexdigest()}  {name}\n")
    (output / manifest_name(f"db-{key}")).write_bytes("".join(manifest).encode("utf-8"))
    print(f"Bundled {len(files)} files. Differences from tracked db/: {len(differences)}.")
    for name in sorted(differences):
        print(f"  {name}")
    return differences


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", type=Path, required=True, help="Git checkout of the source commit")
    parser.add_argument("--commit", help="expected full source commit ID")
    parser.add_argument("--output", type=Path, required=True, help="directory for the ZIP and manifest")
    parser.add_argument("--github-output", type=Path, help="GitHub Actions step output file for the verified artifact key")
    parser.add_argument("--allow-drift", action="store_true",
                        help="allow a read-only PR preview to differ from its tracked DB")
    args = parser.parse_args()
    repo = args.repo.resolve()
    object_format, commit = current_identity(repo)
    key = f"{object_format}-{commit}"
    if args.commit is not None and commit != args.commit:
        parser.error(f"expected commit {args.commit}, checked out {commit}")
    with tempfile.TemporaryDirectory(prefix="att-db-") as temp:
        scratch = Path(temp)
        tree = checkout(repo, commit, scratch)
        db = tree / "db"
        baseline = scratch / "tracked-db"
        db.rename(baseline)
        unexpected = {p.name for p in baseline.iterdir()} - set(FLAVORS) - set(PREVIEWS)
        if unexpected:
            raise ValueError(f"Unclassified tracked DB paths: {sorted(unexpected)}")
        db.mkdir()
        # The standard CI builds eight flavors. Beta/PTR are separately maintained
        # preview snapshots. Keep their exact checkout contents in the bundle.
        for preview in PREVIEWS:
            shutil.copytree(baseline / preview, db / preview)
        parse_flavors(tree, repo, commit)
        # Pre-Wrath exports use private, run-dependent IDs for some criteria.
        for flavor in ("Vanilla", "VanillaSOD", "TBC"):
            stabilize_criteria(db / flavor, baseline / flavor)
        files = validate_db(db, tree / "AllTheThings.toc")
        args.output.mkdir(parents=True, exist_ok=True)
        with tempfile.TemporaryDirectory(dir=args.output) as staging:
            differences = write_bundle(db, baseline, files, Path(staging), key)
            if differences and not args.allow_drift:
                raise ValueError("Distribution stopped: the generated DB differs from the Git snapshot. "
                                "Check the listed paths and rebuild the tracked DB as needed.")
            for asset in Path(staging).iterdir():
                asset.replace(args.output / asset.name)
    if args.github_output:
        with args.github_output.open("a", encoding="utf-8") as stream:
            manifest = manifest_name(f"db-{key}")
            print(f"key={key}", file=stream)
            print(f"manifest={manifest}", file=stream)
            if not args.allow_drift:
                # Receipts always hash the entire ZIP and manifest with SHA-256.
                archive_hash = hash_file(args.output / f"db-{key}.zip", hashlib.sha256)
                manifest_hash = hash_file(args.output / manifest, hashlib.sha256)
                print(f"proof=db-proof-{key}-{FILE_HASH_ALGORITHM}-{archive_hash}-{manifest_hash}", file=stream)


if __name__ == "__main__":
    main()
