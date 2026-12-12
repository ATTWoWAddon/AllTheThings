# Sync the DB when switching commits

English · [繁體中文](db-checkout-sync.zh-TW.md)

A regular clone already contains the tracked `db/`. To download a build for the
current `HEAD` or enable automatic downloads, use Git and Python 3.8 or newer.
Run these commands from the repository root in a checkout that contains the
sync tools.

## Install the hook and choose a source

| Task | macOS / Linux | Windows Command Prompt |
| --- | --- | --- |
| Install or update the hook | `.contrib/db-sync/sync-db.sh --install-hook` | `.contrib\db-sync\sync-db.cmd --install-hook` |
| Sync now (Release, then Actions) | `.contrib/db-sync/sync-db.sh` | `.contrib\db-sync\sync-db.cmd` |
| Download the public Release | `.contrib/db-sync/sync-db.sh --source release` | `.contrib\db-sync\sync-db.cmd --source release` |
| Download from GitHub Actions | `.contrib/db-sync/sync-db.sh --source actions` | `.contrib\db-sync\sync-db.cmd --source actions` |
| Restore the files tracked at `HEAD` | `.contrib/db-sync/sync-db.sh --source repo` | `.contrib\db-sync\sync-db.cmd --source repo` |

Run `--install-hook` once per clone. If you already installed an older client,
run it again from the updated checkout to enable weekly Releases. Installation
takes effect on the next `git switch` or `git checkout <commit>`. To sync the
current checkout immediately, run the command without arguments.

The hook and client live in the common Git directory, so they work on commits
that predate the sync tools. Each worktree records its own installed DB. If
you use custom hooks, call the handler printed by the installer from your
existing `post-checkout` and pass it the original arguments with `"$@"`.

Public Releases are available without signing in. Actions downloads require
an authenticated GitHub CLI (`gh`). To change sources, run the desired command
again. The client checks the installed files before replacing them. If it
reports local edits, save them first. After a pull, merge or rebase, run the
sync command for the resulting commit. [More sync options](../.contrib/db-sync/README.md)

## How the client finds a build

