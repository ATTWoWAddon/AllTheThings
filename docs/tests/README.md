# Lua regression tests

Run the suites in [`tests/`](../../tests/) with **Lua 5.1** from the repository
root. They read files from your checkout and supply the game APIs and saved
data each case needs. You can run them without WoW, LuaRocks, or a test
framework.

[Find a suite](#find-a-suite) · [Run all suites](#run-all-suites) ·
[Diagnose a failure](#diagnose-a-failure) · [Add a regression](#add-a-regression)

## Run one suite

The commands below use a Unix shell. Start with the player login checks.

```sh
lua5.1 -e 'assert(_VERSION == "Lua 5.1", "Lua 5.1 is required")' &&
    lua5.1 tests/player-names.lua .
```

Replace `tests/player-names.lua` with the file you want to run. The first
argument is the repository root and defaults to `.`. If your Lua 5.1 binary
has another name, substitute it in both commands. A successful run exits
with status zero. Suites print their own case names or assertion counts.

In [player-names.lua](../../tests/player-names.lua), look for
`PASS Forever keeps first and surname while repairing the saved surname realm`
to confirm that login repaired a character whose surname was saved as a realm.
[Walk through that case](TESTING_STRATEGY_DRAFT.md#follow-a-login-regression)
to see the inputs and run it in isolation.

### Export the Information settings inventory

[information-settings.lua](../../tests/information-settings.lua) accepts a second argument.
It writes one CSV row per checked option and fixture after the assertions pass.
The file is overwritten if it exists. This example uses a fresh directory.

```sh
report_dir=$(mktemp -d) &&
    lua5.1 tests/information-settings.lua . "$report_dir/options.csv" &&
    printf 'Report written to %s/options.csv\n' "$report_dir"
```

## Run all suites

Use Bash with `find -print0` and `sort -z`. Like CI, this runs every `.lua`
file under `tests/` sequentially in sorted order, including nested suites.
Each file gets a fresh Lua process because some suites change globals or
Lua's standard library.

```bash
bash <<'BASH'
set -eo pipefail
lua5.1 -e 'assert(_VERSION == "Lua 5.1", "Lua 5.1 is required")'

# Keep filenames intact and count failures in the same subshell as the loop.
find tests -type f -name '*.lua' -print0 | LC_ALL=C sort -z | (
    total=0
    failed=0
    while IFS= read -r -d '' suite; do
        total=$((total + 1))
        printf '\n== %s ==\n' "$suite"
        # Isolate the file list from any suite that reads stdin.
        if ! lua5.1 "$suite" . </dev/null; then
            printf 'FAIL %s\n' "$suite" >&2
            failed=$((failed + 1))
        fi
    done
    printf '\n%d suites, %d failed\n' "$total" "$failed"
    (( total > 0 && failed == 0 ))
)
BASH
```

The command continues after a failing suite. It exits nonzero if discovery
fails, no suites are found, or any suite fails.

### Which changes trigger CI?

[Lua Regression Tests](../../.github/workflows/LuaRegressionTests.yml) runs on
Ubuntu with Lua 5.1 for branch pushes and pull requests touching
`AllTheThings.lua`, `src/**`, `lib/**`, `tests/**`, or the workflow itself.
Changes confined to `docs/tests/` skip this workflow.

Some suites read files outside those paths. If you change only `db/`,
`locales/`, `AllTheThings.toc`, or the Parser exporter, run the relevant suites
locally or use **Actions → Lua Regression Tests → Run workflow** and choose
your branch.

## Diagnose a failure

In Actions, open the **regression** job summary for the filename and exit
code. Expand that file's log group in **Run Lua regression tests sequentially**.
The final **Full Success Check** fails if a suite failed, discovery found no
files, or the test step did not finish successfully. Rerun the named suite
locally against the same checkout.

| Symptom | What to check first |
| --- | --- |
| A source file cannot be opened | Check the working directory and root argument. A sparse checkout may omit [database files](../../db/), [locales](../../locales/), or the [Parser export source][export]. |
| A source section cannot be found or compiled | Check the suite's `find` or `match` against the current source. Moving a comment can break an extraction even if the function still works. |
| A call encounters `nil` | Check which APIs, globals, and callbacks the fixture provides for that client. A missing API may be intentional in a fallback case. |
| A result differs | Read the case inputs, then compare the actual return value, saved record, or recorded calls with the expected behavior. Check the first failure even when the suite continues. |

For example, [player-names.lua](../../tests/player-names.lua) collects failed cases and
prints tracebacks at the end. [toc-files.lua](../../tests/toc-files.lua) can list several
missing files together. Other suites may stop at the first error. CI runs
the next suite in a fresh process in each case.

## Find a suite

Choose the behavior you changed. The links in the right column point to the
relevant production files. CI discovers suites from disk independently of this
index.

[Characters](#character-identity-and-messages) · [Tooltips](#tooltips-and-settings) ·
[Quests, pets, and professions](#quests-pets-and-professions) ·
[Data](#data-and-caches) · [Profiles](#profiles-and-windows) ·
[APIs and loading](#apis-and-addon-loading)

### Character identity and messages

| Suite | Behavior and source |
| --- | --- |
| [player-names.lua](../../tests/player-names.lua) | [Name APIs][api], [display text][base], [login storage][startup], and [character caches][character] preserve full names, realms, and collection data. |
| [player-name-consumers.lua](../../tests/player-name-consumers.lua) | [Titles][titles], [tooltip previews][preview], [master looter selection][raid], and [auction ownership][auctions] use the complete player name. |
| [character-names.lua](../../tests/character-names.lua) | [Tooltip rows][info] use the [character formatter][character] to hide the local realm. [Summary synchronization][account] preserves identity across updates. |
| [linked-character-identifiers.lua](../../tests/linked-character-identifiers.lua) | [Account Management][account] rebuilds stale identifiers before AutoSync, including after an alt logs in. |
| [character-whispers.lua](../../tests/character-whispers.lua) | [Account messages][account] preserve sender identity through link migration, authorization, chunking, acknowledgements, and queue cancellation. |
| [social-player-addresses.lua](../../tests/social-player-addresses.lua) | [Social requests and replies](../../src/Modules/Social.lua) target the intended regional or cross-realm character. |

### Tooltips and settings

| Suite | Behavior and source |
| --- | --- |
| [character-tooltip.lua](../../tests/character-tooltip.lua) | [Known By, Completed By, and Useful For][info] group characters and check eligibility using [skill data](../../db/Standard/ReferenceDB.lua). [Profession ranks][account] survive synchronization. |
| [information-settings.lua](../../tests/information-settings.lua) | [Information controls][info] reflect [defaults and profile changes][settings], handle late registrations, and gate [tooltip processing](../../src/Modules/Tooltip.lua). |
| [information-achievements.lua](../../tests/information-achievements.lua) | [Achievement IDs and source quest notices][info] follow the selected client flavor. |
| [information-binding.lua](../../tests/information-binding.lua) | [Binding labels][info] use item links, explicit metadata, or fallbacks for unloaded items. |
| [information-pets.lua](../../tests/information-pets.lua) | [Owned Pets rows][pets] handle journal order, missing stats, and an empty collection. |
| [information-prerequisites.lua](../../tests/information-prerequisites.lua) | Tooltips list required quests only until enough of them are completed, and say how many are left when any of them count. |
| [information-quests.lua](../../tests/information-quests.lua) | Reading [quest text][quests] restores the previous log selection. [Lore][info] and Objectives can be toggled independently. |
| [preset-filters.lua](../../tests/preset-filters.lua) | [Presets](../../src/Settings/Pages/Start.lua) keep their item filters when Debug or Account Mode is toggled or the profile loads again, and Restore brings back the previous ones. |
| [tracked-thing-parents.lua](../../tests/tracked-thing-parents.lua) | [Tracking settings][settings] retain a child's preference while its parent is disabled. |

### Quests, pets, and professions

| Suite | Behavior and source |
| --- | --- |
| [quest-chain-starters.lua](../../tests/quest-chain-starters.lua) | [Quest Chain][quests] includes starter items and the quests needed to obtain them across layouts. |
| [quest-items.lua](../../tests/quest-items.lua) | The [quest item button](../../src/UI/Quest%20Items.lua) picks an available item for an objective and respects combat restrictions in the frame fixture. |
| [warband-cache.lua](../../tests/warband-cache.lua) | [Warband scans](../../src/Modules/WarbandCache.lua) exclude repeatable, account-wide, and already attributed quests. |
| [auction-vendor-prices.lua](../../tests/auction-vendor-prices.lua) | The [Auctions window](../../src/UI/Windows/Auctions.lua) applies its price limits, and Hide Overpriced Vendor Items only limits what a vendor sells to everyone for gold. |
| [battle-pet-coords.lua](../../tests/battle-pet-coords.lua) | The [Battle Pets window][pet-window] combines coordinates from sources and NPCs without duplicates or changes to the source records. |
| [battle-pet-progression.lua](../../tests/battle-pet-progression.lua) | [Pet collection rules][pets] apply Max Copies and Max Level & Rare settings, and rows show the progress. |
| [retail-profession-ranks.lua](../../tests/retail-profession-ranks.lua) | The [Tradeskills window](../../src/UI/Windows/Retail/Tradeskills.lua) [schedules refreshes][callback] for personal ranks, ignores other players' views, and handles missing recipe APIs. |
| [auction-variants.lua](../../tests/auction-variants.lua) | The [Auctions window](../../src/UI/Windows/Auctions.lua) keeps a price for each appearance which shares an item ID, and Buy All only accepts the appearance of its row. |
| [auction-learned-rows.lua](../../tests/auction-learned-rows.lua) | The [Auctions window](../../src/UI/Windows/Auctions.lua) updates its list when it is shown again after something was collected or removed while it was hidden. |
| [rare-macro-world-bosses.lua](../../tests/rare-macro-world-bosses.lua) | The [Rare Target Macro](../../src/Modules/RareMacro.lua) lists the Rares of a zone and the world bosses from before Mists of Pandaria. |
| [warlock-grimoires.lua](../../tests/warlock-grimoires.lua) | Summoning a demon collects the [Grimoires](../../src/Classes/Spell.lua) whose spells it knows, with their lower ranks, for Warlocks in Classic and Forever only. |
| [retail-learned-recipes.lua](../../tests/retail-learned-recipes.lua) | Opening a profession in the [Tradeskills window](../../src/UI/Windows/Retail/Tradeskills.lua) removes unlearned recipes, but keeps those whose spell the character still knows. |
| [reagents-harvest.lua](../../tests/reagents-harvest.lua) | The [Tradeskills window](../../src/UI/Windows/Retail/Tradeskills.lua) keeps reagent pairs as numbers in memory, saves readable pairs during a harvest, and skips optional reagents. |
| [reagents-season.lua](../../tests/reagents-season.lua) | [Reagent initialization][base] adds Season of Discovery recipes to Classic Era only while that season is active. Packing and unpacking preserve the crafted item ID and count, even when the ID is missing. |

### Data and caches

| Suite | Behavior and source |
| --- | --- |
| [cache-read-pollution.lua](../../tests/cache-read-pollution.lua) | [Search cache reads][cache] avoid creating phantom field tables, storing empty lists on misses, or prematurely wrapping `LoneThings`. |
| [database-root-check.lua](../../tests/database-root-check.lua) | [Database membership][cache] excludes hidden lists, window copies, and parent cycles, and resets when the root changes. |
| [search-pausable.lua](../../tests/search-pausable.lua) | [Searches](../../src/Modules/Search.lua) run from a [Runner](../../lib/Runner.lua) spread over many frames, find the same as in one go, and are not mixed up with other searches meanwhile. |
| `cost-heirloom-tokens.lua` | Upgrade tokens of Heirlooms are only a cost when the upgrades are collected, and one key is enough for a place with several |
| [item-no-costs.lua](../../tests/item-no-costs.lua) | [Item cost lookups](../../src/Classes/Item.lua) cache matches by variant and remember misses without allocating a [cache entry](../../src/Classes/base.lua) or losing other fields. |
| [objective-own-quest.lua](../../tests/objective-own-quest.lua) | An [Objective](../../src/Classes/Quests.lua) listed inside of another quest follows its own quest, and the [cost Filler](../../src/Modules/Costs.lua) lists that quest for its item. |
| [gather-source-refs.lua](../../tests/gather-source-refs.lua) | [Source lookups][cache] distinguish `gather`, a lone `select`, and `symselector` references. |
| [fill-sub-fillers.lua](../../tests/fill-sub-fillers.lua) | [Sub-Fillers](../../src/Modules/Fill.lua) follow their parent in order and require both settings to be enabled in the same scope. |
| [packed-coords.lua](../../tests/packed-coords.lua) | [Coordinate readers][table] accept packed and mixed points. [Map caching][cache] avoids duplicates and [provider objects][startup] inherit coordinates. |
| [single-ids.lua](../../tests/single-ids.lua) | [Single IDs and lists][table] agree across [merging](../../src/DataHandling.lua), [quest resolution][base], [caching][cache], and the [Parser field mapping][export]. |
| [combat-object-tooltip.lua](../../tests/combat-object-tooltip.lua) | [Object tooltips in combat](../../src/Modules/Tooltip.lua) show only the nearest of several Objects with the same name, and all of them when it is unknown. |
| [sort-secret-values.lua](../../tests/sort-secret-values.lua) | [String sorting](../../lib/Sort.lua) avoids lowercasing values marked secret by the fixture. |

### Profiles and windows

| Suite | Behavior and source |
| --- | --- |
| [profile-sharing.lua](../../tests/profile-sharing.lua) | [Profile export and import][settings] preserve settings across a round trip and reject malformed input. |
| [sound-type-migration.lua](../../tests/sound-type-migration.lua) | [One-time fixes][refresh] migrate legacy audio toggles to sound types on each profile. |
| [soundpack-migration.lua](../../tests/soundpack-migration.lua) | [One-time fixes][refresh] move enabled sound packs from account settings to individual profiles. |
| [window-suffix-migration.lua](../../tests/window-suffix-migration.lua) | [Saved layouts and anchors][refresh] follow the renamed [transmog](../../src/UI/Windows/White%20and%20Gray%20Transmog.lua) and [Battle Pets][pet-window] windows. |
| [window-completion.lua](../../tests/window-completion.lua) | An open [window](../../src/UI/Window%20Definitions.lua) which becomes complete is reported once, and again after it went on to other content, but not when it was complete from the start. |
| [window-restore.lua](../../tests/window-restore.lua) | [Windows](../../src/UI/Window%20Definitions.lua) open while their settings load keep the main list available, get a lost position back, and are only recorded once loaded. |
| [mini-list-shared-maps.lua](../../tests/mini-list-shared-maps.lua) | The [Mini List](../../src/UI/Windows/Mini%20List.lua) reuses data across floors without hiding another instance on a shared map. |
| [unbound-item-filter.lua](../../tests/unbound-item-filter.lua) | Turning off the [Ignore BoE/Warbound Item Filters](../../src/Modules/Filter.lua) setting hides other-faction Things in tooltips, also while a [recalculation](../../src/DataHandling.lua) runs. |
| [contributor-vendor-coords.lua](../../tests/contributor-vendor-coords.lua) | Opening a shop checks the vendor's own position for [contributor reports](../../src/Modules/Contributor.lua), also when it is sourced in several places. |
| [waypoint-source-paths.lua](../../tests/waypoint-source-paths.lua) | Saved [TomTom waypoints](../../src/UI/Waypoints.lua) turn back into their Things, also when the path is no longer in the database. Waypoints are only removed once this character is done there. |
| [shortcuts.lua](../../tests/shortcuts.lua) | The [main window](../../src/UI/Windows/Prime.lua) adds, removes, and rebuilds shortcuts, preserving the collapsed state of the list. |

### APIs and addon loading

| Suite | Behavior and source |
| --- | --- |
| [wow-api-wrappers.lua](../../tests/wow-api-wrappers.lua) | [API wrappers][api] select available functions and adapt return values across client versions. |
| [callback-throttled.lua](../../tests/callback-throttled.lua) | [Throttled callbacks][callback] handle repeated requests, delays, and combat transitions with a simulated clock. |
| [quest-log-updates.lua](../../tests/quest-log-updates.lua) | Quest progress marks cached search results after a second and Updates quests with a finished Objective. Quest log updates are only listened to until the quest log has loaded. |
| [command-help.lua](../../tests/command-help.lua) | [Command help](../../src/Commands.lua) localizes aliases and [window names](../../src/UI/Window%20Definitions.lua) without invoking the missing-key fallback. |
| [localization-files.lua](../../tests/localization-files.lua) | [Default locale data](../../locales/Default%20Locale.lua) and [per-flavor files](../../db/) load together and apply translations for simulated client locales. |
| [toc-files.lua](../../tests/toc-files.lua) | Files referenced by the [TOC](../../AllTheThings.toc) and nested XML exist, and language files check the client locale. |

## Add a regression

1. Start with a failing input and a specific expected result. Extend the
   closest suite or add a standalone `.lua` file under `tests/` and link it
   in the index above.
2. Explain the scenario, the production code it exercises, and the expected
   result at the top of the file. Load that code from the checkout. If you
   must extract a section, assert that both boundaries exist.
3. Supply the smallest fixture that distinguishes the failure from a working
   case. For example, give a player a surname different from the realm.
   Keep expected values independent of how the code calculates them.
4. Show that the regression fails for the intended reason and passes with
   the fix. Check that a failed assertion or missing source exits nonzero.
   Run the related suites before submitting.

Every `.lua` file under `tests/` must run on its own. Keep helper-only files
outside that directory or provide a standalone test mode as
[player-names.lua](../../tests/player-names.lua) does. The addon [packager](../../.pkgmeta)
and [Git archives](../../.gitattributes) exclude both `tests/` and `docs/`.

See the [testing strategy draft](TESTING_STRATEGY_DRAFT.md) for fixture
examples, [Parser checks](TESTING_STRATEGY_DRAFT.md#parser-checks), and
when to verify behavior in the game. [Frameworks and addon examples](TESTING_REFERENCES.md)
are optional background.

[account]: ../../src/UI/Windows/Account%20Management.lua
[api]: ../../src/WoW%20API%20Wrappers.lua
[auctions]: ../../src/UI/Windows/Auctions.lua
[base]: ../../src/base.lua
[cache]: ../../src/Cache.lua
[callback]: ../../lib/Callback.lua
[character]: ../../src/Classes/CharacterClass.lua
[export]: ../../.contrib/src/Parser/Export/Export%20%28Compressed%20Lua%29.cs
[info]: ../../src/Settings/Pages/Interface%20-%20Information.lua
[pet-window]: ../../src/UI/Windows/Battle%20Pets.lua
[pets]: ../../src/Classes/BattlePet.lua
[preview]: ../../src/Settings/Pages/Interface%20-%20Tooltips.lua
[quests]: ../../src/Classes/Quests.lua
[raid]: ../../src/UI/Windows/Raid%20Assistant.lua
[refresh]: ../../lib/Refresh.lua
[settings]: ../../src/Settings/Settings.lua
[startup]: ../../AllTheThings.lua
[table]: ../../lib/Table.lua
[titles]: ../../src/Classes/Title.lua
