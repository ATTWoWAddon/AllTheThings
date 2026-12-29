# WoW map identifiers in ATT

`Map.ID`, `UiMap.ID`, and `AreaTable.ID` belong to separate namespaces. A
physical map can contain many named areas and appear in several map views.
ATT's `mapID` normally identifies a **UI map** (`UiMap.ID`). A dungeon or
raid declares its **physical map** (`Map.ID`) in `gameMapID`. Lockout
lookups still use the separate `savedInstanceID` mapping.
The [current ATT fields](#current-att-fields) also distinguish instance
and encounter keys. The [physical map](#proposed-physical-map-keys) and
[encounter](#proposed-encounter-keys-and-loot-placement) proposals describe
possible future formats.

| Blizzard table | What one row identifies | Where ATT uses it |
| --- | --- | --- |
| [`Map`][map-schema] | A physical game map, such as a continent or an instance | `gameMapID` for the location, `savedInstanceID` for character lockouts |
| [`UiMap`][ui-schema] | A player-facing map view, such as a zone or dungeon floor, with its own name. `ParentUiMapID` identifies the parent view where applicable | `mapID`, additional `maps`, coordinate maps, player position, waypoints |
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

## Current ATT fields

ATT's [type annotations][att-id-types] call a UI map ID `UiMapID` and a
physical map ID `GameMapID`. The [field declarations][att-map-fields] and
[Parser exports][map-export-order] use the following keys.

| ATT data | Meaning |
| --- | --- |
| `m(id)`, `map(id)` | Both [constructors][map-shortcuts] set `mapID` to the UI view. For example, the [Zul'Gurub dungeon][check-retail-zg-dungeon] uses `mapID = 337`. |
| `maps`, `maps_disp` | `maps` associates views with content. The [information line][map-display] can use `maps_disp` when `maps` is absent. Display-only views do not populate the [location index][map-cache]. |
| `coord = {x, y, id}`, `coords[id]`, `_maps` | [Coordinates][coord-types] use UI views. The Parser [attaches content][map-attachments] to map nodes by `mapID`. |
| `inst(id)` | The [constructor][map-shortcuts] sets `instanceID` to ATT's shared instance key. Before Wrath, it can move the first entry in `maps` into a missing `mapID` on a group with children. |
| `gameMapID` | The physical map for this version of the instance. For example, Forever's [Barrow Deeps][barrow-source] uses ATT key **78790** on [map **3052**][barrow-map] without a journal or a lockout mapping. |
| `journalInstanceID` | The [instance declaration][journal-instance-source] supplies a journal ID only for flavours that list this version of the instance. For example, Blackrock Depths has journal ID **228** in Mists and no entry in Cataclysm. |
| `savedInstanceID` | [InstanceDB][instance-db] supplies the physical map for [lockouts][locks] when it has a mapping for the instance key. |
| `e(id)` | The [constructor][encounter-shortcut] sets ATT's `encounterID`. Most keys come from `JournalEncounter.ID`. Some are NPC IDs or keys from another release. |
| `journalEncounterID` | The [entry for this version of the boss](#encounter-journal-entries), when the client's journal lists it. Garalon has key **713** and entry **713** in Mists. Ribbly has key **9543** and entry **382**. |
| `dungeonEncounterID` | The [battle on this map and difficulty](#dungeonencounterid-for-att-bosses), verified in `DungeonEncounter.ID` for the target build. The field uses the [`DungeonEncounterID` type][att-id-types]. |
| Internal list keys | ATT uses negative keys for area, name and art remaps. Some clients also have synthetic positive keys. |

For example, Forever's [Blackmaw Hold][blackmaw-view] uses instance key
**2974**, area **16554** and a [synthetic UI key][synthetic-views] of
**9974**. ATT adds 7000 to the instance key so the Mini List can show the
dungeon when the area matches. The entrance coordinate still uses Azshara's
UI map. A positive key alone does not guarantee a row in the client's `UiMap`.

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
reproduced exactly the same 99 pairs. The links from the journal to Garalon
and Sha of Anger remain inferred. ATT can still [identify each battle on its
map](#dungeonencounterid-for-att-bosses) independently of the journal.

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

The first argument to `inst(...)` is ATT's `instanceID`. Maintain
`gameMapID` on the dungeon or raid itself. Add `journalInstanceID` only
after checking the [journal rows for that flavour and
build](#which-att-keys-have-a-journal-row). Lockouts still use
`savedInstanceID`. A journal ID does not identify a UI view, but the
[name it supplies](#journal-names-and-the-mini-list) can affect which
view ATT selects when the player map is missing.

The [Parser shares `gameMapID` and `journalInstanceID`][journal-merge] with
repeated references in the same build. Declare the map explicitly when
versions share an ATT key but occupy different maps. For example, key
**76** identifies both the
[original Zul'Gurub raid][journal-old-zg] on **309** and the
[Cataclysm dungeon][journal-new-zg] on **859**. The raid uses `_drop` to
exclude the dungeon's journal ID. The dungeon completion group explicitly
selects **859**.

| Instance | Through Cataclysm | From Mists | Original version available again in Retail |
| --- | ---: | ---: | --- |
| [Scholomance][scholo-maps] | 289 | 1007 | [Memory of Scholomance][scholo-restored] uses **289** from 10.1.5. |
| [Scarlet Monastery][sm-maps] | 189 | 1004 | [Scarlet Monastery of Old][sm-restored] uses **189** from 10.1.7. |

The restored versions are headers under the newer instances. Only the
physical map changes on those headers. Compare [Scholomance **289**][scholo-before]
with [**289** in 10.1.5][scholo-after] and [**1007** in the same build][scholo-new].
Both maps now have the same English name. Check IDs within a build before
comparing builds. A journal entry can also change maps. For example,
[Shadowlands **1192** in 9.2.0][sl-before] points to **2296**, while
[the same entry in 9.2.5][sl-after] points to **2559**.

The journal can also drop an entry while the physical map stays available.
[Retail 10.1.5.51130][sm-old-journal] still lists **235** for the old
Scarlet Monastery on **189**. In [10.1.7.51187][sm-new-journal] that
entry is gone, but [map **189**][sm-old-map] remains. Leave the restored
header's `journalInstanceID` unset. Entry **316** belongs to map **1004**.

A journal row can reference a physical map through `MapID` and a named
area through `AreaID`. On interface 50000 or later, ATT passes the group's
`journalInstanceID` to `EJ_GetInstanceInfo` when the function is available.
It caches the name, lore, icon and link by journal ID and retries missing
fields on later reads. Without a journal ID, ATT skips the call.
[Journal schema][journal-schema] · [Encounter Journal lookup][journal-lookup]

In the other direction, [`journal:0:76`][journal-link] finds the Zul'Gurub
dungeon through its `journalInstanceID`. The retired raid shares ATT key
**76** but has no journal entry. An `instanceID:76` search still uses
the ATT key. [Attunements][swap-search] keeps the journal ID for display
and the ATT key for right-click searches. [Boss links](#encounter-journal-entries)
use `journal:1` and resolve through `journalEncounterID`.

ATT also assigns keys to instances with no journal entry, including Season
of Discovery content. The Parser's flavour-specific InstanceDB maps instance
keys to `Map.ID` where available. For example, SoD explicitly
maps Scarlet Enclave's ATT key 2856 to physical map 2856. Its area is 16236.
[SoD instance mappings][sod-inst] ·
[Scarlet Enclave area record][scarlet-area]

The number **230** illustrates why the field matters. Physical map 230 is
**Blackrock Depths** (ATT instance 228). ATT instance 230 is **Dire Maul**
(physical map 429). ATT's UiMap constant 230 identifies **Uldaman**. Some
journal entries also share a physical map. Looking up map **429** in
[11.0.2.56819][dm-before] returns only **230**. In [11.0.5.57171][dm-after],
**230** identifies Capital Gardens, **1276** Warpwood Quarter, and **1277**
Gordok Commons. Preserve all three candidates when looking up the map.
[Instance mappings][sod-ids] ·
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
by `savedInstanceID`. [Instance class][instance-class] · [Journal lookup][journal-lookup] ·
[Header names][header-name]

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
`UiMapID` can identify the map view. The `DungeonEncounter` row in turn
carries `MapID` and `DifficultyID`. ATT's `e(...)` sets an encounter key even
if the client's journal has no entry with that ID. When the [boss lookup
is enabled](#dungeon-journal-availability-by-client), ATT passes the explicit
`journalEncounterID` to `EJ_GetEncounterInfo` for the name, description and
link, and to `EJ_GetCreatureInfo` for creature display IDs. The NPC or
object fallback retains the ATT encounter key.
[JournalEncounter schema][journal-encounter] ·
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
API lookups ATT enables. ATT checks the interface number (the fourth result of
`GetBuildInfo()`) and the corresponding Lua function. Its instance lookup
requires interface 50000 or higher and its boss lookup requires 60000
or higher. Shared API declarations and DB2 schemas can also appear in
clients that load a different interface. Searching ATT's journal ID index
does not call these APIs. For example, a Mists boss link can find its ATT
entry even though the boss name comes from the NPC or object. The
[proposed per-field fallback](#proposed-per-field-fallback) would let
Cataclysm and Mists use the journal for display while keeping their
existing object classes.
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

#### Why ATT checks the interface number

Cataclysm Classic 4.4.2 reports **40402** and Mists Classic 5.5.4 reports
**50504**. ATT originally checked only whether the functions existed.

| Date | Change and reported reason |
| --- | --- |
| 2024-04-08 | ATT added **50000** to the [instance check][ej-instance-limit] and the [encounter check][ej-encounter-limit]. The author reported that the Cataclysm beta defined both functions, but the instance query returned no data and the encounter query was unusable. |
| 2025-04-26 | Some Mists instances lacked journal entries. ATT added [separate fallbacks for names and icons][ej-instance-fallback]. |
| 2025-04-27 | ATT [raised the encounter threshold to **60000**][ej-mists-limit], restoring the NPC or object path for Mists. The commit identifies no specific failing ID or API call. |

The exact builds in use at the time are unknown. In 4.4.0.54137,
[ATT's Cataclysm data][ej-old-cata] matched [20 of 90 instance IDs][ej-old-cata-ji]
and [95 of 441 encounter IDs][ej-old-cata-je]. In 5.5.0.60481,
[ATT's Mists data][ej-old-mists] matched [81 of 102][ej-old-mists-ji] and
[398 of 530][ej-old-mists-je] respectively. The exports alone cannot establish
in-game behaviour.

#### Journal calls in Cataclysm and Mists

[Cataclysm 4.4.2.60895][cata-toc] and [Mists 5.5.4.71317][ej-mists-toc]
both load the journal UI from the Cata directory on demand. The Mists
build here is newer than **5.5.4.71089** in the battle comparison above.

| Function | Return positions used by Blizzard's UI | Call sites |
| --- | --- | --- |
| `EJ_GetInstanceInfo` | After selecting an instance, the panel uses **1** for the name, **2** for lore and **6** for the button image. Search passes the ID directly and takes its icon from **4**. | [Cataclysm panel][ej-cata-panel] · [Search][ej-cata-search] · [Mists panel][ej-mists-panel] · [Search][ej-mists-search] |
| `EJ_GetEncounterInfo(encounterID)` | **1** supplies the name and **2** the description. | [Cataclysm][ej-cata-boss] · [Mists][ej-mists-boss] |
| `EJ_GetCreatureInfo(index, encounterID)` | **4** supplies the creature display ID. The [boss list][ej-boss-icon] uses a default icon if **5** is missing. | [Cataclysm][ej-cata-model] · [Mists][ej-mists-model] |

The [general signature][ej-instance-signature] lists the instance link at
**8**. Neither panel reads that result directly. The [Mists map code][ej-mists-pin]
names encounter result **5** `link` but never uses it. The [Cataclysm
link handler][ej-cata-click] calls `EncounterJournal_OpenJournalLink`.
Of these two snapshots, only [Mists][ej-mists-open] defines it.
Blizzard [added journal links in chat in Mists 5.5.1][ej-mists-chat].
The [5.5.1 handler][ej-mists-link-handler] resolves the link type and ID
through `EJ_HandleLinkPath`. An API that supplies a boss name may still
return no usable link.

Ketho's [global function scan][ej-global-scan] found all three functions
in earlier builds of [Cataclysm 4.4.2.59734][ej-cata-api] and
[Mists 5.5.4.69155][ej-mists-api]. The same functions appear in
[Era 1.15.9.69109][ej-era-api], [TBC 2.5.6.68575][ej-tbc-api] and
[Forever 1.60.1.71139][ej-forever-api]. Wago could export neither
[`JournalInstance`][ej-era-ji] nor [`JournalEncounter`][ej-era-je] for
that Era build. Function availability alone cannot establish coverage.
[Cataclysm's UIParent][ej-cata-toggle] can also open the journal without
defining the [Mists helper `CanShowEncounterJournal`][ej-mists-toggle].

#### Which ATT keys have a journal row?

At [ATT `edc2a680`][ej-tagged-revision], a **key** counts once if any
declaration in `Categories/Instances.lua` has an explicit journal ID.
The **row** counts include repeated difficulties and retired versions.
Only rows with their own journal ID qualify for a lookup. The table
counts `inst()` and `e()` separately from [tagged NPCs](#encounter-journal-entries).

| Export and build | `inst` keys with `journalInstanceID` | `e` keys with `journalEncounterID` | Tagged `inst` rows | Tagged `e` rows |
| --- | ---: | ---: | ---: | ---: |
| [Cataclysm][ej-tagged-cata] 4.4.2.60895 | 20 / 90 | 95 / 441 | 20 / 93 | 207 / 970 |
| [Mists][ej-tagged-mists] 5.5.4.71317 | 81 / 102 | 401 / 530 | 81 / 105 | 1,008 / 1,257 |

Every supplied ID resolved in the corresponding build's DB2 export.
Each tagged boss had at least one nonzero creature display ID. These are
offline data checks. The [ATT interface list][att-interfaces] includes
Mists **50504**. Cataclysm **40402** is a historical client here.
[Cataclysm instances][ej-cata-ji] · [Bosses][cata-journal] · [Creatures][ej-cata-creatures] ·
[Mists instances][ej-mists-ji] · [Bosses][ej-mists-je] · [Creatures][ej-mists-creatures]

An earlier check at [ATT `b66e6101`][ej-att] compared the `inst` and `e`
arguments directly with `JournalInstance.ID` and `JournalEncounter.ID`.
In this earlier comparison, the last column counts declarations **without**
a match, including repeats across difficulties.

| ATT data and client build | Instance IDs matched / total (missing) | Encounter IDs matched / total (missing) | `e(...)` declarations without a row / total |
| --- | ---: | ---: | ---: |
| [Cataclysm][ej-cata-data] 4.4.2.60895 | [20 / 90][ej-cata-ji] (70) | [95 / 441][cata-journal] (346) | 757 / 970 |
| [Mists][ej-mists-data] 5.5.4.71317 | [81 / 102][ej-mists-ji] (21) | [399 / 530][ej-mists-je] (131) | 245 / 1,257 |

This matched **390 of 521** Mists encounter IDs under instances and **all 9**
outdoor bosses. Of these **399** distinct Mists matches, **304** have
`DungeonEncounterID = 0`. Across the [full table][ej-mists-je], **331 of
430** rows have zero in that field. In both builds, every match under
an instance had the expected journal parent.

The explicit fields add two Mists matches, Ribbly (**9543 → 382**) and
Charlga (**901 → 442**). Both journal rows have `DungeonEncounterID = 0`,
bringing that count to **306 of 401**. In both clients the [retired
Zul'Aman raid][old-za-boss] shares keys **186–191** with the dungeon.
Omitting the six raid declarations and adding the two remapped bosses
takes Mists from **1,012** numeric matches to **1,008** tagged rows.

| Example | What the lookup finds |
| --- | --- |
| Deadmines | [Cataclysm][ej-cata-glubtok] and [Mists][ej-mists-glubtok] both match `inst(63)` and Glubtok's `e(89)`, with display ID **37410**. |
| Molten Core | Both builds lack rows for [`inst(741)` and `e(1519)`][ej-lucifron]. ATT still supplies NPC **12118** for Lucifron. |
| Blackrock Depths | [`e(9543)`][ej-ribbly-att] uses Ribbly Screwspigot's NPC ID. His [Mists journal entry][ej-ribbly] is **382** under instance **228**. |
| Razorfen Kraul | Charlga Razorflank's [`e(901)`][ej-charlga-att] matches [Retail 12.1.7.71586][ej-charlga-retail]. [Mists][ej-charlga] uses **442**. |
| Heart of Fear | [Garalon's entry **713**][ej-garalon] exists in Mists with `DungeonEncounterID = 0`. Requiring a battle reference would exclude it. |

In a Lua 5.1 simulation of the [earlier lookup][ej-old-lookup], forcing
interface **60000** left the unmatched bosses without journal names. When
`EJ_GetCreatureInfo` was absent, even the name lookup raised an error.

#### Per-entry journal lookups

The [instance lookup][journal-lookup] and [boss lookup][encounter-class]
check for a journal ID on each entry. Each keeps its interface limit.
Instances retain [custom headers][header-name] and fall back to the map
name and default icon independently.

ATT [selects the encounter class at load time][ej-constructor]. On clients
using the journal, a missing entry can still use its NPC or object name.
Missing creature data leaves the journal text available. A temporary
[NPC portrait][boss-portrait] lets the row try the journal model again
on a later read. On older clients the [NPC or object class][encounter-fallback]
keeps the encounter key and any journal ID supplied by the data.

#### Proposed per-field fallback

Replace the **50000** and **60000** checks for journal details with checks
on each entry's ID, the available functions and their results. This would
enable instance and boss lookups in Cataclysm and add boss lookups in
Mists. Keep `instanceID` and `encounterID` for ATT.
[Reverse searches](#looking-up-a-boss-in-either-direction) would still
use the indexed journal IDs even without the APIs.

**Keep the constructor separate.** The instance check only changes
display fields. The boss check also chooses the object class. In a Lua 5.1
simulation at [`edc2a680`][ej-tagged-revision], passing the same declarations
through the **60000** branch with empty API replies changed the
[key and hash][swap-hash] of all **970** Cataclysm and **1,257** Mists
boss declarations, including **763** and **249** without a journal ID.
The 1,008 tagged Mists rows include **5** [NPCs with quests][ej-npc-quest]
and **6** objects. Keep their existing classes and quest tracking even
when journal details become available.

Switching only tagged bosses to `Encounter` also broke a lookup in the
simulation. [ATT searches by key first][ej-key-first]. With Daakara as an
`Encounter` and Zul'jin as an NPC, `encounterID:191` found Daakara and
stopped before checking Zul'jin's field. Both must match the ATT search.
Only Daakara should match `journal:1:191`.

**Resolve each field independently.** Preserve explicit source values and
[custom headers][wing-instance]. Require a positive integer
`journalInstanceID` or `journalEncounterID` on the row. Never substitute
the ATT key or require a battle ID. Check each function when needed and
protect its call with `pcall`. If the function is absent, throws or returns
partial data, keep every valid field and use the fallback for the rest.

| Field | Accept from the journal | Fallback |
| --- | --- | --- |
| Instance name and icon | Nonempty string and valid button image from `EJ_GetInstanceInfo` | [Map name and default zone icon][instance-class], independently |
| Boss name | Nonempty string from `EJ_GetEncounterInfo` | Existing provider, NPC or object name |
| Lore | Nonempty description string from the relevant call | Keep the source text or leave it unset |
| Link | A string whose `journal:0` or `journal:1` type and ID match the requested instance or boss | Leave `silentLink` unset. The [tooltip][ej-tooltip-link] reads the string before trying to display it. |
| Boss models | Positive display IDs from `EJ_GetCreatureInfo` on clients that can render them | Keep the NPC or object model. A missing model must not suppress the name or link. |

Cache valid results separately by journal type and ID. Keep fallbacks out
of the journal cache. A temporary NPC portrait can [mask a later model
reply][boss-portrait] if it is written directly to the row. The current
[field cache][ej-field-cache] retries missing fields on every read.
When the simulated API returned `nil`, reading one instance's name, icon,
lore and link triggered four calls. Limit retries for the same ID and API
while allowing later reads to fill gaps after the journal loads.

Keep the [pre-Mists creature renderer][ej-render-order] in Cataclysm.
ATT tries [`displayInfo`][ej-render-models] first, so filling that list
would bypass the `SetCreature` fallback. Blizzard's [Cataclysm model
scene][ej-cata-scene] uses a different method. The [map pin tooltip
handler][ej-pin-gate] also has its own client check.

The [instance tests][ej-instance-tests] and [boss tests][boss-lookup-test]
currently enforce the interface limits. Extend them to cover valid,
partial and delayed replies, missing functions and API errors. Verify
that untagged rows make no calls, keys and hashes stay stable and both
Zul'Aman searches still work. In game, compare results before and after
opening the journal, follow links, switch difficulties and check
[Mini List name matching](#journal-names-and-the-mini-list).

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

## Encounter journal entries

Keep the first argument to `e()` stable. Loot, symbolic references, searches
and difficulty groups use this key. Add `journalEncounterID` to the boss
when the [journal for the target build](wow-encounter-sources.md) lists that
version of the encounter. Check the parent instance or wing as well as
the boss. A zero `JournalEncounter.DungeonEncounterID` is valid for a
journal entry. Verify the [battle ID](#dungeonencounterid-for-att-bosses)
independently.

Keep the source type and key. Add the field to the existing encounter,
NPC or creature declaration, as in [Garalon][garalon-boss] and
[Ribbly][ribbly-source]. Use `groups` for an anonymous list of children
when adding a sibling field. Preserve the children and their order.
Do not spread a boss ID to individual items through `bubbleDownSelf`.
For bosses built by `CreateInstanceHelper`,
set [`InstanceHelper.JournalEncounterIDs`][grim-source] using the same local
boss keys as `EncounterToCRS`. The [helper][boss-journal-helper] skips
NPC-only declarations. The [Parser][journal-merge] shares the field across
difficulties and events in the same build. Set the ID explicitly on a
difficulty with its own journal entry. Use `_drop` on an older version
that reuses a key without sharing the journal entry.

| ATT key | How to choose the journal entry |
| --- | --- |
| **89–93** | Deadmines uses the same entries for both difficulties through Retail 11.0.2. From 11.0.5, Normal keeps **89–93** and [Heroic][deadmines-heroic-source] uses **2624**, **2623**, **2622**, **2621** and **2620**, respectively. |
| **131–134** | Grim Batol uses the original four IDs in Cataclysm and Mists. From Retail 11.0.0 the old rows have parent **0**. Instance **71** lists **2617**, **2627**, **2618** and **2619**, respectively. |
| **186–191** | The Cataclysm dungeon uses these six entries. The [retired Zul'Aman raid][old-za-boss] omits them. Key **191** identifies Zul'jin in the raid and Daakara in the dungeon. |
| **901** | Charlga Razorflank has entry [**442** in Mists][ej-charlga] and [**901** in Retail][ej-charlga-retail]. |
| **2132, 2133** | The [Siege of Boralus group][siege-source] covers Heroic, Mythic and Keystone (2, 23, 8). Both factions use Redhook [2654][siege-high] with battle 2098. [2132][siege-alliance] and [2133][siege-horde] list only 1 and 205. Bainbridge retains battle 2097 and has no guide entry for this group. |
| **9543** | Ribbly Screwspigot uses his NPC ID as the ATT key. Only Mists among the supported clients has [entry **382**][ej-ribbly]. |

The first two counts cover exported `e()` rows, including repeated
difficulties and events. [NPC rows](wow-encounter-sources.md#npc-sources)
have their own count. The [key comparison](#which-att-keys-have-a-journal-row)
explains why a matching number alone cannot identify a journal entry.

| Client build | Tagged `e()` rows / total | Distinct entries on `e()` | Tagged NPC rows |
| --- | ---: | ---: | ---: |
| Cataclysm 4.4.2.60895 | 207 / 970 | 95 | 4 |
| Mists 5.5.4.71317 | 1,008 / 1,257 | 401 | 31 |
| Retail 12.1.7.71586 | 4,173 / 4,181 | 1,137 | 7 |
| PTR 12.2.0.71601 | 4,173 / 4,181 | 1,137 | 7 |
| Beta 12.0.1.66220 | 4,070 / 4,078 | 1,123 | 7 |

Vanilla, Season of Discovery, TBC, Wrath and Camelot omit the field.

### Looking up a boss in either direction

The [encounter class][encounter-class] caches journal details by
`journalEncounterID`. For example, Retail's `e(131)` requests entry
**2617**. An encounter without a journal ID skips the journal lookup,
even when its ATT key matches another boss's journal entry.

The [link search][boss-link] returns all declarations in the
[journal ID index][boss-index] for that entry across difficulties and
events. For example, Mists returns the three Uldaman NPCs for the Lost
Dwarves (`journal:1:468`). Each keeps its own drops and NPC key.
Blizzard's [map pins][boss-pin] store the journal ID in a field
called `encounterID`. ATT looks up that journal ID for the
[pin tooltip][boss-tooltip] and applies the [difficulty filter][boss-difficulty].

Search matches only journal IDs exported for the current client. In the
Retail, PTR and Beta builds above, ATT indexes one side of eight pairs of
faction-specific encounters. A link to the other faction's entry returns
no matches, even when the bosses share a name or a battle ID.

| Search | Matching ATT entries |
| --- | --- |
| `journal:1:2340` or `journal:1:2325` | Retail, PTR and Beta each have five placements of [Grong, the Revenant][je-grong-revenant] and none of [Grong, the Jungle Lord][je-grong-jungle]. |
| `journal:1:89` or `journal:1:2624` | In Retail 11.0.5 and later the first link selects Normal Glubtok and the second selects Heroic. `encounterID:89` finds both. |
| `journal:1:2617` or `journalEncounterID:2617` | Retail's Grim Batol `e(131)`, including its Timewalking copy. |
| `journal:1:382` | Mists' Ribbly Screwspigot, `e(9543)`. |
| `journal:1:440` | Mists' Overlord Ramtusk and Razorfen Spearhide. Battle **440** belongs to Death Speaker Jargba, whose journal entry is **438**. |
| `journal:1:191` | Daakara in the Zul'Aman dungeon. Only this version has journal entry **191**. |
| `encounterID:191` | Both Zul'jin in the retired raid and Daakara in the dungeon. This search uses the ATT key. |

### DungeonEncounterID for ATT bosses

Keep `e(id)` as the ATT key. Set `dungeonEncounterID` on the encounter
when the target build's `DungeonEncounter` table identifies the fight.
For example, [Garalon][garalon-boss] has three separate fields after export.

| Field | Mists value | Purpose |
| --- | ---: | --- |
| `encounterID` | 713 | ATT key supplied by `e(713)` |
| `journalEncounterID` | 713 | Boss in the guide |
| `dungeonEncounterID` | 1463 | Garalon on physical map 1009 |

The [battle index by build](wow-dungeon-encounter-sources.md) links to the
individual enUS records. Start with the physical `gameMapID`, the boss or
group named in the source, and its difficulty. For outdoor bosses, check
the coordinate's UI view against `UiMapAssignment`. Look up the fight in
`DungeonEncounter` for that build directly. Do not copy the ATT key or
derive the battle ID from the journal. Omit the field when the boss, map
or variant remains ambiguous. Never write zero as a placeholder.

| Case | What to store |
| --- | --- |
| A number identifies different bosses | In Mists, [battle 713][de-viscidus] is Viscidus on map 531. Use [1463][de-garalon] for Garalon and [1564][de-sha] for Sha of Anger on map 870. The two guide rows still have no direct battle reference. |
| Conflicting names in other tables | On map 755, [Lockmaw][de-lockmaw] is **1054** and [High Prophet Barim][de-barim] is **1053**. On map 720, [Alysrazor][de-alysrazor] is **1206** and [Shannox][de-shannox] is **1205**. Cataclysm and Mists use those battle rows. |
| Two difficulties reuse a key | In Retail 11.0.2, Glubtok has [one journal entry][je-glubtok-old] and [one battle][de-glubtok-old]. In 11.0.5, Normal pairs [JE 89][je-glubtok-normal] with [DE 2976][de-glubtok-normal] and Heroic pairs [JE 2624][je-glubtok-heroic] with [DE 2981][de-glubtok-heroic]. Both declarations still use `e(89)`. |
| One group covers several battles | Mists' Gekkan has [Normal **1509**][de-gekkan-n], [Heroic **1510**][de-gekkan-h] and [Celestial **3376**][de-gekkan-c]. The shared Normal/Heroic drops have no single ID. Only the first two have individual difficulty declarations here. |
| An old raid shares a key with a dungeon | In TBC [battle **1194**][de-zuljin] is Zul'jin. In Cataclysm [**1194**][de-daakara] is Daakara. The [retired raid entry][old-za-boss] excludes the dungeon's ID in builds that contain both versions. |
| The battle only names a position | Mists' End Time lists [First Echo][de-first-echo] and [Second Echo][de-second-echo]. Leave the four named Echo bosses untagged there. Retail has individual rows for each. |

#### Bosses without a journal

Separate the ATT key from the battle and from the source of the loot.
[The battle index](wow-dungeon-encounter-sources.md#other-battle-sources)
lists NPC, object and header rows separately. In Forever 1.60.1.71619,
**168 of 169** `e()` rows have a battle ID. In SoD 1.15.9.71313, **155
of 156** do. The remaining `e(459)` in each version covers four
[Wardens of the Dream][att-wardens] on map 109, with individual rows for
[Hazzas][de-hazzas], [Morphaz][de-morphaz], [Weaver][de-weaver] and
[Dreamscythe][de-dreamscythe].

On map 209, Era, SoD, TBC, Wrath, Cataclysm and Forever have two
[pyramid loot sources][att-nekrum]. NPC 7796 has [battle 598][de-nekrum].
`e(487)` contains only NPC 7275, so it has [battle 599][de-sezziz].
Mists and the Retail clients combine both NPCs in one `e(487)`. That
version keeps journal entry 487 without a single battle ID.

The [Overseer Wrex declaration][att-wrex] matches [battle 3403][de-wrex]
by name and map **2994**. Three other Forever bosses use different names.
For each, match the module's `SetZone` and `SetEncounterID` to Wago.
[DBM's rename record][dbm-names] links the old labels to the current
Wowhead NPCs. The commented creature IDs in these modules are placeholders.
Azeroth Pilot Reloaded (APR) also lists all three pairs, but its
[catalog uses ATT as an input][apr-input]. Count it only as a cross-check.

| ATT boss | Map | Wago battle | DBM module and display name | NPC and supporting records |
| --- | ---: | --- | --- | --- |
| [Arcanic Enigma][att-enigma] | 2959 | [3301 · Mana Elemental][de-elemental] | [ManaElemental][dbm-elemental] → [Arcanic Enigma][dbm-enigma-name] | [246016][wow-enigma] · [quest 92489][enigma-quest] · [APR][apr-enigma] |
| [The Baron][att-baron] | 2999 | [3355 · The Butcher][de-butcher] | [TheButcher][dbm-butcher] → [The Baron][dbm-baron-name] | [250660][wow-baron] · [APR][apr-baron] |
| [Magmatus][att-magmatus] | 3065 | [3495 · Infurnus][de-infurnus] | [Infurnus][dbm-infurnus] → [Magmatus][dbm-magmatus-name] | [261316][wow-magmatus] · [APR][apr-magmatus] |

[Barrow Deeps][barrow-source] has [nine battles on map 3052][barrow-battles]
and eleven loot sources. All nine IDs also appear on the [Forever PTR][barrow-ptr].
Keep the nine NPCs and two chests on their original keys. Replacing two
siblings with the same `e()` key can merge different loot lists.

- [Ravus and Darlissa][barrow-pair] share [battle 3485][dbm-sayaad].
  [BigWigs][bw-sayaad] registers both NPCs. [CriteriaTree 234188][sayaad-tree]
  names the pair and [Criteria 119839][sayaad-criteria] points to the battle.
  `n(259905)` holds Ravus's loot and `n(259906)` holds Darlissa's.
- [Del'lynar and the chest][barrow-effects] have separate lists under
  `n(259911)` and `o(665113)`. Both carry battle 3487. The [chest][effects-chest]
  stays an object. [Sonya Darkhallow][dbm-sonya] has one list for battle
  3490 on the [Cache of the Warden][warden-chest], `o(651023)`.
- For [Umbrinoth][bw-umbrinoth], BigWigs pairs NPC 259913 with 3488.
  [DBM][dbm-umbrinoth] supplies the battle and map but leaves the NPC unset.

SoD also has the reverse case. The [Opera of Malediction][sod-opera]
has [three possible battles][dbm-opera]. [Three Little Wolves][lw-wolves],
[Hans and Greta][lw-hans] and [The Ugly Goblin][lw-goblins] use 3144, 3168
and 3169 respectively. The five shared items stay on the Opera header
without a battle ID.
[Dark Rider][lw-rider] uses battle 3145 and NPC [238055][rider-npc].
ATT keeps [238365][rider-provider] as the existing loot provider.

For the Sunken Temple raid, [ATT's 20-player group][sod-20] uses 201.
On map 109 the [20-player row][sod-temple-20] uses **215**. Check the
[raid NPCs][bw-temple] before assigning 2952–2959, since the older
[difficulty 201][sod-temple-old] reuses several boss names.

The [Molten Core replay][sod-mc-replay] reports difficulty
[226][sod-mc-difficulty] and fight 663 for the 20-player Lucifron.
Keep battles 663–672 on both the removed 40-player encounters and
the [active NPCs][mc-active]. NPC 227939 has battle 3018. The
[Sunken Temple replay][sod-st-replay] reports difficulty 215. The
existing ATT grouping and difficulty filters still apply, so these
IDs alone cannot make a 201 filter match 226 or 215.

#### Shared loot and creature references

Era and SoD keep the summoning requirements on the NPC. Atlas pairs
[Kormok][npc-kormok] (16118) with [battle 3055][atlas-kormok] and
[Lord Hel'nurath][npc-helnurath] (14506) with [battle 2793][atlas-helnurath].
In Stratholme, Fras Siabi and [Ezra Grimm][npc-grimm] refer to the same
NPC (11058). Era, SoD and [Forever][forever-grimm] assign battle 2797
to this NPC. The quest still references its tobacco drop.

A `cr` or `crs` list points to creatures. It does not create a boss
row for each one. For example, Lady Illucia Barov (10502) has
[battle 2806][illucia-era] in Era, SoD and Forever and [462][illucia-restored]
in the restored Scholomance. [The shared list][illucia-source] includes
five other bosses. Keep it intact without assigning one fight to all six.
The Mechanar's [two crystals][gate-crystals] reference the Gatewatchers
([19218 / 1933][gyro-battle] and [19710 / 1934][iron-battle]) in TBC and
Wrath. Their battle IDs do not belong on the items.

In Mists, [all nine battles on map 531][aq-battles] list difficulty 3
while [MapDifficulty][aq-mists] lists only 9. Neither group below has a
separate battle for difficulty 9.
[DBM][dbm-royalty] and [BigWigs][bw-royalty] assign the three Silithid
Royalty NPCs to [710][bug-mists]. Both [DBM][dbm-emperors] and
[BigWigs][bw-emperors] assign the Twin Emperors to [715][twin-mists].
Each NPC keeps its own drops. ATT's difficulty filters are unchanged.
The ID reported by each live encounter on difficulty 9 remains unverified.

#### Repeated encounter declarations

For encounters built by `CreateInstanceHelper`, use `DungeonEncounterIDs`
with the same boss constants as `EncounterToCRS`. A number applies to
the repeated copies of a fight. A table keyed by difficulty only applies
to the listed groups. The helper checks the enclosing difficulty when
appending bosses. A separate Defense Protocol header cannot inherit the
preceding Heroic group's battle. Use `_drop` to exclude an incompatible
copy from the [Parser's shared fields][journal-merge].

The field is data only. ATT still uses the journal ID for guide lookups
and the ATT key for existing references. A [boss kill][boss-kill] triggers
the normal [lockout refresh][locks], which stores encounter names and kill
flags in order. The table checks establish the authored IDs. They do not
verify which events fire during a live fight.

## Proposed encounter keys and loot placement

Changing the meaning of `e()` would be a separate migration. In the current
format, Garalon's `e(713)` carries both `journalEncounterID = 713` and
`dungeonEncounterID = 1463`. A future `e(DungeonEncounter.ID)` constructor
would use `e(1463)` and retain `journalEncounterID = 713`. Links of type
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
| None, or the build lacks the field | Keep the fight and its loot. Retain a separately verified journal entry, as for Garalon in Mists. Leave automatic linking unset. |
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
Gri'lek is NPC **15082** and drops item **19939** under battle **788**.
On map **859**, the four NPCs keep journal entries **177–180** without
a battle ID pending a combat log for that map. The proposed battle key would leave those items at their
existing instance, difficulty, and variant nodes. [Instance mappings][zg-maps] ·
[Shared and variant dungeon drops][madness-dungeon-loot] · [Raid drops][madness-raid-loot]

## UI maps, area names, and the Mini List

A coordinate's map identifies the UI view in which its X and Y values make
sense. The Parser preserves that ID in both packed points and explicit
`{x, y, mapID}` triples. At runtime ATT indexes `mapID`, `maps`, and
eligible UI views in `coords` for location searches. It passes
the UI map ID to `C_Map.GetMapInfo` and uses it to construct a
`UiMapPoint` for a waypoint. [Coordinate export][coords] · [Map cache][map-cache] ·
[Waypoints][waypoints]

`app.RealMapID` holds the result of `C_Map.GetBestMapForUnit("player")`, which
can be nil. `app.CurrentMapID` holds the location ATT resolved for the Mini
List and Local List. It can be a client UiMap ID or an internal ATT key.
Here **0** means ATT could not resolve the location. The Mini List looks up
the resulting key in ATT's `mapID` index to find its content.
[Player view][resolve] · [Resolved location][current-location] ·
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
[Area and name registration][remap] · [Location matching][location-match]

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
explicit `mapID`, the instance class returns `maps[1]`. That first view
can belong to a different physical map.
[Missing player map][nil-player-map] · [Name match][detect] · [Instance map field][instance-map-field]

Choosing a view and caching its contents are separate steps. The Mini List
can share a list between floors unless another view has additional instance
or map groups. For example, the original Zul'Gurub raid appears on **233**
and **337**, while the dungeon appears on **337**. Opening **233** first
must still leave the dungeon available when the player opens **337**.
[Mini List cache][mini-cache] · [Shared map test][shared-map-test]

### Journal names and the Mini List

The [instance fallback][detect] looks for an exact match between the name
from `GetInstanceInfo()` and `group.name`. A [journal lookup][journal-lookup]
can change that name. A Lua 5.1 check at [`edc2a680`][ej-tagged-revision]
used DB2 names for every tagged `inst()` in the `Instances.lua` exports for
[Cataclysm 4.4.2.60895][ej-tagged-cata] and [Mists 5.5.4.71317][ej-tagged-mists].
After [map caching][remap], it compared a successful journal lookup with
an empty reply. For Cataclysm this simulated enabling the instance lookup.

In enUS, [Deadmines][ej-dm-guide] and [The Deadmines][ej-dm-view] differed
in both builds. In Mists, [Atal'Hakkar][ej-temple-view] and
[Atal'hakkar][ej-temple-guide] also differed in capitalisation. In zhTW,
all 20 Cataclysm names matched. Four of the 81 Mists names differed.

| Instance | UI map and fallback name | Journal entry and name |
| --- | --- | --- |
| Blackfathom Deeps | [**221** 黑暗深淵][ej-bfd-view] | [**227** 黑澗深淵][ej-bfd-guide] |
| Mana-Tombs | [**272** 法力墓地][ej-mana-view] | [**250** 法力墓穴][ej-mana-guide] |
| Old Hillsbrad Foothills | [**274** 老希爾斯布萊德丘陵][ej-hillsbrad-view] | [**251** 希爾斯布萊德丘陵舊址][ej-hillsbrad-guide] |
| Ahn'kahet | [**132** 安卡罕特：古王國][ej-ahn-view] | [**271** 安卡罕特:古王國][ej-ahn-guide] |

For example, with no player view and a simulated instance name of
`黑暗深淵`, the name check found view **221** only when the journal
returned no name. Supplying `黑澗深淵` reversed the result. These inputs
test the comparison. Which string the client returns still needs an
in-game check.

[Mists Stratholme][ej-strath] has no explicit view on `inst(236)`.
The [area name cache][ej-area-name] assigns a negative map key and uses
[`zoneTextAreaID = 2017`][ej-strath-area]. Once the cache ran, the fallback
and journal names agreed in both locales. Testing the constructor alone
had produced `Map ID #???`.

### When the instance name does not match

A Lua 5.1 simulation isolated the [instance fallback][fallback-snapshot] at
[ATT revision `21f7555b`][fallback-revision]. It grouped the exported
`inst()` rows by `instanceID`, preserving their order within each key and
using the [instance class's map lookup][fallback-view]. With no player view
and a nonempty name that matched no group, it supplied each distinct
`savedInstanceID` as the eighth result of `GetInstanceInfo()`. The last four
columns count the outcomes of looking up those numbers as instance keys.

| Export | Instance rows | IDs tested | No same-number key | Key without a view | Same physical map | Different physical map |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [Mists][fallback-mists] | 105 | 102 | 95 | 0 | 1 | 6 |
| [Standard (Retail)][fallback-retail] | 204 | 183 | 165 | 1 | 1 | 16 |

Only **229** matched its own physical map in both exports. In Retail,
[`inst(959)`][no-view] has entrance coordinates but lacks both `mapID` and
`maps`. The [group with `savedInstanceID = 959`][physical-959] is `inst(312)`.

For physical map **230**, the numeric lookup selected [Dire Maul][dm]
(`inst(230)`, physical map **429**, view **234**). With a matching name,
the same simulation selected [Blackrock Depths][brd] (`inst(228)`, view
**242**). These counts describe the exported records. How often the game
leaves ATT without a usable view or matching name is unknown.

### Historical Mini List simulation

A check at [ATT revision `9e1ebbe6`][map-check-revision] used DB2 builds
**5.5.4.71317** for Mists Classic and **12.1.7.71586** for Retail. The links
below point to the same category exports at `c2d95116`.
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

## Proposed physical map keys

The current declarations store `Map.ID` in `gameMapID`. A later migration
could use this value as ATT's `instanceID`. UI views would
keep `mapID` and `maps`. Coordinates, `e(...)` and the [journal version
checks](#dungeon-journal-availability-by-client) would stay unchanged.
The [encounter proposal](#proposed-encounter-keys-and-loot-placement)
is independent.

### Two ways to declare an instance

| Proposed declaration | Fields in the exported group |
| --- | --- |
| `inst(Map.ID, t)` | Set `instanceID` to the physical map. Include `journalInstanceID` only for a verified journal entry. |
| `JournalInstance(journalInstanceID, t)` | Use the [current journal-based argument][map-shortcuts] to set `journalInstanceID`. Set `instanceID` from an explicit, verified `t.instanceID` or a unique, verified mapping for the same flavour and build. |

For Dire Maul's Capital Gardens, `inst(429, { journalInstanceID = 230 })`
and `JournalInstance(230, { instanceID = 429 })` would produce the same
pair. Both forms would retain the group's children and other fields.
Use the physical form alone when no journal entry exists. Never infer
either ID from a custom ATT key's numeric value. Keep unresolved records
for review outside the physical index.

[Dire Maul][check-retail-dm] currently uses `inst(230)`, `savedInstanceID = 429` and
views **234** and **240**. [Temple of the Jade Serpent][check-retail-temple]
uses `inst(313)`, physical map **960**, views **429** and **430**, and an
entrance on **371**. A physical map lookup for **429** would find Dire
Maul. A UI view lookup for **429** would find the temple.
[Retail maps][check-retail-map] · [Retail UI maps][check-retail-ui]

### Retiring InstanceDB

When switching constructors, disable the `InstanceDB.lua` registrations
in [Standard][swap-registration] and [Season of Discovery][sod-inst].
Disable their [Standard][instance-db] and [SoD][swap-sod-wrapper] wrappers
at the same time. Both wrappers overwrite `savedInstanceID`.
With the new keys, both would change Blackrock Depths' explicit **230**
to **429** and clear an explicit **36** on `inst(36)`.
[Standard mappings][swap-standard] · [SoD mappings][sod-ids]

Use the tables only as a one-time migration reference. Neither would
serve as a fallback. Carry forward verified [lockout mappings][instance-class]
explicitly. Leave missing `savedInstanceID` values unset even when the
physical map is known. [Lockouts][locks] would still use the map and
difficulty, with a separate ID for each save.

### Migrating keys and references

Across [all Retail categories at `f1203129`][swap-categories], **449**
`inst` declarations use **204 distinct keys**, including **18** with no
`savedInstanceID`. The `Instances.lua` subset has 204 declarations and
201 keys. Comparing the old keys with their [Retail 12.1.7.71586 journal
map IDs][swap-journal] gives **18** overlapping numbers. Only [Lower
Blackrock Spire **229**][swap-spire] retains its meaning. The other
**17** identify different content.

Version the source format, exports and stored references. Convert a
[saved shortcut][swap-shortcut] marked as old `instanceID = 230` once,
to Dire Maul's `instanceID = 429` and `journalInstanceID = 230`. Rebuild
its [source path][swap-path] and mark it as migrated. Leave a new-format
`instanceID = 230` unchanged. It identifies [Blackrock Depths][brd],
formerly `inst(228)`. If the original meaning is uncertain, keep the
reference unresolved for review.

Migrate [`instanceroot` calls][swap-root], [searches][swap-search] and
[symbolic links][swap-symlinks] with the declarations. For the
[Timewalking rotation][swap-rotation] entry `{230, 239, 1276}`, the
[helper][swap-helper] would use physical map **429** for the source
instance and keep UI view **239**. `tw_instance` would select the event
wing by `journalInstanceID = 1276`. Looking up physical map **1276**
would miss the wing.

The [Invasion Points group][journal-invasion-source] uses `gameMapID = 1779`
and `journalInstanceID = 959`. The [journal][swap-journal] lists **1520**
for The Emerald Nightmare (**768**), Broken Isles (**822**) and Invasion
Points (**959**). Follow the six [journal encounters][invasion-bosses]
**2010–2015** through their [map locations][invasion-locations] instead.
They identify Greater Invasion Point views **927–932**. These and the six
regular views **921–926** all have [assignments **44803–44814**][check-retail-assign]
to [scenario map **1779**][invasion-map]. The [Dungeon Finder rows][invasion-lfg]
**1617–1622**, **1628–1633** and **1635** agree. The [existing lockout
table][swap-1520] omits **959**. Keep the [group's lockout][swap-invasion]
unset.

### Keeping wings separate

Four [Timewalking groups][swap-holidays] share event **1508** and
difficulty **24**. Dire Maul uses journal IDs **230** and **1276** on map
**429**. Stratholme uses **236** and **1292** on map **329**. The
[journal][swap-journal] also lists **1277** on **429**, outside this rotation.

Both Dire Maul wings could use `inst(429)`. The [field index][swap-list]
keeps a list of groups for each shared ID. Changing only the instance key
would give both wings the same [hash][swap-hash], `instanceID429`.
If [`MergeObject`][swap-merge-object] added them to the same list, it
would combine their properties and children. A dungeon overview could
do this deliberately.

- Use the [eighth result of `GetInstanceInfo()`][detect] to find all
  groups in the [physical instance index][swap-index]. Narrow by event,
  difficulty and the player's verified location. Keep all remaining
  candidates when no single group can be identified.
- Keep the [`journal:0` index][journal-link] and [journal cache][journal-lookup]
  keyed by `journalInstanceID` when changing the ATT key. Wings on the same
  map can have different journal names and links.
- Where a [Mini List][swap-merge] needs separate wings, include the
  journal ID or another verified wing identifier in the merge key,
  along with the relevant event and difficulty. Keep the same `Map.ID`.

### Grouping wings without a journal entry

Forever already uses [custom headers for Scarlet Monastery][wing-sm].
Its current `instanceroot(316, ...)` produces [`inst(316, ...)`][wing-sm-export].
Under the proposal, one `inst(189, ...)` would contain all four wings.
Leave `journalInstanceID` unset. For each child, pass the named value
returned by [`createHeader`][wing-create] to [`n`][wing-n], as in
[`n(SCARLET_MONASTERY_GRAVEYARD_HEADER, ...)`][wing-graveyard].
The generated [`headerIDs.lua`][wing-assignments] supplies the negative IDs.
[Dire Maul's helper][wing-dm] attaches a header to each wing's map group.

Each [Header child][wing-class] uses `headerID` in its [merge key][swap-hash].
Giving four sibling [instances][wing-instance] different header labels
would still leave them with the same default hash, `instanceID189`.

These matches use the [physical map][wing-maps] and a manual comparison
of ATT headers with [`GroupFinderActivity` names][wing-activities] in
Forever **1.60.1.71619** (enUS).

| Dungeon and `Map.ID` | ATT header (`headerID`) | Activity name and ID |
| --- | --- | --- |
| Dire Maul **429** | [Warpwood Quarter (`-355`)][wing-dm-export] | Dire Maul (East) **813** |
| Dire Maul **429** | Gordok Commons (`-356`) | Dire Maul (North) **815** |
| Dire Maul **429** | Capital Gardens (`-357`) | Dire Maul (West) **814** |
| [Scarlet Monastery][wing-sm] **189** | [Graveyard (`-361`)][wing-sm-children] | Scarlet Monastery - Graveyard **805** |
| Scarlet Monastery **189** | Library (`-362`) | Scarlet Monastery - Library **829** |
| Scarlet Monastery **189** | Armory (`-363`) | Scarlet Monastery - Armory **827** |
| Scarlet Monastery **189** | Cathedral (`-364`) | Scarlet Monastery - Cathedral **828** |
| [Stratholme][wing-strath] **329** | [Main Gate (`-365`)][wing-strath-export] | Stratholme (Main Gate) **816** |
| Stratholme **329** | Service Entrance (`-366`) | Stratholme (Service Gate) **1603** |

These nine activities all have `DifficultyID = 1` and `AreaID = 0`.
Their IDs provide no foreign key to an ATT header. In
[Titan 3.80.2.71312][wing-titan], map **329** has only **816**
(Stratholme), and map **189** also has **1081** (The Headless Horseman).

The [Mini List][mini] looks up content by UI view. For example,
[Titan][wing-titan-assign] has views **302–305** for **189**.
A header or activity alone cannot locate the player.

### Can Group Finder identify the player's wing?

None of the checked APIs returns a `GroupFinderActivity.ID` for the
player's current position. The UI uses `C_LFGList` to manage listings
and suggest activities.

- [`GetActiveEntryInfo()`][gf-entry] reads the group's listing. A group
  can have no listing or [advertise several destinations][gf-create].
- [`GetActivityInfoTable(id)`][gf-lookup] takes a known activity ID and
  returns details such as its [map and difficulty][gf-fields].
  [`GetActivityIDForQuestID`][gf-quest] needs a quest ID. An activity
  from [content tracking][gf-target] belongs to the [target encounter][gf-tracked].
- [`GetActivityInfoExpensive(id)`][gf-flag] tests one activity. The
  [ranking helper][gf-retail-ui] prefers activities with `currentArea`
  set to true. It can still suggest one when all return false and break
  ties by level or group size. The client implements the area test.
  Whether it distinguishes wings on one map remains untested in game.

The UI build links show `GetInstanceInfo()`. [Ketho's scans][ej-global-scan]
found `GetActiveEntryInfo`, `GetActivityInfoTable` and
`GetActivityInfoExpensive` in each listed export. Only Forever PTR has
an exact build match in this sample.

| Client | UI build | Activity selection in Blizzard's UI | API export build |
| --- | --- | --- | --- |
| Era / SoD | [1.15.9.71313][gf-era-instance] | [VanillaStyle listing][gf-era-ui] | [1.15.9.69109][gf-era-api] |
| TBC Anniversary | [2.5.6.71321][gf-tbc-instance] | [VanillaStyle listing][gf-tbc-ui] | [2.5.6.68575][gf-tbc-api] |
| Wrath Classic | [3.4.3.53788][gf-wrath-instance] (partial) | [Ranks by area][gf-wrath-ui] | [3.4.3.54261][gf-wrath-api] |
| Titan Reforged | [3.80.2.71312][gf-titan-instance] | [Ranks by area][gf-titan-ui] | No separate scan |
| Cataclysm Classic | [4.4.2.60895][gf-cata-instance] | [Ranks by area][gf-cata-ui] | [4.4.2.59734][gf-cata-api] |
| Mists Classic | [5.5.4.71317][gf-mists-instance] | [Ranks by area][gf-mists-ui] | [5.5.4.69155][gf-mists-api] |
| Mists PTR | [5.5.4.67849][gf-mists-ptr-instance] | [Ranks by area][gf-mists-ptr-ui] | No separate scan |
| Forever | [1.60.1.71619][gf-forever-instance] | [VanillaStyle listing][gf-forever-ui] | [1.60.1.71139][gf-forever-api] |
| Forever PTR | [1.60.2.71567][gf-forever-ptr-instance] | [VanillaStyle listing][gf-forever-ptr-ui] | [1.60.2.71567][gf-forever-ptr-api] |
| Retail | [12.1.7.71586][gf-retail-instance] | [Ranks by area][gf-retail-ui] | [12.1.7.71263][gf-retail-api] |
| Retail PTR | [12.2.0.71601][gf-retail-ptr-instance] | [Ranks by area][gf-retail-ptr-ui] | [12.2.0.71509][gf-retail-ptr-api] |

The [Era][gf-era-package] and [TBC][gf-tbc-package] packages omit the
shared ranking code. [Forever][gf-forever-package] excludes Camelot from
the main Group Finder package. Their [VanillaStyle][gf-vanilla] listing
pages restore the selected activities without testing `currentArea`.
The SoD evidence comes from the shared Era client.

`GetInstanceInfo()` returns the physical map in position **8**.
[Cataclysm Classic 4.4.0.54481][gf-cata-early] already declared the
optional `lfgDungeonID` in position **10**. [Retail][gf-slot] passes
that result to `GetLFGDungeonInfo`. A shared signature guarantees
neither matchmaking support nor a value for any given run. A player
who walks in may have no queue ID.

[Wrath Classic 3.4.3][gf-rdf] and [Titan Reforged][gf-titan-rdf] both
offered random dungeons. The Wrath UI reads the eighth result as
`mapID`. Its tenth result remains unverified. Blizzard
[checks separately][gf-party] whether the player is queued, in a
matched party or inside the dungeon.

The enUS tables group wings differently by build.

- Forever **1.60.1.71619** has four Scarlet Monastery activities above,
  but only one [Dungeon Finder entry][gf-forever-dungeon], **17** with
  `MapID = 0`.
- For Dire Maul (**429**), Retail **12.1.7.71586** has one
  [Normal activity][gf-retail-activity], **65**, and three Normal
  [Dungeon Finder entries][gf-retail-dungeon], **34**, **36** and **38**. Timewalking
  adds **2635** and **2646**. In Mists **5.5.4.71317**,
  the [three Normal entries][gf-mists-dungeon] point to final encounters
  **405**, **410** and **417**, all under [journal instance **230**][ej-mists-je].

### Can an area identify a wing in Forever?

Area IDs alone cannot separate the wings in either Forever (Camelot)
[**1.60.1.71619**][wing-maps] or [PTR **1.60.2.71567**][room-ptr-map].
Both builds set `Map.AreaTableID` to **0** for Scarlet Monastery (**189**)
and Stratholme (**329**). Matching `AreaTable.ContinentID = Map.ID`
finds area **796** and area **2017** respectively. Neither has children.
Dire Maul (**429**) points to **2557**. Its only child by `ParentAreaID`
is **3237**, named *The Maul UNUSED*.
[Live areas][wing-areas] · [PTR areas][room-ptr-area]

The outdoor areas **2577** (Dire Maul) and **3217** (The Maul) are on
map **1**. ATT includes both as [aliases for the whole dungeon][room-alias].
Stratholme also has an outdoor namesake, **2279** on map **0**.

The [live][wing-assign] and [PTR][room-ptr-assign] `UiMapAssignment`
tables have no matches by dungeon map, interior area or world model group
in this comparison. No point of interest or overlay refers to these
interior areas. Each build has 17 area triggers across the three maps,
but the checked APIs expose no current trigger ID for the player.
[Live POIs][room-poi] · [PTR POIs][room-ptr-poi] ·
[Live overlays][room-overlay] · [PTR overlays][room-ptr-overlay] ·
[Live triggers][room-trigger] · [PTR triggers][room-ptr-trigger]

#### Room names to test

In Mists Classic **5.5.4.71317**, [`UiMapGroupMember`][room-member]
names the floors. For each floor, filter [`UiMapAssignment`][check-mists-assign]
by `UiMapID` and physical `MapID`, then follow `WMOGroupID` to
[`WMOAreaTable`][room-mists-wmo]. Compare `WMOID`, `WMOGroupID` and
`NameSetID` together against [Forever][room-wmo] and [PTR][room-ptr-wmo].
Use name set **1** for Stratholme's **2017** records and **0** for the
other two dungeons.

For Scarlet Monastery, the comparison uses Mists' legacy map **189**.
Counts show how many Mists assignments match a nonempty name in each
Forever build. The rows cannot establish which name set Forever uses
or whether `GetSubZoneText()` returns those names. Both need in-game
verification.

| ATT wing (`headerID`) | Mists `UiMapID` | Named / total | Candidate room names (enUS) |
| --- | --- | ---: | --- |
| Graveyard (`-361`) | 302 | 9 / 24 | Chamber of Atonement, Forlorn Cloister, Honor's Tomb |
| Library (`-362`) | 303 | 7 / 21 | Athenaeum, Gallery of Treasures, Huntsman's Cloister |
| Armory (`-363`) | 304 | 6 / 20 | Crusader's Armory, Footman's Armory, Hall of Champions, The Grand Vestibule, Training Grounds |
| Cathedral (`-364`) | 305 | 10 / 24 | Chapel Gardens, Crusader's Chapel |
| Warpwood Quarter (`-355`) | 239, 240 | 0 / 38 | None |
| Gordok Commons (`-356`) | 235 | 0 / 16 | None |
| Capital Gardens (`-357`) | 236, 237, 238 | 1 / 19 | The Maul (excluded) |
| Main Gate (`-365`) | 317 | 30 / 41 | Crusaders' Square, Festival Lane, King's Square, Market Row, The Crimson Throne, The Hall of Lights, The Hoard, The Scarlet Bastion |
| Service Entrance (`-366`) | 318 | 14 / 39 | Alonsus Chapel, Elders' Square, Slaughter Square, The Gauntlet, The Slaughter House |

- **Scarlet Monastery** matches all **89** assignments. **32** have names
  and **57** are blank. All matching WMO rows have `AreaTableID = 0`.
  For example, [Mists assignment **41615**][room-graveyard] on view **302**
  matches [Honor's Tomb][room-honor] by WMO **1629**, group **7890** and
  name set **0**.
- **Dire Maul** has no usable wing label. **72 of 73** assignments have
  no matching WMO row. [The Maul][room-maul] also appears
  [outside the dungeon][room-maul-out].
- **Stratholme** has **44** named assignments. The **80** assignments
  cover **79** groups. Views [**317**][room-a] and [**318**][room-b]
  share group **17749**, whose [name is blank][room-empty]. Name set
  **0** labels [Main Gate][room-main] and [Service Entrance][room-service]
  with `AreaTableID = 0`. The corresponding [main][room-main-alt] and
  [service][room-service-alt] rows in set **1** point to **2017** and
  have blank names.

Names can vary by build and repeat across maps. In zhTW, Festival Lane
(**32380**) changed from [節日小道][room-live-name] to [節慶巷道][room-ptr-name]
on PTR. [Athenaeum][room-library] and [The Crimson Throne][room-throne]
both read 圖書館.

#### What the client reports

- [`GetSubZoneText()`][room-zone] can be [empty or repeat the zone][room-empty-zone].
  The [minimap][room-mini] can show that same [zone or subzone][room-miniwiki]
  via `GetMinimapZoneText()`. `GetAreaText()`, `GetZoneText()` and
  `GetRealZoneText()` also return strings.
- [`C_Map.GetAreaInfo(areaID)`][room-map-api] returns a name for a known
  ID. `C_Map.GetBestMapForUnit("player")` returns a UI view or `nil`.
  The [hybrid minimap][room-hybrid] can delegate `C_Minimap.GetUiMapID()`
  to that same call.
- [Exploration queries][room-explore] need a UI view and coordinates.
  [`UnitPosition`][room-unit] and [`C_Map.GetPlayerMapPosition`][room-position]
  have restrictions inside dungeons.
- [`NEW_WMO_CHUNK`][room-event] carries no WMO ID or group ID.
  ATT [listens for it and zone changes][room-listen]. When the player
  has no view, [the instance lookup][nil-player-map] can return before
  the subzone check. Moving between rooms on the same resolved map
  need not trigger [`OnCurrentMapIDChanged`][current-location].

### Proposed Mini List fallback

Use the physical map, active event and difficulty to narrow the groups.
Select a wing or floor only when the player's reported UI view or area
uniquely identifies it in that build. Check view assignments against the
same build's [`UiMapAssignment`][assign-schema]. A wing can span several
floors. If location data is missing, conflicting or ambiguous, keep the
dungeon overview and its `headerID` children.

Exclude both `GroupFinderActivity.ID` and `lfgDungeonID` from automatic
selection. Entrances, boss markers, the first result and the previous
selection cannot establish the player's location. Preserve the reported
position when remapping the list.

Before using room names, verify them in game for that build, locale and
physical map. Check entrances, unnamed corridors and transitions between
wings. Recheck the wing on location changes even if the map stays the
same. Without an independent location match, a blank, dungeon-wide or
shared name leaves the overview in place.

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
[tuning-export]: ../.contrib/src/Parser/Export/Object%20Data/MapData.cs#L96-L109
[journal-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalInstance.dbd#L1-L10
[journal-lookup]: ../src/Classes/Maps.lua#L1190-L1219
[sod-inst]: ../.contrib/.db/season%20of%20discovery/00%20-%20DB/InstanceDB.lua#L5-L19
[sod-ids]: ../.contrib/.db/season%20of%20discovery/00%20-%20DB/InstanceDB.lua#L47-L49
[wing-ids]: ../.contrib/.db/season%20of%20discovery/00%20-%20DB/InstanceDB.lua#L213-L214
[scarlet-area]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/01%20-%20Classic/AreaTable.1.15.9.70576.csv#L1202
[map-constants]: ../.contrib/.db/shared/lib/Constants/Maps.lua#L177
[instance-class]: ../src/Classes/Maps.lua#L1144-L1173
[detect]: ../src/Classes/Maps.lua#L52-L80
[locks]: ../src/Classes/Maps.lua#L1290-L1321
[instance-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L100-L116
[coords]: ../.contrib/src/Parser/FieldTypes/Coords.cs#L177-L193
[map-cache]: ../src/Cache.lua#L559-L620
[waypoints]: ../src/UI/Waypoints.lua#L54-L62
[resolve]: ../src/Classes/Maps.lua#L82-L88
[mini]: ../src/UI/Windows/Mini%20List.lua#L155-L156
[local-list]: ../src/UI/Windows/Local%20List.lua#L105-L114
[map-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapDocumentation.lua#L25-L37
[art-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMapArt.dbd#L1-L5
[art-association]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMapXMapArt.dbd#L1-L5
[art-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapDocumentation.lua#L91-L103
[silithus-art]: ../.contrib/.db/standard/02%20-%20Outdoor%20Zones/01%20Kalimdor/Silithus%20%28The%20Wound%29.lua#L17
[art-registration]: ../src/Cache.lua#L651-L682
[art-match]: ../src/Classes/Maps.lua#L93-L103
[remap]: ../src/Cache.lua#L695-L803
[explore-class]: ../src/Classes/Maps.lua#L400-L404
[explore-player]: ../src/Classes/Maps.lua#L772-L785
[explore-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapExplorationDocumentation.lua#L11-L23
[overlay-csv]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/01%20-%20Classic/WorldMapOverlay.1.15.9.70576.csv#L1
[overlay-link]: ../.contrib/src/Parser/Framework/Framework.Processing.cs#L2967-L2984
[overlay-export]: ../.contrib/src/Parser/Framework/Framework.cs#L3534-L3552
[overlay-progress]: ../src/Classes/Achievement%20Data.lua#L403-L414
[group-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMapGroupMember.dbd#L1-L7
[link-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMapLink.dbd#L1-L10
[wmo-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/WMOAreaTable.dbd#L1-L13
[difficulty-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/MapDifficulty.dbd#L1-L9
[journal-encounter]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounter.dbd#L1-L15
[dungeon-encounter]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/DungeonEncounter.dbd#L1-L10
[de-viscidus]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=713
[de-garalon]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=1463
[de-sha]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=1564
[de-lockmaw]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=1054
[de-barim]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=1053
[de-alysrazor]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=1206
[de-shannox]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=1205
[de-gekkan-n]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=1509
[de-gekkan-h]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=1510
[de-gekkan-c]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=3376
[de-first-echo]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=1269
[de-second-echo]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=1268
[deadmines-heroic-source]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/Deadmines.lua#L838-L935
[je-glubtok-old]: https://wago.tools/db2/JournalEncounter?build=11.0.2.56819&filter%5BID%5D=89
[je-glubtok-normal]: https://wago.tools/db2/JournalEncounter?build=11.0.5.57171&filter%5BID%5D=89
[je-glubtok-heroic]: https://wago.tools/db2/JournalEncounter?build=11.0.5.57171&filter%5BID%5D=2624
[de-glubtok-old]: https://wago.tools/db2/DungeonEncounter?build=11.0.2.56819&filter%5BID%5D=1064
[de-glubtok-normal]: https://wago.tools/db2/DungeonEncounter?build=11.0.5.57171&filter%5BID%5D=2976
[de-glubtok-heroic]: https://wago.tools/db2/DungeonEncounter?build=11.0.5.57171&filter%5BID%5D=2981
[de-zuljin]: https://wago.tools/db2/DungeonEncounter?build=2.5.6.71321&filter%5BID%5D=1194
[de-daakara]: https://wago.tools/db2/DungeonEncounter?build=4.4.2.60895&filter%5BID%5D=1194
[att-wrex]: ../.contrib/.db/forever/dungeons%20%26%20raids/alcaz%20prison.lua#L367-L369
[att-wardens]: ../.contrib/.db/forever/dungeons%20%26%20raids/the%20temple%20of%20atal%27hakkar.lua#L506-L513
[siege-high]: https://wago.tools/db2/JournalEncounterXDifficulty?build=12.1.7.71586&filter%5BJournalEncounterID%5D=2654
[siege-alliance]: https://wago.tools/db2/JournalEncounterXDifficulty?build=12.1.7.71586&filter%5BJournalEncounterID%5D=2132
[siege-horde]: https://wago.tools/db2/JournalEncounterXDifficulty?build=12.1.7.71586&filter%5BJournalEncounterID%5D=2133
[siege-source]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/08%20-%20Battle%20For%20Azeroth/Siege%20of%20Boralus.lua#L271-L300
[mc-active]: ../.contrib/.db/season%20of%20discovery/dungeons%20%26%20raids/1.0%20Molten%20Core.lua#L1124-L1136
[sod-mc-replay]: https://github.com/DeadlyBossMods/DBM-Vanilla/blob/4207e5d7254143c21f80dfa2af9ee49485c09d7d/DBM-Test-Vanilla/Season%20of%20Discovery/Molten%20Core/Lucifron-Heat3-Kill.lua#L6-L30
[sod-st-replay]: https://github.com/DeadlyBossMods/DBM-Vanilla/blob/4207e5d7254143c21f80dfa2af9ee49485c09d7d/DBM-Test-Vanilla/Season%20of%20Discovery/Sunken%20Temple/Atalalarion.lua#L6-L8
[sod-mc-difficulty]: https://wago.tools/db2/MapDifficulty?build=1.15.9.71313&filter%5BID%5D=5537
[illucia-era]: https://wago.tools/db2/DungeonEncounter?build=1.15.9.71313&filter%5BID%5D=2806
[illucia-restored]: https://wago.tools/db2/DungeonEncounter?build=12.1.7.71586&filter%5BID%5D=462
[npc-kormok]: https://www.wowhead.com/classic/npc=16118/kormok
[npc-helnurath]: https://www.wowhead.com/classic/npc=14506/lord-helnurath
[npc-grimm]: https://www.wowhead.com/classic/npc=11058/ezra-grimm
[atlas-kormok]: https://github.com/AtlasMods/Atlas-Kalimdor-and-Eastern-Kingdoms/blob/a198a1e618a73f6a2d2b8934e091de4eb1ae660e/Data/Data-ClassicEra.lua#L486
[atlas-helnurath]: https://github.com/AtlasMods/Atlas-Kalimdor-and-Eastern-Kingdoms/blob/a198a1e618a73f6a2d2b8934e091de4eb1ae660e/Data/Data-ClassicEra.lua#L964
[forever-grimm]: https://github.com/naowh-gaming/NaowhForever/blob/dd929bf82bd388b7d05e6ca772a1e65076fa19ef/NaowhForever_DungeonJournal/Data/Dungeons/Stratholme.lua#L24
[illucia-source]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/Scholomance.lua#L1040-L1050
[gate-crystals]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/02%20-%20Burning%20Crusade/The%20Mechanar.lua#L217-L223
[gyro-battle]: https://wago.tools/db2/DungeonEncounter?build=2.5.6.71321&filter%5BID%5D=1933
[iron-battle]: https://wago.tools/db2/DungeonEncounter?build=2.5.6.71321&filter%5BID%5D=1934
[bug-mists]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=710
[twin-mists]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BID%5D=715
[aq-mists]: https://wago.tools/db2/MapDifficulty?build=5.5.4.71317&filter%5BID%5D=3066
[aq-battles]: https://wago.tools/db2/DungeonEncounter?build=5.5.4.71317&filter%5BMapID%5D=531
[dbm-royalty]: https://github.com/DeadlyBossMods/DBM-Vanilla/blob/1277ce7f16fecb9aa7aaac7950c50fe176ec4605/DBM-Raids-Vanilla/AQ40/ThreeBugs.lua#L16-L19
[bw-royalty]: https://github.com/BigWigsMods/BigWigs_Classic/blob/822cb00ae37ac9ca4c0decf22d20c1fb50b37670/AQ40/BugFamily.lua#L5-L8
[dbm-emperors]: https://github.com/DeadlyBossMods/DBM-Vanilla/blob/1277ce7f16fecb9aa7aaac7950c50fe176ec4605/DBM-Raids-Vanilla/AQ40/TwinEmps.lua#L16-L18
[bw-emperors]: https://github.com/BigWigsMods/BigWigs_Classic/blob/822cb00ae37ac9ca4c0decf22d20c1fb50b37670/AQ40/Twins.lua#L5-L8
[att-nekrum]: ../.contrib/.db/forever/dungeons%20%26%20raids/zul%27farrak.lua#L323-L346
[att-enigma]: ../.contrib/.db/forever/dungeons%20%26%20raids/city%20of%20dalaran.lua#L379-L382
[att-baron]: ../.contrib/.db/forever/dungeons%20%26%20raids/ruins%20of%20lordaeron.lua#L276-L279
[att-magmatus]: ../.contrib/.db/forever/dungeons%20%26%20raids/hall%20of%20thanes.lua#L109-L112
[dbm-names]: https://github.com/DeadlyBossMods/DBM-Dungeons/pull/680
[apr-input]: https://github.com/Azeroth-Pilot-Reloaded/azeroth-pilot-reloaded/blob/b982947443efe67a9cc0b4f363d6886bdf277246/APR-Core/data/Dungeons/DungeonsForever.lua#L1-L2
[wow-enigma]: https://www.wowhead.com/forever/npc=246016/arcanic-enigma
[dbm-elemental]: https://github.com/DeadlyBossMods/DBM-Dungeons/blob/33afaf455ac2f15601599e1c254ef33e02a79e15/DBM-Party-Forever/CityofDalaran/ManaElemental.lua#L1-L8
[dbm-enigma-name]: https://github.com/DeadlyBossMods/DBM-Dungeons/blob/33afaf455ac2f15601599e1c254ef33e02a79e15/DBM-Party-Forever/localization.en.lua#L174-L180
[apr-enigma]: https://github.com/Azeroth-Pilot-Reloaded/azeroth-pilot-reloaded/blob/b982947443efe67a9cc0b4f363d6886bdf277246/APR-Core/data/Dungeons/DungeonsForever.lua#L1643-L1672
[enigma-quest]: https://www.wowhead.com/forever/quest=92489/power-overwhelming
[dbm-butcher]: https://github.com/DeadlyBossMods/DBM-Dungeons/blob/33afaf455ac2f15601599e1c254ef33e02a79e15/DBM-Party-Forever/RuinsofLordaeron/TheButcher.lua#L1-L9
[dbm-baron-name]: https://github.com/DeadlyBossMods/DBM-Dungeons/blob/33afaf455ac2f15601599e1c254ef33e02a79e15/DBM-Party-Forever/localization.en.lua#L62-L68
[apr-baron]: https://github.com/Azeroth-Pilot-Reloaded/azeroth-pilot-reloaded/blob/b982947443efe67a9cc0b4f363d6886bdf277246/APR-Core/data/Dungeons/DungeonsForever.lua#L1720-L1746
[wow-baron]: https://www.wowhead.com/forever/npc=250660/the-baron
[dbm-infurnus]: https://github.com/DeadlyBossMods/DBM-Dungeons/blob/33afaf455ac2f15601599e1c254ef33e02a79e15/DBM-Party-Forever/HallofThanes/Infurnus.lua#L1-L9
[dbm-magmatus-name]: https://github.com/DeadlyBossMods/DBM-Dungeons/blob/33afaf455ac2f15601599e1c254ef33e02a79e15/DBM-Party-Forever/localization.en.lua#L24-L30
[apr-magmatus]: https://github.com/Azeroth-Pilot-Reloaded/azeroth-pilot-reloaded/blob/b982947443efe67a9cc0b4f363d6886bdf277246/APR-Core/data/Dungeons/DungeonsForever.lua#L1760-L1778
[wow-magmatus]: https://www.wowhead.com/forever/npc=261316/magmatus
[barrow-battles]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BMapID%5D=3052
[barrow-ptr]: https://wago.tools/db2/DungeonEncounter?build=1.60.2.71567&filter%5BMapID%5D=3052
[barrow-pair]: ../.contrib/.db/forever/dungeons%20%26%20raids/1.0%20-%20barrow%20deeps.lua#L128-L150
[dbm-sayaad]: https://github.com/DeadlyBossMods/DBM-Vanilla/blob/80a1451fcc3aadcf579faf5f7ea7d4cd1fe27cc6/DBM-Raids-Forever/BarrowDeeps/TormentoftheSayaad.lua#L5-L7
[bw-sayaad]: https://github.com/BigWigsMods/BigWigs_Forever/blob/8c0cc41a9711300181d8739a4cb22581cea3f003/TheBarrowDeeps/RavusAndDarlissa.lua#L5-L8
[sayaad-tree]: https://wago.tools/db2/CriteriaTree?build=1.60.1.71619&filter%5BID%5D=234188
[sayaad-criteria]: https://wago.tools/db2/Criteria?build=1.60.1.71619&filter%5BID%5D=119839
[barrow-effects]: ../.contrib/.db/forever/dungeons%20%26%20raids/1.0%20-%20barrow%20deeps.lua#L108-L127
[effects-chest]: https://www.wowhead.com/forever/object=665113/dellynars-effects
[dbm-sonya]: https://github.com/DeadlyBossMods/DBM-Vanilla/blob/80a1451fcc3aadcf579faf5f7ea7d4cd1fe27cc6/DBM-Raids-Forever/BarrowDeeps/SonyaDarkhallow.lua#L5-L7
[warden-chest]: https://www.wowhead.com/forever/object=651023/cache-of-the-warden
[bw-umbrinoth]: https://github.com/BigWigsMods/BigWigs_Forever/blob/8c0cc41a9711300181d8739a4cb22581cea3f003/TheBarrowDeeps/Umbrinoth.lua#L5-L8
[dbm-umbrinoth]: https://github.com/DeadlyBossMods/DBM-Vanilla/blob/80a1451fcc3aadcf579faf5f7ea7d4cd1fe27cc6/DBM-Raids-Forever/BarrowDeeps/Umbrinoth.lua#L6-L8
[sod-opera]: ../.contrib/.db/season%20of%20discovery/dungeons%20%26%20raids/Karazhan%20Crypts.lua#L288-L295
[dbm-opera]: https://github.com/DeadlyBossMods/DBM-Dungeons/blob/33afaf455ac2f15601599e1c254ef33e02a79e15/DBM-Party-Vanilla/Classic/SOD_KarazhanCrypts/OperaOfMalediction.lua#L5-L9
[lw-wolves]: https://github.com/BigWigsMods/LittleWigs/blob/f8a003fbdda1e8ce5ff197d90f8038f8701795ce/Classic/KarazhanCrypts/Trizivast.lua#L5-L8
[lw-hans]: https://github.com/BigWigsMods/LittleWigs/blob/f8a003fbdda1e8ce5ff197d90f8038f8701795ce/Classic/KarazhanCrypts/HansAndGreta.lua#L5-L11
[lw-goblins]: https://github.com/BigWigsMods/LittleWigs/blob/f8a003fbdda1e8ce5ff197d90f8038f8701795ce/Classic/KarazhanCrypts/Goblins.lua#L5-L14
[lw-rider]: https://github.com/BigWigsMods/LittleWigs/blob/f8a003fbdda1e8ce5ff197d90f8038f8701795ce/Classic/KarazhanCrypts/DarkRider.lua#L5-L8
[rider-npc]: https://www.wowhead.com/classic/npc=238055/dark-rider
[rider-provider]: https://www.wowhead.com/classic/npc=238365/dark-rider
[sod-20]: ../.contrib/.db/shared/constants/difficultyIDs.lua#L34-L37
[sod-temple-20]: https://wago.tools/db2/MapDifficulty?build=1.15.9.71313&filter%5BID%5D=5432
[bw-temple]: https://github.com/BigWigsMods/BigWigs_Classic/blob/822cb00ae37ac9ca4c0decf22d20c1fb50b37670/SunkenTemple_Classic/AtalaiDefenders.lua#L5-L15
[sod-temple-old]: https://wago.tools/db2/MapDifficulty?build=1.15.9.71313&filter%5BID%5D=5245
[de-wrex]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BID%5D=3403
[de-hazzas]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BID%5D=3585
[de-morphaz]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BID%5D=3586
[de-weaver]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BID%5D=3587
[de-dreamscythe]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BID%5D=3588
[de-nekrum]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BID%5D=598
[de-sezziz]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BID%5D=599
[de-elemental]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BID%5D=3301
[de-butcher]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BID%5D=3355
[de-infurnus]: https://wago.tools/db2/DungeonEncounter?build=1.60.1.71619&filter%5BID%5D=3495
[journal-creature]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounterCreature.dbd#L1-L9
[journal-section]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounterSection.dbd#L1-L18
[journal-item]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounterItem.dbd#L1-L8
[encounter-diff]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounterXDifficulty.dbd#L1-L4
[item-diff]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalItemXDifficulty.dbd#L1-L4
[lfg-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/LFGDungeons.dbd#L1-L10
[activity-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/GroupFinderActivity.dbd#L1-L21
[challenge-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/MapChallengeMode.dbd#L1-L9
[encounter-class]: ../src/Classes/Encounter.lua#L11-L74
[encounter-fallback]: ../src/Classes/Encounter.lua#L82-L97
[boss-index]: ../src/Classes/Encounter.lua#L107-L109
[boss-portrait]: ../src/Classes/NPC.lua#L482-L494
[boss-lookup-test]: ../tests/encounter-journal-lookup.lua
[boss-pin]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_SharedMapDataProviders/EncounterJournalDataProvider.lua#L90-L137
[boss-tooltip]: ../src/Modules/Tooltip.lua#L1518-L1524
[boss-difficulty]: ../AllTheThings.lua#L746-L759
[heart-map]: ../.contrib/.db/standard/00%20-%20DB/InstanceDB.lua#L113
[garalon-boss]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/05%20-%20Mists%20of%20Pandaria/3%20-%20Heart%20of%20Fear.lua#L530-L538
[garalon-crit]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/05%20-%20Mists%20of%20Pandaria/3%20-%20Heart%20of%20Fear.lua#L83-L85
[garalon-mists]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/05%20-%20Mists%20of%20Pandaria/Criteria.5.5.4.71089.csv#L9224
[garalon-tww]: ../.contrib/.db/standard/.config/.wago/11%20-%20The%20War%20Within/Criteria.11.2.7.65299.csv#L8925
[garalon-conversion]: https://github.com/6dreams/reminder-reborn/blob/62ff45999517557d2120b06dcd4656f6d0583420/EncounterJournalParser.lua#L66
[difficulty-groups]: ../.contrib/.db/shared/constants/difficultyIDs.lua#L68-L75
[difficulty-class]: ../src/Classes/Difficulty.lua#L101
[difficulty-lock]: ../src/Classes/Difficulty.lua#L132-L157
[boss-kill]: ../src/Classes/Maps.lua#L1383-L1410
[lfg-headers]: ../src/Classes/Header.lua#L48-L58
[lfg-rewards]: ../src/UI/Windows/World%20Quests.lua#L499-L515
[lfg-list]: ../src/UI/Windows/Raid%20Assistant.lua#L730-L745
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
[ej-instance-limit]: https://github.com/ATTWoWAddon/AllTheThings/commit/0a63f36bf9880a8ad8f030cc6dda5c82ff1c1254
[ej-encounter-limit]: https://github.com/ATTWoWAddon/AllTheThings/commit/b0b7d96fe99ddc8f776037cd93d4d1c10064cc01
[ej-instance-fallback]: https://github.com/ATTWoWAddon/AllTheThings/commit/f78a970a30e0003145cd79f70a2f65f2da26e408
[ej-mists-limit]: https://github.com/ATTWoWAddon/AllTheThings/commit/28cd1d0faf74c0c347345fc260e571715bad0939
[ej-old-cata]: https://github.com/ATTWoWAddon/AllTheThings/blob/b0b7d96fe99ddc8f776037cd93d4d1c10064cc01/db/Cata/Categories.lua#L27-L28
[ej-old-cata-ji]: https://wago.tools/db2/JournalInstance/csv?build=4.4.0.54137
[ej-old-cata-je]: https://wago.tools/db2/JournalEncounter/csv?build=4.4.0.54137
[ej-old-mists]: https://github.com/ATTWoWAddon/AllTheThings/blob/28cd1d0faf74c0c347345fc260e571715bad0939/db/Mists/Categories.lua#L28-L29
[ej-old-mists-ji]: https://wago.tools/db2/JournalInstance/csv?build=5.5.0.60481
[ej-old-mists-je]: https://wago.tools/db2/JournalEncounter/csv?build=5.5.0.60481
[ej-mists-toc]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_EncounterJournal/Blizzard_EncounterJournal_Mists.toc#L4-L9
[ej-cata-panel]: https://github.com/Gethe/wow-ui-source/blob/a1ca983a43a7aa73b5764d3245925ba40869fce3/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L937-L969
[ej-cata-search]: https://github.com/Gethe/wow-ui-source/blob/a1ca983a43a7aa73b5764d3245925ba40869fce3/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L2043-L2048
[ej-mists-panel]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L936-L968
[ej-mists-search]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L2042-L2047
[ej-cata-boss]: https://github.com/Gethe/wow-ui-source/blob/a1ca983a43a7aa73b5764d3245925ba40869fce3/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L1033-L1078
[ej-mists-boss]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L1032-L1077
[ej-boss-icon]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L225-L226
[ej-cata-model]: https://github.com/Gethe/wow-ui-source/blob/a1ca983a43a7aa73b5764d3245925ba40869fce3/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L2075-L2081
[ej-mists-model]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L2074-L2080
[ej-instance-signature]: https://github.com/Ketho/vscode-wow-api/blob/d0b5b51fac4c52c493371b9b18e66ce604ea4326/Annotations/Core/Data/Wiki.lua#L3768-L3782
[ej-mists-pin]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_SharedMapDataProviders/EncounterJournalDataProvider.lua#L55-L68
[ej-cata-click]: https://github.com/Gethe/wow-ui-source/blob/a1ca983a43a7aa73b5764d3245925ba40869fce3/Interface/AddOns/Blizzard_UIPanels_Game/Classic/ItemRef.lua#L191-L198
[ej-mists-open]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L2293-L2299
[ej-mists-chat]: https://us.forums.blizzard.com/en/wow/t/mists-of-pandaria-classic-patch-notes-version-551-landfall/2172397
[ej-mists-link-handler]: https://github.com/Gethe/wow-ui-source/blob/7c5f3eb4dc78577b5611d8cf7ae4c38d4ce76282/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L2294-L2300
[ej-cata-scene]: https://github.com/Gethe/wow-ui-source/blob/a1ca983a43a7aa73b5764d3245925ba40869fce3/Interface/AddOns/Blizzard_EncounterJournal/Cata/Blizzard_EncounterJournal.lua#L1140-L1148
[ej-global-scan]: https://github.com/ketho-wow/KethoDoc/blob/ef6d8a44ddfed2fb14756a5fb29cd87ee341ba06/KethoDoc/api.lua#L96-L129
[ej-cata-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/4baec70de267c97a2a8e8187dda5585f75481b8b/Resources/GlobalAPI.lua#L2199-L2206
[ej-mists-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/877c67e9e0a64b5daae348a7b72b7a64bfaab90f/Resources/GlobalAPI.lua#L3322-L3329
[ej-era-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/1f1dec331d23927fefe3d50c3d7f6e0915cda96f/Resources/GlobalAPI.lua#L3224-L3231
[ej-tbc-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/d6d4a8f445f198c5c73ff5f8f5002ad8f04451e4/Resources/GlobalAPI.lua#L3224-L3231
[ej-forever-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/bac27281b3eefc8d1cce526c96ad63a2039d41ad/Resources/GlobalAPI.lua#L5194-L5201
[ej-era-ji]: https://wago.tools/db2/JournalInstance/csv?build=1.15.9.69109
[ej-era-je]: https://wago.tools/db2/JournalEncounter/csv?build=1.15.9.69109
[ej-cata-toggle]: https://github.com/Gethe/wow-ui-source/blob/a1ca983a43a7aa73b5764d3245925ba40869fce3/Interface/AddOns/Blizzard_UIParent/Cata/UIParent.lua#L551-L564
[ej-mists-toggle]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_UIParent/Mists/UIParent.lua#L439-L456
[ej-att]: https://github.com/ATTWoWAddon/AllTheThings/tree/b66e610114beb8f5441b1f4943cf45c946bf10aa
[ej-tagged-revision]: https://github.com/ATTWoWAddon/AllTheThings/tree/edc2a6805c5f5139d65f28924693f366152abea2
[ej-tagged-cata]: https://github.com/ATTWoWAddon/AllTheThings/blob/edc2a6805c5f5139d65f28924693f366152abea2/db/Cata/Categories/Instances.lua
[ej-tagged-mists]: https://github.com/ATTWoWAddon/AllTheThings/blob/edc2a6805c5f5139d65f28924693f366152abea2/db/Mists/Categories/Instances.lua
[ej-cata-data]: https://github.com/ATTWoWAddon/AllTheThings/blob/b66e610114beb8f5441b1f4943cf45c946bf10aa/db/Cata/Categories/Instances.lua
[ej-cata-ji]: https://wago.tools/db2/JournalInstance/csv?build=4.4.2.60895
[ej-mists-data]: https://github.com/ATTWoWAddon/AllTheThings/blob/b66e610114beb8f5441b1f4943cf45c946bf10aa/db/Mists/Categories/Instances.lua
[ej-mists-ji]: https://wago.tools/db2/JournalInstance/csv?build=5.5.4.71317
[ej-mists-je]: https://wago.tools/db2/JournalEncounter/csv?build=5.5.4.71317
[ej-cata-creatures]: https://wago.tools/db2/JournalEncounterCreature/csv?build=4.4.2.60895
[ej-mists-creatures]: https://wago.tools/db2/JournalEncounterCreature/csv?build=5.5.4.71317
[ej-cata-glubtok]: https://github.com/ATTWoWAddon/AllTheThings/blob/b66e610114beb8f5441b1f4943cf45c946bf10aa/db/Cata/Categories/Instances.lua#L6716
[ej-mists-glubtok]: https://github.com/ATTWoWAddon/AllTheThings/blob/b66e610114beb8f5441b1f4943cf45c946bf10aa/db/Mists/Categories/Instances.lua#L4674
[ej-lucifron]: https://github.com/ATTWoWAddon/AllTheThings/blob/b66e610114beb8f5441b1f4943cf45c946bf10aa/db/Mists/Categories/Instances.lua#L550-L639
[ej-ribbly-att]: https://github.com/ATTWoWAddon/AllTheThings/blob/b66e610114beb8f5441b1f4943cf45c946bf10aa/db/Mists/Categories/Instances.lua#L4027
[ej-ribbly]: https://wago.tools/db2/JournalEncounter?build=5.5.4.71317&filter%5BID%5D=382
[ej-charlga-att]: https://github.com/ATTWoWAddon/AllTheThings/blob/b66e610114beb8f5441b1f4943cf45c946bf10aa/db/Mists/Categories/Instances.lua#L5687
[ej-charlga-retail]: https://wago.tools/db2/JournalEncounter?build=12.1.7.71586&filter%5BID%5D=901
[ej-charlga]: https://wago.tools/db2/JournalEncounter?build=5.5.4.71317&filter%5BID%5D=442
[ej-garalon]: https://wago.tools/db2/JournalEncounter?build=5.5.4.71317&filter%5BID%5D=713
[ej-old-lookup]: https://github.com/ATTWoWAddon/AllTheThings/blob/b66e610114beb8f5441b1f4943cf45c946bf10aa/src/Classes/Encounter.lua#L4-L16
[ej-constructor]: ../src/Classes/Encounter.lua#L11-L12
[ej-npc-quest]: ../src/Classes/NPC.lua#L321-L332
[ej-key-first]: ../src/Modules/Search.lua#L198-L217
[ej-tooltip-link]: ../src/UI/Window%20Definitions.lua#L1624-L1627
[ej-field-cache]: ../src/Classes/base.lua#L1153-L1173
[ej-render-order]: ../src/UI/Game%20Tooltip.lua#L252-L259
[ej-render-models]: ../src/UI/Game%20Tooltip.lua#L116-L157
[ej-pin-gate]: ../src/Modules/Tooltip.lua#L1384-L1385
[ej-instance-tests]: ../tests/instance-journal-lookup.lua#L112-L136
[forever-interview]: https://www.mmorpg.com/interviews/blizzcon-2026-interview-chatting-wow-forevers-campsites-horizontal-progression-and-more-with-blizzard-2000138932-30
[encounter-shortcut]: ../.contrib/.db/shared/functions/Shortcuts.lua#L2128-L2134
[boss-journal-helper]: ../.contrib/.db/shared/functions/InstanceHelper.lua#L63-L88
[grim-source]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/04%20-%20Cataclysm/2%20-%20Dungeons/Grim%20Batol.lua#L20-L40
[ribbly-source]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/Blackrock%20Depths.lua#L2876-L2882
[old-za-boss]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/02%20-%20Burning%20Crusade/7.5%20Zul'Aman.lua#L323-L333
[journal-link]: ../src/Modules/Search.lua#L73-L78
[je-grong-revenant]: https://wago.tools/db2/JournalEncounter?build=12.1.7.71586&filter%5BID%5D=2340
[je-grong-jungle]: https://wago.tools/db2/JournalEncounter?build=12.1.7.71586&filter%5BID%5D=2325
[boss-link]: ../src/Modules/Search.lua#L189-L202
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
[madness-dungeon-loot]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/04%20-%20Cataclysm/2%20-%20Dungeons/Zul%27Gurub.lua#L879-L910
[madness-raid-loot]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/1.7%20Zul%27Gurub.lua#L1578-L1593
[client-inventory]: https://github.com/ATTWoWAddon/AllTheThings/blob/c2d95116000980f95b3e7fe4979ccaf1624e8049/docs/deprecated-wow-api-audit.md#L21
[era-config]: ../.contrib/.db/standard/.config/classic/01%20-%20Classic%20Era.config#L10
[sod-config]: ../.contrib/.db/season%20of%20discovery/.config/season%20of%20discovery.config#L8
[classic-inputs]: https://github.com/ATTWoWAddon/AllTheThings/tree/c2d95116000980f95b3e7fe4979ccaf1624e8049/.contrib/.db/standard/.config/.wago/01%20-%20Classic
[sha-att]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/05%20-%20Mists%20of%20Pandaria/1%20-%20World%20Bosses.lua#L785-L801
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
[nil-player-map]: ../src/Classes/Maps.lua#L191-L194
[instance-map-field]: ../src/Classes/Maps.lua#L1157-L1159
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
[att-map-fields]: ../.contrib/.db/shared/functions/Shortcuts.lua#L194-L224
[barrow-source]: ../.contrib/.db/forever/dungeons%20%26%20raids/1.0%20-%20barrow%20deeps.lua#L4-L11
[barrow-map]: https://wago.tools/db2/Map?build=1.60.1.71619&filter%5BID%5D=3052
[scholo-maps]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/Scholomance.lua#L1903-L1910
[scholo-restored]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/Scholomance.lua#L1245-L1248
[sm-maps]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/Scarlet%20Monastery.lua#L75-L82
[sm-restored]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/Scarlet%20Monastery.lua#L109-L112
[scholo-before]: https://wago.tools/db2/Map?build=10.1.0.50000&filter%5BID%5D=289
[scholo-after]: https://wago.tools/db2/Map?build=10.1.5.50401&filter%5BID%5D=289
[scholo-new]: https://wago.tools/db2/Map?build=10.1.5.50401&filter%5BID%5D=1007
[sl-before]: https://wago.tools/db2/JournalInstance?build=9.2.0.43345&filter%5BID%5D=1192
[sl-after]: https://wago.tools/db2/JournalInstance?build=9.2.5.43903&filter%5BID%5D=1192
[sm-old-journal]: https://wago.tools/db2/JournalInstance?build=10.1.5.51130&filter%5BID%5D=235
[sm-new-journal]: https://wago.tools/db2/JournalInstance?build=10.1.7.51187&filter%5BMapID%5D=189
[sm-old-map]: https://wago.tools/db2/Map?build=10.1.7.51187&filter%5BID%5D=189
[dm-before]: https://wago.tools/db2/JournalInstance?build=11.0.2.56819&filter%5BMapID%5D=429
[dm-after]: https://wago.tools/db2/JournalInstance?build=11.0.5.57171&filter%5BMapID%5D=429
[invasion-map]: https://wago.tools/db2/Map?build=12.1.7.71586&filter%5BID%5D=1779
[invasion-bosses]: https://wago.tools/db2/JournalEncounter?build=12.1.7.71586&filter%5BJournalInstanceID%5D=959
[invasion-locations]: https://wago.tools/db2/JournalEncounterXMapLoc/csv?build=12.1.7.71586
[invasion-lfg]: https://wago.tools/db2/LFGDungeons?build=12.1.7.71586&filter%5BMapID%5D=1779
[map-shortcuts]: ../.contrib/.db/shared/functions/Shortcuts.lua#L2521-L2561
[journal-instance-source]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/Blackrock%20Depths.lua#L58-L65
[journal-invasion-source]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/07%20-%20Legion/1%20-%20Raids/6%20Invasion%20Points.lua#L6-L10
[journal-merge]: ../.contrib/.db/shared/constants/Parser%20Setup%20Data/MERGE_OBJECT_FIELDS.lua#L19-L40
[journal-old-zg]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/1.7%20Zul%27Gurub.lua#L6-L8
[journal-new-zg]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/04%20-%20Cataclysm/2%20-%20Dungeons/Zul%27Gurub.lua#L107-L112
[map-attachments]: ../.contrib/src/Parser/Framework/Framework.Processing.cs#L4253-L4257
[mini-cache]: ../src/UI/Windows/Mini%20List.lua#L409-L459
[map-export-order]: ../.contrib/src/Parser/Export/Export.cs#L33-L49
[shared-map-test]: ../tests/mini-list-shared-maps.lua#L67-L81
[ej-dm-guide]: https://wago.tools/db2/JournalInstance?build=4.4.2.60895&filter%5BID%5D=63&locale=enUS
[ej-dm-view]: https://wago.tools/db2/UiMap?build=4.4.2.60895&filter%5BID%5D=291&locale=enUS
[ej-temple-view]: https://wago.tools/db2/UiMap?build=5.5.4.71317&filter%5BID%5D=220&locale=enUS
[ej-temple-guide]: https://wago.tools/db2/JournalInstance?build=5.5.4.71317&filter%5BID%5D=237&locale=enUS
[ej-bfd-view]: https://wago.tools/db2/UiMap?build=5.5.4.71317&filter%5BID%5D=221&locale=zhTW
[ej-bfd-guide]: https://wago.tools/db2/JournalInstance?build=5.5.4.71317&filter%5BID%5D=227&locale=zhTW
[ej-mana-view]: https://wago.tools/db2/UiMap?build=5.5.4.71317&filter%5BID%5D=272&locale=zhTW
[ej-mana-guide]: https://wago.tools/db2/JournalInstance?build=5.5.4.71317&filter%5BID%5D=250&locale=zhTW
[ej-hillsbrad-view]: https://wago.tools/db2/UiMap?build=5.5.4.71317&filter%5BID%5D=274&locale=zhTW
[ej-hillsbrad-guide]: https://wago.tools/db2/JournalInstance?build=5.5.4.71317&filter%5BID%5D=251&locale=zhTW
[ej-ahn-view]: https://wago.tools/db2/UiMap?build=5.5.4.71317&filter%5BID%5D=132&locale=zhTW
[ej-ahn-guide]: https://wago.tools/db2/JournalInstance?build=5.5.4.71317&filter%5BID%5D=271&locale=zhTW
[ej-strath]: ../db/Mists/Categories/Instances.lua#L6995
[ej-area-name]: ../src/Cache.lua#L695-L712
[ej-strath-area]: https://wago.tools/db2/AreaTable?build=5.5.4.71317&filter%5BID%5D=2017&locale=zhTW
[map-display]: ../src/Settings/Pages/Interface%20-%20Information.lua#L1102-L1118
[synthetic-views]: ../.contrib/.db/shared/lib/Constants/Maps.lua#L1308-L1313
[blackmaw-view]: ../.contrib/.db/forever/dungeons%20%26%20raids/blackmaw%20hold.lua#L4-L11
[att-id-types]: ../.contrib/.db/shared/functions/Shortcuts.lua#L44-L54
[coord-types]: ../.contrib/.db/shared/functions/Shortcuts.lua#L430-L446
[instance-db]: ../.contrib/.db/standard/00%20-%20DB/InstanceDB.lua#L246-L251
[header-name]: ../src/Classes/Maps.lua#L1220-L1224
[current-location]: ../src/Classes/Maps.lua#L231-L256
[location-match]: ../src/Classes/Maps.lua#L105-L159
[fallback-revision]: https://github.com/ATTWoWAddon/AllTheThings/tree/21f7555bc631a288165a9c1e30447d087bfa616f
[fallback-snapshot]: https://github.com/ATTWoWAddon/AllTheThings/blob/21f7555bc631a288165a9c1e30447d087bfa616f/src/Classes/Maps.lua#L52-L80
[fallback-view]: https://github.com/ATTWoWAddon/AllTheThings/blob/21f7555bc631a288165a9c1e30447d087bfa616f/src/Classes/Maps.lua#L1157-L1159
[fallback-mists]: https://github.com/ATTWoWAddon/AllTheThings/blob/21f7555bc631a288165a9c1e30447d087bfa616f/db/Mists/Categories/Instances.lua
[fallback-retail]: https://github.com/ATTWoWAddon/AllTheThings/blob/21f7555bc631a288165a9c1e30447d087bfa616f/db/Standard/Categories/Instances.lua
[brd]: https://github.com/ATTWoWAddon/AllTheThings/blob/21f7555bc631a288165a9c1e30447d087bfa616f/db/Standard/Categories/Instances.lua#L3560
[dm]: https://github.com/ATTWoWAddon/AllTheThings/blob/21f7555bc631a288165a9c1e30447d087bfa616f/db/Standard/Categories/Instances.lua#L4356
[no-view]: https://github.com/ATTWoWAddon/AllTheThings/blob/21f7555bc631a288165a9c1e30447d087bfa616f/db/Standard/Categories/Instances.lua#L40402
[physical-959]: https://github.com/ATTWoWAddon/AllTheThings/blob/21f7555bc631a288165a9c1e30447d087bfa616f/db/Standard/Categories/Instances.lua#L30991
[swap-registration]: ../.contrib/.db/standard/00%20-%20DB/InstanceDB.lua#L5-L10
[swap-standard]: ../.contrib/.db/standard/00%20-%20DB/InstanceDB.lua#L48-L50
[swap-sod-wrapper]: ../.contrib/.db/season%20of%20discovery/00%20-%20DB/InstanceDB.lua#L237-L242
[swap-categories]: https://github.com/ATTWoWAddon/AllTheThings/tree/f12031290806659d5ffc3af056cb3216a3dcb954/db/Standard/Categories
[swap-journal]: https://wago.tools/db2/JournalInstance/csv?build=12.1.7.71586
[swap-spire]: https://github.com/ATTWoWAddon/AllTheThings/blob/f12031290806659d5ffc3af056cb3216a3dcb954/db/Standard/Categories/Instances.lua#L4970
[swap-shortcut]: ../src/UI/Windows/Prime.lua#L329-L343
[swap-path]: ../src/Cache.lua#L432-L458
[swap-root]: ../.contrib/.db/shared/functions/Shortcuts.lua#L3602-L3607
[swap-search]: ../src/UI/Windows/Attunements.lua#L183-L206
[swap-symlinks]: ../src/Modules/Symlink.lua#L692-L716
[swap-rotation]: ../.contrib/.db/standard/21%20-%20Holidays/Timewalking.lua#L985-L993
[swap-helper]: ../.contrib/.db/standard/21%20-%20Holidays/Timewalking.lua#L59-L72
[swap-invasion]: https://github.com/ATTWoWAddon/AllTheThings/blob/f12031290806659d5ffc3af056cb3216a3dcb954/db/Standard/Categories/Instances.lua#L40402-L40404
[swap-1520]: ../.contrib/.db/standard/00%20-%20DB/InstanceDB.lua#L157-L168
[swap-holidays]: https://github.com/ATTWoWAddon/AllTheThings/blob/f12031290806659d5ffc3af056cb3216a3dcb954/db/Standard/Categories/Holidays.lua#L10202-L10328
[swap-index]: ../src/Cache.lua#L796-L803
[swap-list]: ../src/Cache.lua#L57-L74
[swap-hash]: ../src/Classes/base.lua#L69-L123
[swap-merge-object]: ../src/DataHandling.lua#L1423-L1443
[swap-merge]: ../src/UI/Windows/Mini%20List.lua#L272-L303
[wing-sm]: ../.contrib/.db/forever/dungeons%20%26%20raids/scarlet%20monastery.lua#L4-L81
[wing-sm-export]: https://github.com/ATTWoWAddon/AllTheThings/blob/dcfd5cb9cbf0c2adf00bb21b8ff3bc98e13ddbca/db/Camelot/Categories/Instances.lua#L3492
[wing-create]: ../.contrib/.db/shared/functions/Shortcuts.lua#L4243-L4257
[wing-n]: ../.contrib/.db/shared/functions/Shortcuts.lua#L2659-L2662
[wing-graveyard]: ../.contrib/.db/forever/dungeons%20%26%20raids/scarlet%20monastery.lua#L232-L235
[wing-assignments]: ../.contrib/.db/shared/constants/headerIDs.lua
[wing-dm]: ../.contrib/.db/forever/dungeons%20%26%20raids/dire%20maul.lua#L4-L82
[wing-class]: ../src/Classes/NPC.lua#L379-L397
[wing-instance]: ../src/Classes/Maps.lua#L1220-L1245
[wing-maps]: https://wago.tools/db2/Map/csv?build=1.60.1.71619
[wing-activities]: https://wago.tools/db2/GroupFinderActivity/csv?build=1.60.1.71619
[wing-dm-export]: https://github.com/ATTWoWAddon/AllTheThings/blob/dcfd5cb9cbf0c2adf00bb21b8ff3bc98e13ddbca/db/Camelot/Categories/Instances.lua#L2500-L2657
[wing-sm-children]: https://github.com/ATTWoWAddon/AllTheThings/blob/dcfd5cb9cbf0c2adf00bb21b8ff3bc98e13ddbca/db/Camelot/Categories/Instances.lua#L3554-L3630
[wing-strath]: ../.contrib/.db/forever/dungeons%20%26%20raids/stratholme.lua#L4-L71
[wing-strath-export]: https://github.com/ATTWoWAddon/AllTheThings/blob/dcfd5cb9cbf0c2adf00bb21b8ff3bc98e13ddbca/db/Camelot/Categories/Instances.lua#L4085-L4197
[wing-titan]: https://wago.tools/db2/GroupFinderActivity/csv?build=3.80.2.71312
[wing-assign]: https://wago.tools/db2/UiMapAssignment/csv?build=1.60.1.71619
[wing-areas]: https://wago.tools/db2/AreaTable/csv?build=1.60.1.71619
[wing-titan-assign]: https://wago.tools/db2/UiMapAssignment/csv?build=3.80.2.71312
[gf-entry]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/LFGListInfoDocumentation.lua#L139-L148
[gf-create]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_GroupFinder_VanillaStyle/Blizzard_LFGVanilla_Listing.lua#L295-L322
[gf-lookup]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/LFGListInfoDocumentation.lua#L184-L200
[gf-fields]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/LFGListInfoDocumentation.lua#L873-L904
[gf-quest]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_GroupFinder/Mainline/LFGList.lua#L4609-L4621
[gf-target]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_ContentTracking/ContentTrackingManager.lua#L85-L99
[gf-tracked]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/ContentTrackingTypesDocumentation.lua#L97-L110
[gf-flag]: https://github.com/Ketho/vscode-wow-api/blob/d0b5b51fac4c52c493371b9b18e66ce604ea4326/Annotations/Core/Data/Wiki.lua#L1697-L1700
[gf-era-instance]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L100-L117
[gf-era-ui]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_GroupFinder_VanillaStyle/Blizzard_LFGVanilla_Listing.lua#L205-L213
[gf-era-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/1f1dec331d23927fefe3d50c3d7f6e0915cda96f/Resources/GlobalAPI.lua#L1739-L1744
[gf-tbc-instance]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L100-L117
[gf-tbc-ui]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_GroupFinder_VanillaStyle/Blizzard_LFGVanilla_Listing.lua#L205-L213
[gf-tbc-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/d6d4a8f445f198c5c73ff5f8f5002ad8f04451e4/Resources/GlobalAPI.lua#L1739-L1744
[gf-wrath-instance]: https://github.com/Gethe/wow-ui-source/blob/564ca565fd2de4d1bd4ca787d75d9f8c6d1ffcde/Interface/AddOns/Blizzard_Commentator/Blizzard_Commentator.lua#L303-L305
[gf-wrath-ui]: https://github.com/Gethe/wow-ui-source/blob/564ca565fd2de4d1bd4ca787d75d9f8c6d1ffcde/Interface/FrameXML/LFGList.lua#L3000-L3040
[gf-wrath-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/0c496c2e4461df9bbc36576178bc04274570ebc4/Resources/GlobalAPI.lua#L831-L836
[gf-titan-instance]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L100-L117
[gf-titan-ui]: https://github.com/Gethe/wow-ui-source/blob/921149ecd55f8bf93e090e93d548772b0ba1783f/Interface/AddOns/Blizzard_GroupFinder/Classic/LFGList.lua#L3087-L3127
[gf-cata-instance]: https://github.com/Gethe/wow-ui-source/blob/a1ca983a43a7aa73b5764d3245925ba40869fce3/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L83-L99
[gf-cata-ui]: https://github.com/Gethe/wow-ui-source/blob/a1ca983a43a7aa73b5764d3245925ba40869fce3/Interface/AddOns/Blizzard_GroupFinder/Classic/LFGList.lua#L3108-L3148
[gf-cata-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/4baec70de267c97a2a8e8187dda5585f75481b8b/Resources/GlobalAPI.lua#L1153-L1158
[gf-mists-instance]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L100-L117
[gf-mists-ui]: https://github.com/Gethe/wow-ui-source/blob/ed79d945e8ae1d939ff3823170436f665a317092/Interface/AddOns/Blizzard_GroupFinder/Classic/LFGList.lua#L3087-L3127
[gf-mists-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/877c67e9e0a64b5daae348a7b72b7a64bfaab90f/Resources/GlobalAPI.lua#L1830-L1835
[gf-mists-ptr-instance]: https://github.com/Gethe/wow-ui-source/blob/ea6f4ee4ce0d457c02f479787293b702c062f067/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L100-L117
[gf-mists-ptr-ui]: https://github.com/Gethe/wow-ui-source/blob/ea6f4ee4ce0d457c02f479787293b702c062f067/Interface/AddOns/Blizzard_GroupFinder/Classic/LFGList.lua#L3087-L3127
[gf-forever-instance]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L103-L120
[gf-forever-ui]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_GroupFinder_VanillaStyle/Blizzard_LFGVanilla_Listing.lua#L246-L254
[gf-forever-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/bac27281b3eefc8d1cce526c96ad63a2039d41ad/Resources/GlobalAPI.lua#L2699-L2704
[gf-forever-ptr-instance]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L103-L121
[gf-forever-ptr-ui]: https://github.com/Gethe/wow-ui-source/blob/3b81db7609867165b32032d9bc852a4ef6add27d/Interface/AddOns/Blizzard_GroupFinder_VanillaStyle/Blizzard_LFGVanilla_Listing.lua#L266-L274
[gf-forever-ptr-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/94042f9c756f2fbe88f98719a7ed367d3145fbc5/Resources/GlobalAPI.lua#L2706-L2711
[gf-retail-instance]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L103-L121
[gf-retail-ui]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_GroupFinder/Mainline/LFGList.lua#L4018-L4058
[gf-retail-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/e0ce0084f987ec53882e51491f9c37281bcad1be/Resources/GlobalAPI.lua#L2733-L2738
[gf-retail-ptr-instance]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L103-L121
[gf-retail-ptr-ui]: https://github.com/Gethe/wow-ui-source/blob/a8c7d2407d7189ef471eba5a8b6057f14c15d174/Interface/AddOns/Blizzard_GroupFinder/Mainline/LFGList.lua#L4018-L4058
[gf-retail-ptr-api]: https://github.com/Ketho/BlizzardInterfaceResources/blob/3325016ae6f07102864acf68ee12d1fb40b7540a/Resources/GlobalAPI.lua#L2773-L2778
[gf-era-package]: https://github.com/Gethe/wow-ui-source/blob/7ad9be457306c17e91c6a4dac64a4c118342c41d/Interface/AddOns/Blizzard_GroupFinder/Blizzard_GroupFinder_Vanilla.toc#L1-L14
[gf-tbc-package]: https://github.com/Gethe/wow-ui-source/blob/2e34082919ba93651ecc0ff0e485c4b51b924307/Interface/AddOns/Blizzard_GroupFinder/Blizzard_GroupFinder_TBC.toc#L1-L16
[gf-forever-package]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_GroupFinder/Blizzard_GroupFinder.toc#L5-L36
[gf-vanilla]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_GroupFinder_VanillaStyle/Blizzard_GroupFinder_VanillaStyle.toc#L1-L24
[gf-cata-early]: https://github.com/Gethe/wow-ui-source/blob/1dd6c2eabedc28f0aec08516b7816bb9e1010017/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L83-L99
[gf-slot]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_LFGUtil/Mainline/LFGUtil.lua#L24-L33
[gf-rdf]: https://worldofwarcraft.blizzard.com/en-us/news/23985152/this-week-in-wow-september-18-2023
[gf-titan-rdf]: https://wow.blizzard.cn/news/trr/20251224/43039_1278225.html
[gf-party]: https://github.com/Gethe/wow-ui-source/blob/1b7e7107d1f403ecbffa334516e711861f8eb15e/Interface/AddOns/Blizzard_LFGUtil/Shared/LFGUtilShared.lua#L31-L79
[gf-forever-dungeon]: https://wago.tools/db2/LFGDungeons/csv?build=1.60.1.71619
[gf-retail-activity]: https://wago.tools/db2/GroupFinderActivity/csv?build=12.1.7.71586
[gf-retail-dungeon]: https://wago.tools/db2/LFGDungeons/csv?build=12.1.7.71586
[gf-mists-dungeon]: https://wago.tools/db2/LFGDungeons/csv?build=5.5.4.71317
[room-ptr-map]: https://wago.tools/db2/Map/csv?build=1.60.2.71567
[room-ptr-area]: https://wago.tools/db2/AreaTable/csv?build=1.60.2.71567
[room-alias]: ../.contrib/.db/forever/dungeons%20%26%20raids/dire%20maul.lua#L127-L132
[room-ptr-assign]: https://wago.tools/db2/UiMapAssignment/csv?build=1.60.2.71567
[room-poi]: https://wago.tools/db2/AreaPOI/csv?build=1.60.1.71619
[room-ptr-poi]: https://wago.tools/db2/AreaPOI/csv?build=1.60.2.71567
[room-overlay]: https://wago.tools/db2/WorldMapOverlay/csv?build=1.60.1.71619
[room-ptr-overlay]: https://wago.tools/db2/WorldMapOverlay/csv?build=1.60.2.71567
[room-trigger]: https://wago.tools/db2/AreaTrigger/csv?build=1.60.1.71619
[room-ptr-trigger]: https://wago.tools/db2/AreaTrigger/csv?build=1.60.2.71567
[room-member]: https://wago.tools/db2/UiMapGroupMember/csv?build=5.5.4.71317
[room-mists-wmo]: https://wago.tools/db2/WMOAreaTable/csv?build=5.5.4.71317
[room-wmo]: https://wago.tools/db2/WMOAreaTable/csv?build=1.60.1.71619
[room-ptr-wmo]: https://wago.tools/db2/WMOAreaTable/csv?build=1.60.2.71567
[room-graveyard]: https://wago.tools/db2/UiMapAssignment?build=5.5.4.71317&filter%5BID%5D=41615
[room-honor]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=21385
[room-maul]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=33706
[room-maul-out]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=34050
[room-a]: https://wago.tools/db2/UiMapAssignment?build=5.5.4.71317&filter%5BID%5D=41805
[room-b]: https://wago.tools/db2/UiMapAssignment?build=5.5.4.71317&filter%5BID%5D=41838
[room-empty]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=32388
[room-main]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=32316
[room-service]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=32323
[room-main-alt]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=32415
[room-service-alt]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=32422
[room-live-name]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=32380&locale=zhTW
[room-ptr-name]: https://wago.tools/db2/WMOAreaTable?build=1.60.2.71567&filter%5BID%5D=32380&locale=zhTW
[room-library]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=21426&locale=zhTW
[room-throne]: https://wago.tools/db2/WMOAreaTable?build=1.60.1.71619&filter%5BID%5D=32466&locale=zhTW
[room-zone]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/ZoneScriptDocumentation.lua#L10-L59
[room-empty-zone]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_FrameXML/Mainline/ZoneText.lua#L71-L105
[room-mini]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_Minimap/Mainline/Minimap.lua#L169-L173
[room-miniwiki]: https://warcraft.wiki.gg/wiki/API%3AGetMinimapZoneText
[room-map-api]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapDocumentation.lua#L34-L63
[room-hybrid]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_Minimap/Mainline/Minimap.lua#L235-L242
[room-explore]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapExplorationDocumentation.lua#L11-L25
[room-unit]: https://warcraft.wiki.gg/wiki/API%3AUnitPosition
[room-position]: https://warcraft.wiki.gg/wiki/API%3AC_Map.GetPlayerMapPosition
[room-event]: https://github.com/Gethe/wow-ui-source/blob/2b3f09328bec9bc7ccc08aa3a15090d0307d86ac/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapDocumentation.lua#L618-L633
[room-listen]: ../src/Classes/Maps.lua#L257-L266
