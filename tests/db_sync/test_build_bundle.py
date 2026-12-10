"""Exercise the release protocol against actual SHA-1 and SHA-256 Git storage."""

import hashlib
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch
import zipfile


ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / ".contrib" / "db-sync"))
import build_bundle
import verify_distribution


FLAVOR_DB = b'<Ui><Script file="content.lua"/></Ui>\r\n'
LUA = b'-- sample\r\n'


class BuildBundleTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.work = Path(temporary.name).resolve()

    def create_source(self, object_format):
        repo = self.work / object_format
        repo.mkdir()
        env = dict(os.environ, GIT_AUTHOR_NAME="DB test", GIT_AUTHOR_EMAIL="db@example.invalid",
                   GIT_COMMITTER_NAME="DB test", GIT_COMMITTER_EMAIL="db@example.invalid",
                   GIT_AUTHOR_DATE="2020-12-20T12:00:00+00:00",
                   GIT_COMMITTER_DATE="2021-01-03T22:30:00-05:00")
        def git(*args):
            return subprocess.check_output(["git", *args], cwd=repo, env=env, text=True).strip()
        git("init", "-q", f"--object-format={object_format}")
        git("config", "core.autocrlf", "false")
        git("config", "commit.gpgsign", "false")
        (repo / ".gitattributes").write_bytes(b"*.lua text eol=crlf\n*.xml text eol=crlf\n")
        (repo / "AllTheThings.toc").write_text("db/[Game]/Database.xml\n", encoding="utf-8")
        for flavor in list(build_bundle.FLAVORS) + list(build_bundle.PREVIEWS):
            self.write_flavor(repo, flavor)
        git("add", ".")
        git("commit", "-qm", "source data")
        return repo, git("rev-parse", "HEAD")

    @staticmethod
    def write_flavor(tree, flavor):
        directory = tree / "db" / flavor
        directory.mkdir(parents=True)
        (directory / "Database.xml").write_bytes(FLAVOR_DB)
        (directory / "content.lua").write_bytes(LUA)

    def build(self, repo, sha, *, preview=False):
        output = repo / "outputs"
        result = repo / "github-output"
        args = ["build_bundle.py", "--repo", str(repo), "--commit", sha,
                "--output", str(output), "--github-output", str(result)]
        if preview:
            args.append("--allow-drift")
        def simulate_windows_parser(checkout):
            for flavor in build_bundle.FLAVORS:
                self.write_flavor(checkout, flavor)
        with patch.object(sys, "argv", args), patch.object(build_bundle, "parse_flavors", simulate_windows_parser):
            build_bundle.main()
        return output, dict(line.split("=", 1) for line in result.read_text().splitlines())

    def test_full_git_ids_bundle_and_receipt(self):
        for algorithm, width in (("sha1", 40), ("sha256", 64)):
            with self.subTest(algorithm=algorithm):
                repo, sha = self.create_source(algorithm)
                self.assertEqual(len(sha), width)
                output, fields = self.build(repo, sha)
                key = f"{algorithm}-{sha}"
                self.assertEqual(fields["key"], key)
                names = [f"db-{key}.{suffix}" for suffix in ("zip", "sha256")]
                self.assertEqual({p.name for p in output.iterdir()}, set(names))
                archive, manifest = (output / n for n in names)
                self.assertIn(f"{hashlib.sha256(LUA).hexdigest()}  Standard/content.lua\n", manifest.read_text())
                with zipfile.ZipFile(archive) as bundle:
                    self.assertEqual(bundle.read("Standard/content.lua"), LUA)
                hashes = [hashlib.sha256(path.read_bytes()).hexdigest() for path in (archive, manifest)]
                self.assertEqual(fields["proof"], f"db-proof-{key}-" + "-".join(hashes))

    def test_checkout_rejects_wrong_width_and_preview_has_no_proof(self):
        repo, sha = self.create_source("sha256")
        with self.assertRaises(SystemExit):
            self.build(repo, sha[:40])
        self.assertFalse((repo / "github-output").exists())
        _, fields = self.build(repo, sha, preview=True)
        self.assertEqual(fields, {"key": f"sha256-{sha}"})

    def test_discovery_prefers_complete_pair_in_source_commit_utc_week(self):
        repo, sha = self.create_source("sha256")
        weekly = "db-2021-W01"
        legacy = f"db-{sha}"
        for expected in (weekly, legacy, None):
            with self.subTest(expected=expected):
                def available(url):
                    return url.endswith(f"/{expected}/db-sha256-{sha}.zip") or (
                        url.endswith(f"/{expected}/db-sha256-{sha}.sha256")
                    ) or url.endswith(f"/{weekly}/db-sha256-{sha}.zip")
                with patch.object(verify_distribution, "has_asset", side_effect=available) as check:
                    actual = verify_distribution.available_release(repo, "sha256", sha)
                self.assertEqual(actual, expected)
                self.assertIn(f"/{weekly}/db-sha256-{sha}.zip", check.call_args_list[0].args[0])
