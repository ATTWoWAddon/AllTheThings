"""Exercise source switching in disposable Git worktrees with real release bundles."""

import hashlib
import io
import importlib.util
import json
import os
import subprocess
import tempfile
import unittest
import urllib.error
import zipfile
from pathlib import Path
from unittest.mock import patch


SCRIPT = Path(__file__).resolve().parents[2] / ".contrib" / "db-sync" / "sync_db.py"
spec = importlib.util.spec_from_file_location("sync_db", SCRIPT)
sync = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sync)
HTTP_DOWNLOADER = sync.download_public_file


class SourceSwitchTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name)
        self.git("init", "-q")
        self.git("config", "user.name", "DB sync test")
        self.git("config", "user.email", "test@example.invalid")
        self.git("config", "core.autocrlf", "false")
        self.git("config", "core.hooksPath", str(self.root / "unused-hooks"))
        self.git("config", "commit.gpgsign", "false")
        self.db = self.root / "db"
        self.db.mkdir()
        (self.root / ".gitattributes").write_bytes(b"*.lua text eol=crlf\n")
        (self.root / ".gitignore").write_bytes(b"*.ignored\n")
        (self.db / "data.lua").write_bytes(b"tracked\r\n")
        self.git("add", ".")
        self.git("commit", "-qm", "db")
        self.repo = "ATTWoWAddon/AllTheThings"
        self.sha = self.git("rev-parse", "HEAD")
        self.payload = {"data.lua": b"generated", "new.lua": b"extra"}
        self.release_available = True
        self.corrupt = False

        for name, value in (
            ("download_public_file", self.download_release),
            ("github_cli_authenticated", lambda root: True),
            ("find_bundle_run", lambda *args: 100),
            ("download_artifact", self.download_actions),
        ):
            mock = patch.object(sync, name, value)
            mock.start()
            self.addCleanup(mock.stop)

    def git(self, *args):
        return subprocess.check_output(["git", *args], cwd=self.root).decode().strip()

    def write_bundle_file(self, path):
        if path.suffix == ".zip":
            with zipfile.ZipFile(path, "w") as archive:
                for name, data in self.payload.items():
                    archive.writestr(name, data)
        else:
            lines = [
                hashlib.sha256(b"bad" if self.corrupt else data).hexdigest() + "  " + name
                for name, data in self.payload.items()
            ]
            path.write_bytes(("\n".join(lines) + "\n").encode())

    def download_release(self, url, destination):
        if not self.release_available:
            return False
        self.write_bundle_file(destination)
        return True

    def download_actions(self, root, repository, run, name, destination):
        self.assertEqual(name, f"db-bundle-sha1-{self.git('rev-parse', 'HEAD')}")
        destination.mkdir()
        prefix = name.replace("db-bundle-", "db-")
        for extension in (".zip", ".sha256"):
            self.write_bundle_file(destination / (prefix + extension))

    def install(self, source, *, force=False):
        return sync.synchronize(self.root, [self.repo], force, source)

    def test_file_checkout_does_not_reinstall_an_external_db(self):
        hooks = self.root / "hooks"
        hooks.mkdir()
        hook = hooks / "post-checkout"
        hook.write_bytes((SCRIPT.parents[2] / ".githooks" / "post-checkout").read_bytes())
        helper = hooks / "run-db-sync"
        helper.write_bytes(b'#!/bin/sh\necho sync >> hook-runs\n')
        for path in (hook, helper):
            path.chmod(0o755)
        self.git("config", "core.hooksPath", str(hooks))
        (self.db / "data.lua").write_bytes(b"working edit")
        self.git("checkout", "--", "db/data.lua")
        self.assertFalse((self.root / "hook-runs").exists())
        self.git("checkout", "-qb", "other")
        self.assertEqual((self.root / "hook-runs").read_text().strip(), "sync")

    def test_same_commit_can_switch_every_source(self):
        self.install("repo")
        self.assertEqual((self.db / "data.lua").read_bytes(), b"tracked\r\n")
        self.install("auto")
        self.assertEqual(sync.read_stamp(self.root)["channel"], "release")
        self.assertEqual((self.db / "data.lua").read_bytes(), b"generated")
        self.install("actions")
        self.assertEqual(sync.read_stamp(self.root)["run_id"], 100)
        self.assertEqual(sync.read_stamp(self.root)["repository"], self.repo)
        self.install("auto")
        self.assertEqual(sync.read_stamp(self.root)["channel"], "release")
        self.assertIn("already synchronized", self.install("release"))
        self.install("repo")
        self.assertEqual((self.db / "data.lua").read_bytes(), b"tracked\r\n")
        self.assertFalse((self.db / "new.lua").exists())
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")

    def test_dirty_data_and_staged_changes_are_preserved(self):
        self.install("release")
        (self.db / "data.lua").write_bytes(b"my changes")
        for source in ("release", "actions", "repo"):
            with self.assertRaisesRegex(sync.SyncError, "Local db changes"):
                self.install(source)
        self.assertEqual((self.db / "data.lua").read_bytes(), b"my changes")
        self.git("add", "--", "db/data.lua")
        for force in (False, True):
            with self.assertRaisesRegex(sync.SyncError, "staged"):
                self.install("repo", force=force)
        self.assertEqual(self.git("show", ":db/data.lua"), "my changes")

    def test_untracked_ignored_file_and_deleted_generated_file_are_preserved(self):
        self.install("release")
        local = self.db / "notes.ignored"
        local.write_bytes(b"local")
        with self.assertRaisesRegex(sync.SyncError, "Local db changes"):
            self.install("repo")
        self.assertEqual(local.read_bytes(), b"local")
        local.unlink()
        (self.db / "new.lua").unlink()
        with self.assertRaisesRegex(sync.SyncError, "Local db changes"):
            self.install("release")

    def test_checkout_new_commit_with_mixed_managed_and_git_files(self):
        self.git("checkout", "-qb", "next")
        (self.db / "other.lua").write_bytes(b"new tracked\r\n")
        self.git("add", "db/other.lua")
        self.git("commit", "-qm", "add db file")
        self.git("checkout", "-q", "--detach", self.sha)
        self.install("release")
        self.git("checkout", "-q", "next")
        self.install("repo")
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")
        self.assertEqual((self.db / "other.lua").read_bytes(), b"new tracked\r\n")
        self.assertFalse((self.db / "new.lua").exists())

    def test_checksum_failure_keeps_state_and_working_files(self):
        self.install("repo")
        original = sync.read_stamp(self.root)
        self.corrupt = True
        with self.assertRaisesRegex(sync.SyncError, "Checksum mismatch"):
            self.install("release")
        self.assertEqual(sync.read_stamp(self.root), original)
        self.assertEqual((self.db / "data.lua").read_bytes(), b"tracked\r\n")

    def test_auto_tries_actions_when_release_is_missing(self):
        self.release_available = False
        self.install("auto")
        self.assertEqual(sync.read_stamp(self.root)["channel"], "actions")
        self.release_available = True
        self.install("auto")
        self.assertEqual(sync.read_stamp(self.root)["channel"], "release")

    def test_legacy_stamp_is_reverified_before_accepting_or_overwriting(self):
        self.install("release")
        stamp = sync.read_stamp(self.root)
        del stamp["files"]
        sync.stamp_path(self.root).write_text(json.dumps(stamp), encoding="utf-8")
        (self.db / "new.lua").write_bytes(b"edited")
        with self.assertRaisesRegex(sync.SyncError, "Local db changes"):
            self.install("release")
        (self.db / "new.lua").write_bytes(b"extra")
        self.install("release")
        self.assertIn("files", sync.read_stamp(self.root))
        self.install("repo")
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")

    def test_release_rollover_uses_utc_iso_week_for_download_and_recovery(self):
        # Local Monday is Sunday in UTC; January 3, 2021 belongs to ISO 2020-W53.
        dates = {
            "GIT_AUTHOR_DATE": "2024-01-01T00:00:00Z",
            "GIT_COMMITTER_DATE": "2021-01-04T00:30:00+08:00",
        }
        with patch.dict(os.environ, dates):
            self.git("commit", "--allow-empty", "-qm", "week boundary")
        sha = self.git("rev-parse", "HEAD")
        base = f"https://github.com/{self.repo}/releases/download"
        name = f"db-sha1-{sha}"
        fixed = f"{base}/db-artifacts/{name}"
        legacy = f"{base}/db-artifacts/db-{sha}"
        weekly = f"{base}/db-artifacts-2020-W53/{name}"
        shard = f"{base}/db-artifacts-2020-W53-{sha[0]}/{name}"
        archive = self.root / "test.zip"
        manifest = self.root / "test.sha256"
        self.write_bundle_file(archive)
        self.write_bundle_file(manifest)
        assets = {}
        requests = []

        def respond(request, timeout):
            url = request.full_url
            requests.append(url)
            if url not in assets:
                raise urllib.error.HTTPError(url, 404, "Not found", {}, None)
            return io.BytesIO(assets[url])

        with patch.object(sync, "download_public_file", HTTP_DOWNLOADER), patch.object(
            sync.urllib.request, "urlopen", side_effect=respond
        ):
            for prefix, earlier in ((weekly, [fixed, legacy]), (shard, [fixed, legacy, weekly])):
                with self.subTest(prefix=prefix):
                    assets.clear()
                    assets[prefix + ".zip"] = archive.read_bytes()
                    assets[prefix + ".sha256"] = manifest.read_bytes()
                    requests.clear()
                    self.install("release")
                    self.assertEqual(requests, [url + ".zip" for url in earlier]
                                     + [prefix + ".zip", prefix + ".sha256"])
                    self.assertEqual((self.db / "data.lua").read_bytes(), b"generated")
                    stamp = sync.read_stamp(self.root)
                    del stamp["files"]
                    sync.stamp_path(self.root).write_text(json.dumps(stamp), encoding="utf-8")
                    requests.clear()
                    self.install("repo")
                    self.assertEqual(requests, [url + ".sha256" for url in earlier + [prefix]])
                    self.assertEqual((self.db / "data.lua").read_bytes(), b"tracked\r\n")

            # A ZIP and checksum available in different releases do not form a pair.
            assets.clear()
            assets[fixed + ".zip"] = archive.read_bytes()
            assets[weekly + ".sha256"] = manifest.read_bytes()
            with self.assertRaisesRegex(sync.SyncError, "No release artifact"):
                self.install("release")
            self.assertEqual(sync.read_stamp(self.root)["channel"], "repo")
            self.assertEqual((self.db / "data.lua").read_bytes(), b"tracked\r\n")

    def test_legacy_fixed_tag_in_shallow_history_needs_no_commit_date(self):
        self.install("release")
        stamp = sync.read_stamp(self.root)
        del stamp["files"]
        stamp["commit"] = "1" * 40  # No such local commit object.
        sync.stamp_path(self.root).write_text(json.dumps(stamp), encoding="utf-8")
        with patch.object(sync, "weekly_release_tag", side_effect=AssertionError("date lookup")):
            self.install("repo")
        self.assertEqual(sync.read_stamp(self.root)["channel"], "repo")

    def test_direct_repo_restore_from_legacy_release_stamp(self):
        self.install("release")
        stamp = sync.read_stamp(self.root)
        del stamp["files"]
        sync.stamp_path(self.root).write_text(json.dumps(stamp), encoding="utf-8")
        with patch.object(sync, "download_public_file", wraps=self.download_release) as download:
            self.install("repo")
            self.assertEqual(download.call_count, 1)
            self.assertTrue(download.call_args[0][0].endswith(".sha256"))
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")
        self.assertEqual(sync.read_stamp(self.root)["channel"], "repo")

    def test_switch_after_manually_restoring_complete_git_baseline(self):
        self.install("release")
        self.git("restore", "--", "db")
        (self.db / "new.lua").unlink()
        self.install("actions")
        self.assertEqual((self.db / "data.lua").read_bytes(), b"generated")

    def test_missing_legacy_evidence_keeps_local_copy(self):
        self.install("release")
        stamp = sync.read_stamp(self.root)
        del stamp["files"]
        sync.stamp_path(self.root).write_text(json.dumps(stamp), encoding="utf-8")
        self.release_available = False
        with self.assertRaisesRegex(sync.SyncError, "Local db changes"):
            self.install("repo")
        self.assertEqual(sync.read_stamp(self.root), stamp)
        self.assertEqual((self.db / "data.lua").read_bytes(), b"generated")

    def test_generic_parser_artifact_is_skipped_in_legacy_lookup(self):
        runs = [
            {"headSha": self.sha, "createdAt": "2", "databaseId": 2},
            {"headSha": self.sha, "createdAt": "1", "databaseId": 1},
        ]
        def list_artifacts(args, *other, **kwargs):
            if args[:2] == ["gh", "run"]:
                result = runs
            else:
                names = (["db"] if "/runs/2/" in args[-1]
                         else [f"db-{self.sha}", f"db-{self.sha}-checksums"])
                result = {"artifacts": [{"name": item, "expired": False} for item in names]}
            return subprocess.CompletedProcess(args, 0, json.dumps(result), "")
        with patch.object(sync, "run", list_artifacts):
            self.assertEqual(sync.find_run(self.root, self.repo, self.sha), 1)

    def test_lookup_can_fall_back_to_the_next_remote(self):
        def inaccessible_fork(root, repository, artifact_name, commit):
            if repository == "fork/AllTheThings":
                raise sync.SyncError("Absent or inaccessible repository")
            return 100
        with patch.object(sync, "find_bundle_run", inaccessible_fork):
            sync.synchronize(self.root, ["fork/AllTheThings", self.repo], False, "actions")
        self.assertEqual(sync.read_stamp(self.root)["repository"], self.repo)

    def test_head_movement_leaves_db_untouched(self):
        def move_head(url, destination):
            if destination.suffix == ".zip":
                self.git("commit", "--allow-empty", "-qm", "advance")
            return self.download_release(url, destination)
        with patch.object(sync, "download_public_file", move_head):
            with self.assertRaisesRegex(sync.SyncError, "HEAD changed"):
                self.install("release")
        self.assertEqual(sync.read_stamp(self.root), {})
        self.assertEqual((self.db / "data.lua").read_bytes(), b"tracked\r\n")

    def test_edit_during_download_preserves_db_and_previous_stamp(self):
        self.install("repo")
        original = sync.read_stamp(self.root)
        def edit_file(url, destination):
            (self.db / "data.lua").write_bytes(b"edit made during download")
            return self.download_release(url, destination)
        with patch.object(sync, "download_public_file", edit_file):
            with self.assertRaisesRegex(sync.SyncError, "changed during synchronization"):
                self.install("release")
        self.assertEqual(sync.read_stamp(self.root), original)
        self.assertEqual((self.db / "data.lua").read_bytes(), b"edit made during download")

    def test_implicit_actions_excludes_pr_bundles_and_accepts_master_backfills(self):
        metadata = {
            "path": ".github/workflows/ParserDistribution.yml", "event": "pull_request",
            "head_sha": "merge", "pull_requests": [{"head": {"sha": self.sha}}],
            "conclusion": "success",
        }
        def gh(*args, **kwargs):
            return subprocess.CompletedProcess(args, 0, json.dumps(metadata), "")
        with patch.object(sync, "run", gh):
            self.assertFalse(sync.trusted_bundle_run(self.root, self.repo, 100, self.sha, explicit=False))
            metadata["conclusion"] = None
            self.assertTrue(sync.trusted_bundle_run(self.root, self.repo, 100, self.sha, explicit=True))
            metadata.update(event="workflow_dispatch", head_branch="master", conclusion="success")
            self.assertTrue(sync.trusted_bundle_run(self.root, self.repo, 100, self.sha, explicit=False))


if __name__ == "__main__":
    unittest.main()
