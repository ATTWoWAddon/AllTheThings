#!/usr/bin/env python3
"""Download and verify the Parser db artifact for the current Git commit."""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import urllib.error
import urllib.request
import zipfile
from pathlib import Path
from pathlib import PurePosixPath
from typing import Dict, Iterable, List, NoReturn, Optional, Set, Tuple


CANONICAL_REPOSITORY = "ATTWoWAddon/AllTheThings"
PUBLIC_RELEASE_TAG = "db-artifacts"
OBJECT_ID_RE = re.compile(r"^(?:[0-9a-f]{40}|[0-9a-f]{64})$")
CHECKSUM_RE = re.compile(r"^([0-9a-fA-F]{64})  (.+)$")
MINIMUM_PYTHON = (3, 8)


class SyncError(RuntimeError):
    """A user-actionable db sync failure."""


def run(
    command: List[str], cwd: Path, *, check: bool = True
) -> subprocess.CompletedProcess:
    try:
        result = subprocess.run(
            command,
            cwd=cwd,
            check=False,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
        )
    except FileNotFoundError as error:
        raise SyncError(f"Required command not found: {command[0]}") from error

    if check and result.returncode:
        detail = result.stderr.strip() or result.stdout.strip()
        raise SyncError(detail or f"Command failed: {' '.join(command)}")
    return result


def git(root: Path, *arguments: str, check: bool = True) -> str:
    return run(["git", *arguments], root, check=check).stdout.strip()


def repository_from_remote(remote_url: str) -> Optional[str]:
    patterns = (
        r"^(?:(?:ssh://)?git@)?github\.com[/:]([^/]+)/([^/]+)/?$",
        r"^https?://github\.com/([^/]+)/([^/]+)/?$",
    )
    for pattern in patterns:
        match = re.match(pattern, remote_url.strip(), re.IGNORECASE)
        if match:
            repository = match.group(2)
            if repository.lower().endswith(".git"):
                repository = repository[:-4]
            return f"{match.group(1)}/{repository}"
    return None


def candidate_repositories(root: Path, requested: Optional[str]) -> List[str]:
    repositories: List[str] = []

    def add(repository: Optional[str]) -> None:
        if repository and repository not in repositories:
            repositories.append(repository)

    add(requested)
    add(os.environ.get("ATT_DB_REPOSITORY"))
    for remote in ("origin", "upstream"):
        result = run(
            ["git", "remote", "get-url", remote], root, check=False
        )
        if result.returncode == 0:
            add(repository_from_remote(result.stdout))
    add(CANONICAL_REPOSITORY)
    return repositories


def current_identity(root: Path) -> Tuple[str, str]:
    commit = git(root, "rev-parse", "HEAD").lower()
    object_format = git(root, "rev-parse", "--show-object-format").lower()
    if not OBJECT_ID_RE.fullmatch(commit):
        raise SyncError(f"Git returned an invalid commit SHA: {commit}")
    expected_length = {"sha1": 40, "sha256": 64}.get(object_format)
    if expected_length is None or len(commit) != expected_length:
        raise SyncError(
            f"Git returned an inconsistent {object_format} object ID: {commit}"
        )
    return object_format, commit


def db_is_dirty(root: Path) -> bool:
    return bool(
        git(
            root,
            "status",
            "--porcelain=v1",
            "--untracked-files=all",
            "--",
            "db",
        )
    )


def stamp_path(root: Path) -> Path:
    path = Path(git(root, "rev-parse", "--git-path", "att-db-sync.json"))
    return path if path.is_absolute() else root / path


def already_synced(root: Path, commit: str) -> bool:
    try:
        stamp = json.loads(stamp_path(root).read_text(encoding="utf-8"))
    except (FileNotFoundError, json.JSONDecodeError, OSError):
        return False
    return stamp.get("commit") == commit and (root / "db").is_dir()


