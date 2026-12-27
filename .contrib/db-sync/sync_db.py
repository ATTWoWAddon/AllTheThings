#!/usr/bin/env python3
"""Download and verify the Parser db artifact for the current Git commit."""

from __future__ import annotations

import argparse
from contextlib import contextmanager
from datetime import datetime, timezone
import hashlib
import json
import os
import re
import shutil
import stat
import subprocess
import sys
import tempfile
import urllib.error
import urllib.request
import zipfile
import zlib
from pathlib import Path
from pathlib import PurePosixPath
from typing import Dict, Iterable, List, NamedTuple, NoReturn, Optional, Tuple


CANONICAL_REPOSITORY = "ATTWoWAddon/AllTheThings"
DEFAULT_RELEASE_REPOSITORY = "ATTWoWAddon/AllTheThings-DB"
LEGACY_RELEASE_TAG = "db-artifacts"
OBJECT_ID_RE = re.compile(r"^(?:[0-9a-f]{40}|[0-9a-f]{64})$")
WEEKLY_TAG_RE = re.compile(r"db-[0-9]{4}-W(?:0[1-9]|[1-4][0-9]|5[0-3])")
# The hash of each DB file is independent of Git's object format and the
# publisher's whole-asset receipts. Only the chosen constructor is supported.
FILE_HASH = hashlib.sha256
FILE_HASH_ALGORITHM = FILE_HASH().name.replace("_", "-")
FILE_HASH_HEX_LENGTH = FILE_HASH().digest_size * 2
CHECKSUM_RE = re.compile(r"^([0-9a-fA-F]+)  (.+)$")
MINIMUM_PYTHON = (3, 8)


class SyncError(RuntimeError):
    """A user-actionable db sync failure."""


class DownloadUnavailable(SyncError):
    """The repository or distribution service could not be reached."""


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


def weekly_release_tag(root: Path, commit: str) -> str:
    timestamp = git(root, "show", "-s", "--no-show-signature", "--no-notes", "--format=%ct", commit)
    try:
        utc = datetime.fromtimestamp(int(timestamp), timezone.utc)
    except (OSError, OverflowError, ValueError) as error:
        raise SyncError(f"Invalid Git committer timestamp for {commit}: {timestamp}") from error
    year, week, _ = utc.isocalendar()
    return f"db-{year:04}-W{week:02}"


def artifact_identities(root: Path, object_format: str, commit: str) -> Iterable[Tuple[str, str]]:
    yield object_format, commit
    if object_format != "sha256":
        return
    if git(root, "config", "--local", "--get", "extensions.compatObjectFormat", check=False) != "sha1":
        return
    # Ask Git for both directions. Older Git may echo an unsupported option or
    # return a storage OID, even when the command itself reports success.
    def translate(target: str, oid: str) -> str:
        result = run(["git", "rev-parse", f"--output-object-format={target}",
                        "--verify", oid], root, check=False)
        return result.stdout.strip() if result.returncode == 0 else ""

    alias = translate("sha1", commit)
    if re.fullmatch(r"[0-9a-f]{40}", alias) and translate("storage", alias) == commit:
        yield "sha1", alias


def stamp_path(root: Path) -> Path:
    path = Path(git(root, "rev-parse", "--git-path", "att-db-sync.json"))
    return path if path.is_absolute() else root / path


def read_stamp(root: Path) -> dict:
    try:
        value = json.loads(stamp_path(root).read_text(encoding="utf-8"))
    except (FileNotFoundError, ValueError):
        return {}
    return value if isinstance(value, dict) else {}


@contextmanager
def sync_lock(root: Path):
    # Keep the original lock for compatibility with older Python clients.
    state = stamp_path(root)
    if state.is_symlink() or (state.exists() and not state.is_file()):
        raise SyncError(f"Invalid DB sync record: {state}")
    with state.with_suffix(".lock").open("a+b") as lock:
        if os.name == "nt":
            import msvcrt
            lock.seek(0)
            try:
                msvcrt.locking(lock.fileno(), msvcrt.LK_NBLCK, 1)
            except OSError as error:
                raise SyncError("Another db sync is running") from error
        else:
            import fcntl
            try:
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            except BlockingIOError as error:
                raise SyncError("Another db sync is running") from error
        # Coordinate with the Bash and PowerShell clients as well.
        shared = state.with_suffix(".json.lockdir")
        try:
            shared.mkdir()
        except FileExistsError as error:
            raise SyncError("Another db sync is running") from error
        try:
            yield
        finally:
            shared.rmdir()


def checkout_repo_db(root: Path, commit: str, temporary: Path) -> Path:
    # A private index applies the same checkout filters and line endings as Git,
    # without updating the user's index, working tree, or checkout hooks.
    target = temporary / "checkout"
    target.mkdir()
    env = dict(os.environ, GIT_INDEX_FILE=str(temporary / "checkout.index"))
    paths = subprocess.check_output(
        ["git", "ls-tree", "-r", "-z", "--name-only", commit, "--", "db"], cwd=root
    )
    if not paths:
        raise SyncError(f"No tracked db files exist at {commit[:12]}")
    subprocess.run(["git", "read-tree", commit], cwd=root, env=env, check=True)
    subprocess.run(
        ["git", "checkout-index", "--ignore-skip-worktree-bits",
        "--prefix=" + target.as_posix() + "/", "--stdin", "-z"],
        cwd=root, env=env, input=paths, check=True,
    )
    return target / "db"


