## @package test_nuget_binaries
# @brief Check package discovery, deployment paths and PR updates offline.
#
# Run from the repository root with Python 3.10 or later and Git.
# @code{.sh}
# python3 -m unittest discover -s .github/scripts -p test_nuget_binaries.py -v -b
# @endcode
#
# The inventory and deployment tests read the real project files and Git
# index. The remaining checks use simulated GitHub responses and in-memory
# ZIPs. No token, package restore or Windows build is needed.
#
# A valid run should propose exactly the changed files on the tested PR.
# Edited PRs, stale builds and invalid artifacts must never produce a write.
# Windows CI builds all contributor tools and runs tests for selected tools.

import base64
import copy
import hashlib
import io
import stat
import subprocess
import unittest
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path
from unittest.mock import patch

import nuget_binaries as binaries

## @brief Fictional repository used to check that the PR and build share an origin.
REPO = "test/AllTheThings"
## @brief Example branch with the required Dependabot NuGet prefix.
BRANCH = "dependabot/nuget/contrib/tools-12345"
## @brief Arbitrary 40-character ID shared by the build and the PR head.
HEAD = "a" * 40
## @brief Successful Build Tools run associated with a single PR.
#
# Run 50 and PR 7 are arbitrary IDs shared with fake_api(). The actor,
# workflow path and branch prefix must match the real eligibility checks.
RUN = {
    "event": "pull_request", "conclusion": "success", "id": 50, "run_attempt": 1,
    "actor": {"login": binaries.BOT}, "path": ".github/workflows/BuildTools.yml",
    "head_repository": {"full_name": REPO}, "head_branch": BRANCH, "head_sha": HEAD,
    "pull_requests": [{"number": 7}],
}
## @brief Mock open PR whose head matches the tested commit.
PR = {
    "state": "open", "user": {"login": binaries.BOT}, "commits": 1, "changed_files": 1,
    "base": {"repo": {"full_name": REPO}, "ref": "master", "sha": "b" * 40},
    "head": {"repo": {"full_name": REPO}, "ref": BRANCH, "sha": HEAD},
}
## @brief Example upgrade using the exact line format required by check_update().
#
# The versions are test data. They need only increase within one major
# version and do not need to follow the repository's current pins.
BUMP = """@@ -1 +1 @@
-    <PackageVersion Include="System.Text.Json" Version="[10.0.15]" />
+    <PackageVersion Include="System.Text.Json" Version="[10.0.16]" />"""
## @brief Single-parent commit carrying the example patch and a mock root tree ID.
COMMIT = {
    "parents": [{"sha": PR["base"]["sha"]}], "commit": {"tree": {"sha": "root"}},
    "files": [{"filename": binaries.MANIFEST, "status": "modified", "changes": 2, "patch": BUMP}],
}


## @brief Create an in-memory artifact with matching GitHub metadata.
# @param entries Pairs of ZIP member names or ZipInfo objects and their contents.
# @return The metadata dictionary and the exact ZIP bytes used for its digest.
def artifact(entries):
    output = io.BytesIO()
    with zipfile.ZipFile(output, "w") as archive:
        for name, data in entries:
            archive.writestr(name, data)
    data = output.getvalue()
    return {
        "expired": False, "id": 1, "size_in_bytes": len(data),
        "digest": "sha256:" + hashlib.sha256(data).hexdigest(),
    }, data


## @brief Compute the ID Git would assign to a fixture without writing a Git object.
# @param content Raw file bytes.
# @return Hexadecimal Git blob ID for the simulated tree.
def git_blob(content):
    return hashlib.sha1(b"blob %d\0" % len(content) + content, usedforsecurity=False).hexdigest()


