# Verify automatic DB downloads on checkout

From a checkout containing the installer, run
`.contrib/db-sync/sync-db.sh --install-hook` once per clone. In Windows Command Prompt, use
`.contrib\db-sync\sync-db.cmd --install-hook`. The hook and client live in
the common Git directory. Each worktree records its own installed DB.

After installation, `git switch` and `git checkout <commit>` look up the DB for
the new `HEAD`, including commits that predate the sync tools. To download for
the current checkout immediately, run the wrapper again without arguments.
If you already have custom hooks, the installer prints the handler to call
from your existing `post-checkout`. See the [DB sync guide](../.contrib/db-sync/README.md).

## Reproduce in a shallow clone

Run the blocks in order in the same POSIX shell with Git, Python 3.8 or newer,
an SSH key configured for GitHub and access to the public Releases. Use a
fresh directory to keep the experiment separate from your working clone. The
three pinned commits below exercise the archived per-commit Releases and the
historical `db-artifacts` Release. Their original download URLs stay valid.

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

The last command should print `true`. Define this check to read the worktree's
sync record and compare every file in `db/` with the public SHA-256 manifest
for the actual `HEAD`. It reports extra files as well as missing or changed
files. The historical commit has its manifest on the main repository's
`db-artifacts` Release.

```sh
check_db() {
  head_sha=$(git rev-parse HEAD)
  base="https://github.com/ATTWoWAddon/AllTheThings-DB/releases/download/db-$head_sha"
  if [ "$head_sha" = "$historical" ]; then
    base="https://github.com/ATTWoWAddon/AllTheThings/releases/download/db-artifacts"
  fi
  python3 - "$head_sha" "$(git rev-parse --git-path att-db-sync.json)" \
    "$base/db-sha1-$head_sha.sha256" <<'PY'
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

Git reaches `d2e28c5`, but the installed commit still reads `63ec344`. Only
62 of the 214 files match the historical manifest.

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
commit's tracked DB with the installed client, then retry. If the tool reports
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
reproduces rolling game events at the last update to each flavor's tracked
`NameDB.lua`. The tag is determined separately by the source commit's UTC
committer time. For example, the commit below belongs to `db-2026-W50` even
though it reproduces Wanderer's Festival from the December 1 DB snapshot.

In the experiment clone above, fetch the weekly build by its full source ID.
Install its client and switch away and back to exercise the hook.

```sh
weekly=d8802891fb541ee9568b3f6abcd43a41960a06f9
git fetch --depth=1 --filter=blob:none --no-tags origin "$weekly"
git switch --detach "$weekly"
.contrib/db-sync/sync-db.sh --install-hook
git switch --detach "$fixed"
git switch --detach "$weekly"
```

Inspect this worktree's sync record. The repository, tag and object ID together
identify the exact pair the hook downloaded.

```sh
python3 - "$(git rev-parse --git-path att-db-sync.json)" <<'PYTHON'
import json, subprocess, sys
from pathlib import Path

record = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8"))
head = subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
assert record["commit"] == head and record["channel"] == "release"
print("Source commit:", record["git_object_format"], head)
print("Downloaded from:", record["repository"], record["release_tag"])
PYTHON
```

For two newly published commits from the same UTC ISO week, the Release tag
will be identical. The archived ZIP and manifest names include the Git format
and the full ID of the selected commit. For an older per-commit Release, the
sync record still shows its original tag.
