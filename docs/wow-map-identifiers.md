# WoW map identifiers in ATT

`Map.ID`, `UiMap.ID`, and `AreaTable.ID` belong to separate namespaces. A
physical map can contain many named areas and appear in several map views.
In ATT, the field `mapID` normally identifies the **UI map**. For an instance
record, `savedInstanceID` identifies the **physical map**.

| Blizzard table | What one row identifies | Where ATT uses it |
| --- | --- | --- |
| [`Map`][map-schema] | A physical game map, such as a continent or an instance | Native instance names, instance detection, character lockouts |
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
`GetInstanceInfo` and its own map index. [Game map lookup][game-map-journal] ·
[Entrance lookup][entrances] · [Entrance fields][entrance-fields]

On Classic Era and Season of Discovery, an instance with a positive
`savedInstanceID` can obtain its localized title from
`GetRealZoneText(savedInstanceID)`. ATT caches a nonempty result by physical
map ID. If the client has no usable name, an ordinary instance falls back to
its ATT map name. An instance with a custom header can use the localized
header name. This also handles Nightmare Grove, which is stored as a custom
header carrying an `instanceID` and retains its localized description.
[PR #1881][pr] · [Name lookup][native-name] · [Instance class][instance-class] ·
[Custom header class][header-class] · [Blizzard API][zone-api]

For the current instance, `GetInstanceInfo()` returns the difficulty in
position three and the game instance ID in position eight. When ATT needs
a fallback for the current map, it first tries an exact instance name. On
Era and SoD it can also use the reported ID if the matching `savedInstanceID`
entries identify one distinct ATT map. For lockouts, ATT uses the fourteenth
and fourth results of `GetSavedInstanceInfo()`
to index `Lockouts[savedInstanceID][difficulty]`. It stores the second result
as the ID of that particular save. After a `BOSS_KILL`, ATT requests an update
when loot closes. It records boss names and kill flags returned by
`GetSavedInstanceEncounterInfo` in encounter order.
[Instance detection][detect] · [Lockout storage][locks] · [Kill and loot events][boss-kill] ·
[Blizzard instance API][instance-api]

### Encounters, creatures, and loot

A `JournalEncounter` row describes a boss encounter in the guide.
`JournalInstanceID` identifies its guide entry for the dungeon or raid,
`DungeonEncounterID` links to the game encounter, and `UiMapID` can identify
the map view. The `DungeonEncounter` row in turn carries `MapID` and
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

Under this proposal, `DungeonEncounter.ID` would identify the fight,
`Map.ID` its physical location, and `JournalEncounter.ID` an optional
guide entry. Existing `e(713)` records and `journal:1` links would keep
their journal-ID meaning. On clients without a working Dungeon Journal,
ATT could still show the fight, its NPC or object, and its loot using
`dungeonEncounterID`. Opening the guide would require a usable journal link.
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
sense. The Parser groups coordinates by that ID. At runtime ATT indexes
`mapID`, `maps`, and map keys from `coords` for location searches. It passes
the UI map ID to `C_Map.GetMapInfo` and uses it to construct a
`UiMapPoint` for a waypoint. [Coordinate export][coords] · [Map cache][map-cache] ·
[Waypoints][waypoints]

`app.RealMapID` holds the result of `C_Map.GetBestMapForUnit("player")`, which
can be nil. `app.CurrentMapID` holds the location ATT resolved for the Mini
List and Local List. It can be a UiMap ID or a negative ID assigned by ATT.
Here **0** means ATT could not resolve the location. The Mini List looks up the resulting number
in ATT's `mapID` index to find its content. [Map resolution][resolve] ·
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
the reported zone, subzone, or instance name. A match selects the group's ATT
map ID. `zoneTextNames` supplies additional string aliases. Nightmare Grove's
header can register both the native instance name and its translated header
name for its entrances. [Area and name registration][remap] ·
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
[assign-schema]: ../.contrib/src/Parser/DB/Types/UiMapAssignment.cs#L9
[assign-csv]: ../.contrib/.db/standard/.config/.wago/01%20-%20Classic/UiMapAssignment.1.15.9.70576.csv#L20
[uimap-csv]: ../.contrib/.db/standard/.config/.wago/01%20-%20Classic/UiMap.1.15.9.70576.csv#L21
[area-csv]: ../.contrib/.db/standard/.config/.wago/01%20-%20Classic/AreaTable.1.15.9.70576.csv#L10
[map-export]: ../.contrib/src/Parser/Export/Object%20Data/MapData.cs#L81
[tuning-export]: ../.contrib/src/Parser/Export/Object%20Data/MapData.cs#L99
[journal-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalInstance.dbd#L1-L10
[journal-lookup]: ../src/Classes/Maps.lua#L1176
[sod-inst]: ../.contrib/.db/season%20of%20discovery/00%20-%20DB/InstanceDB.lua#L12
[sod-ids]: ../.contrib/.db/season%20of%20discovery/00%20-%20DB/InstanceDB.lua#L47
[wing-ids]: ../.contrib/.db/season%20of%20discovery/00%20-%20DB/InstanceDB.lua#L213
[scarlet-area]: ../.contrib/.db/standard/.config/.wago/01%20-%20Classic/AreaTable.1.15.9.70576.csv#L1202
[map-constants]: ../.contrib/.db/shared/lib/Constants/Maps.lua#L177
[pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/1881
[native-name]: ../src/Cache.lua#L466
[instance-class]: ../src/Classes/Maps.lua#L1194
[header-class]: ../src/Classes/NPC.lua#L218
[zone-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/ZoneScriptDocumentation.lua#L28-L39
[detect]: ../src/Classes/Maps.lua#L52
[locks]: ../src/Classes/Maps.lua#L1272
[instance-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/InstanceDocumentation.lua#L100-L116
[coords]: ../.contrib/src/Parser/FieldTypes/Coords.cs#L181
[map-cache]: ../src/Cache.lua#L398
[waypoints]: ../src/UI/Waypoints.lua#L55
[resolve]: ../src/Classes/Maps.lua#L91
[mini]: ../src/UI/Windows/Mini%20List.lua#L118
[local-list]: ../src/UI/Windows/Local%20List.lua#L105
[map-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapDocumentation.lua#L25-L37
[art-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMapArt.dbd#L1-L5
[art-association]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMapXMapArt.dbd#L1-L5
[art-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapDocumentation.lua#L91-L103
[silithus-art]: ../.contrib/.db/standard/02%20-%20Outdoor%20Zones/01%20Kalimdor/Silithus%20%28The%20Wound%29.lua#L17
[art-registration]: ../src/Cache.lua#L506
[art-match]: ../src/Classes/Maps.lua#L102
[remap]: ../src/Cache.lua#L523
[explore-class]: ../src/Classes/Maps.lua#L386
[explore-player]: ../src/Classes/Maps.lua#L759
[explore-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapExplorationDocumentation.lua#L11-L23
[overlay-csv]: ../.contrib/.db/standard/.config/.wago/01%20-%20Classic/WorldMapOverlay.1.15.9.70576.csv#L1
[overlay-link]: ../.contrib/src/Parser/Framework/Framework.Processing.cs#L2966
[overlay-export]: ../.contrib/src/Parser/Framework/Framework.cs#L3458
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
[garalon-mists]: ../.contrib/.db/standard/.config/.wago/05%20-%20Mists%20of%20Pandaria/Criteria.5.5.4.71089.csv#L9224
[garalon-tww]: ../.contrib/.db/standard/.config/.wago/11%20-%20The%20War%20Within/Criteria.11.2.7.65299.csv#L8925
[garalon-conversion]: https://github.com/6dreams/reminder-reborn/blob/62ff45999517557d2120b06dcd4656f6d0583420/EncounterJournalParser.lua#L66
[difficulty-groups]: ../.contrib/.db/shared/constants/difficultyIDs.lua#L68
[difficulty-class]: ../src/Classes/Difficulty.lua#L101
[difficulty-lock]: ../src/Classes/Difficulty.lua#L132
[boss-kill]: ../src/Classes/Maps.lua#L1353
[lfg-headers]: ../src/Classes/Header.lua#L48
[lfg-rewards]: ../src/UI/Windows/World%20Quests.lua#L498
[lfg-list]: ../src/UI/Windows/Raid%20Assistant.lua#L730
[challenge-active]: ../src/Modules/Tooltip.lua#L1085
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
[encounter-shortcut]: ../.contrib/.db/shared/functions/Shortcuts.lua#L2116
[journal-link]: ../src/Modules/Search.lua#L73
[wago-input]: ../.contrib/src/Parser/DB/WagoData.cs#L160
[wago-row]: ../.contrib/src/Parser/DB/WagoData.cs#L1225
[journal-old-layout]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/JournalEncounter.dbd#L17-L35
[garalon-journal-row]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/journalencounter.csv#L391
[garalon-battle-row]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/dungeonencounter.csv#L427
[garalon-loot-rows]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/journalencounteritem.csv#L3241-L3246
[garalon-loot-difficulties]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/journalitemxdifficulty.csv#L6003-L6009
[madness-journal-rows]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/journalencounter.csv#L61-L64
[madness-battle-row]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/dungeonencounter.csv#L221
[madness-instance-row]: https://github.com/maxdekrieger/wow-csv-from-db2s/blob/472d3a30957eb702a319a73e489407489d5aa429/versions/10.1.7.51187/csv/journalinstance.csv#L17
[zg-maps]: ../.contrib/.db/standard/00%20-%20DB/InstanceDB.lua#L35
[madness-dungeon-loot]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/04%20-%20Cataclysm/2%20-%20Dungeons/Zul%27Gurub.lua#L771
[madness-raid-loot]: ../.contrib/.db/standard/01%20-%20Dungeons%20Raids/01%20-%20Classic/1.7%20Zul%27Gurub.lua#L1216
