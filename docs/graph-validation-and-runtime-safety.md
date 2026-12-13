# ATT graph validation and runtime safety

**Design proposal.** ATT maintainers decide whether the data matches the
game. A cycle alone cannot tell them whether any relationship is wrong.
The [Parser graph checker](#offline-validation-in-the-parser) is read-only.
The [in-game guard](#in-game-expansion) must keep expansion safe even
when every relationship is correct or the offline check never ran.

The [Parser dump](#parser-memory-and-debug-dumps) records every known
relationship in one view of a build. The
[in-game trace](#in-game-runtime-graph-trace) records the paths ATT
tried to expand and why it stopped. Both use a
[shared JSON format](#matching-dumps-and-traces-offline). The shipped
database gains no fields or files.

The source links describe [ATT at `04c4527d33`][baseline]. The validation
modes, graph diagnostics, commands, additional guards and acceptance
tests are proposals.

## Why ATT needs both checks

ATT displays a tree of rows. The same quest or item can occur under several
parents, and following its relationships can lead back to an ancestor.
For a given build and view, the key question is when ATT can first
identify the complete path.

- **Parser-detectable cycles.** The resolved records already contain
  every edge. The Parser can report the path before export. A mandatory
  quest dependency and a valid exchange can both form cycles.
- **Runtime-only cycles.** At least one edge depends on information
  available only in game. The Parser marks pending API lookups as
  unresolved. The addon checks each new edge against the active path.

Either kind can appear in a runtime trace. A skipped or incomplete
check can miss a cycle that was visible offline.

| Case | What happened | What should stop it |
| --- | --- | --- |
| [#2844, self-referencing quests][quests-pr] | Quests 3522 and 4112 each listed themselves as a prerequisite. With Nested Quest Chains, the chain header became its own child. The PR reproduced a stack overflow in `AssignChildren` under Lua 5.1. | Report the self-reference for human review at build time. Prevent the header from becoming its own child in the UI. |
| [#2808, Restored Artifact][artifact-issue] | A player reported memory growing from about 600 MB to over 6 GB when opening the minilist. The [Fill fix][fill-fix] describes a path through a crate, fragments, a pristine item and its quest back to Restored Artifact. | Keep the reward visible and stop expanding that occurrence. A repeatable exchange can legitimately return the original item. |

The game can also complete a cycle after a window opens. In this example,
each source contributes a single edge in the direction the UI follows.

```text
ATT data     Item A  ── used by ──► Quest B
Game API     Quest B ── rewards ──► Item A

UI           Item A
             └── Quest B
                 └── Item A   (reward shown, expansion stops)
```

ATT can [merge quest rewards][rewards] after a [quest data callback][callback].
This example is hypothetical. The report for #2808 does not establish
which source supplied each edge.

## Node identity, edge type and expansion state

The Parser and the addon should agree on what a node represents. The addon
can derive that identity from fields it already loads. Use the same test
cases in C# and Lua.

| Concept | Question | Example |
| --- | --- | --- |
| **Node Identity** | Which entity did we reach? | Item A, identified by type, ID and any variant needed to distinguish the record. |
| **Edge Type** | How did we get here? | Quest B rewards item A. The incoming edge is `Reward`. |
| **Expansion State** | What work would run next? | Look up purchases that cost A in the current view. The operation is `ExpandCosts`. |

### Where the branch ends

In the simplified example above, the root and the reward have the same
node identity. If the incoming edge were part of that identity, `(A, Root)`
and `(A, Reward)` would compare unequal. ATT could start another trip
around the loop before recognizing a repeat.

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

### Choosing a stable key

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

### Limits of the existing `hash`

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

## Offline validation in the Parser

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

### Choose edges by the question being asked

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

### Find and explain cycles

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
see which edges came from the game. A maintainer reviews the evidence
and decides how to proceed.

- **Confirmed data error.** Correct the source data in a separate change.
  Rerun the checker for the same flavor, phase and view. Verify the
  intended relationship and check that unrelated paths still work.
- **Correct data.** Preserve the relationships. Use the path as a runtime
  test and fix any unsafe expansion in the addon.
- **Insufficient evidence.** Leave the data unchanged and record what
  the reviewer still needs to verify.

## Parser memory and debug dumps

Keep the graph in Parser-owned collections, separate from the records
passed to the Lua exporter. A full analysis stores each node once and
each directed edge once, using `O(V + E)` space for the graph. Release
these collections after analysis and any requested dump. Keep all extra
graph keys, edge indexes and SCC membership out of `db/`. The client
derives keys on demand. It retains active paths, request state and a
bounded diagnostic history. It never loads the offline graph.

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

Use flat node and edge lists. The [existing JSON diagnostics][masked-links]
mask recursive `g` and `__parent` links. Referencing nodes by stable keys
preserves back edges, self-loops and shared targets without recursively
serializing the object tree. Include conditions and provenance when
available. Record unresolved inputs separately so an unknown API reward
cannot appear as an observed edge.

This synthetic Parser Graph Dump shows a self-reference and an ordinary
prerequisite that points to the same quest. `cycleEdges` uses zero-based
indexes into the sorted edge list.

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

Sort nodes, edges, components, their members and findings by stable keys.
Break ties with relation, conditions and source location. Choose example
cycles in that order and assign edge indexes after sorting. Omit timestamps,
allocation counters and machine-specific paths.
The dump can grow with the graph. Enabling it must leave every generated
Lua file under `db/` byte-for-byte identical for the same successful build.

## In-game expansion

Apply the same guard to both kinds of cycle. Stopping a branch changes
only the rows built for that path. Leave the underlying relationships
available to other branches and future requests.

Keep the [layered breadth-first Fill and window Runner][runner]. Opening
a window or tooltip must never trigger a database-wide graph scan.
The existing [`SkipFillingGroup`][skip] checks both `FillData.Included`
and ancestor hashes. `Included` avoids repeating selected work within
one Fill. The ancestor check skips further filling when a group's hash
matches an ancestor.

Consider two paths, `A → B → D` and `A → C → D`. Both occurrences of D
are valid. If D links back to A, stop that link on each path. The cycle
guard must leave the sibling path available even when the view chooses
to reuse work or suppress duplicate detail.

### Check before recursive work

Waiting for the next Fill is too late for some operations. The
[cost filler][costs] can call [`CreateObject`][clone], which recursively
copies children. Quest mapping has a [backtrace check][backtrace], but
the [nested quest builder][nest-quests] attaches groups outside the
ordinary Fill loop. [`AssignChildren`][assign] follows `g` recursively
once those links exist.

Give Fill, quest chains and API reward handling one shared guard. Call it
before cloning, attaching or scheduling each candidate.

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

## In-game Runtime Graph Trace

The [current Fill check][skip] can stop a branch without recording why.
Capture the guard's decision where it happens, before a rejected link
disappears. Walking the finished UI tree would miss that link and could
repeat the recursion that caused the problem.

### Getting a report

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
| `/att graph report` | Show stop counts and the first affected path in a [copyable report][report-dialog]. |
| `/att graph export` | Open the current capture as JSON for review and copying. Without a recording, export just the incident evidence. |
| `/att graph export saved` | Explicitly stage the same JSON for the next SavedVariables write. |
| `/att graph clear` | Stop recording and clear trace events, incident snapshots, counters and the saved export. |

### Ring buffer and incident snapshots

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

### Copying and saving a capture

Export one view at a time. Freeze the selected records before formatting
them and use the same UTF-8 JSON for both exports. Format large exports
in batches outside the expansion loop. Capture only diagnostic fields.
Exclude player names, GUIDs, chat, secret values and raw API payloads
before writing to the ring or snapshots.

Let the player inspect and share the result manually. For a large capture,
offer a dedicated `AllTheThingsGraphDebug` [SavedVariables entry][saved-vars]
holding just the latest explicitly saved JSON string. Leave
[`AllTheThingsDebugData` and Session History][session-history] untouched.
After a normal logout or UI reload, the player can extract that entry
locally and share only the JSON. A crash can lose unsaved data. An offline
reader must treat the saved file as data and never execute it.

## Matching dumps and traces offline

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

The dump can add `unresolved`, `components` and `findings`. The trace
adds the ATT version and client build, `requests`, `events` and
`incidents`. Keep events in execution order. Group them by request ID
within a capture, then use `parentSeq` to reconstruct each branch. Two
rows can share a node and a callback while having different parents.
Validate endpoints and indexes before following links. Stop at gaps
or invalid references and flag the affected path.

### A reward that arrives two frames later

In this synthetic pair, the Parser knows that quest 42 consumes item 7.
The reward is unknown at build time. The minilist dump contains one edge.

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

The matching Runtime Graph Trace records the attempted return to item 7.
Each event's `edge` indexes its incoming edge. The root has none.
The callback shares the request's original path.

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

Callback 8 resumes on frame 22. Event 3 reaches the root at event 1,
so ATT keeps the reward as a leaf. The incident's ordered `pathEdges`
also reconstruct that path if the ring loses event 1. Depth zero is the
root. An incident-only export omits `events`. An empty `events` array
means tracing was enabled but no events were retained.

An offline reader should show the shared Cost edge and the observed
Game API Reward edge that closes the loop. Keep the static graph intact.
If build metadata is missing or incompatible, flag the comparison as
unverified and skip automatic matching. If an event is missing or the
capture is partial, show the gap. Absence from a trace cannot establish
that an edge is impossible.

## Rollout and acceptance tests

Start with fixtures for both incidents. Extend the existing guards at
the earliest unsafe operation, then add offline diagnostics. Review
conditional findings before enabling any new build failures.

| Fixture | Expected result |
| --- | --- |
| A quest requires itself, or two mandatory quests require each other | The Parser reports the offending path. Nested mode terminates even with validation disabled. |
| A normal quest chain with derived reverse links, or a cycle with a satisfiable alternative | Neither produces a false mandatory-cycle error. |
| `A ─Cost→ B ─Reward→ A` with fresh `nomerge` copies | The first return to A is a leaf. Neither the changed edge type nor the next operation starts another expansion. |
| Two tracking quests use the same NPC, or two structural headers share a hash | Both records and their distinct children remain reachable. |
| Two branches share D, or two variants have different children | Cycle detection preserves both valid paths and distinguishes the variants. |
| A header contains its own table | Copying and parent assignment terminate without a stack overflow. |
| An API reward arrives immediately, after a yield, or after a rebuild | Live requests make the same cycle decision. A stale callback cannot change the replacement tree. |
| Two live paths share one quest lookup | Each checks the returned reward against its own ancestors. Only the cyclic path stops. |
| A deep chain or a wide DAG exceeds its budget | Work stops at the configured limit, the queue drains and the view reports a partial result. |
| A debug build finds a self-loop and stops before addon export | The source files, resolved records and existing `db/` files remain unchanged. The dump preserves the self-loop, shared targets and unrelated nodes. Every edge endpoint resolves to a node. |
| A confirmed exchange has both Cost and Reward in the source data | The Parser reports the cycle and preserves both edges. The UI shows the returning reward as a leaf. |
| Only a Game API response supplies the returning Reward | The dump lists the unresolved reward. The trace shows the edge that closed the loop. The guard stops that branch without changing the database. |
| Run the same successful build with the checker off, with checks only and twice with dumps | Source files and resolved records stay unchanged during checking. Generated Lua file lists and bytes match across all runs. Only the debug runs write a graph file. The two dumps match even with no findings. |
| A cycle occurs before recording starts | The first path and stop reason survive. Repeats increase the count without retaining live objects. |
| Events exceed the ring capacity while a callback is pending | The oldest events expire. The report keeps the first incident, counts lost events and marks any missing parent. |
| Copy and save the same capture, then clear it | Both exports decode to the same JSON. Clearing releases trace storage and the staged export without changing Session History. |
| Compare the example files after reordering the edge lists and remapping local indexes | The Cost edge still matches. The Game API reward closes the observed cycle. A different data revision prevents an automatic match. |

Run runtime fixtures under Lua 5.1 in both immediate and scheduled paths.
Measure peak memory, rows created, queued work and worst frame time on
representative in-game lists before choosing defaults. Record client
build, ATT revision and view settings with those measurements.

[baseline]: https://github.com/ATTWoWAddon/AllTheThings/tree/04c4527d3300b894cf1c71bce1e5c0d4c9b07c57
[quests-pr]: https://github.com/ATTWoWAddon/AllTheThings/pull/2844
[artifact-issue]: https://github.com/ATTWoWAddon/AllTheThings/issues/2808
[fill-fix]: https://github.com/ATTWoWAddon/AllTheThings/commit/965831b1313e7fdaebda3fb366a49d52176841f6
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