def artifact_run_ids(root: Path, repository: str, artifact_name: str) -> Iterable[int]:
    # Find candidates by exact artifact name. The old Parser workflow no
    # longer exists on master, but its unexpired exports can still be used.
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
        raise DownloadUnavailable(detail or f"Unable to query artifacts in {repository}")

    try:
        artifacts = json.loads(result.stdout).get("artifacts", [])
    except (AttributeError, json.JSONDecodeError) as error:
        raise SyncError("GitHub CLI returned invalid artifact data") from error

    candidates = [
        item
        for item in artifacts
        if item.get("name") == artifact_name
        and not item.get("expired", False)
        and (item.get("workflow_run") or {}).get("id")
    ]
    for candidate in sorted(candidates, key=lambda item: item.get("updated_at", ""), reverse=True):
        yield int(candidate["workflow_run"]["id"])


def find_legacy_run(root: Path, repository: str, commit: str) -> Optional[int]:
    # Neither the generic db nor db-output from Release carries checksums.
    # Require the historical pair from the same successful push of this commit.
    name = f"db-{commit}"
    for run_id in artifact_run_ids(root, repository, name):
        url = f"repos/{repository}/actions/runs/{run_id}"
        result = run(["gh", "api", url], root, check=False)
        if result.returncode:
            continue
        try:
            workflow = json.loads(result.stdout)
        except json.JSONDecodeError as error:
            raise SyncError("GitHub CLI returned invalid workflow-run data") from error
        if not (
            isinstance(workflow, dict)
            and str(workflow.get("path", "")).partition("@")[0] in (
                ".github/workflows/Parser.yml",
                ".github/workflows/Release.yml",
            )
            and workflow.get("event") == "push"
            and workflow.get("conclusion") == "success"
            and str(workflow.get("head_sha", "")).lower() == commit
        ):
            continue
        result = run(["gh", "api", f"{url}/artifacts?per_page=100"], root, check=False)
        if result.returncode:
            continue
        artifacts = json.loads(result.stdout)["artifacts"]
        names = {entry["name"] for entry in artifacts if not entry["expired"]}
        if {name, f"{name}-checksums"} <= names:
            return run_id
    return None


def bundle_run_access(root: Path, repository: str, run_id: int, commit: str) -> Optional[str]:
    """Classify a run once, including when a user requests its ID explicitly."""
    result = run(
        ["gh", "api", f"repos/{repository}/actions/runs/{run_id}"], root,
        check=False,
    )
    if result.returncode:
        return None
    metadata = json.loads(result.stdout)
    if metadata.get("path") != ".github/workflows/ParserDistribution.yml":
        return None
    event = metadata.get("event")
    branch = metadata.get("head_branch")
    matches_head = metadata.get("head_sha") == commit
    # Only master dispatches can backfill an ancestor named by the bundle.
    if ((event == "workflow_dispatch" and branch == "master")
            or (event == "push" and matches_head and branch in ("master", "CI-test"))):
        return "automatic" if metadata.get("conclusion") == "success" else "explicit"
    if event == "workflow_dispatch" and matches_head:
        return "explicit"
    if event == "pull_request" and (matches_head or any(
        pr.get("head", {}).get("sha") == commit for pr in metadata.get("pull_requests", [])
    )):
        return "explicit"
    return None


def find_bundle_run(
    root: Path, repository: str, artifact_name: str, commit: str
) -> Optional[int]:
    for run_id in artifact_run_ids(root, repository, artifact_name):
        if bundle_run_access(root, repository, run_id, commit) == "automatic":
            return run_id
    return None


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
        error.close()
        if error.code == 404:
            return False
        raise DownloadUnavailable(f"Public DB download failed with HTTP {error.code}") from error
    except (urllib.error.URLError, TimeoutError, ConnectionError) as error:
        raise DownloadUnavailable(f"Public DB download failed: {error}") from error
    return True


def valid_db_path(name: str) -> bool:
    return (not re.search(r"[\\:\x00-\x1f\x7f]", name)
            and all(part not in ("", ".", "..") for part in name.split("/")))


def extract_zip_safely(archive: Path, destination: Path) -> None:
    destination_root = destination.resolve()
    try:
        with zipfile.ZipFile(archive) as bundle:
            seen = set()
            for member in bundle.infolist():
                name = member.orig_filename
                if member.is_dir():
                    name = name[:-1]
                if (not valid_db_path(name) or name.casefold() in seen
                        or member.flag_bits & 1 or stat.S_ISLNK(member.external_attr >> 16)):
                    raise SyncError(f"Unsafe or duplicate path in DB archive: {name}")
                seen.add(name.casefold())
                relative = PurePosixPath(name)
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
    except (zipfile.BadZipFile, zlib.error, EOFError, NotImplementedError) as error:
        raise SyncError("The public DB asset is not a valid ZIP archive") from error


class Origin(NamedTuple):
    channel: str
    repository: Optional[str] = None
    run_id: Optional[int] = None
    release_tag: Optional[str] = None
    artifact_object_format: Optional[str] = None
    artifact_commit: Optional[str] = None
    run_access: Optional[str] = None


