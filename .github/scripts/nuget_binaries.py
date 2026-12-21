## @package nuget_binaries
# @brief Commit rebuilt tools to the Dependabot NuGet PR that was tested.
#
# UpdateNuGetBinaries.yml runs this script from the default branch after
# Build Tools passes. The PR must target master and contain one Dependabot
# commit that only raises existing versions in Directory.Packages.props
# within the same major version.
#
# @par What reviewers should expect
# - One follow-up commit on the same PR for changed files in `.contrib/.tools`
#   or `.contrib/Harvesters`. Review and merge remain manual.
# - No commit if the files match, the PR closes or its head changes.
# - A failed job if the version diff, artifacts or base changes fail validation.
#
# @par Maintaining the deployment list
# Add new files to Git and release_files() together. The workflow can only
# replace tracked files. See test_nuget_binaries.py for the offline test command.

import base64
import hashlib
import io
import json
import os
import posixpath
import re
import stat
import subprocess
import zipfile
from pathlib import Path

## @brief GitHub account required as both the build actor and the PR author.
BOT = "dependabot[bot]"
## @brief Only file the incoming NuGet commit may change.
MANIFEST = ".contrib/Directory.Packages.props"
## @brief Deployment directory shared by Parser and the contributor tools.
TOOLS = ".contrib/.tools"
## @brief Deployment root for the harvesters and the database comparison tool.
HARVESTERS = ".contrib/Harvesters"
## @brief Executables and libraries checked in both Git changes and build artifacts.
RUNTIME_EXTENSIONS = (".exe", ".dll", ".dylib", ".so")
## @brief Shared build and checkout settings outside the tool source directories.
BUILD_INPUTS = {
    ".editorconfig", ".gitattributes", ".globalconfig", "global.json", "NuGet.Config",
    "Directory.Build.props", "Directory.Build.targets", "Directory.Build.rsp",
    "Directory.Packages.props", ".github/workflows/BuildTools.yml",
    ".github/scripts/Check-MiniJsonNotice.ps1",
}
## @brief Per-artifact limit for both the ZIP and its uncompressed contents.
#
# Allow room for SDK and dependency changes without accepting unbounded ZIP files.
MAX_BYTES = 32 * 1024 * 1024
## @brief Capture the package ID and exact numeric version from a manifest line.
VERSION_LINE = re.compile(r'<PackageVersion Include="([\w.]+)" Version="\[(\d+(?:\.\d+){2,3})\]" />')


## @brief Select one build output for each bundled tool file.
#
# BuildTools.yml uploads every JSON variant. Only these groups ship.
# - `parser-MiniJson` supplies Parser and the shared CSV and Lua files.
# - `tools-MiniJson` supplies Database and the three harvester tools.
# - `tools-SystemTextJson` supplies the remaining tools, including CSVCleaner.
#
# Map each destination once. A library shared in .tools needs a separate
# deployment entry if a tool in a Harvester directory starts using it.
#
# @return Artifact groups mapping ZIP member names to repository paths.
def release_files():
    # The .NET Framework Parser also carries the System.* runtime dependencies
    # that the .NET 10 CSVCleaner gets from its installed runtime.
    parser = {
        name: f"{TOOLS}/{name}" for name in (
            "Parser.exe", "Parser.exe.config", "KeraLua.dll", "KeraLua.xml",
            "NLua.dll", "lua54.dll", "liblua54.dylib", "liblua54.so",
            "CsvHelper.dll", "CsvHelper.xml",
            "Microsoft.Bcl.AsyncInterfaces.dll", "Microsoft.Bcl.AsyncInterfaces.xml",
            "System.Buffers.dll", "System.Memory.dll", "System.Numerics.Vectors.dll",
            "System.Runtime.CompilerServices.Unsafe.dll",
            "System.Threading.Tasks.Extensions.dll",
        )
    }
    mini = {}
    system = {}

    ## @brief Match the output folder naming rule in BuildTools.yml.
    # @param[in,out] group Mapping to extend with the tool's release files.
    # @param tool Project name with the original spaces used in file names.
    # @param directory Repository directory that receives the files.
    # @param extensions File suffixes to append to the project name.
    def add(group, tool, directory, extensions):
        # Only the build output directory replaces spaces with underscores.
        for extension in extensions:
            filename = tool + extension
            group[f"{tool.replace(' ', '_')}/{filename}"] = f"{directory}/{filename}"

    # ATT Sync Tool and Item Database Consolidator build only in the
    # SystemTextJson job, even though both target .NET Framework.
    for name in ("Blizzard API Harvester", "Classic Item Detector", "Item DB Compare Tool"):
        target = HARVESTERS + "/DBs" if name == "Item DB Compare Tool" else HARVESTERS
        add(mini, name, target, (".exe", ".exe.config"))
    add(mini, "Database", TOOLS, (".dll", ".dll.config", ".xml"))
    for name in ("ATT Sync Tool", "Item Database Consolidator"):
        add(system, name, TOOLS, (".exe", ".exe.config"))
    for name in ("AssetDB Builder", "CSVCleaner", "IconID Converter"):
        add(system, name, TOOLS, (".exe", ".dll", ".deps.json", ".runtimeconfig.json"))
    return {"parser-MiniJson": parser, "tools-MiniJson": mini, "tools-SystemTextJson": system}


