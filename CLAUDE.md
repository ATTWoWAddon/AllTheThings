# CLAUDE.md

@AGENTS.md

[AGENTS.md](AGENTS.md) governs all contributions and takes precedence here.
This file adds conventions for editing the ATT source database.

## Repository layout

Use the target client's directory under [`.contrib/.db/`](.contrib/.db/).

| Directory | Contents |
| --- | --- |
| `standard/` | Retail and Classic data |
| `season of discovery/` | Season of Discovery data |
| `forever/` | WoW Forever data and its own constants |
| `shared/` | Definitions used across builds, including race constants, headers, and header IDs |

On Windows, run the matching batch file from `.contrib/.db/`, for example
`build - retail.bat` or `build - forever.bat`. Use a `debug - ...` variant for
diagnostics. The bundled Parser depends on .NET Framework and `lua54.dll`.
For addon tests, follow [Lua Testing](AGENTS.md#lua-testing).

## Working with data

- Follow [Sources for Data Changes](AGENTS.md#sources-for-data-changes).
  Leave a `-- TODO:` comment for unknown values such as a giver, a required
  coordinate, or a creature ID. Never guess.
- Wowhead can hide records until a player interacts with them. If a record
  disappears from Wowhead, keep it until its absence is confirmed in game.
- Use `maproot(CONTINENT, ZONE, { ... })` for zones and
  `battleground(MAP, { ... })` for battlegrounds.
- Give every encounter `e(id, ...)` a `creatureID` or `crs`. Missing creature
  data can crash the addon. Comment out the encounter and leave a TODO until
  the creature is known.
- Check the [constructor signatures](.contrib/.db/shared/functions/Shortcuts.lua)
  before adding fields. For both `ach(id, t)` and `ach(id, altID, t)`, edit
  the existing `t` table. An extra argument can change the meaning of the call
  or be ignored.
- If a conditional can remove every child, guard the `sharedData` call too.
  An empty list causes `No Source 't'`.

### Formatting

- Preserve CRLF where used and keep comments inside data tables. Start calls
  immediately after the indentation tabs. Keep short IDs right-aligned in `crs`.
- Use bare keys such as `creatureID =`. Collapse empty entries to `i(123),`
  followed by a tab and the name comment. Pass children directly, as in
  `i(262888, { i(264049) })`. Use `groups` only alongside other fields.
- Include NPC titles in `qg`, `cr`, `crs`, and `n()` comments when available,
  for example `-- Gorhak <Magram Clan Quartermaster>`.
- Omit `lvl` for level 1. Use `lvl = { min, max }` for battleground brackets.
- Coordinates (`coord` or `coords`) are optional inside instances. Depending
  on the WoW flavour, build, and map, the API may not return the player's
  position. Ignore [fallback positions](src/Modules/Contributor.lua) that
  ATT flags as `fake`.
- Do not repeat a parent's `maps` on a child.
- Put player hints in `description`. Skip information already in the tooltip.
  Prefer `learnedAt` and `requireSkill` for skill levels to avoid extra text.

### Quests

Place a quest in its giver's zone, including class quests. Put dungeon quests
in the instance file's `n(QUESTS)`. Sort each `n(QUESTS)` list by name using
case-insensitive natural order (5 before 10). Keep same-name quests in chain
order and move nested quests with their parent.

Outside instances, include coordinates for objects that start quests or
contain items players must loot for quest objectives.

| Situation | How to record it |
| --- | --- |
| Prerequisite | Every ID in `sourceQuest` or `sourceQuests` must resolve to a defined quest or the Parser reports `Referenced Source Quest ... has not been Sourced`. |
| Different faction givers | Use `aqd` and `hqd` on the shared quest. |
| Class quest | Use class race constants such as `ALLIANCE_SHAMANS` or `HORDE_PALADINS`. Avoid `ALLIANCE_ONLY`, `HORDE_ONLY`, and hand-written race lists. |
| Item starts the quest | Use `qs = itemID,` with `-- Name (QS!)`. Omit `qg` and list the item where it drops or is sold. |
| Object starts the quest | Use `provider = { "o", id }`. |
| Quest provides an item | Put `qi = itemID,` with `-- Name (PQI!)` immediately after the giver. Exclude it from objective numbering. |

#### Objectives

- Use `cr` or `crs` only for kill targets, item droppers, or NPCs involved in
  a conversation or delivery objective. Include coordinates for conversations
  and deliveries outside instances. Omit NPCs used solely for quest turn-in.
- Omit hidden credit NPCs such as `Credit` or `[DNT] Kill Credit` but keep
  any provided item.
- For an item looted from an object, use
  `providers = { { "i", item }, { "o", object } }`.
- Include the count in the objective comment, e.g. `-- 0/8 Tarnished Drudge slain`.

#### Hidden quest triggers

Place `root(ROOTS.HiddenQuestTriggers, { ... })` at the end of the related zone
or instance file. Explain the likely trigger in a comment or `description`.
To identify completion spells, look for `SpellEffect` rows with `Effect = 16`
and `EffectMiscValue_0` equal to the quest ID.

### Exploration

List areas alphabetically in `explorationHeader({ ... })`. Include only areas
with a `WorldMapOverlay`.

## Timelines

- Always use an array such as `timeline = { ADDED_X }`.
- The [shared Parser configuration](.contrib/.db/shared/.config/root.config)
  includes `timeline` in `InheritingFields`. By default, a child without a
  timeline inherits its parent's. A child removed later can specify just
  `REMOVED_*` when an ancestor supplies the matching `ADDED_*`. See the
  [Forever exception](#timelines-for-new-content).
- Set the timeline on the element introduced by the patch. When a container
  and its contents arrive together, put it on the container.
- Do not use `bubbleDown` or `bubbleDownSelf` for timelines, even when adapting
  an older template. They can propagate an outer date past a nested element
  with its own timeline.
- `expansion(id, t)` discards `t.timeline`. For an explicit override use
  `forcetimeline` or `expansionHeader(id, timeline, t)`. Omit child timelines
  that match [`EXPANSION_DEFAULT_TIMELINES`](.contrib/.db/shared/lib/Constants/Timelines.lua)
  for the target build.

### Header timelines

Check every occurrence of the same header path before and after a change.
Headers under the same parent can merge across files, so a single timeline
can affect unrelated content.

Keep timelines off merged headers such as continent or zone `m()` maps,
`n(QUESTS)`, `n(ACHIEVEMENTS)`, `n(BATTLEGROUNDS)`, `race()`, and difficulty
`d()` headers. Put the timeline on the specific child. A header unique to
its path should carry its own timeline.

Within `ROOTS.HiddenQuestTriggers`, apply these more specific rules.

- Leave generic headers untimed, including `expansion`, `cl`, `race`, `filter`,
  `d`, continent `m()` maps, and organizational `n()` headers.
- Patch-specific `inst()`, `header()`, `faction()`, `prof()`, feature `n()`
  headers, and maps may carry a base timeline if every copy of that path agrees.

## WoW Forever (`.contrib/.db/forever/`)

### Porting existing content

- Keep content available between the [Forever baseline](.contrib/.db/forever/.config/.main.lua)
  of 1.60.0 and the 1.80.0 cutoff. Drop `ADDED_*` before 1.60.1 and
  `REMOVED_*` or `DELETED_*` at or after 1.80.0.
- For `x >= 1.80`, remove `#if AFTER x` branches, retaining any `#else`, and
  unwrap `#if BEFORE x`. Preserve `#if AFTER TBC` and `#if NOT OBJECTIVES`.
- Remove `SEASON_OF_DISCOVERY` blocks. Keep quests reused in Forever without
  their rune rewards. Strip achievements absent from the Forever client's
  `Achievement` DB2.

### Timelines for new content

The [Forever](.contrib/.db/forever/.config/forever.config) and
[Forever debug](.contrib/.db/forever/.config/forever-debug.config) configurations
list only `requireSkill` in `InheritingFields`. The Parser skips automatic
`timeline` inheritance in these builds. Use the
[Forever timeline constants](.contrib/.db/forever/.config/constants/timelines.lua).

| Situation | Timeline |
| --- | --- |
| New live content or an area newly explorable in a classic zone | `timeline = { TIMELINE.ADDED_1_60_1 }` |
| Unconfirmed or unreleased content | `timeline = { TIMELINE.CREATED_1_60_1 }` hides the entry until a player reports it. |
| New reward on a pre-Forever quest | Put `timeline = { TIMELINE.ADDED_1_60_1 }` on the item. |
| Reward introduced with a new Forever quest | Use plain `i(itemID)` without a separate item timeline. |

A quest with no known starter stays unconfirmed. A `qs` item, object `provider`,
the header's `aqd` or `hqd`, or a preceding quest ending at the giver can
confirm the starter even without a direct `qg`.

### Shared systems and races

- Keep systems such as Craftsman's Writs, Waylaid Crates, and Library Books in
  `forever/expansion features/`. Define reusable headers once in
  [`shared/lib/Headers/Forever/`](.contrib/.db/shared/lib/Headers/Forever/).
  Duplicate definitions cause `createHeader` to fail.
- Check the target client's `CharBaseInfo` on Wago for race and class availability.
  Wowhead quest race masks can miss Forever combinations such as Undead Paladin,
  Dwarf Shaman, Gnome Priest, Human Hunter, Orc Mage, and Troll Warlock.
- Use the [Forever class race constants](.contrib/.db/forever/.config/constants/races.lua).
  The [shared race IDs](.contrib/.db/shared/constants/raceIDs.lua) define
  `SKYBORNE_ALLIANCE` (95) and `SKYBORNE_HORDE` (96).