def release_prefixes(repository: str, tag: str, object_format: str, commit: str) -> Iterable[str]:
    base = f"https://github.com/{repository}/releases/download/{tag}"
    yield f"{base}/db-{object_format}-{commit}"
    if tag == LEGACY_RELEASE_TAG and object_format == "sha1":
        yield f"{base}/db-{commit}"


def manifest_name(stem: str = "db") -> str:
    return f"{stem}.{FILE_HASH_ALGORITHM}"


def download_public_release(
    repository: str,
    tag: str,
    object_format: str,
    commit: str,
    temporary_root: Path,
    downloaded_db: Path,
    downloaded_checksums: Path,
) -> Optional[Path]:
    archive = temporary_root / "db.zip"
    for url in release_prefixes(repository, tag, object_format, commit):
        manifest = downloaded_checksums / manifest_name()
        if not download_public_file(f"{url}.zip", archive):
            continue
        if not download_public_file(manifest_name(url), manifest):
            archive.unlink(missing_ok=True)
            continue
        extract_zip_safely(archive, downloaded_db)
        return archive
    return None


def download_artifact(
    root: Path,
    repository: str,
    run_id: int,
    artifact_name: str,
    destination: Path,
) -> None:
    result = run(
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
        check=False,
    )
    if result.returncode:
        raise DownloadUnavailable(result.stderr.strip() or f"Cannot download {artifact_name}")


def read_manifest(manifest_path: Path) -> Dict[str, str]:
    if manifest_path.suffix != f".{FILE_HASH_ALGORITHM}":
        raise SyncError("Unsupported file hash algorithm in manifest name")
    checksums: Dict[str, str] = {}
    try:
        lines = manifest_path.read_text(encoding="utf-8-sig").splitlines()
    except OSError as error:
        raise SyncError(f"The checksum artifact does not contain {manifest_path.name}") from error

    for line_number, line in enumerate(lines, start=1):
        match = CHECKSUM_RE.fullmatch(line)
        if not match or len(match.group(1)) != FILE_HASH_HEX_LENGTH:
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


def hash_file(path: Path, factory) -> str:
    digest = factory()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def file_checksums(directory: Path) -> Dict[str, str]:
    if directory.is_symlink() or (directory.exists() and not directory.is_dir()):
        raise SyncError(f"Expected a regular db directory: {directory}")
    if not directory.exists():
        return {}
    result = {}
    for base, directories, files in os.walk(directory, onerror=raise_walk_error):
        for name in directories + files:
            path = Path(base) / name
            if path.is_symlink() or (not path.is_dir() and not path.is_file()):
                raise SyncError(f"Unsupported file in db: {path}")
        for name in files:
            path = Path(base) / name
            result[path.relative_to(directory).as_posix()] = hash_file(path, FILE_HASH)
    return result


def raise_walk_error(error: OSError) -> None:
    raise error


def verify_db(directory: Path, manifest: Path) -> Dict[str, str]:
    expected = read_manifest(manifest)
    actual = file_checksums(directory)
    if expected.keys() != actual.keys():
        raise SyncError("DB file list does not match manifest")
    for name, digest in expected.items():
        if actual[name] != digest:
            raise SyncError(f"Checksum mismatch: {name}")
    return actual


def fetch_db(root: Path, repositories: List[str], object_format: str, commit: str,
            source: str, temporary: Path, requested_run: Optional[int], release_repository: str):
    downloaded = temporary / "downloaded-db"
    downloaded.mkdir()
    checksums = temporary / "checksums"
    checksums.mkdir()
    manifest = checksums / manifest_name()
    identities = list(artifact_identities(root, object_format, commit))
    if source in ("auto", "release"):
        week = weekly_release_tag(root, commit)
        for fmt, oid in identities:
            locations = [(release_repository, week), (release_repository, f"db-{oid}")]
            locations.extend((repo, LEGACY_RELEASE_TAG) for repo in repositories)
            for repository, tag in locations:
                try:
                    archive = download_public_release(
                        repository, tag, fmt, oid, temporary, downloaded, checksums
                    )
                except DownloadUnavailable:
                    continue
                if archive:
                    origin = Origin("release", repository, release_tag=tag,
                                    artifact_object_format=fmt, artifact_commit=oid)
                    return downloaded, verify_db(downloaded, manifest), origin, archive

    if source in ("auto", "actions") and github_cli_authenticated(root):
        for fmt, oid in identities:
            key = f"{fmt}-{oid}"
            name = f"db-bundle-{key}"
            for repository in repositories:
                if requested_run is None:
                    access = "automatic"
                    try:
                        run_id = find_bundle_run(root, repository, name, oid)
                    except DownloadUnavailable:
                        continue
                else:
                    access = bundle_run_access(root, repository, requested_run, oid)
                    if access is None:
                        continue
                    # A master backfill can publish a different OID from the run
                    # head. Resolve the exact filename before choosing an alias.
                    if len(identities) > 1 and not run_has_bundle(root, repository, requested_run, name):
                        continue
                    run_id = requested_run
                if run_id is None:
                    continue
                # Never reuse a partial download from a different remote.
                bundle = Path(tempfile.mkdtemp(dir=temporary)) / "actions-bundle"
                try:
                    download_artifact(root, repository, run_id, name, bundle)
                except DownloadUnavailable:
                    if source != "auto":
                        raise
                    continue
                archives = list(bundle.rglob(f"db-{key}.zip"))
                manifests = list(bundle.rglob(manifest_name(f"db-{key}")))
                if len(archives) != 1 or len(manifests) != 1:
                    raise SyncError(f"Actions bundle for {key} is incomplete")
                if archives[0].is_symlink() or manifests[0].is_symlink():
                    raise SyncError("Unexpected symbolic link in Actions bundle")
                extract_zip_safely(archives[0], downloaded)
                origin = Origin("actions", repository, run_id, artifact_object_format=fmt,
                                artifact_commit=oid, run_access=access)
                return downloaded, verify_db(downloaded, manifests[0]), origin, archives[0]

            # Older runs published separate DB and checksum artifacts.
            if requested_run is None:
                for repository in repositories:
                    try:
                        run_id = find_legacy_run(root, repository, oid)
                    except DownloadUnavailable:
                        continue
                    if run_id is not None:
                        name = f"db-{oid}"
                        attempt = Path(tempfile.mkdtemp(dir=temporary))
                        legacy = attempt / "db"
                        legacy.mkdir()
                        try:
                            download_artifact(root, repository, run_id, name, legacy)
                            download_artifact(root, repository, run_id, f"{name}-checksums", attempt)
                        except DownloadUnavailable:
                            if source != "auto":
                                raise
                            continue
                        origin = Origin("actions-legacy", repository, run_id,
                                        artifact_object_format=fmt, artifact_commit=oid)
                        return legacy, verify_db(legacy, attempt / manifest_name()), origin, None

    raise DownloadUnavailable(f"No {source} artifact is available for {commit[:12]}. "
                                "Retry later or use --source repo for the tracked database.")


