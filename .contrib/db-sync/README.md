# Commit-matched DB sync

The `db/` directory in a normal clone is ready to use. To try the Windows CI
build for your current `HEAD`, run the command below from the repository root.
Python 3.8 or newer is required. Public downloads work without a GitHub login.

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

Actions downloads require an authenticated GitHub CLI (`gh`). Use `--repo
OWNER/REPO` or `ATT_DB_REPOSITORY=OWNER/REPO` to query a repository first. The
other candidates are `origin`, `upstream` and `ATTWoWAddon/AllTheThings`. To
inspect a specific run, including a pull request, use `--source actions
--repo OWNER/REPO --run-id RUN_ID` from the commit built by that run.

## Builds and availability

The **Parser Distribution** workflow rebuilds all eight supported game versions
from source on Windows. The bundle also carries that commit's tracked `.beta`
and `.ptr` preview snapshots. The build uses the contributor format and US
Central time for phase dates. For pre-Wrath achievements, Parser assigns some
internal criterion IDs in traversal order. The build reuses their Git numbering
only after matching the generated criteria, references and translations.
Build logs list differences from the tracked
checkout. During Phase 1, contributors continue to update the repository DB.
A public build must match the tracked files byte for byte. When they differ,
the workflow lists the paths and stops before uploading. A read-only PR build
can still offer a preview for contributors working on a DB update.
The developer bundle uses the standard Retail configuration. Player releases
use the separate Release workflow and its simplified Retail configuration.

Each upstream push to `master` or `CI-test` builds its tip. The normal public
download location is the [Database Artifacts prerelease](https://github.com/ATTWoWAddon/AllTheThings/releases/tag/db-artifacts).
Each commit has two assets.

- `db-sha1-<full commit ID>.zip` contains the files inside `db/`.
- `db-sha1-<full commit ID>.sha256` lists the SHA-256 digest of every file.

GitHub allows up to 1,000 assets per release. At 990 assets, new pairs go to a
prerelease named `db-artifacts-YYYY-Www` using the commit's UTC ISO week. If
that release also reaches the threshold, the next location adds the SHA's
first hex digit. Existing pairs keep their URLs, including a pair that needs
its missing file restored. The downloader discovers all three locations.
Overflow tags point at the original DB tag's commit and are marked as
prereleases. [GitHub release limits](https://docs.github.com/en/repositories/releasing-projects-on-github/about-releases#storage-and-bandwidth-quotas)

The same two files are available for seven days as the Actions artifact
`db-bundle-sha1-<full commit ID>`. Pull requests produce a test bundle.
A missing or delayed artifact leaves the current DB available. Retry later or
use `--source repo`. Once the workflow is on `master`, maintainers can use
**Actions → Parser Distribution → Run workflow** on `master` with `target_sha`
to rebuild a specific reachable commit that uses the supported Parser layout.
Older commits between push tips may need this step. Published assets are keyed
by the full commit ID. A retry verifies existing assets before adding a missing
file from the pair.

## Optional checkout hook

Run `git config core.hooksPath .githooks` once per clone to enable automatic
sync after a branch or commit checkout. Checking out individual files skips the
hook so you can restore tracked data. If the clone already has custom hooks, integrate
`.githooks/run-db-sync` into that setup. Git for Windows provides the hook
shell. The hook prefers `py -3` on Windows and otherwise looks for Python 3.

After a pull, merge, or rebase, run the manual command to sync the resulting
commit. When an asset is delayed, a download fails, or local files have changed,
the hook reports the problem and lets checkout finish. You can retry manually.
