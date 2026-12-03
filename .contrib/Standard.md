# ATT database style guide

Use these examples when adding a data file or writing a quest, rare NPC, or treasure entry.
The templates use placeholders such as `questID`, `XX.X`, `YY.Y`, and `ADDED_TEMP`.
Replace them with values for the record. The extended templates collect optional fields
in one place. Choose the flags that apply to the entry.

## Starting a data file

Start with a three-line comment naming the module (the main category). Put `root()`
on the next line and pass the matching `ROOTS` constant. The call encloses the
category's data. Set `timeline` on the group where the content was introduced.
Use `bubbleDown` when child entries should inherit a shared timeline.

### Zones

```lua
---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------
root(ROOTS.Zones, m(SHADOWLANDS, {
	m(ARDENWEALD, {
		timeline = { ADDED_TEMP },
		groups = {
		},
	}),
}))
```

### Dungeons and raids

```lua
-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------
root(ROOTS.Instances, expansion(EXPANSION.DF, {
	inst(1201, {	-- Algeth'ar Academy
		timeline = { ADDED_TEMP },
		groups = {
		},
	}),
}))
```

### Expansion features

```lua
-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------
root(ROOTS.ExpansionFeatures, expansion(EXPANSION.SL, {
	n(ALLIED_RACES, {
		timeline = { ADDED_TEMP },
		groups = {
		},
	}),
}))
```

### Player versus player

A season can have its own timeline under the expansion. This earlier example
uses `header()`. The Cosmic season data now puts the timeline on
`n(SEASON_COSMIC, ...)`. [Cosmic season data](.db/standard/08%20-%20PvP/09%20Shadowlands%20PvP%20Seasons/Shadowlands%20Season%203%20Cosmic.lua)

```lua
-----------------------------------------------
--      P L A Y E R   V S   P L A Y E R      --
-----------------------------------------------
root(ROOTS.PVP, pvp(expansion(EXPANSION.SL, {
	header(HEADERS.Achievement, SEASON_COSMIC, {
		timeline = { ADDED_TEMP },
		groups = {
		},
	}),
})));
```

## Quests

### Braghe’s basic quest template

Use the prerequisite's ID in `sourceQuests` and the giver's NPC ID in `provider`.
Rewards go in `groups`.

```lua
q(questID, {	-- Quest Name
	sourceQuests = { questID },	-- Quest Name
	provider = { "n", npcID },	-- Npc Name
	coord = { XX.X, YY.Y, MAPID_CONSTANT },
	groups = {
		i(itemID),	-- Item Name
	},
}),
```

### Quest field choices

**Prerequisites.** `sourceQuest = questID` takes one ID. `sourceQuests = { questID }`
takes a list. Braghe uses the list for a single prerequisite as well, so adding
another quest only adds a row. He points out that `maps`, `altQuests`, `classes`,
and `races` commonly use lists even for one entry.

```lua
sourceQuests = {
	questID1,
	questID2,
},
```

**Quest givers.** Use `qg = npcID` for one quest giver or `qgs = { npcID1, npcID2 }`
for several. Braghe prefers `provider` and `providers` because the same fields
also describe quests started by an item (`{ "i", itemID }`) or an object
(`{ "o", objectID }`). A single NPC is `provider = { "n", npcID }`. For several
NPCs, use a list of typed pairs. The parser can merge eligible NPC providers
into `qgs`. [Quest processing](src/Parser/Framework/Framework.Processing.cs)

```lua
providers = {
	{ "n", npcID1 },
	{ "n", npcID2 },
},
```

**Coordinates.** The templates use `coord` for one location. Use `coords` to list
several locations.

### Braghe’s extended quest template

The `lockCriteria` line below is shorthand. For a quest blocked by completion
of another quest, write `lockCriteria = { 1, "questID", otherQuestID }`. The
first value is the number of conditions that must match, followed by condition
types and their values. [Quest lock examples](.db/standard/00%20-%20DB/LockedQuestDB.lua)

```lua
q(questID, {	-- Quest Name
	name = "Quest Name, if the name will NEVER load in game",
	description = "Text",
	sourceQuests = { questID },	-- Quest Name
	sourceQuestNumRequired = number,
	altQuests = { questID },	-- Quest Name
	qs = itemID,	-- Quest Item (QS!)
	provider = { "n", npcID },	-- Npc Name
	coord = { XX.X, YY.Y, MAPID_CONSTANT },
	timeline = { timeline },
	maps = { MAPID_CONSTANT },
	cost = { { "i", itemID, number } },	-- numberxItem Name
	races = { raceID },
	classes = { classID },
	lockCriteria = { criteriaID },
	customCollect = { customID },
	isBreadcrumb = true,
	isWorldQuest = true,
	repeatable = true,
	isYearly = true,
	isMonthly = true,
	isWeekly = true,
	isDaily = true,
	qi = itemID,	-- Quest Item (QI!)
	groups = {
		i(itemID),	-- Item Name
	},
}),
```

### Crieve’s quest field order