def run_has_bundle(root: Path, repository: str, run_id: int, name: str) -> bool:
    result = run(["gh", "api", f"repos/{repository}/actions/runs/{run_id}/artifacts?name={name}"],
                root, check=False)
    if result.returncode:
        raise SyncError(result.stderr.strip() or "Unable to check the requested Actions run")
    return any(item["name"] == name and not item["expired"]
                for item in json.loads(result.stdout)["artifacts"])


def guard_staged(root: Path, commit: str) -> None:
    result = run(["git", "diff", "--cached", "--quiet", commit, "--", "db"], root, check=False)
    if result.returncode == 1:
        raise SyncError("Local db changes are staged; commit or unstage them first")
    if result.returncode:
        raise SyncError(result.stderr.strip() or "Unable to verify the Git index")


def previous_manifest(root: Path, stamp: dict, temporary: Path) -> Dict[str, str]:
    # V1 stamps did not retain digests. Fetch only evidence from the recorded
    # source/run. Never trust an old SHA alone to discard an edited local file.
    repository = stamp.get("repository")
    commit = stamp.get("artifact_commit", stamp.get("commit"))
    object_format = stamp.get("artifact_object_format", stamp.get("git_object_format"))
    if (not isinstance(repository, str) or not re.fullmatch(r"[\w.-]+/[\w.-]+", repository)
            or not isinstance(commit, str) or not OBJECT_ID_RE.fullmatch(commit)
            or {"sha1": 40, "sha256": 64}.get(object_format) != len(commit)):
        return {}
    directory = temporary / "previous-manifest"
    directory.mkdir()
    manifest = directory / manifest_name("previous")
    if stamp.get("channel") == "release":
        tag = stamp.get("release_tag", LEGACY_RELEASE_TAG)
        if (not isinstance(tag, str) or
                (tag not in (LEGACY_RELEASE_TAG, f"db-{commit}") and not WEEKLY_TAG_RE.fullmatch(tag))):
            return {}
        for url in release_prefixes(repository, tag, object_format, commit):
            if download_public_file(manifest_name(url), manifest):
                return read_manifest(manifest)
    run_id = stamp.get("run_id")
    if stamp.get("channel") in ("actions", "actions-legacy") and isinstance(run_id, int):
        if not github_cli_authenticated(root):
            return {}
        if stamp["channel"] == "actions-legacy":
            download_artifact(root, repository, run_id, f"db-{commit}-checksums", directory)
            return read_manifest(directory / manifest_name())
        key = f"{object_format}-{commit}"
        download_artifact(root, repository, run_id, f"db-bundle-{key}", directory)
        matches = list(directory.rglob(manifest_name(f"db-{key}")))
        if len(matches) == 1:
            return read_manifest(matches[0])
    return {}


def safe_to_replace(root: Path, commit: str, stamp: dict, current: Dict[str, str],
                    checkout: Path, proposed: Dict[str, str], temporary: Path) -> bool:
    repo = file_checksums(checkout)
    if current == repo or current == proposed:
        return True
    previous = stamp.get("files")
    if previous is None:
        try:
            previous = previous_manifest(root, stamp, temporary) if stamp else {}
        except SyncError as error:
            raise SyncError(f"Unable to verify the previously installed db: {error}. "
                            "Local files were preserved.") from error
        if not previous:
            return False
        if current == previous:
            return True
    old_commit = stamp.get("commit", "")
    if (old_commit == commit or not isinstance(previous, dict)
            or not isinstance(old_commit, str) or not OBJECT_ID_RE.fullmatch(old_commit)):
        return False
    changed = subprocess.run(
        ["git", "diff", "--name-only", "--no-renames", "-z", old_commit, commit, "--", "db"],
        cwd=root, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
    )
    if changed.returncode:
        return False
    checkout_paths = {os.fsdecode(path[len(b"db/"):]) for path in changed.stdout.split(b"\0") if path}
    return all(
        current.get(path) == previous.get(path)
        or (path in checkout_paths and current.get(path) == repo.get(path))
        for path in current.keys() | previous.keys()
    )


