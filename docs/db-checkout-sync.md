# Sync the DB when switching commits

English · [Traditional Chinese](db-checkout-sync.zh-TW.md)

A regular clone already contains the tracked `db/`. You can download a build
for the current `HEAD` or enable automatic downloads without installing Python.
Run the commands from the repository root on a commit that contains the tools.

**Initial preparation for Phase 1.** Keep updating the tracked `db/`.
Phase 2 would pause updates and keep the files. Removal is only a possibility
in Phase 3. See the [workflow update and rollback guide](db-sync-updates.md).

## Platform requirements

**Windows and macOS are in Beta. Linux is unverified.** These labels apply to
the DB sync client. Players using a packaged addon can skip these steps.

Check `git --version` first. Use Git 2.36 or newer to switch back to the
tracked DB. Both clients need [`git checkout-index --ignore-skip-worktree-bits`](https://git-scm.com/docs/git-checkout-index/2.36.0).
Install only the tools missing from your system.

| Platform | Included with the system | What to add if missing |
| --- | --- | --- |
| Windows 10 (1803+) / 11 · Beta | Windows PowerShell 5.1 handles JSON. .NET handles ZIP and SHA-256. Windows provides [`curl.exe`](https://learn.microsoft.com/en-us/windows/curl/). | [Git for Windows](https://gitforwindows.org/) includes Bash for hook setup. No separate `jq`, WSL or PowerShell 7 installation is needed. |
| macOS 15+ · Beta | zsh, Bash 3.2, `curl`, `unzip`, `shasum` and [`jq`](https://education.apple.com/story/250015353). | If Git is unavailable, run `xcode-select --install` for [Apple Command Line Tools](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools/). Full Xcode and Homebrew are optional. |
| macOS 14 and earlier · Beta | zsh, Bash, `curl`, `unzip` and `shasum`. | Check Git and Bash 3.2+ first. Install [`jq`](https://jqlang.org/download/) if missing. |
| Linux · Unverified | Packages vary. Many distributions include Bash, `awk`, `find`, `xargs`, `cmp` and `sha256sum`. | Check for Git, Bash 3.2+, `curl`, `jq`, `unzip` with `-Z` support, and either `sha256sum` or `shasum`. Use your distribution's package manager for missing commands. |

**Windows PowerShell** — Check the commands below. The `.cmd` launcher uses
`powershell.exe` and the executable `curl.exe`. In Windows PowerShell 5.1,
`curl` alone can refer to `Invoke-WebRequest`.

```powershell
git --version
Get-Command git, powershell.exe, curl.exe
$PSVersionTable.PSVersion
```

**macOS and Linux** — Run these checks in Bash or zsh. Each command should
resolve to a path, and the last line should identify ZipInfo. Run
`sync-db.sh` directly so Bash executes it, even in zsh. Avoid `source`.

```sh
for tool in git bash curl jq unzip awk find xargs cmp; do
  command -v "$tool" || echo "Missing $tool"
done
command -v sha256sum || command -v shasum || echo "Missing SHA-256 tool"
git --version
unzip -Z -h | head -n 1
```

Public downloads require neither a GitHub login nor Python. Only the Actions
source needs [GitHub CLI](https://cli.github.com/) and `gh auth login`.
Running the optional automated tests requires Python. The SSH
clone example requires a [GitHub SSH key](https://docs.github.com/en/authentication/connecting-to-github-with-ssh).

## Install the hook and choose a source

| Task | macOS / Linux | Windows PowerShell or Command Prompt |
| --- | --- | --- |
| Install or update the hook | `.contrib/db-sync/sync-db.sh --install-hook` | `.\.contrib\db-sync\sync-db.cmd --install-hook` |
| Compare the installed client | `.contrib/db-sync/sync-db.sh --check-hook` | `.\.contrib\db-sync\sync-db.cmd --check-hook` |
| Update from this copy | `.contrib/db-sync/sync-db.sh --update-hook` | `.\.contrib\db-sync\sync-db.cmd --update-hook` |
| Restore the previous client | `.contrib/db-sync/sync-db.sh --rollback-hook` | `.\.contrib\db-sync\sync-db.cmd --rollback-hook` |
| Sync now (Release → Actions → cache → Git) | `.contrib/db-sync/sync-db.sh` | `.\.contrib\db-sync\sync-db.cmd` |
| Download the public Release | `.contrib/db-sync/sync-db.sh --source release` | `.\.contrib\db-sync\sync-db.cmd --source release` |
| Download from GitHub Actions | `.contrib/db-sync/sync-db.sh --source actions` | `.\.contrib\db-sync\sync-db.cmd --source actions` |
| Restore the files tracked at `HEAD` | `.contrib/db-sync/sync-db.sh --source repo` | `.\.contrib\db-sync\sync-db.cmd --source repo` |

Run `--install-hook` once per clone. Use it to migrate the old `.githooks`
configuration too. The installer reuses
existing sync records and installs only `post-checkout`. The next `git switch` or
`git checkout <commit>` triggers a sync. Restoring a single file leaves the Git
version in place. To sync immediately, run the command without arguments.

A new DB alone needs no reinstall. Pulling files or switching commits leaves
the installed client in place. Run [trusted tools](db-sync-updates.md#update-an-installed-client)
from the target clone with one hook option at a time. The local `--check-hook`
comparison returns `0` for a match, `2` for a difference or missing installation,
and `1` for an error. For an older installation, run `--update-hook` and check
again. The offline `--rollback-hook` verifies and activates the previous
native version. A missing or damaged backup leaves the current version in
place. These operations leave every worktree’s DB, sync record and cache alone.

The hook and client live in the common Git directory, so they work on commits
that predate the sync tools. Each worktree records its own installed DB. If
you use custom hooks, call the handler printed by the installer from your
existing `post-checkout` and pass it the original arguments with `"$@"`.

**Before rebasing**, update an existing installation with `--update-hook`.
Save any edits and run `--source repo` if the installed DB differs from Git.
During `git rebase --merge` and `git rebase --apply`, automatic sync skips
the temporary checkout. It does not download a DB, restore the cache or
rewrite the sync record. Git itself may still need missing objects in a
partial clone. After the rebase, run the client when the new build is ready.

Without a HEAD reflog, a clean detached checkout with `ORIG_HEAD` can look
like the start of `git rebase --apply target topic`. The topic may be a
local branch, a remote branch, a tag or a commit ID. The hook prints
`No HEAD reflog` and leaves the DB, cache and sync record alone when it
cannot tell. This can also happen after a completed rebase or an up-to-date
`git pull --ff-only` if only untracked files remain from a previous Release.
Branch checkouts, new worktrees and switches carrying tracked DB changes
still use normal sync and edit protection.

Automatic sync also skips a sparse worktree when the index excludes all of
`db/`. Manually deleted files still count as local changes. To include the DB,
run `git sparse-checkout add db` and then run the client.

### Manual sync after a rebase

If the hook warned you, wait for Git to finish. After `git rebase --quit`,
clear any remaining conflicts. Run the installed client without arguments
from the worktree root, even on commits that predate the tools. It skips
an active rebase and ignores stale reflog messages after you quit.

| Shell | Run the installed client |
| --- | --- |
| Bash or zsh | `"$(git rev-parse --git-common-dir)/att-db-sync/sync-db.sh"` |
| Windows PowerShell | `& (Join-Path (git rev-parse --git-common-dir) 'att-db-sync\sync-db.cmd')` |

### Switching DB sources

Public Releases are available without signing in. Actions downloads require
an authenticated GitHub CLI (`gh`). To change sources, run the desired command
again. The client checks the installed files before replacing them. If it
reports local edits, save them first. There are no `post-merge` or
`post-rewrite` hooks. A local `git commit` leaves the DB alone. Switching
back to an unpublished commit can select a previous download. Use
`--source repo` for the files you committed. After a push, pull, merge,
rebase or amend, sync manually once a matching build is available.
[More sync options](../.contrib/db-sync/README.md)

Actions sync uses the **Parser Distribution** bundle. Older builds require a
DB and checksum pair from the same successful push run of `Parser.yml` or
`Release.yml` for this commit. The generic `db` and `db-output` artifacts
in `Release.yml` lack checksums and are skipped.

To inspect a PR preview, check out its head commit. Add
`--source actions --repo ATTWoWAddon/AllTheThings --run-id RUN_ID` to the
client command, replacing `RUN_ID` with the numeric ID in the Actions URL.
Only that repository and run are queried. The `run_access` field in
`att-db-sync.json` records whether the bundle can be used again.

- `automatic` covers successful pushes to `master` or `CI-test` for this
  commit and successful backfills dispatched from `master`.
- `explicit` covers matching previews and unfinished runs. Their hashes
  protect local edits, but they never replace `last-good`. Omit `--run-id`
  to look for an eligible build, or use `--source repo` to restore Git.

Older Actions bundle records have no `run_access`. The client needs a fresh
eligible download before automatically reusing those bundles. Existing
Release and legacy Actions pair caches remain usable.

## When a download is unavailable

Automatic sync tries the current commit’s Release and then Actions. If a fork
lists a build but the transfer fails, the client tries the next repository
in a fresh directory. If no download is available, it warns and restores
the entire last verified download eligible for automatic use in this
worktree. If the cache is missing, damaged or from an unrecognized repository,
it warns and restores the files tracked at `HEAD`. Offline Git restores require
the necessary objects locally. The client protects local edits in both cases.

Each eligible download replaces one cached copy after installation. Run
`git rev-parse --git-path att-db-sync/last-good` to locate `record.json` and
`db.zip`. Older split Actions downloads store an expanded `db/` instead of a
ZIP. To populate the cache after an upgrade, run `--source repo` followed by
`--source release` on a published commit. Restoring Git keeps the cache.

A cached DB may be incompatible with the current checkout. In
`att-db-sync.json`, `channel` is `cache`, `commit` identifies the checkout and
`artifact_commit` identifies the actual build. Run automatic sync again when
online to retry the current commit. If Git blocks a switch before the hook can
run, save local edits, run `--source repo` and retry the switch.

Explicit `--source release` and `--source actions` never change sources.
If a new download fails verification, even automatic sync stops without
replacing the DB, the record or the cache. Git may still complete the checkout.

## Check the installation locally

In a disposable clone, run `--source repo` and check that `git status --short -- db`
prints nothing. Then run `--source release` for a published commit and repeat
both commands. The `channel` field in `att-db-sync.json` should alternate between
`repo` and `release`. The `commit` field should always match `git rev-parse HEAD`.
The [local tests](../.contrib/db-sync/README.md#local-test-cases) include
PowerShell and Bash examples, a local edit check and optional offline tests.
The offline tests replay a DB edit with each rebase backend, check manual
sync after quitting, switch commits after a no-op pull with reflogs disabled
and verify that an explicitly selected preview cannot replace the cached build.

To check offline recovery, restore `--source repo` after a successful download.
Disconnect the test clone from the network and run the client without
arguments. Expect a warning and `channel` set to `cache`. Reconnect and retry.
Expect `release` for the published commit.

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

Each installation records `file_hash_algorithm` as `sha256` in the worktree’s
`att-db-sync.json`. An unsupported value stops the sync without replacing the
DB or the record, even with `--force`.

## Reproduce in a shallow clone

Run the blocks in order in one Bash or zsh session on macOS or Linux. Use
a fresh directory, an SSH key configured for GitHub and access to public
Releases. The verification commands use `jq`. Wait until the tip of `CI-test`
has a weekly Release in the DB repository. This example fetches that tip and
two older commits with builds in the source repository’s `db-artifacts`
Release. It computes the tag from the weekly build’s UTC committer date.

```sh
historical=d2e28c57fbd06cfab422cf0e535f30c814a3be29
modern=9409e49e2ccc574420d0df5c50c3bf208fa909a0

git clone --depth=1 --filter=blob:none --no-checkout --no-tags \
  git@github.com:ATTWoWAddon/AllTheThings.git att-db-lab
cd att-db-lab
git fetch --depth=1 --filter=blob:none --no-tags origin refs/heads/CI-test "$historical" "$modern"
weekly=$(git rev-parse FETCH_HEAD)
weekly_tag=$(TZ=UTC0 git show -s --no-show-signature --no-notes --date=format-local:db-%G-W%V --format=%cd "$weekly")
git sparse-checkout set --no-cone '/db/' '/.githooks/' '/.contrib/db-sync/' '/.gitattributes'
git rev-parse --is-shallow-repository
```

The last command should print `true`. Define `check_db` to compare the
worktree’s sync record with `HEAD` and check every file in `db/` against the
public manifest. It chooses the expected Release from the fetched commit IDs
and prints the number of matches and extra files.

```sh
check_db() (
  set -e
  export LC_ALL=C
  head_sha=$(git rev-parse HEAD)
  object_format=$(git rev-parse --show-object-format)
  base="https://github.com/ATTWoWAddon/AllTheThings/releases/download/db-artifacts"
  if [ "$head_sha" = "$weekly" ]; then
    base="https://github.com/ATTWoWAddon/AllTheThings-DB/releases/download/$weekly_tag"
  fi
  work=$(mktemp -d)
  trap 'rm -rf "$work"' EXIT
  curl -fsSL "$base/db-$object_format-$head_sha.sha256" -o "$work/manifest"
  jq -r --arg head "$head_sha" \
    '"HEAD \($head[:12]) | installed \(.commit[:12]) | \(.repository)"' \
    "$(git rev-parse --git-path att-db-sync.json)"
  if command -v sha256sum >/dev/null; then set -- sha256sum; else set -- shasum -a 256; fi
  (cd db && find . -type f -exec "$@" {} +) > "$work/actual"
  awk '
    NR==FNR {
      sub(/^\357\273\277/, ""); sub(/\r$/, ""); gsub(/\\/, "/")
      expected[substr($0,67)]=substr($0,1,64); total++; next
    }
    {
      name=substr($0,69)
      if (!(name in expected)) extra++
      else if (expected[name]==substr($0,1,64)) matched++
    }
    END {
      if (!total) exit 1
      printf "%d/%d file hashes match | %d extra files\n", matched, total, extra
    }
  ' "$work/manifest" "$work/actual"
)
```

### Reproduce the stale DB

The original setup takes its hook from the destination checkout. The historical
commit has a published DB but contains neither the hook nor the downloader.

```sh
git config --local core.hooksPath .githooks
git switch --detach "$weekly"
check_db
git switch --detach "$historical"
check_db
```

Git reaches `d2e28c5`, but the sync record still points to `$weekly`. The
check reports `62/214` matching files against the historical manifest.

### Install the hook and repeat

```sh
git switch --detach "$weekly"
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
"$(git rev-parse --git-common-dir)/att-db-sync/sync-db.sh" --source repo
git switch --detach "$weekly"
check_db
git checkout --detach "$modern"
check_db
git switch --detach "$weekly"
check_db
git status --porcelain
```

The three checkouts should select the weekly Release, the historical
Release and then the weekly Release again. Expect all files in each
commit’s manifest to match, zero extra files and an empty final Git status.
The counts may differ across commits.
The upstream tests also exercised hook installation and separate linked-worktree
records on Windows, macOS and Linux. [Upstream CI](https://github.com/ATTWoWAddon/AllTheThings/actions/workflows/ParserDistribution.yml)

## Verify a weekly download

The calendar dates inside a DB can be older than its Release. The build
reproduces rolling game events at the last update to each game version’s
tracked `NameDB.lua`. The source commit’s UTC committer timestamp determines
the Release week.

The last checkout above points to the commit with the weekly build. Run these
commands to exercise both sources without switching commits.

```sh
.contrib/db-sync/sync-db.sh --source repo
.contrib/db-sync/sync-db.sh --source release
check_db
```

Expect every file in the manifest to match, with zero extra files. Compare
the file count in the sync record with this commit’s tracked DB file count. The repository, tag and artifact commit identify the exact
pair the client downloaded, even when two builds contain identical files.

```sh
tracked_count=$(git ls-tree -r --name-only HEAD -- db | awk 'END {print NR}')
jq -e --arg head "$(git rev-parse HEAD)" --arg tag "$weekly_tag" --argjson tracked "$tracked_count" '
  select(.commit == $head and .artifact_commit == $head and
         .channel == "release" and .repository == "ATTWoWAddon/AllTheThings-DB" and
         .release_tag == $tag and (.files | length) == $tracked and $tracked > 0)
  | select(.file_hash_algorithm == "sha256")
  | {commit, git_object_format, file_hash_algorithm, repository, release_tag}
' "$(git rev-parse --git-path att-db-sync.json)"
```

The record should show `ATTWoWAddon/AllTheThings-DB`, the tag in `$weekly_tag`
and the full ID in `$weekly`. [Weekly Releases](https://github.com/ATTWoWAddon/AllTheThings-DB/releases)
