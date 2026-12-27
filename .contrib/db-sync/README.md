# Commit-matched DB sync

The tracked `db/` works immediately. Use this guide to compare it with the
Windows build for your exact Git commit or to sync after a checkout.

[English guide](../../docs/db-checkout-sync.md) · [Traditional Chinese guide](../../docs/db-checkout-sync.zh-TW.md) · [Local test cases](#local-test-cases)

For an existing installation, see [client upgrades, workflow changes and rollback](../../docs/db-sync-updates.md)
or the [Traditional Chinese guide](../../docs/db-sync-updates.zh-TW.md).

## Set up a test clone

### 1. Check the platform

Use Git 2.36+ for `--source repo`. Run `git --version` first. The client and
hook need no Python. Public Releases require no GitHub login. Only Actions
downloads require an authenticated GitHub CLI (`gh auth login`).

| Platform | Already available | Install only if missing |
| --- | --- | --- |
| Windows 10 (1803+) / 11 · **Beta** | Windows PowerShell 5.1, `curl.exe`, built-in JSON and .NET ZIP and SHA-256 support | [Git for Windows](https://gitforwindows.org/) includes Bash for hook setup. No WSL, `jq` or PowerShell 7 needed. |
| macOS · **Beta** | zsh, Bash 3.2, `curl`, `unzip`, `shasum` and `jq` on macOS 15+ | For Git, run `xcode-select --install` if needed. Check `jq --version` on macOS 14 and earlier. |
| Linux · **Unverified** | Varies by distribution. Many systems include Bash and `sha256sum`. | Check Git, Bash 3.2+, `curl`, `jq`, `unzip` with `-Z` support and `sha256sum` or `shasum`. |

See the [platform checks](../../docs/db-checkout-sync.md#platform-requirements)
for commands. From zsh execute the script directly so its Bash shebang takes
effect. From Windows PowerShell or Command Prompt use the `.cmd` launcher.

### 2. Get the client and a matching DB

For a disposable test, start outside your working copy with
[GitHub SSH access](../../docs/github-ssh-login.md). The clone below fetches
one tip and checks out the tools, tests and DB. Use a full checkout
to run the addon itself.

```sh
git clone --depth=1 --filter=blob:none --no-tags --sparse --branch CI-test git@github.com:ATTWoWAddon/AllTheThings.git att-db-demo
cd att-db-demo
git sparse-checkout set --cone .contrib/db-sync .githooks db tests/db_sync
git status --short
git rev-parse HEAD
```

If you already have a checkout with the tools, use its root instead. Save
edits to `db/` before switching. Find the full ID printed by `git rev-parse HEAD`
in the [weekly Releases](https://github.com/ATTWoWAddon/AllTheThings-DB/releases).
Wait for both `.zip` and `.sha256` before testing public downloads, or
[test a published snapshot](#test-a-published-snapshot-while-the-tip-is-unavailable).

### 3. Choose a source

For a first run, choose the public Release. To undo the download, choose
the files tracked at `HEAD`. The last option works offline once Git has the
DB objects locally and the client can recognize the installed files.

| Source | macOS / Linux | Windows PowerShell or Command Prompt |
| --- | --- | --- |
| Automatic (Release → Actions → cache → Git) | `.contrib/db-sync/sync-db.sh` | `.\.contrib\db-sync\sync-db.cmd` |
| Public GitHub Release | `.contrib/db-sync/sync-db.sh --source release` | `.\.contrib\db-sync\sync-db.cmd --source release` |
| GitHub Actions | `.contrib/db-sync/sync-db.sh --source actions` | `.\.contrib\db-sync\sync-db.cmd --source actions` |
| Restore files tracked at `HEAD` | `.contrib/db-sync/sync-db.sh --source repo` | `.\.contrib\db-sync\sync-db.cmd --source repo` |

Switch sources by running the command again with the desired `--source`.
The tool records the source, commit and hashes it installed in this worktree.
Switching can replace files installed by a previous sync, even when their
contents differ from Git. Edits, deletions and additional files in `db/` are
protected. Stash or move your work before replacing it intentionally. The
`--force` option discards unstaged DB changes. Resolve staged changes first.
The script verifies all files before replacing the directory.

#### What happens when a download is unavailable?

With no arguments or `--source auto`, the client looks for a Release for
the current commit, then tries authenticated Actions. If both are unavailable,
it warns and restores the **entire last verified download for this worktree**.
If there is no usable cache, it warns and restores the files tracked at `HEAD`.
An offline Git restore requires the necessary objects to be present locally.
A checkout can leave files from different commits in `db/`, so the client
checks the entire replacement before installing it.

- Each eligible remote install saves one bundle and `record.json` under
  `git rev-parse --git-path att-db-sync/last-good`. Modern bundles use
  `db.zip`. Legacy split Actions downloads use an expanded `db/` directory.
  A cache write failure warns without undoing the successful installation.
- A cache hit requires a recognized repository, a valid record and a match
  for every file and checksum. The sync record has `channel` set to `cache`,
  `commit` set to the current checkout and `artifact_commit` set to the
  downloaded build. The warning names that build. It may be incompatible.
  Automatic sync retries the current commit next time, including after a Git
  fallback. Run it manually to retry without switching commits.
- `--source repo` restores the tracked files and keeps the download for later.
  `--source release` and `--source actions` fail if unavailable. A newly
  downloaded bundle that fails validation stops the sync, even in auto mode.
  It does not replace the DB, the sync record or the previous cache.

Older installations recorded only the commit ID. The first switch can need
the original checksum manifest to recognize an installed DB that differs from
Git. If that manifest has expired, the tool keeps the local copy.

The public Release is normally in `ATTWoWAddon/AllTheThings-DB`. Use
`--release-repo OWNER/REPO` or `ATT_DB_RELEASE_REPOSITORY` to select a different
release repository. The older `db-artifacts` Release in the source repository
remains available for historical commits.

Actions downloads require an authenticated GitHub CLI (`gh`). `--repo OWNER/REPO`
or `ATT_DB_REPOSITORY` selects a source repository before `origin`, `upstream`
and `ATTWoWAddon/AllTheThings`. To inspect a specific run, including a pull
request, add `--source actions --repo OWNER/REPO --run-id RUN_ID` from the
commit built by that run. A pinned ID selects only the named repository
and run. In automatic mode a failed transfer from a fork retries the next
repository in a fresh directory. A bad manifest or checksum stops the sync.

For a **Parser Distribution** bundle, `run_access` in the sync record tells
you whether that run can be reused. A successful push to `master` or `CI-test`
for this commit, or a successful `master` backfill, is `automatic`. A matching
PR preview or unfinished run is `explicit`. It needs `--run-id`, leaves
`last-good` intact and cannot satisfy a later unpinned `--source actions`.
The hashes still protect edits when returning to Git. Old bundle records
without this field require a fresh eligible download for automatic reuse.
Release and legacy pair caches keep their existing format.

The client looks for a **Parser Distribution** bundle. For older builds it
can also use `db-<commit>` and `db-<commit>-checksums` from the same successful
push to `Parser.yml` or `Release.yml`. It skips the generic `db` and `db-output`
artifacts from `Release.yml` because they lack per-file checksums.

### 4. Enable checkout sync if desired

Run `.contrib/db-sync/sync-db.sh --install-hook` in Bash or zsh, or
`.\.contrib\db-sync\sync-db.cmd --install-hook` on Windows. The installer
configures `post-checkout` for future checkouts. For the current commit,
run the sync command from step 3. If custom hooks are detected, see
[hook setup and recovery](#automatic-sync-on-commit-checkout).

For an existing installation, run the reviewed tool files from the target
clone or from a [separate shallow clone](../../docs/db-sync-updates.md#update-an-installed-client).
Use one hook flag at a time. These operations run locally and leave
Git settings, DB files, sync records and cached downloads unchanged.

| Task | Bash or zsh | Windows PowerShell or Command Prompt |
| --- | --- | --- |
| Compare with this copy | `.contrib/db-sync/sync-db.sh --check-hook` | `.\.contrib\db-sync\sync-db.cmd --check-hook` |
| Activate this copy | `.contrib/db-sync/sync-db.sh --update-hook` | `.\.contrib\db-sync\sync-db.cmd --update-hook` |
| Restore the previous client | `.contrib/db-sync/sync-db.sh --rollback-hook` | `.\.contrib\db-sync\sync-db.cmd --rollback-hook` |

The check returns `0` for a match, `2` for a difference or missing installation
and `1` for an error. Update only from a trusted revision. Repeating an update
with identical files preserves the rollback target. Rollback checks the saved
files again before switching. A missing or damaged backup leaves the active
version in place. A first native installation has no rollback target.

## Local test cases

Use the disposable clone from step 2. The manual cases need no Python,
GitHub CLI or `--force`. Start each case from a clean DB and stop if you
see an unexpected error.

### A. Restore Git and repeat a public download

Run the block for your shell twice to catch a failed second overwrite.

**Windows PowerShell**

```powershell
$dbsync = '.\.contrib\db-sync\sync-db.cmd'
& $dbsync --source repo
git status --short -- db
& $dbsync --source release
Get-Content -Raw (git rev-parse --git-path att-db-sync.json) |
    ConvertFrom-Json | Select-Object channel, commit, artifact_commit, release_tag
git rev-parse HEAD
```

**Bash or zsh**

```sh
dbsync=./.contrib/db-sync/sync-db.sh
"$dbsync" --source repo
git status --short -- db
"$dbsync" --source release
jq '{channel, commit, artifact_commit, release_tag}' "$(git rev-parse --git-path att-db-sync.json)"
git rev-parse HEAD
```

Each restore should give an empty status. Each download should report
`channel` as `release` and `commit` as the full `HEAD` ID. A clean status
alone cannot tell identical Git and Release files apart.

#### Test a published snapshot while the tip is unavailable

From the disposable `att-db-demo` clone in step 2, use this historical
commit with a published pair in [week 51](https://github.com/ATTWoWAddon/AllTheThings-DB/releases/tag/db-2026-W51).
Keep the current tools in the first checkout. The second worktree needs only
the DB. Start with an unused `../att-db-published` path.

```sh
git fetch --depth=1 --no-tags origin 42d803c0f1040c8a0aab401ae171a15d8ff1362b
git worktree add --detach --no-checkout ../att-db-published FETCH_HEAD
git -C ../att-db-published sparse-checkout set --cone db
git -C ../att-db-published checkout --detach HEAD
cd ../att-db-published
```

Repeat case A twice here, replacing its first line with
`dbsync=../att-db-demo/.contrib/db-sync/sync-db.sh` in Bash or zsh, or
`$dbsync = '..\att-db-demo\.contrib\db-sync\sync-db.cmd'` in Windows PowerShell.
Expect `release_tag` to be `db-2026-W51`. Run `cd ../att-db-demo` and set
`dbsync` back to the local path in case A before continuing.

### B. Protect a local change

Run this after case A. It creates a unique extra file, attempts a restore
and removes just that test file. Expect a `Local db changes` error followed
by `Local file preserved` and an empty status. A missing command or a
network error does not count as a successful refusal.

**Windows PowerShell**

```powershell
$probe = New-Item -ItemType File -Path (Join-Path db ([guid]::NewGuid().ToString())) -ErrorAction Stop
try {
    Set-Content -LiteralPath $probe.FullName -Value 'local edit'
    $output = .\.contrib\db-sync\sync-db.cmd --source repo 2>&1
    $output
    if ($LASTEXITCODE -eq 0 -or "$output" -notmatch 'Local db changes') {
        throw 'Expected a refusal for local changes'
    }
    if ((Get-Content -LiteralPath $probe.FullName -ErrorAction Stop) -ne 'local edit') { throw 'Local file changed' }
    'Local file preserved'
} finally {
    Remove-Item -LiteralPath $probe.FullName -ErrorAction SilentlyContinue
}
git status --short -- db
```

**Bash or zsh**

```sh
(
  set -eu
  probe=$(mktemp db/att-local.XXXXXXXX)
  trap 'rm -f -- "$probe"' EXIT
  printf '%s\n' 'local edit' > "$probe"
  if output=$(.contrib/db-sync/sync-db.sh --source repo 2>&1); then
    echo 'Unexpected overwrite' >&2
    exit 1
  fi
  printf '%s\n' "$output" | grep 'Local db changes'
  grep -qx 'local edit' "$probe"
  echo 'Local file preserved'
)
git status --short -- db
```

### C. Follow a commit checkout

Install the hook in step 4 first. The historical build below lives in the
source repository's `db-artifacts` Release. Run these commands from the
test clone on `CI-test`.

```sh
git fetch --depth=1 --no-tags origin 9409e49e2ccc574420d0df5c50c3bf208fa909a0
git switch --detach FETCH_HEAD
git switch CI-test
git status --short -- db
```

Expect two sync messages for different commit IDs and no changes to `db/`.
The shallow clone may warn about leaving the historical commit behind when
you return to `CI-test`. This example makes no commits on the detached HEAD.
For an older build that differs from the Git copy, follow the
[full checkout experiment](../../docs/db-checkout-sync.md#reproduce-in-a-shallow-clone).

### D. Reuse the previous download offline

1. Complete case A with a published Release. Check that the directory printed
   by `git rev-parse --git-path att-db-sync/last-good` contains `record.json`
   and `db.zip`.
2. Run `--source repo` to leave the already-installed Release. Disconnect the
   test clone from the network and run the client without arguments. Expect
   a warning and `channel` set to `cache` in the record shown in case A.
3. While offline, try `--source release`. Expect an error and an unchanged
   record. Reconnect and run the client without arguments. Expect `release`.

### E. Test a client update and rollback offline

Use the disposable clone after step 4. Start with a successful `--check-hook`.
This test adds a comment to a temporary copy. It changes the fingerprint
without changing DB behavior. The checks after the switch and rollback
must both report `Installed client matches the source.`

**Bash or zsh**

```sh
(
  set -eu
  original=.contrib/db-sync/sync-db.sh
  "$original" --check-hook
  work=$(mktemp -d)
  trap 'rm -rf "$work"' EXIT
  cp -R .contrib/db-sync "$work/client"
  printf '\n# Local rollback test\n' >> "$work/client/cache-db.sh"
  "$work/client/sync-db.sh" --update-hook
  "$work/client/sync-db.sh" --check-hook
  "$original" --rollback-hook
  "$original" --check-hook
)
```

**Windows PowerShell**

```powershell
$original = '.\.contrib\db-sync\sync-db.cmd'
& $original --check-hook
if ($LASTEXITCODE -ne 0) { throw 'Install and check the original client first' }
$work = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
Copy-Item -LiteralPath '.\.contrib\db-sync' -Destination $work -Recurse -ErrorAction Stop
try {
    [IO.File]::AppendAllText((Join-Path $work 'cache-db.sh'), "`n# Local rollback test`n")
    & (Join-Path $work 'sync-db.cmd') --update-hook
    if ($LASTEXITCODE -ne 0) { throw 'Update failed' }
    & (Join-Path $work 'sync-db.cmd') --check-hook
    if ($LASTEXITCODE -ne 0) { throw 'Updated client differs' }
    & $original --rollback-hook
    if ($LASTEXITCODE -ne 0) { throw 'Rollback failed' }
    & $original --check-hook
    if ($LASTEXITCODE -ne 0) { throw 'Restored client differs' }
} finally {
    Remove-Item -LiteralPath $work -Recurse -Force
}
```

Run `git status --short -- db`. The test should leave the DB in its original
state. If the test stops after the update, use the original client with
`--rollback-hook` and check again.

### F. Run the optional offline regression tests

Developers with Python 3 can run these from the root. CI uses Python 3.13.
The tests create temporary repositories and local ZIPs. They replace HTTP
downloads with fixture files and exercise the native client without Python
in the sync process. No personal hook installation or public Release is needed.

**Windows with the Python launcher**

```powershell
py -3 -B -m unittest discover -s tests/db_sync -p "test_install_hook.py" -v
py -3 -B -m unittest discover -s tests/db_sync -p "test_hook_updates.py" -v
py -3 -B -m unittest discover -s tests/db_sync -p "test_actions.py" -v
py -3 -B -m unittest discover -s tests/db_sync -v
```

**macOS or Linux**

```sh
python3 -B -m unittest discover -s tests/db_sync -p "test_install_hook.py" -v
python3 -B -m unittest discover -s tests/db_sync -p "test_hook_updates.py" -v
python3 -B -m unittest discover -s tests/db_sync -p "test_actions.py" -v
python3 -B -m unittest discover -s tests/db_sync -v
```

The first command covers repeated switches, edited and staged files, invalid
checksums, custom hooks and linked worktrees. It also switches between two
commits offline, checks that every file comes from the prior download, retries
online and tests the Git fallback with a missing or damaged cache. The second
command covers upgrades, legacy clients, interrupted writes, damaged backups,
custom hooks and independent worktree caches. The hook tests also rebase a
DB edit with `--merge` and `--apply`, including after upgrading an old client.
They expect no download, cache restore or record change during replay.
With the HEAD reflog disabled, the tests replay local and remote branches,
tags and unreferenced commits. They also quit on the first conflict or an
interactive break and verify manual sync on the same checkout. After an
up-to-date pull they test both tracked changes and an untracked file from
the previous Release. A new worktree must sync on its first checkout.
The third command tests pinned previews, retrying a failed fork download
and rejecting push drift before a Release exists. It substitutes a local
GitHub CLI fixture. The fourth command runs the full suite.
Expect `OK`. Git versions without object-ID translation can skip that
compatibility test. The separate `verify_distribution.py` program needs a
disposable GitHub Actions checkout and deliberately edits a DB file.

## Builds and availability

This is initial migration work for Phase 1. Keep updating the tracked DB
while testing external distribution. Phase 2 would pause tracked updates
and keep the last snapshot. Phase 3 could remove it after a separate decision.
See the [checks before changing phases](../../docs/db-sync-updates.md#decide-separately-when-to-change-phases).

The **Parser Distribution** workflow rebuilds all eight supported game versions
from source on Windows. The bundle also carries that commit's tracked `.beta`
and `.ptr` preview snapshots. The build uses the contributor format and US
Central time for phase dates. To reproduce rolling in-game event calendars
such as the Wanderer's Festival, the distribution build evaluates the calendar
at the committer time of the last change to that flavor's tracked
`db/<flavor>/NameDB.lua`. A shallow CI checkout obtains that revision's date
from the source commit's file history. The packager keeps the Parser's XML
and current LF Lua output byte for byte. Only old Lua files checked out
with CRLF need their embedded LF converted to CRLF. A later rebuild
must still match the tracked DB byte for byte. The weekly Release tag uses the
source commit's own date, so several builds can share a calendar snapshot.

For pre-Wrath achievements, Parser assigns some
internal criterion IDs in traversal order. The build reuses their Git numbering
only after matching the generated criteria, references and translations.
Build logs list differences from the tracked checkout.
A public build must match the tracked files byte for byte. When they differ,
the workflow lists the paths and stops before uploading. A read-only PR build
can still offer a preview for contributors working on a DB update.
Cross-platform verification also requires matching Git files on pushes and
manual runs, even while the public Release is pending.
The developer bundle uses the standard Retail configuration. Player releases
use the separate Release workflow and its simplified Retail configuration.

Each upstream push to `master` or `CI-test` builds its tip. The same two files
are available for seven days in `db-bundle-<object-format>-<full-commit-ID>` on Actions.
Trusted builds also publish the ZIP and manifest digests in the run's artifact
metadata so the public publisher can verify both files independently.

The [DB repository](https://github.com/ATTWoWAddon/AllTheThings-DB/releases)
groups new builds in **one Release per UTC ISO week**, tagged `db-YYYY-Www`.
The source commit's **committer timestamp** determines its week. A rebuild next
month still belongs to its original week. Each new build adds two files as
soon as it is ready. Builds from the same week share the Release.

- `db-<object-format>-<full-commit-ID>.zip` contains that commit's `db/`.
- `db-<object-format>-<full-commit-ID>.sha256` contains a SHA-256 checksum for
  each file. The sync tool checks both the file list and the file contents.

For example, a SHA-256 source repository uses `db-sha256-<64-hex-ID>.zip`.
A SHA-1 repository uses `db-sha1-<40-hex-ID>.zip`. The DB repository can use a
different Git object format from the source repository. The sync client also
reads the earlier `db-<commit-ID>` Releases and historical `db-artifacts`
assets. Run `--update-hook` from the updated client once per clone so an
already installed hook can find weekly Releases.

### After a source repository changes object format

New builds use the source checkout's native Git format and full commit ID.
In a SHA-256 checkout, the client can also find a previously published SHA-1
build if the local Git repository supplies a compatibility ID for the same
commit. Git's object map establishes this relationship. A rewritten history
without such a mapping needs a verified build for the new ID. The checksum of
each downloaded file remains SHA-256 under either Git object format.
[Git object format transition](https://git-scm.com/docs/hash-function-transition)

Pull requests produce a test bundle. If publication is delayed, automatic
sync tries Actions, the worktree cache and finally Git. Once the workflow
is on `master`, maintainers can use
**Actions → Parser Distribution → Run workflow** on `master` with `target_sha`
to rebuild an earlier reachable commit that uses the supported Parser layout.
Commits between push tips may need this step. The separate DB publisher also
supports manual publication of a trusted build.

### File checksums

All DB files use SHA-256, independently of the Git object format. The
`.sha256` extension, the `file_hash_algorithm` field in `att-db-sync.json`
and the build receipt all identify the same algorithm. An unsupported
algorithm stops the sync without replacing the DB or record, even with
`--force`.

The receipt format is
`db-proof-<object-format>-<commit-ID>-sha256-<zip-digest>-<manifest-digest>`.
The last two digests verify the whole ZIP and manifest separately.

## Automatic sync on commit checkout

Enable the hook once from a checkout of this version or later.

| macOS / Linux | Windows PowerShell or Command Prompt |
| --- | --- |
| `.contrib/db-sync/sync-db.sh --install-hook` | `.\.contrib\db-sync\sync-db.cmd --install-hook` |

This installs only `post-checkout` and the Bash and PowerShell clients in the
clone’s common Git directory. Use `--check-hook` and `--update-hook` from
a reviewed checkout to update an installed client. Existing records remain
usable for edit protection. The next eligible download populates the cache. To refresh an
already installed Release, run `--source repo` followed by `--source release`.
A normal `git switch` or `git checkout <commit>` then starts automatic sync for the
new `HEAD`, including when the destination commit predates the sync tools.
Each linked worktree tracks its own installed DB. A shallow clone works when
the target commit has been fetched. File checkouts such as `git checkout -- db/file.lua` keep the
version explicitly restored by Git.

During a rebase the temporary checkout must stay clean for Git to replay DB
changes. The updated client skips downloads and cache restores for both
`git rebase --merge` and `git rebase --apply`. Update an existing installation
with `--update-hook` first. If an external DB already differs from Git, save
edits and restore it with `--source repo` before starting. This guard covers
the DB client. A partial clone can still fetch Git objects needed for replay.

`git rebase --apply target topic` can call the hook before Git creates its
state directory. Only the hook checks the last HEAD reflog message. A
manual auto sync still skips an active rebase. After `git rebase --quit`,
resolve any remaining conflicts and run the installed client without
arguments. A stale start message cannot block that command.

Without a HEAD reflog, `ORIG_HEAD` may name a remote tip, a tagged commit
or a commit with no refs at all. It can also survive a completed rebase
or an up-to-date `git pull --ff-only`. If the tracked DB is clean and Git
detaches HEAD with `ORIG_HEAD` present, the hook prints `No HEAD reflog`
and leaves the DB, cache and sync record untouched. Untracked files alone
cannot rule out a rebase. Wait for Git to finish and [sync manually](../../docs/db-checkout-sync.md#manual-sync-after-a-rebase).
Branch checkouts, new worktrees and switches that carry tracked DB changes
still use the normal verification and edit protection.

Automatic sync also leaves a sparse worktree alone if Git marks every DB
entry as excluded. A manually deleted file still triggers edit protection.
To include the DB, run `git sparse-checkout add db` and then sync manually.

If you previously set `core.hooksPath` to `.githooks` for ATT, run the installer
to migrate that setup. If you use custom hooks, the installer prints the path to
the installed `post-checkout` handler. Call that handler with `"$@"` from your
existing `post-checkout` to pass Git’s checkout arguments through.

When Git refuses a switch because it would overwrite a file, `HEAD` stays on the
original commit and Git cannot invoke `post-checkout`. This can happen after
installing a cached or historical DB that differs from the tracked files. To
restore the tracked DB on that commit, run the installed client from the clone
root, then retry the switch. From a POSIX shell, run the following command.

```sh
"$(git rev-parse --git-common-dir)/att-db-sync/sync-db.sh" --source repo
```

From Windows PowerShell, use the installed launcher.

```powershell
& (Join-Path (git rev-parse --git-common-dir) 'att-db-sync\sync-db.cmd') --source repo
```

The sync tool checks for local edits before restoring the managed files. Preserve
any edits it reports. Git can complete a checkout even when the hook reports
a verification error. Check the warning or error and the sync record before
using the DB. Retry later with the sync command. There are no `post-merge` or `post-rewrite` hooks.
After a pull, merge, rebase or amend, sync manually once a build exists for the
resulting commit.

A local-only commit has no public build. Creating a commit leaves the DB
alone. Checking it out later may select an older download. Use `--source repo`
to restore the DB you committed. Changes to Parser inputs still need a build.

See the [shallow checkout experiment](../../docs/db-checkout-sync.md) to reproduce
the historical failure and verify automatic downloads against public manifests.