def cache_path(state: Path) -> Path:
    # Keep the cache next to this worktree's stamp, even for linked worktrees.
    cache = state.with_suffix("") / "last-good"
    previous = cache.with_suffix(".previous")
    for path in (cache.parent, cache, previous):
        if path.is_symlink() or (path.exists() and not path.is_dir()):
            raise SyncError(f"Unsafe cache directory: {path}")
    return cache


def publish_cache(state: Path, record: dict, archive: Optional[Path], db: Path) -> None:
    # Publish only after the DB and its sync record have both been installed.
    cache = cache_path(state)
    cache.parent.mkdir(exist_ok=True)
    previous = cache.with_suffix(".previous")
    with tempfile.TemporaryDirectory(dir=cache.parent, prefix="incoming-") as temporary:
        staged = Path(temporary) / "last-good"
        staged.mkdir()
        if archive is not None:
            shutil.copyfile(archive, staged / "db.zip")
        else:
            # Legacy Actions artifacts have no ZIP. Never cache edits made
            # after installation, or follow a link into another directory.
            if db.is_symlink():
                raise SyncError("Unexpected link in legacy DB")
            shutil.copytree(db, staged / "db", symlinks=True)
            if file_checksums(staged / "db") != record["files"]:
                raise SyncError("Installed DB changed before it could be cached")
        (staged / "record.json").write_text(json.dumps(record, indent=2) + "\n", encoding="utf-8")
        if cache.exists():
            if previous.exists():
                shutil.rmtree(previous)
            cache.rename(previous)
        try:
            staged.rename(cache)
        except BaseException:
            if previous.exists():
                previous.rename(cache)
            raise
        if previous.exists():
            shutil.rmtree(previous)


def unique_fields(pairs: list) -> dict:
    result = dict(pairs)
    if len(result) != len(pairs):
        raise SyncError("Duplicate key in cache record")
    return result


def cached_origin(record: dict, repositories: List[str]) -> Origin:
    fields = {"git_object_format", "commit", "file_hash_algorithm", "files", *Origin._fields}
    if not isinstance(record, dict):
        raise SyncError("Invalid cache record")
    # A pre-upgrade bundle could be a PR preview. Other channels retain
    # their existing record schema, including the legacy Actions pair.
    if record.get("channel") != "actions":
        fields.remove("run_access")
    elif record.get("run_access") != "automatic":
        raise SyncError("Unverified cached Actions run")
    if set(record) != fields:
        raise SyncError("Invalid cache record")
    for fmt, oid in (("git_object_format", "commit"), ("artifact_object_format", "artifact_commit")):
        value = record[oid]
        if (not isinstance(value, str) or not OBJECT_ID_RE.fullmatch(value)
                or record[fmt] != ("sha1" if len(value) == 40 else "sha256")):
            raise SyncError("Invalid cached commit identity")
    origin = Origin(**{key: record[key] for key in Origin._fields if key in record})
    if (origin.artifact_commit != record["commit"]
            and (record["git_object_format"], origin.artifact_object_format) != ("sha256", "sha1")):
        raise SyncError("Inconsistent cached commit identities")
    if (not isinstance(origin.repository, str)
            or not re.fullmatch(r"[\w.-]+/[\w.-]+", origin.repository)
            or origin.repository.casefold() not in {repo.casefold() for repo in repositories}):
        raise SyncError("Unrecognized cached repository")
    if origin.channel == "release":
        tag = origin.release_tag
        if (origin.run_id is not None or not isinstance(tag, str)
                or (tag not in (LEGACY_RELEASE_TAG, f"db-{origin.artifact_commit}")
                    and not WEEKLY_TAG_RE.fullmatch(tag))):
            raise SyncError("Invalid cached release")
    elif (origin.channel not in ("actions", "actions-legacy") or origin.release_tag is not None
        or type(origin.run_id) is not int or origin.run_id < 1):
        raise SyncError("Invalid cached Actions run")
    files = record["files"]
    if (record["file_hash_algorithm"] != FILE_HASH_ALGORITHM or not isinstance(files, dict)
            or not files or not all(valid_db_path(path) for path in files)
            or len({path.casefold() for path in files}) != len(files)
            or not all(isinstance(digest, str) and len(digest) == FILE_HASH_HEX_LENGTH
                        and re.fullmatch(r"[0-9a-f]+", digest) for digest in files.values())):
        raise SyncError("Invalid cached manifest")
    return origin