1. `qg`, `qgs`, or `provider`
2. `altQuests`
3. `sourceQuest` or `sourceQuests`
4. `coords`
5. `timeline`
6. `maps`
7. `races`
8. `classes`
9. `isDaily`, `isYearly`, `repeatable`, or `isBreadcrumb` (these rarely occur together)
10. `crs`
11. `lvl`
12. `f`
13. `OnClick`
14. `OnInit`
15. `OnUpdate`
16. `OnTooltip`
17. `groups`

## Rare NPCs

### Basic rare

```lua
n(npcID, {	-- Name
	description = "Text",
	crs = { npcID },	-- Npc Name
	coord = { XX.X, YY.Y, MAPID_CONSTANT },
	questID = questID,
	isDaily = true,
	groups = {
		i(itemID),	-- Item Name
	},
}),
```

**Helmix.** This historical example groups three NPC IDs under one rare. The
Zereth Mortis data now uses `183748` as the main NPC and includes `184804` in
`crs`. [Helmix in Zereth Mortis](.db/standard/02%20-%20Outdoor%20Zones/13%20Shadowlands/Zereth%20Mortis/Rares.lua)

```lua
n(184804, {	-- Helmix
	description = "Will call out an emote\"The ground vibrates... something burrows beneath the surface!\" in the zone when spawned",
	crs = {
		183749,	-- Helmix
		183748,	-- Helmix
	},
	coord = { 58.2, 68.3, ZERETH_MORTIS },
	questID = 65551,
	groups = {
		i(189931),	-- Annelid's Hinge Wrappings
		i(189965),	-- Armored Cuffs of the Unbroken
		i(190056),	-- Enlightened Explorer's Lantern
		i(190054),	-- Facet Sharpening Crossbow
	},
}),
```

### Extended rare

```lua
n(npcID, {	-- Name
	description = "Text",
	crs = { npcID },	-- Npc Name
	coord = { XX.X, YY.Y, MAPID_CONSTANT },
	maps = { MAPID_CONSTANT },
	questID = questID,
	isDaily = true,
	isWeekly = true,
	isMonthly = true,
	isYearly = true,
	repeatable = true,
	cost = { { "i", itemID, number }, },	-- numberxItem Name
	timeline = { timeline },
	groups = {
		i(itemID),	-- Item Name
	},
}),
```

**Morchok.** This example shows an item cost for summoning a rare. It records
20 Restored Obsidian Keys. The Waking Shores entry now lists 10.
[Morchok in the Waking Shores](.db/standard/02%20-%20Outdoor%20Zones/14%20Dragon%20Isles/The%20Waking%20Shores/Wrathion%20and%20Sabellian.lua)

```lua
n(187306, {	-- Morchok <Harbinger of Twilight>
	description = "Restore 20 Obsidian Keys to Igys the Believer.",
	coord = { 32.2, 51.9, THE_WAKING_SHORES },
	questID = 74067,
	isDaily = true,
	cost = { { "i", 191264, 20 }, },	-- 20x Restored Obsidian Key
	groups = {
		i(200207),	-- Petrified Fungal Spores
	},
}),
```

## Treasures

### Basic treasure

```lua
o(objectID, {	-- Object Name
	description = "Text",
	coord = { XX.X, YY.Y, MAPID_CONSTANT },
	questID = questID,
	groups = {
		i(itemID),	-- Item Name
	},
}),
```

**Misty Treasure Chest.** The object has a location, a quest ID for tracking
collection, and one item in `groups`. [Treasures in the Waking Shores](.db/standard/02%20-%20Outdoor%20Zones/14%20Dragon%20Isles/The%20Waking%20Shores/Treasures.lua)

```lua
o(375668, {	-- Misty Treasure Chest
	description = "Stand on the Handhold sticking out of the waterfall and walk forward to find this treasure (it's very hidden behind the water).",
	coord = { 58.6, 53.1, THE_WAKING_SHORES },
	questID = 65646,
	groups = {
		i(202194),	-- Misty Satchel
	},
}),
```

### Extended treasure

```lua
o(objectID, {	-- Object Name
	description = "Text",
	crs = { npcID },	-- Npc Name
	sourceQuests = { questID },	-- Quest Name
	coord = { XX.X, YY.Y, MAPID_CONSTANT },
	maps = { MAPID_CONSTANT },
	questID = questID,
	isDaily = true,
	isWeekly = true,
	isMonthly = true,
	isYearly = true,
	repeatable = true,
	cost = { { "i", itemID, number }, },	-- numberxItem Name
	timeline = { timeline },
	groups = {
		i(itemID),	-- Item Name
	},
}),
```

**Provis Cache.** The key is the cost of opening the cache. The item inside
has its own quest ID. The Zereth Mortis data lists this object as *Locked
Provis Cache*. [Zereth Mortis treasure chests](.db/standard/02%20-%20Outdoor%20Zones/13%20Shadowlands/Zereth%20Mortis/Treasure%20Chests.lua)

```lua
o(373568, {	-- Provis Cache
	description = "Use Firim's Spare Forge-tap to gain 15xEphemera Strands(187728) to get Ephemera Orb(187787), not guaranteed.",
	coord = { 42.0, 51.9, ZERETH_MORTIS },
	questID = 65183,
	cost = { { "i", 188231, 1 }, },	-- 1xProvis Cache Key
	groups = {
		i(189710, {	-- Pocopoc's Ruby and Platinum Body
			questID = 65474,
		}),
	},
}),
```
