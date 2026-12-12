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


SOURCE = Path(__file__).resolve().parents[2]
# Each hook starts its own Python interpreter. Replace only urllib's HTTPS
# transport in that process; asset discovery, verification and DB swaps are real.
OFFLINE_TRANSPORT = '''\
import os
from pathlib import Path
from urllib.error import HTTPError
from urllib.parse import urlsplit
from urllib.request import HTTPSHandler, ProxyHandler, build_opener, install_opener
from urllib.response import addinfourl


class FixtureHTTPS(HTTPSHandler):
    def https_open(self, req):
        url = urlsplit(req.full_url)
        base = "/ATTWoWAddon/AllTheThings-DB/releases/download/"
        if url.hostname == "github.com" and url.path.startswith(base):
            asset = Path(os.environ["ATT_TEST_ASSETS"]) / url.path[len(base):]
            if asset.is_file():
                response = addinfourl(asset.open("rb"), {}, req.full_url, 200)
                response.msg = "OK"
                return response
        raise HTTPError(req.full_url, 404, "No fixture", {}, None)


install_opener(build_opener(ProxyHandler({}), FixtureHTTPS()))
'''


class InstalledHookTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.base = Path(temporary.name).resolve()
        self.repo = self.base / "fixture upstream"
        self.repo.mkdir()
        self.assets = self.base / "assets"
        transport = self.base / "offline python"
        transport.mkdir()
        (transport / "sitecustomize.py").write_text(OFFLINE_TRANSPORT, encoding="utf-8")
        gitconfig = self.base / "empty gitconfig"
        gitconfig.touch()
        self.env = dict(
            os.environ, GIT_CONFIG_NOSYSTEM="1", GIT_CONFIG_GLOBAL=str(gitconfig),
            GIT_AUTHOR_NAME="DB hook test", GIT_AUTHOR_EMAIL="test@example.invalid",
            GIT_COMMITTER_NAME="DB hook test", GIT_COMMITTER_EMAIL="test@example.invalid",
            PYTHONPATH=str(transport), PYTHONDONTWRITEBYTECODE="1", ATT_TEST_ASSETS=str(self.assets),
            GH_CONFIG_DIR=str(self.base / "empty gh config"), GH_TOKEN="", GITHUB_TOKEN="",
            # Also prevent gh/Git from accessing external hosts if a fixture is missing.
            HTTPS_PROXY="http://127.0.0.1:1", HTTP_PROXY="http://127.0.0.1:1", NO_PROXY="",
        )
        for name in ("ATT_DB_REPOSITORY", "ATT_DB_RELEASE_REPOSITORY"):
            self.env.pop(name, None)
        self.env["GIT_COMMITTER_DATE"] = "2021-01-04T00:30:00+08:00"
        self.git("init", "-q", "--object-format=sha1")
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
                        ignore=shutil.ignore_patterns("__pycache__"))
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
        return subprocess.check_output(
            ["git", *args], cwd=cwd or self.repo, env=self.env, text=True,
            stderr=subprocess.STDOUT,
        ).strip()

    def publish(self, sha, edition):
        tag = self.assets / "db-2020-W53"
        tag.mkdir(parents=True, exist_ok=True)
        # The two commits change edition.lua. The external version changes
        # common.lua, whose Git blob is shared, so Git permits switching.
        files = {"common.lua": f"generated from {sha}\n".encode(), "edition.lua": edition}
        prefix = f"db-sha1-{sha}"
        with zipfile.ZipFile(tag / (prefix + ".zip"), "w") as archive:
            for path, data in files.items():
                archive.writestr(path, data)
        manifest = "".join(f"{hashlib.sha256(data).hexdigest()}  {path}\n"
                           for path, data in files.items())
        (tag / (prefix + ".sha256")).write_bytes(manifest.encode())

    def install(self):
        client = self.repo / ".contrib/db-sync"
        command = ([sys.executable, str(client / "sync_db.py")] if os.name == "nt"
                   else [str(client / "sync-db.sh")])
        return subprocess.run(
            [*command, "--install-hook"], cwd=self.repo, env=self.env,
            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
        )

    def assert_installed_release(self, checkout, sha):
        self.assertEqual(self.git("rev-parse", "HEAD", cwd=checkout), sha)
        stamp = checkout / self.git("rev-parse", "--git-path", "att-db-sync.json", cwd=checkout)
        self.assertTrue(stamp.is_file(), f"No per-worktree stamp after checkout of {sha}")
        data = json.loads(stamp.read_text(encoding="utf-8"))
        self.assertEqual((data["commit"], data["channel"], data["release_tag"]),
                         (sha, "release", "db-2020-W53"))
        self.assertEqual((checkout / "db/common.lua").read_bytes(), f"generated from {sha}\n".encode())
        hashes = {p.name: hashlib.sha256(p.read_bytes()).hexdigest() for p in (checkout / "db").iterdir()}
        self.assertEqual(hashes, data["files"])
        return stamp.resolve()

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
