# WoW map identifiers in ATT

`Map.ID`, `UiMap.ID`, and `AreaTable.ID` belong to separate namespaces. A
physical map can contain many named areas and appear in several map views.
ATT uses `UiMapID` for the **UI map** and `savedInstanceID` for an instance's
**physical map**. The [field rename](#att-map-fields-and-compatibility) from
`mapID` to `UiMapID` preserves the numbers, `maps`, `maps_disp`, and the
rules for naming instances and choosing the Mini List's map. Using `mapID`
for `Map.ID` in ATT data remains a [proposal](#proposed-physical-map-keys).

The [ATT database and cache design](att-database-and-cache-design.md) traces
the field through the Parser, runtime indexes, saved settings and TomTom.

| Blizzard table | What one row identifies | Where ATT uses it |
| --- | --- | --- |
| [`Map`][map-schema] | A physical game map, such as a continent or an instance | Instance mappings, character lockouts |
| [`UiMap`][ui-schema] | A player-facing map view, such as a zone or dungeon floor, with its own name. `ParentUiMapID` identifies the parent view where applicable | `UiMapID`, additional `maps`, coordinate maps, player position, waypoints |
| [`AreaTable`][area-schema] | A named area or subzone. `ContinentID` refers to a `Map` row and `ParentAreaID` refers to a parent area where applicable | `zoneTextAreaID`, `zoneTextAreaIDs`, exploration names and collection |

## How the tables relate

Where present, `Map.AreaTableID` refers to an `AreaTable` row.
`UiMapAssignment` associates a UI view with physical map and area data. Its
columns include `UiMapID`, `MapID`, `AreaID`, and bounds for the assignment.
For example, the Classic 1.15.9.70576 data contains these three assignments.
[Assignment schema][assign-schema] · [Classic assignments][assign-csv]

| Location | `Map.ID` | `UiMap.ID` | `AreaTable.ID` |
| --- | ---: | ---: | ---: |
| Elwynn Forest | 0 | 1429 | 12 |
| Wetlands | 0 | 1437 | 11 |
| Stormwind City | 0 | 1453 | 1519 |

All three views share parent **UiMap 1415**. Their physical **Map 0** is a
valid database ID. ATT's Parser follows these relationships when building
data. For example, it looks up a map object's UiMap assignments and their
areas to find a wild battle pet level. If the map has no explicit `lvl`, the
Parser follows `UiMap.ContentTuningID` and uses the tuning record's
`MinLevelSquish` when that value exceeds 1. [Classic UI maps][uimap-csv] ·
[Classic areas][area-csv] · [Parser map export][map-export] · [Level tuning][tuning-export]

## Tables by flavour and build

The six live client families below use the builds in ATT's November 2026
[client inventory][client-inventory]. Classic Era and Season of Discovery
share client tables. ATT selects its `Vanilla` or `VanillaSOD` dataset by
active season. Retail PTR 12.1.7.71087 is a test client. Wrath Classic
3.4.5.63697 and Cataclysm Classic 4.4.2.60895 are historical comparisons.
"Unavailable" below means Wago returned no table for the requested build.
Client UI and API availability are covered under
[Dungeon Journal availability by client](#dungeon-journal-availability-by-client).
[Era configuration][era-config] · [SoD configuration][sod-config]

### Outdoor zones and world bosses

All six snapshots contain `Map`, `AreaTable`, `UiMap`, and `UiMapAssignment`.
To locate **Elwynn Forest**, select assignments with `MapID = 0` (Eastern
Kingdoms) and `AreaID = 12`, then read each view's `UiMap.ParentUiMapID`.
Retail returns two distinct views.

| Client | Exact build | Elwynn UiMap → parent UiMap | Assignment records |
| --- | --- | --- | --- |
| Classic Era / SoD | 1.15.9.70576 | 1429 → 1415 | [46739][assign-csv] |
| TBC Anniversary | 2.5.6.70577 | 1429 → 1415 | [64400][elwynn-tbc] |
| Titan Reforged | 3.80.2.70522 | 1429 → 1415 | [64400][elwynn-titan] |
| Forever | 1.60.1.71139 | 1429 → 1415 | [46739][elwynn-forever] |
| Mists Classic | 5.5.4.71089 | 37 → 13 | [64400][elwynn-mists] |
| Retail | 12.1.5.70961 | 37 → 13 and 1256 → 1208 | [39462][elwynn-retail] and [45826][elwynn-retail-second] |

ATT's checked-in CSVs also contain `WorldMapOverlay` (exploration),
`ContentTuning` (levels), and `TaxiNodes` (flight points) for all six. Wago
exports `UiMapXMapArt` and `UiMapArt` (artwork), `WMOAreaTable` (world model
areas), and `AreaPOI` (points of interest) for all six. Of these builds,
`UiMapLink` has published rows for TBC, Titan, Mists and Retail, and
`UiMapGroupMember` for Mists and Retail. [Classic Parser inputs][classic-inputs] ·
[Map art associations][outdoor-art] · [World model areas][outdoor-wmo] ·
[Points of interest][outdoor-poi] · [UI links][outdoor-links] · [UI map groups][outdoor-groups]

**Sha of Anger** shows why an outdoor boss can have a `DungeonEncounter` row.
In Mists, battle **1564** is on physical map **870** (Pandaria). On that map,
area **5841** is assigned to UiMap **379** (Kun-Lai Summit). ATT places
`e(691)` at a coordinate on that view and supplies NPC **60491**.
[Battle rows][mists-battles] · [Zone assignment][sha-assignment] · [ATT world boss data][sha-att]

### Dungeons and raids

All six builds have public rows for the physical `Map`, the fights on it
(`DungeonEncounter`), and its supported modes (`MapDifficulty` joined to
`Difficulty`). The following examples use the IDs in those exports. The
journal column counts all `JournalEncounter` rows, including entries whose
battle reference is zero. [Mists maps][mists-physical] · [Map difficulties][mists-map-diff] ·
[Difficulty IDs][mists-diff]

| Client | Physical map → battle | Journal encounter export |
| --- | --- | --- |
| Classic Era / SoD | Deadmines **36** → Edwin VanCleef **2747**. The same client tables include SoD's Scarlet Enclave **2856** → Balnazzar **3185**. [Encounters][era-battles] | Unavailable |
| TBC Anniversary | Hellfire Ramparts **543** → Omor the Unscarred **1891**. The map supports Normal **1** and Heroic **2**. [Encounters][tbc-battles] · [Map difficulties][tbc-map-diff] | Unavailable |
| Titan Reforged | Icecrown Citadel **631** → The Lich King **856**. The map includes 25-player Titan-Reforged difficulty **244**. [Encounters][titan-battles] · [Map difficulties][titan-map-diff] | Unavailable |
| Forever | City of Dalaran **2959** → Arcane Anomaly **3298**. [Encounters][forever-battles] | Unavailable |
| Mists Classic | Heart of Fear **1009** → Garalon **1463**. [Encounters][mists-battles] | [430 rows][mists-journal] |
| Retail | Voidscar Arena **2923** → Taz'Rah **3285**. Journal entry **2791** points to that battle. [Encounters][retail-battles] | [1,161 rows][retail-journal] |

Mists and Retail have public rows for `JournalInstance`, `JournalEncounter`,
`JournalEncounterCreature`, `JournalEncounterSection`, `JournalEncounterItem`,
`JournalEncounterXDifficulty`, and `JournalItemXDifficulty`. Those seven
exports were unavailable for the other four live client families. Historical
Cataclysm Classic exported the first six tables in this list. Its
`JournalItemXDifficulty` export was unavailable. All six live families
have `LFGDungeons` and `GroupFinderActivity` rows. Of the six, only Mists
and Retail have published `MapChallengeMode` rows. These tables describe
guide content, queue entries, activities, and challenge modes independently
of the physical fight. [Mists journal loot][mists-loot] ·
[Item difficulties][mists-loot-diffs] · [Era Dungeon Finder entries][era-lfg] ·
[Era group activities][era-activities] · [Mists challenge modes][mists-challenge]

### Which Mists encounters link in both directions?

In **5.5.4.71089**, **99 of 430** journal encounter rows have a nonzero
`DungeonEncounterID`, and all 99 targets exist. These are exactly the same
(journal ID, battle ID) pairs as in Cataclysm Classic **4.4.2.60895**. They
cover every encounter in journal instances **63–78** and **184–187**,
including Deadmines, Firelands, Zul'Gurub, End Time, and Dragon Soul. The
remaining **331** entries span **62** other journal instances with encounter
rows, including Heart of Fear, Dire Maul, and the Pandaria world bosses.
All 331 store **0** in that field. [Mists journal encounters][mists-journal] ·
[Mists journal instances][mists-instances] · [Mists battles][mists-battles] ·
[Historical Cataclysm journal encounters][cata-journal]

| Mists lookup | Result in this build |
| --- | --- |
| **Unique in both directions** | The 99 links reach 94 distinct battles. **91** of those battles resolve to exactly one journal row. For example, Deadmines journal entry **89** → Glubtok battle **1064**, and filtering journal rows by **1064** returns only **89**. |
| **Several journal entries for one battle** | Battle **788** returns journal entries **177–180** (Cache of Madness). In End Time, **1268** (Second Echo) returns **283, 285**, and **1269** (First Echo) returns **323, 340**. Each journal row has one direct target. |
| **No direct link** | Garalon's journal entry **713** stores **0**, although battle **1463** exists on map **1009**. Sha of Anger's **691** likewise stores **0**. |

For all **99** direct Mists links, the reverse lookup included the journal
entry that supplied the battle ID. Starting from the **94** referenced
battles and reading each returned journal row's `DungeonEncounterID`
reproduced exactly the same 99 pairs. The name-and-map matches for Garalon
and Sha of Anger remain inferred candidates.

The four Cache of Madness entries reference battle **788** on map **309**,
while their journal instance **76** is on map **859**. A separate battle,
**1188**, is named *Cache of Madness* on **859**. Verifying which ID the game
reports during that fight requires an encounter event from the relevant
client. [Mists battles][mists-battles] · [Mists journal instances][mists-instances]

#### Following map records when the Mists link is zero

A map can narrow the search for a fight. In **5.5.4.71089**, take the
physical maps from the journal encounter's parent `JournalInstance.MapID`
and from the `UiMapAssignment` rows for its `UiMapID`. Keep battles on any
of those maps whose English `Name_lang` exactly matches the journal name.
To check the reverse direction, apply the same rule to all **430** journal
rows and collect the ones that select the battle. The result is a set of
inferred candidates. [Journal encounters][mists-journal] ·
[Journal instances][mists-instances] · [Journal map locations][mists-map-locations] ·
[Map assignments][mists-assignments] · [Battles][mists-battles]

| Journal entry | What the map records establish | What the exact name selects |
| --- | --- | --- |
| **713 Garalon** | Parent journal instance **330** gives map **1009**. `JournalEncounterXMapLoc` row **1797** places the encounter on UiMap **475**, whose seven assignments all give **1009**. This map contains six battle rows and leads back to six journal rows. | **1463** forward, **713** in reverse. Garalon is also third when each group of six is sorted by its own `OrderIndex`. [Seven assignments][garalon-assignments] |
| **691 Sha of Anger** | Map location row **1825** gives UiMap **379**. Assignment **42228** gives map **870**, with four battle rows and eight journal rows that reach it through a UI view. The parent journal instance **322** adds four battles on map **996**. | **1564** forward, **691** in reverse. Only the UI map reaches the outdoor fight. [Zone assignment][sha-assignment] |

The creature records identify the actor for Sha of Anger. Journal creature
row **1316** gives display **41448**, which NPC **60491** uses. This build's
`DungeonEncounter` has no NPC or display ID column to join on. All journal
sections for both bosses also have `SpellID = 0`. [Journal creatures][mists-journal-creatures] ·
[Creatures][mists-creatures] · [Journal sections][mists-sections] · [Battle columns][mists-battles]

Of the **331** journal rows with a zero battle reference, **302** have one
candidate in each direction under the name and map rule. **4** have one
forward candidate that several journal rows share, **2** have multiple
forward candidates, and **23** have none. Applying the rule to the **99**
rows with a known direct link gives **79** pairs unique in both directions.
Of these, **75** agree with the stored link and **4** conflict. The other
**20** yield no candidate. For example, journal entry **118** (Lockmaw)
stores **1053**. The exact name on map **755** selects battle **1054**.
Keep inferred candidates separate from direct links, even when the candidate
is unique in both directions. Record disagreements for verification.
[Mists journal encounters][mists-journal] · [Mists battles][mists-battles]

### Retail coverage in both directions

In Retail **12.1.5.70961**, the forward lookup reads a journal row's
`DungeonEncounterID`. The reverse lookup collects *all* journal rows whose
field matches a given battle ID. [Retail journal encounters][retail-journal] ·
[Retail battles][retail-battles]

| Direction | Rows with a direct match | Remaining rows |
| --- | --- | --- |
| Journal → battle | **1,103 of 1,161 (95.0%)** have a nonzero reference, and every target exists. | **58** store zero. |
| Battle → journal | **1,086 of 1,358 (80.0%)** have at least one reference. **1,074** resolve to one journal row and **12** to several. | **272** have no journal reference. |

All **1,103** direct Retail links passed the same round-trip check on
`JournalEncounter.DungeonEncounterID`. Starting from a journal entry, the
reverse lookup for its battle always included that entry. Starting from a
battle, every journal entry returned by the reverse lookup pointed back to
it, including when several entries shared the battle.

The **1,358** battle rows include outdoor maps and scenarios. Restricting
the count to dungeons and raids (`Map.InstanceType` **1** or **2**) leaves
**1,148** battle rows, of which **80** have no journal reference. [Retail maps][retail-maps] ·
[Retail battles][retail-battles]

Garalon **713 ↔ 1463** is a unique direct match in Retail. Sha of Anger's
journal entry **691** still stores **0**, and battle **1564** has no journal
reference. Cache of Madness battle **788** returns journal entries **177–180**.
Battle **788** has `DungeonEncounter.MapID = 309`, and the entries' parent,
journal instance **76**, has `JournalInstance.MapID = 859`. Battle **1188**
on **859** has no journal reference. An encounter event on that
map would establish which ID the client reports at runtime. [Retail journal encounters][retail-journal] ·
[Retail journal instances][retail-instances] · [Retail battles][retail-battles]

## Instance identity, names, and lockouts

The first argument to `inst(...)` is ATT's `instanceID`. It usually identifies
a `JournalInstance` entry. A journal row can reference a physical map through
`MapID` and a named area through `AreaID`. When the client's interface
version is at least 50000 and `EJ_GetInstanceInfo` is available, ATT calls it
with the journal ID and caches the name, lore, icon, and link it returns.
[Journal schema][journal-schema] · [Encounter Journal lookup][journal-lookup]

ATT also assigns keys to instances with no journal entry, including Season
of Discovery content. The Parser's flavour-specific InstanceDB maps instance
keys to `Map.ID` and supplies `savedInstanceID`. For example, SoD explicitly
maps Scarlet Enclave's ATT key 2856 to physical map 2856. Its area is 16236.
[SoD instance mappings][sod-inst] ·
[Scarlet Enclave area record][scarlet-area]

The number **230** illustrates why the field matters. Physical map 230 is
**Blackrock Depths** (ATT instance 228). ATT instance 230 is **Dire Maul**
(physical map 429). ATT's UiMap constant 230 identifies **Uldaman**. Some
journal entries also share a physical map. The three Dire Maul wing entries
230, 1276, and 1277 all map to 429. [Instance mappings][sod-ids] ·
[Dire Maul wings][wing-ids] · [ATT map constants][map-constants]

Blizzard's generated API lists two map lookups in `C_EncounterJournal`.
For a physical map, `GetInstanceForGameMap(mapID)` can return a journal
instance ID. For entrance pins,
`GetDungeonEntrancesForMap(uiMapID)` accepts the UI view being displayed.
Each entrance record carries an `areaPoiID` (point of interest), position,
and `journalInstanceID`. ATT resolves its current instance through
`GetInstanceInfo` and its own instance index. [Game map lookup][game-map-journal] ·
[Entrance lookup][entrances] · [Entrance fields][entrance-fields]

When a journal name is unavailable, the instance class uses the name of
its UI view. An instance with a custom header prefers the localized header
name. These rules also apply on Classic Era and Season of Discovery, where
ATT skips the journal lookup. The instance class does not look up a title
by `savedInstanceID`. [Instance class][instance-class] · [Journal lookup][journal-lookup]

For the current instance, `GetInstanceInfo()` returns the difficulty in
position three and the game instance ID in position eight. When ATT needs
a fallback for the current map, it first looks for an exact instance name
with a usable view. If that fails, ATT tries the eighth result as a key in
its `instanceID` index. The **230** example above shows why this can find
a different instance. The fallback does not filter by `savedInstanceID`.
[Instance detection][detect] · [Blizzard instance API][instance-api]

For lockouts, ATT uses the fourteenth and fourth results of `GetSavedInstanceInfo()`
to index `Lockouts[savedInstanceID][difficulty]`. It stores the second result
as the ID of that particular save. After a `BOSS_KILL`, ATT requests an update
when loot closes. It records boss names and kill flags returned by
`GetSavedInstanceEncounterInfo` in encounter order.
[Lockout storage][locks] · [Kill and loot events][boss-kill] · [Blizzard instance API][instance-api]

### Encounters, creatures, and loot

A `JournalEncounter` row describes a boss encounter in the guide.
`JournalInstanceID` identifies its guide entry for the dungeon or raid,
a populated `DungeonEncounterID` links to the game encounter, and
`UiMapID` can identify the map view. The `DungeonEncounter` row in turn carries `MapID` and
`DifficultyID`. ATT's `e(...)` takes the journal encounter key. When ATT uses
the journal, it calls `EJ_GetEncounterInfo` for the name, description, and
link, and `EJ_GetCreatureInfo` for creature display IDs. On its fallback
path it can display the encounter through a supplied NPC or object and
retain the encounter key. [JournalEncounter schema][journal-encounter] ·
[DungeonEncounter schema][dungeon-encounter] · [ATT encounter class][encounter-class] ·
[Encounter fallback][encounter-fallback]

| Journal table | What the IDs connect |
| --- | --- |
| [`JournalEncounterCreature`][journal-creature] | Links a journal encounter to a creature display ID used for its model. ATT's `npcID` identifies the creature itself. |
| [`JournalEncounterSection`][journal-section] | Organizes the encounter's guide text into sections and subsections. |
| [`JournalEncounterItem`][journal-item] | Links a journal encounter to an `ItemID` shown in its loot list. ATT's own encounter data can explicitly list item children. |
| [`JournalEncounterXDifficulty`][encounter-diff] | Associates a journal encounter with a `DifficultyID`. |
| [`JournalItemXDifficulty`][item-diff] | Associates a *journal loot row* (`JournalEncounterItemID`) with a `DifficultyID`. |

**Heart of Fear** has journal instance ID **330** and physical map ID
**1009**. ATT lists **Garalon** as `e(713)` with creature **62164**.
Achievement criterion `crit(19632)`
explicitly targets encounter **713** for the listed raid difficulties.
The meaning of that criterion's `Asset` depends on its client data.
In Mists Classic 5.5.4.71089, type **0** refers to creature **62164**.
In The War Within 11.2.7.65299, type **165** has asset **1463**. The
Reminder Reborn addon's encounter mapping independently pairs journal
encounter **713** with gameplay encounter **1463**. The criterion ID stays
the same across the two exports.
[Instance mapping][heart-map] · [Boss and loot][garalon-boss] · [Criterion source][garalon-crit] ·
[Mists criteria export][garalon-mists] · [The War Within criteria export][garalon-tww] ·
[Garalon encounter mapping][garalon-conversion]

### Dungeon Journal availability by client

Blizzard introduced the Dungeon Journal in patch 4.2. The table compares
the player-facing guide shipped in specific client versions with the two
lookups ATT enables. ATT checks the interface number (the fourth result of
`GetBuildInfo()`) and the corresponding Lua function. Its instance lookup
requires interface 50000 or higher. Its
boss lookup requires 60000 or higher. Shared API declarations and DB2
schemas can also appear in clients that load a different interface.
[Blizzard's 4.2 preview][journal-origin] · [ATT interface versions][att-interfaces] ·
[Interface check][att-interface-check] ·
[Instance lookup][journal-lookup] · [Boss lookup][encounter-class]

| Client | Blizzard's Dungeon Journal | ATT instance / boss journal lookup |
| --- | --- | --- |
| Classic Era and Season of Discovery (1.15.9) | The Era family's Vanilla menu has no journal button. Its inventory lists the Cataclysm and Mists journal packages. The evidence for SoD is limited to these shared client files. [Era UI inventory][era-inventory] · [Vanilla menu][vanilla-menu] | Neither |
| Burning Crusade Classic Anniversary (2.5.6) | Uses the Vanilla menu. The UI inventory likewise lists journal packages for Cataclysm and Mists. [TBC UI inventory][tbc-inventory] · [Classic menu selection][classic-menu] | Neither |
| Wrath Classic (3.4) | The 3.4.3 micro menu has no journal button. The exact 3.4.5 UI is unverified. [Wrath menu][wrath-ui] | Neither |
| Titan Reforged (3.80.2) | Its Wrath-family menu has no journal button. Its inventory lists the Cataclysm and Mists journal packages. [Titan UI inventory][titan-inventory] · [Wrath-family menu][wrath-menu] | Neither |
| Forever (1.60.1) | Before launch, Blizzard described a release without a Dungeon Journal. The menu includes a button controlled by game rules, and the package selects the full journal for other game types. Live availability remains unverified. [Developer interview][forever-interview] · [Forever menu][forever-menu] · [Forever package][forever-toc] | Neither |
| Cataclysm Classic (4.4.2) | Blizzard documents **Shift-J** to open the Dungeon Journal, and the Cata package loads it. [Blizzard's Cataclysm Classic guide][cata-guide] · [Cata package][cata-toc] | Neither |
| Mists of Pandaria Classic (5.5.4) | The Mists package loads the journal, and its menu has a journal button. [Mists package][mists-toc] · [Mists menu][mists-menu] | Instance only |
| Retail (12.1.5 live, 12.1.7 PTR) | The Mainline package loads the Encounter Journal in both snapshots. [Live package][retail-toc] · [PTR package][retail-ptr] | Both |

### Difficulty, group finding, and challenge modes

`Difficulty.ID` identifies a mode, such as Heroic or Mythic. A
`MapDifficulty` record has its own row ID and associates a physical
`MapID` with a `DifficultyID` and settings such as `MaxPlayers`. ATT uses
the mode ID for `GetDifficultyInfo` and for a character's lockout. ATT can
also group several modes into one difficulty header and match its member
IDs against the character's saves. [MapDifficulty schema][difficulty-schema] ·
[ATT difficulty groups][difficulty-groups] · [Difficulty names][difficulty-class] ·
[Lockout matching][difficulty-lock]

| Table | What the ID identifies | How ATT uses the feature |
| --- | --- | --- |
| [`LFGDungeons`][lfg-schema] | A Dungeon Finder entry, which can specify a physical map and difficulty. | ATT looks up names and icons with `GetLFGDungeonInfo` and uses the queue entry ID to query random dungeon rewards. [Dungeon headers][lfg-headers] · [Random dungeon rewards][lfg-rewards] |
| [`GroupFinderActivity`][activity-schema] | A premade group activity, which can refer to an area, map, difficulty, or challenge mode. | The Raid Assistant checks the player's active listing and can remove it through `C_LFGList`. It needs only the listing state for that action. [Raid Assistant][lfg-list] |
| [`MapChallengeMode`][challenge-schema] | A challenge-mode entry with its own ID and a physical `MapID`. | ATT's unit tooltip checks whether a challenge is active via `C_ChallengeMode.IsChallengeModeActive()` or difficulty 8. [Challenge check][challenge-active] |

## Proposed encounter keys and loot placement

The `UiMapID` rename leaves `inst()` and `e()` unchanged. In the current format,
`e(713)` identifies Garalon's journal entry. A separate source format could
use `e(DungeonEncounter.ID)` to set `dungeonEncounterID` for the fight.
Where the build confirms the link to battle
**1463**, `e(1463)` would retain `journalEncounterID = 713`. Links of type
`journal:0` and `journal:1` would still use journal instance and encounter
IDs respectively. Without a journal link, ATT could still show the fight,
its NPC or object, and its loot.
[Current encounter shortcut][encounter-shortcut] · [Journal link lookup][journal-link] ·
[Encounter fallback][encounter-fallback]

The Parser would import the two tables from the **same WoW flavour and
exact client build**. Together these identify a snapshot. Each row ID is
keyed within that snapshot. The current Wago loader reads table and locale
from the filename and keeps rows by ID, so the two inputs would need to be
selected before that cache combines files. [Wago input selection][wago-input] ·
[Wago row cache][wago-row]

| Snapshot table | Row key | Fields used for the lookup |
| --- | --- | --- |
| `DungeonEncounter` | `ID` | `MapID`, `DifficultyID` |
| `JournalEncounter` | `ID` | `JournalInstanceID`, `DungeonEncounterID` where available |

Where the field exists, the direct foreign key is
`JournalEncounter.DungeonEncounterID → DungeonEncounter.ID`. The Parser
would check that the target row exists, then index the journal rows by
battle ID. That reverse index must permit multiple entries.
[JournalEncounter schema][journal-encounter] · [Early Burning Crusade Classic layout][journal-old-layout]

| Journal rows for a fight | Proposed ATT behaviour |
| --- | --- |
| None, or the build lacks the field | Keep the fight and its loot available with the journal link unset. |
| One | Use the link when the entry applies to the instance and difficulty of this ATT node. Check an explicit author-supplied link against the same snapshot and report conflicts. |
| Several | Keep the candidates. Link a variant when its source or verified difficulty identifies one entry. Leave the parent fight's link unset while the choice is ambiguous. |

The Parser would collect each entry's `UiMapID` and the views in
`JournalEncounterXMapLoc`, retain their display conditions and check the
views against `UiMapAssignment` in the same build. A boss marker alone
cannot establish the player's floor. [Journal map locations][mists-map-locations] ·
[Map assignments][mists-assignments]

ATT's existing instance and difficulty nodes would place each fight in the
loot tree. The same battle ID could appear at several difficulties. Within
each difficulty, shared drops would appear once, and exclusive items would
stay under the relevant NPC or other variant. Journal loot rows could help
check these authored sources. A missing `JournalItemXDifficulty` row leaves
the item's difficulty coverage undetermined by that lookup.

For **Garalon**, a third-party export of Retail **10.1.7.51187** shows
journal entry **713** pointing to battle **1463** on map **1009**. The same
export assigns item **86830** to difficulty **7** and item **86963** to
difficulties **5** and **6** for that journal entry. ATT would keep each
item under its applicable difficulty even though the battle ID is shared.
[Garalon journal row][garalon-journal-row] · [Battle row][garalon-battle-row] ·
[Journal loot rows][garalon-loot-rows] · [Loot difficulties][garalon-loot-difficulties]

For **Cache of Madness**, the same export has four journal entries
(**177–180**) pointing to battle **788**. The battle row has `MapID = 309`,
while the journal entries' parent, `JournalInstance 76`, has `MapID = 859`.
The import would retain the direct links and both map values, and flag
the mismatch before assigning a fight to an ATT location. Confirming which
ID a client reports during the encounter on map **859** requires an in-game
event capture. [Four journal rows][madness-journal-rows] ·
[Battle row][madness-battle-row] · [Parent journal instance][madness-instance-row]

ATT already separates the original raid on map **309** from the revamped
dungeon on map **859**. In the dungeon, the common drops group contains
item **69630** once for all four bosses. Item **69635** belongs under
Gri'lek (NPC **52258**, journal entry **177**). In the original raid,
Gri'lek is NPC **15082** and drops
item **19939**. The proposed battle key would leave those items at their
existing instance, difficulty, and variant nodes. [Instance mappings][zg-maps] ·
[Shared and variant dungeon drops][madness-dungeon-loot] · [Raid drops][madness-raid-loot]

## UI maps, area names, and the Mini List

A coordinate's map identifies the UI view in which its X and Y values make
sense. The Parser preserves that ID in both packed points and explicit
`{x, y, UiMapID}` triples. At runtime ATT indexes `UiMapID`, `maps`, and
the UI views in `coords` for location searches. It passes
the UI map ID to `C_Map.GetMapInfo` and uses it to construct a
`UiMapPoint` for a waypoint. [Coordinate export][coords] · [Map cache][map-cache] ·
[Waypoints][waypoints]

`app.RealMapID` holds the result of `C_Map.GetBestMapForUnit("player")`, which
can be nil. `app.CurrentMapID` holds the location ATT resolved for the Mini
List and Local List. It can be a client UiMap ID or an internal ATT key.
Here **0** means ATT could not resolve the location. The Mini List looks up
the resulting key in ATT's `UiMapID` index to find its content. [Map resolution][resolve] ·
[Mini List lookup][mini] · [Local List lookup][local-list] · [Blizzard map API][map-api]

`UiMapXMapArt` associates a UI map with a `UiMapArt` record and carries a
`PhaseID`, so a single view can have different artwork as the world changes.
ATT asks `C_Map.GetMapArtID(uiMapID)` which art is active. A group lists the
art IDs that select its content on that view in `zoneTextArtIDs`.
For example, art **962** on the Silithus map selects **Silithus (The Wound)**
in the Mini List. ATT checks that art match before checking zone names.
[Map art schema][art-schema] · [Map art association][art-association] ·
[Blizzard map art API][art-api] · [Silithus data][silithus-art] ·
[Art registration][art-registration] · [Art matching][art-match]

A group's `zoneTextAreaID` or `zoneTextAreaIDs` serves two purposes. ATT
uses `C_Map.GetAreaInfo` on the first area to supply a localized map label.
It also registers **every** listed area as a way to recognize the group
from a parent map. When the group has no map ID of its own, ATT assigns a
negative one, adds it to the group's maps, and indexes the group under it.
At location changes, ATT compares the registered area's localized name with
the reported zone, subzone, or instance name. A match selects the group's
list key. `zoneTextNames` supplies additional aliases. An instance with a
header can also register its localized header name.
[Area and name registration][remap] ·
[Location matching][resolve]

For exploration, ATT passes a **UiMap ID** and a **position** to
`C_MapExplorationInfo.GetExploredAreaIDsAtPosition`. The returned identifiers
are explored **area IDs**. ATT tracks them as `explorationID` values and
displays an exploration's name with `C_Map.GetAreaInfo(explorationID)`.
[Exploration class][explore-class] · [Player exploration update][explore-player] ·
[Blizzard exploration API][explore-api]

An exploration achievement criterion (type 43) uses a `WorldMapOverlay` ID as
its asset. In the Classic data, an overlay references a `UiMapArt` and up to
four `AreaTable` IDs. The Parser uses the first area to link the criterion to
an existing ATT exploration entry. For referenced overlays it exports the
populated area IDs in `L.WORLD_MAP_OVERLAY_DATA`, keyed by overlay ID. ATT
counts the criterion as complete when the character has explored any listed
area. [Classic overlay data][overlay-csv] · [Parser criteria linking][overlay-link] ·
[Overlay export][overlay-export] · [Exploration criterion progress][overlay-progress]

### How the Mini List chooses and caches a view

When `C_Map.GetBestMapForUnit("player")` returns `nil`, ATT can match an
instance by the name from `GetInstanceInfo()`. If the instance has no
explicit `UiMapID`, the instance class returns `maps[1]`. That first view
can belong to a different physical map. The field rename preserves this
fallback.
[Missing player map][nil-player-map] · [Name match][detect] · [Instance map field][instance-map-field]

Choosing a view and caching its contents are separate steps. The Mini List
can share a list between floors unless another view has additional instance
or map groups. For example, the original Zul'Gurub raid appears on **233**
and **337**, while the dungeon appears on **337**. Opening **233** first
must still leave the dungeon available when the player opens **337**.
[Mini List cache][mini-cache] · [Shared map test][shared-map-test]

### Historical Mini List simulation

A check of [PR #1881][pr] at [revision `9e1ebbe6`][map-check-revision]
used DB2 builds **5.5.4.71317** for Mists Classic and **12.1.7.71586** for
Retail. ATT still called the UI view `mapID` at that revision. The links below
point to the same category exports on the branch's original base commit.
The check matched each `inst()` record's explicit `mapID` and `maps` in
`Categories/Instances.lua` to `UiMapAssignment`, keeping targets in that
build's `Map` table, including **0**. Multiple physical maps appeared on
**4 of 105** Mists records and **11 of 204** Retail records. One record can
cover several versions of a dungeon by design.
[Mists assignments][check-mists-assign] · [Mists maps][check-mists-map] ·
[Retail assignments][check-retail-assign] · [Retail maps][check-retail-map]

A Lua 5.1 simulation of that revision supplied one instance with the
matching name at a time and preserved the exported order of `maps`. For
each of the six cases, the stub for `C_Map.GetBestMapForUnit("player")`
returned a valid UiMap and then `nil` in separate runs. The results below
are simulated `app.CurrentMapID` values. Their frequency in game is unknown.

| Instance | Export | Physical `Map.ID` | Supplied UiMap → result | Result with `nil` | Fallback view's `Map.ID` |
| --- | --- | ---: | ---: | ---: | ---: |
| Zul'Gurub | [Mists][check-mists-zg] · [Retail][check-retail-zg] | 859 | 337 → 337 | 233 | 309 |
| Scarlet Monastery | [Mists][check-mists-sm] · [Retail][check-retail-sm] | 1004 | 435 → 435 | 302 | 189 |
| Tomb of Sargeras | [Retail][check-retail-tomb] | 1676 | 850 → 850 | 645 | 1462 |
| Castle Nathria | [Retail][check-retail-nathria] | 2296 | 1735 → 1735 | 1734 | 2222 |

The Zul'Gurub test used the record with `maps = {233, 337}`. A separate
[dungeon record][check-retail-zg-dungeon] specifies `mapID = 337` directly.
For Scarlet Monastery, both **435** and **436** belong to **1004**.
Knowing the physical map rules out **302** but still leaves two floors.

Across all category exports at that revision, **83 of 83** explicit
`mapID` fields in [Mists][check-mists-categories] and **95 of 95** in
[Retail][check-retail-categories] matched a `UiMap` row in the respective
build. A wider scan of `m()`, `mapID`, `maps`, `maps_disp` and the map keys
in `coords` found **30** distinct values missing from [Mists UiMap][check-mists-ui]
and **6** missing from [Retail UiMap][check-retail-ui]. For example, **805**
in Scarlet Monastery's `maps` is absent in Mists and belongs to physical
map **1618** in [Retail][check-retail-assign]. Keep unmatched values for
review. A row with the same number in `Map` cannot establish their meaning.

## ATT map fields and compatibility

Use `UiMapID` wherever ATT data previously used `mapID` for a UI view.
For example, the Zul'Gurub dungeon's `mapID = 337` becomes `UiMapID = 337`.
The same key identifies map objects in the Parser, generated data, symbolic
queries and runtime cache. Regenerate the database with the matching Parser
when updating the runtime. [ATT field types][att-map-fields] · [Shortcuts][map-shortcuts] ·
[Object export order][map-export-order] · [Parser attachments][map-attachments]

| ATT data | Meaning on this branch |
| --- | --- |
| `m(id)`, `map(id)` | Both constructors take a UI view and set `UiMapID`. Their syntax and numbers stay the same. [Shortcut tests][map-field-test] |
| `maps`, `maps_disp` | `maps` associates views with content. The [information line][map-display] can use `maps_disp` when `maps` is absent. Display-only views do not populate the location index. |
| `coord = {x, y, id}`, `coords[id]`, `_maps` | Use UI views for coordinates and for attaching content to map nodes. |
| `inst(id)`, `e(id)`, `savedInstanceID` | Keep ATT's instance and encounter keys and the physical map used for lockouts. |
| Internal list keys | ATT uses negative keys for area, name and art remaps. Some clients also have synthetic positive keys. |

For example, Forever's [Blackmaw Hold][blackmaw-view] uses instance key
**2974**, area **16554** and a [synthetic UI key][synthetic-views] of
**9974**. ATT adds 7000 to the instance key so the Mini List can show the
dungeon when the area matches. The entrance coordinate still uses Azshara's
UI map. A positive key alone does not guarantee a row in the client's `UiMap`.

**Search and saved settings.** Use `/att UiMapID:337` to open the Mini List.
**`/att mapID:337` is deprecated** and still works. The first time the old
command receives a numeric ID after each UI load, ATT prints the replacement.
Search links accept `map`, `mapID`, `uimap` and `UiMapID` without regard to
case and never trigger that warning. The tooltip preference keeps its old
key, and the Local List can read an older saved view.
[Search][map-search] · [Commands][map-commands] ·
[Tooltip setting][map-tooltip] · [Local List][local-list]

**Saved shortcuts.** ATT stores `pathVersion = 2` on each [new shortcut][shortcut-write].
The [upgrade][shortcut-format] converts the map key and each complete map
segment in unversioned shortcuts, including paths stored as keys in
`removedPaths`. It then marks the shortcut as version 2. Version 2 map
hashes are literal. ATT preserves unknown versions without displaying them.
In the [shortcut test][saved-shortcut-test], for example,
`ROOT>headerID1>mapID12>mapID83>questID97266` becomes
`ROOT>headerID1>UiMapID12>UiMapID83>questID97266`. The full path selects the
same occurrence of the quest even when another group lists it first.

[Prime][shortcut-restore] also checks [older backups][shortcut-backup-test]
restored after the account upgrade. When `ROOT` and `ROOTNOKEY` point to
the same Main List row, both spellings toggle one shortcut. Before
choosing a replacement source, Prime [combines compatible fields](att-database-and-cache-design.md#restoring-incomplete-backups)
from records with the same upgraded path. The first record keeps its
position and settings.

If one occurrence of a quest disappears, a second shortcut to the same
quest keeps its own path. The missing shortcut reappears in its original
position when its source returns. A backup with only the key and ID
cannot bring back an explicitly removed path. Removing a Main List
shortcut preserves a separately saved hidden source, even when an old
backup adds it after login and the list has yet to refresh.
If the player adds that Main List shortcut back and removes it again,
an older hidden shortcut that already excludes it can still borrow a
hidden source or move to a unique, unclaimed Main List location.
Shortcuts pinned to a specific hidden path keep that restriction.

With no Main List match, Ctrl + right-click distinguishes original
hidden rows that share a `UiMapID`. A detached copy with only that ID
cannot choose between them. See [Restoring shortcuts](att-database-and-cache-design.md#restoring-shortcuts)
for quest 97266 and the Winterspring example. The shared lookup still
treats `mapID429` and `UiMapID429` as distinct hashes.
[Saved paths][map-paths] · [Path tests][map-path-tests]

Popout windows use plain paths. ATT moves their saved settings, profile
positions and frame anchors to the new paths. The [one-time account upgrade][map-path-upgrade]
converts [List, Item Filter and Debugger data](att-database-and-cache-design.md#saved-tool-data).
Manual [Debugger imports][debug-import] apply the same map conversion before
cloning the groups and saving their history.

**TomTom waypoints.** ATT saves the waypoint's sources in `sourcePath`
and the groups to check for completion in `thingPaths`. ATT starts each
new string with one `ATTv2:` marker, even when it contains several paths
separated by semicolons. ATT shortcuts and popouts keep their plain paths.

| Saved path | How ATT reads it |
| --- | --- |
| `ROOT>mapID429` | Upgrade the unversioned UI map segment to `UiMapID429` in memory. |
| `ATTv2:ROOT>UiMapID429` | Look up `UiMapID429` exactly. |
| `ATTv2:ROOT>mapID429` | Keep `mapID429` distinct for a future physical map key. |

ATT restores the tooltip only when every source resolves. If a source is
missing or either field has an unknown version, ATT passes the original
options and arguments to TomTom unchanged. Reading old paths leaves the
saved strings intact.

Automatic removal requires every path in both lists to resolve, whether
unversioned or version 2. Every Thing must be done. ATT caches only
successful lookups under the full string, including any marker. Later
checks retry missing paths as data arrives, even if TomTom adds the
same paths again. [Writing paths][tomtom-write] ·
[Reading paths][tomtom-paths] · [Restoring pins][tomtom-restore] ·
[Automatic removal][tomtom-removal] ·
[Waypoint tests][tomtom-tests]

**Other addons.** Read `group.UiMapID` and use
`app.SearchForField("UiMapID", id)` for direct lookups. The old field and
cache key have no runtime alias. The flight point index is
`flightPathsByUiMapID`. Keep the field names defined by Blizzard and other
addons. For example, `C_Map.GetMapChildrenInfo` still supplies
`mapInfo.mapID`. [Map cache][map-cache] · [Blizzard map fields][quest-map-fields] ·
[Runtime tests][ui-map-test]

## Proposed physical map keys

In a future format, ATT could reserve `mapID` for `Map.ID`. Keeping the two
indexes separate matters even when the numbers match. For example,
[Dire Maul][check-retail-dm] uses `inst(230)`, `savedInstanceID = 429` and
views **234** and **240**. [Temple of the Jade Serpent][check-retail-temple]
uses `inst(313)`, physical map **960**, views **429** and **430**, and an
entrance on **371**. In the proposed format, `mapID = 429` would find Dire
Maul and `UiMapID = 429` would find the temple.
[Retail maps][check-retail-map] · [Retail UI maps][check-retail-ui]

A future `inst(Map.ID)` format would need to distinguish older source data
explicitly. The Dire Maul record above would use `inst(429)` and retain
`journalInstanceID = 230` for journal APIs and links. The other wings on
**429** would need separate entries. A physical ID alone cannot identify
a wing, a journal entry or a particular save. The
[encounter proposal](#proposed-encounter-keys-and-loot-placement) has its
own requirements for linking battles to journal entries.

A separate Mini List change could check candidate views against the same
build's `UiMapAssignment` when the player has no reported view. The physical
map, wing, event and difficulty could narrow the candidates. ATT could
choose a floor when exactly one remains and otherwise show the instance
or a verified default. Entrances and encounter markers would stay separate
from floors. List remaps would preserve the player's reported position.

## Related tables

These client tables describe relationships beyond the ATT Parser inputs
used above.

| Table | Relationship |
| --- | --- |
| [`UiMapGroupMember`][group-schema] | Places a `UiMapID` in a `UiMapGroupID` with a `FloorIndex` and `RelativeHeightIndex`. |
| [`UiMapLink`][link-schema] | Connects a `ParentUiMapID` and a `ChildUiMapID` with UI bounds (`UiMin`, `UiMax`). |
| [`WMOAreaTable`][wmo-schema] | Associates a world model and group (`WMOID`, `WMOGroupID`) with an `AreaTableID`. |

[map-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/Map.dbd#L1-L23
[ui-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMap.dbd#L1-L16
[area-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/AreaTable.dbd#L1-L14
[assign-schema]: ../.contrib/src/Parser/DB/Types/UiMapAssignment.cs#L9-L23
[assign-csv]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/01%20-%20Classic/UiMapAssignment.1.15.9.70576.csv#L20
[uimap-csv]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/01%20-%20Classic/UiMap.1.15.9.70576.csv#L21
[area-csv]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/01%20-%20Classic/AreaTable.1.15.9.70576.csv#L10
[map-export]: ../.contrib/src/Parser/Export/Object%20Data/MapData.cs#L80-L90
[tuning-export]: ../.contrib/src/Parser/Export/Object%20Data/MapData.cs#L98-L105
[journal-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalInstance.dbd#L1-L10
[journal-lookup]: ../src/Classes/Maps.lua#L1194-L1209
[sod-inst]: ../.contrib/.db/season%20of%20discovery/00%20-%20DB/InstanceDB.lua#L18
[sod-ids]: ../.contrib/.db/season%20of%20discovery/00%20-%20DB/InstanceDB.lua#L47-L49
[wing-ids]: ../.contrib/.db/season%20of%20discovery/00%20-%20DB/InstanceDB.lua#L213-L214
[scarlet-area]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/01%20-%20Classic/AreaTable.1.15.9.70576.csv#L1202
[map-constants]: ../.contrib/.db/shared/lib/Constants/Maps.lua#L177
[pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/1881
[instance-class]: ../src/Classes/Maps.lua#L1146-L1162
[detect]: ../src/Classes/Maps.lua#L52-L80
[locks]: ../src/Classes/Maps.lua#L1285-L1311
[instance-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L100-L116
[coords]: ../.contrib/src/Parser/FieldTypes/Coords.cs#L177-L193
[map-cache]: ../src/Cache.lua#L583-L625
[waypoints]: ../src/UI/Waypoints.lua#L60-L63
[resolve]: ../src/Classes/Maps.lua#L84-L99
[mini]: ../src/UI/Windows/Mini%20List.lua#L155-L156
[local-list]: ../src/UI/Windows/Local%20List.lua#L105-L114
[map-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapDocumentation.lua#L25-L37
[art-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMapArt.dbd#L1-L5
[art-association]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMapXMapArt.dbd#L1-L5
[art-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapDocumentation.lua#L91-L103
[silithus-art]: ../.contrib/.db/standard/02%20-%20Outdoor%20Zones/01%20Kalimdor/Silithus%20%28The%20Wound%29.lua#L17
[art-registration]: ../src/Cache.lua#L683-L687
[art-match]: ../src/Classes/Maps.lua#L95-L103
[remap]: ../src/Cache.lua#L700-L761
[explore-class]: ../src/Classes/Maps.lua#L402-L406
[explore-player]: ../src/Classes/Maps.lua#L775-L781
[explore-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapExplorationDocumentation.lua#L11-L23
[overlay-csv]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/01%20-%20Classic/WorldMapOverlay.1.15.9.70576.csv#L1
[overlay-link]: ../.contrib/src/Parser/Framework/Framework.Processing.cs#L2966-L2974
[overlay-export]: ../.contrib/src/Parser/Framework/Framework.cs#L3542-L3549
[overlay-progress]: ../src/Classes/Achievement%20Data.lua#L407
[group-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMapGroupMember.dbd#L1-L7
[link-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMapLink.dbd#L1-L10
[wmo-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/WMOAreaTable.dbd#L1-L13
[difficulty-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/MapDifficulty.dbd#L1-L9
[journal-encounter]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounter.dbd#L1-L15
[dungeon-encounter]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/DungeonEncounter.dbd#L1-L10
[journal-creature]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounterCreature.dbd#L1-L9
[journal-section]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounterSection.dbd#L1-L18
[journal-item]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounterItem.dbd#L1-L8
[encounter-diff]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounterXDifficulty.dbd#L1-L4
[item-diff]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalItemXDifficulty.dbd#L1-L4
[lfg-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/LFGDungeons.dbd#L1-L10
[activity-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/GroupFinderActivity.dbd#L1-L21
[challenge-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/MapChallengeMode.dbd#L1-L9
[encounter-class]: ../src/Classes/Encounter.lua#L5
[encounter-fallback]: ../src/Classes/Encounter.lua#L53
[heart-map]: ../.contrib/.db/standard/00%20-%20DB/InstanceDB.lua#L113
[garalon-boss]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/05%20-%20Mists%20of%20Pandaria/3%20-%20Heart%20of%20Fear.lua#L524
[garalon-crit]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/05%20-%20Mists%20of%20Pandaria/3%20-%20Heart%20of%20Fear.lua#L81
[garalon-mists]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/05%20-%20Mists%20of%20Pandaria/Criteria.5.5.4.71089.csv#L9224
[garalon-tww]: ../.contrib/.db/standard/.config/.wago/11%20-%20The%20War%20Within/Criteria.11.2.7.65299.csv#L8925
[garalon-conversion]: https://github.com/6dreams/reminder-reborn/blob/62ff45999517557d2120b06dcd4656f6d0583420/EncounterJournalParser.lua#L66
[difficulty-groups]: ../.contrib/.db/shared/constants/difficultyIDs.lua#L68
[difficulty-class]: ../src/Classes/Difficulty.lua#L101
[difficulty-lock]: ../src/Classes/Difficulty.lua#L132
[boss-kill]: ../src/Classes/Maps.lua#L1375-L1402
[lfg-headers]: ../src/Classes/Header.lua#L48
[lfg-rewards]: ../src/UI/Windows/World%20Quests.lua#L498
[lfg-list]: ../src/UI/Windows/Raid%20Assistant.lua#L730
[challenge-active]: ../src/Modules/Tooltip.lua#L1277-L1281
[att-interfaces]: ../AllTheThings.toc#L6
[att-interface-check]: ../src/WoW%20API%20Wrappers.lua#L2
[game-map-journal]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/EncounterJournalDocumentation.lua#L56-L68
[entrances]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/EncounterJournalDocumentation.lua#L11-L22
[entrance-fields]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/EncounterJournalDocumentation.lua#L246-L255
[era-inventory]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/ui-toc-list.txt#L106-L107
[vanilla-menu]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_MicroMenu/Vanilla/MicroMenuContainerOverrides.lua#L2-L15
[tbc-inventory]: https://github.com/Gethe/wow-ui-source/blob/68e0a2ec559d9761dfc4e7f864c3944f9d758a49/Interface/ui-toc-list.txt#L106-L107
[classic-menu]: https://github.com/Gethe/wow-ui-source/blob/68e0a2ec559d9761dfc4e7f864c3944f9d758a49/Interface/AddOns/Blizzard_MicroMenu/Blizzard_MicroMenu_Classic.toc#L1-L13
[titan-inventory]: https://github.com/Gethe/wow-ui-source/blob/7014c309a25338905c41dc3799a93f9719ebb533/Interface/ui-toc-list.txt#L104-L105
[wrath-menu]: https://github.com/Gethe/wow-ui-source/blob/7014c309a25338905c41dc3799a93f9719ebb533/Interface/AddOns/Blizzard_MicroMenu/Wrath/MicroMenuContainerOverrides.lua#L2-L17
[forever-menu]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_MicroMenu/Camelot/MicroMenuContainerOverrides.lua
[forever-toc]: https://github.com/Gethe/wow-ui-source/blob/d9c22e32cb240afb82bb2ecefbb78ef935333f59/Interface/AddOns/Blizzard_EncounterJournal/Blizzard_EncounterJournal.toc
[cata-toc]: https://github.com/Gethe/wow-ui-source/blob/a1ca983a43a7aa73b5764d3245925ba40869fce3/Interface/AddOns/Blizzard_EncounterJournal/Blizzard_EncounterJournal_Cata.toc
[mists-toc]: https://github.com/Gethe/wow-ui-source/blob/b440d809126599ab29ce7a85cb4be18266d48883/Interface/AddOns/Blizzard_EncounterJournal/Blizzard_EncounterJournal_Mists.toc#L1-L9
[mists-menu]: https://github.com/Gethe/wow-ui-source/blob/b440d809126599ab29ce7a85cb4be18266d48883/Interface/AddOns/Blizzard_MicroMenu/Mists/MicroMenuContainerOverrides.lua#L2-L17
[retail-toc]: https://github.com/Gethe/wow-ui-source/blob/ab5cb850a3f65e742959e379c4689353a2f4549f/Interface/AddOns/Blizzard_EncounterJournal/Blizzard_EncounterJournal_Mainline.toc
[retail-ptr]: https://github.com/Gethe/wow-ui-source/blob/fbb18ce126862cedee284308dec404ff93fa27b1/Interface/AddOns/Blizzard_EncounterJournal/Blizzard_EncounterJournal.toc
[wrath-ui]: https://github.com/Gethe/wow-ui-source/blob/564ca565fd2de4d1bd4ca787d75d9f8c6d1ffcde/Interface/FrameXML/MainMenuBarMicroButtons.lua#L5-L15
[journal-origin]: https://worldofwarcraft.blizzard.com/en-us/news/2943357/42-dungeon-journal-preview
[cata-guide]: https://worldofwarcraft.blizzard.com/en-us/news/24095666
[forever-interview]: https://www.mmorpg.com/interviews/blizzcon-2026-interview-chatting-wow-forevers-campsites-horizontal-progression-and-more-with-blizzard-2000138932-30
[encounter-shortcut]: ../.contrib/.db/shared/functions/Shortcuts.lua#L2119-L2125
[journal-link]: ../src/Modules/Search.lua#L73-L74
[wago-input]: ../.contrib/src/Parser/DB/WagoData.cs#L159-L166
[wago-row]: ../.contrib/src/Parser/DB/WagoData.cs#L1208-L1217
[journal-old-layout]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounter.dbd#L17-L35
[garalon-journal-row]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/journalencounter.csv#L391
[garalon-battle-row]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/dungeonencounter.csv#L427
[garalon-loot-rows]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/journalencounteritem.csv#L3241-L3246
[garalon-loot-difficulties]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/journalitemxdifficulty.csv#L6003-L6009
[madness-journal-rows]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/journalencounter.csv#L61-L64
[madness-battle-row]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/dungeonencounter.csv#L221
[madness-instance-row]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/journalinstance.csv#L17
[zg-maps]: ../.contrib/.db/standard/00%20-%20DB/InstanceDB.lua#L35-L39
[madness-dungeon-loot]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/04%20-%20Cataclysm/2%20-%20Dungeons/Zul%27Gurub.lua#L893-L907
[madness-raid-loot]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/1.7%20Zul%27Gurub.lua#L1556-L1562
[client-inventory]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/docs/deprecated-wow-api-audit.md#L21
[era-config]: ../.contrib/.db/standard/.config/classic/01%20-%20Classic%20Era.config#L10
[sod-config]: ../.contrib/.db/season%20of%20discovery/.config/season%20of%20discovery.config#L8
[classic-inputs]: https://github.com/ATTWoWAddon/AllTheThings/tree/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/01%20-%20Classic
[sha-att]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/05%20-%20Mists%20of%20Pandaria/1%20-%20World%20Bosses.lua#L779-L782
[sha-assignment]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/05%20-%20Mists%20of%20Pandaria/UiMapAssignment.5.5.4.71089.csv#L2763
[elwynn-tbc]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/02%20-%20The%20Burning%20Crusade/UiMapAssignment.2.5.6.70577.csv#L1237
[elwynn-titan]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/Titanforged/.config/.wago/CN-%20Titanforged/UiMapAssignment.3.80.2.70522.csv#L1844
[elwynn-forever]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/forever/.config/.wago/UiMapAssignment.1.60.1.71139.csv#L20
[elwynn-mists]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/05%20-%20Mists%20of%20Pandaria/UiMapAssignment.5.5.4.71089.csv#L3534
[elwynn-retail]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/12%20-%20Midnight/UiMapAssignment.12.1.5.70961.csv#L218
[elwynn-retail-second]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/12%20-%20Midnight/UiMapAssignment.12.1.5.70961.csv#L6121
[outdoor-art]: https://wago.tools/db2/UiMapXMapArt/csv?build=1.15.9.70576
[outdoor-wmo]: https://wago.tools/db2/WMOAreaTable/csv?build=1.15.9.70576
[outdoor-poi]: https://wago.tools/db2/AreaPOI/csv?build=1.15.9.70576
[outdoor-links]: https://wago.tools/db2/UiMapLink/csv?build=2.5.6.70577
[outdoor-groups]: https://wago.tools/db2/UiMapGroupMember/csv?build=5.5.4.71089
[mists-battles]: https://wago.tools/db2/DungeonEncounter/csv?build=5.5.4.71089
[mists-journal]: https://wago.tools/db2/JournalEncounter/csv?build=5.5.4.71089
[mists-instances]: https://wago.tools/db2/JournalInstance/csv?build=5.5.4.71089
[era-battles]: https://wago.tools/db2/DungeonEncounter/csv?build=1.15.9.70576
[tbc-battles]: https://wago.tools/db2/DungeonEncounter/csv?build=2.5.6.70577
[titan-battles]: https://wago.tools/db2/DungeonEncounter/csv?build=3.80.2.70522
[forever-battles]: https://wago.tools/db2/DungeonEncounter/csv?build=1.60.1.71139
[retail-battles]: https://wago.tools/db2/DungeonEncounter/csv?build=12.1.5.70961
[retail-journal]: https://wago.tools/db2/JournalEncounter/csv?build=12.1.5.70961
[mists-loot]: https://wago.tools/db2/JournalEncounterItem/csv?build=5.5.4.71089
[mists-loot-diffs]: https://wago.tools/db2/JournalItemXDifficulty/csv?build=5.5.4.71089
[era-lfg]: https://wago.tools/db2/LFGDungeons/csv?build=1.15.9.70576
[era-activities]: https://wago.tools/db2/GroupFinderActivity/csv?build=1.15.9.70576
[mists-challenge]: https://wago.tools/db2/MapChallengeMode/csv?build=5.5.4.71089
[cata-journal]: https://wago.tools/db2/JournalEncounter/csv?build=4.4.2.60895
[mists-physical]: https://wago.tools/db2/Map/csv?build=5.5.4.71089
[mists-map-diff]: https://wago.tools/db2/MapDifficulty/csv?build=5.5.4.71089
[mists-diff]: https://wago.tools/db2/Difficulty/csv?build=5.5.4.71089
[tbc-map-diff]: https://wago.tools/db2/MapDifficulty/csv?build=2.5.6.70577
[titan-map-diff]: https://wago.tools/db2/MapDifficulty/csv?build=3.80.2.70522
[garalon-assignments]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/05%20-%20Mists%20of%20Pandaria/UiMapAssignment.5.5.4.71089.csv#L3137-L3143
[mists-assignments]: https://wago.tools/db2/UiMapAssignment/csv?build=5.5.4.71089
[mists-map-locations]: https://wago.tools/db2/JournalEncounterXMapLoc/csv?build=5.5.4.71089
[mists-journal-creatures]: https://wago.tools/db2/JournalEncounterCreature/csv?build=5.5.4.71089
[mists-creatures]: https://wago.tools/db2/Creature/csv?build=5.5.4.71089
[mists-sections]: https://wago.tools/db2/JournalEncounterSection/csv?build=5.5.4.71089
[retail-maps]: https://wago.tools/db2/Map/csv?build=12.1.5.70961
[retail-instances]: https://wago.tools/db2/JournalInstance/csv?build=12.1.5.70961
[nil-player-map]: ../src/Classes/Maps.lua#L193-L196
[instance-map-field]: ../src/Classes/Maps.lua#L1160-L1162
[map-check-revision]: https://github.com/ATTWoWAddon/AllTheThings/tree/9e1ebbe69d8c7d81ab6b915d0713ae4851aac182
[check-mists-assign]: https://wago.tools/db2/UiMapAssignment/csv?build=5.5.4.71317
[check-mists-map]: https://wago.tools/db2/Map/csv?build=5.5.4.71317
[check-mists-ui]: https://wago.tools/db2/UiMap/csv?build=5.5.4.71317
[check-retail-assign]: https://wago.tools/db2/UiMapAssignment/csv?build=12.1.7.71586
[check-retail-map]: https://wago.tools/db2/Map/csv?build=12.1.7.71586
[check-retail-ui]: https://wago.tools/db2/UiMap/csv?build=12.1.7.71586
[check-mists-categories]: https://github.com/ATTWoWAddon/AllTheThings/tree/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Mists/Categories
[check-retail-categories]: https://github.com/ATTWoWAddon/AllTheThings/tree/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Standard/Categories
[check-mists-zg]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Mists/Categories/Instances.lua#L1228
[check-retail-zg]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Standard/Categories/Instances.lua#L1172
[check-retail-zg-dungeon]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Standard/Categories/Instances.lua#L21479-L21480
[check-mists-sm]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Mists/Categories/Instances.lua#L5492-L5493
[check-retail-sm]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Standard/Categories/Instances.lua#L5383-L5384
[check-retail-tomb]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Standard/Categories/Instances.lua#L37463-L37464
[check-retail-nathria]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Standard/Categories/Instances.lua#L47163-L47164
[check-retail-dm]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Standard/Categories/Instances.lua#L3748
[check-retail-temple]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/db/Standard/Categories/Instances.lua#L30582-L30583
[att-map-fields]: ../.contrib/.db/shared/functions/Shortcuts.lua#L199-L218
[map-shortcuts]: ../.contrib/.db/shared/functions/Shortcuts.lua#L2511-L2551
[map-attachments]: ../.contrib/src/Parser/Framework/Framework.Processing.cs#L4252-L4257
[map-search]: ../src/Modules/Search.lua#L77-L114
[quest-map-fields]: ../src/UI/Windows/World%20Quests.lua#L382-L387
[mini-cache]: ../src/UI/Windows/Mini%20List.lua#L409-L459
[map-export-order]: ../.contrib/src/Parser/Export/Export.cs#L33-L50
[shared-map-test]: ../tests/mini-list-shared-maps.lua#L71-L81
[map-commands]: ../src/Commands.lua#L436-L473
[map-paths]: ../src/Cache.lua#L432-L462
[map-path-upgrade]: ../lib/Refresh.lua#L360-L416
[shortcut-format]: ../lib/Refresh.lua#L296-L335
[shortcut-write]: ../src/UI/Windows/Prime.lua#L467-L514
[shortcut-restore]: ../src/UI/Windows/Prime.lua#L348-L389
[shortcut-backup-test]: ../tests/shortcuts.lua#L456-L518
[debug-import]: ../src/UI/Windows/Debugger.lua#L743-L773
[saved-shortcut-test]: ../tests/shortcuts.lua#L357-L385
[tomtom-write]: ../src/UI/Waypoints.lua#L125-L144
[tomtom-paths]: ../src/UI/Waypoints.lua#L388-L440
[tomtom-restore]: ../src/UI/Waypoints.lua#L450-L526
[tomtom-removal]: ../src/UI/Waypoints.lua#L547-L586
[tomtom-tests]: ../tests/tomtom-paths.lua
[map-path-tests]: ../tests/shortcuts.lua#L145-L157
[map-tooltip]: ../src/Settings/Pages/Interface%20-%20Information.lua#L1462-L1469
[ui-map-test]: ../tests/ui-map-id.lua#L74-L134
[map-display]: ../src/Settings/Pages/Interface%20-%20Information.lua#L1102-L1118
[map-field-test]: ../tests/ui-map-fields.lua#L14-L30
[synthetic-views]: ../.contrib/.db/shared/lib/Constants/Maps.lua#L1308-L1313
[blackmaw-view]: ../.contrib/.db/forever/dungeons%20%26%20raids/blackmaw%20hold.lua#L4-L10
