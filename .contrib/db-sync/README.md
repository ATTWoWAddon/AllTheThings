# Commit-matched DB sync

The `db/` directory in a normal clone is ready to use. To try the Windows CI
build for your current `HEAD`, run the command below from the repository root.
The client and checkout hook run without Python. Public downloads work without
a GitHub login. CI still uses Python for packaging and testing.

- On macOS or Linux, use Git, Bash 3.2 or later, `jq`, `curl`, `unzip` and
  `sha256sum` or `shasum`. In zsh, run the script as shown so its Bash shebang
  takes effect. Avoid sourcing the script into your shell.
- On Windows, use Git for Windows, Windows PowerShell 5.1 and `curl.exe`.
  The `.cmd` launcher runs `sync-db.ps1`. From PowerShell, you can also run
  `.\.contrib\db-sync\sync-db.cmd --source release`. The installer uses
  Git for Windows' Bash to set up the hook.

| Source | macOS / Linux | Windows Command Prompt |
| --- | --- | --- |
| Automatic (Release, then Actions) | `.contrib/db-sync/sync-db.sh` | `.contrib\db-sync\sync-db.cmd` |
| Public GitHub Release | `.contrib/db-sync/sync-db.sh --source release` | `.contrib\db-sync\sync-db.cmd --source release` |
| GitHub Actions | `.contrib/db-sync/sync-db.sh --source actions` | `.contrib\db-sync\sync-db.cmd --source actions` |
| Files from the current Git commit, offline | `.contrib/db-sync/sync-db.sh --source repo` | `.contrib\db-sync\sync-db.cmd --source repo` |

Switch sources by running the command again with the desired `--source`.
The tool records the source, commit and hashes it installed in this worktree.
Switching can replace files installed by a previous sync, even when their
contents differ from Git. Edits, deletions and additional files in `db/` are
protected. Stash or move your work before replacing it intentionally. The
`--force` option discards unstaged DB changes; staged changes must be resolved
first. The script verifies all files before replacing the directory.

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
commit built by that run.

## Builds and availability

The **Parser Distribution** workflow rebuilds all eight supported game versions
from source on Windows. The bundle also carries that commit's tracked `.beta`
and `.ptr` preview snapshots. The build uses the contributor format and US
Central time for phase dates. To reproduce rolling in-game event calendars
such as the Wanderer's Festival, the distribution build evaluates the calendar
at the committer time of the last change to that flavor's tracked
`db/<flavor>/NameDB.lua`. A shallow CI checkout obtains that revision's date
from the source commit's file history. A later rebuild must still match the
tracked DB byte for byte. The weekly Release tag uses the source commit's own
date, so several builds can share a calendar snapshot.

For pre-Wrath achievements, Parser assigns some
internal criterion IDs in traversal order. The build reuses their Git numbering
only after matching the generated criteria, references and translations.
Build logs list differences from the tracked checkout. During Phase 1, contributors continue to update the repository DB.
A public build must match the tracked files byte for byte. When they differ,
the workflow lists the paths and stops before uploading. A read-only PR build
can still offer a preview for contributors working on a DB update.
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
assets. Re-run `--install-hook` from the updated client once per clone so an
already installed hook can find weekly Releases.

### After a source repository changes object format

New builds use the source checkout's native Git format and full commit ID.
In a SHA-256 checkout, the client can also find a previously published SHA-1
build if the local Git repository supplies a compatibility ID for the same
commit. Git's object map establishes this relationship. A rewritten history
without such a mapping needs a verified build for the new ID. The checksum of
each downloaded file remains SHA-256 under either Git object format.
[Git object format transition](https://git-scm.com/docs/hash-function-transition)

Pull requests produce a test bundle. A delayed or missing public asset leaves
the current DB available. Retry later, use the Actions bundle, or choose
`--source repo`. Once the workflow is on `master`, maintainers can use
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

| macOS / Linux | Windows Command Prompt |
| --- | --- |
| `.contrib/db-sync/sync-db.sh --install-hook` | `.contrib\db-sync\sync-db.cmd --install-hook` |

This installs only `post-checkout` and the Bash and PowerShell clients in the
clone’s common Git directory. If you installed the Python hook, run
`--install-hook` again from the updated checkout. The existing worktree sync
records remain usable.
A normal `git switch` or `git checkout <commit>` then fetches the Release for the
new `HEAD`, including when the destination commit predates the sync tools.
Each linked worktree tracks its own installed DB. Run the installer again from a
newer checkout to update the client. A shallow clone works when the target commit
has been fetched. File checkouts such as `git checkout -- db/file.lua` keep the
version explicitly restored by Git.

If you previously set `core.hooksPath` to `.githooks` for ATT, run the installer
to migrate that setup. If you use custom hooks, the installer prints the path to
the installed `post-checkout` handler. Call that handler with `"$@"` from your
existing `post-checkout` to pass Git’s checkout arguments through.

When Git refuses a switch because it would overwrite a file, `HEAD` stays on the
original commit and Git cannot invoke `post-checkout`. This can happen after
installing a historical Release whose DB differs from its tracked files. To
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
any edits it reports. If an artifact is unavailable or fails verification after a
successful checkout, the hook reports it and Git completes the checkout. Retry
later with the sync command. There are no `post-merge` or `post-rewrite` hooks.
After a pull, merge, rebase or amend, sync manually once a build exists for the
resulting commit. A local-only commit has no public build.

See the [shallow checkout experiment](../../docs/db-checkout-sync.md) to reproduce
the historical failure and verify automatic downloads against public manifests.
