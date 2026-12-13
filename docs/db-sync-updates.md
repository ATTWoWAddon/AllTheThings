# Update the DB distribution workflow

English · [Traditional Chinese](db-sync-updates.zh-TW.md)

**This is initial migration work for Phase 1.** Keep updating `db/` in
the main repository. Test the Windows build, weekly Releases and checkout
hook alongside it. A successful test or workflow update does not move the
project to the next phase. The proposed pause and possible removal apply
only to generated `db/` files. Editable inputs in `.contrib/.db/` stay in Git.

[Update a client](#update-an-installed-client) · [Roll out a workflow change](#roll-out-a-workflow-change) · [Recover](#recover-from-a-failed-update) · [Migration phases](#decide-separately-when-to-change-phases)

## What needs an update?

| Change | Contributor action |
| --- | --- |
| A new DB for a commit | Run the sync client again. The installed hook can stay in place. |
| A CI or publisher fix with the same filenames, checksums and lookup rules | No local update. Maintainers verify a new run. |
| A change to download lookup, verification, fallback or hook behavior | Update the installed client once per clone. Manual users can run the new client directly. |
| A change older clients cannot read | Check the migration notice for the supported client revision, transition period and recovery instructions. |

A local `git commit` leaves the installed DB alone. If you switch back to an
unpublished commit, automatic sync may use a previous download. Choose
`--source repo` to use the DB you committed. A change to Parser inputs alone
still needs a build. Once a matching build is available, sync again. Pushing
does not trigger `post-checkout`.

## Update an installed client

The installer copies the client into the common Git directory. Pulling new
files or switching commits does not replace that copy. Linked worktrees
share the executable files. Each worktree keeps its own `att-db-sync.json`
and `att-db-sync/last-good`. The record identifies the installed DB.
It has no client version field.

### 1. Choose a trusted client revision

Work from the root of the clone you want to update. Save local edits and
finish any running syncs in its linked worktrees. Keep the last working
client revision available for rollback. Check the commit and review local
changes before running the installer.

```sh
git rev-parse HEAD
git status --short -- .contrib/db-sync db
git config --show-origin --get core.hooksPath
```

If `core.hooksPath` is unset, the last command prints nothing and returns
a nonzero status. Keep any custom hook configuration. When the target
checkout already contains the reviewed client, go to step 2.

**Optional for older checkouts.** Fetch the tools in a separate, shallow
clone. The example uses the current `CI-test` trial. Check the
printed commit against the reviewed update before using it. Stay in the
original clone and change `src` in step 2 to `../att-db-tools/.contrib/db-sync`.

```sh
git clone --depth=1 --filter=blob:none --no-tags --sparse --branch CI-test git@github.com:ATTWoWAddon/AllTheThings.git ../att-db-tools
git -C ../att-db-tools sparse-checkout set --cone .contrib/db-sync
git -C ../att-db-tools rev-parse HEAD
```

### 2. Install and compare the files

Choose one block. The list below matches the current [hook installer](../.contrib/db-sync/install-hook.sh).
When testing another revision, check its file list. The installer also
generates the checkout handler. It leaves the DB, sync record and cache alone.

**Bash or zsh**

```sh
(
  set -eu
  src=.contrib/db-sync
  dst="$(git rev-parse --path-format=absolute --git-common-dir)/att-db-sync"
  "$src/sync-db.sh" --install-hook
  for file in cache-db.sh fetch-db.sh install-hook.sh sync-db.ps1 sync-db.cmd sync-db.sh; do
    cmp "$src/$file" "$dst/$file"
  done
  test -x "$dst/hooks/post-checkout"
  echo "Installed client matches the source."
)
```

**Windows PowerShell**

```powershell
$src = './.contrib/db-sync'
$dst = Join-Path (git rev-parse --path-format=absolute --git-common-dir) 'att-db-sync'
& (Join-Path $src 'sync-db.cmd') --install-hook
if ($LASTEXITCODE -ne 0) { throw 'Hook installation failed' }
foreach ($file in 'cache-db.sh','fetch-db.sh','install-hook.sh','sync-db.ps1','sync-db.cmd','sync-db.sh') {
    $expected = Get-FileHash -LiteralPath (Join-Path $src $file) -Algorithm SHA256 -ErrorAction Stop
    $actual = Get-FileHash -LiteralPath (Join-Path $dst $file) -Algorithm SHA256 -ErrorAction Stop
    if ($actual.Hash -ne $expected.Hash) { throw "Different file: $file" }
}
if (-not (Test-Path -LiteralPath (Join-Path $dst 'hooks/post-checkout') -PathType Leaf)) {
    throw 'Missing checkout handler'
}
'Installed client matches the source.'
```

### 3. Check the hook and DB separately

After `Installed client matches the source.` appears, check
`git config --get core.hooksPath`.
For a managed installation it points to `att-db-sync/hooks` under the common Git
directory. If the installer kept a custom configuration, have the existing
`post-checkout` call the printed handler once with `"$@"`. Do not replace other hooks.

On a published commit, use the **installed** launcher under the common Git
directory, `att-db-sync/sync-db.sh` or `att-db-sync/sync-db.cmd`. Run it with
`--source repo` and then `--source release`. The second command downloads a
fresh copy even if the same Release was previously installed. In the
[sync record](db-checkout-sync.md), expect `channel` to be `release` and
`commit` to match `git rev-parse HEAD`. Verify `artifact_commit` against the
published build. Test a real commit switch in a disposable clone. A successful
checkout alone does not prove the hook synchronized the DB.

## Roll out a workflow change

Maintainers can update the workflows independently of the installed client
while the data format stays compatible. Keep the existing Parser and player
packaging workflows separate.

### 1. Identify the affected components

| Component | What to check before changing it |
| --- | --- |
| [Parser Distribution](../.github/workflows/ParserDistribution.yml) in the main repository | The workflow path and identity, `windows-latest` runner for the Windows `build` job, trusted events, bundle name, receipt and seven-day retention. |
| [Publish DB](https://github.com/ATTWoWAddon/AllTheThings-DB/blob/main/.github/workflows/publish.yml) on `AllTheThings-DB/main` | [Run validation](https://github.com/ATTWoWAddon/AllTheThings-DB/blob/main/scripts/publish.py), [read-only preparation and release writer](https://github.com/ATTWoWAddon/AllTheThings-DB/blob/main/.github/workflows/publish-one.yml), weekly tag, asset names and both digests. |
| [Sync clients](../.contrib/db-sync/README.md) and installed hook | Release and Actions lookup, archive and file verification, worktree record, cache and older checkouts. |

Record the previous working revisions of both repositories, the DB source
commit, the upstream run ID and the published pair in the PR or release notes.
State whether users need to rerun `--install-hook` and link the tested client
revision. Build tools can come from a newer commit than the DB inputs.
The source commit’s UTC committer date determines `db-YYYY-Www`. Keep the
Git object format separate from the `sha256` file checksum algorithm.

### 2. Update readers before changing the output

For a compatible change, test the affected components and their
interfaces. For a breaking change, announce the affected versions, upgrade
command, overlap period and rollback revision first. Use distinct names for
incompatible output. Do not replace a released pair in place.

For a format change, update the publisher to accept both build formats
and the clients to read both release layouts. Test old and new inputs.
Deploy the updated readers before enabling the new output. Keep the old
path available during the announced overlap. If the publisher cannot distinguish
both formats, stop before enabling the new writer. The current publisher
rejects ambiguous receipts for the same build.

For example, a client moving from `db-<commit-ID>` tags to `db-YYYY-Www`
needs to find a new weekly pair and still install a historical pair. If
only the tag lookup changes, the ZIP contents and manifest can stay the same.

### 3. Validate before and after publication

1. Run the [sync tests](../.contrib/db-sync/README.md#local-test-cases) and, in
   the DB repository, `python3 -B -m unittest discover -s tests`. Use a PR
   preview to inspect differences. A preview cannot authorize publication.
2. For a new workflow revision, push a new commit to upstream `CI-test`.
   This is a **live publication path**. The scheduled publisher can pick up
   a trusted receipt once the Windows build succeeds, even while platform
   verification is running. Check for zero differences from tracked `db/`
   and a single matching bundle and receipt.
3. Check the [weekly Release](https://github.com/ATTWoWAddon/AllTheThings-DB/releases).
   The scheduled publisher checks hourly. For immediate publication, run **Publish DB**
   on `main` with `source_sha` set to the full DB source commit and `run_id`
   set to its trusted upstream run. Verify the public ZIP and manifest against
   the receipt. Retry a partial pair only when the existing file matches.
4. Inspect the actual source sequence in each verification log. If the Release
   was pending on a trusted run, rerun the verification jobs after publication.
   Exercise Git → Actions → Release → Actions → Git without `--force`.
   Test the previous client during the overlap, a historical checkout,
   an offline retry, a damaged cache and a local edit. Record results and
   update both language guides before promoting the change to `master`.

[Re-running a job](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/re-run-workflows-and-jobs)
uses the original event’s commit and ref. To rebuild older data with newer
tools once the workflow is on `master`, [start a new manual run](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/manually-run-a-workflow)
of **Parser Distribution** on `master`. Set `target_sha` to a supported
commit reachable from that branch. Use the target commit for publication.

## Recover from a failed update

- **DB problem.** In Phase 1, save local changes and use `--source repo`.
  This restores the tracked files and keeps the last verified download.
  If verification fails, stop. `--force` cannot bypass integrity checks.
- **Client problem.** From the original clone, run `--install-hook` using
  the last working compatible client, then repeat the checks above. This
  changes the client for all linked worktrees. If it cannot read a newer
  record, keep the record and cache intact and use a compatible client.
- **Workflow problem.** Stop the affected publication path, revert the
  responsible change in its repository and validate a fresh run. Preserve
  the old readers and published assets. Investigate any digest conflict
  before resuming publication.

To reinstall a previous client without changing the target checkout, use
the separate tools clone from step 1. Run
`git -C ../att-db-tools fetch --depth=1 --no-tags origin REV` with the
full trusted commit ID in place of `REV`.
After a successful fetch, run `git -C ../att-db-tools switch --detach FETCH_HEAD`.
Confirm the revision before running the installer from that directory with
the target clone as your working directory.

## Decide separately when to change phases

| Stage | Main repository `db/` | Distribution and recovery |
| --- | --- | --- |
| Phase 1 preparation, current work | Keep tracking and updating the files. | Compare the Windows build with Git. Test Releases, Actions and checkout sync. Git remains a current fallback. |
| Phase 2, proposed | Pause updates. Keep the last tracked snapshot. | Use verified external builds for current data. Label the frozen Git copy as historical. |
| Phase 3, optional | Consider removing the files only after a separate review. | For commits without a tracked DB, provide external recovery and clear offline behavior. Keep historical checkouts usable. |

**Before Phase 2.** The proposal recommends at least three months of regular
Phase 1 operation. Review download failures, parity results, platform coverage
and recovery drills. Count from the start of regular upstream use. This
preparation PR sets no transition date. Address these dependencies before
pausing tracked updates.

- Replace the Git equality check in the [builder](../.contrib/db-sync/build_bundle.py)
  with independent validation of fresh Windows output. Check required
  files per flavor and compare repeat builds of the same inputs. Define how
  to supply `.beta` and `.ptr`, stabilize criterion IDs and date event calendars
  when `NameDB.lua` no longer changes in Git.
- Ensure the publisher can retrieve or reproduce the exact verified build
  without copying a frozen tree. Test missing artifacts and mismatched digests.
- Update clients and tests so `--source repo` clearly identifies the frozen
  snapshot. Never report it as a matching build for a later commit. Rehearse
  restoring tracked updates if the new channel fails.

**Before any Phase 3 removal.** Test fresh clones without `db/`, offline
checkouts with and without a cache, external recovery and switching back to
an older commit. If `--source repo` has no files to restore, it must report
that clearly and keep the existing DB intact. Verify packaging and local
builds without a tracked DB. Announce the migration and rollback plan before
deciding. A Git history rewrite would require a separate decision.
