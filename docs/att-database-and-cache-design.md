# ATT database and cache design for UI maps

[PR #1881](https://github.com/ATTWoWAddon/AllTheThings/pull/1881) changes the
singular ATT field for a map view from `mapID` to `UiMapID`. The number stays
the same. This guide follows that ID from the source database through
the [location index][location] to open windows, saved shortcuts,
[saved tool data](#saved-tool-data) and restored waypoints.
The [remaining exceptions](#remaining-exceptions) explain where lookups can fail.
The [storage rules](#proposed-storage-and-invalidation-rules) and
[rollout plan](#proposed-rollout) describe proposed changes.

See [WoW map identifiers](wow-map-identifiers.md) for DB2 joins, client
availability, lockouts and the separate instance and encounter proposals.

## Which ID belongs where?

| Example | Meaning today | Storage and lookup rule |
| --- | --- | --- |
| `UiMapID = 429` | A UI view of Temple of the Jade Serpent | Use `m(429)` for the map node and `app.SearchForField("UiMapID", 429)` for content associated with the view. |
| `savedInstanceID = 429` | Physical map of Dire Maul | Keep the character's lockouts under the physical ID and difficulty. The save's own `id` is a separate value. |
| `inst(230)` | Dire Maul's ATT instance key | Use the journal ID where available. Physical map 230 is Blackrock Depths. |
| `e(713)` | Garalon's ATT journal encounter key | Battle 1463 is a separate `DungeonEncounter` record. Keep each difficulty and boss variant under the appropriate source. |
| `explorationID` | An area used for exploration | Keep progress keyed by area. The harvest table can contain UI views beneath each area. |
| `app.RealMapID` | Player view reported by `C_Map.GetBestMapForUnit` | Can be absent. Use the real view for player coordinates. |
| `app.CurrentMapID` | ATT's resolved list location | Can be a UI view, an internal key or 0 for unknown. Physical `Map.ID` 0 is a valid continent. |

[Instance and lockout fields][locks] · [Exploration positions][harvest] ·
[Player location][player] · [Map comparisons](wow-map-identifiers.md#proposed-physical-map-keys)

## From source to a running client

1. **Authoring.** Use `UiMapID` for the primary view. `map(id)` and `m(id)`
   both construct it. Preserve `maps` as an ordered list of associated views,
   `maps_disp` as display information, and `_maps` as Parser attachment targets.
   A coordinate keeps its own view. An outdoor entrance can belong to a
   different view than the instance floor. Before Wrath, `inst` can move
   the first listed view into a missing primary field on a group with children.
   [Constructors][constructors] · [Attachments][attachments]
2. **Parser.** The [assignment schema][assignment] separates `MapID`,
   `UiMapID` and `AreaID`. The [Parser cache][wago-cache] groups all matching
   rows by positive UI ID. Keep all associations in the selected build.
   [Location validation][validation] can drop redundant `maps` entries covered
   by coordinates, except on instances. The [coordinate encoder][pack]
   packs `{51.84, 48.53, 2393}` as `23930518404853`. Values that cannot be
   packed losslessly retain their coordinate form. [Lua reader][unpack]
3. **Generated database.** Export `m(id, ...)`, explicit `UiMapID` fields and
   symbolic operands such as [`{"select","UiMapID",630}`][symbol] together.
   Regenerate `db/` from the source and [Parser][export] for each target.
   Ship the matching runtime and generated files together. A renamed Lua
   class cannot repair an old symbolic query embedded in a generated file.
4. **Login.** On [`OnSavedVariablesAvailable`][login], ATT runs pending
   one-time fixes and [Prime reads the account shortcuts][prime-load].
   ATT [nests categories and assigns parents][root] before indexing groups,
   sometimes over multiple frames. On `OnDataCached`, [Prime][prime] adds the
   shortcut header to the assembled tree. Treat misses during indexing as
   provisional.

### Generated output audit

The [database at `c817b520`][outputs] contained 314 Lua files in ten output
directories, including `.ptr` and `.beta`. Scanning the generated Lua found
659 explicit numeric `UiMapID` assignments and 471 quoted `UiMapID` operands
(450 `select` and 21 `where`). There were no numeric `mapID` assignments,
`.mapID` accesses or quoted `"mapID"` keys. Counts include repeated exports
across targets and exclude `m(...)` constructors.

The 15 remaining standalone `mapID` tokens occur in the `ForLockpicking`
tooltip in five `ReferenceDB.lua` files (Vanilla, VanillaSOD, TBC, Wrath and
Camelot). An eligible chest on view 429 changed an isolated Lua environment's
global `mapID` to 429. The callback omits `local`. The serialized fields
are already converted.

**Proposed fix.** Declare `uiMapID` as a local in the [standard][lock-std],
[Season of Discovery][lock-sod] and [Forever][lock-forever] source templates,
then regenerate the affected targets.

## What ATT keeps in memory

| Owner | Key and contents | Lifetime or invalidation today |
| --- | --- | --- |
| [Field index][field] | Active cache → field → ID → matching groups. Single hits can be held separately until a list is needed. | Built from the tree. Exposing a whole field materializes its lists. |
| [Location index][location] | `UiMapID`, associated `maps`, eligible coordinates and ATT list keys share one index. `flightPathsByUiMapID` follows active map groups. | Built during traversal. An ancestor that already covers a view suppresses redundant descendant entries for that view. |
| [Journal metadata][journal-cache] | `instanceID` → name, icon, lore and link from `EJ_GetInstanceInfo` on supported clients. | Loaded on demand and shared across groups with the same journal key. |
| [Search and tooltip results][search-results] | Copies of results for a [query key][search-key]. Merchant and modifier state affect the key. | Completed results survive until a wipe. Refresh, difficulty and collection changes advance the search generation and clear tooltip results. |
| [Mini List][mini] | `CachedMapData[view]` holds a built list. Floors can [share the list][share] unless another view has additional root groups. | Settings refresh clears the table. [Cleanup][expiry] releases inactive lists after five minutes, keeping the visible one. |
| [Local List][local] | `CachedLocalMapData[view]` stores a filtered tree or `false`. It scans the database separately. | Held by the window module. A search cache wipe does not clear this table. |
| [Waypoint plotting][plot] | UI view → `floor(x × 10)` → `floor(y × 10)` → group key and ID. | A [new selection][plot-request] clears the coordinates and invalidates unfinished searches for the old request. |
| [TomTom completion][completion] | `resolvedSources` records successful source reads. `ThingsByPaths` holds complete lists of groups. Each uses the full saved string, including any version prefix. | Lives with the waypoint integration. Failed lookups are retried on later checks. TomTom owns the saved strings. |

`app.SearchForField` [creates an empty list on a miss][lookup]. For a probe,
use [`app.GetRawField`][raw] and check `hits and #hits > 0`. A pre-existing
empty list is truthy in Lua. Never infer a supported field from a cache entry.

Use `/att UiMapID:337` to open the Mini List. The [deprecated command][commands]
`/att mapID:337` still works. ATT prints the replacement only on the first
use of the old command with a numeric ID after each UI load.
[Search links][aliases] accept `map`, `mapID`, `uimap` and `UiMapID` without
a warning. Raw field lookups require the exact key `UiMapID`. ATT has no
physical `mapID` index yet.

The location index skips coordinate-only associations for instance, map,
objective and difficulty groups. Headers inherit this rule from their parent.
`maps_disp` supplies no index entries. Local List instead checks coordinates
only when a group lacks `UiMapID` and also checks `maps`. The two windows
can legitimately show different groups for the same view.

## Saved data and external paths

[SavedVariables][toc] outlive the Lua tables above. On the first login
after the field rename, [`UpgradeUiMapData`][paths] converts ATT shortcuts,
popouts and [saved tool data](#saved-tool-data) together. The [runner][once]
sets `ATTAccountWideData.OneTimeFixes.UpgradeUiMapData` before calling the
fix. Later logins skip that fix. Shortcut restores, manual Debugger imports
and TomTom reads can still bring in older data.

| Owner | Current behavior |
| --- | --- |
| `ATTAccountWideData.Shortcuts` | [New shortcuts][toggle] store `pathVersion = 2` alongside the plain path. The [upgrade][shortcut-format] renames the map key and complete map segments in unversioned records, preserving IDs, rank and merge suffixes. |
| `AllTheThingsSavedVariables.Windows` and `AllTheThingsProfiles.Profiles[*].Windows` | The fix moves global popout paths and `relativeTo` anchors. It [renames profile layout entries][layouts] even for closed popouts. |
| [Local List settings][local-save] | Prefer the current location, then `settings.UiMapID`, then the old `settings.mapID`. Saving clears the old field. Lua treats 0 as truthy. |
| [Tooltip preference][setting] and Blizzard API records | The existing `mapID` setting controls visibility. A client's `mapInfo.mapID` is an API field. Preserve both spellings. |
| `ATTCharacterData[guid].Lockouts` | Keep `[savedInstanceID][difficulty]` and the save ID in `.id`. |
| `AllTheThingsHarvestItems.ExplorationAreaPositionDB` | Keep `[areaID][UiMapID]` and the coordinate pairs for each view. |
| [TomTom][tomtom-write] | When present, `sourcePath` and `thingPaths` each get one `ATTv2:` prefix for the entire semicolon-separated string. ATT-owned paths stay unprefixed. |

### Restoring shortcuts

In the [backup tests][backup-test], `ROOT>headerID1>mapID12>mapID83`
becomes `ROOT>headerID1>UiMapID12>UiMapID83` even when the account marker
is already set. [Prime][rebuild] checks each record when rebuilding the list
and [when toggling a shortcut][toggle]. It marks unversioned records as
version 2 after conversion. Version 2 keeps map hashes literal. Unknown
versions stay saved and hidden.

The [Main List root][shortcut-root] has `key = "ROOT"` but no value
for `root.ROOT`, so [`CreateHash`][shortcut-hash] produces `ROOTNOKEY`.
When the [shared lookup][exact] confirms the remaining segments under
that root, Prime uses the same path a new shortcut would save.
[Both spellings][shortcut-roots] then identify one shortcut. Ctrl + right-click
on the original row or the shortcut removes all readable copies of that path,
including duplicates added since login. Hidden lists keep their own roots.

The [ID lookup][restore] can recover a key-only shortcut or find a source
in a hidden list. To repair a missing path, Prime requires a single Main
List source and checks that no other saved path claims it.

The same quest can appear in two places. The [regression test][partial-shortcuts]
saves both paths to quest 97266, then removes the Winterspring entry.

- `ROOT>headerID1>UiMapID12>UiMapID83>questID97266`
- `ROOT>headerID1>questID97266`

The second path still resolves. Using it to repair the first would erase
the player's choice. Prime keeps both paths and displays only the second
shortcut. When Winterspring returns, both appear in their original order.

If the player removes the second shortcut while the first is missing,
the ID alone would point straight back to the removed location. Prime
marks the unresolved entry with `requireExactPath = true` when the paths
conflict. That flag survives a reload and clears when the original path
resolves. Two paths that compete for the same fallback also keep their
original locations.

The [Winterspring test][hidden-shortcuts] uses `HIDDEN` as a sample root.
When the Main List lacks Winterspring, its shortcut can temporarily display
the group at `HIDDEN>UiMapID83`. Adding that path from a popout gives the
hidden group its own shortcut. Prime checks the source of the existing
copy and shows the hidden group once, keeping both paths. A full match
in a hidden list also clears `requireExactPath`. Both shortcuts appear
when the Main List source returns.

When the player removes a shortcut that temporarily shows a hidden
row, Prime checks the root of the saved path. It removes the Main List
path and preserves any separate backup of the hidden row.

If the Main List lacks Winterspring and [two hidden rows][shortcut-toggle]
share ID 83, Ctrl + right-click on the original row toggles its own path.
For example, clicking `HIDDEN>headerID5>UiMapID83` leaves
`HIDDEN>UiMapID83` alone, regardless of search order. A detached popout
with only the ID cannot distinguish the two rows, so the list stays unchanged.

Prime saves `keepHiddenPath = true` when the player adds a hidden source.
An older save can contain both Main and hidden paths without that marker.
The first removal of the Main List shortcut confirms the separate hidden choice.
In the [late restore test][late-shortcuts], a backup adds
`HIDDEN>mapID83` after login. The player removes Main before the list
refreshes. Prime sets `verifyHiddenPath` before looking up a replacement.
Only an exact match for `HIDDEN>UiMapID83` can replace that flag with
`keepHiddenPath`. If the source is missing, the shortcut waits for it
and keeps its place in the list.

The [upgrade][shortcut-format] converts the keys in a shortcut's
`removedPaths` set alongside its saved path. When compatible backups
identify the same shortcut, Prime keeps the removed locations from both.
In the [migration tests][removed-paths], an old key starting with `ROOT`
excludes the matching Main List path under `ROOTNOKEY`. A hidden source
with the same tail remains eligible as a temporary substitute. Once
`requireExactPath` clears, a unique, unclaimed Main List location outside
the set can still replace a missing path.

The [repeat removal tests][repeat-removal] start with two shortcuts to
the same quest, A and B. B already lists A in `removedPaths`. If the
player adds A back and removes it again, Prime checks B's history before
recording the removal. Excluding A a second time adds no restriction to B.

The same rule applies to an [older hidden shortcut][hidden-removal] saved
without `keepHiddenPath` or `verifyHiddenPath`. Whether B is missing
at the click or disappears on a later login, it can temporarily display
another hidden source without rewriting its path. It can also move to a
unique, unclaimed Main List location outside its removal history. Existing
path restrictions and conflicting claims from other shortcuts still apply.

If a backup contains only the key and ID, Prime restores the path of a
unique Main List source. With no Main List source, a single hidden match
also works. If [several candidates remain][shortcut-ambiguous], Prime
keeps the record without a path until it can identify one source. This
prevents a change in search order from discarding a shortcut.

Suppose the two paths to quest 97266 also have a third backup with just
the key and ID. When the player removes either shortcut, Prime records
its path in `excludedPaths` on the unresolved backup. Removing both leaves
the backup pending, even if only one of the removed sources loads next
time. A different unique source can still restore the backup and clear the
exclusions.

### Restoring incomplete backups

Two records can identify the same shortcut even if neither has both
lookup fields. In the [split backup test][split-shortcuts], the first
record supplies the key and the second supplies the ID.

- `{ path = "HIDDEN>mapID83", key = "mapID" }`
- `{ path = "HIDDEN>UiMapID83", id = 83, pathVersion = 2 }`

After conversion, both paths read `HIDDEN>UiMapID83`. If the player
immediately removes the Main List shortcut, Prime combines the fields
before checking which other locations share that ID. The hidden shortcut
keeps its own path, even when its source is missing. The same check
protects a second Main List location that has yet to load. The first
record keeps its position and settings, and the header keeps its
collapsed state.

In a [mixed backup][shortcut-fragments], a record with only a key and
ID can join a saved path once a unique source confirms the match.
Prime excludes the removed path before attempting this lookup.

### Restoring TomTom waypoints

The [reader][reader] upgrades each unversioned path in memory. It reads
version 2 hashes literally, so `ATTv2:ROOT>mapID429` cannot match
`UiMapID429`. It checks the root before searching the tree and can rebuild
standalone or detached groups using a registered constructor.

On restore, [ATT][add-pin] needs every member of `sourcePath` for the tooltip.
If any source is missing or either field has an unknown version, ATT passes
the original options and arguments to TomTom unchanged. A complete source
can still supply the tooltip while `thingPaths` awaits a completion check.

[Automatic removal][completion] requires both lists to resolve completely
and every Thing in `thingPaths` to be done. In the [waypoint tests][pins-test],
the first quest in `ROOT>mapID429>questID1;mapID429>questID2` is done, but
the second path lacks its root. ATT keeps the pin. Only successful lookups
are cached, so later checks can retry either list as data becomes available,
including when TomTom adds the same paths again.

### Saved tool data

The [tool conversions][tools] run during `OnSavedVariablesAvailable`,
before the windows read their settings or clone saved groups. Closed
tools receive the same upgrade.

| Saved location | Conversion |
| --- | --- |
| [`Windows.List.DataType`][list] | Change the exact string `"mapID"` to `"UiMapID"`. Keep the range and list options. |
| [`Windows["Item Filter"].SearchSetup.field`][filter] | Apply the same exact match. Preserve the search value, criteria and other options. |
| [`AllTheThingsDebugData`][debug-save] | Move integer `mapID` values on map groups to `UiMapID` before cloning. Update an explicit `key = "mapID"` when the ID moves. |

Both window settings live under `AllTheThingsSavedVariables.Windows`.
[Debugger][debugger] removes runtime keys when saving, so the fix recognizes
a map even without `key`. It follows only the history array and each group's
`g` children. It skips explicit non-map keys, records with `mapType` or
`parentMapID`, and nested metadata. Matching old and new IDs collapse to
`UiMapID`. If they disagree, the fix preserves both values.

[Manual Debugger imports][import] use the [same conversion][debug-conversion]
on a single pasted group or a wrapper containing several groups. It runs
before cloning selects the live classes and before the groups enter saved
history, even after the account fix has run.

The [Lua 5.1 regression test][tools-test] upgrades a saved shortcut, a popout
and all three tools in one login. It loads and saves both tool settings,
restores nested maps and a quest, and checks that the next login skips the
conversion. Zero and negative IDs keep their original numbers.

## Remaining exceptions

The observations below come from local Lua 5.1 fixtures and the checked-in
exports. The tests isolate specific inputs. In-game frequency is unknown.
The cache and location issues below can occur independently of the rename.

### Saved data that can bypass the upgrade

| Observed behavior | Proposed change |
| --- | --- |
| [Direct Item Filter input][filter-command] still takes literal field names. After the fix runs, entering `mapID=429` again can save the old spelling. Use `UiMapID=429`. | Resolve documented UI aliases at the input boundary. Preserve other field names. |
| Popout layouts, saved tool settings and raw Debugger history still rely on the [account fix][paths]. Replacing just those saved tables from an old backup after the marker is set bypasses the fix. | Give those records a format version before reusing `mapID`. Check the format when restoring a backup. |

### Cache and waypoint behavior

| Observed behavior | Proposed change |
| --- | --- |
| At `GetTime() = 90` with no merchant or modifier, a [short lookup][search-key] for `UiMapID:42` appends bucket `9`, producing the ordinary key `UiMapID:429`. The search method is also absent from the key. | Separate the query kind, resolved field, ID, merchant, modifier and freshness bucket. Distinguish a link from a direct field lookup when their semantics differ. |
| On a [Local List miss][local], the diagnostic parent walk reuses the request variable. For view 429 with parent 0 and no map info for 0, it cached `false` under 0. Requesting 429 again reran the search. | Keep a separate parent cursor. Cache misses only against the requested view once the tree is ready. Expire them when the tree changes. |
| Before serialization, two occurrences of the same quest under different headers at `(10, 20)` and `(10.09, 20)` on view 429 shared a [plotting slot][plot]. Only one path reached `thingPaths`. Different quest IDs kept both paths, and a different coordinate view produced two pins. | Where completion depends on the occurrence, keep distinct full paths within a shared pin. |

### Location selection and internal keys

- [Remapping][remap] allocates negative keys starting at −2. Adding an earlier
  registration changed the same list from −2 to −3. Both [Mini List][mini-save]
  and Local List can save a negative key. Local List can read it back when the
  current view is nil. Save a stable client view where available and recompute
  the remap. Guard [client map calls][current] against internal keys. Positive
  values can also be synthetic, as in [Forever's 9974](wow-map-identifiers.md#att-map-fields-and-compatibility).
- [Continent lookup][continent] tests `not remap.compiledList`. Reading a missing
  flag from the auto-creating table can yield a truthy table. Removing the
  explicit `false` in the [fixture][continent-test] kept view 13 instead of
  selecting child 37. Read the flag without creating a value or initialize it
  when registering the continent.
- An [instance][instance-view] can derive `UiMapID` from `maps[1]`, while the
  [tooltip helper][tooltip] can fall through to the last listed map when the
  current view does not match. Keep display selection separate from physical
  instance identification.

#### What happens without a live view or a matching name?

The [instance fallback][fallback] searches `instanceID` with the physical ID
from `GetInstanceInfo`. To isolate that branch, load the generated `inst(...)`
rows into the Lua 5.1 [map fixture][map-test], preserve order within each
instance key and supply a nonempty name that matches no group. Leave the
player view unset. Test each distinct `savedInstanceID` once. The final four
columns partition those IDs by the outcome of the numeric fallback.

| Export | Instance rows | IDs tested | No same-number key | Key without a view | Same physical map | Different physical map |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [Mists][mists] | 105 | 102 | 95 | 0 | 1 | 6 |
| [Standard (Retail)][retail] | 204 | 183 | 165 | 1 | 1 | 16 |

Only 229 matched its own physical ID in both exports. Retail's
[`inst(959)`][no-view] has entrance coordinates but no `UiMapID` or `maps`.
The [group with `savedInstanceID = 959`][physical-959] is `inst(312)`.

For example, physical 230 should lead to [Blackrock Depths][brd] (view 242).
The numeric fallback finds [Dire Maul][dm] (`inst(230)`, physical 429, view
234). Matching the Blackrock Depths name in the same fixture returned 242.

Even a matching name can leave several views. [Scarlet Monastery][sm] lists
302 first. The [Mists 5.5.4.71317][mists-assign] and [Retail 12.1.7.71586][retail-assign]
assignments put 302 on physical 189 and both 435 and 436 on physical 1004.
Filtering by physical map removes 302 for 1004 and still leaves two floors.

Two additional Lua stub cases crashed when a table key was nil. A missing
[instance name][zone-name] with a nonempty instance type failed during zone
lookup. A [Local List][local] parent chain ending in nil failed while caching
a miss. Guard both keys. These inputs have not been confirmed in the client.

## Proposed storage and invalidation rules

Keep the generated tree authoritative for group identity. A saved record
should contain a stable reference and user choices. Rebuild derived indexes
and object references from the active tree after each reload.

| Proposed lookup | Result and validity |
| --- | --- |
| UI view → groups | Keep `UiMapID` as the only raw key for UI content. Select a list with the current remap and keep the client view for coordinates. |
| Physical map → instance groups → candidate views | Index each client build separately. Physical map 429 includes Dire Maul's views 234 and 240. UI view 429 still reaches Temple of the Jade Serpent. |
| Full source path → group | Persist the path and its format. On tree replacement, discard references to old groups and resolve again after indexing. Preserve unresolved user data. |
| Search parameters → result | Use separate fields or unambiguous boundaries, for example `(field, UiMapID, 42, short, 9)` and `(field, UiMapID, 429, normal)`. Include merchant and modifier state and expire results with the search generation. |

## Proposed rollout

1. **Protect later restores.** Test old window settings and raw history
   restored separately after the account upgrade. Keep conversions local
   to known formats.
2. **Fix cache ownership.** Separate search keys, invalidate provisional
   misses and keep session-only keys out of stable saves. Discard resolved
   waypoint references if the indexed tree is replaced.
3. **Keep physical lookup separate.** Build a per-client, per-build index
   from a physical map to all candidate instance groups and views. Prefer
   the reported player view. Use variant, wing, difficulty and floor evidence
   to narrow candidates. If several remain, show the instance or a verified
   default. Never pick a floor from equal numbers alone.
4. **Before reusing `mapID`**, version any remaining ambiguous saved or
   imported structures and define distinct physical search syntax. Preserve
   legacy UI links. Keep raw lookups and hashes exact. A change to `inst()`
   or `e()` needs its own [encounter and loot design](wow-map-identifiers.md#proposed-encounter-keys-and-loot-placement).

Run the existing Lua 5.1 suites for [source fields][fields-test],
[runtime maps][map-test], [shared floors][floors-test], [shortcuts][shortcuts-test]
and [TomTom][pins-test]. The exception scenarios above are additional regression
cases to add alongside their fixes. Validate restored windows, player location
and persisted pins in the game client before release.

[outputs]: https://github.com/ATTWoWAddon/AllTheThings/tree/c817b5208735756c2983c1c8e39b5a620fcc37f3/db
[locks]: ../src/Classes/Maps.lua#L1283-L1305
[harvest]: ../src/Classes/Maps.lua#L975-L982
[player]: ../src/Classes/Maps.lua#L81-L104
[constructors]: ../.contrib/.db/shared/functions/Shortcuts.lua#L2511-L2551
[attachments]: ../.contrib/src/Parser/Framework/Framework.Processing.cs#L4252-L4257
[assignment]: ../.contrib/src/Parser/DB/Types/UiMapAssignment.cs#L9-L23
[wago-cache]: ../.contrib/src/Parser/DB/WagoData.cs#L941-L975
[pack]: ../.contrib/src/Parser/FieldTypes/Coords.cs#L320-L341
[unpack]: ../lib/Table.lua#L62-L115
[export]: ../.contrib/src/Parser/Export/Export.cs#L33-L50
[root]: ../AllTheThings.lua#L1767-L1835
[shortcut-root]: ../AllTheThings.lua#L1874-L1885
[shortcut-hash]: ../src/Classes/base.lua#L69-L72
[prime]: ../src/UI/Windows/Prime.lua#L560-L563
[lock-std]: ../.contrib/.db/standard/10%20-%20Professions/Lockpicking.lua#L24-L54
[lock-sod]: ../.contrib/.db/season%20of%20discovery/professions/Lockpicking.lua#L24-L54
[lock-forever]: ../.contrib/.db/forever/character/rogue/lockpicking.lua#L24-L54
[field]: ../src/Cache.lua#L15-L99
[location]: ../src/Cache.lua#L563-L650
[search-results]: ../src/Modules/RetrievingData.lua#L57-L100
[search-key]: ../AllTheThings.lua#L1112-L1137
[mini]: ../src/UI/Windows/Mini%20List.lua#L124-L155
[share]: ../src/UI/Windows/Mini%20List.lua#L409-L417
[expiry]: ../src/UI/Windows/Mini%20List.lua#L470-L504
[local]: ../src/UI/Windows/Local%20List.lua#L14-L59
[completion]: ../src/UI/Waypoints.lua#L547-L586
[lookup]: ../src/Cache.lua#L289-L294
[raw]: ../src/Cache.lua#L164-L186
[toc]: ../AllTheThings.toc#L31-L32
[paths]: ../lib/Refresh.lua#L360-L416
[shortcut-format]: ../lib/Refresh.lua#L296-L335
[rebuild]: ../src/UI/Windows/Prime.lua#L348-L389
[toggle]: ../src/UI/Windows/Prime.lua#L467-L514
[restore]: ../src/UI/Windows/Prime.lua#L69-L294
[backup-test]: ../tests/shortcuts.lua#L456-L518
[partial-shortcuts]: ../tests/shortcuts.lua#L520-L654
[hidden-shortcuts]: ../tests/shortcuts.lua#L656-L780
[shortcut-fragments]: ../tests/shortcuts.lua#L782-L825
[shortcut-roots]: ../tests/shortcuts.lua#L827-L851
[shortcut-ambiguous]: ../tests/shortcuts.lua#L853-L872
[shortcut-toggle]: ../tests/shortcuts.lua#L874-L1001
[late-shortcuts]: ../tests/shortcuts.lua#L1003-L1107
[split-shortcuts]: ../tests/shortcuts.lua#L1109-L1165
[removed-paths]: ../tests/shortcuts.lua#L1167-L1248
[repeat-removal]: ../tests/shortcuts.lua#L1250-L1318
[hidden-removal]: ../tests/shortcuts.lua#L1320-L1357
[local-save]: ../src/UI/Windows/Local%20List.lua#L105-L114
[setting]: ../src/Settings/Pages/Interface%20-%20Information.lua#L1461-L1473
[tomtom-write]: ../src/UI/Waypoints.lua#L125-L144
[exact]: ../src/Cache.lua#L432-L462
[reader]: ../src/UI/Waypoints.lua#L388-L440
[list]: ../src/UI/Windows/List.lua#L122-L146
[filter]: ../src/UI/Windows/Item%20Filter.lua#L83-L94
[filter-command]: ../src/UI/Windows/Item%20Filter.lua#L42-L65
[debugger]: ../src/UI/Windows/Debugger.lua#L69-L135
[import]: ../src/UI/Windows/Debugger.lua#L743-L773
[debug-conversion]: ../lib/Refresh.lua#L337-L358
[once]: ../lib/Refresh.lua#L540-L557
[tools]: ../lib/Refresh.lua#L379-L416
[tools-test]: ../tests/ui-map-tool-migration.lua
[add-pin]: ../src/UI/Waypoints.lua#L450-L526
[remap]: ../src/Cache.lua#L652-L678
[mini-save]: ../src/UI/Windows/Mini%20List.lua#L771-L781
[current]: ../src/Classes/Maps.lua#L233-L256
[continent]: ../src/Classes/Maps.lua#L135-L152
[continent-test]: ../tests/ui-map-id.lua#L94-L101
[instance-view]: ../src/Classes/Maps.lua#L1146-L1163
[tooltip]: ../src/base.lua#L214-L235
[fallback]: ../src/Classes/Maps.lua#L50-L79
[mists]: ../db/Mists/Categories/Instances.lua
[retail]: ../db/Standard/Categories/Instances.lua
[brd]: ../db/Standard/Categories/Instances.lua#L3560
[dm]: ../db/Standard/Categories/Instances.lua#L4356
[sm]: ../db/Standard/Categories/Instances.lua#L6033
[mists-assign]: ../.contrib/.db/standard/.config/.wago/05%20-%20Mists%20of%20Pandaria/UiMapAssignment.5.5.4.71317.csv
[retail-assign]: ../.contrib/.db/standard/.config/.wago/12%20-%20Midnight/UiMapAssignment.12.1.7.71586.csv
[map-test]: ../tests/ui-map-id.lua
[fields-test]: ../tests/ui-map-fields.lua
[floors-test]: ../tests/mini-list-shared-maps.lua
[shortcuts-test]: ../tests/shortcuts.lua
[pins-test]: ../tests/tomtom-paths.lua
[validation]: ../.contrib/src/Parser/Framework/Framework.Processing.cs#L2113-L2143
[symbol]: ../db/Standard/Categories/Zones.lua#L76419
[login]: ../AllTheThings.lua#L1966-L1971
[prime-load]: ../src/UI/Windows/Prime.lua#L519-L525
[commands]: ../src/Commands.lua#L436-L473
[aliases]: ../src/Modules/Search.lua#L77-L114
[layouts]: ../lib/Refresh.lua#L229-L284
[debug-save]: ../src/UI/Windows/Debugger.lua#L650-L672
[no-view]: ../db/Standard/Categories/Instances.lua#L40402
[physical-959]: ../db/Standard/Categories/Instances.lua#L30991
[zone-name]: ../src/Classes/Maps.lua#L210-L213
[journal-cache]: ../src/Classes/Maps.lua#L1193-L1211
[plot]: ../src/UI/Waypoints.lua#L168-L186
[plot-request]: ../src/UI/Waypoints.lua#L371-L384