def find_legacy_run(root: Path, repository: str, commit: str) -> Optional[int]:
    # The current db and db-output artifacts lack the required checksums.
    # Look for the legacy db-<commit> artifact before querying its run.
    run_id = find_artifact_run(root, repository, f"db-{commit}")
    if run_id is None:
        return None

    result = run(
        ["gh", "api", f"repos/{repository}/actions/runs/{run_id}"],
        root,
        check=False,
    )
    if result.returncode:
        detail = result.stderr.strip() or result.stdout.strip()
        raise SyncError(detail or f"Unable to query Actions in {repository}")

    try:
        workflow = json.loads(result.stdout)
    except json.JSONDecodeError as error:
        raise SyncError("GitHub CLI returned invalid workflow-run data") from error

    # An artifact name alone cannot establish its origin. Require a
    # successful push of this exact commit from Parser or Release.
    # Ignore the optional @ref suffix when comparing workflow paths.
    if (
        isinstance(workflow, dict)
        and str(workflow.get("path", "")).partition("@")[0] in (
            ".github/workflows/Parser.yml",
            ".github/workflows/Release.yml",
        )
        and workflow.get("event") == "push"
        and workflow.get("conclusion") == "success"
        and str(workflow.get("head_sha", "")).lower() == commit
    ):
        return run_id
    return None


def find_artifact_run(
    root: Path, repository: str, artifact_name: str
) -> Optional[int]:
    result = run(
        [
            "gh",
            "api",
            "--method",
            "GET",
            f"repos/{repository}/actions/artifacts",
            "-f",
            f"name={artifact_name}",
            "-f",
            "per_page=100",
        ],
        root,
        check=False,
    )
    if result.returncode:
        detail = result.stderr.strip() or result.stdout.strip()
        raise SyncError(detail or f"Unable to query artifacts in {repository}")

    try:
        artifacts = json.loads(result.stdout).get("artifacts", [])
    except (AttributeError, json.JSONDecodeError) as error:
        raise SyncError("GitHub CLI returned invalid artifact data") from error

    # Reruns can reuse artifact names. Pick the newest unexpired copy
    # with a run ID so we can download the matching files together.
    candidates = [
        item
        for item in artifacts
        if item.get("name") == artifact_name
        and not item.get("expired", False)
        and (item.get("workflow_run") or {}).get("id")
    ]
    if not candidates:
        return None
    latest = max(candidates, key=lambda item: item.get("updated_at", ""))
    return int(latest["workflow_run"]["id"])


def github_cli_authenticated(root: Path) -> bool:
    if shutil.which("gh") is None:
        return False
    result = run(
        ["gh", "auth", "token", "--hostname", "github.com"],
        root,
        check=False,
    )
    return result.returncode == 0 and bool(result.stdout.strip())


def download_public_file(url: str, destination: Path) -> bool:
    request = urllib.request.Request(
        url,
        headers={"User-Agent": "AllTheThings-db-sync/1"},
    )
    try:
        with urllib.request.urlopen(request, timeout=60) as response:
            with destination.open("wb") as output:
                shutil.copyfileobj(response, output, length=1024 * 1024)
    except urllib.error.HTTPError as error:
        if error.code == 404:
            return False
        raise SyncError(f"Public DB download failed with HTTP {error.code}") from error
    except urllib.error.URLError as error:
        raise SyncError(f"Public DB download failed: {error.reason}") from error
    return True


def extract_zip_safely(archive: Path, destination: Path) -> None:
    destination_root = destination.resolve()
    try:
        with zipfile.ZipFile(archive) as bundle:
            for member in bundle.infolist():
                relative = PurePosixPath(member.filename)
                if relative.is_absolute() or ".." in relative.parts:
                    raise SyncError(f"Unsafe path in DB archive: {member.filename}")
                target = destination.joinpath(*relative.parts).resolve()
                try:
                    contained = os.path.commonpath(
                        [str(destination_root), str(target)]
                    ) == str(destination_root)
                except ValueError:
                    contained = False
                if not contained:
                    raise SyncError(f"Unsafe path in DB archive: {member.filename}")
            bundle.extractall(destination)
    except zipfile.BadZipFile as error:
        raise SyncError("The public DB asset is not a valid ZIP archive") from error


