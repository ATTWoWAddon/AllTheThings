"""Exercise source switching in disposable Git worktrees with real release bundles."""

import hashlib
import io
import importlib.util
import json
import os
import sys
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
ACTIONS_DOWNLOADER = sync.download_artifact


class SourceSwitchTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name)
        self.git("init", "-q", "--object-format=sha1")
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
        # Local Monday is UTC Sunday: January 3, 2021 is in ISO 2020-W53.
        self.commit_dates = {"GIT_COMMITTER_DATE": "2021-01-04T00:30:00+08:00",
                            "GIT_AUTHOR_DATE": "2024-08-01T02:00:00Z"}
        self.week = "db-2020-W53"
        with patch.dict(os.environ, self.commit_dates):
            self.git("commit", "-qm", "db")
        self.repo = "ATTWoWAddon/AllTheThings"
        self.sha = self.git("rev-parse", "HEAD")
        self.expected_bundle = f"db-bundle-sha1-{self.sha}"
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
        self.assertEqual(name, self.expected_bundle)
        destination.mkdir()
        prefix = name.replace("db-bundle-", "db-")
        for extension in (".zip", ".sha256"):
            self.write_bundle_file(destination / (prefix + extension))

    def install(self, source, *, force=False):
        return sync.synchronize(self.root, [self.repo], force, source)

    def test_python_hook_skips_intermediate_and_excluded_checkouts(self):
        # Reproduce the --apply reflog before its state directory exists,
        # then verify that a regular switch and a sparse index are distinct.
        self.assertFalse(sync.skip_automatic_sync(self.root))
        with patch.dict(os.environ, GIT_REFLOG_ACTION="rebase (start): checkout master"):
            self.git("checkout", "-q", "--detach", self.sha)
        with patch.dict(os.environ, ATT_DB_CHECKOUT_FROM=self.sha):
            self.assertTrue(sync.skip_automatic_sync(self.root))
        # After --quit the same log entry can remain without a rebase.
        # A manual sync must only honor an actual state directory.
        self.assertFalse(sync.skip_automatic_sync(self.root))
        for name in ("rebase-merge", "rebase-apply"):
            state = self.root / ".git" / name
            state.mkdir()
            self.assertTrue(sync.skip_automatic_sync(self.root))
            state.rmdir()
        self.git("switch", "-qc", "regular-checkout")
        self.assertFalse(sync.skip_automatic_sync(self.root))
        self.git("sparse-checkout", "set", "--cone", "docs")
        self.assertTrue(sync.skip_automatic_sync(self.root))
        self.git("sparse-checkout", "add", "db")
        (self.db / "data.lua").unlink()
        self.assertFalse(sync.skip_automatic_sync(self.root))

    def test_python_hook_without_reflogs_distinguishes_pull_and_explicit_topic(self):
        # Reproduce the detached state of rebase --apply target topic. The
        # hook's previous HEAD is target, but ORIG_HEAD names the topic.
        self.git("branch", "topic")
        self.git("commit", "-qm", "target", "--allow-empty")
        target = self.git("rev-parse", "HEAD")
        self.git("config", "core.logAllRefUpdates", "false")
        (self.root / self.git("rev-parse", "--git-path", "logs/HEAD")).unlink(missing_ok=True)
        self.git("switch", "-q", "--detach", target)
        self.git("update-ref", "ORIG_HEAD", self.sha)
        with patch.dict(os.environ, ATT_DB_CHECKOUT_FROM=target), patch("sys.stderr", new=io.StringIO()) as log:
            self.assertTrue(sync.skip_automatic_sync(self.root))
            self.assertIn("manually", log.getvalue())
        self.assertFalse(sync.skip_automatic_sync(self.root))
        # A new worktree's first checkout uses the null ID in either format.
        for width in (40, 64):
            with patch.dict(os.environ, ATT_DB_CHECKOUT_FROM="0" * width):
                self.assertFalse(sync.skip_automatic_sync(self.root))

        # A no-op pull can leave the same ORIG_HEAD as the old checkout.
        # Retained Release files need normal verification on the next switch.
        self.install("release")
        self.git("update-ref", "ORIG_HEAD", target)
        self.git("switch", "-q", "--detach", self.sha)
        with patch.dict(os.environ, ATT_DB_CHECKOUT_FROM=target):
            self.assertFalse(sync.skip_automatic_sync(self.root))

    def test_python_hook_skips_unreferenced_topic_without_reflogs(self):
        # A detached raw-ID replay can start from an unrelated third commit.
        self.git("commit", "-qm", "target", "--allow-empty")
        target = self.git("rev-parse", "HEAD")
        self.git("commit", "-qm", "other", "--allow-empty")
        other = self.git("rev-parse", "HEAD")
        self.git("config", "core.logAllRefUpdates", "false")
        (self.root / self.git("rev-parse", "--git-path", "logs/HEAD")).unlink(missing_ok=True)
        self.git("switch", "-q", "--detach", target)
        self.git("update-ref", "ORIG_HEAD", self.sha)
        self.assertFalse(self.git("for-each-ref", "--points-at=" + self.sha))
        with patch.dict(os.environ, ATT_DB_CHECKOUT_FROM=other), patch("sys.stderr", new=io.StringIO()) as log:
            self.assertTrue(sync.skip_automatic_sync(self.root))
            self.assertIn("manually", log.getvalue())
        self.assertFalse(sync.skip_automatic_sync(self.root))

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

    def test_untagged_file_hashes_allow_cached_db_and_source_switch(self):
        self.install("release")
        stamp = sync.read_stamp(self.root)
        self.assertEqual(stamp.pop("file_hash_algorithm"), "sha256")
        sync.stamp_path(self.root).write_text(json.dumps(stamp), encoding="utf-8")
        self.release_available = False
        self.assertIn("already synchronized", self.install("release"))
        self.install("repo")
        self.assertEqual(sync.read_stamp(self.root)["file_hash_algorithm"], "sha256")
        self.assertEqual((self.db / "data.lua").read_bytes(), b"tracked\r\n")
        self.install("actions")
        self.assertEqual(sync.read_stamp(self.root)["file_hash_algorithm"], "sha256")

    def test_unsupported_file_hash_preserves_db_even_on_cache_hit_or_force(self):
        self.install("release")
        stamp = sync.read_stamp(self.root)
        path = sync.stamp_path(self.root)
        for algorithm in ("sha512", "sha1", "SHA256", "", None, ["sha256"], {}):
            with self.subTest(algorithm=algorithm):
                stamp["file_hash_algorithm"] = algorithm
                original = json.dumps(stamp).encode()
                path.write_bytes(original)
                for source, force in (("release", False), ("repo", True)):
                    with self.assertRaisesRegex(sync.SyncError, "Unsupported file hash algorithm"):
                        self.install(source, force=force)
                    self.assertEqual(path.read_bytes(), original)
                    self.assertEqual(sync.file_checksums(self.db), stamp["files"])

    def test_manifest_requires_supported_suffix_and_exact_digest_width(self):
        manifest = self.root / "db.sha512"
        self.write_bundle_file(manifest)
        with self.assertRaisesRegex(sync.SyncError, "Unsupported file hash algorithm"):
            sync.read_manifest(manifest)
        manifest = self.root / "db.sha256"
        for width in (40, 63, 65, 128):
            with self.subTest(width=width):
                manifest.write_bytes(b"a" * width + b"  data.lua\n")
                with self.assertRaisesRegex(sync.SyncError, "Invalid checksum"):
                    sync.read_manifest(manifest)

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

    @property
    def cache(self):
        return sync.stamp_path(self.root).parent / "att-db-sync" / "last-good"

    def offline(self, source="auto", **kwargs):
        with patch.object(sync, "download_public_file", return_value=False), patch.object(
            sync, "github_cli_authenticated", return_value=False
        ), patch.object(sys, "stderr", io.StringIO()) as warnings:
            sync.synchronize(self.root, [self.repo], False, source, **kwargs)
        return warnings.getvalue()

    def test_auto_restores_complete_cached_db_after_mixed_checkout_then_retries(self):
        self.git("checkout", "-qb", "next")
        (self.db / "other.lua").write_bytes(b"next\r\n")
        self.git("add", "db/other.lua")
        self.git("commit", "-qm", "add db file")
        next_sha = self.git("rev-parse", "HEAD")
        self.git("checkout", "-q", "--detach", self.sha)
        self.install("release")
        record = sync.read_stamp(self.root)
        archive = (self.cache / "db.zip").read_bytes()
        self.assertEqual(json.loads((self.cache / "record.json").read_bytes()), record)
        self.git("checkout", "-q", "next")
        self.assertTrue((self.db / "other.lua").exists())
        warning = self.offline()
        self.assertIn("WARNING", warning)
        self.assertIn(self.sha, warning)
        self.assertEqual(sync.read_stamp(self.root), dict(record, commit=next_sha, channel="cache"))
        self.assertEqual(sync.file_checksums(self.db), record["files"])
        self.install("repo")
        self.assertTrue((self.db / "other.lua").exists())
        self.offline()
        self.assertEqual(sync.file_checksums(self.db), record["files"])
        self.assertEqual(json.loads((self.cache / "record.json").read_bytes()), record)
        self.assertEqual((self.cache / "db.zip").read_bytes(), archive)
        self.payload = {"data.lua": b"exact build"}
        self.install("auto")
        updated = sync.read_stamp(self.root)
        self.assertEqual((updated["channel"], updated["artifact_commit"]), ("release", next_sha))
        self.assertEqual((self.db / "data.lua").read_bytes(), b"exact build")
        self.assertEqual(json.loads((self.cache / "record.json").read_bytes()), updated)
        self.assertFalse(self.cache.with_suffix(".previous").exists())
        self.assertEqual(self.offline(), "")  # Same-commit release fast path.

    def test_auto_without_cache_uses_repo_then_retries(self):
        self.assertIn("tracked repository DB", self.offline())
        self.assertEqual(sync.read_stamp(self.root)["channel"], "repo")
        self.assertFalse(self.cache.exists())
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")
        self.install("auto")
        self.assertEqual(sync.read_stamp(self.root)["channel"], "release")

    def test_preview_requires_an_id_and_leaves_the_last_good_push_intact(self):
        # A PR preview can be used for comparison. The next unpinned request
        # and the next offline checkout must both use the eligible push.
        self.install("actions")
        saved = {path: path.read_bytes() for path in self.cache.iterdir()}
        with patch.object(sync, "bundle_run_access", return_value="explicit"), patch.dict(
            self.payload, {"data.lua": b"preview"}
        ):
            sync.synchronize(self.root, [self.repo], False, "actions", requested_run=200)
            self.assertEqual((self.db / "data.lua").read_bytes(), b"preview")
            self.assertEqual(sync.read_stamp(self.root)["run_access"], "explicit")
            self.assertEqual({path: path.read_bytes() for path in self.cache.iterdir()}, saved)
        self.install("actions")
        self.assertEqual(sync.read_stamp(self.root)["run_id"], 100)
        self.assertEqual((self.db / "data.lua").read_bytes(), b"generated")
        self.install("repo")
        self.offline()
        self.assertEqual(sync.read_stamp(self.root)["run_id"], 100)

    def test_old_actions_records_are_not_proof_of_automatic_eligibility(self):
        # Previous clients could persist an explicit preview without a marker.
        self.install("actions")
        old = sync.read_stamp(self.root)
        del old["run_access"]
        sync.stamp_path(self.root).write_text(json.dumps(old), encoding="utf-8")
        with patch.object(sync, "find_bundle_run", return_value=102):
            self.install("actions")
        self.assertEqual(sync.read_stamp(self.root)["run_id"], 102)
        for record in (old, dict(old, run_access="explicit")):
            (self.cache / "record.json").write_text(json.dumps(record), encoding="utf-8")
            self.offline()
            self.assertEqual(sync.read_stamp(self.root)["channel"], "repo")

    def test_actions_transport_failure_uses_cache_but_explicit_sources_are_strict(self):
        self.install("actions")
        self.install("repo")
        for source in ("release", "actions"):
            with self.assertRaises(sync.DownloadUnavailable):
                self.offline(source)
            self.assertEqual(sync.read_stamp(self.root)["channel"], "repo")
        self.release_available = False
        original_run = sync.run

        def offline_gh(command, *args, **kwargs):
            if command[:3] == ["gh", "run", "download"]:
                return subprocess.CompletedProcess(command, 1, "", "network error")
            return original_run(command, *args, **kwargs)

        with patch.object(sync, "run", offline_gh), patch.object(
            sync, "download_artifact", ACTIONS_DOWNLOADER
        ), patch.object(sync, "find_legacy_run", return_value=None), patch.object(
            sys, "stderr", io.StringIO()
        ) as warnings:
            self.install("auto")
            self.assertIn(self.sha, warnings.getvalue())
            with self.assertRaisesRegex(sync.DownloadUnavailable, "network error"):
                self.install("actions")
        stamp = sync.read_stamp(self.root)
        self.assertEqual((stamp["channel"], stamp["run_id"]), ("cache", 100))
        self.assertEqual((self.db / "new.lua").read_bytes(), b"extra")

    def test_auto_never_masks_a_corrupt_remote_or_overwrites_local_edits(self):
        self.install("release")
        self.install("repo")
        record = (self.cache / "record.json").read_bytes()
        self.corrupt = True
        for self.release_available in (True, False):
            with self.assertRaisesRegex(sync.SyncError, "Checksum mismatch"):
                self.install("auto")
            self.assertEqual(sync.read_stamp(self.root)["channel"], "repo")
            self.assertEqual((self.cache / "record.json").read_bytes(), record)
        (self.db / "data.lua").write_bytes(b"local")
        with self.assertRaisesRegex(sync.SyncError, "Local db changes"):
            self.offline()
        self.git("add", "db/data.lua")
        with self.assertRaisesRegex(sync.SyncError, "staged"):
            self.offline()
        self.assertEqual((self.db / "data.lua").read_bytes(), b"local")

    def test_bad_cache_is_ignored_without_replacing_it(self):
        self.install("release")
        record = sync.read_stamp(self.root)
        self.install("repo")
        path = self.cache / "record.json"
        for changes in (
            {"channel": "cache"}, {"file_hash_algorithm": "sha512"},
            {"repository": "another/repo"}, {"run_id": True},
            {"artifact_commit": "f" * 40}, {"git_object_format": "sha256"},
            {"files": {"../outside": "a" * 64}}, {"files": {"data.lua": "0" * 64}},
        ):
            with self.subTest(changes=changes):
                bad = json.dumps(dict(record, **changes)).encode()
                path.write_bytes(bad)
                self.assertIn("Ignoring unusable DB cache", self.offline())
                self.assertEqual(sync.read_stamp(self.root)["channel"], "repo")
                self.assertEqual(path.read_bytes(), bad)
        path.write_bytes(json.dumps(record).encode())
        archive = self.cache / "db.zip"
        with zipfile.ZipFile(archive, "w") as bundle:
            bundle.writestr("../outside", b"outside")
        self.assertIn("Unsafe", self.offline())
        self.assertEqual((self.db / "data.lua").read_bytes(), b"tracked\r\n")
        self.write_bundle_file(archive)
        self.offline(release_repository=record["repository"].lower())
        self.assertEqual(sync.read_stamp(self.root)["channel"], "cache")

    def test_legacy_actions_cache_rechecks_the_tree(self):
        def legacy(root, repository, run, name, destination):
            if name.endswith("-checksums"):
                self.write_bundle_file(destination / "db.sha256")
            else:
                for filename, data in self.payload.items():
                    (destination / filename).write_bytes(data)

        with patch.object(sync, "find_bundle_run", return_value=None), patch.object(
            sync, "find_legacy_run", return_value=101
        ), patch.object(sync, "download_artifact", legacy):
            self.install("actions")
        self.assertFalse((self.cache / "db.zip").exists())
        self.install("repo")
        self.offline()
        stamp = sync.read_stamp(self.root)
        self.assertEqual((stamp["channel"], stamp["run_id"]), ("cache", 101))
        (self.cache / "db" / "new.lua").write_bytes(b"tampered")
        self.assertIn("Ignoring unusable DB cache", self.offline())
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")

    def test_cache_failure_keeps_previous_cache_and_successful_install(self):
        self.install("release")
        self.payload = {"data.lua": b"new download"}
        rename = Path.rename

        def fail_publication(path, target):
            if target == self.cache and path.name == "last-good":
                raise OSError("simulated cache publication failure")
            return rename(path, target)

        with patch.object(Path, "rename", fail_publication), patch.object(
            sys, "stderr", io.StringIO()
        ) as warnings:
            self.install("actions")
            self.assertIn("simulated cache publication failure", warnings.getvalue())
        self.assertEqual(sync.read_stamp(self.root)["channel"], "actions")
        self.assertEqual((self.db / "data.lua").read_bytes(), b"new download")
        self.offline()
        self.assertEqual((self.db / "data.lua").read_bytes(), b"generated")
        self.assertEqual(sync.read_stamp(self.root)["release_tag"], self.week)

    def test_interrupted_cache_publication_uses_backup_without_modifying_it(self):
        self.install("release")
        self.install("repo")
        previous = self.cache.with_suffix(".previous")
        self.cache.rename(previous)
        self.offline()
        self.assertEqual(sync.read_stamp(self.root)["channel"], "cache")
        self.assertFalse(self.cache.exists())
        self.assertTrue(previous.is_dir())
        self.install("actions")
        self.assertFalse(previous.exists())
        self.assertEqual(json.loads((self.cache / "record.json").read_bytes())["channel"], "actions")

    @unittest.skipIf(os.name == "nt", "Creating symlinks may require Windows developer mode")
    def test_cache_rejects_symlinks_even_when_contents_are_valid(self):
        self.install("release")
        self.install("repo")
        for item in ("db.zip", "record.json", ""):
            with self.subTest(item=item):
                path = self.cache / item
                target = self.root / "elsewhere"
                path.rename(target)
                path.symlink_to(target)
                self.assertIn("Ignoring unusable DB cache", self.offline())
                self.assertEqual(sync.read_stamp(self.root)["channel"], "repo")
                path.unlink()
                target.rename(path)

    def test_auto_cache_fallback_protects_concurrent_edits_and_native_sync(self):
        self.install("actions")
        original = sync.read_stamp(self.root)
        lock = sync.stamp_path(self.root).with_suffix(".json.lockdir")
        lock.mkdir()
        with self.assertRaisesRegex(sync.SyncError, "Another db sync"):
            self.offline()
        lock.rmdir()
        read_cache = sync.read_cache

        def edit_db(*args):
            self.assertTrue(lock.is_dir())
            (self.db / "data.lua").write_bytes(b"changed during sync")
            return read_cache(*args)

        with patch.object(sync, "read_cache", edit_db):
            with self.assertRaisesRegex(sync.SyncError, "changed during synchronization"):
                self.offline()
        self.assertEqual(sync.read_stamp(self.root), original)
        self.assertEqual((self.db / "data.lua").read_bytes(), b"changed during sync")
        self.assertFalse(lock.exists())

    def test_failed_install_does_not_update_cache(self):
        self.install("release")
        record = sync.read_stamp(self.root)
        self.payload = {"data.lua": b"new download"}
        with patch.object(Path, "replace", side_effect=OSError("record write failed")):
            with self.assertRaisesRegex(OSError, "record write failed"):
                self.install("actions")
        self.assertEqual(sync.read_stamp(self.root), record)
        self.assertEqual(sync.file_checksums(self.db), record["files"])
        self.assertEqual(json.loads((self.cache / "record.json").read_bytes()), record)

    def test_legacy_stamp_is_reverified_before_accepting_or_overwriting(self):
        self.install("release")
        stamp = sync.read_stamp(self.root)
        del stamp["files"]
        del stamp["file_hash_algorithm"]
        sync.stamp_path(self.root).write_text(json.dumps(stamp), encoding="utf-8")
        (self.db / "new.lua").write_bytes(b"edited")
        with self.assertRaisesRegex(sync.SyncError, "Local db changes"):
            self.install("release")
        (self.db / "new.lua").write_bytes(b"extra")
        self.install("release")
        self.assertIn("files", sync.read_stamp(self.root))
        self.install("repo")
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")

    def test_http_lookup_records_dedicated_release_and_legacy_fallback(self):
        root = "https://github.com"
        new_repo = "ATTWoWAddon/AllTheThings-DB"
        old_tag = f"db-{self.sha}"
        name = f"db-sha1-{self.sha}"
        new = f"{root}/{new_repo}/releases/download/{self.week}/{name}"
        per_commit = f"{root}/{new_repo}/releases/download/{old_tag}/{name}"
        fixed = f"{root}/{self.repo}/releases/download/db-artifacts/{name}"
        legacy = f"{root}/{self.repo}/releases/download/db-artifacts/db-{self.sha}"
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
                raise urllib.error.HTTPError(url, 404, "Not found", {}, io.BytesIO())
            return io.BytesIO(assets[url])

        with patch.object(sync, "download_public_file", HTTP_DOWNLOADER), patch.object(
            sync.urllib.request, "urlopen", side_effect=respond
        ):
            for prefix, repo, release_tag, earlier in (
                (new, new_repo, self.week, []),
                (per_commit, new_repo, old_tag, [new]),
                (fixed, self.repo, "db-artifacts", [new, per_commit]),
                (legacy, self.repo, "db-artifacts", [new, per_commit, fixed]),
            ):
                with self.subTest(prefix=prefix):
                    assets.clear()
                    assets[prefix + ".zip"] = archive.read_bytes()
                    assets[prefix + ".sha256"] = manifest.read_bytes()
                    requests.clear()
                    self.install("release")
                    self.assertEqual(requests, [url + ".zip" for url in earlier]
                                    + [prefix + ".zip", prefix + ".sha256"])
                    stamp = sync.read_stamp(self.root)
                    self.assertEqual((stamp["repository"], stamp["release_tag"]), (repo, release_tag))
                    self.assertEqual((self.db / "data.lua").read_bytes(), b"generated")
                    if release_tag != self.week:
                        del stamp["artifact_object_format"]
                        del stamp["artifact_commit"]
                    if release_tag == "db-artifacts":
                        # Stamps written before the dedicated repository had no tag field.
                        del stamp["release_tag"]
                    if repo == new_repo:
                        sync.stamp_path(self.root).write_text(json.dumps(stamp), encoding="utf-8")
                        requests.clear()
                        self.assertIn("already synchronized", self.install("release"))
                        self.assertEqual(requests, [])
                    del stamp["files"]
                    sync.stamp_path(self.root).write_text(json.dumps(stamp), encoding="utf-8")
                    requests.clear()
                    self.install("repo")
                    expected = ([fixed + ".sha256"] if prefix == legacy else []) + [prefix + ".sha256"]
                    self.assertEqual(requests, expected)
                    self.assertEqual((self.db / "data.lua").read_bytes(), b"tracked\r\n")

            assets.clear()
            assets[new + ".zip"] = archive.read_bytes()
            assets[fixed + ".sha256"] = manifest.read_bytes()
            with self.assertRaisesRegex(sync.SyncError, "No release artifact"):
                self.install("release")
            self.assertEqual(sync.read_stamp(self.root)["channel"], "repo")

    def make_sha256_repository(self, *, compat=False):
        self.root = self.root / "sha256"
        self.root.mkdir()
        self.git("init", "-q", "--object-format=sha256")
        self.git("config", "user.name", "DB sync test")
        self.git("config", "user.email", "test@example.invalid")
        self.git("config", "core.autocrlf", "false")
        self.git("config", "core.hooksPath", str(self.root / "unused-hooks"))
        self.git("config", "commit.gpgsign", "false")
        if compat:
            self.git("config", "extensions.compatObjectFormat", "sha1")
            probe = subprocess.run(["git", "rev-parse", "--git-dir"], cwd=self.root,
                                    capture_output=True, text=True)
            if probe.returncode:
                self.skipTest(f"Installed Git lacks compatibility hash support: {probe.stderr.strip()}")
        self.db = self.root / "db"
        self.db.mkdir()
        (self.db / "data.lua").write_bytes(b"tracked\r\n")
        self.git("add", "db")
        with patch.dict(os.environ, self.commit_dates):
            self.git("commit", "-qm", "db")
        self.sha = self.git("rev-parse", "HEAD")

    def test_sha256_repository_uses_full_native_id_for_both_channels(self):
        self.make_sha256_repository()
        self.assertEqual(len(self.sha), 64)
        self.assertEqual(list(sync.artifact_identities(self.root, "sha256", self.sha)),
                        [("sha256", self.sha)])
        base = f"/{self.week}/db-sha256-{self.sha}"
        self.expected_bundle = f"db-bundle-sha256-{self.sha}"
        with patch.object(sync, "download_public_file", wraps=self.download_release) as download:
            self.install("release")
            self.assertTrue(download.call_args_list[0].args[0].endswith(base + ".zip"))
            self.assertTrue(download.call_args_list[1].args[0].endswith(base + ".sha256"))
        with patch.object(sync, "download_public_file", return_value=False) as missing:
            with self.assertRaisesRegex(sync.SyncError, "No release artifact"):
                self.install("release", force=True)
            self.assertTrue(all("/db-sha256-" in call.args[0] for call in missing.call_args_list))
        self.install("actions")
        state = sync.read_stamp(self.root)
        self.assertEqual((state["artifact_object_format"], state["artifact_commit"]), ("sha256", self.sha))
        self.install("repo")
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")

    def test_unsupported_rev_parse_and_noninvertible_alias_are_ignored(self):
        native = "a" * 64
        alias = "b" * 40
        for result, reverse in (("--output-object-format=sha1\n" + native, ""), (native, ""),
                                (alias, "c" * 64)):
            def fake(args, *positional, **kwargs):
                if args[1] == "config":
                    value = "sha1"
                elif "--output-object-format=sha1" in args:
                    value = result
                else:
                    value = reverse
                return subprocess.CompletedProcess(args, 0, value + "\n", "")
            with self.subTest(result=result), patch.object(sync, "run", fake):
                self.assertEqual(list(sync.artifact_identities(self.root, "sha256", native)),
                                [("sha256", native)])

    def exercise_alias(self, alias):
        def old_only(url, destination):
            if not url.endswith((f"-{alias}.zip", f"-{alias}.sha256")):
                return False
            return self.download_release(url, destination)
        with patch.object(sync, "download_public_file", side_effect=old_only) as download:
            self.install("release")
            requests = [call.args[0] for call in download.call_args_list]
            self.assertTrue(requests[0].endswith(f"/{self.week}/db-sha256-{self.sha}.zip"))
            self.assertIn(f"/db-{self.sha}/db-sha256-{self.sha}.zip", requests[1])
            self.assertTrue(requests[-1].endswith(f"/{self.week}/db-sha1-{alias}.sha256"))
            state = sync.read_stamp(self.root)
            self.assertEqual((state["git_object_format"], state["commit"]), ("sha256", self.sha))
            self.assertEqual((state["artifact_object_format"], state["artifact_commit"]), ("sha1", alias))
            del state["files"]
            sync.stamp_path(self.root).write_text(json.dumps(state), encoding="utf-8")
            download.reset_mock()
            self.install("repo")
            self.assertEqual([call.args[0] for call in download.call_args_list], [requests[-1]])

        self.expected_bundle = f"db-bundle-sha1-{alias}"
        def locate(root, repo, name, oid):
            return 100 if name == self.expected_bundle and oid == alias else None
        with patch.object(sync, "find_bundle_run", locate), patch.object(sync, "find_legacy_run", return_value=None):
            self.install("actions")
            state = sync.read_stamp(self.root)
            self.assertEqual((state["commit"], state["artifact_commit"], state["run_id"]),
                            (self.sha, alias, 100))

        with patch.object(sync, "bundle_run_access", return_value="automatic"), patch.object(
            sync, "run_has_bundle", side_effect=lambda root, repo, run, name: name == self.expected_bundle
        ) as explicit:
            sync.synchronize(self.root, [self.repo], False, "actions", requested_run=101)
            self.assertEqual([call.args[-1] for call in explicit.call_args_list],
                            [f"db-bundle-sha256-{self.sha}", f"db-bundle-sha1-{alias}"])
            self.assertEqual(sync.read_stamp(self.root)["run_id"], 101)
        self.install("repo")
        self.assertIn(alias, self.offline())
        self.assertEqual(state.pop("run_access"), "automatic")
        self.assertEqual(sync.read_stamp(self.root), dict(state, run_id=101, channel="cache"))

    def test_release_and_actions_lookup_with_verified_alias(self):
        self.make_sha256_repository()
        alias = "a" * 40
        with patch.object(sync, "artifact_identities", return_value=[("sha256", self.sha), ("sha1", alias)]):
            self.exercise_alias(alias)

    def test_real_git_compatibility_mapping(self):
        self.make_sha256_repository(compat=True)
        alias = self.git("rev-parse", "--output-object-format=sha1", "--verify", "HEAD^{commit}")
        self.assertRegex(alias, r"^[0-9a-f]{40}$")
        self.assertEqual(list(sync.artifact_identities(self.root, "sha256", self.sha)),
                        [("sha256", self.sha), ("sha1", alias)])
        self.exercise_alias(alias)

    def test_fork_uses_explicit_release_repository_and_its_own_actions(self):
        fork = "example/AllTheThings"
        release_repo = "example/DB"
        with patch.dict(os.environ, ATT_DB_RELEASE_REPOSITORY="default/DB"):
            with patch.object(sys, "argv", ["sync_db.py", "--repo", fork]):
                self.assertEqual(sync.parse_args().release_repo, "default/DB")
            with patch.object(sys, "argv", ["sync_db.py", "--repo", fork, "--release-repo", release_repo]):
                args = sync.parse_args()
        with patch.object(sync, "download_public_file", wraps=self.download_release) as download:
            sync.synchronize(self.root, [args.repo], False, "release", release_repository=args.release_repo)
            base = f"https://github.com/{release_repo}/releases/download/{self.week}/db-sha1-{self.sha}"
            self.assertEqual([call.args[0] for call in download.call_args_list], [base + ".zip", base + ".sha256"])
            self.assertEqual(sync.read_stamp(self.root)["repository"], release_repo)
            download.reset_mock()
            sync.synchronize(self.root, [args.repo], False, "actions", release_repository=args.release_repo)
            self.assertFalse(download.called)
            self.assertEqual(sync.read_stamp(self.root)["repository"], fork)

    def test_legacy_fixed_tag_in_shallow_history_needs_no_commit_date(self):
        self.install("release")
        stamp = sync.read_stamp(self.root)
        del stamp["files"]
        del stamp["release_tag"]
        stamp["repository"] = self.repo
        del stamp["artifact_commit"]
        del stamp["artifact_object_format"]
        stamp["commit"] = "1" * 40  # No such local commit object.
        sync.stamp_path(self.root).write_text(json.dumps(stamp), encoding="utf-8")
        with patch.object(sync, "download_public_file", wraps=self.download_release) as download:
            self.install("repo")
        url = f"https://github.com/{self.repo}/releases/download/db-artifacts/db-sha1-{stamp['commit']}.sha256"
        self.assertEqual(download.call_args.args[0], url)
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

    def test_legacy_lookup_requires_a_verified_push_and_matching_pair(self):
        # The old workflow may be gone. A matching filename alone must never
        # select a PR, an unrelated run or an unverified generic DB artifact.
        name = f"db-{self.sha}"
        api = f"repos/{self.repo}/actions"
        push = dict(path=".github/workflows/Parser.yml", event="push",
                    conclusion="success", head_sha=self.sha)
        cases = [
            (push, True),
            (dict(push, path=".github/workflows/Release.yml@refs/heads/master"), True),
            (dict(push, path=".github/workflows/Preview.yml"), False),
            (dict(push, conclusion="failure"), False),
            (dict(push, event="pull_request"), False),
            (dict(push, head_sha="0" * 40), False),
        ]
        def respond(args, *other, **kwargs):
            self.assertEqual(args[:2], ["gh", "api"])
            if args[2:4] == ["--method", "GET"]:
                self.assertEqual(args[4], f"{api}/artifacts")
                self.assertIn(f"name={name}", args)
                result = {"artifacts": [
                    dict(name=name, expired=(i == 4), updated_at=str(i), workflow_run={"id": i})
                    for i in (1, 2, 3, 4)
                ]}
            elif args[-1].endswith("/artifacts?per_page=100"):
                number = int(args[-1].split("/")[-2])
                # The newest run has no pair. The next has expired checksums.
                items = ["db", "db-output"] if number == 3 else [name, f"{name}-checksums"]
                result = {"artifacts": [
                    dict(name=item, expired=(number == 2 and item.endswith("-checksums")))
                    for item in items
                ]}
            else:
                self.assertIn(args[-1], [f"{api}/runs/{i}" for i in (1, 2, 3)])
                result = workflow
            return subprocess.CompletedProcess(args, 0, json.dumps(result), "")
        for workflow, eligible in cases:
            with self.subTest(workflow=workflow), patch.object(sync, "run", respond):
                found = sync.find_legacy_run(self.root, self.repo, self.sha)
                self.assertEqual(found, 1 if eligible else None)

    def test_lookup_can_fall_back_to_the_next_remote(self):
        def inaccessible_fork(root, repository, artifact_name, commit):
            if repository == "fork/AllTheThings":
                raise sync.DownloadUnavailable("Absent or inaccessible repository")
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
        # A valid ID is insufficient for reuse. Check matching identities,
        # event and success even when the user requested that specific run.
        def access():
            return sync.bundle_run_access(self.root, self.repo, 100, self.sha)

        with patch.object(sync, "run", gh):
            self.assertEqual(access(), "explicit")
            metadata["conclusion"] = None
            self.assertEqual(access(), "explicit")
            metadata.update(event="workflow_dispatch", head_branch="master", conclusion="success")
            self.assertEqual(access(), "automatic")
            metadata.update(event="push", head_branch="CI-test")
            self.assertIsNone(access())
            metadata["head_sha"] = self.sha
            self.assertEqual(access(), "automatic")
            metadata["conclusion"] = None
            self.assertEqual(access(), "explicit")
            metadata["head_branch"] = "topic"
            self.assertIsNone(access())
            metadata["event"] = "workflow_dispatch"
            self.assertEqual(access(), "explicit")
            metadata["path"] = ".github/workflows/Release.yml"
            self.assertIsNone(access())


if __name__ == "__main__":
    unittest.main()