## @brief Collect every deployment target across the default builds.
# @return Repository paths for the binaries and their supporting files.
def deployment_paths():
    return {path for group in release_files().values() for path in group.values()}


## @brief Call the GitHub API through the authenticated GitHub CLI.
# @param endpoint REST path or `graphql` for a GraphQL request.
# @param payload JSON body to POST through stdin, or None for a GET request.
# @param binary Set to True to preserve the exact bytes of an artifact download.
# @return Raw bytes for a binary response, otherwise the decoded JSON value.
# @throws subprocess.CalledProcessError The GitHub CLI returned a nonzero status.
# @throws subprocess.TimeoutExpired The request exceeded the timeout.
def api(endpoint, payload=None, *, binary=False):
    command = ["gh", "api", endpoint]
    if payload is not None:
        command.extend(["--method", "POST", "--input", "-"])
    result = subprocess.run(
        command, input=json.dumps(payload).encode() if payload is not None else None,
        stdout=subprocess.PIPE, check=True, timeout=60,
    )
    return result.stdout if binary else json.loads(result.stdout)


## @brief Verify that a commit only raises exact NuGet pins within each major version.
#
# A grouped update may change several versions in Directory.Packages.props.
# Each removed line needs a matching addition for the same package.
# Package additions, removals and build edits disable automatic updates.
#
# @param commit GitHub commit response with the file diff and parent list.
# @throws ValueError The diff is incomplete or contains an unsupported edit.
def check_update(commit):
    if len(commit["parents"]) != 1 or len(commit["files"]) != 1:
        raise ValueError("Expected a single manifest change")
    change = commit["files"][0]
    if change["filename"] != MANIFEST or change["status"] != "modified":
        raise ValueError("Unexpected update target")
    edits = {"-": {}, "+": {}}
    for line in change["patch"].splitlines():
        if line[:1] not in edits:
            continue
        match = VERSION_LINE.fullmatch(line[1:].strip())
        if not match or match[1] in edits[line[0]]:
            raise ValueError("Expected only exact NuGet version edits")
        edits[line[0]][match[1]] = tuple(map(int, match[2].split(".")))
    before, after = edits["-"], edits["+"]
    if not before or before.keys() != after.keys() or len(before) * 2 != change["changes"]:
        raise ValueError("Incomplete version diff")
    for package, old in before.items():
        if after[package][0] != old[0] or after[package] <= old:
            raise ValueError("Only upgrades within the same major version are supported")


## @brief Match a successful Build Tools run to its live Dependabot PR.
#
# The PR must come from this repository and still point to the tested commit.
# Requiring a single commit also prevents our generated commit from starting
# another round of binary updates.
#
# @param repo Repository in owner/name form.
# @param run Workflow run from the completion event.
# @return The open PR if its branch and head still match the run, otherwise None.
def current_pr(repo, run):
    if not (
        run["event"] == "pull_request" and run["conclusion"] == "success"
        and run["path"] == ".github/workflows/BuildTools.yml"
        and run["head_repository"]["full_name"] == repo
        and run["actor"]["login"] == BOT
        and run["head_branch"].startswith("dependabot/nuget/")
        and len(run["pull_requests"]) == 1
    ):
        return None
    number = int(run["pull_requests"][0]["number"])
    pr = api(f"repos/{repo}/pulls/{number}")
    if (
        pr["state"] == "open" and pr["user"]["login"] == BOT
        and pr["base"]["repo"]["full_name"] == repo and pr["base"]["ref"] == "master"
        and pr["head"]["repo"]["full_name"] == repo and pr["head"]["ref"] == run["head_branch"]
        and pr["head"]["sha"] == run["head_sha"] and pr["commits"] == 1 and pr["changed_files"] == 1
    ):
        return pr
    return None


