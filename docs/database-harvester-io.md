# Database Harvester input and output specification

The [Database Harvester][tool] compares World of Warcraft client tables from
Wago with the records in All The Things (ATT). It helps contributors decide
what to review after an update.

- **What changed in this build?** The harvest records new IDs and changed
  fields, such as a new item name. `FastItem.txt` lists the new item records.
- **What might ATT still be missing?** The `Missing` reports cover the full
  history for the selected game version. They omit IDs already accounted
  for in the comparison and IDs contributors chose to exclude.

A record can appear in a game table without ever being obtainable. The reports
give contributors IDs, names and builds to investigate. Adding an entry to ATT
still requires [evidence][evidence] and a separate data change.

## How four items lead to one review entry

Suppose a contributor selects Retail build `12.0.1.10002`. The following
inputs are fictional. The earlier build `12.0.1.10001` already recorded
`101@@@Copper Key` in `Raw/Items.txt`.

| Item ID | Name from Wago | Other input | In `FastItem.txt`? | In `MissingItems.txt`? |
| --- | --- | --- | --- | --- |
| 101 | Copper Key | In the earlier build and ATT | No | No |
| 102 | Glass Key | Already in ATT | Yes | No |
| 103 | Test Key | Excluded by a contributor | Yes | No |
| 104 | Jade Key | No match | Yes | Yes |

The harvest registers the build in `Builds.txt`, lists items 102, 103 and 104
in `FastItem.txt` and adds this section to `Raw/Items.txt`.

```text
12.0.1.10002
102@@@Glass Key
103@@@Test Key
104@@@Jade Key
```

For the coverage check, ATT's Parser exports the known items as
`{"101":{},"102":{}}` in `itemID_DebugDB.json`. The contributor has excluded
`103@@@Test Key` in `Exclusion/Items.txt`. Only one item remains in the
Retail report, `MissingItems.txt`.

```text
12.0.1.10002
i(104),	-- Jade Key
```

If the next Parser export also contains 104, the report should disappear.
The history in `Raw/Items.txt` stays intact.

## Inputs and expected outputs

A **build** identifies a specific game client, such as `12.0.1.10002`.
A **flavor** selects the game version to check, such as Retail or Classic.
Contributors choose which steps to run in [Harvester.py][driver]. Checking
coverage uses local files and requires no new Wago download. Input paths
like `Raw/` are relative to the [Database Harvester directory][tool].

| Step | Inputs | Expected output and consumer |
| --- | --- | --- |
| Compare builds | Wago's build list saved as `dropdown-options.txt` and the shared `Builds.txt`, one build per line | `comparison_result.txt` lists builds unique to each list in source order. Contributors choose which builds to harvest. |
| Harvest a build | A build number, Wago DB2 tables in CSV format and the existing history | Updated `Builds.txt` and per-type `Raw/*.txt` caches for later checks. Contributors use `FastItem.txt` to review items for Unsorted. |
| Group recipes | `Raw/Recipes.txt`, `Raw/SkillLines.txt` and the skill line lists under `Exclusion/` | `Raw/Professions/<profession>.txt` holds spell IDs by build for the recipe check. |
| Check coverage | A flavor, the caches, manual exclusions, [Parser debug exports][parser] and applicable Lua tables | Contributors review `Missing<Type>.txt` and `Professions/<profession>.txt` under the flavor's report folder. |

Builds in the `1.60.x` series use `Raw - Forever/` and `Exclusion - Forever/`.
Other builds share `Raw/` and `Exclusion/`. The [flavor settings][types] map
Classic, SoM, SoD, TBC, WotLK, Cata, MoP and Retail to folders under
`.contrib/.db/standard/00 - Missing DB/`. Retail uses `99 - Midnight/`.
Forever writes directly under `.contrib/.db/forever/00 - Missing DB/`.

## How the data is processed

### Record observations by build

1. Register the build in version order. From each available DB2 table,
   extract the [fields for its type][types]. For items, these are usually
   `ID` and `Display_lang` from `ItemSparse`.
2. Compare complete records. A name change for the same ID is another
   observation. Keep both names. An ID absent from a later table stays in
   the history.
3. Group new rows under their earliest observed build, in numeric ID order.
   If new item rows exist, replace `FastItem.txt` with those rows formatted
   like `i(104),` followed by a tab and the comment `-- Jade Key`.
4. For recipes, match each spell's skill line to a profession. Contributors
   use `SkillLines.txt` in the exclusion folder to omit non-professions and
   `SkillLineOther.txt` to select the lines grouped under `Other`.

In the build history, a header applies to the records below it until the
next header. Each record occupies one line. The first field is the ID used
for coverage checks. Three at signs (`@@@`) separate fields.