The [DB repository](https://github.com/ATTWoWAddon/AllTheThings-DB/releases)
groups builds by the source commit’s UTC committer timestamp. All builds in
the same ISO week share a `db-YYYY-Www` Release. Each commit has a ZIP and a
`.sha256` manifest named with its Git object format and full ID. The client
checks the file list and each file’s SHA-256 digest before installation.

The client looks for the current commit in the weekly Release, then in its
older `db-<commit-ID>` Release, then in the source repository’s `db-artifacts`
Release. In automatic mode it can also try Actions if the Release is unavailable.
To use the Git copy, select `--source repo`.

A SHA-1 ID has 40 hexadecimal digits and a SHA-256 ID has 64. The client tries
the native ID first. A SHA-256 checkout can reuse a SHA-1 build if Git can
translate the ID in both directions for the same commit. Rewritten history
without that mapping needs a verified build for the new ID.

## Reproduce in a shallow clone

Run the following blocks in order in the same POSIX shell. Use a fresh
directory, an SSH key configured for GitHub and access to the public Releases.
The first three pinned commits exercise the archived per-commit Releases and
the historical `db-artifacts` Release.

```sh
historical=d2e28c57fbd06cfab422cf0e535f30c814a3be29
modern=63ec344005ec070207a93b8d0f14847479bfaa7b
fixed=918b13c3a8e9b3bb901f8cb43dbf84706dce79e1

git clone --depth=1 --filter=blob:none --no-checkout --no-tags \
  git@github.com:ATTWoWAddon/AllTheThings.git att-db-lab
cd att-db-lab
git fetch --depth=1 --filter=blob:none --no-tags origin "$historical" "$modern" "$fixed"
git sparse-checkout set --no-cone '/db/' '/.githooks/' '/.contrib/db-sync/' '/.gitattributes'
git rev-parse --is-shallow-repository
```

The last command should print `true`. Define `check_db` to compare the
worktree’s sync record with `HEAD` and check every file in `db/` against the
public manifest. It prints the number of matches and extra files. For a
weekly build, pass the expected tag as the first argument.

```sh
check_db() {
  head_sha=$(git rev-parse HEAD)
  object_format=$(git rev-parse --show-object-format)
  tag=${1:-db-$head_sha}
  base="https://github.com/ATTWoWAddon/AllTheThings-DB/releases/download/$tag"
  if [ "$head_sha" = "$historical" ]; then
    base="https://github.com/ATTWoWAddon/AllTheThings/releases/download/db-artifacts"
  fi
  python3 - "$head_sha" "$(git rev-parse --git-path att-db-sync.json)" \
    "$base/db-$object_format-$head_sha.sha256" <<'PY'
import hashlib, json, sys
from pathlib import Path
from urllib.request import urlopen

head, stamp_path, url = sys.argv[1:]
stamp = json.loads(Path(stamp_path).read_text(encoding="utf-8"))
with urlopen(url, timeout=60) as response:
    lines = response.read().decode("utf-8-sig").splitlines()
expected = {}
for line in lines:
    digest, name = line.split("  ", 1)
    expected[name.replace("\\", "/")] = digest
db = Path("db")
actual = {p.relative_to(db).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest()
          for p in db.rglob("*") if p.is_file()}
matched = sum(actual.get(name) == digest for name, digest in expected.items())
print(f"HEAD {head[:12]} | installed {stamp['commit'][:12]} | {stamp['repository']}")
print(f"{matched}/{len(expected)} file hashes match | {len(actual.keys() - expected.keys())} extra files")
PY
}
```

### Reproduce the stale DB

The original setup takes its hook from the destination checkout. The historical
commit has a published DB but contains neither the hook nor the downloader.

```sh
git config --local core.hooksPath .githooks
git switch --detach "$modern"
check_db
git switch --detach "$historical"
check_db
```

Git reaches `d2e28c5`, but the sync record still points to `63ec344`. The
check reports `62/214` matching files against the historical manifest.

### Install the hook and repeat

```sh
git switch --detach "$fixed"
.contrib/db-sync/sync-db.sh --install-hook
git checkout --detach "$historical"
check_db
```

Both commit IDs now read `d2e28c5` and all 214 files match. The checkout hook
triggered the download automatically.

### Switch back from historical DB files

On this historical commit, the installed Release differs from the files
tracked in Git. A switch back to the modern commit would overwrite some of
those files, so Git stops before it can run the hook. Restore the outgoing
commit’s tracked DB with the installed client, then retry. If the tool reports
local edits, save them before continuing.

```sh
python3 "$(git rev-parse --git-common-dir)/att-db-sync/sync_db.py" --source repo
git switch --detach "$fixed"
check_db
git checkout --detach "$modern"
check_db
git switch --detach "$fixed"
check_db
git status --porcelain
```

Each of the three checkouts selected its own Release. All 323 files matched
each time, there were zero extra files, and the final Git status was empty.
The upstream tests also exercised hook installation and separate linked-worktree
records on Windows, macOS and Linux. [Upstream CI](https://github.com/ATTWoWAddon/AllTheThings/actions/runs/46736252376)

## Verify a weekly download

The calendar dates inside a DB can be older than its Release. The build
reproduces rolling game events at the last update to each game version’s
tracked `NameDB.lua`. The commit below belongs to `db-2026-W50` and reproduces
Wanderer’s Festival from the December 1 DB snapshot.

In the experiment clone above, fetch the source commit for the weekly build
by its full ID. The first switch to `d880289` still uses the old client, which
may download from Actions or report that the build is unavailable. Once Git
has switched to that commit, run `--install-hook` and switch away and back
to test the weekly Release.

```sh
weekly=d8802891fb541ee9568b3f6abcd43a41960a06f9
git fetch --depth=1 --filter=blob:none --no-tags origin "$weekly"
git switch --detach "$weekly"
.contrib/db-sync/sync-db.sh --install-hook
git switch --detach "$fixed"
git switch --detach "$weekly"
check_db db-2026-W50
```

Expect `323/323` files to match, with zero extra files. Check the sync
record as well. The repository, tag and artifact commit identify the exact
pair the hook downloaded, even when two builds contain identical files.

```sh
python3 - "$(git rev-parse --git-path att-db-sync.json)" <<'PYTHON'
import json, subprocess, sys
from pathlib import Path

record = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
head = subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
assert record["commit"] == head and record["channel"] == "release"
assert record["repository"] == "ATTWoWAddon/AllTheThings-DB"
assert record["release_tag"] == "db-2026-W50"
assert record["artifact_commit"] == head
print("Source commit:", record["git_object_format"], head)
print("Downloaded from:", record["repository"], record["release_tag"])
PYTHON
```

The record should show `ATTWoWAddon/AllTheThings-DB`, `db-2026-W50` and the
full ID of `d880289`. You can also find `dc557ac` in the same Release, with
its own ZIP and manifest. [Weekly Release](https://github.com/ATTWoWAddon/AllTheThings-DB/releases/tag/db-2026-W50)
