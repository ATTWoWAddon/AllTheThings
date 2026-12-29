-- Defines the set of Fields which will be merged across all Sources of any object which matches the respective key Field
-- This makes it easy to ensure that certain types of groups always share common data, even when Sourced multiple times
-- e.g. if a group contains 'spellID=123' then all matching groups with 'spellID=123' will share the same 'type' and 'learnedAt' values
-- Reminder: This should match the 'compressed' field name, not necessarily the field name used in the db folders!

MERGE_OBJECT_FIELDS = {
	spellID = { "type","learnedAt","requireSkill","skillID" },
	recipeID = { "requireSkill","_requireSkill","learnedAt","skillID",
	-- #IF ANYCLASSIC
	-- Some Recipes are specifically marked with certain Phase values and this should apply to all versions of that Recipe
		"u",
	-- #ENDIF
	-- #IF FOREVER
	-- Class quest spells which are Character Unlocks rather than Recipes (forever/00 - Item DB/CharacterSpellDB.lua)
		"type","spellID",
	-- #ENDIF
	},
	speciesID = { "pb","crs","itemID" },
	-- Repeated references inherit the dungeon or raid's map and journal entry.
	-- Versions sharing an ATT key must declare different maps explicitly
	-- and use _drop when a journal entry belongs only to the newer version.
	instanceID = { "isRaid","gameMapID","journalInstanceID" },
	-- Share verified IDs with repeated references in this build. Set a different
	-- battle explicitly or use _drop for an incompatible difficulty or old raid.
	encounterID = { "journalEncounterID","dungeonEncounterID" },
	mapID = { "maps" },
	mountID = { "itemID", "_drop" },
	questID = { "type","sourceQuests","altQuests","isBreadcrumb","c","r","races","lvl","OnTooltip","_type","_area","_category","_text","name","description","nextQuests","isDaily","isMonthly","isYearly","repeatable","g","poiIDs","lc" },
	itemID = { "_class","_subclass","_inventoryType","ignoreBonus","minReputation","spellID","decorID","crs","mountID","speciesID","recipeID","questID","type","illusionID","b","factionID","repeatable","OnTooltip","requireSkill","buildingID","runeforgepowerID","conduitID","races","c","collectible","_wipe","lvl","r","q","petTypeID","f","learnedAt" },
	achID = { "_criteriaTreeID", "isGuild" },
}

-- Will eventually be removed as all 'merge' data is migrated to DB-scoped data
-- but dictates the allowed fields from any given Object which may be merged into matching
-- Objects elsewhere
MERGE_FROM_OBJECT_FIELDS = {
	artifactID = { "races" },
	speciesID = { "pb" },
	instanceID = { "isRaid","gameMapID","journalInstanceID" },
	encounterID = { "journalEncounterID","dungeonEncounterID" },
	mapID = { "maps" },
	questID = { "sourceQuests", "isBreadcrumb", "nextQuests" },
	itemID = { "collectible","c","customCollect","isWeekly","isYearly","isDaily","r","type","sourceQuests","sourceAchievements",},
	sourceID = { "requireSkill","races" },
	spellID = { "requireSkill", },
	-- #IF ANYCLASSIC
	-- Still some Recipes defining requireSkill directly on objects rather than using ProfessionDB
	recipeID = { "requireSkill" },
	-- #ENDIF
}
