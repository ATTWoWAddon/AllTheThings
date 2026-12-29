# ATT graph validation and runtime safety

**English** · [繁體中文](graph-validation-and-runtime-safety.zh-TW.md)

**Two read-only checks are available.** The Parser checks quest
prerequisites. The offline Fill checker verifies manual stops and
replays candidate cycles. Runtime tracing remains a proposal.
[PR #2846][pr] holds the versioned investigations and replay results.

A quest can list itself by mistake. A chain of purchases can lead to a
quest that legitimately rewards the original item. Both form cycles.
Can the prerequisites be met? Can the UI display the path safely?
Those questions need different checks.

## Contents

1. [Parser checker](#1-parser-checker) · First implementation, Breadcrumbs and `sqreq`
2. [Prerequisite satisfiability](#2-prerequisite-satisfiability) · Decision rules and acceptance tests
3. [Parser diagnostics](#3-parser-diagnostics) · Human review, reproducible dumps and local reports
4. [Fill and branch safety](#4-fill-and-branch-safety) · Existing guards and offline `skipFull` verification
5. [Future runtime tracing](#5-future-runtime-tracing) · When to add `/att graph` and how to compare captures

## 1. Parser checker

### Run without exporting

From `.contrib/.tools` in a checkout containing the source data, run
one of these commands in PowerShell. Retail is the default.

```powershell
.\Parser.exe check-quests
.\Parser.exe check-quests debug-nolog
.\Parser.exe check-quests debug-nolog 'baseconfig=../.db/standard/.config/retail/retail.config' 'config=../.db/season of discovery/.config/season of discovery.config'
```

`check-quests` loads the selected flavor and phase, runs the full
check after [`DataIntegrityAnalysis`][integrity] and exits before
creating an output directory in `db/` or calling the exporter.
A successful run returns zero. Parser failures, invalid thresholds
and proven blockages return a nonzero status. A self-link with
a valid alternative is a warning. Missing or conflicting data
requires review.

The shared root, any supplied `baseconfig`, the selected `config` and
each source in `json-directories` must contain one complete JSON object.
All three JSON backends use the same reader for this standalone check.
It accepts trailing commas and rejects comments, single quotes, missing
separators and extra content after the object. Within each object, decoded
property names must be unique. For example, `"sqreq"` and `"s\u0071req"`
collide even if their values agree. The error names the file and property.
Separate objects and configuration layers can still reuse the same name.

Each configuration layer is checked before it overrides earlier values.
`root-addon`, `root-data`, `shared-data` and `db-relative` must be nonblank
strings. `json-directories`, `wago-directories` and `PreProcessorTags` take
arrays of nonblank strings. Omit a field to inherit it or use `[]` to clear
directories or tags. An invalid override names the file and field and stops
the check before it can select the wrong Lua branch.

`DataPhase` must name a recognized expansion other than `UNKNOWN`.
`DataPatch` accepts two formats, with a positive major version in both.
Each number must fit a signed 32-bit integer and the encoded version must
fit a signed 64-bit integer.

- One number packs `major × 10000 + minor × 100 + patch`. For example,
  `[11509]` means 1.15.9 with the Parser's default build of 100000.
- Two to four numbers give major, minor, optional patch and optional build.
  Omitted components are zero. Minor and patch each use 0–99 and build uses
  0–999999. A seventh build digit would shift the version used by `BEFORE`.

An empty configuration argument, a missing required file or an error
during loading or processing stops the standalone check before graph
analysis. Even with `IGNORE_ERRORS`, it returns nonzero and writes no new
snapshot. Confirm the flavor and phase in the `Quest prerequisites` summary.

The Parser checks for a source before the graph looks for a quest definition.
Suppose quest 31 requires quest 99. If 99 is otherwise absent, the Parser
reports `Referenced Source Quest 99 has not been Sourced` and stops without
a graph summary. A row such as `{npcID=98,questID=99}` can satisfy that check
without defining quest 99. In that case the graph records `missing` for each
affected faction. This finding alone leaves the exit status at zero.

Add `debug-nolog` to save `prerequisites.json` and `prerequisites.md`
under `.contrib/Debugging/Graph/<dbRootFolder>/`. For Retail the
folder is `Standard`. Without debug mode the checker reports to the
console and writes no graph files.

**The checker must never rewrite the database.** Preserve the source
files, the resolved records passed to the exporter and the generated
files in `db/`. Only the normal exporter writes the database. Even when
validation stops a build, leave every relationship intact.

| First implementation | What to report |
| --- | --- |
| Direct self-reference | A quest lists its own ID. Flag the field even if another choice satisfies the requirement. |
| Invalid threshold | The required count falls outside the available range. Show the count and original list. |
| Structural cycle | Show a path back to the same quest, including optional steps. |
| Unsatisfiable prerequisites | Explain which quests cannot meet their thresholds even with every possible way into the cycle. |

An ordinary interactive build runs the first two checks in addition
to [reference validation][references]. Automated (`auto`) and debug
builds run all four. Findings from the checker do not change the
existing export or exit policy of a normal build. Use `check-quests`
for a read-only pass that fails on errors.

### Build the prerequisite graph

- Follow `quest → prerequisite`. Read the [single ID or list][ids] in
  `sourceQuest` or `sourceQuests` once. The Parser derives
  [`nextQuests`][reverse] in the other direction. Adding it would make
  an ordinary chain look cyclic.
- Read the primary quest records in the resolved containers, including
  constructors mapped to `questID`. A tracking ID on an NPC or item
  does not define a separate quest. Preserve the container and field
  of each dependency. Keep optional edges for inspection and UI tests.
- Analyze Alliance and Horde separately. A faction's `aqd` or `hqd`
  fields take precedence over shared fields. A known opposite-faction
  source counts as a filtered slot. Even under an excluded parent, a quest's
  own faction or race restriction can establish that exclusion. The parent
  alone cannot. Ignore rules from hidden paths and prefer any definition
  reachable on a visible path. Missing or conflicting definitions remain
  unresolved.
- Use [Tarjan's algorithm][tarjan] to find strongly connected components
  (SCCs) in `O(V + E)` time. Members of an SCC can reach one another.
  A multi-quest SCC or a single quest with a self-loop contains a cycle.
  Report one labeled path per cyclic component. Preserve every edge in
  the graph, including shared prerequisites.

### How Breadcrumbs and `sqreq` interact

A **breadcrumb** points the player towards another quest. When a quest
lists a breadcrumb as a prerequisite, [`missingReqs`][missing] does
not count that prerequisite as missing. Check `isBreadcrumb` on the
**referenced quest**. A breadcrumb can have requirements of its own.

The Parser maps [`sourceQuestNumRequired` to `sqreq`][threshold].
Let `N` be the original number of entries. The integer threshold `k` is `sqreq`
when present and `N` otherwise. An explicit zero is valid.
Check `0 ≤ k ≤ N` before solving any cycles. For a nonempty list,
ATT reports missing requirements when `N - missing < k`. Each
entry contributes at most once, even if it qualifies in several ways.

If one record uses both spellings, they must specify the same nonnegative
integer. `sqreq=1` and `sourceQuestNumRequired=1.0` count once. A conflict
fails the import in either field order, before graph analysis. Check each
JSON object independently before merging, including children in `g` and
overrides in `aqd` and `hqd`. A parent and its override may use different
thresholds. An integer above `N` reaches graph analysis and produces
`invalid-threshold`.

For Lua, check the distinct keys on each loaded row before assigning a
shared field. For example, `sourceQuestID=30` and `sourceQuests={30}`
describe one entry. The list order matters. A conflicting alias or invalid
ID fails the import with the file and field names, regardless of Lua's
iteration order. This also covers faction IDs and tables such as `aqd` and
`allianceQuestData`. The singular `sourceQuest` is a separate input that
merges with the list. A repeated **identical** Lua key is already lost
when the table is evaluated.

`check-quests` validates thresholds and positive quest and prerequisite IDs
before rounding or deduplication. Fractions, booleans and numeric strings
fail the import. In JSON, `3.1e1` denotes exactly 31. A source value of
`31.0000000000000001` fails before it can become a false self-link. This
also applies to configured constructors that map to `questID`, including
`hqt`, `hqtbr`, `characterUnlockQuestID` and `vignetteID`.

[Quest 92106][mixed] lists 92435 and 92635 with `sqreq = 1`. Assume
both are incomplete, both resolve and 92435 would count as missing.
Quest 92635 is a breadcrumb.

| Treatment | Count toward the threshold | Result |
| --- | --- | --- |
| Keep both entries and exempt 92635 | `2 - 1 = 1` | Meets 1 |
| Delete 92635 and keep the same threshold | `1 - 1 = 0` | Incorrectly blocks 92106 |

An exemption satisfies one slot for the consumer. It never marks the
breadcrumb itself complete.

### What the Parser can infer

`missingReqs` is an [ATT diagnostic][diagnostic]. It also considers
completion, current character filters, active quests, `locked` and
[`altcollected`][alternate]. A listed `altQuests` ID needs evidence of
completion to count as a completed alternative. A failed lookup does
not increment `missing` in Lua. The Parser must still report the
unresolved reference.

The checker records possible exceptions from `altQuests`, `lockCriteria`,
`c` and `races`. The Parser stores merged locks in `lc`. The checker reads
the selected faction's override or the shared lock, ignores an empty lock
and reports its flat conditions, such as `lockCriteria=[1,questID,1121]`.
It grants these slots only in the optimistic pass,
unless a known faction filter or breadcrumb already pays the slot.
There is no assumption of a prior completion or active quest. The separate
[`missingSourceQuests`][tracking] check can include breadcrumbs under
a tracking setting. The [nested chain][chain] can also add prerequisites
from starter items. Neither defines the first checker's edge set.

## 2. Prerequisite satisfiability

Suppose A needs one of B or C, and B needs A. If C has no prerequisites,
the order `C → A → B` works. If A needs both, completing C leaves A and
B waiting on each other. The SCC is identical in both cases.

### Find an entry into each cycle

Compute the **least fixed point** over the whole build for each resolved
scenario. Here `ready` means derivable under the modeled prerequisites.
The game may impose other conditions.

1. For each quest, start a counter at `k` and subtract its exempt
   entries. Queue every quest whose counter is zero or less, including
   those with no prerequisites. Add prior completions only if the
   scenario supplies them.
2. When a quest first becomes ready, follow a reverse index to its
   dependents. Subtract one for each **non-exempt** slot that references
   this quest. Queue a dependent when its counter reaches zero. Never
   assume a cycle member is ready just to start it.
3. Stop when the queue empties. Keep the original edges and the reason
   each entry counted. A reviewer can then follow the derivation.

For unresolved conditions, compute two bounds. Withhold uncertain slots
in the conservative pass and grant them in the optimistic pass. In that
second pass, allow invalid or missing upstream records to supply an
entry. Keep their own diagnostics so those errors can be addressed
without blaming a cycle downstream.

| Outcome | Evidence and action |
| --- | --- |
| Satisfiable | The conservative pass reaches the quest. Show the entry or alternative. Keep the cycle as a UI fixture. |
| Unavoidable cycle in the model | Even the optimistic pass leaves a closed group. For every member, granting all outside sources and allowed exemptions still gives fewer than `k` slots. Report the path and each deficit as an error. |
| Needs review | The result depends on a condition, conflicting variant, missing input or incomplete analysis. Identify the missing evidence. |

Recompute SCCs on the remaining unmet dependencies to locate the
blocking group. Distinguish downstream quests waiting on that group
from the cause. An impossible threshold can occur in an acyclic graph.

### Regression tests

From the repository root on Windows, run the [Parser suite](../.contrib/src/Parser/tests/QuestPrerequisites.Tests.ps1).
It uses synthetic records and compares all 64,000 three-quest graphs,
thresholds and breadcrumb combinations with explicit completion orders.
The [CLI suite](../.contrib/src/Parser/tests/QuestPrerequisites.Cli.Tests.ps1)
checks the exit status, selected flavor and debug output in fresh processes.

```powershell
.\.contrib\src\Parser\tests\QuestPrerequisites.Tests.ps1 -ParserPath .\.contrib\.tools\Parser.exe
.\.contrib\src\Parser\tests\QuestPrerequisites.Cli.Tests.ps1 -ParserPath .\.contrib\.tools\Parser.exe
```

| Fixture | Expected result |
| --- | --- |
| [#2844][quests-pr] with `3522 → 3522` and `4112 → 4112` | Report both self-links. With the reviewed sources 3521 and 5891 respectively, both findings clear. |
| A normal chain plus derived reverse links | No cycle. A shared prerequisite stays visible on both paths. |
| A needs B or C, B needs A, C is free | Show the entry through C. Requiring both leaves a blocking pair. A self-link with an available alternative still gets a structural finding. |
| Highmountain [39386 and 39417][high], Stormsong Valley [52068][storm1] and [52069][storm2], Bastion [58184 and 58185][bastion], Azure Span [66141, 66557 and 70627][azure] | Preserve all four cycles. Breadcrumbs allow progress without a mandatory-cycle error. |
| [92106][mixed], [72656][zero] and [90735][five] | Count a breadcrumb only once even when complete. Respect zero. For 90735, four of seven fall short and five suffice. |
| [SoD 79536][library] requires 20 of 16 listed entries | Report a threshold error even if all 16 are complete. The [source note][books] calls out missing books. Leave the intended count to maintainers. |
| A path replaced by an array, a directory list replaced by a string, or a comment after the JSON object | Reject the input with and without debug output. Never fall back to a different data set. |
| `DataPatch` changes from `[1,15,9,999999]` to `[1,15,9,1000000]` | The first selects the branch before 2.0.0. Reject the second before evaluating Lua. |
| Conflicting threshold names inside `g`, `aqd` or `hqd` | Report the file and both names in either field order. Do not write a new graph. Equal values count once. |
| Lua `sourceQuests={31}` and `sourceQuestIDs={30}` on quest 31 | Reject both orders and a fractional ID. With `sourceQuest=31` and `sourceQuests={30}`, keep both entries and require two. |
| Duplicate JSON `sqreq` in a child or `DataPatch` in a configuration layer | Reject the object before analysis, including equal values and escaped spellings. |
| A JSON constructor mapped to `questID` | Reject `32.0000000000000001` and accept `3.2e1` as 32, even for a custom alias. |
| Lua `sqreq=1.1`, `sourceQuestNumRequired=-0.1`, `sqreq=true` or `sourceQuest=31.2` | Fail before building the graph. Keep `sqreq=0` valid. |
| Quest 31 requires 99, first absent and then tracked only by an NPC | Fail the source check in the first case. In the second, report two `missing` entries across the factions. |
| Conflicting faction data or an unverified alternate completion | Report uncertainty where it affects the result. Never combine options from different scenarios. |

## 3. Parser diagnostics

A finding should give maintainers the build, phase, view, source fields,
path, threshold, counted entries and remaining deficit. Include the
assumptions behind each exemption. In [#2844][quests-pr], a self-link
identified the problem. Only the source evidence could tell a reviewer
that quest 3522 needed 3521.

A maintainer verifies the relationship. Correct confirmed mistakes in
a separate source change and rerun the same checks. Preserve legitimate
cycles for UI tests. If evidence is missing, record the open question
and leave the data alone.

### Parser Graph Dump

The JSON dump includes the entire prerequisite view even when no
finding is reported. The checker writes it alongside the existing
[Parser diagnostics][debug] before the [export gate][export].
If analysis throws, a partial dump has `complete: false`. A completed
analysis can still find errors. `dataRevision` is null when the Parser
does not supply a revision.

Keys include the faction. `requirements` records `k`, the original
slot count and edge indexes. `filtered` is the subset of `exempt` paid
by faction filters. The rest are breadcrumbs. `conditional` marks
possible character-dependent exceptions. `entry` and `counted` explain
a way into a solvable cycle. `deficits` follows the order of `members`
in a blocked cycle. `downstream` lists the other affected quests.

Equivalent definitions share one set of solver edges. Each rule's
`origins` records the container, the source `field`, the separate
`thresholdField` and the `sources` in the order received from the Parser.
A null field means the record omitted it. A shared `sourceQuests` list
can have an `hqd.sqreq` threshold. For `[5, 0, 2]`, the report keeps all
three values even though only 2 and 5 become edge targets.

Use flat node and edge lists so shared targets and self-links survive.
Keep unresolved inputs separate. Sort nodes, edges, component members,
components and findings deterministically, breaking ties by conditions
and source location. Select example paths in that order. Assign local,
zero-based edge indexes after sorting. Omit timestamps and machine paths.

### Example report

**Quest 42 needs itself** · Example build · `prerequisites`

Quest 42 requires one source and has none available outside its cycle.
Quest 43 also needs 42. It is affected downstream. Check the source
field for 42 before editing any data.

```mermaid
flowchart LR
    q42["Quest 42"] -->|Prerequisite| q42
```

<details>
<summary>Full example dump for tools (JSON)</summary>

```json
{
  "schemaVersion": 1,
  "kind": "parserGraph",
  "dbRootFolder": "Example",
  "phase": "test",
  "dataRevision": null,
  "view": "prerequisites",
  "mode": "Full",
  "complete": true,
  "nodes": ["questID:42:faction:Alliance","questID:43:faction:Alliance"],
  "edges": [
    {"from":"questID:42:faction:Alliance","type":"Prerequisite","to":"questID:42:faction:Alliance","origin":"ParserDB","field":"sourceQuests","container":"Zones"},
    {"from":"questID:43:faction:Alliance","type":"Prerequisite","to":"questID:42:faction:Alliance","origin":"ParserDB","field":"sourceQuests","container":"Zones"}
  ],
  "requirements": [
    {"quest":"questID:42:faction:Alliance","k":1,"container":"Zones","breadcrumb":false,"slots":1,"conditions":"","origins":[{"container":"Zones","field":"sourceQuests","thresholdField":null,"sources":[42]}],"inputs":[0],"exempt":[],"filtered":[],"conditional":[]},
    {"quest":"questID:43:faction:Alliance","k":1,"container":"Zones","breadcrumb":false,"slots":1,"conditions":"","origins":[{"container":"Zones","field":"sourceQuests","thresholdField":null,"sources":[42]}],"inputs":[1],"exempt":[],"filtered":[],"conditional":[]}
  ],
  "unresolved": [],
  "downstream": ["questID:43:faction:Alliance"],
  "components": [["questID:42:faction:Alliance"],["questID:43:faction:Alliance"]],
  "findings": [
    {"code":"blocked-cycle","quest":"questID:42:faction:Alliance","severity":"error","message":"blocked-cycle questID:42:faction:Alliance 42 -> 42 via sourceQuests (1 quest). Even with all outside sources, 42 needs 1 of 1.","cycleEdges":[0],"members":["questID:42:faction:Alliance"],"deficits":[1]},
    {"code":"self-reference","quest":"questID:42:faction:Alliance","severity":"warning","message":"self-reference questID:42:faction:Alliance Zones.sourceQuests lists quest 42 itself."}
  ]
}
```

</details>

**Acceptance.** The Markdown report shows the verified path in text.
Draw only the affected segment in Mermaid. Quest 43 stays in the dump.
Mark gaps in long or broken paths without inventing a closing edge.
Omit the diagram when there is no finding.

To verify isolation, compare the source records and any existing
database files before and after both standalone commands. Neither
command should create a database. Run the debug command twice on the
same inputs and compare both reports byte for byte, including a case
where validation fails.

[Back to contents](#contents)

## 4. Fill and branch safety

Keep the existing guards in game. Use a reproducer to locate the first
unsafe operation before adding runtime work. Opening a window should
never scan the DB.

For each view, follow only the relationships it expands, including
costs, rewards, providers, source references and symbolic lookups where
applicable. In [#2808][artifact-issue], Restored Artifact can lead
through a crate, fragments, a pristine item and a quest back to Restored
Artifact. Show the returning reward as a leaf. The original item must
still show what it buys.

### Run the offline Fill checker

From a trusted checkout, use Python 3.11+ and `lua5.1` on PATH.
The [checker](../.contrib/src/FillGraph/check.py) runs independently of the Parser.
It never exports, fixes or writes a database.

```sh
python3 .contrib/src/FillGraph/check.py --guards-only
python3 .contrib/src/FillGraph/check.py --cost-only
python3 .contrib/src/FillGraph/check.py --database Standard --faction Alliance
python3 .contrib/src/FillGraph/check.py --all
python3 .contrib/src/FillGraph/check.py --retail-items ".contrib/.db/standard/.config/.wago/12 - Midnight/Item.12.1.7.71586.csv"
python3 -m unittest discover -s .contrib/src/FillGraph/tests
```

- `--guards-only` checks constructed headers, entry below a header, popout
  copies and reward callbacks without loading a DB. Removing a flag in a
  temporary test copy must fail even if other guards stop the branch.
  Review changes to [known sites](../.contrib/src/FillGraph/reviewed.txt)
  and update the probes before updating that inventory.
- `--cost-only` reads visible generated categories. Each constructed occurrence
  can start a Fill. Keep the original type when a mount, pet, toy, recipe or
  character unlock also has an item ID. Only classes with a modeled
  `costCollectibles` field can supply purchases. Follow children, rewards, purchases,
  providers and quest starters (`qs`, `qss`). Use ATT's cost indexes and item
  variant rules. An unknown constructor fails the projection.
- Retail uses `encounterID`. On supported Classic clients, ATT's
  [encounter constructor](../src/Classes/Encounter.lua) uses the first
  provider to choose an NPC or object. Without providers it tries the NPC,
  creature and quest giver IDs in order. Use that primary key for identity
  and hashes. Keep `encounterID` searchable.
- [OBJECT](../src/Modules/Symlink.lua) runs independently of COST whenever
  the row has an `objectID`. Retail encounter 1626 keeps its encounter
  identity while selecting object 201873 for Alliance or 202180 for Horde.
  Store a secondary `objectID` on the Fill state for replay and comparison.
  An unreadable selector leaves the lookup unresolved.
- OBJECT skips candidates with the same `objectID` or an ATT hash that
  already occurs among the current row's direct children. Keep the original
  `g` edge. An occurrence at another location can match. Grandchildren are
  outside this check. Recheck after `sym` changes the children or COST
  removes unrelated objectives from a quest copy. Before
  replay, compare the candidate with the original children and fresh ATT copies. An
  unknown hash or a disagreement (for example, a `nomerge` child matching
  only itself) leaves the lookup unresolved. Under object 188367, the
  objective hash `ob:1:0` can suppress a duplicate without identifying a
  quest for cycle detection.
- OBJECT also checks the effective `difficultyID`
  on both the object and the candidate, including inherited values. If both
  specify a difficulty, they must match. An unreadable restriction leaves
  the lookup unresolved. Replay restores both values from `objectDifficulty`
  on the participating states. A JSON `null` means unrestricted.
- When a purchase matches objectives, [COST](../src/Modules/Costs.lua)
  lists their quest with just those objectives and the ordinary children.
  The copy records `matchedObjectives` separately from its quest identity.
  For example, item 4239 shows objective 1 and recipe 8322 under quest
  1582. Direct entry still shows all three objectives. Replays pass the
  matching objectives to COST and use the [objective hash](../src/Classes/Quests.lua)
  with both quest ID and index. An objective without a known owner keeps
  its own occurrence. A walk through it cannot certify a stop.
- An [achievement criterion](../src/Classes/Achievement.lua) gets its
  achievement from `achID` or its parent. Projection and replay keep both
  IDs, even on a detached copy. For example, `criteriaID:1:achievementID:21`
  and `criteriaID:1:achievementID:22` have distinct [hashes](../src/Classes/base.lua).
  If the owner is unknown, only the occurrence is available. A cycle
  that depends on this identity stays `UNKNOWN`.
- The default also runs [Symlink.lua](../src/Modules/Symlink.lua) against the
  occurrence index, starting each query with a cold cache. Follow the final
  results after commands such as `pop`, `where`, `sub`, `prune` and `groupfill`.
  A pushed header or modified copy belongs to its query. Reverse references
  live under a separate popout entry with stripped children. Standard and
  Alliance are the defaults. `--all` checks both factions of every database.
- If detaching a result changes only its hash inputs or OBJECT difficulty,
  resolve its own symbolic query once. A further transformation needing
  another query stays unresolved.
  Each lookup counts separately, even if the original lacked the same target.
- Optionally pass a matching Wago Item CSV with `--retail-items`. Only Retail
  uses its `InventoryType` column for `invtype`. The separate `direct-cost-sym-items`
  report records the filename, row count and SHA-256. Missing rows, unavailable
  APIs, unmatched selectors and resolver limits remain unresolved. A filter
  that legitimately returns no rows is complete.

### Read the Fill results

Read these results independently, both for the view and for each known
cyclic component where applicable.

| Result | What it measures |
| --- | --- |
| Graph completeness | `INCOMPLETE` means the modeled graph lacks evidence. A component shows a path to an unresolved lookup reachable past the manual stops. An unrelated lookup does not invalidate its local coverage. |
| Cycle safety | `STOPPED` requires matching stops in immediate and FIFO Fill replays covering every known internal edge. A repeated attachment gives `VIOLATION`. An unreached edge, including an early same-hash COST rejection, or disagreement gives `UNKNOWN`. `NO_KNOWN_CYCLES` describes an empty set of candidates. |
| Manual cut | `GAP` means a cycle survives `skipFull` alone. It can coexist with a stopped replay or an incomplete graph. Review the path before changing any flag. |

Each replay isolates a walk with reduced classes. For complex queries it
passes the projected result through ATT's resolved-result path. Hidden
categories, unmodeled fillers, live character filtering, cache interactions
between queries, concurrent branches and API timing remain outside the check.
The exit gate stays conservative. A stopped replay cannot certify an
incomplete graph or make it eligible for a baseline.

Database runs write `fill-<view>-<faction>.json` and `.md` under
`.contrib/Debugging/Graph/<database>/`. Read the local Mermaid witnesses
first. The version 1 `fillGraph` JSON also records the full modeled view,
including constructor counts, queries, missing targets and the state
endpoints of every typed edge. `--model FILE` checks only the supplied
finite graph and reports `NOT_REPLAYED` without running Lua. Run
[the #2808 example](../.contrib/src/FillGraph/tests/artifact.json) separately
from `--guards-only`.

```sh
python3 .contrib/src/FillGraph/check.py --model .contrib/src/FillGraph/tests/artifact.json
```

Expect `GAP` (exit 1). In a copy of the example, setting `reward.skipFull` to
true covers the cycle. Stopping `root` violates `requiredOpen`.

Keep a reviewed complete report separately. To compare every internal
edge, rerun the same scope and optional Item snapshot with `--baseline FILE`.
The comparison includes each endpoint's `hashContext`, secondary `objectID`
and OBJECT difficulty. Moved occurrences, changed queries or changed inputs
can require review even when both replays stop. Regenerate and review
baselines older than `fill.hashContextVersion = 2`. They can omit secondary
lookups and collapse a zero rank into an absent rank. Both ends of an
OBJECT edge require `objectDifficulty`. If the source also has `g` edges,
require `fill.objectChildrenChecked = true`. An older report could mistake a
previously suppressed lookup for a reviewed path. Older models still support
the static cut.

| Exit | Meaning |
| --- | --- |
| 0 | `COVERED` proves the modeled cut. `NO_NEW_GAP` allows previously reviewed components. |
| 1 | `GAP` or `NEW_GAP` calls for review. `VIOLATION` identifies a broken contract or repeated attachment. |
| 2 | `UNKNOWN` or invalid input. Inspect unresolved commands, missing edges and changed sites. A known cycle can still be listed. |

### What the three guards cover

| Guard | Where it works | Limits |
| --- | --- | --- |
| `skipFull` | [Fill entry][entry] checks the row and its [parent chain][parents]. [Traversal][guards] checks the current row. | A maintainer must set and preserve the flag at the right stage. A detached copy can lose it. |
| `FillData.Included` | A fresh table per Fill suppresses work for [selected rows that received content][included]. | Some rows bypass registration. A new Fill starts empty. |
| Ancestor hash | [`SkipFillingGroup`][guards] compares the hash along raw `parent` links. | Needs an intact chain. Both hash guards depend on matching keys. |

[`CreateHash`][hash] serves merging. `nomerge` adds a counter on
recomputation, while a [clone][clone] can retain a cached value.
Inherited difficulty can change. For the same encounter, creature lists
`{12, 345}` and `{123, 45}` both append `12345`. Labels can collide or
be absent. Keep merge behavior separate from the identity rules below.

An explicit `rank=0` is a variant. Lua treats zero as true, so ATT hashes
recipe 99 as `recipeID99.0` with that rank and `recipeID99` without it.
The projection retains `:rank:0` only for the explicit value.

The offline checker stores the following inputs in each affected state's
`hashContext`. Replay restores them on the Lua object and lets ATT compute
the hash. They never change the node used to recognize a return.

| Row | Inputs retained for replay |
| --- | --- |
| NPC or creature | Effective `difficultyID`, including inherited values. |
| Encounter | `npcID`, effective `difficultyID` and the first three creature IDs in order. `crs` takes precedence over `cr`. |
| Difficulty | Effective `instanceID`, otherwise `headerID`, then `symParent.instanceID`. |
| Header | Class list `c` in order and faction `r` or, if absent, the ordered `races` list. |

An empty object means no modifiers applied. `null` means the inputs could
not be reconstructed. Affected walks remain uncovered and cannot prove a stop.

### Verify `skipFull` offline

Use a finite model for each view and phase. Let `V` be the expansion
states, `E` the allowed steps, `R` the entries and `S` the states where
the flag actually stops Fill. Measure flags on constructed rows, including
copies and callbacks. Specify `requiredStop` and `requiredOpen` separately
from those observations. A dump alone cannot supply these rules.

```text
E_open = { (u, v) ∈ E | u ∉ S }
H      = reachable(R, V, E_open)
```

Remove outgoing steps from stopped states only in the model. Recompute
SCCs in H. Manual stops cover every reachable cycle exactly when H is
acyclic. Also require every `requiredStop` to belong to S and every
`requiredOpen` to be reachable in H and outside S. In a finite acyclic H, the longest
remaining path gets shorter on every step. If each step finishes and
schedules finite work, expansion terminates.

```mermaid
flowchart LR
    R["Entry"] --> B["B must stay open"]
    B --> A["A has skipFull"]
    A -.->|blocked| B
    B --> C["C"]
    C --> B
```

Stopping A leaves `R → B → C → B`. Try stopping C in the model, keep B
open and recheck every entry. Compare all internal edges with the
reviewed baseline. One example path can hide a new route.

- **Coverage gap.** A cycle remains under manual stops alone. Report the
  entry path and cycle, then replay with both hash guards enabled.
- **Failure.** A required stop is missing, a required path is blocked or
  the replay attaches children again at a repeated entity.
- **Unknown.** Transitions are missing, a flag is unknown or the check
  was interrupted.

### Rules for an expansion fix

| Concept | Use |
| --- | --- |
| Node identity | Compare `(type, ID, required variant)` on the current branch. Include the quest for objectives, the achievement for criteria and the NPC and quest for tracked NPC locations. |
| Edge type | Explain how the row was reached. `Cost` and `Reward` never change the identity of a returning item. |
| Expansion state | Combine identity, operation and relevant context to reuse work. Each waiting row still checks its own ancestors. |

Before copying, attaching or scheduling a child, check the active path
including the root. Omit an invalid link or show a legitimate repeat as
a separate leaf without children. Protect recursive copies and
[`AssignChildren`][assign] against a repeated Lua table along `g`, even
on anonymous headers. A [nested quest chain][nested] can create links
outside Fill. A shared child on another branch remains valid.

Keep the displayed path with detached and queued work. Inherited
[`sourceParent`][parent] may describe a different location. A request
owns its generation, depth limit and total work budget. Charge attempts,
copies and retries across frames. Yield to the Runner on the frame
limit. Mark exhausted requests partial and discard stale callbacks.
Release references on completion or cancellation.

### Acceptance tests for Fill

“Verified” describes the offline Lua 5.1 fixtures. The [hash control](../.contrib/src/FillGraph/tests/test_att.py)
reproduces one extra attachment in both immediate and FIFO mode. It
cannot establish an infinite loop in the game. Measure rows, queued
work, peak memory and worst frame time before setting runtime limits.

| Status | Fixture | Result |
| --- | --- | --- |
| Verified | Remove a required header flag on a test copy | Detect the omission despite hash protection, from above and from a fresh Fill below the header. |
| Verified | [World Quest reward loading][reward] | Stop while waiting, allow the immediate Fill and stop again before adding rewards. Check each reward separately. |
| Verified | Two quests each link from objective 1 to the other quest | Visit both objectives. Stop on the fourth step at the original objective. |
| Verified | Two achievements each link from criterion 1 via a `nomerge` item to the other achievement | Visit both criteria. Both replay modes detect a repeat attachment on step six and report `VIOLATION`. |
| Verified | Both achievements contain NPC 99 and link through `nomerge` items | Equal difficulties stop at step five. Changing just one allows another attachment at step six in both modes. A baseline cannot suppress the `VIOLATION`. |
| Verified | Both NPC difficulties change together, or one cannot be reconstructed | Matching new difficulties give `NEW_GAP` against the old evidence. An unreadable difficulty gives `UNKNOWN`. |
| Verified | Two Classic encounters share a journal ID and link through `nomerge` items | Identical object providers stop on step five. Changing one provider exposes a repeated attachment on step six in both modes. |
| Verified | An object provides an item whose `sym` selects the object | Different difficulties remove the edge. Matching difficulties restore it and give `NEW_GAP` against that baseline, or `VIOLATION` with `nomerge` on both rows. |
| Verified | A synthetic item selects quest 31 or Retail encounter 1626 through `sym` | Matching its provider to the row's secondary `objectID` gives `NEW_GAP`, or `VIOLATION` with two fresh hashes. Test both factions. |
| Verified | Objective 2 provides the quest's OBJECT match | Only a COST copy that dropped objective 2 can attach it again. Direct entry retains both objectives. |
| Verified | A cycle links two copies of recipe 99 with no rank | Adding `rank=0` on one side gives `VIOLATION` in both modes. Adding it on both sides stops but gives `NEW_GAP` against the original baseline. |
| Verified | Object 9 already contains item 5 and another copy of item 5 selects object 9 | Only `g` remains and the check returns `COVERED`. Replacing the child with item 6 gives `NEW_GAP`, or `VIOLATION` if object 9 has `nomerge`. |
| Verified | An unrelated objective contains the paying item | Exclude that branch from the purchase. Keep it on direct quest entry. |
| Verified | #2808 Cost and Reward control | An ordinary copy stops at the return. A fresh `nomerge` hash produces `reexpanded`. |
| Verified | Unmodeled entry | Report incomplete coverage. |
| Future goal | `A → B → A` with a fresh `nomerge` hash | Stop on the first return. Preserve the purchase and returning leaf. |
| Future goal | Two paths share a child or API lookup | Preserve both valid paths. Stop only the cyclic branch. Ignore a result after a rebuild. |
| Future goal | Variants, repeated headers or a header containing itself | Keep distinct children. Copying and parent assignment terminate even with the Parser checker disabled. |
| Future goal | Deep chain or wide acyclic graph | Stop exhausted work and drain the queue. |

[Back to contents](#contents)

## 5. Future runtime tracing

**Defer `/att graph`.** Consider a recorder when a real incident cannot
be explained from the matching build and offline replays. The commands
and formats below are proposals. The Parser checker works without them.

A cycle **built at runtime** can still be predictable from Parser inputs
and the view's rules. A **runtime-only cycle** requires a necessary edge
that only live data could supply. To confirm one, record the return to
an ancestor in game, the client build, ATT revision, settings and exact
input that supplied the edge. Check matching sources and derived lookups.
An API call, a late callback or an incomplete dump leaves that claim
unverified on its own.

A title lookup changes a label. [World Quests][world] can add or refine
rewards on a working copy. If the reward already exists in the build,
show one edge with both sources of evidence.

### Proposed capture and export

- Keep the first stopped path and count repeats independently of detailed
  recording. Store bounded scalar values only. Exclude live objects, player
  identifiers, chat, secret values and raw API payloads.
- Allocate the ring buffer only for detailed recording. Trial limits are
  2,048 events, 10 incidents and 64 nodes per saved path. Bound strings
  and total bytes too. Count overflow and keep snapshots when the ring
  overwrites events. Leave display filters unchanged.
- Format outside Fill. Stage only the latest explicitly saved UTF-8 JSON
  string in a separate `AllTheThingsGraphDebug` SavedVariables entry.
  Read the saved file as data only.

| Proposed command | Effect |
| --- | --- |
| `/att graph start` | Start a fresh event history and retain incident snapshots. |
| `/att graph stop` | Freeze events while keeping guards active. |
| `/att graph report` | Show a short copyable summary. |
| `/att graph export` | Show detailed plain text. |
| `/att graph export saved` | Stage JSON for the next reload or logout. |
| `/att graph clear` | Release captures and staged output. Preserve Session History. |

### Shared format and simulated example

Use the same version, typed node keys and directed edges in the
Parser Graph Dump and Runtime Graph Trace. Compare `(from, type, to)`
only when `dbRootFolder`, `phase`, `dataRevision` and `view` match.
Reject unsupported versions. Mark unknown or incompatible builds
unverified. Keep origins, conditions and multiple matches as evidence.
Validate endpoints and indexes. Indexes are local to each file.

In this **synthetic** MiniList fixture, request 5 waits on frame 20.
Callback 8 supplies the unresolved reward on frame 22.

```text
ATT MiniList | 1 cycle | request 5
Item 7
  Cost [ParserDB] -> Quest 42
  Reward [GameAPI] -> Item 7 (already on this path)
Kept the reward visible. Stopped expanding Item 7.
```

```mermaid
flowchart LR
    item["Item 7"] -->|Cost - ParserDB| quest["Quest 42"]
    quest -.->|Reward - GameAPI| item
```

<details>
<summary>Proposed dump for the MiniList view (JSON)</summary>

```json
{
  "schemaVersion": 1, "kind": "parserGraph",
  "dbRootFolder": "Example", "phase": "test", "dataRevision": "example-1",
  "view": "minilist", "mode": "Full", "complete": true,
  "nodes": ["itemID:7", "questID:42"],
  "edges": [
    {"from": "itemID:7", "type": "Cost", "to": "questID:42", "origin": "ParserDB", "field": "cost"}
  ],
  "unresolved": [{"from": "questID:42", "type": "Reward"}],
  "components": [["itemID:7"], ["questID:42"]],
  "findings": []
}
```

</details>

<details>
<summary>Matching trace with the simulated callback (JSON)</summary>

```json
{
  "schemaVersion": 1, "kind": "runtimeTrace",
  "dbRootFolder": "Example", "phase": "test", "dataRevision": "example-1",
  "view": "minilist", "complete": true, "droppedEvents": 0,
  "attVersion": "example", "clientBuild": "test",
  "nodes": ["itemID:7", "questID:42"],
  "edges": [
    {"from": "itemID:7", "type": "Cost", "to": "questID:42", "origin": "ParserDB"},
    {"from": "questID:42", "type": "Reward", "to": "itemID:7", "origin": "GameAPI"}
  ],
  "requests": [
    {"id": 5, "generation": 2, "root": "itemID:7", "window": "MiniList"}
  ],
  "events": [
    {"seq": 1, "frame": 20, "request": 5, "node": "itemID:7",
     "operation": "ExpandCosts", "decision": "expand"},
    {"seq": 2, "frame": 20, "request": 5, "node": "questID:42",
     "parentSeq": 1, "edge": 0, "operation": "LoadRewards", "decision": "wait", "callback": 8},
    {"seq": 3, "frame": 22, "request": 5, "node": "itemID:7",
     "parentSeq": 2, "edge": 1, "operation": "ExpandCosts", "decision": "leaf",
     "callback": 8, "reason": "cycle", "ancestorSeq": 1}
  ],
  "incidents": [
    {"request": 5, "reason": "cycle", "decision": "leaf", "count": 1,
     "pathEdges": [0, 1], "ancestorDepth": 0, "truncated": false}
  ]
}
```

</details>

**Acceptance.** Follow `parentSeq` within a request. A snapshot's
`pathEdges` preserves the path if the root event expires. Count
`droppedEvents`, flag shortened paths as `truncated` and set `complete`
to false on any loss. Show gaps explicitly. A complete trace covers
only the captured requests. Omit `events` when recording was off.

Check that text and JSON agree, reordering edges with remapped indexes
preserves the match, and a revision mismatch prevents it. A title alone
adds no edge. Clearing the trace must release its storage.

[Back to contents](#contents)

[pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/2846
[integrity]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Framework/Framework.Processing.cs#L490-L508
[references]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Framework/Framework.Processing.cs#L4610-L4630
[ids]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/lib/Table.lua#L20-L45
[reverse]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Framework/Framework.Processing.cs#L2529-L2536
[tarjan]: https://epubs.siam.org/doi/abs/10.1137/0201010
[missing]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L2087-L2122
[threshold]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Framework/Framework.cs#L1526-L1528
[mixed]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Holidays.lua#L8385-L8400
[diagnostic]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L1028-L1046
[alternate]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L2048-L2058
[tracking]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L2066-L2086
[chain]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L3143-L3177
[quests-pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/2844
[high]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L79203-L79204
[storm1]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L91823
[storm2]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L91867
[bastion]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L106061-L106079
[azure]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L120946-L120966
[zero]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L121181
[five]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/Standard/Categories/Zones.lua#L142590
[library]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/db/VanillaSOD/Categories/SeasonOfDiscovery.lua#L120
[books]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/.db/season%20of%20discovery/Season%20of%20Discovery.lua#L837-L862
[debug]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Framework/Framework.cs#L3828-L3839
[export]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/.contrib/src/Parser/Program.cs#L805-L822
[artifact-issue]: https://github.com/ATTWoWAddon/AllTheThings/issues/2808
[entry]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Modules/Fill.lua#L705-L725
[parents]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/base.lua#L280-L286
[guards]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Modules/Fill.lua#L555-L577
[included]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Modules/Fill.lua#L511-L524
[hash]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/base.lua#L69-L123
[clone]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/base.lua#L588-L614
[assign]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/base.lua#L154-L167
[nested]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L3452-L3505
[parent]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/base.lua#L135-L138
[reward]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/Classes/Quests.lua#L3767-L3791
[world]: https://github.com/ATTWoWAddon/AllTheThings/blob/bc02c7515242fd7a4aa7af406eff99b789809611/src/UI/Windows/World%20Quests.lua#L34-L50
