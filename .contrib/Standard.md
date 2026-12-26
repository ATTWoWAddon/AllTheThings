# ATT database style guide

Use these Lua examples to start a file or add a record to the Standard database.
[AGENTS.md](../AGENTS.md#sources-for-data-changes) covers evidence for changes.
[CLAUDE.md](../CLAUDE.md#working-with-data) covers database conventions.

[File templates](#starting-a-data-file) · [Quests](#quests) ·
[Rare NPCs](#rare-npcs) · [Treasures](#treasures) · [Optional fields](#optional-fields)

The file examples show the nesting used in the linked sources. Replace the
insertion comments with records. Each record template ends in a comma so it
fits inside a child list. Keep the [constructor](.db/shared/functions/Shortcuts.lua)
and field names. Replace placeholders such as `giverID`, `x`, `y`, and `mapID`
with the record's values and update the name comments.

## Starting a data file

Start with a three-line comment naming the module. Choose the wrapper for
that category. If you are adding to an existing file, insert only the new
entries under the appropriate header.

### Zones

This [Ardenweald](.db/standard/02%20-%20Outdoor%20Zones/13%20Shadowlands/Ardenweald/Quests.lua)
example opens a quest list. Use `n(RARES, ...)` or `n(TREASURES, ...)` for
the other record templates below.

```lua
---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(SHADOWLANDS, ARDENWEALD, {
	n(QUESTS, {
		-- Insert zone quests here.
	}),
})
```

### Dungeons and raids

In [Algeth'ar Academy](.db/standard/01%20-%20Dungeons%20Raids/10%20-%20Dragonflight/Algeth%27ar%20Academy.lua),
the instance sits under its expansion. The first argument to `inst` is the
Encounter Journal instance ID.

```lua
-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

root(ROOTS.Instances, expansion(EXPANSION.DF, {
	inst(1201, {	-- Algeth'ar Academy
		n(QUESTS, {
			-- Insert instance quests here.
		}),
	}),
}))
```

### Expansion features

In [Return to Lordaeron](.db/standard/06%20-%20Expansion%20Features/09%20-%20Shadowlands/Bonus%20Story%20-%20Return%20to%20Lordaeron.lua),
the feature header sets `timeline` once. Both quests inherit it automatically
in Standard builds. See [Timelines](../CLAUDE.md#timelines) for child overrides,
shared headers, and the Forever exception.

```lua
-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, {
	header(HEADERS.Achievement, 15579, {	-- Return to Lordaeron
		timeline = { ADDED_9_2_5 },
		groups = {
			-- Only the quest IDs are shown to illustrate inheritance.
			q(65656),	-- Call to Lordaeron
			q(65655),	-- Eyes of the Wolf
		},
	}),
}))
```

### Player versus player

The [Cosmic season](.db/standard/08%20-%20PvP/09%20Shadowlands%20PvP%20Seasons/Shadowlands%20Season%203%20Cosmic.lua)
uses a season header inside `pvp(expansion(...))`. For a battleground, see
the `battleground` call in [Warsong Gulch](.db/standard/08%20-%20PvP/Battlegrounds/Warsong%20Gulch.lua).

```lua
-----------------------------------------------
--      P L A Y E R   V S   P L A Y E R      --
-----------------------------------------------

root(ROOTS.PVP, pvp(expansion(EXPANSION.SL, {
	n(SEASON_COSMIC, {
		timeline = { ADDED_9_2_0, REMOVED_9_2_5, ADDED_10_0_2_LAUNCH },
		groups = {
			-- Insert season achievements and rewards here.
		},
	}),
})))
```

## Quests

See [quest conventions](../CLAUDE.md#quests) for placement, faction variants,
and the distinction between a starter item (`qs`) and a provided item (`qi`).
See [objectives](../CLAUDE.md#objectives) for creature references, item sources,
and counts.

### Braghe’s basic quest template

This quest has one prerequisite, one NPC giver, and one reward. Braghe uses
`sourceQuests` even for a single prerequisite so the list can grow.

```lua
q(questID, {	-- Quest name
	sourceQuests = { prerequisiteID },	-- Prerequisite name
	provider = { "n", giverID },	-- NPC name
	coord = { x, y, mapID },
	groups = {
		i(rewardID),	-- Reward name
	},
}),
```

### Quest field choices

| Field | One | Several |
| --- | --- | --- |
| Prerequisites | `sourceQuest = prerequisiteID` | `sourceQuests = { firstID, secondID }` |
| NPC givers | `qg = giverID` | `qgs = { firstID, secondID }` |
| Typed NPC providers | `provider = { "n", giverID }` | `providers = { { "n", firstID }, { "n", secondID } }` |
| Locations | `coord = { x, y, mapID }` | `coords = { { x1, y1, mapID }, { x2, y2, mapID } }` |

Braghe prefers typed providers because they also work with object starters.
The [Parser](src/Parser/Framework/Framework.Processing.cs) can merge eligible
NPC providers into `qgs`. Choose one representation for each giver.

### Braghe’s extended quest template

This item starts a quest with two possible prerequisites.
`sourceQuestNumRequired = 1` means either one suffices. Completing
`blockingQuestID` locks the quest. In [`lockCriteria`](.db/standard/00%20-%20DB/LockedQuestDB.lua),
the first number specifies how many conditions must match. Each condition
is a type followed by its value.

```lua
q(questID, {	-- Quest name
	qs = starterItemID,	-- Starter item (QS!)
	sourceQuests = {
		firstID,	-- First prerequisite
		secondID,	-- Second prerequisite
	},
	sourceQuestNumRequired = 1,
	lockCriteria = { 1, "questID", blockingQuestID },
	groups = {
		i(rewardID),	-- Reward name
	},
}),
```

### Crieve’s quest field order

Crieve groups fields in this order. Use only the fields the quest needs.

1. Giver (`qg`, `qgs`, or `provider`)
2. Related quests (`altQuests`, then `sourceQuest` or `sourceQuests`)
3. Location and availability (`coords`, `timeline`, `maps`, `races`, `classes`)
4. Flags such as `isDaily`, `isYearly`, `repeatable`, or `isBreadcrumb`
5. Other details (`crs`, `lvl`, `f`)
6. Handlers (`OnClick`, `OnInit`, `OnUpdate`, `OnTooltip`)
7. Children (`groups`)

## Rare NPCs

### Basic rare

Put the primary NPC ID in `n()`. If multiple IDs represent the same rare,
list the others in `crs`, as in [Helmix](.db/standard/02%20-%20Outdoor%20Zones/13%20Shadowlands/Zereth%20Mortis/Rares.lua).

```lua
n(rareID, {	-- Rare name
	coord = { x, y, mapID },
	questID = trackingQuestID,
	groups = {
		i(dropID),	-- Drop name
	},
}),
```

### Extended rare

[Morchok](.db/standard/02%20-%20Outdoor%20Zones/14%20Dragon%20Isles/The%20Waking%20Shores/Wrathion%20and%20Sabellian.lua)
illustrates a daily rare with a summoning cost. The item and quantity go in
`cost`. The drop goes in `groups`.

```lua
n(rareID, {	-- Rare name <Title>
	coord = { x, y, mapID },
	questID = trackingQuestID,
	isDaily = true,
	cost = { { "i", keyID, keyCount } },	-- Summoning keys
	groups = {
		i(dropID),	-- Drop name
	},
}),
```

## Treasures

### Basic treasure

The [Misty Treasure Chest](.db/standard/02%20-%20Outdoor%20Zones/14%20Dragon%20Isles/The%20Waking%20Shores/Treasures.lua)
entry puts the tracking quest on the chest and the loot in `groups`.

```lua
o(objectID, {	-- Treasure name
	coord = { x, y, mapID },
	questID = trackingQuestID,
	groups = {
		i(lootID),	-- Loot name
	},
}),
```

### Extended treasure

[Locked Provis Cache](.db/standard/02%20-%20Outdoor%20Zones/13%20Shadowlands/Zereth%20Mortis/Treasure%20Chests.lua)
uses one key. Opening the cache and collecting the reward have separate
tracking quests. Put each `questID` on the record it tracks.

```lua
o(cacheID, {	-- Cache name
	coord = { x, y, mapID },
	questID = cacheQuestID,
	cost = { { "i", keyID, 1 } },	-- Cache key
	groups = {
		i(lootID, {	-- Loot name
			questID = lootQuestID,
		}),
	},
}),
```

## Optional fields

| Purpose | Fields to consider |
| --- | --- |
| Display text | Supply `name` only if the game never loads the name. See [formatting](../CLAUDE.md#formatting) and [localized descriptions](#localized-descriptions) for `description`. |
| Additional locations or creatures | `maps = { otherMapID }` or `crs = { otherNPCID }` |
| Alternate quests | `altQuests = { alternateID }` |
| Eligibility | `races`, `classes`, or `customCollect` |
| Quest type | `isBreadcrumb` or `isWorldQuest` |
| Repeatability | Choose the applicable reset flag (`isDaily`, `isWeekly`, `isMonthly`, `isYearly`) or `repeatable` for a repeatable entry without a fixed reset. |
| Item cost | `cost = { { "i", itemID, quantity } }` on the record that requires the item |

### Localized descriptions

Keep translation tables outside item and object records. Register each description
once with `createLocalizationString`, a unique `constant`, `export = true`, and
the English hint in `text.en`. Add translations to `text` as they become available.

- **One file.** Define the string near the top of the file and store the returned
  reference in a local variable. [Molten Front](.db/standard/06%20-%20Expansion%20Features/04%20-%20Cataclysm/Molten%20Front.lua)
  uses `description = SMOKE_STAINED_LOCKET_DESCRIPTION` on the quest item.
- **Multiple files.** Register the string once in [shared/lib/Strings/Database](.db/shared/lib/Strings/Database).
  Each Blackrock Spire file uses `description = [[~L.DOOMRIGGERS_COFFER_DESCRIPTION]]`
  for the same directions. Lua reads the text inside `[[...]]` as a string.
  The Parser turns the `~L.` reference into a lookup.

If the hint only applies to certain builds, keep the definition and its uses
under matching version conditions.
