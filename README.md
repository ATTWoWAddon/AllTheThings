<img align="right" width="180" height="180" src="https://wago-addons.ams3.digitaloceanspaces.com/thumbnails/GCM2L2Lxz2AObRXu404Oggp5zcjhBYp01XCXffPQ.png">

[![Stable Release Date](https://img.shields.io/github/release-date/ATTWoWAddon/AllTheThings?logo=github&label=Released&cacheSeconds=600)](https://github.com/ATTWoWAddon/AllTheThings/releases)
[![Build Status](https://github.com/ATTWoWAddon/AllTheThings/workflows/Release/badge.svg)](https://github.com/ATTWoWAddon/AllTheThings/actions?workflow=Release)
[![Stable Release](https://img.shields.io/github/v/release/ATTWoWAddon/AllTheThings?logo=github&label=Stable)](https://github.com/ATTWoWAddon/AllTheThings/releases)
![GitHub commits since latest release](https://img.shields.io/github/commits-since/ATTWoWAddon/AllTheThings/latest?logo=github)
<br>
[![GitHub Issues or Pull Requests](https://img.shields.io/github/issues/ATTWoWAddon/AllTheThings?logo=github&label=Issues)](https://github.com/ATTWoWAddon/AllTheThings/issues)
![GitHub Commit Activity](https://img.shields.io/github/commit-activity/m/ATTWoWAddon/AllTheThings?logo=github&label=Activity&cacheSeconds=600)
<br>
[![Discord](https://img.shields.io/badge/Discord-%235865F2.svg?&logo=discord&logoColor=white)](https://discord.gg/allthethings)
[![Patreon](https://img.shields.io/badge/Patreon-F96854?&logo=patreon&logoColor=white)](https://www.patreon.com/allthethings)
[![Twitch](https://img.shields.io/badge/Twitch-%239146FF?logo=twitch&logoColor=white)](https://www.twitch.tv/crieve)
[![Battle.Net API](https://img.shields.io/badge/Blizzard%20API-4381C3?logo=battledotnet&logoColor=white)](https://develop.battle.net/)
[![Visual Studio Code](https://img.shields.io/badge/Visual%20Studio%20Code-0078d7.svg?&logo=visual-studio-code&logoColor=white)](https://code.visualstudio.com)
[![Lua](https://img.shields.io/badge/lua-%232C2D72.svg?&logo=lua&logoColor=white)](https://lua.org)
<br>
[![CurseForge](https://cf.way2muchnoise.eu/267285.svg)](https://www.curseforge.com/wow/addons/all-the-things)
![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/ATTWoWAddon/AllTheThings/total?logo=github&label=Downloads&cacheSeconds=600)
[![GitHub](https://img.shields.io/badge/github-%23121011.svg?style=&logo=github&logoColor=white)](https://github.com/ATTWoWAddon/AllTheThings)
[![CurseForge](https://img.shields.io/badge/CurseForge-%23F16436?logo=CurseForge&logoColor=black)](https://www.curseforge.com/wow/addons/all-the-things)
[![Wago.io](https://img.shields.io/badge/Wago.io-%231e1e1e)](https://addons.wago.io/addons/allthethings)

<br>

# AllTheThings
Do you find yourself completing old content just so that you can get literally everything for your Collections? Say no more! ALL THE THINGS will help you with your endeavor by giving you the ability to track your completion for everything.

## Features
- Supports tracking of Achievements, Quests, Appearances, Mounts, Pets, Toys, Titles, Decor, and much more.
- Primary Collections Window is movable and resizable.
- Auto Minilist
- Datatext Support
- Multiple Database modules to keep the addon from having to access the Blizzard API.
- Filters to allow you to customize the addon to your preferences.
- Extra tooltip information (Models, Icons, Descriptions, etc.).
- Fanfare music when you learn anything new.

## Release Schedule
There are two release types: alpha builds and official releases.
- Alpha Build
    - Released at 7:00 UTC every day.
- Official Release
    - Scheduled every Sunday.
    - Expected to be updated on the first day of any major WoW update, with frequent releases in the following days.

The git version is not a release, but it is still supported.

## Why do I need this addon?
- Ability to see what items you are missing from your collection in a more presentable way than Blizzard's UI.
- The UI has information on quests, vendors, rares, dungeons and raids, world events, and more.

## Problem? Suggestion?
If you just updated and are getting tons of errors, completely close your game and then reopen it. Updating addons while the game is running can cause problems!

- [Discord](https://discord.gg/allthethings)
- [Issues](https://github.com/ATTWoWAddon/AllTheThings/issues)
- [FAQ](https://legacy.curseforge.com/wow/addons/all-the-things/pages/f-a-q)
- [WAGO.io](https://addons.wago.io/addons/allthethings)

## Contributors
Thank you to the contributors for the work they do and the users who have submitted suggestions and bugs in Discord or on the forums! View and follow [our contributors here](https://github.com/ATTWoWAddon/AllTheThings/graphs/contributors)!

### DB sync for contributors

**Windows and macOS are in Beta. Linux is unverified.** A normal clone
includes `db/`. Players using the packaged addon can skip this section.

This is **initial preparation for Phase 1**. Keep updating the tracked `db/`.
Phase 2 would pause updates and retain those files. Removing them in Phase 3
would require a separate decision. The editable sources in `.contrib/.db/`
stay in Git. See the [workflow update guide](docs/db-sync-updates.md)
and its [Traditional Chinese edition](docs/db-sync-updates.zh-TW.md).

[English guide](docs/db-checkout-sync.md) · [Traditional Chinese guide](docs/db-checkout-sync.zh-TW.md) · [DB sync reference and local tests](.contrib/db-sync/README.md)

<details>
<summary>Set up DB sync and test a checkout step by step</summary>

#### 1. Check your tools

Run `git --version`. Use Git 2.36+ to restore the tracked DB. Public Release
downloads work without Python, GitHub CLI or a GitHub login.

| Platform | What you need |
| --- | --- |
| Windows 10 (1803+) / 11 · Beta | Install Git for Windows if needed. It includes Bash. Windows provides PowerShell 5.1, `curl.exe`, JSON, ZIP and SHA-256 support. |
| macOS · Beta | Use the system Bash, `curl`, `unzip` and `shasum`. macOS 15+ includes `jq`. On older versions check for `jq`. If Git is missing, run `xcode-select --install`. |
| Linux · Unverified | Check for Bash 3.2+, `curl`, `jq`, `unzip` with ZipInfo and either `sha256sum` or `shasum`. Packages vary by distribution. |

#### 2. Create a disposable test clone

Use a terminal with [GitHub SSH access](docs/github-ssh-login.md). This shallow
clone downloads the DB and tools for the trial. For an existing clone with
the tools, start at its root and save any work in `db/` before continuing.

```sh
git clone --depth=1 --filter=blob:none --no-tags --sparse --branch CI-test git@github.com:ATTWoWAddon/AllTheThings.git att-db-demo
cd att-db-demo
git sparse-checkout set --cone .contrib/db-sync .githooks db tests/db_sync
git status --short
git rev-parse HEAD
```

Expect a clean status and a full commit ID. Check that this ID has a ZIP and
a checksum manifest in the [weekly Releases](https://github.com/ATTWoWAddon/AllTheThings-DB/releases).
If the build is pending or blocked, the tracked DB still works. For a real
download test, use the [published snapshot example](.contrib/db-sync/README.md#test-a-published-snapshot-while-the-tip-is-unavailable)
in place of step 3, then return to this clone for step 4.

#### 3. Restore Git, download the Release and check the result

Choose one block. Keep that terminal open for the remaining steps.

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

**macOS or Linux, from Bash or zsh**

```sh
dbsync=./.contrib/db-sync/sync-db.sh
"$dbsync" --source repo
git status --short -- db
"$dbsync" --source release
jq '{channel, commit, artifact_commit, release_tag}' "$(git rev-parse --git-path att-db-sync.json)"
git rev-parse HEAD
```

The Git restore should leave `git status --short -- db` empty. After download,
expect `channel` to be `release` and `commit` to match `git rev-parse HEAD`.
The tool checks the file list and SHA-256 hashes before installation.

#### 4. Enable automatic downloads if desired

| Action | Windows PowerShell | Bash or zsh |
| --- | --- | --- |
| Install or update once per clone | `& $dbsync --install-hook` | `"$dbsync" --install-hook` |
| Compare against this copy | `& $dbsync --check-hook` | `"$dbsync" --check-hook` |
| Update and keep Git settings | `& $dbsync --update-hook` | `"$dbsync" --update-hook` |
| Roll back the client offline | `& $dbsync --rollback-hook` | `"$dbsync" --rollback-hook` |
| Sync now | `& $dbsync` | `"$dbsync"` |
| Return to Git | `& $dbsync --source repo` | `"$dbsync" --source repo` |

Only `post-checkout` is installed. The next commit or branch checkout triggers
a sync. File-only checkouts leave the restored file alone. If you already
use custom hooks, follow the installer's instructions.

The updated client skips the temporary checkout during `git rebase`, including
`--merge` and `--apply`. It leaves the DB and offline cache alone. If the
installed DB differs from Git, save local edits and run **Return to Git**
before rebasing. Afterward, use **Sync now** when the new commit has a build.
Automatic sync also skips a sparse worktree that excludes all of `db/`.

Without a HEAD reflog, a clean detached checkout can look like the start of
a rebase, even when replaying a remote branch, tag or commit ID. If you see
`No HEAD reflog`, wait for Git to finish and use **Sync now**. This also
applies if the previous Release left only untracked files. Switching to a
branch still syncs automatically.

After `git rebase --quit`, clear any remaining conflicts and use **Sync now**.
The last reflog entry may still say the rebase started. It no longer blocks
a manual sync. For older commits, use the [installed launcher](docs/db-checkout-sync.md#manual-sync-after-a-rebase).

**Updating an existing hook?** A new DB alone needs no reinstall. Pulling
changes leaves the installed copy in place. Run `--check-hook` from a
reviewed copy. A match returns `0`. A different or missing client returns
`2`. For a different client, run `--update-hook` and check again. For a
missing client, use `--install-hook`. Stop on errors (`1`).

If an update causes problems, `--rollback-hook` restores the previous verified
native client for this clone and all linked worktrees. It leaves the DB and
cache alone. A fresh install has no previous version. See [the update guide](docs/db-sync-updates.md#update-an-installed-client)
for older checkouts and recovery.

Automatic sync tries the current commit’s **Release → Actions → last verified
download in this worktree → Git files at HEAD**. A warning identifies the
fallback. A cached DB can belong to a different commit. Look for `channel`
set to `cache` and compare `artifact_commit` with `commit`. Run **Sync now**
again once the build is online. A bad download fails verification. Explicit
`--source release` and `--source actions` never substitute another source.

To inspect a PR build, sign in with GitHub CLI and run the client with
`--source actions --repo ATTWoWAddon/AllTheThings --run-id RUN_ID` at the
PR commit. Replace `RUN_ID` with the numeric ID from its Actions URL.
The preview stays out of the offline cache. Run `--source repo` to restore Git,
or omit `--run-id` to look for an eligible Actions build.

#### 5. Run local tests

- **Repeat a switch.** Run the step 3 block again without `--force`. The
  Git copy should be clean again and the final record should show `release`.
- **Check rebase and preview handling.** The [offline regression tests](.contrib/db-sync/README.md#f-run-the-optional-offline-regression-tests)
  replay a DB edit, test manual sync after `git rebase --quit`, switch commits
  after a no-op pull with reflogs disabled and check that an explicit preview
  never replaces the last eligible download.
- **Test a client update.** After installation, run `--check-hook`,
  `--update-hook` and `--check-hook` from the same copy. All three should
  succeed without downloading a DB or displacing a backup. To exercise two
  versions offline, follow [the rollback test](.contrib/db-sync/README.md#e-test-a-client-update-and-rollback-offline).
- **Check automatic sync.** In the disposable clone, after installing the hook,
  run the following commands. The historical commit has a published DB.

```sh
git fetch --depth=1 --no-tags origin 9409e49e2ccc574420d0df5c50c3bf208fa909a0
git switch --detach FETCH_HEAD
git switch CI-test
git status --short -- db
```

Expect a sync message for each checkout and no final DB changes.

**Try an offline sync.** After a successful Release download, run **Return
to Git**, disconnect the test clone from the network and run **Sync now**.
Inspect the record as in step 3. Expect a warning and `cache`. Reconnect
and run **Sync now** again. Expect `release`.

Git may warn about leaving the historical commit behind in this shallow
clone. If Git blocks a switch because an installed DB differs from Git,
save any local edits and run **Return to Git** before retrying. A successful
checkout alone does not confirm that the hook installed a matching build.
For local edit protection, offline regression tests and recovery commands,
see [local test cases](.contrib/db-sync/README.md#local-test-cases).

</details>

## Special Thanks
- AmiYuy -- Has helped many times with different aspects of the addon.
- Sweetlie -- Helped with models for the addon.
- Gello -- Helped us to get NPC localization.
- Breanni -- Allowing us to use notes from [WarcraftPets website](https://www.warcraftpets.com).
- DeadSerious -- Winner of our Logo Contest, Primary Artist for all Branding for ATT & Crieve's Twitch channel.
- BigBlaris - Verifying drops, testing.
- Kawna -- Does artwork to help out with the project.
- Nightswifty -- Added ATT information to a [wowhead guide](https://www.wowhead.com/transmogrification-overview-frequently-asked-questions).

## Other Recommended Addons

- [Can I Mog It?](https://www.curseforge.com/wow/addons/can-i-mog-it) -- Great addon that adds tooltip info for appearances and overlays for vendors, bags, etc.
- [Rematch](https://www.curseforge.com/wow/addons/rematch) -- The best pet journal replacement there is. Many many features.
- [LastSeen](https://www.curseforge.com/wow/addons/lastseen) -- Addon that helps track the last time you saw an item. (this is helpful for collectors that have collector friends... Or a Discord. :D)

## Support Us
You can donate to our [Patreon here](https://www.patreon.com/allthethings)!