## @brief Check whether changes on master invalidate the tested binaries.
#
# Unrelated ATT data changes can land while the tools build. Changes to
# tool sources, build settings or deployed files require a Dependabot rebase.
# Check both names of a renamed file so moving it cannot hide a change.
#
# @param repo Repository in owner/name form.
# @param parent Parent commit SHA of the tested NuGet update.
# @param base Current commit SHA of the PR's target branch.
# @throws ValueError The comparison is inconclusive or build inputs or outputs changed.
def check_base(repo, parent, base):
    if parent == base:
        return
    # We need only the changed paths. Request one commit to limit the response.
    # At GitHub's 300-file limit the path list may be incomplete.
    comparison = api(f"repos/{repo}/compare/{parent}...{base}?per_page=1")
    files = comparison["files"]
    if comparison["status"] != "ahead" or len(files) >= 300:
        raise ValueError("Cannot verify the base changes. Rebase the Dependabot PR.")
    # Windows builds can pick up the same settings under different filename casing.
    protected = {path.casefold() for path in BUILD_INPUTS | deployment_paths()}
    source_dirs = (".contrib/src/", ".contrib/.source/", ".contrib/assets/")
    for file in files:
        for path in (file["filename"], file.get("previous_filename", "")):
            name = path.casefold()
            if (
                name in protected
                or name.startswith(source_dirs)
                or (name.startswith(".contrib/") and name.count("/") == 1)
                or name.endswith(RUNTIME_EXTENSIONS)
            ):
                raise ValueError(f"{path!r} changed on master. Rebase the PR.")


## @brief Look up deployed files without fetching the full ATT tree.
#
# A recursive listing of the entire repository can exceed GitHub's response limit.
#
# @param repo Repository in owner/name form.
# @param tree_sha Root tree SHA of the tested PR commit.
# @return Repository paths mapped to blob IDs for files with Git mode 100644.
# @throws ValueError GitHub truncated a directory listing.
def tracked_files(repo, tree_sha):
    ## @brief Read one directory of the tested commit.
    # @param sha Git tree ID of the directory.
    # @return Immediate entries indexed by name.
    def tree(sha):
        response = api(f"repos/{repo}/git/trees/{sha}")
        if response["truncated"]:
            raise ValueError("Incomplete Git tree")
        return {entry["path"]: entry for entry in response["tree"]}

    contrib = tree(tree(tree_sha)[".contrib"]["sha"])
    harvesters = tree(contrib["Harvesters"]["sha"])
    directories = {
        TOOLS: tree(contrib[".tools"]["sha"]),
        HARVESTERS: harvesters,
        HARVESTERS + "/DBs": tree(harvesters["DBs"]["sha"]),
    }
    return {
        f"{directory}/{name}": entry["sha"]
        for directory, files in directories.items() for name, entry in files.items()
        if entry["mode"] == "100644" and entry["type"] == "blob"
    }


## @brief Detect runtime dependencies missing from a tool's deployment directory.
# @param names All member names in the build artifact.
# @param files Selected source and destination paths for this artifact group.
# @throws ValueError A selected project ships an unmapped executable or library.
def check_dependencies(names, files):
    # Parser and Database share libraries in .tools. Copies there cannot
    # satisfy dependencies of executables in Harvesters or Harvesters/DBs.
    deployed = {posixpath.split(path) for path in deployment_paths()}
    projects = {
        (posixpath.dirname(source), posixpath.dirname(target))
        for source, target in files.items()
    }
    for folder, directory in projects:
        # Parser outputs are at the ZIP root. Other projects have their own folder.
        prefix = f"{folder}/" if folder else ""
        for name in names:
            if name in files or not name.startswith(prefix):
                continue
            if not name.lower().endswith(RUNTIME_EXTENSIONS):
                continue
            if (directory, name.removeprefix(prefix)) not in deployed:
                raise ValueError(
                    f"Review the new runtime dependency {name!r} for {directory!r}."
                )


## @brief Verify an artifact and yield selected files without extracting the ZIP.
#
# Treat PR artifacts as data. The default branch supplies both the ZIP
# member names to read and their destinations. Extra runtime dependencies
# require review, while unrelated files such as debug symbols are ignored.
#
# @param repo Repository in owner/name form.
# @param artifact GitHub artifact metadata including its size and digest.
# @param files ZIP member names mapped to trusted repository destinations.
# @return An iterator of (destination, content) pairs with file contents as bytes.
# @throws ValueError The artifact or a selected output fails validation.
# @throws KeyError A required member is missing from the ZIP.
# @throws zipfile.BadZipFile The downloaded archive is corrupt.
def read_artifact(repo, artifact, files):
    if artifact["expired"] or not 0 < artifact["size_in_bytes"] <= MAX_BYTES:
        raise ValueError("Expired or oversized build artifact")
    data = api(f"repos/{repo}/actions/artifacts/{int(artifact['id'])}/zip", binary=True)
    if len(data) != artifact["size_in_bytes"] or "sha256:" + hashlib.sha256(data).hexdigest() != artifact["digest"]:
        raise ValueError("Artifact digest mismatch")
    # Artifacts come from an unprivileged build. Keep them in memory and only
    # read explicit members as data, never extract paths or execute their content.
    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        names = archive.namelist()
        if len(set(names)) != len(names):
            raise ValueError("Duplicate ZIP member")
        if sum(item.file_size for item in archive.infolist()) > MAX_BYTES:
            raise ValueError("Oversized uncompressed artifact")
        # Report missing required files before classifying any extra dependencies.
        selected = [(archive.getinfo(src), dst) for src, dst in files.items()]
        check_dependencies(names, files)
        for info, destination in selected:
            source = info.filename
            if not info.file_size or stat.S_ISLNK(info.external_attr >> 16):
                raise ValueError(f"Invalid build output for {destination}")
            content = archive.read(info)
            if source.endswith((".exe", ".dll")) and not content.startswith(b"MZ"):
                raise ValueError(f"Invalid Windows binary for {destination}")
            # The GitHub API bypasses .gitattributes when creating blobs.
            if source.endswith((".json", ".config", ".xml")):
                content = content.replace(b"\r\n", b"\n")
            yield destination, content


