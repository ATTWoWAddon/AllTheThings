"""Run the installed hook through Git against on-disk release fixtures."""

import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest
import zipfile

from verify_distribution import native_client


SOURCE = Path(__file__).resolve().parents[2]
# Only the HTTP transport is stubbed. Keep the production launcher, archive,
# manifest, checkout hooks and sync records in the test path.
CURL_SH = """#!/bin/sh
echo curl >> "$ATT_TEST_REQUESTS"
while [ "$#" -gt 0 ] && [ "$1" != --output ]; do shift; done
[ "$#" = 3 ] || exit 22
base=https://github.com/ATTWoWAddon/AllTheThings-DB/releases/download/
case "$3" in
    "$base"*) cp "$ATT_TEST_ASSETS/${3#"$base"}" "$2" || exit 22 ;;
    *) exit 22 ;;
esac
"""
CURL_CMD = r"""@echo off
setlocal
echo curl>>"%ATT_TEST_REQUESTS%"
:next
if "%~1"=="" exit /b 22
if "%~1"=="--output" goto download
shift
goto next
:download
set "url=%~3"
set "asset=%url:https://github.com/ATTWoWAddon/AllTheThings-DB/releases/download/=%"
if "%asset%"=="%url%" exit /b 22
copy /b /y "%ATT_TEST_ASSETS%\%asset:/=\%" "%~2" >nul 2>nul
exit /b %errorlevel%
"""


class OfflineRepository(unittest.TestCase):
    object_format = "sha1"

    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.base = Path(temporary.name).resolve()
        self.repo = self.base / "fixture upstream"
        self.repo.mkdir()
        self.assets = self.base / "assets"
        self.requests = self.base / "requests.log"
        self.transport = self.base / "offline curl"
        self.transport.mkdir()
        curl = self.transport / ("curl.cmd" if os.name == "nt" else "curl")
        curl.write_text(CURL_CMD if os.name == "nt" else CURL_SH, encoding="ascii")
        curl.chmod(0o755)
        gitconfig = self.base / "empty gitconfig"
        gitconfig.touch()
        self.env = dict(
            os.environ, GIT_CONFIG_NOSYSTEM="1", GIT_CONFIG_GLOBAL=str(gitconfig),
            GIT_AUTHOR_NAME="DB hook test", GIT_AUTHOR_EMAIL="test@example.invalid",
            GIT_COMMITTER_NAME="DB hook test", GIT_COMMITTER_EMAIL="test@example.invalid",
            PATH=str(self.transport) + os.pathsep + os.environ["PATH"], ATT_TEST_ASSETS=str(self.assets),
            ATT_TEST_REQUESTS=str(self.requests),
            # Any accidental attempt to start Python inside the client must fail.
            PYTHONHOME=str(self.base / "missing Python"),
            GH_CONFIG_DIR=str(self.base / "empty gh config"), GH_TOKEN="", GITHUB_TOKEN="",
            # Also prevent gh/Git from accessing external hosts if a fixture is missing.
            HTTPS_PROXY="http://127.0.0.1:1", HTTP_PROXY="http://127.0.0.1:1", NO_PROXY="",
        )
        for name in ("ATT_DB_REPOSITORY", "ATT_DB_RELEASE_REPOSITORY"):
            self.env.pop(name, None)
        self.env["GIT_COMMITTER_DATE"] = "2021-01-04T00:30:00+08:00"
        self.git("init", "-q", f"--object-format={self.object_format}")
        self.git("config", "core.autocrlf", "false")
        self.git("config", "core.fsmonitor", "false")
        db = self.repo / "db"
        db.mkdir()
        (db / "common.lua").write_bytes(b"tracked common\n")
        (db / "edition.lua").write_bytes(b"legacy\n")
        self.git("add", ".")
        self.git("commit", "-qm", "historical commit without client or hooks")
        self.old = self.git("rev-parse", "HEAD")
        shutil.copytree(SOURCE / ".contrib/db-sync", self.repo / ".contrib/db-sync",
                        ignore=shutil.ignore_patterns("__pycache__", "*.py"))
        shutil.copytree(SOURCE / ".githooks", self.repo / ".githooks")
        (db / "edition.lua").write_bytes(b"current\n")
        self.git("add", ".")
        self.git("commit", "-qm", "current commit with hook installer")
        self.current = self.git("rev-parse", "HEAD")
        self.git("branch", "historical", self.old)
        upstream = self.repo
        self.repo = self.base / "source repo"
        self.git("clone", "-q", "--depth", "1", upstream.as_uri(), str(self.repo), cwd=self.base)
        self.git("fetch", "-q", "--depth", "1", "origin", "refs/heads/historical")
        self.assertEqual(self.git("rev-parse", "--is-shallow-repository"), "true")
        self.assertEqual(self.git("rev-list", "--count", self.current), "1")
        self.assertEqual(self.git("rev-list", "--count", self.old), "1")
        self.publish(self.old, b"legacy\n")
        self.publish(self.current, b"current\n")

    def git(self, *args, cwd=None):
        env = self.env
        if os.name == "nt" and args[0] in ("switch", "checkout", "worktree"):
            # Git for Windows can prepend its own curl.exe to PATH. Put the
            # offline transport first for hooks, leaving the installer alone.
            env = dict(env, GIT_EXEC_PATH=str(self.transport))
        output = subprocess.check_output(
            ["git", *args], cwd=cwd or self.repo, env=env, text=True,
            stderr=subprocess.STDOUT,
        ).strip()
        if args[0] in ("switch", "checkout", "worktree"):
            self.checkout_log = output
        return output

    def publish(self, sha, edition):
        # The two commits change edition.lua. The external version changes
        # common.lua, whose Git blob is shared, so Git permits switching.
        self.publish_files(sha, {"common.lua": f"generated from {sha}\n".encode(), "edition.lua": edition})

    def publish_files(self, sha, files):
        # Build a complete offline Release for this fixture's commit date.
        tag = self.assets / "db-2020-W53"
        tag.mkdir(parents=True, exist_ok=True)
        prefix = f"db-{self.object_format}-{sha}"
        with zipfile.ZipFile(tag / (prefix + ".zip"), "w") as archive:
            for path, data in files.items():
                archive.writestr(path, data)
        manifest = "".join(f"{hashlib.sha256(data).hexdigest()}  {path}\n"
                            for path, data in files.items())
        (tag / (prefix + ".sha256")).write_bytes(manifest.encode())

    def sync(self, *args, installed=False):
        # Use the stable launcher for tests of an existing installation.
        directory = ".git/att-db-sync" if installed else ".contrib/db-sync"
        client = native_client(self.repo / directory)
        return subprocess.run(
            [*client, *args], cwd=self.repo, env=self.env,
            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
        )

    def install(self):
        return self.sync("--install-hook")

    def assert_installed_release(self, checkout, sha):
        self.assertEqual(self.git("rev-parse", "HEAD", cwd=checkout), sha)
        stamp = checkout / self.git("rev-parse", "--git-path", "att-db-sync.json", cwd=checkout)
        self.assertTrue(stamp.is_file(),
                        f"No per-worktree stamp after checkout of {sha}: {getattr(self, 'checkout_log', '')}")
        data = json.loads(stamp.read_text(encoding="utf-8"))
        self.assertEqual((data["commit"], data["channel"], data["release_tag"]),
                        (sha, "release", "db-2020-W53"))
        self.assertEqual((data["git_object_format"], data["artifact_object_format"], data["artifact_commit"]),
                        (self.object_format, self.object_format, sha))
        self.assertEqual((checkout / "db/common.lua").read_bytes(), f"generated from {sha}\n".encode())
        hashes = {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in (checkout / "db").iterdir()}
        self.assertEqual(data["file_hash_algorithm"], "sha256")
        self.assertEqual(hashes, data["files"])
        return stamp.resolve()