| Raw file | Record | How the report finds the name |
| --- | --- | --- |
| `Items.txt`, `Currencies.txt`, `Achievements.txt` and other named types | `ID@@@name` | Use the recorded labels for this ID. |
| `Quests.txt` | `questID` | [QuestNames.py][quests] reads and updates `Raw/QuestNames/<expansion>.txt` for both trees. These caches hold `questID@@@name` without build headers. |
| `Toys.txt`, `Illusions.txt` | Item ID or enchantment ID | Look up the ID in `Items.txt` or `SpellItems.txt`, respectively. |
| `Pets.txt` | `speciesID@@@creatureID` | Look up the creature in `Creatures.txt`. |
| `Followers.txt` | `followerID@@@hordeCreatureID@@@allianceCreatureID` | Look up both creatures in `Creatures.txt`. |
| `Transmog.txt` | `sourceID@@@itemID` | Look up the item name in `Items.txt` and show both IDs. |
| `Recipes.txt` | `spellID@@@skillLineID` | Look up the spell in `SpellNames.txt` after grouping by profession. |

### Identify gaps in ATT

1. Select records for the requested flavor using its build range and the
   [Retail rules for older IDs][driver]. Use a Parser debug export covering
   the content being checked. For quest coverage, prepare that export without
   the bulk `questDB.json` entries so they do not hide unsourced quests.
2. Apply the matching manual exclusion list to every comparison. Only the
   first field of each record identifies the excluded ID. Leave the list
   unchanged, including build headings and contributor notes.
3. For the main list, subtract IDs present as keys in
   `.contrib/Debugging/<prefix>ID_DebugDB.json`. For quests, also count
   alternate IDs in `questIDH`. For illusions, mounts, pets, toys and
   professions, compare the same candidates from step 2 against the
   corresponding Lua table separately. An ID already in the Parser export
   can still appear under `Missing in …` for that table.
4. Show each remaining ID once per comparison under its first eligible
   header in file order. Show alternate item names in reverse record order,
   as in `New Name \\ Old Name`. Keep IDs with unknown names. Omit empty
   groups and remove the report when no candidates remain.

The individual steps `create_missing_file` and `post_process` share the same
path. The first writes grouped records. The second turns them into readable
checklists. These TXT files are for people. They do not update the addon.

## Expected behavior in special cases

| Situation | Expected result |
| --- | --- |
| Same build and unchanged inputs | No duplicate build or row. The same coverage check yields identical report contents. If there are no new items, leave the previous `FastItem.txt` alone. |
| A harvest stopped after registering the build | A retry can fill the missing tables. Registration alone does not show that every table succeeded. |
| An earlier build is added later | Compare build numbers, even when sections in `Currencies.txt` appear out of order. Move only matching records to their earliest observed build. Keep unrelated rows and headers in place. |
| Empty exclusion list or empty Parser object `{}` | The corresponding input removes no IDs. A missing required export means the comparison cannot be completed. |
| A cached quest name is empty | Keep `questID@@@` distinct from an absent ID. An unknown name does not disqualify the quest. |

Legacy TXT inputs may have a UTF-8 BOM, LF or CRLF line endings and a missing
final newline. Preserve IDs, non-ASCII names, significant spaces, separators
and record order. Generated TXT files use UTF-8 without a BOM and LF, with
one final newline for nonempty content. Empty caches are zero bytes.
The [text rules][editor] and [Git attributes][attributes] keep CSV field
whitespace and CRLF records intact. Direct WoW SavedVariables exports keep
their own CRLF convention. The Harvester leaves these sources alone.

## Separate and legacy outputs

- [ReagentsDB.py][reagents] tells the addon which recipes use a reagent,
  what they make and how much they need. It combines recipes from compiled
  `db/<flavor>/Categories/*.lua` with matching Wago
  crafting tables and item names. It writes Lua tables for the Parser under
  `.contrib/.db/standard/00 - DB/ReagentsDB.<flavor>.lua` or
  `.contrib/.db/forever/.config/exports/ReagentsDB.lua`. Each reagent and
  recipe pair maps to the crafted item ID and required count.
- Only the [deprecated naming step][legacy] creates `Named/*.txt` from Raw
  records. The current coverage check reads the caches directly.

## Known gaps in the reviewed implementation

At [`c4e2d1b2ad`][baseline], a retry can duplicate a build or assign older
rows to the latest build. A backfill can also misidentify the first build
when sections appear out of order. A BOM can hide the first exclusion ID.
The batch check can stop at a lookup table such as `Creatures`. Live quest
name lookup is disabled, so a cache miss can leave a quest unnamed.

[tool]: ../.contrib/Harvesters/Database%20Harvester/
[driver]: ../.contrib/Harvesters/Database%20Harvester/Harvester.py
[types]: ../.contrib/Harvesters/Database%20Harvester/ThingTypes.py
[quests]: ../.contrib/Harvesters/Database%20Harvester/QuestNames.py
[legacy]: ../.contrib/Harvesters/Database%20Harvester/Deprecated%20Functions.py
[reagents]: ../.contrib/Harvesters/Database%20Harvester/ReagentsDB.py
[parser]: ../.contrib/src/Parser/Framework/Framework.cs
[evidence]: ../AGENTS.md#sources-for-data-changes
[editor]: ../.editorconfig
[attributes]: ../.gitattributes
[baseline]: https://github.com/ATTWoWAddon/AllTheThings/tree/c4e2d1b2ad0218e03ba3458f2cae8914a5d40876/.contrib/Harvesters/Database%20Harvester