def read_cache(state: Path, repositories: List[str], temporary: Path):
    cache = cache_path(state)
    if not cache.exists():
        # Read the backup in place if publication was interrupted.
        cache = cache.with_suffix(".previous")
        if not cache.exists():
            return None
    path = cache / "record.json"
    if path.is_symlink() or not path.is_file():
        raise SyncError("Missing or unsafe cache record")
    record = json.loads(path.read_text(encoding="utf-8-sig"), object_pairs_hook=unique_fields)
    origin = cached_origin(record, repositories)
    selected = temporary / "cached-db"
    if origin.channel == "actions-legacy":
        tree = cache / "db"
        if tree.is_symlink() or not tree.is_dir():
            raise SyncError("Missing or unsafe cached DB")
        shutil.copytree(tree, selected, symlinks=True)
    else:
        archive = cache / "db.zip"
        if archive.is_symlink() or not archive.is_file():
            raise SyncError("Missing or unsafe cached archive")
        extract_zip_safely(archive, selected)
    # Compare the complete file set and every digest before touching db/.
    files = file_checksums(selected)
    if files != record["files"]:
        raise SyncError("Cached DB does not match its manifest")
    return selected, files, origin._replace(channel="cache", run_access=None)


def synchronize(root: Path, repositories: Iterable[str], force: bool,
                source: str = "auto", requested_run: Optional[int] = None,
                release_repository: str = DEFAULT_RELEASE_REPOSITORY) -> str:
    with sync_lock(root):
        return synchronize_locked(
            root, list(repositories), force, source, requested_run, release_repository
        )


def synchronize_locked(root: Path, repositories: List[str], force: bool,
                        source: str, requested_run: Optional[int], release_repository: str) -> str:
    object_format, commit = current_identity(root)
    stamp = read_stamp(root)
    if "file_hash_algorithm" in stamp and stamp["file_hash_algorithm"] != FILE_HASH_ALGORITHM:
        raise SyncError("Unsupported file hash algorithm in DB sync record")
    guard_staged(root, commit)
    current = file_checksums(root / "db")
    installed = stamp.get("channel")
    same_channel = (installed == source or (source == "auto" and installed == "release")
                    or (source == "actions" and installed == "actions-legacy"))
    if installed == "release":
        # Both layouts on the dedicated release repository are immutable by OID.
        # A fixed-tag legacy copy can still move to a dedicated release.
        tag = stamp.get("release_tag")
        same_repo = (stamp.get("repository") == release_repository and isinstance(tag, str)
                    and (tag == f"db-{stamp.get('artifact_commit', commit)}" or WEEKLY_TAG_RE.fullmatch(tag)))
    else:
        same_repo = source == "repo" or stamp.get("repository") in repositories[:1]
    # A preview can satisfy a repeat request for its exact ID, never an
    # unpinned request. Old Actions records must be checked again online.
    if requested_run is None:
        same_run = installed != "actions" or stamp.get("run_access") == "automatic"
    else:
        same_run = installed == "actions" and requested_run == stamp.get("run_id")
    if (not force and stamp.get("commit") == commit and same_channel and same_repo
            and current == stamp.get("files") and same_run):
        return f"DB is already synchronized for {commit[:12]} from {installed}."

    with tempfile.TemporaryDirectory(prefix=".db-sync-", dir=root) as temporary:
        temp = Path(temporary)
        state = stamp_path(root)
        origin = Origin("repo")
        archive = None
        if source != "repo":
            try:
                selected, files, origin, archive = fetch_db(
                    root, repositories, object_format, commit, source, temp, requested_run,
                    release_repository,
                )
            except DownloadUnavailable:
                if source != "auto":
                    raise
                try:
                    cached = read_cache(state, [release_repository, *repositories], temp)
                except (OSError, ValueError, RuntimeError) as error:
                    print(f"WARNING: Ignoring unusable DB cache: {error}", file=sys.stderr)
                    cached = None
                if cached:
                    selected, files, origin = cached
        if origin.channel == "repo":
            selected = checkout_repo_db(root, commit, temp)
            files = file_checksums(selected)
        if not force and current != stamp.get("files"):
            checkout = selected if origin.channel == "repo" else checkout_repo_db(root, commit, temp)
            if not safe_to_replace(root, commit, stamp, current, checkout, files, temp):
                raise SyncError("Local db changes were found; refusing to overwrite them. "
                                "Move or stash them, or use --force for intentional replacement.")

        new_stamp = {
            "git_object_format": object_format, "commit": commit,
            **origin._asdict(),
            "file_hash_algorithm": FILE_HASH_ALGORITHM,
            "files": files,
        }
        if origin.run_access is None:
            del new_stamp["run_access"]
        # Prepare the new state on the same filesystem as the worktree's gitdir.
        with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", dir=state.parent,
                                        prefix="att-db-sync-", delete=False) as pending:
            pending_path = Path(pending.name)
            json.dump(new_stamp, pending, indent=2)
            pending.write("\n")
        try:
            if current_identity(root) != (object_format, commit):
                raise SyncError("HEAD changed during synchronization; db was not replaced")
            guard_staged(root, commit)
            if file_checksums(root / "db") != current:
                raise SyncError("Local db changed during synchronization; db was not replaced")
            backup = temp / "previous-db"
            destination = root / "db"
            if destination.exists():
                destination.rename(backup)
            try:
                selected.rename(destination)
                try:
                    pending_path.replace(state)
                except BaseException:
                    destination.rename(selected)
                    raise
            except BaseException:
                if backup.exists():
                    backup.rename(destination)
                raise
        finally:
            pending_path.unlink(missing_ok=True)
        # Keep the last eligible download while a preview is installed.
        if (origin.channel in ("release", "actions-legacy")
                or (origin.channel == "actions" and origin.run_access == "automatic")):
            try:
                publish_cache(state, new_stamp, archive, destination)
            except (OSError, SyncError) as error:
                print(f"WARNING: DB installed but could not update the cache: {error}", file=sys.stderr)
        elif source == "auto":
            fallback = (f"cached DB for {origin.artifact_commit} (may be incompatible)"
                        if origin.channel == "cache" else "tracked repository DB")
            print(f"WARNING: No remote DB available for {commit}. Using {fallback}.", file=sys.stderr)
    provenance = "repository HEAD"
    if origin.repository:
        provenance = f"{origin.repository} {origin.channel}"
    if origin.channel == "cache":
        provenance += f" for {origin.artifact_commit}"
    if origin.release_tag:
        provenance += f" {origin.release_tag}"
    if origin.run_id is not None:
        provenance += f" run {origin.run_id}"
    return f"Synchronized {len(files)} db files for {commit[:12]} from {provenance}."


