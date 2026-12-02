# CategoryDB verification for December 2, 2026

The audited commit is
[`af9189ce7b`](https://github.com/ATTWoWAddon/AllTheThings/commit/af9189ce7bd731900081e81fced19ab982142e00),
rebased onto [`d7bc54a3a7`](https://github.com/ATTWoWAddon/AllTheThings/commit/d7bc54a3a79a6c951f8d2367799614e553aa85d5).

## ATT database references

| Status | Category IDs |
| --- | ---: |
| Referenced by a generated ATT database | 98 |
| Referenced in Parser source only | 55 |
| No reference observed in the scanned inputs | 702 |
| **Total CategoryDB entries** | **855** |

The [per-category results](categorydb-audit-by-id.csv) contain one row for every ID.
Flavor columns give constructor occurrence counts. The [generated evidence](generated-evidence.csv)
identifies the artifact or Git snapshot, file, line and byte column for all 561 occurrences.
Each `snapshot_permalink` points to a matching category, flavor, and file in the
tracked snapshot. The snapshot had the same occurrence counts for those three fields,
so these links also work after GitHub expires the artifact. The CI line and byte
column refer to the artifact's own formatting. The per-category results also include
Parser source locations and each record's historical audit page.
An ID with no observed reference was absent from both the scanned source forms and the generated
outputs below. Future build targets and unexported content are outside this result.

| ATT output | Data origin | Distinct IDs |
| --- | --- | ---: |
| Retail (`Standard`) | Parser artifact | 33 |
| Retail PTR (`.ptr`) | Tracked snapshot | 33 |
| Retail Beta (`.beta`) | Tracked snapshot | 33 |
| Classic Era (`Vanilla`) | Parser artifact | 20 |
| Season of Discovery (`VanillaSOD`) | Parser artifact | 20 |
| TBC | Parser artifact | 25 |
| Wrath | Parser artifact | 50 |
| Cataclysm (`Cata`) | Parser artifact | 68 |
| Mists | Parser artifact | 86 |
| Forever (`Camelot`) | Parser artifact | 2 |

All eight Parser steps succeeded on the exact audit commit. Retail PTR and Retail Beta
came from the Git snapshot because this run does not build those two targets.
No separate ATT output was available for a Forever Beta, TBC PTR, or Titan Beta
reference check. [Parser run and artifact](https://github.com/ATTWoWAddon/AllTheThings/actions/runs/46805102730).

Source `category(id, …)` and `cat(id, …)` create objects keyed by `categoryID`.
The exporter writes them as `cat(id, …)` using `CreateCategory`.
The audit counted constructors in the loaded metadata and category scripts, followed the
Classic Era/SoD season guards, and compared the ID set with each output's
`NameDB.lua` category names. The sets matched in all ten outputs and every ID is in CategoryDB.
For example, Retail's Darkmoon Faire data instantiates category 3 and contains item 19228
under that group. Category 1 has game-table classification evidence and no observed ATT
reference. [ATT export mapping](https://github.com/ATTWoWAddon/AllTheThings/blob/d7bc54a3a79a6c951f8d2367799614e553aa85d5/.contrib/src/Parser/Export/Export.cs#L37).

## Localization source replay

- The historical comparison matched all 8,454 annotated source strings against
  [the original audit commit](https://github.com/ATTWoWAddon/AllTheThings/commit/06e4a5fc80)
  for all 855 categories. The declared locale-value sequence matched for every ID.
  The historical columns in the [per-category results](categorydb-audit-by-id.csv)
  give source-comment counts and evidence types for each ID.
- The 96 historical enUS runtime lookup claims, covering nine distinct GlobalStrings
  keys, matched every pinned public dump tested. The same nine zhTW values also agreed
  across the seven dumps. The [GlobalStrings replay](globalstrings-replay.csv) records each
  exact client build and enUS/zhTW file. [BlizzardInterfaceResources](https://github.com/Ketho/BlizzardInterfaceResources).
- The [cached Wago CSV replay](cached-semantic-replay.csv) tested 27 distinct numeric
  claims from Item, ItemEffect, ItemXItemEffect and SpellEffect. Of these, 22 matched
  at least one available cached build. The five remaining SpellEffect rows were absent
  from the matching cached inputs. The Mists SpellName cache labeled 5.5.4.71089 also
  reproduced the six annotated enUS spell names for category IDs 64–69.
- Fresh Wago calls returned HTTP 403. No exact local CSV was available for the
  TradeSkillCategory name audit or the full remaining localization tables. The seven
  GlobalStrings dumps have individually recorded build numbers and do not establish
  current coverage for every game client. [Wago TradeSkillCategory](https://wago.tools/db2/TradeSkillCategory).