class NativeSha256Tests(OfflineRepository):
    object_format = "sha256"

    def test_native_release_uses_full_sha256_identity(self):
        # In addition to the regular .cmd and shebang launchers, exercise
        # Windows PowerShell and macOS zsh when passed the script directly.
        directory = self.repo / ".contrib/db-sync"
        if os.name == "nt":
            command = ["powershell.exe", "-NoProfile", "-NonInteractive", "-ExecutionPolicy",
                        "Bypass", "-File", str(directory / "sync-db.ps1")]
        elif sys.platform == "darwin":
            command = ["/bin/zsh", "-f", str(directory / "sync-db.sh")]
        else:
            command = ["/bin/bash", str(directory / "sync-db.sh")]
        subprocess.run([*command, "--source", "release"], cwd=self.repo, env=self.env, check=True)
        self.assert_installed_release(self.repo, self.current)


class InstalledHookTests(OfflineRepository):
    def cached_pair(self, stamp):
        directory = stamp.parent / "att-db-sync" / "last-good"
        return (directory / "record.json").read_bytes(), (directory / "db.zip").read_bytes()

    def sync_current_release(self):
        result = self.sync("--source", "release")
        self.assertEqual(result.returncode, 0, result.stdout)
        return self.assert_installed_release(self.repo, self.current)

    def checkout_historical_release(self):
        result = self.install()
        self.assertEqual(result.returncode, 0, result.stdout)
        self.git("switch", "-q", "--detach", self.old)
        return self.assert_installed_release(self.repo, self.old)

    def disable_head_log(self):
        # Git still appends to existing logs after logging is disabled.
        # Remove only the HEAD log in this disposable checkout.
        self.git("config", "core.logAllRefUpdates", "false")
        log = self.repo / self.git("rev-parse", "--git-path", "logs/HEAD")
        log.unlink(missing_ok=True)
        # While still attached, reflog show HEAD can print the branch log.
        self.assertFalse(log.exists())

    def check_rebase(self, backend, *, installed, reflogs=True, start="topic", topic="topic"):
        # Replay a DB edit onto a different base. The internal checkout must
        # neither fetch that base's release nor restore the previous cache.
        stamp = self.sync_current_release()
        self.assertEqual(self.sync("--source", "repo").returncode, 0)
        before = stamp.read_bytes(), self.cached_pair(stamp)
        self.git("switch", "-qc", "integration")
        (self.repo / "notes.txt").write_bytes(b"new base\n")
        self.git("add", "notes.txt")
        self.git("commit", "-qm", "different base")
        target = self.git("rev-parse", "HEAD")
        self.git("switch", "-qc", "topic", self.current)
        common = self.repo / "db/common.lua"
        common.write_bytes(b"replayed edit\n")
        self.git("commit", "-qam", "edit a tracked DB file")
        if start == "other":
            self.git("switch", "-qc", "other", self.current)
        elif start != "topic":
            self.git("switch", "-q", start)
        if topic != "topic":
            # A remote-tracking ref, a tag and a bare ID can all name the
            # commit to replay. None needs a local branch at ORIG_HEAD.
            tip = self.git("rev-parse", "topic")
            self.git("branch", "-D", "topic")
            if topic == "origin/topic":
                self.git("update-ref", "refs/remotes/origin/topic", tip)
            elif topic == "topic-tag":
                self.git("tag", "-a", topic, "-m", "tagged topic", tip)
            else:
                self.assertEqual(topic, "commit")
                self.assertFalse(self.git("for-each-ref", "--points-at=" + tip))
                topic = tip
            self.assertFalse(self.git("for-each-ref", "--points-at=" + tip, "refs/heads"))
        if not reflogs:
            self.disable_head_log()
        if installed:
            # The previous installed client handled every branch checkout
            # and its handler did not pass the old HEAD. Upgrade both.
            older = self.base / "older client"
            shutil.copytree(self.repo / ".contrib/db-sync", older)
            launcher = older / "sync-db.sh"
            script = launcher.read_bytes()
            guard = b"if [[ $source_mode == auto ]] && skip_automatic_sync; then exit 0; fi"
            self.assertIn(guard, script)
            launcher.write_bytes(script.replace(guard, b""))
            subprocess.run([*native_client(older), "--install-hook"], cwd=self.repo, env=self.env, check=True)
            handler = self.repo / ".git/att-db-sync/hooks/post-checkout"
            bootstrap = handler.read_bytes()
            old_handler = bootstrap.replace(b'export ATT_DB_CHECKOUT_FROM="$1"\n', b'')
            self.assertNotEqual(old_handler, bootstrap)
            handler.write_bytes(old_handler)
            self.assertEqual(self.sync("--check-hook").returncode, 2)
            self.assertEqual(handler.read_bytes(), old_handler)
            self.assertEqual(self.sync("--update-hook").returncode, 0)
            self.assertEqual(self.sync("--check-hook").returncode, 0)
            self.assertEqual(handler.read_bytes(), bootstrap)
        else:
            self.git("config", "core.hooksPath", ".githooks")
        self.requests.unlink()
        # Even when there is no matching build, the old cached common.lua
        # would dirty the tree and prevent Git from applying the topic.
        # With an explicit topic, the hook's old HEAD can be the target
        # or a third branch. ORIG_HEAD is the topic being replayed.
        extra = [topic] if start != "topic" else []
        self.git("rebase", backend, "integration", *extra)
        self.assertEqual(self.git("branch", "--show-current"), "topic" if topic == "topic" else "")
        self.assertEqual(self.git("rev-parse", "HEAD^"), target)
        self.assertEqual(common.read_bytes(), b"replayed edit\n")
        self.assertFalse(self.requests.exists())
        self.assertEqual((stamp.read_bytes(), self.cached_pair(stamp)), before)
        self.assertEqual(self.git("status", "--porcelain"), "")
        self.git("switch", "-q", "--detach", self.current)
        if not reflogs:
            # With the old ORIG_HEAD still present this clean detached
            # checkout also fits a raw-ID rebase. Warn, then resume on a
            # branch checkout with the same commit and the same ORIG_HEAD.
            self.assertIn("manually", self.checkout_log)
            self.assertFalse(self.requests.exists())
            self.assertEqual((stamp.read_bytes(), self.cached_pair(stamp)), before)
            self.git("switch", "-qc", "after-rebase", self.current)
        self.assertTrue(self.requests.exists(), self.checkout_log)
        self.assert_installed_release(self.repo, self.current)

    def test_installed_hook_skips_merge_rebase(self):
        self.check_rebase("--merge", installed=True)

    def test_installed_hook_skips_apply_rebase(self):
        self.check_rebase("--apply", installed=True)

    def test_checked_in_hook_skips_merge_rebase(self):
        self.check_rebase("--merge", installed=False)

    def test_checked_in_hook_skips_apply_rebase(self):
        self.check_rebase("--apply", installed=False)

    def test_upgraded_hook_resumes_after_apply_without_reflogs(self):
        # A surviving ORIG_HEAD must not suppress the next branch checkout.
        self.check_rebase("--apply", installed=True, reflogs=False)

    def test_checked_in_hook_resumes_after_apply_without_reflogs(self):
        self.check_rebase("--apply", installed=False, reflogs=False)

    def test_upgraded_hook_skips_explicit_topic_without_reflogs(self):
        self.check_rebase("--apply", installed=True, reflogs=False, start="integration")

    def test_checked_in_hook_skips_explicit_topic_without_reflogs(self):
        self.check_rebase("--apply", installed=False, reflogs=False, start="integration")

    def test_apply_from_a_third_branch_without_reflogs(self):
        # Neither checkout argument identifies the branch being replayed.
        self.check_rebase("--apply", installed=False, reflogs=False, start="other")

    def test_remote_topic_without_reflogs(self):
        self.check_rebase("--apply", installed=False, reflogs=False, start="other", topic="origin/topic")

    def test_tagged_topic_without_reflogs(self):
        self.check_rebase("--apply", installed=True, reflogs=False, start="other", topic="topic-tag")

    def test_unreferenced_topic_without_reflogs(self):
        self.check_rebase("--apply", installed=True, reflogs=False, start="other", topic="commit")

    def check_manual_sync_after_quit(self, backend):
        # Stop before the first commit. Quitting removes Git's rebase
        # directory but leaves the temporary checkout as the last HEAD log.
        self.git("switch", "-qc", "target")
        notes = self.repo / "notes.txt"
        notes.write_bytes(b"base edit\n")
        self.git("add", "notes.txt")
        self.git("commit", "-qm", "edit on target")
        target = self.git("rev-parse", "HEAD")
        self.publish(target, b"current\n")
        self.git("switch", "-qc", "topic", self.current)
        notes.write_bytes(b"topic edit\n")
        self.git("add", "notes.txt")
        self.git("commit", "-qm", "conflicting edit")
        self.assertEqual(self.install().returncode, 0)
        if backend == "--interactive":
            # Git appends the todo filename to the editor command. Replace
            # its contents with one break so HEAD never advances.
            self.env["GIT_SEQUENCE_EDITOR"] = "echo break >"
            self.git("rebase", backend, "target")
        else:
            with self.assertRaises(subprocess.CalledProcessError):
                self.git("rebase", backend, "target")
            self.assertIn("notes.txt", self.git("ls-files", "--unmerged"))
        self.assertEqual(self.git("rev-parse", "HEAD"), target)
        # A manual auto sync must still leave an active rebase alone.
        self.assertEqual(self.sync(installed=True).returncode, 0)
        self.assertFalse(self.requests.exists())
        self.assertFalse((self.repo / ".git/att-db-sync.json").exists())
        self.git("rebase", "--quit")
        self.git("restore", "--source=HEAD", "--staged", "--worktree", "--", "notes.txt")
        self.assertEqual(self.git("status", "--porcelain"), "")
        self.assertIn(" (start): checkout ", self.git("reflog", "show", "-1", "--format=%gs", "HEAD"))
        # No explicit source or new checkout is needed for recovery.
        result = self.sync(installed=True)
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assertTrue(self.requests.exists(), result.stdout)
        self.assert_installed_release(self.repo, target)

    def test_manual_sync_after_quitting_apply(self):
        self.check_manual_sync_after_quit("--apply")

    def test_manual_sync_after_quitting_merge(self):
        self.check_manual_sync_after_quit("--merge")

    def test_manual_sync_after_quitting_at_first_break(self):
        self.check_manual_sync_after_quit("--interactive")

    def test_new_worktree_syncs_without_reflogs(self):
        # Git can set ORIG_HEAD before the first checkout. Its all-zero
        # previous ID still identifies a new worktree, even without a log.
        self.disable_head_log()
        self.assertEqual(self.install().returncode, 0)
        linked = self.base / "fresh worktree"
        self.git("worktree", "add", "-q", "--detach", str(linked), self.current)
        self.assert_installed_release(linked, self.current)

    def test_clean_detached_switch_without_reflogs_or_orig_head(self):
        # A normal first switch has no saved rebase tip. An empty HEAD log
        # alone must not suppress the historical commit's Release.
        self.disable_head_log()
        self.git("update-ref", "-d", "ORIG_HEAD")
        self.checkout_historical_release()
        self.assertNotIn("No HEAD reflog", self.checkout_log)

    def test_detached_switch_after_up_to_date_pull_without_reflogs(self):
        # A no-op pull leaves ORIG_HEAD equal to the hook's old HEAD. Git
        # updates only edition.lua. The hook must replace common.lua too.
        self.disable_head_log()
        self.assertEqual(self.install().returncode, 0)
        self.sync_current_release()
        self.git("pull", "--ff-only")
        self.assertEqual(self.git("rev-parse", "ORIG_HEAD"), self.current)
        self.requests.unlink()
        self.git("switch", "-q", "--detach", self.old)
        self.assertTrue(self.requests.exists(), self.checkout_log)
        self.assert_installed_release(self.repo, self.old)
        self.assertEqual((self.repo / "db/edition.lua").read_bytes(), b"legacy\n")

    def test_untracked_release_file_after_pull_without_reflogs(self):
        # A rebase can start with an untracked file. A Release that adds
        # only an extra file must not bypass the guard on that evidence.
        self.disable_head_log()
        self.assertEqual(self.install().returncode, 0)
        self.publish_files(self.current, {
            "common.lua": b"tracked common\n", "edition.lua": b"current\n", "extra.lua": b"extra\n",
        })
        result = self.sync("--source", "release")
        self.assertEqual(result.returncode, 0, result.stdout)
        stamp = self.repo / ".git/att-db-sync.json"
        before = stamp.read_bytes(), self.cached_pair(stamp)
        self.git("pull", "--ff-only")
        self.requests.unlink()
        self.git("switch", "-q", "--detach", self.old)
        extra = self.repo / "db/extra.lua"
        self.assertIn("manually", self.checkout_log)
        self.assertEqual(extra.read_bytes(), b"extra\n")
        self.assertFalse(self.requests.exists())
        self.assertEqual((stamp.read_bytes(), self.cached_pair(stamp)), before)

        # The installed client is still available on a historical checkout.
        result = self.sync(installed=True)
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assert_installed_release(self.repo, self.old)
        self.assertFalse(extra.exists())

    def test_ambiguous_checkout_warns_and_allows_manual_sync_without_reflogs(self):
        # Exercise the native entry point directly, including PowerShell
        # on Windows. Simulate Git detaching at the same commit before it
        # creates rebase-apply, with a different branch recorded as the topic.
        self.disable_head_log()
        self.git("switch", "-q", "--detach", self.current)
        self.git("update-ref", "ORIG_HEAD", self.old)
        self.env["ATT_DB_CHECKOUT_FROM"] = self.current
        result = self.sync()
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assertIn("manually", result.stdout)
        self.assertFalse(self.requests.exists())
        self.assertFalse((self.repo / ".git/att-db-sync.json").exists())
        self.assertEqual(self.git("status", "--porcelain"), "")

        # Outside the hook, stale ORIG_HEAD must not block manual recovery.
        self.env.pop("ATT_DB_CHECKOUT_FROM")
        result = self.sync()
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assert_installed_release(self.repo, self.current)

    def test_docs_only_worktree_skips_download_until_db_is_included(self):
        # A linked worktree has its own index and sparse patterns. Do not
        # populate excluded paths, create a record or run any transport.
        self.assertEqual(self.install().returncode, 0)
        linked = self.base / "docs only"
        self.git("worktree", "add", "-q", "--no-checkout", "--detach", str(linked), self.current)
        self.git("sparse-checkout", "set", "--cone", "--sparse-index", "docs", cwd=linked)
        self.git("checkout", "-q", "--detach", self.current, cwd=linked)
        stamp = linked / self.git("rev-parse", "--git-path", "att-db-sync.json", cwd=linked)
        # Direct auto mode uses the same rule, including the Windows .cmd
        # entry point which does not go through the Git Bash hook.
        subprocess.run(native_client(self.repo / ".contrib/db-sync"), cwd=linked, env=self.env, check=True)
        self.assertFalse(self.requests.exists(), self.checkout_log)
        self.assertFalse(stamp.exists())
        self.assertFalse((linked / "db").exists())
        self.assertNotIn("local db changes", self.checkout_log.lower())
        self.git("sparse-checkout", "add", "db", cwd=linked)
        self.git("switch", "-q", "--detach", self.old, cwd=linked)
        self.assert_installed_release(linked, self.old)

    def test_deleted_db_is_not_an_excluded_sparse_directory(self):
        # Removing tracked files by hand must still trigger edit protection.
        self.git("sparse-checkout", "set", "--cone", ".contrib/db-sync", "db")
        shutil.rmtree(self.repo / "db")
        result = self.sync()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("local db changes", result.stdout.lower())
        self.assertFalse((self.repo / "db").exists())

    def test_checkout_restores_complete_cached_db_then_retries_release(self):
        stamp = self.checkout_historical_release()
        previous = json.loads(stamp.read_bytes())
        cached = self.cached_pair(stamp)
        self.assertEqual(json.loads(cached[0]), previous)

        # Git updates edition.lua but leaves the previously installed common.lua.
        # The hook must replace this mix with the entire last verified download.
        self.assets.rename(self.base / "offline")
        self.git("switch", "-q", "--detach", self.current)
        self.assertIn("warning", self.checkout_log.lower())
        self.assertIn(self.old[:12], self.checkout_log)
        record = json.loads(stamp.read_bytes())
        self.assertEqual((record["channel"], record["commit"]), ("cache", self.current))
        for key in ("repository", "release_tag", "artifact_commit", "artifact_object_format",
                    "file_hash_algorithm", "files"):
            self.assertEqual(record[key], previous[key], key)
        self.assertEqual({p.name: p.read_bytes() for p in (self.repo / "db").iterdir()}, {
            "common.lua": f"generated from {self.old}\n".encode(), "edition.lua": b"legacy\n",
        })
        self.assertEqual(self.cached_pair(stamp), cached)

        self.publish(self.current, b"current\n")
        result = self.sync()
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assert_installed_release(self.repo, self.current)
        new_record, archive = self.cached_pair(stamp)
        self.assertEqual(json.loads(new_record), json.loads(stamp.read_bytes()))
        self.assertNotEqual(archive, cached[1])

    def test_missing_build_in_new_worktree_cannot_borrow_main_cache(self):
        result = self.install()
        self.assertEqual(result.returncode, 0, result.stdout)
        main = self.sync_current_release()
        cached = self.cached_pair(main)
        self.assets.rename(self.base / "offline")

        linked = self.base / "offline worktree"
        self.git("worktree", "add", "-q", "--detach", str(linked), self.old)
        self.assertIn("warning", self.checkout_log.lower())
        stamp = linked / self.git("rev-parse", "--git-path", "att-db-sync.json", cwd=linked)
        record = json.loads(stamp.read_bytes())
        self.assertEqual((record["channel"], record["commit"]), ("repo", self.old))
        self.assertFalse(record.get("artifact_commit"))
        self.assertEqual(self.git("status", "--porcelain", "--", "db", cwd=linked), "")
        self.assertEqual(self.cached_pair(main), cached)
        self.assert_installed_release(self.repo, self.current)

    def test_corrupt_cache_falls_back_to_git_on_checkout(self):
        stamp = self.checkout_historical_release()
        self.assets.rename(self.base / "offline")
        # Keep a readable ZIP with the right paths but a mismatched file hash.
        archive = stamp.parent / "att-db-sync" / "last-good" / "db.zip"
        with zipfile.ZipFile(archive, "w") as bundle:
            bundle.writestr("common.lua", b"tampered\n")
            bundle.writestr("edition.lua", b"legacy\n")

        self.git("switch", "-q", "--detach", self.current)
        self.assertIn("warning", self.checkout_log.lower())
        record = json.loads(stamp.read_bytes())
        self.assertEqual((record["channel"], record["commit"]), ("repo", self.current))
        self.assertFalse(record.get("artifact_commit"))
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")

    def test_explicit_sources_never_substitute_or_evict_the_cache(self):
        stamp = self.checkout_historical_release()
        cached = self.cached_pair(stamp)
        self.assets.rename(self.base / "offline")
        self.git("switch", "-q", "--detach", self.current)
        self.assertEqual(json.loads(stamp.read_bytes())["channel"], "cache")
        # Restoring tracked files allows switching commits when the cached
        # edition.lua differs from HEAD and Git would refuse the checkout.
        result = self.sync("--source", "repo")
        self.assertEqual(result.returncode, 0, result.stdout)
        before = stamp.read_bytes()
        self.assertEqual(json.loads(before)["channel"], "repo")
        for source in ("release", "actions"):
            result = self.sync("--source", source)
            self.assertNotEqual(result.returncode, 0, result.stdout)
            self.assertEqual(stamp.read_bytes(), before)
            self.assertEqual(self.cached_pair(stamp), cached)
            self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")

        self.git("switch", "-q", "--detach", self.old)
        self.assertEqual(json.loads(stamp.read_bytes())["channel"], "cache")
        self.assertEqual((self.repo / "db/common.lua").read_bytes(), f"generated from {self.old}\n".encode())
        self.assertEqual(self.cached_pair(stamp), cached)

    def test_offline_fallback_protects_local_edits_and_staged_files(self):
        stamp = self.sync_current_release()
        cached = self.cached_pair(stamp)
        before = stamp.read_bytes()
        self.assets.rename(self.base / "offline")
        edited = self.repo / "db/common.lua"
        edited.write_bytes(b"local edit\n")
        refusal = self.sync()
        self.assertNotEqual(refusal.returncode, 0, refusal.stdout)
        self.assertIn("local db changes", refusal.stdout.lower())
        self.git("add", "db/common.lua")
        refusal = self.sync("--force")
        self.assertNotEqual(refusal.returncode, 0, refusal.stdout)
        self.assertIn("staged", refusal.stdout.lower())
        self.assertEqual(self.git("show", ":db/common.lua"), "local edit")
        self.assertEqual(edited.read_bytes(), b"local edit\n")
        self.assertEqual(stamp.read_bytes(), before)
        self.assertEqual(self.cached_pair(stamp), cached)

    def test_historical_checkout_and_linked_worktree_use_installed_client(self):
        for _ in range(2):
            result = self.install()
            self.assertEqual(result.returncode, 0, result.stdout)
        self.git("switch", "-q", "--detach", self.old)
        self.assertFalse((self.repo / ".contrib/db-sync").exists())
        self.assertFalse((self.repo / ".githooks").exists())
        main_stamp = self.assert_installed_release(self.repo, self.old)
        old_state = main_stamp.read_bytes()

        linked = self.base / "linked worktree"
        self.git("worktree", "add", "-q", "--detach", str(linked), self.current)
        linked_stamp = self.assert_installed_release(linked, self.current)
        self.assertNotEqual(linked_stamp, main_stamp)
        self.assertEqual(main_stamp.read_bytes(), old_state)
        self.git("switch", "-q", "--detach", self.old, cwd=linked)
        self.assertFalse((linked / ".contrib/db-sync").exists())
        self.assert_installed_release(linked, self.old)
        linked_state = linked_stamp.read_bytes()
        self.git("switch", "-q", "--detach", self.current)
        self.assert_installed_release(self.repo, self.current)
        self.assertEqual(linked_stamp.read_bytes(), linked_state)

    def test_native_install_replaces_old_python_checkout_hook_only(self):
        legacy_env = self.env.copy()
        legacy_env.pop("PYTHONHOME")
        subprocess.run([sys.executable, str(SOURCE / ".contrib/db-sync/sync_db.py"), "--install-hook"],
                        cwd=self.repo, env=legacy_env, check=True, capture_output=True)
        hooks = self.repo / ".git/att-db-sync/hooks"
        self.assertIn(b"sync_db.py", (hooks / "post-checkout").read_bytes())
        result = self.install()
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assertEqual({p.name for p in hooks.iterdir()}, {"post-checkout"})
        self.git("switch", "-q", "--detach", self.old)
        self.assert_installed_release(self.repo, self.old)

    def test_only_commit_checkouts_install_a_db(self):
        result = self.install()
        self.assertEqual(result.returncode, 0, result.stdout)
        hooks = self.repo / ".git/att-db-sync/hooks"
        self.assertEqual({p.name for p in hooks.iterdir()}, {"post-checkout"})
        self.git("checkout", "-q", "--detach", self.old)
        stamp = self.assert_installed_release(self.repo, self.old)
        before = stamp.read_bytes()
        self.git("checkout", "--", "db/common.lua")
        self.assertEqual((self.repo / "db/common.lua").read_bytes(), b"tracked common\n")
        self.assertEqual(stamp.read_bytes(), before)

    def test_native_switches_and_preserves_edits_without_python(self):
        for source in ("release", "repo", "release"):
            result = self.sync("--source", source)
            self.assertEqual(result.returncode, 0, result.stdout)
            if source == "repo":
                self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")
            else:
                stamp = self.assert_installed_release(self.repo, self.current)
        before = stamp.read_bytes()
        edited = self.repo / "db/common.lua"
        edited.write_bytes(b"local edit\n")
        refusal = self.sync("--source", "repo")
        self.assertNotEqual(refusal.returncode, 0, refusal.stdout)
        self.assertIn("local db changes", refusal.stdout.lower())
        self.git("add", "db/common.lua")
        refusal = self.sync("--force", "--source", "repo")
        self.assertNotEqual(refusal.returncode, 0, refusal.stdout)
        self.assertIn("staged", refusal.stdout.lower())
        self.assertEqual(self.git("show", ":db/common.lua"), "local edit")
        self.assertEqual(edited.read_bytes(), b"local edit\n")
        self.assertEqual(stamp.read_bytes(), before)

    def test_native_file_hash_validation(self):
        result = self.sync("--source", "release")
        self.assertEqual(result.returncode, 0, result.stdout)
        stamp = self.assert_installed_release(self.repo, self.current)
        record = json.loads(stamp.read_bytes())

        def db_bytes():
            return {p.name: p.read_bytes() for p in (self.repo / "db").iterdir()}

        installed = db_bytes()
        # The digests still match the installed DB. Reject explicit unsupported
        # algorithms even on a cache hit or when forcing a source switch.
        for algorithm, args in (
            ("sha512", ("--source", "release")),
            ("sha1", ("--force", "--source", "repo")),
            (None, ("--source", "release")),
            (["sha256"], ("--force", "--source", "repo")),
        ):
            with self.subTest(algorithm=algorithm):
                record["file_hash_algorithm"] = algorithm
                before = json.dumps(record).encode()
                stamp.write_bytes(before)
                result = self.sync(*args)
                self.assertNotEqual(result.returncode, 0, result.stdout)
                self.assertIn("Unsupported file hash algorithm", result.stdout)
                self.assertEqual(stamp.read_bytes(), before)
                self.assertEqual(db_bytes(), installed)

        # Only a missing field identifies a legacy SHA-256 record.
        del record["file_hash_algorithm"]
        stamp.write_bytes(json.dumps(record).encode())
        result = self.sync("--source", "repo")
        self.assertEqual(result.returncode, 0, result.stdout)
        self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")
        upgraded = json.loads(stamp.read_bytes())
        self.assertEqual((upgraded["channel"], upgraded["file_hash_algorithm"]), ("repo", "sha256"))
        self.assertEqual(upgraded["files"], {p: hashlib.sha256(b).hexdigest() for p, b in db_bytes().items()})

    def test_native_bad_manifest_keeps_db_and_stamp(self):
        stamp = self.sync_current_release()
        cached = self.cached_pair(stamp)
        result = self.sync("--source", "repo")
        self.assertEqual(result.returncode, 0, result.stdout)
        before = stamp.read_bytes()
        self.publish(self.current, b"unverified build\n")
        manifest = self.assets / "db-2020-W53" / f"db-sha1-{self.current}.sha256"
        manifest.write_bytes(b"0" * 64 + manifest.read_bytes()[64:])
        for source in ("release", "auto"):
            with self.subTest(source=source):
                result = self.sync("--source", source)
                self.assertNotEqual(result.returncode, 0, result.stdout)
                self.assertIn("checksum mismatch", result.stdout.lower())
                self.assertEqual(self.git("status", "--porcelain", "--", "db"), "")
                self.assertEqual(stamp.read_bytes(), before)
                self.assertEqual(self.cached_pair(stamp), cached)

    def test_upgrades_opt_in_checked_in_att_hooks_for_historical_commits(self):
        self.git("config", "core.hooksPath", ".githooks")
        result = self.install()
        self.assertEqual(result.returncode, 0, result.stdout)
        self.git("switch", "-q", "--detach", self.old)
        self.assertFalse((self.repo / ".githooks").exists())
        self.assert_installed_release(self.repo, self.old)

    def check_custom_hooks(self, *, custom_path):
        hooks = self.base / "existing hooks" if custom_path else self.repo / ".git/hooks"
        hooks.mkdir(exist_ok=True)
        if custom_path:
            self.git("config", "core.hooksPath", str(hooks))
        marker = self.base / "original hooks ran"
        self.env["ATT_TEST_HOOK_LOG"] = marker.as_posix()
        originals = {}
        for name in ("post-checkout", "post-commit"):
            path = hooks / name
            originals[path] = f'#!/bin/sh\necho {name} >> "$ATT_TEST_HOOK_LOG"\n'.encode()
            path.write_bytes(originals[path])
            path.chmod(0o755)
        installed = self.install()
        self.assertEqual(installed.returncode, 0, installed.stdout)
        common = self.repo / ".git" / "att-db-sync"
        handler = common / "hooks/post-checkout"
        self.assertTrue(handler.is_file(), installed.stdout)
        if custom_path:
            self.assertEqual(self.git("config", "core.hooksPath"), str(hooks))
        for path, original in originals.items():
            self.assertEqual(path.read_bytes(), original)
        self.git("switch", "-q", "--detach", self.old)
        self.git("commit", "--allow-empty", "-qm", "exercise original post-commit")
        self.assertEqual(marker.read_text().splitlines(), ["post-checkout", "post-commit"])

        # The owner can call the installed handler without moving the hook or
        # changing how the rest of their hook system works.
        self.env["ATT_TEST_STABLE_HOOK"] = handler.as_posix()
        with (hooks / "post-checkout").open("ab") as hook:
            hook.write(b'"$ATT_TEST_STABLE_HOOK" "$@"\n')
        self.git("switch", "-q", "--detach", self.current)
        self.assert_installed_release(self.repo, self.current)
        self.assertEqual(marker.read_text().splitlines(), ["post-checkout", "post-commit", "post-checkout"])

    def test_preserves_existing_default_hooks(self):
        self.check_custom_hooks(custom_path=False)

    def test_preserves_custom_hooks_directory(self):
        self.check_custom_hooks(custom_path=True)


if __name__ == "__main__":
    unittest.main()
