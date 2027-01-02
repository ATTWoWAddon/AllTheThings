"""Offline gh transport for the native clients. Only the test harness runs Python."""

import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
from urllib.parse import parse_qs, urlsplit
import zipfile


# Run 200 is a successful PR preview. Run 100 is the eligible push for the
# same commit. Use different contents to detect unwanted reuse of either.
args = sys.argv[1:]
oid = os.environ["ATT_TEST_OID"]
mode = os.environ.get("ATT_TEST_ACTIONS", "bundle")
key = f"sha1-{oid}"
bundle = f"db-bundle-{key}"
legacy = f"db-{oid}"


def api(endpoint):
    """Offer the preview first and expose both halves of a legacy export."""
    if mode == "offline":
        raise SystemExit(1)
    # Bash passes a query string and PowerShell passes gh's raw form fields
    # with an explicit GET. Filter by name just as the server would.
    url = urlsplit(endpoint)
    if url.path.endswith("/artifacts"):
        fields = parse_qs(url.query)
        if "-f" in args:
            assert args[args.index("--method") + 1] == "GET"
            for key, value in zip(args, args[1:]):
                if key == "-f":
                    field, content = value.split("=", 1)
                    fields[field] = [content]
        if "/runs/" not in url.path:
            assert "name" in fields and fields["per_page"] == ["100"]
        choices = [(bundle, 200), (bundle, 100)]
        if mode == "legacy":
            choices = [(legacy, 100), (legacy + "-checksums", 100)]
        return {"artifacts": [
            {"name": name, "expired": False, "updated_at": str(number), "workflow_run": {"id": number}}
            for name, number in choices if "name" not in fields or name in fields["name"]
        ]}
    number = int(endpoint.rsplit("/", 1)[-1])
    return {
        "path": ".github/workflows/" + ("Parser.yml" if mode == "legacy" else "ParserDistribution.yml"),
        "event": "pull_request" if number == 200 else "push",
        "head_sha": "merge" if number == 200 else oid,
        "head_branch": "CI-test",
        "pull_requests": [{"head": {"sha": oid}}] if number == 200 else [],
        "conclusion": "success" if number != 101 else None,
    }


def download(number, repo, name, directory):
    """Leave debris on transport failure so reusing the directory fails the test."""
    directory.mkdir(parents=True, exist_ok=True)
    with Path(os.environ["ATT_TEST_REQUESTS"]).open("a", encoding="utf-8") as log:
        log.write(f"{repo} {number} {name}\n")
    if repo.startswith("fork/") and mode != "corrupt":
        if name == legacy:
            (directory / "partial.lua").write_bytes(b"partial")
            return  # Only the second download of this legacy pair fails.
        partial = directory / "partial"
        partial.mkdir()
        (partial / f"db-{key}.zip").write_bytes(b"truncated")
        raise SystemExit(1)
    data = f"run {number}\n".encode()
    digest = hashlib.sha256(b"wrong" if mode == "corrupt" else data).hexdigest()
    manifest = f"{digest}  common.lua\n".encode()
    if name == bundle:
        with zipfile.ZipFile(directory / f"db-{key}.zip", "w") as archive:
            archive.writestr("common.lua", data)
        (directory / f"db-{key}.sha256").write_bytes(manifest)
    elif name == legacy:
        (directory / "common.lua").write_bytes(data)
    elif name == legacy + "-checksums":
        (directory / "db.sha256").write_bytes(manifest)
    else:
        raise SystemExit(1)


# Bash asks gh to filter the response. Run its actual jq expression on Unix.
# The Windows client consumes JSON directly and needs no jq installation.
if args[:2] == ["auth", "token"]:
    raise SystemExit(0)
if args[0] == "api":
    payload = json.dumps(api(args[1]))
    if "--jq" in args:
        subprocess.run(["jq", "-r", args[args.index("--jq") + 1]], input=payload, text=True, check=True)
    else:
        print(payload)
elif args[:2] == ["run", "download"]:
    download(int(args[2]), args[args.index("--repo") + 1], args[args.index("--name") + 1],
            Path(args[args.index("--dir") + 1]))
else:
    raise SystemExit(1)