# Keep the installed launcher independent of the destination checkout. Git runs
# post-checkout from that worktree even when core.hooksPath is absolute.
CHECKOUT_HOOK = b"""#!/bin/sh
# AllTheThings DB sync
[ "$3" = 1 ] || exit 0
export ATT_DB_CHECKOUT_FROM="$1"
client="$(dirname "$0")/../sync_db.py"
case "$(uname -s 2>/dev/null)" in
    MINGW*|MSYS*|CYGWIN*)
        if command -v py >/dev/null 2>&1; then
            py -3 "$client" || :
            exit 0
        fi ;;
esac
if command -v python3 >/dev/null 2>&1; then
    python3 "$client" || :
elif command -v python >/dev/null 2>&1; then
    python "$client" || :
else
    echo "db sync: Python 3.8 or newer is required; skipping checkout sync." >&2
fi
exit 0
"""

# Upgrade only the stock handler that predates the old-HEAD hint.
PREVIOUS_CHECKOUT_HOOK = CHECKOUT_HOOK.replace(b'export ATT_DB_CHECKOUT_FROM="$1"\n', b'')

# Pristine versions of the repository hooks that used to be enabled with
# core.hooksPath=.githooks. A customized launcher or extra active hook stays put.
LEGACY_HOOK_HASHES = {
    "post-checkout": {
        "8a6722a767d8a5aaf0694b48f238644382d9f95ca16da5b0c261ab2ff2bac90d",
        "7fae3fac354bc105802afa75c5a814f8caff33dbbca53903ef687a26d0e41e41",
        "6f35213fe62fa3281a9dce66dcdc8156c0c6b287a9f22e031dbd109f9526956d",
    },
    "run-db-sync": {
        "65c097ebd4be57291e925387518d3851b3e70f13295b8ff5cd2191ab696a3be4",
        "05aa61a0510f3c7ff8d1ca61b7553ccf7ba8c33f3cd9cba5b028fb7d90360ff5",
        "acffb18f433c75b39ce0c9488a0db3f72e2bf5e1f49fd6b682b6bf1b46350ea6",
    },
}


def executable_hooks(directory: Path):
    if directory.is_dir():
        for path in directory.iterdir():
            if not path.name.endswith(".sample") and path.is_file() and os.access(path, os.X_OK):
                yield path


def stock_hook_worktrees(root: Path) -> bool:
    # core.hooksPath is clone-local, so an upgrade affects linked worktrees too.
    entries = subprocess.check_output(["git", "worktree", "list", "--porcelain", "-z"], cwd=root)
    for entry in entries.split(b"\0"):
        if not entry.startswith(b"worktree "):
            continue
        worktree = Path(os.fsdecode(entry[len(b"worktree "):]))
        if not worktree.is_dir():
            return False
        for hook in executable_hooks(worktree / ".githooks"):
            if hook.is_symlink() or hook.name not in LEGACY_HOOK_HASHES:
                return False
            digest = hashlib.sha256(hook.read_bytes().replace(b"\r\n", b"\n")).hexdigest()
            if digest not in LEGACY_HOOK_HASHES[hook.name]:
                return False
    return True


def install_file(path: Path, content: bytes, mode: int) -> None:
    if path.is_symlink():
        raise SyncError(f"Refusing to replace symbolic link {path}")
    stream = tempfile.NamedTemporaryFile(dir=path.parent, delete=False)
    temporary = Path(stream.name)
    try:
        with stream:
            stream.write(content)
        temporary.chmod(mode)
        temporary.replace(path)
    finally:
        temporary.unlink(missing_ok=True)


