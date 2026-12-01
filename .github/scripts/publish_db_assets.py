"""Publish a complete commit-matched pair on one GitHub prerelease."""

import filecmp
import json
import os
from datetime import datetime, timezone
from pathlib import Path
import subprocess


PRIMARY = "db-artifacts"
ASSET_LIMIT = 1000
# Leave ten places to repair partial uploads from earlier runs.
ROLLOVER_AT = ASSET_LIMIT - 10


def api(path, *options, optional=False):
    result = subprocess.run(["gh", "api", path, *options], capture_output=True)
    if result.returncode:
        if optional and b"(HTTP 404)" in result.stderr:
            return None
        raise RuntimeError(f"GitHub API {path}: {result.stderr.decode().strip()}")
    return json.loads(result.stdout)


def inventory(repo, tag):
    release = api(f"{repo}/releases/tags/{tag}", optional=True)
    if release is None:
        return None
    if release["tag_name"] != tag or release["draft"] or not release["prerelease"]:
        raise ValueError(f"Expected a published prerelease at {tag}")
    pages = api(f"{repo}/releases/{release['id']}/assets?per_page=100", "--paginate", "--slurp")
    return {asset["name"]: asset["id"] for page in pages for asset in page}


def create_bucket(repo, tag, anchor):
    # Establish the lightweight tag first. The Release API ignores its target
    # if a tag exists, so verify even if a concurrent creator won the race.
    ref_path = f"{repo}/git/ref/tags/{tag}"
    ref = api(ref_path, optional=True)
    if ref is None:
        create = subprocess.run(["gh", "api", f"{repo}/git/refs", "-f", f"ref=refs/tags/{tag}",
                                 "-f", f"sha={anchor}"], capture_output=True)
        ref = api(ref_path, optional=True)
        if ref is None:
            raise RuntimeError(f"Could not create {tag}: {create.stderr.decode()}")
    if ref["object"]["type"] != "commit" or ref["object"]["sha"] != anchor:
        raise ValueError(f"Tag {tag} does not point to the DB anchor {anchor}")
    release = subprocess.run(["gh", "release", "create", tag, "--repo", os.environ["GITHUB_REPOSITORY"],
                              "--verify-tag", "--prerelease", "--latest=false", "--title", tag,
                              "--notes", "Commit-matched AllTheThings developer database bundles."],
                             capture_output=True)
    assets = inventory(repo, tag)
    if assets is None:
        raise RuntimeError(f"Could not create prerelease {tag}: {release.stderr.decode()}")
    return assets


def publish():
    repo = "repos/" + os.environ["GITHUB_REPOSITORY"]
    sha = os.environ["SOURCE_SHA"]
    names = [f"db-sha1-{sha}.{suffix}" for suffix in ("zip", "sha256")]
    for name in names:
        if not (Path("assets") / name).stat().st_size:
            raise ValueError(f"Expected nonempty asset {name}")
    timestamp = api(f"{repo}/git/commits/{sha}")["committer"]["date"]
    utc = datetime.fromisoformat(timestamp.replace("Z", "+00:00")).astimezone(timezone.utc)
    year, week, _ = utc.isocalendar()
    weekly = f"{PRIMARY}-{year:04}-W{week:02}"
    tags = [PRIMARY, weekly, f"{weekly}-{sha[0]}"]
    releases = {tag: inventory(repo, tag) for tag in tags}
    if releases[PRIMARY] is None:
        raise ValueError(f"The existing {PRIMARY} prerelease is missing")
    anchor = api(f"{repo}/git/ref/tags/{PRIMARY}")["object"]
    if anchor["type"] != "commit":
        raise ValueError(f"Expected {PRIMARY} to be a lightweight commit tag")
    for tag in tags[1:]:
        if releases[tag] is not None and api(f"{repo}/git/ref/tags/{tag}")["object"] != anchor:
            raise ValueError(f"Unexpected target for existing bucket {tag}")

    # An interrupted pair stays in its initial release even after rollover.
    occupied = [tag for tag, assets in releases.items() if assets is not None and any(n in assets for n in names)]
    if len(occupied) > 1:
        raise ValueError(f"Conflicting locations for {sha}: {occupied}")
    if occupied:
        tag = occupied[0]
    else:
        tag = next((t for t in tags if releases[t] is None or len(releases[t]) < ROLLOVER_AT), None)
        if tag is None:
            raise ValueError(f"All release buckets for {sha} are near capacity")
    assets = releases[tag]
    if assets is None:
        assets = create_bucket(repo, tag, anchor["sha"])
    missing = [name for name in names if name not in assets]
    if len(assets) + len(missing) > ASSET_LIMIT:
        raise ValueError(f"Cannot complete {sha} in {tag} without splitting the pair")

    # Compare *both* existing peers before uploading anything. No clobber.
    for name in names:
        if name in assets:
            existing = Path(os.environ["RUNNER_TEMP"]) / "existing-db-asset"
            with existing.open("wb") as output:
                subprocess.run(["gh", "api", "-H", "Accept: application/octet-stream",
                                f"{repo}/releases/assets/{assets[name]}"], stdout=output, check=True)
            if not filecmp.cmp(Path("assets") / name, existing, shallow=False):
                raise ValueError(f"Published {tag}/{name} differs from this build")
    for name in missing:
        subprocess.run(["gh", "release", "upload", tag, str(Path("assets") / name),
                        "--repo", os.environ["GITHUB_REPOSITORY"]], check=True)
    print(f"Verified {sha} in {tag}")


if __name__ == "__main__":
    publish()
