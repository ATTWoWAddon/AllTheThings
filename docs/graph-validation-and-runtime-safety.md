# ATT graph validation and runtime safety

**English** · [繁體中文](graph-validation-and-runtime-safety.zh-TW.md)

**Design proposal.** This document describes proposed checks, diagnostic
commands and acceptance tests. Most source links use [`04c4527d33`][baseline].
The gear set and World Quests replays in chapter 1 use [`13ce77c928`][replay-revision].
The [offline Fill audit](#what-the-offline-audit-found) uses later snapshots.
The #2808 reconstruction in chapter 5 uses the reported build (`ae961bd`).

## Introduction

Suppose a player opens an item in the minilist. A quest consumes that
item and awards it again. The player should see the reward. If ATT
expands it as a fresh item, the same quest appears again, and the list
can grow without end.

**Show the reward and stop expanding that branch.** The same item can
still appear under another quest. This rule keeps the list usable even
when every relationship in the database is correct.

- **Before export**, the Parser checks the whole build. Its graph
  checker is read-only. A cycle alone cannot establish that the data
  is wrong. Maintainers review the evidence and decide whether the
  data matches the game.
- **In game**, the addon checks each branch as it builds the UI.
  This guard must work even if the offline check never ran or the
  Game API supplies a new relationship later.

Maintainers can also [verify the manual Fill stops offline](#formal-verification-of-skipfull)
against the rules for a particular view. No check needs extra fields or
files in the shipped database.

## Table of contents

| Chapter | Jump to |
| --- | --- |
| [1. From a graph to a tree](#1-from-a-graph-to-a-tree) | [Cycle classification](#why-att-needs-both-checks) · [Quest data sources](#what-the-game-api-adds) · [Lua replays](#what-the-lua-replays-showed) · [Node identity](#node-identity-edge-type-and-expansion-state) · [Hash limits](#limits-of-the-existing-hash) |
| [2. Checking a build before export](#2-checking-a-build-before-export) | [Parser checks](#offline-validation-in-the-parser) · [Validation modes](#validation-modes) · [Human review](#how-maintainers-review-a-finding) |
| [3. Expanding a branch safely](#3-expanding-a-branch-safely) | [Three guards](#what-the-three-fill-guards-cover) · [Verify `skipFull`](#formal-verification-of-skipfull) · [Audit results](#what-the-offline-audit-found) · [Shared paths](#in-game-expansion) · [Guard checks](#check-before-recursive-work) · [Work across frames](#keep-the-limits-across-frames) |
| [4. Collecting diagnostic data](#4-collecting-diagnostic-data) | [Parser dump](#parser-memory-and-debug-dumps) · [Runtime trace](#in-game-runtime-graph-trace) · [Commands](#getting-a-report) · [Plain text](#plain-text-in-game) · [Export](#copying-and-saving-a-capture) |
| [5. Investigating a cycle](#5-investigating-a-cycle) | [Matching rules](#matching-dumps-and-traces-offline) · [Delayed reward](#a-reward-that-arrives-two-frames-later) · [Markdown and Mermaid](#offline-reports-in-markdown-and-mermaid) · [Acceptance tests](#rollout-and-acceptance-tests) |

## 1. From a graph to a tree

A quest or item is a **node**. A relationship such as a cost or reward
is a directed **edge**. Together they form a **graph**. Each ATT view
follows a particular set of edges to build a **tree** of rows.

A node can appear on two different branches without forming a cycle.
A **cycle** occurs when a path leads back to a node already on that path.

### Why ATT needs both checks

A **cycle built at runtime** describes what the UI does. As Lua
attaches rows, a branch can reach the same entity twice. The cycle's
classification depends on whether the Parser could predict that path
from this build's inputs and the rules for this view.

- **Parser-detectable cycle.** Every edge is present in the inputs or
  can be derived from them. The UI may still create the rows on demand.
  Both [reported incidents](#two-incidents-in-att) fall into this category.
- **Runtime-only cycle.** At least one necessary edge depends on
  information available only in game. The Parser should mark that
  input as unresolved. The addon should check the edge when it arrives.

Either kind can appear in a runtime trace. An API call, a late callback
or an edge missing from an incomplete dump cannot settle the question.
[Check the evidence](#matching-dumps-and-traces-offline) before assigning
a classification.

#### Two incidents in ATT

**[Quest prerequisites in #2844][quests-pr].** Quests 3522 and 4112
each listed themselves as a prerequisite. With Nested Quest Chains,
the chain header became its own child. The PR reproduced a stack
overflow in `AssignChildren` under Lua 5.1. The Parser can flag these
self-references for review. The UI must also prevent a header from
becoming its own child.

**[Restored Artifact in #2808][artifact-issue].** A player reported
memory growing from about 600 MB to over 6 GB when opening the minilist.
The [Fill fix][fill-fix] describes a path through a crate, fragments,
a pristine item and its quest back to Restored Artifact. For Pristine
Branding Iron, the [five edges](#restored-artifact-in-the-generated-database)
were already in the reported build. The Parser can flag this path.
The addon should keep the reward visible and stop expanding that occurrence.

#### What the Game API adds

The [Retail build][retail-json] loads quest JSON. The
[offline harvester][harvest-rewards] puts fixed and selectable item
rewards in `g`. The [Parser merges quests by ID][quest-merge]. For
quest 31793, both [`questDB.json`][quest-json] and the
[generated quest][quest-2808] list item 87399 before login.

| In-game lookup | Effect on the graph |
| --- | --- |
| [`quest.name`][quest-fields] | The [title lookup][quest-title] can call `RequestLoadQuestByID(id)` on a cache miss. This updates a label without registering a quest object for rewards. |
| [Objective text][objective-text], [progress][quest-progress], [completion][quest-state] and [time remaining][quest-timer] | These values can affect display, filtering and whether an existing provider counts as a cost. They do not supply a reward. |
| [Quest Tracker][tracker-log] | The game supplies quest IDs and log headers. The tracker looks up [follow-up quests][tracker-next] in ATT using `sourceQuestID`. |
| [World Quests map][world-map] | The client supplies active quests and coordinates. The window can attach a quest to a map. |
| [World Quests rewards][world-rewards] | `TryPopulateQuestRewards` reads [item links][rewards] and [currencies][currencies] and [merges them with ATT data][merge-rewards] on a working copy. This can add a child or refine one already present. |
| [Debugger quest dialogs][debug-dialog] | Session History can record fixed and selectable items, spells or recipes, currencies, objectives and quest providers in [`AllTheThingsDebugData`][session-history]. These records belong to the Debugger. |

The [quest data callback][callback] retries reward population only for
a quest object waiting in `QuestsToPopulate`. The corresponding calls in
[List][list-rewards] and [quest popouts][popout-rewards] are commented out.
A callback alone does not tell us where a relationship first appeared.

#### What the Lua replays showed

**The investigation did not confirm a runtime-only cycle.** These
offline tests ran ATT code under Lua 5.1 with simulated API responses.
No responses were captured from a WoW client.

**Gear sets.** When a player [opens a popout][popout-event],
[the gear set handler][gear-sets] calls `C_TransmogSets.GetAllSets`,
`GetVariantSets` and `GetAllSourceIDs`. It uses each membership twice,
first to find the sets for a source, then to list each set's members.
The handler also lists the original source when it finds a match.

For [Arcanist Crown][crown-source] (item 16795), the path through
[Arcanist Regalia][regalia] was
`sourceID:6880 → setID:910 → sourceID:6880`.
The [Retail membership row][crown-membership] already pairs 910 with
6880. A checker can derive both directions from that [Parser input][set-input]
and the popout rules. **Lua built the cycle at runtime, and the Parser
could predict it before export.**

The handler [cloned the source][gear-clone]. The two rows for 6880
had the same identity but different Lua tables. Following `g` never led
back to the original table. [Fill][replay-skip] stopped at the set
because the handler set `skipFull = true`. Removing the flag on a test
copy let Fill reach the members, where the ancestor hash check stopped
the repeated source. Neither run expanded indefinitely.

**Comparing two snapshots.** Each run used one generated Retail source
row as the only cache hit. The test triggered `OnNewPopoutGroup` with
set and variant responses derived from either the [Retail][retail-sets]
or [PTR][ptr-sets] CSV files. The table lists the set IDs that led
back to each source.

| `sourceID` | Retail 12.1.7.71401 | PTR |
| --- | --- | --- |
| [6880][crown-source] | [910][crown-membership] | 910 |
| [64642][decapitator-source] | None | [6278][decapitator-ptr] |
| [169412][shawl-source] | [2465][shawl-cosmic], [2578][shawl-eternal] | 2465, 2578, [2407][shawl-ptr] |
| [180250][splitter-source] | None | [6284][splitter-ptr] |

Seven source rows across these four IDs, two snapshots and two Fill
modes (immediate and scheduled) gave 28 runs. Fill never expanded a
returning source again.

For Eternal Gladiator's Splitter (item 192283), only the PTR input
produced `sourceID:180250 → setID:6284 → sourceID:180250`.
This shows how a version mismatch can change a path. The CSVs cannot
establish which sets a player's client returns. For example, [set
6278][set-6278] has the [`DoNotDisplay` bit][display-flag] that the
[Parser checks][set-flags].

**World Quests.** Once reward data is ready,
[`TryPopulateQuestRewards`][reward-order]
fills the quest and restores `skipFull = true` before adding API rewards.
The [quest update][reward-dgu] requests [another Fill][reward-update],
which [stops at the quest][fill-entry].

Four simulations paired an item or currency with an immediate or delayed
response. With no cached reward matches, all four attached the reward.
Fill never descended into it. These probes did not cover merges with
existing reward subtrees or reproduce a Cost → Reward loop.

#### When the game supplies the last edge

Consider a **synthetic test** for the guard. Give the test a known
cost, leave the reward unresolved and supply it in a later callback.
The test deliberately supplies an edge missing from the build. It models
a guard decision independently of #2808 and the World Quests replays.

```text
ATT data     Item A  ── used by ──► Quest B
Game API     Quest B ── rewards ──► Item A

UI           Item A
             └── Quest B
                 └── Item A   (reward shown, expansion stops)
```

The [worked example](#a-reward-that-arrives-two-frames-later) follows
this test across two frames.

### Node identity, edge type and expansion state

The Parser and the addon should agree on what a node represents. The addon
can derive that identity from fields it already loads. Use the same test
cases in C# and Lua.

| Concept | Question | Example |
| --- | --- | --- |
| **Node Identity** | Which entity did we reach? | Item A, identified by type, ID and any variant needed to distinguish the record. |
| **Edge Type** | How did we get here? | Quest B rewards item A. The incoming edge is `Reward`. |
| **Expansion State** | What work would run next? | Look up purchases that cost A in the current view. The operation is `ExpandCosts`. |

#### Where the branch ends

In the [item and quest example](#when-the-game-supplies-the-last-edge),
the root and the reward have the same node identity. If the incoming
edge were part of that identity, `(A, Root)` and `(A, Reward)` would compare
unequal. ATT could start another trip around the loop before recognizing
a repeat.

| Candidate | Incoming edge | Action |
| --- | --- | --- |
| Item A | None, this is the root | Look up what consumes A. |
| Quest B | `Cost` | Look up B's rewards. |
| Item A | `Reward` | A is already on this path. Show the reward as a leaf and skip `ExpandCosts`. |

Use **node identity** for the ancestor check. Keep the edge type for
diagnostics and for deciding how to display a stopped link. Use
**expansion state** to deduplicate work within a request. It combines
node identity, the operation and the context that affects its results,
such as the active filters. Two rows may share a lookup, but each must
check the returned children against its own ancestors. A different
operation alone never authorizes another descent into an ancestor.

#### Choosing a stable key

Start with `(type, ID)` within a build. Quest 42 and item 42 are distinct.
Use the owning quest and objective index for a [quest objective][objective],
and the owning achievement and criterion ID for a criterion. Preserve an
item modifier when it distinguishes variants with different outputs.
Capture these values before queuing work. Exclude the incoming edge,
operation, depth, request ID and full path from node identity. A key
that grows with the path would make every return look like a new node.

The [Mote of Nasz'uro entries][motes] illustrate why a bare NPC ID can
also be too broad. NPC 205876 appears at several locations, including
two tracked by quests 76182 and 76183. Use the pair `(npcID, questID)`
to distinguish those locations. The NPC name lookup can use the NPC ID
alone.

#### Limits of the existing `hash`

ATT uses [`CreateHash`][hash] for [merging rows][merge] and already
compares hashes in [`SkipFillingGroup`][skip]. Preserve the existing merge
rules. Only reuse a hash for the ancestor check if copies of the same
node always match and distinct nodes always compare unequal.

| Case | What can go wrong |
| --- | --- |
| `nomerge` and cloning | `nomerge` adds a counter each time ATT computes a hash. [`CreateObject`][clone] skips [the cached hash][skip-hash] when copying fields. [`CloneClassInstance`][class-clone] can copy an already cached value. A repeat can escape detection depending on the copy path and when the hash was first read. |
| Inherited difficulty | NPC and encounter hashes can depend on [inherited values][relative]. A cached hash can retain the previous difficulty after reparenting, while a fresh copy can compute a different value. |
| Ambiguous encoding | For the same encounter, `crs = {12, 345}` and `crs = {123, 45}` both append `12345`. This synthetic collision shows why key components need explicit boundaries. |
| Repeated headings | Two Rewards headers can share a hash and contain unrelated children. Treat a purely structural header as a row without an entity key. |
| Missing identifiers | `CreateHash` can fall back to display text or return no value. Labels can repeat or change with the locale. |

If a stable key is unavailable, skip the semantic comparison for that row.
Continue checking its descendants against earlier ancestors. Always check
Lua table identity on the active chain of `g` children, even for anonymous
rows, and apply the depth and work limits. A table can contain itself,
while two different tables can represent the same entity.

[Back to contents](#table-of-contents)

## 2. Checking a build before export

Suppose two quests each list the other as a prerequisite. If both
requirements are mandatory, neither quest can start. If one quest
accepts an alternative, the player may still have a way in. The Parser
needs both the path and the rules that apply to it.

### Offline validation in the Parser

Run the graph pass near the end of [`DataIntegrityAnalysis`][integrity],
after processing the selected flavor and release phase. Record the source
and target keys, relation, conditions and originating field for every edge.
Include the source file when available.

**The checker must never rewrite the database.** It may build its own
graph in memory and emit diagnostics. It must leave the source files,
the resolved records passed to the exporter and the generated files in
`db/` untouched. Even for a direct self-reference, never remove, redirect
or suppress an edge to make validation pass. Only the normal exporter
writes the generated database.

#### Choose edges by the question being asked

**Quest prerequisites.** Follow `quest → prerequisite` through
`sourceQuests`. The Parser [derives `nextQuests`][next-quests] in the
opposite direction. Including both would turn an ordinary two-quest chain
into a cycle. Report a quest that requires itself. For longer cycles, check
which prerequisites must hold together. With [`sqreq`][requirements] set
to one, a quest that accepts B or C may still be reachable through C even
if B requires that quest.

**UI expansion.** Follow the edges a specific view can actually expand.
For example, a cost lookup can lead from an item to a purchase, and a
reward can lead back to the item. Include providers, source references and
symbolic references only where that view follows them. Record unresolved
API inputs as unknown. A cycle in this view identifies a runtime test case.
It does not by itself justify deleting a relationship.

#### Find and explain cycles

Use [Tarjan's algorithm][tarjan] to group mutually reachable vertices into
strongly connected components (SCCs). For a graph with V vertices and E
edges, the SCC pass takes `O(V + E)` time. A component contains a cycle
if it has multiple vertices or a single vertex with a self-loop.

Collapsing each component produces a directed acyclic graph (DAG). A node
in that DAG can still have several parents. Choosing a spanning tree would
drop some of those paths, so the Parser should preserve the original
relationships for the UI.

For each cyclic component, emit one concrete cycle with labeled edges and
the build context. Enumerating every possible cycle can be much more
expensive than finding the components. Classify proven, unavoidable
prerequisite cycles as errors. Flag conditional cases for review and keep
legal exchanges as diagnostics. Even when a validation rule stops a build,
the checker must leave the data intact.

#### Validation modes

| Proposed mode | When to run | Scope |
| --- | --- | --- |
| Fast | Each build | Check direct self-references alongside [existing reference checks][reference-checks]. |
| Full | CI or a full build | Analyze SCCs per view and classify findings by dependency rules. |
| Deep | Explicit offline run | Simulate selected roots and settings with bounded work. Measure depth, fan-out and repeated expansion, including acyclic cases. |

Give the offline simulations their own time and memory limits. Report an
interrupted simulation as incomplete.

### How maintainers review a finding

In [#2844][quests-pr], the checker could have shown that quest 3522
listed itself as its own prerequisite. Deleting the self-link would
lose the prerequisite entirely. The evidence in the PR identifies 3521
as the intended value of `sourceQuest`. The cycle alone cannot supply
that ID.

Trace the reported path back to the source fields. For a runtime incident,
[compare the trace with the dump](#matching-dumps-and-traces-offline) to
see which edges were predictable before export. A maintainer reviews the evidence
and decides how to proceed.

- **Confirmed data error.** Correct the source data in a separate change.
  Rerun the checker for the same flavor, phase and view. Verify the
  intended relationship and check that unrelated paths still work.
- **Correct data.** Preserve the relationships. Use the path as a runtime
  test and fix any unsafe expansion in the addon.
- **Insufficient evidence.** Leave the data unchanged and record what
  the reviewer still needs to verify.

[Back to contents](#table-of-contents)

## 3. Expanding a branch safely

Before expanding a row, check whether the node is already an ancestor
on the current branch. Apply this rule to both kinds of cycle. Stopping
one branch must leave other branches and future requests free to follow
the same relationship.

### What the three Fill guards cover

A list can finish loading even when a maintainer forgets to set
`skipFull`. Either hash check may have stopped the branch. Test the
flag in isolation offline and keep all three guards enabled in game.

| Guard | Where it stops work | What it can miss |
| --- | --- | --- |
| `skipFull` | [At entry][audit-entry], `FillGroups` checks the row and its [direct parent chain][audit-parents]. During traversal, [`SkipFillingGroup`][audit-guards] stops at a flagged row. Existing children can remain visible. | Code must set or preserve the flag on the right row at the right time. A detached copy or a different entry point can lose the protection. |
| `FillData.Included` | A [new table per Fill][audit-entry] suppresses repeated work across branches for [selected rows that received content][audit-guards]. | A new request starts empty. Some rows, including forced fills, bypass registration. A changed or absent hash cannot match an earlier entry. |
| Ancestor hash | [`SkipFillingGroup`][audit-guards] walks raw `parent` links and stops at a matching hash on this branch. | It needs an intact parent chain and a stable hash. Both hash checks share the [same failure modes](#limits-of-the-existing-hash), including collisions that hide valid rows. |

For example, [`BuildCost`][audit-header] marks the popout's Cost header.
The [`COST` filler][audit-purchases] follows purchases on a separate path.
In [World Quests][audit-quest], the flag stays set while waiting for data,
clears for one immediate Fill and returns before the API rewards are added.
Inspecting the final value alone would miss an error in that sequence.

### Formal verification of `skipFull`

**Can any allowed entry still reach a cycle with only the manual stops
in effect?** A Parser dump supplies relationships. The offline checker
also needs the view's expansion rules, entry points and the effective
flag at each step. Keep this information outside the shipped DB.

For a finite model, let `V` contain the expansion states, `E` the possible
next steps, `R` the entry states and `S` the states where `skipFull` applies.
A root and a returning reward can have different permitted actions while
sharing one [node identity](#node-identity-edge-type-and-expansion-state).

```text
E_open = { (u, v) ∈ E | u ∉ S }
H      = the part of (V, E_open) reachable from R
```

Keep stopped rows and their incoming edges. Remove their outgoing steps
only in the model. **The stops cover every reachable cycle exactly when
H is acyclic.** With every state as an entry, this checks whether S is a
directed feedback vertex set. With selected entries, a stop can also
block the only route into a cycle.

A maintainer specifies which states must stop (`requiredStop`) and which
must remain reachable and open (`requiredOpen`) for each view and phase.
Read the actual flags from the rows built by ATT. Deriving the requirements
from those same flags would let a missing assignment pass unnoticed.
For a complete model, require all three conditions.

- H is acyclic.
- Every `requiredStop` state belongs to S.
- Every `requiredOpen` state is reachable in H and outside S.

```mermaid
flowchart LR
    R["Entry"] --> B["B must stay open"]
    B --> A["A has skipFull"]
    A -.->|blocked| B
    B --> C["C"]
    C --> B
```

A, B and C originally formed one SCC. Stopping A still leaves
`R → B → C → B`. Recompute SCCs **after** applying the stops. Report an
entry path and a cycle for each remaining cyclic component, including
self-loops. If B must stay open, try stopping C and check every entry
again. A proposed stop is for human review. Never rewrite the DB or
disable every occurrence of an item ID.

The checker should distinguish three findings.

- **Coverage gap.** A reachable cycle remains under `skipFull` alone.
  Replay the path with the other guards enabled.
- **Rule violation.** A required stop is missing, a required path is
  blocked or the replay attaches children again at a repeated entity.
  Check required stops even if another guard would hide the omission.
- **Unknown.** Missing transitions, unknown flags or interrupted runs
  prevent a clean result. A new entry needs its own test.

For a passing model, record the longest remaining path length at each
reachable state. This nonnegative integer decreases on every open step.
If each action finishes and schedules finite work along modeled edges,
expansion must end. A finite path could still expand one row too many.

### What the offline audit found

A separate Lua 5.1 and Python prototype tested [`e02283b042`][audit-revision].
A repeat on [`ae5b0e692d`][audit-repeat] gave the same counts and outcomes.
The prototype used Kosaraju's algorithm for the SCC check. This proposal
adds no checker to ATT or CI.

**Manual stops.** All 92 checks passed. The prototype tested 23 header
and window scenarios in immediate and queued modes. It checked descent
from the parent and a fresh Fill on a test child below the header.
Clearing the flag on the test header allowed both paths to proceed.
Another 46 checks covered changes of state, including popout copies
and reward loading.

Changing one use of `skipFull` at a time in temporary source copies
triggered a test failure at all 31 sites, including 24 assignments of
`true`. A separate scan compared known Fill calls, filler registrations
and window handlers with a list of expected entries. A text scan can
miss aliases, indirect calls and new branches inside an existing handler.

An independent transitive closure check agreed with the SCC results
on 12,288 cases across all 512 directed graphs on three states,
eight flag combinations and three choices of entry.

**Generated data.** The scan kept each direct item, currency and quest
occurrence separate in 18 Standard category files. It followed direct
`g` children and [reverse lookups for `cost`, `qss` and `providers`][audit-index].
It treated every occurrence as a possible entry. None carried a direct
`skipFull` flag. Headers created by the UI were tested separately.

| Observation | Result |
| --- | --- |
| Data projection | 93,972 rows and 80,567 possible steps. |
| Cycles left by `skipFull` alone | 71 cyclic SCCs containing 512 rows. None of those rows had `nomerge`. |
| Replay with all three guards | 1,244 paths, each run immediately and with a FIFO queue. Each mode reached all 1,660 internal edges of those components. |
| Where Fill stopped | In each mode, 200 paths stopped on returning to the start and 1,044 stopped at an earlier repeated entity. No repeat attachment occurred in 2,488 runs. |

**The 71 components show gaps in manual coverage.** None of the tested
paths established a runtime-only cycle. The replays ran
ATT's `FillGroups` and `COST` with simplified classes and simulated game
inputs. Each replay isolated one path. Other combinations of paths,
filters, variants and fillers remain untested.

#### Which guard stopped Restored Artifact

The prototype reconstructed the [five steps in #2808](#restored-artifact-in-the-generated-database)
using the audit revision's [crate][audit-crate], [craftable][audit-iron]
and [quest][audit-reward]. The root and returning reward both represent
item 87399. No row on this path set `skipFull`. The test recorded whether
the reward attached crate 117387 again.

| Hash checks enabled | Change to the reward copy | Crate attached again |
| --- | --- | --- |
| Both | None | No |
| Ancestor only | None | No |
| `Included` only | None | No |
| Neither | None | Yes |
| Neither | Set `skipFull` | No |
| Both | Set `nomerge` | Yes |

**Either hash check sufficed while the key stayed stable.** Only the
first row used the unmodified setup. In the last test, the
[unique counter][audit-counter] gave the reward `itemID87399__1` while
the root kept `itemID87399` in the immediate run. Both comparisons missed
the return. The probe measured only the first extra attachment.
This synthetic case cannot establish unbounded expansion, a runtime-only
cycle or the player's original event sequence.

If the view requires the original item to expand, the candidate stop is
the returning reward copy. Applying it to the root would hide the very
purchase the player opened the list to see.

### In-game expansion

Keep the [layered breadth-first Fill and window Runner][runner]. Opening
a window or tooltip must never trigger a database-wide graph scan.
Keep the existing checks in place. Use the offline results to decide
where the addon needs a stronger check before it expands a row.

Consider two paths, `A → B → D` and `A → C → D`. Both occurrences of D
are valid. If D links back to A, stop that link on each path. The cycle
guard must leave the sibling path available even when the view chooses
to reuse work or suppress duplicate detail.

### Check before recursive work

All three guards run inside Fill. They cannot prevent a quest header
from becoming its own child during construction, as in [#2844][quests-pr].
Some recursive work also happens before the next Fill check. The
[cost filler][costs] can call [`CreateObject`][clone], which recursively
copies children. Quest mapping has a [backtrace check][backtrace], but
the [nested quest builder][nest-quests] attaches groups outside the
ordinary Fill loop. [`AssignChildren`][assign] follows `g` recursively
once those links exist.

The proposed shared guard would cover Fill, quest chains and API reward
handling. Check each candidate before cloning, attaching or scheduling it.

1. **Check the request.** Reject stale work and check the depth and work
   limits. Charge for the attempt before allocating a row. Repeat the
   check inside broad loops and recursive copies so a single queued call
   cannot bypass the budget.
2. **Check the current path.** Compare the candidate's node identity with
   the ancestors on this branch, including the root. On a repeat, omit an
   invalid link or keep a separate leaf for a legitimate reward. A leaf
   has no copied subtree and schedules no further expansion.
3. **Protect the child links.** Never attach a live ancestor table. When
   copying a subtree or assigning parents, track table identity on the
   active path through `g`. Reject a repeated table before descending or
   overwriting its parent. Give each displayed copy its own parent link.

Use a depth-limited walk of raw `parent` links where they represent the
displayed path. [`sourceParent` can supply inherited context][parent]
from another location. For detached candidates and queued work, carry a
link to the previous path entry. Siblings can share the prefix. Walking
a bounded path costs `O(depth)` per candidate and avoids copying an
ancestor set for every row.

### Keep the limits across frames

One root request owns its work counters and a generation ID. Each queued
branch carries its path and a reference to that request. A delayed API
result must resume the same branch with the remaining budget. Discard it
if the user closed or rebuilt the view. Release pending references when
the request finishes or is cancelled.

The [quest loader][loader] coalesces requests by quest ID. Keep the path
with each waiting row even when several rows share one API lookup. If a
quest rewards A, that edge closes a cycle under `A → Quest` and can still
expand under `B → Quest`. Caching the cycle decision by quest ID would
give one of those rows the wrong result.

| Limit | When reached |
| --- | --- |
| Branch depth | Mark the branch partial and stop descending, including through anonymous groups. |
| Total work per request | Stop creating rows and scheduling continuations. Mark the result partial. Count attempts, clones and retries across frames. |
| Time per frame | Yield eligible work to the Runner and resume with the same counters. |

A frame budget can spread an endless expansion over many frames. The
request limit bounds total work even when every frame stays within its
budget.

[Back to contents](#table-of-contents)

## 4. Collecting diagnostic data

The Parser dump describes the relationships available to a view.
The runtime trace records what happened in a particular window.
A [shared JSON format](#matching-dumps-and-traces-offline) lets maintainers
compare both reports offline without loading the full graph into the game.

| Detail | Parser Graph Dump | Runtime Graph Trace |
| --- | --- | --- |
| Question | Which relationships can this build follow? | Which path did ATT try to expand, and why did it stop? |
| Coverage | All known nodes and edges in one view | Incident snapshots and, when enabled, recent events |
| Source | Resolved build data with unresolved inputs listed separately | Observed relationships from ATT and the Game API |
| How to get it | Enable Parser debug mode for the build. | Inspect an incident or record a reproduction, then export it. |

Tools read the versioned JSON dump or trace. Players can copy
[plain text](#plain-text-in-game). For each problem, maintainers can
turn the JSON into a
[Markdown report with a Mermaid diagram](#offline-reports-in-markdown-and-mermaid).
Both formats reuse the captured evidence without adding a second event
history or changing the shipped DB.

### Parser memory and debug dumps

Keep the graph in Parser-owned collections, separate from the records
passed to the Lua exporter. A full analysis stores each node once and
each directed edge once, using `O(V + E)` space for the graph. Release
these collections after analysis and any requested dump. Keep all extra
graph keys, edge indexes and SCC membership out of `db/`. The client
derives keys on demand. It retains active paths, request state and a
bounded diagnostic history. It never loads the offline graph.

#### When to write the dump

**When [Parser debug mode][debug-mode] is enabled, write the graph itself**
to `.contrib/Debugging/Graph/<dbRootFolder>/<view>.json`. This proposed
file lives alongside [Parser diagnostics][debug-output] and outside the
[packaged database][packaging]. Include every node and edge in the
selected view, even when there are no findings. Fast mode can skip
building the graph unless a dump is requested. Include components only
when the selected mode computes them.

Write the snapshot as soon as analysis finishes. The Parser can
[return on a processing error][export-order] before the usual debug
export, precisely when a developer needs the offending graph. Set
`complete` to false if analysis was interrupted. A completed check can
still report validation errors.

#### Reading a self-reference in the dump

Use flat node and edge lists. The [existing JSON diagnostics][masked-links]
mask recursive `g` and `__parent` links. Referencing nodes by stable keys
preserves back edges, self-loops and shared targets without recursively
serializing the object tree. Include conditions and provenance when
available. Record unresolved inputs separately so an unknown API reward
cannot appear as an observed edge.

In this synthetic example, quests 42 and 43 both require quest 42.
Only the first edge returns to its own starting point. The finding
selects it with `"cycleEdges": [0]` because edge indexes start at zero.

<details>
<summary>View the Parser Graph Dump for quests 42 and 43 (JSON)</summary>

```json
{
  "schemaVersion": 1,
  "kind": "parserGraph",
  "dbRootFolder": "Example",
  "phase": "test",
  "dataRevision": "example-1",
  "view": "prerequisites",
  "mode": "Full",
  "complete": true,
  "nodes": ["questID:42", "questID:43"],
  "edges": [
    {"from": "questID:42", "type": "Prerequisite", "to": "questID:42", "origin": "ParserDB", "field": "sourceQuests"},
    {"from": "questID:43", "type": "Prerequisite", "to": "questID:42", "origin": "ParserDB", "field": "sourceQuests"}
  ],
  "unresolved": [],
  "components": [["questID:42"], ["questID:43"]],
  "findings": [{"severity": "error", "cycleEdges": [0]}]
}
```

</details>

#### Keeping output reproducible

Sort nodes, edges, components, their members and findings by stable keys.
Break ties with relation, conditions and source location. Choose example
cycles in that order and assign edge indexes after sorting. Omit timestamps,
allocation counters and machine-specific paths.

The dump can grow with the graph. Enabling it must leave every generated
Lua file under `db/` byte-for-byte identical for the same successful build.

### In-game Runtime Graph Trace

The [current Fill check][skip] can stop a branch without recording why.
Capture the guard's decision where it happens, before a rejected link
disappears. Walking the finished UI tree would miss that link and could
repeat the recursion that caused the problem.

#### Getting a report

**By default**, record only incidents. Capture the first path that
triggers a cycle check, an invalid parent link, a depth or work limit,
or a stale callback. Include the window, root, edge types and origins,
repeated ancestor if known, decision and count. Group repeats by view,
root, reason and stopped path. Players can retrieve this evidence after
the incident without enabling detailed tracing first. Avoid per-event
chat messages and popups.

**For a reproducible case**, start recording, open the affected list
once, stop recording and export. The proposed commands follow the
[`/att timing` workflow][timing-commands]. Keep recording independent of
[`DebugMode`][filters] so it cannot change which rows the player sees.

| Proposed command | Result |
| --- | --- |
| `/att graph start` | Start a fresh event history. Keep the automatic incident snapshots. |
| `/att graph stop` | Freeze the event history for inspection. The guard stays active. |
| `/att graph report` | Show stop counts and the first affected path in a [copyable plain text report][report-dialog]. |
| `/att graph export` | Open a detailed plain text copy of the selected capture. Include only incident evidence if recording was off. |
| `/att graph export saved` | Stage the selected capture as UTF-8 JSON for tools at the next SavedVariables write. |
| `/att graph clear` | Stop recording and clear trace events, incident snapshots, counters and the saved export. |

#### Plain text in game

Here is the short report for the [simulated callback](#a-reward-that-arrives-two-frames-later).
The first line identifies the window and the problem. Each step
names the relationship and its observed source.

```text
ATT MiniList | 1 cycle | request 5
Item 7
  Cost [ParserDB] -> Quest 42
  Reward [GameAPI] -> Item 7 (already on this path)
Kept the reward visible. Stopped expanding Item 7.
```

The detailed copy can add `Frames 20-22 | callback 8 | 0 events lost`
when those events survive. Without a recording, omit timing and callback
details. Mark any shortened path or lost events explicitly. Use typed IDs
when names are unavailable. Do not trigger a lookup to format a report.

#### Ring buffer and incident snapshots

Start with a **2,048-event ring buffer**, **10 distinct incident snapshots**
and **64 nodes per saved path**. These are initial values to benchmark,
independent of the expansion limits. Allocate the ring only when detailed
recording starts. Appending an event overwrites the oldest slot in
constant time once full. Copy the first stopped path from the guard's
live request into a separate snapshot. This works even if the ring
overwrote the root while a callback was pending. Once all snapshot
slots are in use, count further unmatched incidents by reason without
growing the table.

Give each request a session-local ID tied to one window generation.
While tracing, record the sequence number, frame, request ID, parent
event, node key, incoming relation, origin, operation and decision. Use
a callback ID to connect a wait to its result across frames. A stale
result records a discard against the original request without changing
the replacement view. Record a cached, safe hash only as optional
evidence. Never compute a hash just to log it. Copy only bounded scalar
values. A live group, parent table, callback or window reference could
keep a whole tree alive.

Bound string sizes and the total export size as well as event counts.
Build the request, node and edge lists from retained records at export
time. Include the paths saved in snapshots even if their events have
expired. Prioritize incident evidence when space runs out. Count
overwritten and omitted events in `droppedEvents`. Drop whole events,
mark shortened paths with `truncated` and set `complete` to false on any
loss. Keep the JSON valid. Event sequence numbers increase monotonically
even as the ring wraps. A missing parent leaves a gap in the trace.

#### Copying and saving a capture

Freeze the selected records for one view before formatting. Generate
plain text on demand and serialize JSON only on an explicit save. Do both
outside the expansion loop, in batches for large captures. Exclude player
names, GUIDs, chat, secret values and raw API payloads before writing to
the ring or snapshots.

Let the player inspect the text and decide what to share. For offline
analysis, use a dedicated `AllTheThingsGraphDebug` [SavedVariables entry][saved-vars]
holding just the latest explicitly saved JSON string. Leave
[`AllTheThingsDebugData` and Session History][session-history] untouched.
After a normal logout or UI reload, the player can extract that entry
locally and share only the JSON. A crash can lose unsaved data. An offline
reader must treat the saved file as data and never execute it.

[Back to contents](#table-of-contents)

## 5. Investigating a cycle

Start with the path in the incident snapshot. If the trace includes
events, follow the parent links from the stopped branch back to the
root. Compare the path with a dump from the same build and view to
see which relationships the Parser already knew.

### Matching dumps and traces offline

Both producers use the same versioned JSON structure. The Parser describes
possible relationships for one view. A trace describes a limited observation
of that view, including edges that the guard declined to expand.

| Field | Contract for both producers |
| --- | --- |
| `schemaVersion`, `kind` | Version 1 supports `parserGraph` and `runtimeTrace`. Ignore unknown optional fields. Refuse unsupported versions. |
| `dbRootFolder`, `phase`, `dataRevision`, `view` | Match the same database flavor, phase, data revision and expansion rules. Use existing build metadata or an explicit offline mapping. Write `null` for unknown values. |
| `nodes` | Unique typed keys such as `itemID:7`. Append required qualifiers in a fixed order, for example `objectiveID:1:questID:42`. Both producers use the same identity rules. |
| `edges` | Each edge has `from`, `type`, `to` and `origin`. Both endpoints must occur in `nodes`. Use the UI traversal direction and the same case-sensitive type names. Origins are `ParserDB`, `GameAPI`, `RuntimeDerived` or `Unknown`. |
| `complete` | For a dump, analysis finished. For a trace, the selected capture lost no records. Even a complete trace covers only the recorded requests. |

Compare edges by **`(from, type, to)`** within a compatible view. For
example, `Cost` points from the payment to what consumes it and
`Reward` points from the source to what it grants. Keep origin,
conditions and source fields as evidence. Preserve multiple
matches when the evidence cannot distinguish them. Edge indexes are
zero-based and local to each file. Never join on an index, hash, event
sequence or Lua table address. For anonymous rows, keep the local event
and parent sequence without inventing a joinable key or edge.

Separate **when an edge was observed** from **when it was knowable**.
If the same reward appears in the dump and an API response, draw one
arrow and cite both sources. A late callback does not turn an existing
edge into a runtime-only edge. When the dump marks the lookup unresolved,
report what the trace observed and leave the dump unchanged. If a dump
is incomplete, a missing edge alone cannot establish a runtime origin.

**Confirming a runtime-only cycle** requires an in-game record of the
return to an ancestor on one branch. Record the ATT revision, client
build and view settings. Identify the exact input that supplied the
missing relationship and check the matching build inputs, including
derived lookups such as [set membership](#what-the-lua-replays-showed).
If the versions differ or the evidence cannot explain why the edge
required live data, leave the classification unverified.

The dump can add `unresolved`, `components` and `findings`. The trace
adds the ATT version and client build, `requests`, `events` and
`incidents`. Keep events in execution order. Group them by request ID
within a capture, then use `parentSeq` to reconstruct each branch. Two
rows can share a node and a callback while having different parents.
Validate endpoints and indexes before following links. Stop at gaps
or invalid references and flag the affected path.

### A reward that arrives two frames later

Return to the [item and quest example](#when-the-game-supplies-the-last-edge).
The test injects a reward into a simulated `MiniList`. Item A is item 7
and quest B is quest 42. The Parser knows the cost and leaves the reward
unresolved. The following events are test inputs, independent of #2808.

| Frame | Event | What ATT does |
| --- | --- | --- |
| 20 | 1 | Open item 7 and look up what consumes it. |
| 20 | 2 | Follow the `Cost` edge to quest 42 and wait for callback 8. |
| 22 | 3 | The Game API returns item 7 as a reward. Show it as a leaf because event 1 already put it on this path. |

<details>
<summary>View the minilist Parser Graph Dump (JSON)</summary>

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
<summary>View the matching Runtime Graph Trace (JSON)</summary>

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

#### Reading the evidence

Each event's `edge` indexes its incoming edge. The root has none.
Callback 8 resumes the original request on frame 22. Event 3 points
back to its ancestor, event 1. If the ring has already overwritten
event 1, the incident's ordered `pathEdges` still preserve the path.
Depth zero identifies the root.

An incident-only export omits `events`. An empty `events` array
means tracing was enabled but no events were retained.

If build metadata is missing or incompatible, flag the comparison as
unverified and skip automatic matching. If an event is missing or the
capture is partial, show the gap. Absence from a trace cannot establish
that an edge is impossible.

### Offline reports in Markdown and Mermaid

Produce a Markdown section per finding or incident. Include the view,
revision, evidence, path and recommended action or observed decision.
Keep the path readable even where Mermaid is unavailable.

1. For a Parser finding, follow its ordered `cycleEdges`. For an incident,
   take the part of `pathEdges` from the repeated ancestor to its return.
   Use intact `parentSeq` links within that request if needed.
2. Draw only those edges and their endpoints. Omit other branches, even
   within the same strongly connected component. Keep the full graph in
   JSON. For example, the [self-reference](#reading-a-self-reference-in-the-dump)
   draws only quest 42 pointing to itself. Quest 43 stays in the dump.
3. Bound the diagram size. If the path is broken or too long, label the
   gap and show the verified segment in text. Never invent a closing
   arrow. With no finding or incident, emit a summary without a diagram.

#### Restored Artifact in the generated database

**#2808 · Retail `ae961bd` · Minilist · Detectable before export**

The [crate and its contents][crate-2808], the [fragment cost][iron-2808]
and the [quest starter and reward][quest-2808] establish this path in
the generated DB. ATT [indexes the quest starter][starter-2808] in `qss`
as an item cost. The path does not establish the player's event order.

`itemID:87399 → itemID:117387 → currencyID:677 → itemID:89176 → questID:31793 → itemID:87399`

```mermaid
flowchart TD
    artifact["Restored Artifact (87399)"] -->|Cost| crate["Mogu crate (117387)"]
    crate -->|Contains| fragments["Mogu fragments (currency 677)"]
    fragments -->|Cost| iron["Pristine Branding Iron (89176)"]
    iron -->|Cost - qss| quest["Quest 31793"]
    quest -->|Reward| artifact
```

**Recommended action.** Show the returning reward as a leaf. Keep the
data for human review. Quest 31793 also grants item 79869, which plays
no part in this loop and stays out of the diagram.

#### Delayed reward in the test trace

**Test `example-1` · MiniList · Request 5 · One cycle**

`itemID:7 → questID:42 → itemID:7`

```mermaid
flowchart LR
    item["Item 7"] -->|Cost - ParserDB| quest["Quest 42"]
    quest -.->|Reward - GameAPI| item
```

**Simulated decision.** Both files contain the solid cost edge. The
dashed reward was unresolved in the dump. Callback 8 supplied it on
frame 22. The guard kept item 7 as a leaf, as shown in the
[plain text report](#plain-text-in-game).

### Rollout and acceptance tests

Keep the current in-game checks. Start with offline fixtures for both
incidents and a reviewed baseline of the remaining cycles. Compare all
edges within each component, since a new route can leave the example
cycle unchanged. In CI, flag new or changed gaps for review and report
a new, unmodeled entry as unknown. A matching baseline means **no new
gap**. It does not certify coverage.

Treat a missing required stop, a blocked required path or an observed
repeat attachment as a separate failure, even on a known cycle. Use the
first unsafe operation in a reproducer to guide a runtime change.

#### Parser findings and database integrity

| Fixture | Expected result |
| --- | --- |
| A quest requires itself, or two mandatory quests require each other | The Parser reports the offending path. Nested mode terminates even with validation disabled. |
| A normal quest chain with derived reverse links, or a cycle with a satisfiable alternative | Neither produces a false mandatory-cycle error. |
| A debug build finds a self-loop and stops before addon export | The source files, resolved records and existing `db/` files remain unchanged. The dump preserves the self-loop, shared targets and unrelated nodes. Every edge endpoint resolves to a node. |
| A confirmed exchange has both Cost and Reward in the source data | The Parser reports the cycle and preserves both edges. The UI shows the returning reward as a leaf. |
| Run the same successful build with the checker off, with checks only and twice with dumps | Source files and resolved records stay unchanged during checking. Generated Lua file lists and bytes match across all runs. Only the debug runs write a graph file. The two dumps match even with no findings. |

#### Manual Fill stops

| Fixture | Expected result |
| --- | --- |
| A is stopped in the [two-loop example](#formal-verification-of-skipfull) | Report `R → B → C → B`. Stopping C clears that cycle while B stays open. Check all other entries again. |
| Remove the gear set header flag on a test copy | Report the missing stop even if the ancestor hash prevents expansion of the returning member. Test both descent from above and a new Fill below the header. |
| A World Quest waits for rewards, fills immediately and then updates | The flag blocks Fill while waiting, allows the immediate Fill and blocks the later Fill. Check the reward's own setting separately. |
| A new view has no expansion model or a reachable flag is unknown | Report incomplete coverage. A Parser dump alone cannot certify the view. |

#### Branch safety and work across frames

| Fixture | Expected result |
| --- | --- |
| `A ─Cost→ B ─Reward→ A` with fresh `nomerge` copies | The first return to A is a leaf. Neither the changed edge type nor the next operation starts another expansion. |
| Two tracking quests use the same NPC, or two structural headers share a hash | Both records and their distinct children remain reachable. |
| Two branches share D, or two variants have different children | Cycle detection preserves both valid paths and distinguishes the variants. |
| A header contains its own table | Copying and parent assignment terminate without a stack overflow. |
| An API reward arrives immediately, after a yield, or after a rebuild | Live requests make the same cycle decision. A stale callback cannot change the replacement tree. |
| Two live paths share one quest lookup | Each checks the returned reward against its own ancestors. Only the cyclic path stops. |
| A deep chain or a wide DAG exceeds its budget | Work stops at the configured limit, the queue drains and the view reports a partial result. |
| A synthetic API response supplies the only evidence for the returning Reward | The dump lists the unresolved reward. The trace shows the edge that closed the loop. The guard stops that branch without changing the database. |

#### Capturing and comparing reports

| Fixture | Expected result |
| --- | --- |
| A cycle occurs before recording starts | The first path and stop reason survive. Repeats increase the count without retaining live objects. |
| Events exceed the ring capacity while a callback is pending | The oldest events expire. The report keeps the first incident, counts lost events and marks any missing parent. |
| Copy and save the same capture, then clear it | The plain text and saved JSON agree on the path, count, decision and any loss. Clearing releases trace storage and the staged export without changing Session History. |
| Fetch only a quest title, then separately observe a reward already in the dump | The title adds no edge. The matched reward has one arrow with both sources and remains detectable before export. |
| Render the #2808 path and the self-reference as separate findings | Each diagram contains only its own cycle. Item 79869 and quest 43 stay in the data and out of the diagrams. |
| Lose part of a cycle with no intact snapshot, or find no issue | The report marks a gap without closing the loop. A clean result needs no diagram. |
| Compare the example files after reordering the edge lists and remapping local indexes | The Cost edge still matches. The simulated API reward closes the test cycle. A different data revision prevents an automatic match. |

Run runtime fixtures under Lua 5.1 in both immediate and scheduled paths.
Measure peak memory, rows created, queued work and worst frame time on
representative in-game lists before choosing defaults. Record client
build, ATT revision and view settings with those measurements.

[Back to contents](#table-of-contents)

[baseline]: https://github.com/ATTWoWAddon/AllTheThings/tree/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57
[quests-pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/2844
[artifact-issue]: https://github.com/ATTWoWAddon/AllTheThings/issues/2808
[fill-fix]: https://github.com/ATTWoWAddon/AllTheThings/commit/965831b1313e7fdaebda3fb366a49d52176841f6
[audit-revision]: https://github.com/ATTWoWAddon/AllTheThings/tree/e02283b04200e4ee12a847668aa1625465364453
[audit-repeat]: https://github.com/ATTWoWAddon/AllTheThings/tree/ae5b0e692d04816d7be635cf0ec7bdc0f8b4785a
[audit-entry]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Modules/Fill.lua#L673-L690
[audit-parents]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/base.lua#L246-L252
[audit-guards]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Modules/Fill.lua#L509-L545
[audit-header]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Modules/Costs.lua#L1086-L1104
[audit-purchases]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Modules/Costs.lua#L1257-L1306
[audit-quest]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Classes/Quests.lua#L3428-L3442
[audit-index]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Cache.lua#L809-L890
[audit-crate]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/db/Standard/Categories/Professions.lua#L601-L602
[audit-iron]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/db/Standard/Categories/Craftables.lua#L5995
[audit-reward]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/db/Standard/Categories/Professions.lua#L512-L515
[audit-counter]: https://github.com/ATTWoWAddon/AllTheThings/blob/e02283b04200e4ee12a847668aa1625465364453/src/Classes/base.lua#L121-L125
[replay-revision]: https://github.com/ATTWoWAddon/AllTheThings/tree/13ce77c928fff2db0abffe2de117bd15bdab00af
[popout-event]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/UI/Window%20Definitions.lua#L3849-L3878
[gear-sets]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Classes/Gear%20Sets.lua#L118-L179
[crown-source]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/db/Standard/Categories/Instances.lua#L632
[regalia]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/12%20-%20Midnight/TransmogSet.12.1.7.71401.csv#L851
[crown-membership]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/12%20-%20Midnight/TransmogSetItem.12.1.7.71401.csv#L15166
[set-input]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/src/Parser/DB/Types/TransmogSetItem.cs#L8-L15
[gear-clone]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Classes/base.lua#L632-L648
[replay-skip]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Modules/Fill.lua#L526-L545
[retail-sets]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/retail/retail.config#L9-L11
[ptr-sets]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/retail/ptr.config#L3-L6
[decapitator-source]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/db/Standard/Categories/PVP.lua#L10721
[decapitator-ptr]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/PTR/TransmogSetItem.csv#L75503
[shawl-source]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/db/Standard/Categories/PVP.lua#L29511
[shawl-cosmic]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/12%20-%20Midnight/TransmogSetItem.12.1.7.71401.csv#L38197
[shawl-eternal]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/12%20-%20Midnight/TransmogSetItem.12.1.7.71401.csv#L38907
[shawl-ptr]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/PTR/TransmogSetItem.csv#L75810
[splitter-source]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/db/Standard/Categories/PVP.lua#L30222
[splitter-ptr]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/PTR/TransmogSetItem.csv#L75673
[set-6278]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/.db/standard/.config/.wago/PTR/TransmogSet.csv#L5361
[set-flags]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/src/Parser/DB/Types/TransmogSet.cs#L29-L32
[display-flag]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/.contrib/src/Parser/DB/Types/TypeFlags.cs#L6-L10
[reward-order]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Classes/Quests.lua#L3418-L3462
[reward-update]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/DataHandling.lua#L592-L601
[fill-entry]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Modules/Fill.lua#L673-L677
[reward-dgu]: https://github.com/ATTWoWAddon/AllTheThings/blob/13ce77c928fff2db0abffe2de117bd15bdab00af/src/Classes/Quests.lua#L3646-L3649
[quest-fields]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L1893-L1900
[quest-progress]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/Quests/Tracker.lua#L39-L62
[tracker-log]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/Quests/Tracker.lua#L81-L108
[tracker-next]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/Quests/Tracker.lua#L128-L177
[debug-dialog]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/Debugger.lua#L1056-L1139
[retail-json]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/.db/standard/.config/retail/retail.config#L6-L8
[harvest-rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Blizzard%20API%20Harvester/Program.cs#L1220-L1277
[quest-merge]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Framework/Framework.Merge.cs#L751-L755
[quest-json]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/.db/standard/00%20-%20Item%20DB/questDB.json#L11561
[quest-title]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L149-L174
[quest-state]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L2139-L2171
[objective-text]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L2087-L2099
[quest-timer]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L2041-L2052
[world-map]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/World%20Quests.lua#L184-L214
[world-rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/World%20Quests.lua#L34-L49
[currencies]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L3524-L3543
[merge-rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L3558-L3628
[list-rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/List.lua#L16-L29
[popout-rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Window%20Definitions.lua#L3910-L3912
[crate-2808]: https://github.com/ATTWoWAddon/AllTheThings/blob/ae961bdc6baa23a7686ed1883475f001a18017ac/db/Standard/Categories/Professions.lua#L601-L602
[iron-2808]: https://github.com/ATTWoWAddon/AllTheThings/blob/ae961bdc6baa23a7686ed1883475f001a18017ac/db/Standard/Categories/Craftables.lua#L6228
[starter-2808]: https://github.com/ATTWoWAddon/AllTheThings/blob/ae961bdc6baa23a7686ed1883475f001a18017ac/src/Cache.lua#L756-L776
[quest-2808]: https://github.com/ATTWoWAddon/AllTheThings/blob/ae961bdc6baa23a7686ed1883475f001a18017ac/db/Standard/Categories/Professions.lua#L512-L515
[tarjan]: https://epubs.siam.org/doi/abs/10.1137/0201010
[rewards]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L3418-L3516
[loader]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L227-L251
[callback]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L256-L283
[hash]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/base.lua#L68-L127
[objective]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L2119-L2134
[motes]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/db/Standard/Categories/Secrets.lua#L387-L396
[merge]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/DataHandling.lua#L1287-L1307
[skip-hash]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/DataHandling.lua#L953-L971
[class-clone]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/base.lua#L591-L631
[relative]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/base.lua#L231-L237
[debug-mode]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Program.cs#L324-L351
[debug-output]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Framework/Framework.cs#L3800-L3824
[packaging]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.pkgmeta#L6-L32
[export-order]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Program.cs#L806-L822
[masked-links]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/tests/LocalizationFallback.Tests.cs#L117-L133
[integrity]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Framework/Framework.Processing.cs#L490-L575
[next-quests]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Framework/Framework.Processing.cs#L2529-L2536
[requirements]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L1972-L2006
[reference-checks]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/.contrib/src/Parser/Framework/Framework.Processing.cs#L4610-L4631
[runner]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Modules/Fill.lua#L673-L760
[skip]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Modules/Fill.lua#L526-L545
[costs]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Modules/Costs.lua#L1273-L1307
[clone]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/DataHandling.lua#L1204-L1253
[backtrace]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L2852-L2901
[nest-quests]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/Quests.lua#L3103-L3149
[assign]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/base.lua#L120-L133
[parent]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Classes/base.lua#L139-L147
[timing-commands]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Commands.lua#L261-L299
[report-dialog]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/base.lua#L878-L880
[saved-vars]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/AllTheThings.toc#L31-L32
[session-history]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/UI/Windows/Debugger.lua#L655-L683
[filters]: https://github.com/ATTWoWAddon/AllTheThings/blob/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57/src/Settings/Settings.lua#L2089-L2103