def install_hook(root: Path) -> str:
    common = (root / git(root, "rev-parse", "--git-common-dir")).resolve()
    runtime = common / "att-db-sync"
    hooks = runtime / "hooks"
    for directory in (runtime, hooks):
        if directory.is_symlink():
            raise SyncError(f"Refusing to install through symbolic link {directory}")
        directory.mkdir(mode=0o755, exist_ok=True)
    hook = hooks / "post-checkout"
    client = runtime / "sync_db.py"
    if hook.is_symlink() or (hook.exists() and hook.read_bytes() not in (CHECKOUT_HOOK, PREVIOUS_CHECKOUT_HOOK)):
        raise SyncError(f"Preserving custom hook at {hook}; choose another integration setup.")
    content = Path(__file__).read_bytes()
    if client.exists() and not hook.exists() and client.read_bytes() != content:
        raise SyncError(f"Preserving an existing unmanaged client at {client}")
    install_file(client, content, 0o644)
    install_file(hook, CHECKOUT_HOOK, 0o755)

    result = run(["git", "config", "--show-scope", "--get", "core.hooksPath"], root, check=False)
    if result.returncode not in (0, 1):
        raise SyncError(result.stderr.strip() or "Could not read core.hooksPath")
    scope, _, configured = result.stdout.rstrip("\n").partition("\t")
    if result.returncode == 0:
        selected = Path(configured)
        if selected.is_absolute() and selected.resolve() == hooks:
            return f"Updated the installed checkout hook at {hook}."
        protected = not (scope == "local" and configured == ".githooks" and stock_hook_worktrees(root))
    else:
        protected = any(executable_hooks(common / "hooks"))
    if protected or any(p != hook for p in executable_hooks(hooks)):
        return (f"Kept the existing Git hooks configuration. To enable DB sync, "
                f"call this installed handler with the original post-checkout arguments: {hook}")
    run(["git", "config", "--local", "core.hooksPath", hooks.as_posix()], root)
    return f"Enabled the checkout hook for this clone and its linked worktrees at {hook}."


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
        help="source repository to query first for Actions and historical db-artifacts releases",
    )
    parser.add_argument(
        "--release-repo", metavar="OWNER/REPO",
        default=os.environ.get("ATT_DB_RELEASE_REPOSITORY") or DEFAULT_RELEASE_REPOSITORY,
        help="repository with weekly DB releases (default: %(default)s)",
    )
    parser.add_argument(
        "--force",
        action="store_true",
        help="replace locally modified db files (staged changes are always protected)",
    )
    parser.add_argument(
        "--source", choices=("auto", "repo", "release", "actions"), default="auto",
        help="choose a DB source (auto: release, Actions, last verified cache, then repository)",
    )
    parser.add_argument("--run-id", type=int, help="download the named bundle from this Actions run")
    parser.add_argument("--install-hook", action="store_true",
                        help="install the checkout hook and sync client in the clone's shared Git directory")
    arguments = parser.parse_args()
    if arguments.run_id is not None and arguments.run_id < 1:
        parser.error("--run-id must be a positive Actions run ID")
    if arguments.run_id is not None and (arguments.source != "actions" or not arguments.repo):
        parser.error("--run-id requires --source actions and --repo OWNER/REPO")
    return arguments


def possible_apply_checkout(root: Path) -> bool:
    """Keep a clean detached checkout intact if --apply may be about to replay."""
    # Only the hook passes the old HEAD. Manual sync must remain available.
    # A new worktree can have ORIG_HEAD, but its old ID is all zeros.
    old = os.environ.get("ATT_DB_CHECKOUT_FROM", "")
    if not old.strip("0") or git(root, "symbolic-ref", "-q", "HEAD", check=False):
        return False
    original = git(root, "rev-parse", "--verify", "-q", "ORIG_HEAD", check=False)
    if not original:
        return False
    # Rebase starts clean. After a no-op pull, a switch can retain files
    # from a previous Release. Let normal sync verify them and protect edits.
    diff = run(["git", "--no-optional-locks", "diff", "--quiet", "--no-ext-diff",
                "--ignore-submodules=all", "--", "db"], root, check=False)
    if diff.returncode:
        return diff.returncode != 1  # An error does not prove this is a normal switch.
    # With an explicit topic, ORIG_HEAD need not match either checkout
    # argument. Its local branch still points at the old tip during replay.
    if old in (original, git(root, "rev-parse", "HEAD")):
        return True
    branch = run(
        ["git", "for-each-ref", "--count=1", "--format=%(refname)", f"--points-at={original}", "refs/heads"],
        root, check=False,
    )
    return branch.returncode != 0 or bool(branch.stdout.strip())


def skip_automatic_sync(root: Path) -> bool:
    """Keep the optional Python checkout hook in sync with sync-db.sh."""
    directory = Path(git(root, "rev-parse", "--absolute-git-dir"))
    if any((directory / name).is_dir() for name in ("rebase-merge", "rebase-apply")):
        return True
    # With --apply the hook may run before Git creates rebase-apply.
    subject = git(
        root, "reflog", "show", "-1", "--format=%gs", "--no-show-signature", "--no-notes", "HEAD", check=False
    )
    if " (start): checkout " in subject:
        return True
    if not subject and possible_apply_checkout(root):
        print(
            "db sync: No HEAD reflog. This may be a rebase. Skipping automatic DB sync.\n"
            "Run sync_db.py manually after checkout or rebase.", file=sys.stderr,
        )
        return True
    if git(root, "config", "--bool", "core.sparseCheckout", check=False) != "true":
        return False
    # Only skip a wholly excluded DB. Missing tracked files are local edits.
    entries = git(root, "ls-files", "--sparse", "-t", "--", "db").splitlines()
    return bool(entries) and all(line.startswith("S ") for line in entries)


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
        if arguments.install_hook:
            print(install_hook(root))
            return
        if arguments.source == "auto" and skip_automatic_sync(root):
            return
        repositories = (
            [arguments.repo] if arguments.run_id
            else candidate_repositories(root, arguments.repo)
        )
        print(synchronize(
            root, repositories, arguments.force, arguments.source, arguments.run_id,
            arguments.release_repo,
        ))
    except (OSError, SyncError, subprocess.CalledProcessError) as error:
        fail(str(error))


if __name__ == "__main__":
    main()