## @brief Prepare a single commit from changed outputs of one build attempt.
#
# A partial rerun can leave uploads from different attempts in the same run.
# Require one ZIP per selected group from this attempt. Rerun all Build Tools
# jobs together if a required ZIP is missing or expired.
#
# @param repo Repository in owner/name form.
# @param run Workflow run identifying the build and its attempt number.
# @param tracked Git blob IDs by repository path from tracked_files().
# @return GraphQL file additions with Base64 contents, or an empty list if unchanged.
# @throws ValueError An artifact is missing, ambiguous, or fails validation.
# @throws KeyError A required build output or tracked destination is missing.
def collect_changes(repo, run, tracked):
    result = api(f"repos/{repo}/actions/runs/{int(run['id'])}/artifacts?per_page=100")
    additions = []
    for group, files in release_files().items():
        name = f"nuget-{group}-{int(run['run_attempt'])}"
        matches = [a for a in result["artifacts"] if a["name"] == name]
        if len(matches) != 1:
            raise ValueError(f"Expected one {name} artifact. Re-run all Build Tools jobs.")
        for path, content in read_artifact(repo, matches[0], files):
            # Git includes the type and byte count in a blob ID. Reproduce that
            # header to compare with the tested tree without writing to disk.
            blob = hashlib.sha1(b"blob %d\0" % len(content) + content, usedforsecurity=False)
            if blob.hexdigest() != tracked[path]:
                additions.append({"path": path, "contents": base64.b64encode(content).decode()})
    return additions


## @brief Commit changed default binaries to the tested Dependabot branch.
#
# Recheck the PR and its base after downloading the artifacts. Even unchanged
# binaries can be stale if master advanced. The final write requires the
# tested head SHA so a later push cannot be overwritten.
#
# @param repo Repository in owner/name form.
# @param run Completed Build Tools workflow run from the GitHub event.
# @throws ValueError The update, artifacts, or base changes fail validation.
def update(repo, run):
    pr = current_pr(repo, run)
    if not pr:
        print("Skipping an ineligible or superseded PR.")
        return
    head = pr["head"]
    commit = api(f"repos/{repo}/commits/{head['sha']}")
    check_update(commit)
    tracked = tracked_files(repo, commit["commit"]["tree"]["sha"])
    changes = collect_changes(repo, run, tracked)

    latest = current_pr(repo, run)
    if not latest:
        print("The PR changed during the build. Skipping the update.")
        return
    check_base(repo, commit["parents"][0]["sha"], latest["base"]["sha"])
    if not changes:
        print("The default tool binaries are already current.")
        return

    # The literal [dependabot skip] marker lets Dependabot replace this
    # generated commit on rebase. The next build regenerates the binaries.
    result = api("graphql", {
        "query": """mutation($input: CreateCommitOnBranchInput!) {
            createCommitOnBranch(input: $input) { commit { oid } }
        }""",
        "variables": {"input": {
            "branch": {"repositoryNameWithOwner": repo, "branchName": head["ref"]},
            "expectedHeadOid": head["sha"],
            "fileChanges": {"additions": changes},
            "message": {
                "headline": "[Build] Refresh tools for NuGet updates.",
                "body": "Rebuild the default Windows x64 tools and dependencies.\n\n[dependabot skip]",
            },
        }},
    })
    oid = result["data"]["createCommitOnBranch"]["commit"]["oid"]
    print(f"Committed {len(changes)} changed outputs in {oid}.")


if __name__ == "__main__":
    ## @brief GitHub Actions event containing the completed Build Tools run.
    #
    # The workflow supplies GITHUB_EVENT_PATH and GITHUB_REPOSITORY.
    # The gh CLI reads GH_TOKEN for both artifact downloads and the PR commit.
    event = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_text(encoding="utf-8"))
    update(os.environ["GITHUB_REPOSITORY"], event["workflow_run"])