def download_public_release(
    repository: str,
    object_format: str,
    commit: str,
    temporary_root: Path,
    downloaded_db: Path,
    downloaded_checksums: Path,
) -> bool:
    base_url = (
        f"https://github.com/{repository}/releases/download/"
        f"{PUBLIC_RELEASE_TAG}"
    )
    prefixes = [f"db-{object_format}-{commit}"]
    if object_format == "sha1":
        prefixes.append(f"db-{commit}")

    for asset_prefix in prefixes:
        archive = temporary_root / f"{asset_prefix}.zip"
        manifest = downloaded_checksums / "db.sha256"
        if not download_public_file(f"{base_url}/{asset_prefix}.zip", archive):
            continue
        if not download_public_file(
            f"{base_url}/{asset_prefix}.sha256", manifest
        ):
            archive.unlink(missing_ok=True)
            continue
        extract_zip_safely(archive, downloaded_db)
        return True
    return False


def download_artifact(
    root: Path,
    repository: str,
    run_id: int,
    artifact_name: str,
    destination: Path,
) -> None:
    run(
        [
            "gh",
            "run",
            "download",
            str(run_id),
            "--repo",
            repository,
            "--name",
            artifact_name,
            "--dir",
            str(destination),
        ],
        root,
    )


def relative_files(root: Path) -> Set[str]:
    return {
        path.relative_to(root).as_posix()
        for path in root.rglob("*")
        if path.is_file()
    }


def read_manifest(manifest_path: Path) -> Dict[str, str]:
    checksums: Dict[str, str] = {}
    try:
        lines = manifest_path.read_text(encoding="utf-8-sig").splitlines()
    except OSError as error:
        raise SyncError("The checksum artifact does not contain db.sha256") from error

    for line_number, line in enumerate(lines, start=1):
        match = CHECKSUM_RE.fullmatch(line)
        if not match:
            raise SyncError(f"Invalid checksum manifest line {line_number}")
        relative = Path(match.group(2).replace("\\", "/"))
        if relative.is_absolute() or ".." in relative.parts:
            raise SyncError(f"Unsafe checksum path on line {line_number}")
        normalized = relative.as_posix()
        if normalized in checksums:
            raise SyncError(f"Duplicate checksum path: {normalized}")
        checksums[normalized] = match.group(1).lower()

    if not checksums:
        raise SyncError("The checksum manifest is empty")
    return checksums


def file_sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def verify_db(db_root: Path, manifest_path: Path) -> int:
    checksums = read_manifest(manifest_path)
    actual_files = relative_files(db_root)
    expected_files = set(checksums)
    if actual_files != expected_files:
        missing = sorted(expected_files - actual_files)
        unexpected = sorted(actual_files - expected_files)
        details: List[str] = []
        if missing:
            details.append(f"missing: {', '.join(missing[:5])}")
        if unexpected:
            details.append(f"unexpected: {', '.join(unexpected[:5])}")
        detail = "; ".join(details)
        raise SyncError(f"DB file list does not match manifest ({detail})")

    for relative, expected_hash in checksums.items():
        if file_sha256(db_root / relative) != expected_hash:
            raise SyncError(f"Checksum mismatch: {relative}")
    return len(checksums)


def replace_db(root: Path, downloaded_db: Path) -> None:
    destination = root / "db"
    backup = downloaded_db.parent / "previous-db"
    if destination.exists():
        destination.rename(backup)
    try:
        downloaded_db.rename(destination)
    except BaseException:
        if backup.exists() and not destination.exists():
            backup.rename(destination)
        raise
    if backup.exists():
        shutil.rmtree(backup)


def write_stamp(
    root: Path,
    object_format: str,
    commit: str,
    repository: str,
    channel: str,
    run_id: Optional[int],
) -> None:
    path = stamp_path(root)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(
        json.dumps(
            {
                "git_object_format": object_format,
                "commit": commit,
                "repository": repository,
                "channel": channel,
                "run_id": run_id,
            },
            indent=2,
        )
        + "\n",
        encoding="utf-8",
    )


