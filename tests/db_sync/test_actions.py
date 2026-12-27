"""Exercise real Actions selection, downloads and caching without credentials."""

import json
import os
from pathlib import Path
import sys
from unittest.mock import patch

from test_install_hook import OfflineRepository
import verify_distribution


UPSTREAM = "ATTWoWAddon/AllTheThings"
FORK = "fork/AllTheThings"


class NativeActionsTests(OfflineRepository):
    def setUp(self):
        super().setUp()
        # The client still runs through the normal shell or .cmd launcher.
        # -I lets only the fake gh ignore the fixture's invalid PYTHONHOME.
        gh = self.transport / ("gh.cmd" if os.name == "nt" else "gh")
        self.env.update(ATT_TEST_OID=self.current, ATT_TEST_PYTHON=sys.executable,
                        ATT_TEST_GH=str(Path(__file__).resolve().parent / "fixtures/gh.py"))
        wrapper = ('@echo off\n"%ATT_TEST_PYTHON%" -I -B "%ATT_TEST_GH%" %*\n' if os.name == "nt"
                else '#!/bin/sh\nexec "$ATT_TEST_PYTHON" -I -B "$ATT_TEST_GH" "$@"\n')
        gh.write_text(wrapper, encoding="ascii")
        gh.chmod(0o755)
        self.assets.rename(self.base / "unpublished")
        self.stamp = self.repo / ".git/att-db-sync.json"
        self.cache = self.repo / ".git/att-db-sync/last-good"
        self.common = self.repo / "db/common.lua"

    def select(self, *args):
        result = self.sync(*args)
        self.assertEqual(result.returncode, 0, result.stdout)
        return json.loads(self.stamp.read_bytes())

    def downloads(self):
        return [line.split() for line in self.requests.read_text().splitlines() if line != "curl"]

    def test_preview_does_not_replace_cache_or_satisfy_unpinned_actions(self):
        # First install a trusted push, then explicitly preview another run.
        # Removing --run-id must resolve the successful push again.
        self.select("--source", "actions")
        before = {p: p.read_bytes() for p in self.cache.iterdir()}
        preview = self.select("--source", "actions", "--repo", UPSTREAM, "--run-id", "200")
        self.assertEqual(self.common.read_bytes(), b"run 200\n")
        self.assertEqual({p: p.read_bytes() for p in self.cache.iterdir()}, before)
        current = self.select("--source", "actions")
        self.assertEqual([row[1] for row in self.downloads()], ["100", "200", "100"])
        self.assertEqual(self.common.read_bytes(), b"run 100\n")
        self.assertEqual((preview["run_access"], current["run_access"]), ("explicit", "automatic"))

    def test_only_successful_eligible_runs_can_seed_an_offline_cache(self):
        # Explicit selection of an unfinished push must not seed last-good.
        # A pinned successful push remains eligible even after a later PR test.
        actions = ("--source", "actions", "--repo", UPSTREAM, "--run-id")
        self.select(*actions, "101")
        self.assertFalse(self.cache.exists())
        self.assertEqual(self.select(*actions, "100")["run_access"], "automatic")
        self.select(*actions, "200")
        self.select("--source", "repo")
        self.git("commit", "--allow-empty", "-qm", "local commit with no build")
        self.env["ATT_TEST_ACTIONS"] = "offline"
        restored = self.select()
        self.assertEqual((restored["channel"], restored["run_id"]), ("cache", 100))
        self.assertEqual(self.common.read_bytes(), b"run 100\n")

    def test_pre_upgrade_actions_records_require_revalidation(self):
        # The former schema could cache a PR. Hashes still protect local
        # edits, but old stamps and caches cannot authorize an implicit run.
        stamp = self.select("--source", "actions", "--repo", UPSTREAM, "--run-id", "200")
        stamp.pop("run_access", None)
        self.stamp.write_text(json.dumps(stamp), encoding="utf-8")
        self.assertEqual(self.select("--source", "actions")["run_id"], 100)
        record = self.cache / "record.json"
        saved = json.loads(record.read_bytes())
        self.env["ATT_TEST_ACTIONS"] = "offline"
        for access in (None, "explicit"):
            saved.pop("run_access", None)
            if access:
                saved["run_access"] = access
            record.write_text(json.dumps(saved), encoding="utf-8")
            self.assertEqual(self.select()["channel"], "repo")
            self.assertEqual(self.common.read_bytes(), b"tracked common\n")

    def check_transport_retry(self, mode, channel, attempts):
        # The fork lists a valid run, but its partial files must be isolated
        # from upstream. Both the ZIP and the old two-artifact format matter.
        self.env["ATT_TEST_ACTIONS"] = mode
        stamp = self.select("--repo", FORK)
        self.assertEqual([row[0] for row in self.downloads()], attempts)
        self.assertEqual((stamp["repository"], stamp["channel"]), (UPSTREAM, channel))
        self.assertEqual(self.common.read_bytes(), b"run 100\n")

    def test_auto_retries_a_partial_bundle_download(self):
        self.check_transport_retry("bundle", "actions", [FORK, UPSTREAM])

    def test_auto_retries_a_partial_legacy_pair(self):
        self.check_transport_retry("legacy", "actions-legacy", [FORK, FORK, UPSTREAM, UPSTREAM])

    def test_pinned_download_failure_and_corrupt_download_never_try_upstream(self):
        # A requested ID is repository-specific. A checksum error is fatal
        # even in auto mode and must leave the tracked DB intact.
        self.assertNotEqual(self.sync("--source", "actions", "--repo", FORK, "--run-id", "200").returncode, 0)
        self.env["ATT_TEST_ACTIONS"] = "corrupt"
        self.assertNotEqual(self.sync("--repo", FORK).returncode, 0)
        self.assertEqual([row[:2] for row in self.downloads()], [[FORK, "200"], [FORK, "100"]])
        self.assertEqual(self.common.read_bytes(), b"tracked common\n")
        self.assertFalse(self.stamp.exists())
        self.assertFalse(self.cache.exists())

    def verify_unpublished_bundle(self, event, run_id):
        # Run the workflow's complete switch cycle in a fresh clone. This
        # fixture intentionally distributes different files than Git tracks.
        # Simulate a missing Release without contacting GitHub or writing to
        # the real Actions summary inherited by a CI test process.
        self.env.update(GITHUB_ACTIONS="true", GITHUB_EVENT_NAME=event, GITHUB_REPOSITORY=UPSTREAM,
                        GITHUB_RUN_ID=run_id, GITHUB_STEP_SUMMARY=str(self.base / "summary"))
        args = ["verify_distribution.py", "--channels", "repo", "actions"]
        if event != "pull_request":
            args.append("--release-if-available")
        self.addCleanup(os.chdir, Path.cwd())
        os.chdir(self.repo)
        with patch.dict(os.environ, self.env, clear=True), patch.object(sys, "argv", args), patch.object(
            verify_distribution, "available_release", return_value=None
        ):
            verify_distribution.main()

    def test_unpublished_push_must_match_git(self):
        # The release probe can legitimately miss. A push must still fail.
        with self.assertRaisesRegex(AssertionError, "must match the tracked Git snapshot"):
            self.verify_unpublished_bundle("push", "101")

    def test_pr_preview_reports_drift_without_populating_last_good(self):
        # Only a pull_request preview may finish with a different snapshot.
        self.verify_unpublished_bundle("pull_request", "200")
        self.assertIn("found 2 differing paths", (self.base / "summary").read_text())
        self.assertFalse(self.cache.exists())
