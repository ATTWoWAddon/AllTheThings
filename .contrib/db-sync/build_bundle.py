"""Build the commit-matched developer DB bundle using the Windows Parser."""

import argparse
import hashlib
import os
import posixpath
import shutil
import subprocess
import tempfile
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path

from stabilize_criteria import stabilize_criteria
from sync_db import current_identity, file_sha256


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


def parse_flavors(tree):
    tools = tree / ".contrib" / ".tools"
    # The development DB encodes Lua os.time() phase dates in US Central time.
    env = dict(os.environ, TZ="CST6CDT")
    print(f"Parser time zone: {env['TZ']}", flush=True)
    for flavor, config in FLAVORS.items():
        print(f"Building {flavor}", flush=True)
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
            # The checkout attributes for generated Lua and XML specify CRLF.
            # Parser embeds some literal LF in its output on Windows.
            if name.split("/", 1)[0] in FLAVORS and name.endswith((".lua", ".xml")):
                data = data.replace(b"\r\n", b"\n").replace(b"\n", b"\r\n")
            if name not in original_files or (baseline / name).read_bytes() != data:
                differences.append(name)
            # Fixed ZIP metadata makes retries of an identical build byte-identical.
            entry = zipfile.ZipInfo(name)
            entry.create_system = 3
            entry.external_attr = 0o100644 << 16
            bundle.writestr(entry, data, compress_type=zipfile.ZIP_DEFLATED)
            manifest.append(f"{hashlib.sha256(data).hexdigest()}  {name}\n")
    (output / f"db-{key}.sha256").write_bytes("".join(manifest).encode("utf-8"))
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
        parse_flavors(tree)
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
            print(f"key={key}", file=stream)
            if not args.allow_drift:
                archive_hash = file_sha256(args.output / f"db-{key}.zip")
                manifest_hash = file_sha256(args.output / f"db-{key}.sha256")
                print(f"proof=db-proof-{key}-{archive_hash}-{manifest_hash}", file=stream)


if __name__ == "__main__":
    main()
