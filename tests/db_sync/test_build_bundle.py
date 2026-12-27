"""Exercise the release protocol against actual SHA-1 and SHA-256 Git storage."""

import hashlib
import io
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
from urllib.parse import parse_qs, urlsplit
from unittest.mock import patch
import zipfile


ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / ".contrib" / "db-sync"))
import build_bundle
import verify_distribution


FLAVOR_DB = b'<Ui><Script file="content.lua"/></Ui>\r\n'
LUA = b'-- sample\r\n'
NAMES = b'_.Names = {[133900]="Wanderer"}\r\n'
SHORTCUTS = Path(".contrib/.db/shared/functions/Shortcuts.lua")
CLOCK_LINE = b'local currentDate = os.date("*t");'
SCHEDULE = (b'\t\tif data.eventSchedule then\r\n'
            b'\t\t\tlocal schedule = "{";\r\n'
            b'\t\t\t' + CLOCK_LINE + b'\r\n')
# An unrelated use of the same expression and an explicitly dated conversion
# must keep their original semantics.
SHORTCUT_CONTENT = (b'\xef\xbb\xbf' + CLOCK_LINE + b'\r\n' + SCHEDULE
                    + b'\t\t\tlocal weekday = os.date("*t", timestamp).wday;\r\n\t\tend\r\n')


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
    def write_flavor(tree, flavor, xml=FLAVOR_DB, lua_eol=b"\r\n"):
        directory = tree / "db" / flavor
        directory.mkdir(parents=True)
        (directory / "Database.xml").write_bytes(xml)
        (directory / "content.lua").write_bytes(LUA.replace(b"\r\n", lua_eol))
        (directory / "NameDB.lua").write_bytes(NAMES.replace(b"\r\n", lua_eol))

    def build(self, repo, sha, *, preview=False, drift=False, xml=FLAVOR_DB, lua_eol=b"\r\n"):
        output = repo / "outputs"
        result = repo / "github-output"
        args = ["build_bundle.py", "--repo", str(repo), "--commit", sha,
                "--output", str(output), "--github-output", str(result)]
        if preview:
            args.append("--allow-drift")
        def simulate_windows_parser(checkout, source_repo, source_commit):
            self.assertEqual((source_repo, source_commit), (repo, sha))
            for flavor in build_bundle.FLAVORS:
                self.write_flavor(checkout, flavor, xml, lua_eol)
            if drift:
                (checkout / "db/Mists/NameDB.lua").write_bytes(NAMES.replace(b"Wanderer", b"Changed"))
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
                self.assertEqual(fields["manifest"], f"db-{key}.sha256")
                names = [f"db-{key}.{suffix}" for suffix in ("zip", "sha256")]
                self.assertEqual({p.name for p in output.iterdir()}, set(names))
                archive, manifest = (output / n for n in names)
                self.assertIn(f"{hashlib.sha256(LUA).hexdigest()}  Standard/content.lua\n".encode(),
                                manifest.read_bytes())
                with zipfile.ZipFile(archive) as bundle:
                    self.assertEqual(bundle.read("Standard/content.lua"), LUA)
                    self.assertEqual(bundle.read("Standard/Database.xml"), FLAVOR_DB)
                hashes = [hashlib.sha256(path.read_bytes()).hexdigest() for path in (archive, manifest)]
                self.assertEqual(fields["proof"], f"db-proof-{key}-sha256-" + "-".join(hashes))

    def test_historical_lua_converts_literal_lf_to_checkout_crlf(self):
        # Older Parser builds could mix LF into a CRLF checkout.
        repo, older = self.create_source("sha1")
        output, fields = self.build(repo, older, lua_eol=b"\n")
        with zipfile.ZipFile(output / f"db-{fields['key']}.zip") as bundle:
            self.assertEqual(bundle.read("Standard/content.lua"), LUA)

    def test_current_lua_keeps_lf_and_rejects_a_mismatched_parser(self):
        # The new writer emits LF everywhere. A CRLF regression must stop upload.
        repo, _ = self.create_source("sha1")
        (repo / ".gitattributes").write_bytes(b"*.lua text eol=lf\n*.xml text eol=lf\n")
        current = self.commit_at(repo, "2026-12-19T00:00:00Z", "export Lua with LF")
        xml = FLAVOR_DB.replace(b"\r\n", b"\n")
        with self.assertRaisesRegex(ValueError, "generated DB differs"):
            self.build(repo, current, xml=xml)
        self.assertFalse((repo / "github-output").exists())
        output, fields = self.build(repo, current, xml=xml, lua_eol=b"\n")
        with zipfile.ZipFile(output / f"db-{fields['key']}.zip") as bundle:
            for flavor in (*build_bundle.FLAVORS, *build_bundle.PREVIEWS):
                self.assertEqual(bundle.read(f"{flavor}/content.lua"), LUA.replace(b"\r\n", b"\n"))

    def test_current_xml_keeps_lf_and_rejects_a_mismatched_parser(self):
        repo, _ = self.create_source("sha1")
        (repo / ".gitattributes").write_bytes(b"*.lua text eol=crlf\n*.xml text eol=lf\n")
        sha = self.commit_at(repo, "2026-12-16T00:00:00Z", "export XML with LF")
        with self.assertRaisesRegex(ValueError, "generated DB differs"):
            self.build(repo, sha)
        self.assertFalse((repo / "github-output").exists())
        xml = FLAVOR_DB.replace(b"\r\n", b"\n")
        output, fields = self.build(repo, sha, xml=xml)
        with zipfile.ZipFile(output / f"db-{fields['key']}.zip") as bundle:
            for flavor in (*build_bundle.FLAVORS, *build_bundle.PREVIEWS):
                self.assertEqual(bundle.read(f"{flavor}/Database.xml"), xml)
                self.assertEqual(bundle.read(f"{flavor}/content.lua"), LUA)

    def test_checkout_rejects_wrong_width_and_preview_has_no_proof(self):
        repo, sha = self.create_source("sha256")
        with self.assertRaises(SystemExit):
            self.build(repo, sha[:40])
        self.assertFalse((repo / "github-output").exists())
        _, fields = self.build(repo, sha, preview=True)
        self.assertEqual(fields, {"key": f"sha256-{sha}", "manifest": f"db-sha256-{sha}.sha256"})

    def commit_at(self, repo, day, message):
        env = dict(os.environ, GIT_AUTHOR_NAME="Fixture", GIT_AUTHOR_EMAIL="db@example.invalid",
                    GIT_COMMITTER_NAME="Fixture", GIT_COMMITTER_EMAIL="db@example.invalid",
                    GIT_AUTHOR_DATE="2024-01-01T12:00:00Z", GIT_COMMITTER_DATE=day)
        subprocess.run(["git", "add", "."], cwd=repo, env=env, check=True)
        subprocess.run(["git", "commit", "-qm", message], cwd=repo, env=env, check=True)
        return subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=repo, text=True).strip()

    def test_full_history_uses_per_flavor_snapshot_at_target_not_head(self):
        repo, initial = self.create_source("sha1")
        standard = repo / "db/Standard/NameDB.lua"
        standard.write_bytes(NAMES + b"-- standard change\r\n")
        updated = self.commit_at(repo, "2026-12-01T10:18:06-06:00", "update Standard only")
        (repo / "notes").write_text("metadata only", encoding="utf-8")
        target = self.commit_at(repo, "2026-12-10T12:00:00Z", "change docs")
        standard.write_bytes(NAMES + b"-- later rebuild\r\n")
        self.commit_at(repo, "2026-12-17T12:00:00Z", "later build")
        def timestamp(sha):
            return int(subprocess.check_output(["git", "show", "-s", "--format=%ct", sha], cwd=repo))
        with patch("urllib.request.urlopen", side_effect=AssertionError("unexpected network access")):
            self.assertEqual(build_bundle.calendar_epoch(repo, target, "Standard"), timestamp(updated))
            self.assertEqual(build_bundle.calendar_epoch(repo, target, "Mists"), timestamp(initial))

    def test_shallow_history_requests_the_path_at_the_exact_source(self):
        repo, _ = self.create_source("sha1")
        (repo / "notes").write_text("metadata only", encoding="utf-8")
        target = self.commit_at(repo, "2026-12-10T12:00:00Z", "shallow boundary")
        shallow = self.work / "shallow"
        subprocess.run(["git", "clone", "-q", "--depth", "1", repo.as_uri(), str(shallow)], check=True)
        self.assertEqual(subprocess.check_output(["git", "rev-parse", "--is-shallow-repository"],
                                                cwd=shallow, text=True).strip(), "true")
        def respond(request, **unused):
            url = urlsplit(request.full_url)
            self.assertEqual((url.hostname, url.path), ("api.github.com", "/repos/example/ATT/commits"))
            self.assertEqual(parse_qs(url.query),
                            {"sha": [target], "path": ["db/Mists/NameDB.lua"], "per_page": ["1"]})
            return io.BytesIO(json.dumps([{"commit": {"committer": {"date": "2020-01-01T01:00:00+01:00"}}}]).encode())
        with patch.dict(os.environ, GITHUB_REPOSITORY="example/ATT"), patch(
            "urllib.request.urlopen", side_effect=respond
        ) as request:
            self.assertEqual(build_bundle.calendar_epoch(shallow, target, "Mists"), 1577836800)
            self.assertEqual(request.call_count, 1)
        # An empty history result must fail so a shallow boundary can never
        # silently stand in for the commit that generated the tracked schedule.
        with patch.dict(os.environ, GITHUB_REPOSITORY="example/ATT"), patch(
            "urllib.request.urlopen", return_value=io.BytesIO(b"[]")
        ):
            with self.assertRaises((RuntimeError, ValueError)):
                build_bundle.calendar_epoch(shallow, target, "Mists")

    def test_only_event_clock_is_pinned_in_scratch_tree_for_each_flavor(self):
        repo, _ = self.create_source("sha1")
        original = repo / SHORTCUTS
        original.parent.mkdir(parents=True)
        original.write_bytes(SHORTCUT_CONTENT)
        # Preserve the exact CRLF/BOM bytes through Git checkout on all systems.
        with (repo / ".gitattributes").open("ab") as attributes:
            attributes.write(b"Shortcuts.lua -text\n")
        target = self.commit_at(repo, "2026-12-10T12:00:00Z", "add calendar helper")
        scratch = self.work / "scratch"
        scratch.mkdir()
        checkout = build_bundle.checkout(repo, target, scratch)
        clocks = {flavor: 1796100000 + 86400*i for i, flavor in enumerate(build_bundle.FLAVORS)}
        observed = []
        def epoch(source_repo, commit, flavor):
            self.assertEqual((source_repo, commit), (repo, target))
            return clocks[flavor]
        def parser(command, **kwargs):
            flavor = next(k for k, config in build_bundle.FLAVORS.items()
                        if command[-1].split("../.db/")[-1] == config)
            observed.append(flavor)
            self.assertEqual(kwargs["env"]["TZ"], "CST6CDT")
            dated = f'local currentDate = os.date("*t", {clocks[flavor]});'.encode()
            expected = SHORTCUT_CONTENT.replace(SCHEDULE, SCHEDULE.replace(CLOCK_LINE, dated))
            self.assertEqual((checkout / SHORTCUTS).read_bytes(), expected)
            self.assertEqual(original.read_bytes(), SHORTCUT_CONTENT)
            return subprocess.CompletedProcess(command, 0)
        with patch.object(build_bundle, "calendar_epoch", side_effect=epoch), patch(
            "subprocess.run", side_effect=parser
        ):
            build_bundle.parse_flavors(checkout, repo, target)
        self.assertCountEqual(observed, build_bundle.FLAVORS)
        self.assertEqual(original.read_bytes(), SHORTCUT_CONTENT)

    def test_semantic_namedb_change_remains_a_failed_release(self):
        repo, sha = self.create_source("sha1")
        with self.assertRaisesRegex(ValueError, "generated DB differs"):
            self.build(repo, sha, drift=True)
        self.assertFalse((repo / "github-output").exists())
        self.assertEqual(list((repo / "outputs").iterdir()), [])
        self.assertEqual((repo / "db/Mists/NameDB.lua").read_bytes(), NAMES)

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