def synchronize(root: Path, repositories: Iterable[str], force: bool) -> str:
    repository_list = list(repositories)
    object_format, commit = current_identity(root)
    artifact_key = f"{object_format}-{commit}"
    if already_synced(root, commit) and not force:
        return f"DB is already synchronized for {commit[:12]}."
    if db_is_dirty(root) and not force:
        raise SyncError(
            "Local db changes were found; refusing to overwrite them. "
            "Commit/stash them, or run again with --force."
        )

    selected_repository: Optional[str] = None
    channel: Optional[str] = None
    run_id: Optional[int] = None
    with tempfile.TemporaryDirectory(prefix=".db-sync-", dir=root) as temporary:
        temporary_root = Path(temporary)
        downloaded_db = temporary_root / "downloaded-db"
        downloaded_checksums = temporary_root / "downloaded-checksums"
        downloaded_db.mkdir()
        downloaded_checksums.mkdir()

        for repository in repository_list:
            if download_public_release(
                repository,
                object_format,
                commit,
                temporary_root,
                downloaded_db,
                downloaded_checksums,
            ):
                selected_repository = repository
                channel = "release"
                break

        if selected_repository is None and github_cli_authenticated(root):
            for repository in repository_list:
                try:
                    run_id = find_artifact_run(
                        root, repository, f"db-bundle-{artifact_key}"
                    )
                except SyncError:
                    continue
                if run_id is not None:
                    selected_repository = repository
                    channel = "actions"
                    break
            if selected_repository is not None and run_id is not None:
                bundle_directory = temporary_root / "actions-bundle"
                bundle_directory.mkdir()
                download_artifact(
                    root,
                    selected_repository,
                    run_id,
                    f"db-bundle-{artifact_key}",
                    bundle_directory,
                )
                archives = list(
                    bundle_directory.rglob(f"db-{artifact_key}.zip")
                )
                manifests = list(
                    bundle_directory.rglob(f"db-{artifact_key}.sha256")
                )
                if len(archives) != 1 or len(manifests) != 1:
                    raise SyncError(
                        f"Actions bundle for {artifact_key} is incomplete"
                    )
                extract_zip_safely(archives[0], downloaded_db)
                shutil.copy2(
                    manifests[0], downloaded_checksums / "db.sha256"
                )

        # Compatibility with artifacts produced before per-commit bundles.
        # Download the database and its separate checksums from the same run.
        if selected_repository is None and github_cli_authenticated(root):
            for repository in repository_list:
                try:
                    run_id = find_legacy_run(root, repository, commit)
                except SyncError:
                    continue
                if run_id is not None:
                    selected_repository = repository
                    channel = "actions-legacy"
                    break
            if selected_repository is not None and run_id is not None:
                artifact_name = f"db-{commit}"
                download_artifact(
                    root,
                    selected_repository,
                    run_id,
                    artifact_name,
                    downloaded_db,
                )
                download_artifact(
                    root,
                    selected_repository,
                    run_id,
                    f"{artifact_name}-checksums",
                    downloaded_checksums,
                )

        if selected_repository is None or channel is None:
            raise SyncError(
                f"No public DB release is available for {commit[:12]} yet. "
                "Retry after the commit-matched DB assets are published."
            )

        file_count = verify_db(
            downloaded_db, downloaded_checksums / "db.sha256"
        )

        if current_identity(root) != (object_format, commit):
            raise SyncError("HEAD changed while downloading; db was not replaced")
        if db_is_dirty(root) and not force:
            raise SyncError("Local db changed while downloading; db was not replaced")
        replace_db(root, downloaded_db)

    write_stamp(
        root,
        object_format,
        commit,
        selected_repository,
        channel,
        run_id,
    )
    source = f"{selected_repository} {channel}"
    if run_id is not None:
        source += f" run {run_id}"
    return (
        f"Synchronized {file_count} db files for {commit[:12]} "
        f"from {source}."
    )


def fail(message: str) -> NoReturn:
    print(f"db sync: {message}", file=sys.stderr)
    raise SystemExit(1)


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Fetch the Parser db artifact matching the current Git commit."
    )
    parser.add_argument(
        "--repo",
        metavar="OWNER/REPO",
        help="GitHub repository to query before the configured Git remotes",
    )
    parser.add_argument(
        "--force",
        action="store_true",
        help="replace db even if it is locally modified or already synchronized",
    )
    return parser.parse_args()


def main() -> None:
    if sys.version_info < MINIMUM_PYTHON:
        fail("Python 3.8 or newer is required")
    arguments = parse_args()
    try:
        root = Path(
            run(
                ["git", "rev-parse", "--show-toplevel"], Path.cwd()
            ).stdout.strip()
        )
        repositories = candidate_repositories(root, arguments.repo)
        print(synchronize(root, repositories, arguments.force))
    except SyncError as error:
        fail(str(error))


if __name__ == "__main__":
    main()