## @brief Verify package discovery, artifact selection, and PR write safeguards.
class NuGetTests(unittest.TestCase):
    ## @brief Check that every deployment path is tracked and has a single source.
    def test_release_map_targets_existing_deployments_once(self):
        # CI checks out just the sources. The Git index also lists excluded binaries.
        root = Path(__file__).resolve().parents[2]
        paths = [path for files in binaries.release_files().values() for path in files.values()]
        self.assertEqual(len(paths), len(set(paths)))
        tracked = subprocess.check_output(
            ["git", "ls-files", "-z", "--", binaries.TOOLS, binaries.HARVESTERS], cwd=root
        ).decode().split("\0")
        self.assertEqual(set(paths) - set(tracked), set())

    ## @brief Match central pins to the restore inventory and tool references.
    #
    # When this fails, compare Directory.Packages.props, ToolPackages.csproj
    # and the consuming projects, including conditional references in Shared.
    # Only the central manifest should specify package versions.
    def test_inventory_exposes_every_tool_dependency(self):
        root = Path(__file__).resolve().parents[2] / ".contrib"
        central = ET.parse(root / "Directory.Packages.props")
        pins = {p.attrib["Include"] for p in central.iter("PackageVersion")}
        self.assertEqual(central.findtext(".//ManagePackageVersionsCentrally"), "true")
        for line in (root / "Directory.Packages.props").read_text().splitlines():
            if "<PackageVersion " in line:
                self.assertIsNotNone(binaries.VERSION_LINE.fullmatch(line.strip()))
        inventory = ET.parse(root / "ToolPackages.csproj")
        self.assertEqual(pins, {p.attrib["Include"] for p in inventory.iter("PackageReference")})
        projects = list((root / "src/Shared").glob("*.props"))
        for folder in ("src", ".source"):
            projects.extend((root / folder).glob("*/*.csproj"))
        references = [p for path in projects for p in ET.parse(path).iter("PackageReference")]
        self.assertEqual(pins, {p.attrib["Include"] for p in references})
        self.assertTrue(all("Version" not in p.attrib for p in references))

    ## @brief Ship the shared CSV files and the .NET Framework dependencies once.
    def test_parser_supplies_csv_files_for_both_tools(self):
        groups = binaries.release_files()
        shared = ("CsvHelper.dll", "Microsoft.Bcl.AsyncInterfaces.dll")
        expected = (
            *shared, "CsvHelper.xml", "Microsoft.Bcl.AsyncInterfaces.xml",
            "System.Buffers.dll", "System.Memory.dll", "System.Numerics.Vectors.dll",
            "System.Runtime.CompilerServices.Unsafe.dll",
            "System.Threading.Tasks.Extensions.dll",
        )
        parser = groups["parser-MiniJson"]
        for name in expected:
            with self.subTest(name=name):
                self.assertEqual(parser.get(name), f"{binaries.TOOLS}/{name}")
        binaries.check_dependencies(
            [f"CSVCleaner/{name}" for name in shared], groups["tools-SystemTextJson"]
        )

    ## @brief Reject unrelated or untrusted workflow events before any API call.
    def test_skips_non_dependabot_or_untrusted_runs(self):
        for change in [
            {"event": "push"}, {"actor": {"login": "contributor"}}, {"conclusion": "failure"},
            {"head_repository": {"full_name": "fork/repo"}}, {"path": "other.yml"},
            {"head_branch": "master"}, {"head_branch": "dependabot/github_actions/action-2"},
            {"pull_requests": []}, {"pull_requests": [{"number": 1}, {"number": 2}]},
        ]:
            with self.subTest(change=change), patch.object(binaries, "api") as api:
                binaries.update(REPO, RUN | change)
                api.assert_not_called()

    ## @brief Stop after reading the PR if its live state no longer qualifies.
    def test_skips_stale_or_edited_prs(self):
        for change in [
            {"user": {"login": "someone"}}, {"commits": 2}, {"changed_files": 2},
            {"state": "closed"}, {"base": PR["base"] | {"ref": "other"}},
            {"head": PR["head"] | {"sha": "c" * 40}},
            {"head": PR["head"] | {"ref": "master"}},
            {"head": PR["head"] | {"repo": {"full_name": "fork/repo"}}},
        ]:
            with self.subTest(change=change), patch.object(binaries, "api", return_value=PR | change) as api:
                binaries.update(REPO, RUN)
                api.assert_called_once_with(f"repos/{REPO}/pulls/7")

    ## @brief Accept individual and grouped upgrades while rejecting unrelated edits.
    def test_only_manifest_version_increases_are_eligible(self):
        binaries.check_update(COMMIT)
        grouped = BUMP + (
            '\n-    <PackageVersion Include="NLua" Version="[1.7.8]" />'
            '\n+    <PackageVersion Include="NLua" Version="[1.7.9]" />'
        )
        binaries.check_update(COMMIT | {"files": [COMMIT["files"][0] | {"patch": grouped, "changes": 4}]})
        for change in [
            {"filename": ".github/workflows/BuildTools.yml"}, {"status": "added"}, {"changes": 3},
            {"patch": BUMP.replace("10.0.16", "11.0.0")}, {"patch": BUMP.replace("10.0.16", "10.0.14")},
            {"patch": BUMP.replace("10.0.16", "10.0.*")}, {"patch": BUMP + "\n+  <Target />"},
            {"patch": BUMP.replace("System.Text.Json", "Another", 1)},
        ]:
            with self.subTest(change=change), self.assertRaises(ValueError):
                binaries.check_update(COMMIT | {"files": [COMMIT["files"][0] | change]})

    ## @brief Allow data edits and reject tool changes or incomplete comparisons.
    def test_data_only_base_changes_are_safe(self):
        data = {"filename": ".contrib/.db/standard/quests.lua"}
        with patch.object(binaries, "api") as api:
            binaries.check_base(REPO, HEAD, HEAD)
            api.assert_not_called()
            api.return_value = {"status": "ahead", "files": [data]}
            binaries.check_base(REPO, "before", "after")
            api.assert_called_once_with(f"repos/{REPO}/compare/before...after?per_page=1")
            for files in [
                [{"filename": binaries.MANIFEST}], [{"filename": ".contrib/src/Parser/Program.cs"}],
                [data | {"previous_filename": ".contrib/.source/Database/Database.csproj"}],
                [{"filename": ".contrib/.tools/NLua.dll"}], [data] * 300,
            ]:
                api.return_value = {"status": "ahead", "files": files}
                with self.assertRaises(ValueError):
                    binaries.check_base(REPO, "before", "after")

    ## @brief Invalidate builds if shared settings or any deployed file changes.
    def test_base_protects_build_settings_and_all_release_files(self):
        paths = {
            "Directory.Build.props", "Directory.Build.targets", "Directory.Build.rsp",
            "Directory.Packages.props", "NuGet.Config", "nuget.config", "global.json",
            ".gitattributes", ".editorconfig", ".globalconfig",
            ".github/workflows/BuildTools.yml",
            ".github/scripts/Check-MiniJsonNotice.ps1",
        }
        for files in binaries.release_files().values():
            paths.update(files.values())
        with patch.object(binaries, "api") as api:
            for path in sorted(paths):
                for change in (
                    {"filename": path},
                    {"filename": "moved.txt", "previous_filename": path},
                ):
                    api.return_value = {"status": "ahead", "files": [change]}
                    with self.subTest(change=change), self.assertRaises(ValueError):
                        binaries.check_base(REPO, "before", "after")

    ## @brief An unchanged artifact still needs a valid build against the live base.
    def test_unchanged_outputs_reject_stale_base(self):
        latest = PR | {"base": PR["base"] | {"sha": "after"}}
        comparison = {
            "status": "ahead",
            "files": [{"filename": ".contrib/src/Parser/Program.cs"}],
        }
        with (
            patch.object(binaries, "current_pr", side_effect=[PR, latest]),
            patch.object(binaries, "api", side_effect=[COMMIT, comparison]) as api,
            patch.object(binaries, "tracked_files"),
            patch.object(binaries, "collect_changes", return_value=[]),
            self.assertRaisesRegex(ValueError, r"Parser/Program\.cs"),
        ):
            binaries.update(REPO, RUN)
        parent = COMMIT["parents"][0]["sha"]
        api.assert_called_with(f"repos/{REPO}/compare/{parent}...after?per_page=1")

    ## @brief Distinguish copies of shared libraries from new runtime dependencies.
    def test_new_runtime_files_require_explicit_review(self):
        groups = binaries.release_files()
        # Database shares NLua with Parser. AssetDB Builder ships from the
        # SystemTextJson job, so its MiniJson-only files must be ignored.
        binaries.check_dependencies(["Database/NLua.dll", "AssetDB_Builder/Optional.dll"], groups["tools-MiniJson"])
        for group, file in [
            ("parser-MiniJson", "New.dll"), ("tools-MiniJson", "Database/new.so"),
            ("tools-SystemTextJson", "ATT_Sync_Tool/runtimes/win-x64/new.dll"),
        ]:
            with self.subTest(file=file), self.assertRaises(ValueError):
                binaries.check_dependencies([file], groups[group])

    ## @brief A shared library must ship beside the executable that needs it.
    def test_runtime_dependencies_are_scoped_to_the_deployment_directory(self):
        files = binaries.release_files()["tools-MiniJson"]
        # Database and Parser share .tools. Neither Harvester directory does.
        binaries.check_dependencies(["Database/NLua.dll"], files)
        # The MZ prefix satisfies the binary signature check without real executables.
        entries = [(path, b"MZfixture") for path in files]
        for name in (
            "Blizzard_API_Harvester/NLua.dll",
            "Item_DB_Compare_Tool/NLua.dll",
            "Item_DB_Compare_Tool/Classic Item Detector.exe",
            "Database/runtimes/NLua.dll",
        ):
            metadata, data = artifact(entries + [(name, b"MZdependency")])
            with (
                self.subTest(name=name),
                patch.object(binaries, "api", return_value=data),
                self.assertRaisesRegex(ValueError, "new runtime dependency"),
            ):
                list(binaries.read_artifact(REPO, metadata, files))

    ## @brief Normalize CRLF in configuration files while preserving binary bytes.
    def test_commit_normalizes_windows_text_only(self):
        mapping = {"Parser.exe": "Parser.exe", "Parser.exe.config": "Parser.exe.config"}
        metadata, data = artifact([("Parser.exe", b"MZ\r\n"), ("Parser.exe.config", b"<configuration />\r\n")])
        with patch.object(binaries, "api", return_value=data):
            self.assertEqual(dict(binaries.read_artifact(REPO, metadata, mapping)), {
                "Parser.exe": b"MZ\r\n", "Parser.exe.config": b"<configuration />\n",
            })

    ## @brief Check artifact integrity and reject missing or symlinked release files.
    def test_only_selected_artifact_members_are_read(self):
        shortcut = zipfile.ZipInfo("Parser.exe")
        shortcut.external_attr = (stat.S_IFLNK | 0o777) << 16
        metadata, data = artifact([(shortcut, b"MZfake")])
        mapping = {"Parser.exe": "fixed/Parser.exe"}
        with patch.object(binaries, "api", return_value=data), self.assertRaises(ValueError):
            list(binaries.read_artifact(REPO, metadata, mapping))
        metadata, data = artifact([("Parser.exe", b"MZtest"), ("../untrusted", b"ignored")])
        with patch.object(binaries, "api", return_value=data):
            self.assertEqual(list(binaries.read_artifact(REPO, metadata, mapping)), [("fixed/Parser.exe", b"MZtest")])
            for change in [{"digest": "bad"}, {"expired": True}, {"size_in_bytes": binaries.MAX_BYTES + 1}]:
                with self.assertRaises(ValueError):
                    list(binaries.read_artifact(REPO, metadata | change, mapping))
            with self.assertRaises(KeyError):
                list(binaries.read_artifact(REPO, metadata, {"missing.exe": "fixed/Parser.exe"}))

    ## @brief Verify the commit payload, unchanged rebuilds, and partial reruns.
    #
    # Only Parser.exe differs in the first run. After applying that change
    # to the simulated tree, an identical rebuild must leave the PR alone.
    # A second attempt with no new uploads must fail before any write.
    def test_full_run_publishes_only_changed_default_files(self):
        # Use the real deployment map to build mock Git trees and ZIP downloads.
        trees = {
            "root": {}, ".contrib": {}, binaries.TOOLS: {},
            binaries.HARVESTERS: {}, binaries.HARVESTERS + "/DBs": {},
        }
        for directory in list(trees)[1:]:
            parent, _, name = directory.rpartition("/")
            trees[parent or "root"][name] = {"path": name, "sha": directory, "type": "tree", "mode": "040000"}
        artifacts, downloads, writes = [], {}, []
        # MZ satisfies the Windows signature check. The rest is arbitrary
        # data that distinguishes old and new bytes. Nothing is executed.
        unchanged = b"MZprevious"
        old_hash = git_blob(unchanged)
        for index, (group, files) in enumerate(binaries.release_files().items()):
            entries = []
            for source, path in files.items():
                folder, _, name = path.rpartition("/")
                self.assertNotIn(name, trees[folder])
                trees[folder][name] = {"path": name, "sha": old_hash, "type": "blob", "mode": "100644"}
                entries.append((source, b"MZnew" if source == "Parser.exe" else unchanged))
            metadata, downloads[index] = artifact(entries)
            artifacts.append(metadata | {"name": f"nuget-{group}-1", "id": index})

        ## @brief Serve the simulated build and record proposed commits for inspection.
        # @param endpoint REST path or `graphql` used by the writer.
        # @param payload Request body containing the proposed commit, or None for reads.
        # @param binary Set to True for a ZIP download.
        # @return Mock API response or raw ZIP bytes for the requested artifact.
        def fake_api(endpoint, payload=None, *, binary=False):
            if endpoint == "graphql":
                writes.append(payload["variables"]["input"])
                return {"data": {"createCommitOnBranch": {"commit": {"oid": "new"}}}}
            self.assertTrue(endpoint.startswith(f"repos/{REPO}/"))
            path = endpoint.removeprefix(f"repos/{REPO}/")
            if path == "pulls/7":
                return copy.deepcopy(PR)
            if path == f"commits/{HEAD}":
                return COMMIT
            if path.startswith("git/trees/"):
                return {"tree": list(trees[path.removeprefix("git/trees/")].values()), "truncated": False}
            if path == "actions/runs/50/artifacts?per_page=100":
                return {"artifacts": artifacts}
            if binary:
                return downloads[int(path.split("/")[2])]
            self.fail(endpoint)

        with patch.object(binaries, "api", side_effect=fake_api):
            binaries.update(REPO, RUN)
            self.assertEqual(len(writes), 1)
            self.assertEqual(writes[0]["branch"], {"repositoryNameWithOwner": REPO, "branchName": BRANCH})
            self.assertEqual(writes[0]["expectedHeadOid"], HEAD)
            self.assertIn("[dependabot skip]", writes[0]["message"]["body"])
            self.assertEqual(writes[0]["fileChanges"]["additions"], [
                {"path": ".contrib/.tools/Parser.exe", "contents": base64.b64encode(b"MZnew").decode()},
            ])
            trees[binaries.TOOLS]["Parser.exe"]["sha"] = git_blob(b"MZnew")
            binaries.update(REPO, RUN)
            self.assertEqual(len(writes), 1, "identical outputs must not create another commit")
            with self.assertRaises(ValueError):
                binaries.update(REPO, RUN | {"run_attempt": 2})
            self.assertEqual(len(writes), 1, "a partial rerun must not mix build attempts")

    ## @brief Recheck the PR after comparing artifacts, even with no changed files.
    def test_pr_head_is_checked_again_after_comparing_outputs(self):
        for changes in ([], [{"path": "Parser.exe"}]):
            with (
                self.subTest(changes=changes),
                patch.object(binaries, "current_pr", side_effect=[PR, None]) as current,
                patch.object(binaries, "api", return_value=COMMIT) as api,
                patch.object(binaries, "tracked_files"),
                patch.object(binaries, "collect_changes", return_value=changes),
            ):
                binaries.update(REPO, RUN)
                self.assertEqual(current.call_count, 2)
                api.assert_called_once_with(f"repos/{REPO}/commits/{HEAD}")
