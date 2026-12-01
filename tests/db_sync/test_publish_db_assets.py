import importlib.util
import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch


SCRIPT = Path(__file__).resolve().parents[2] / ".github/scripts/publish_db_assets.py"
spec = importlib.util.spec_from_file_location("publish_db_assets", SCRIPT)
publisher = importlib.util.module_from_spec(spec)
spec.loader.exec_module(publisher)
SHA = "a" * 40
ANCHOR = "b" * 40
PRIMARY = "db-artifacts"
# Commit's UTC date is 2027-01-01, which is in ISO week 53 of 2026.
WEEK = "db-artifacts-2026-W53"
SHARD = WEEK + "-a"
ZIP = f"db-sha1-{SHA}.zip"
SUM = f"db-sha1-{SHA}.sha256"


class GitHubCLI:
    """Stateful release/tag endpoints. Successful downloads write actual bytes."""

    def __init__(self):
        self.tags = {}
        self.releases = {}
        self.uploads = []
        self.creates = []
        self.simulate_competing_create = False

    def add_release(self, tag, count=0):
        self.tags[tag] = ANCHOR
        self.releases[tag] = {f"old-{i}": b"old" for i in range(count)}

    def __call__(self, command, **kwargs):
        args = command[1:]

        def reply(body=None, status=200):
            error = f"gh: Error (HTTP {status})".encode() if status >= 400 else b""
            return subprocess.CompletedProcess(command, bool(error), json.dumps(body).encode(), error)

        if args[:2] == ["release", "create"]:
            tag = args[2]
            self.creates.append(args)
            self.add_release(tag)
            return reply(status=422 if self.simulate_competing_create else 201)
        if args[:2] == ["release", "upload"]:
            tag, path = args[2], Path(args[3])
            if path.name in self.releases[tag] or "--clobber" in args:
                raise AssertionError("attempted to overwrite an asset")
            self.uploads.append((tag, path.name))
            self.releases[tag][path.name] = path.read_bytes()
            return reply()
        route = next(arg for arg in args if arg.startswith("repos/test/att/"))[len("repos/test/att/"):]
        if route.startswith("git/commits/"):
            return reply({"committer": {"date": "2026-12-31T23:00:00-03:00"}})
        if route.startswith("git/ref/tags/"):
            target = self.tags.get(route.split("/")[-1])
            return reply({"object": {"sha": target, "type": "commit"}}) if target else reply(status=404)
        if route == "git/refs":
            target = next(a[4:] for a in args if a.startswith("sha="))
            tag = next(a.split("/")[-1] for a in args if a.startswith("ref="))
            if target != ANCHOR:
                raise AssertionError("bucket created at the wrong commit")
            self.tags[tag] = target
            return reply(status=422 if self.simulate_competing_create else 201)
        if route.startswith("releases/tags/"):
            tag = route.split("/")[-1]
            if tag not in self.releases:
                return reply(status=404)
            return reply({"tag_name": tag, "prerelease": True, "draft": False, "id": tag})
        if route.startswith("releases/assets/"):
            tag, name = route.split("/")[-1].split(":")
            kwargs["stdout"].write(self.releases[tag][name])
            return reply()
        if route.startswith("releases/") and "/assets?" in route:
            self.assert_pagination(args)
            tag = route.split("/")[1]
            assets = [{"name": n, "id": f"{tag}:{n}"} for n in self.releases[tag]]
            return reply([assets[i:i + 100] for i in range(0, len(assets), 100)])
        raise AssertionError(f"Unexpected gh invocation: {args}")

    @staticmethod
    def assert_pagination(args):
        if "--paginate" not in args or "--slurp" not in args:
            raise AssertionError("asset list did not include all pages")


class PublishDBAssetsTest(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.addCleanup(os.chdir, os.getcwd())
        os.chdir(directory.name)
        Path("assets").mkdir()
        for name in (ZIP, SUM):
            (Path("assets") / name).write_bytes(name.encode())
        self.gh = GitHubCLI()
        self.gh.add_release(PRIMARY)
        env = dict(SOURCE_SHA=SHA, GITHUB_REPOSITORY="test/att", RUNNER_TEMP=directory.name)
        for context in [patch.dict(os.environ, env), patch.object(subprocess, "run", self.gh)]:
            context.start()
            self.addCleanup(context.stop)

    def test_primary_and_identical_rerun(self):
        publisher.publish()
        publisher.publish()
        self.assertEqual(self.gh.uploads, [(PRIMARY, ZIP), (PRIMARY, SUM)])
        self.assertFalse(self.gh.creates)

    def test_weekly_rollover_recovers_competing_create(self):
        self.gh.add_release(PRIMARY, 990)
        self.gh.simulate_competing_create = True
        publisher.publish()
        self.assertEqual(self.gh.uploads, [(WEEK, ZIP), (WEEK, SUM)])
        for flag in ("--verify-tag", "--prerelease", "--latest=false"):
            self.assertIn(flag, self.gh.creates[0])
        self.assertEqual(self.gh.tags[WEEK], ANCHOR)

    def test_weekly_rollover_into_prefix_bucket(self):
        self.gh.add_release(PRIMARY, 990)
        self.gh.add_release(WEEK, 990)
        publisher.publish()
        self.assertEqual(self.gh.uploads, [(SHARD, ZIP), (SHARD, SUM)])

    def test_existing_partial_stays_in_its_bucket(self):
        self.gh.add_release(WEEK, 998)
        self.gh.releases[WEEK][SUM] = SUM.encode()
        publisher.publish()
        self.assertEqual(self.gh.uploads, [(WEEK, ZIP)])

    def test_existing_peer_mismatch_prevents_upload(self):
        self.gh.releases[PRIMARY][SUM] = b"different"
        with self.assertRaisesRegex(ValueError, "differs"):
            publisher.publish()
        self.assertFalse(self.gh.uploads)

    def test_full_bucket_and_split_pair_cannot_be_repaired_destructively(self):
        self.gh.add_release(PRIMARY, 999)
        self.gh.releases[PRIMARY][ZIP] = ZIP.encode()
        with self.assertRaisesRegex(ValueError, "without splitting"):
            publisher.publish()
        self.gh.add_release(WEEK)
        self.gh.releases[WEEK][SUM] = SUM.encode()
        with self.assertRaisesRegex(ValueError, "Conflicting locations"):
            publisher.publish()
        self.assertFalse(self.gh.creates)
        self.assertFalse(self.gh.uploads)
