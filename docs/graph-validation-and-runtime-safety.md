# ATT graph validation and runtime safety

**Design proposal.** Let the Parser analyze a whole build offline. In game,
check the branch ATT is about to expand and bound the work of each request.
A player must be able to open a list safely even if the offline check never
ran or the game supplies a new relationship. The Parser keeps the graph
in memory and writes it to a separate [debug dump](#parser-memory-and-debug-dumps)
when requested. The shipped database gains no fields or files.

The source links describe [ATT at `04c4527d33`][baseline]. The validation
modes, graph dump, additional guards and acceptance tests are proposals.

## Why ATT needs both checks

ATT displays a tree of rows. The same quest or item can occur under several
parents, and following its relationships can lead back to an ancestor.
Two incidents show why the distinction matters.

| Case | What happened | What should stop it |
| --- | --- | --- |
| [#2844, self-referencing quests][quests-pr] | Quests 3522 and 4112 each listed themselves as a prerequisite. With Nested Quest Chains, the chain header became its own child. The PR reproduced a stack overflow in `AssignChildren` under Lua 5.1. | Report the bad prerequisite at build time. Reject the self-link before nesting even if it reaches the client. |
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
after processing the selected flavor and release phase. Read the resolved
records without modifying them. Record the source and target keys, relation,
conditions and originating field for every edge. Include the source file
when available.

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
legal exchanges as diagnostics.

| Proposed mode | When to run | Scope |
| --- | --- | --- |
| Fast | Each build | Check direct self-references alongside [existing reference checks][reference-checks]. |
| Full | CI or a full build | Analyze SCCs per view and classify findings by dependency rules. |
| Deep | Explicit offline run | Simulate selected roots and settings with bounded work. Measure depth, fan-out and repeated expansion, including acyclic cases. |

Give the offline simulations their own time and memory limits. Report an
interrupted simulation as incomplete.

## Parser memory and debug dumps

Keep the graph in Parser-owned collections, separate from the records
passed to the Lua exporter. A full analysis stores each node once and
each directed edge once, using `O(V + E)` space for the graph. Release
these collections after analysis and any requested dump. Keep all extra
graph keys, edge indexes and SCC membership out of `db/`. The client
derives keys on demand and keeps only the paths and work state needed
for active requests. It never loads the offline graph.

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

This synthetic dump shows a self-reference and an ordinary prerequisite
that points to the same quest. `cycleEdges` uses zero-based indexes into
the sorted edge list.

```json
{
  "schemaVersion": 1,
  "dbRootFolder": "Example",
  "phase": "test",
  "view": "prerequisites",
  "mode": "Full",
  "complete": true,
  "nodes": ["questID:42", "questID:43"],
  "edges": [
    {"from": "questID:42", "type": "Prerequisite", "to": "questID:42", "field": "sourceQuests"},
    {"from": "questID:43", "type": "Prerequisite", "to": "questID:42", "field": "sourceQuests"}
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
budget. Keep diagnostics bounded too, for example by recording the first
stopped path and counts by reason.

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
| A debug build finds a self-loop and stops before addon export | The dump still contains the self-loop, shared targets and unrelated nodes. Every edge endpoint resolves to a node. |
| The same valid inputs run twice with dumps, then without | The dumps match even with no findings. The generated Lua file list and bytes match across all runs. Only the debug runs write a graph file. |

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
