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
areas to find a wild battle pet level. It uses the UiMap record's
`ContentTuningID` to look up level tuning. [Classic UI maps][uimap-csv] ·
[Classic areas][area-csv] · [Parser map export][map-export]

## Instance identity, names, and lockouts

The first argument to `inst(...)` is ATT's `instanceID`. It usually identifies
a `JournalInstance` entry. ATT also assigns keys to instances with no journal
entry, including Season of Discovery content. The Parser's flavour-specific
InstanceDB maps those keys to `Map.ID` and supplies `savedInstanceID`. For
example, SoD explicitly maps Scarlet Enclave's ATT key 2856 to physical map
2856. Its area is 16236. [SoD instance mappings][sod-inst] ·
[Scarlet Enclave area record][scarlet-area]

The number **230** illustrates why the field matters. Physical map 230 is
**Blackrock Depths** (ATT instance 228). ATT instance 230 is **Dire Maul**
(physical map 429). ATT's UiMap constant 230 identifies **Uldaman**. Some
journal entries also share a physical map. The three Dire Maul wing entries
230, 1276, and 1277 all map to 429. [Instance mappings][sod-ids] ·
[Dire Maul wings][wing-ids] · [ATT map constants][map-constants]

On Classic Era and Season of Discovery, an instance with a positive
`savedInstanceID` can obtain its localized title from
`GetRealZoneText(savedInstanceID)`. ATT caches a nonempty result by physical
map ID. If the client has no usable name, an ordinary instance falls back to
its ATT map name. An instance with a custom header can use the localized
header name. This also handles Nightmare Grove, which is stored as a custom
header carrying an `instanceID` and retains its localized description.
[PR #1881][pr] · [Name lookup][native-name] · [Instance class][instance-class] ·
[Custom header class][header-class] · [Blizzard API][zone-api]

For the current instance, `GetInstanceInfo()` returns the game instance ID
in position eight. When ATT needs a fallback for the current map, it first
tries an exact instance name. On Era and SoD it can also use the reported ID
if the matching `savedInstanceID` entries identify one distinct ATT map. For
lockouts, ATT reads the fourteenth result of `GetSavedInstanceInfo()` and
stores saves under `Lockouts[savedInstanceID][difficulty]`. It stores the
second result separately as the ID of that particular save.
[Instance detection][detect] · [Lockout storage][locks] · [Blizzard instance API][instance-api]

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

[map-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/Map.dbd#L1-L23
[ui-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/UiMap.dbd#L1-L16
[area-schema]: https://github.com/wowdev/WoWDBDefs/blob/8308f39154b540e71e7e6e896be1ae28261f4e8c/definitions/AreaTable.dbd#L1-L14
[assign-schema]: ../.contrib/src/Parser/DB/Types/UiMapAssignment.cs#L9
[assign-csv]: ../.contrib/.db/standard/.config/.wago/01%20-%20Classic/UiMapAssignment.1.15.9.70576.csv#L20
[uimap-csv]: ../.contrib/.db/standard/.config/.wago/01%20-%20Classic/UiMap.1.15.9.70576.csv#L21
[area-csv]: ../.contrib/.db/standard/.config/.wago/01%20-%20Classic/AreaTable.1.15.9.70576.csv#L10
[map-export]: ../.contrib/src/Parser/Export/Object%20Data/MapData.cs#L81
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
[remap]: ../src/Cache.lua#L523
[explore-class]: ../src/Classes/Maps.lua#L386
[explore-player]: ../src/Classes/Maps.lua#L759
[explore-api]: https://github.com/Gethe/wow-ui-source/blob/4192ac60067fc55566182291bc67c85dd9b6794d/Interface/AddOns/Blizzard_APIDocumentationGenerated/MapExplorationDocumentation.lua#L11-L23
