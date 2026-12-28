-- Synthetic shared data for the Parser CLI cases in ObjectDBTsvIntegration.Tests.ps1.
-- Empty setup tables satisfy startup without any game data, Wago files or network calls.
ALLIANCE_ONLY, HORDE_ONLY, ALL_RACES, ALL_CLASSES = {}, {}, {}, {}
SKILL_ID_CONVERSION_TABLE, MERGE_OBJECT_FIELDS, MERGE_FROM_OBJECT_FIELDS = {}, {}, {}
MAPID_COORD_SHIFTS, MAPID_MERGE_REPLACEMENTS, FIRST_EXPANSION_PATCH = {}, {}, {}
SUPPORTED_LOCALES = { "en", "de", "es", "mx", "fr", "it", "ko", "pt", "ru", "cn", "tw" }
SORTABLE_FIELDS = { Fields = {} }
POST_PROCESSING_FUNCTIONS = {}

-- IDs 101-103 match the test TSV. Keys 1-3 would be parsed as an array.
-- Reference every ID so a failed merge cannot hide behind unused-name filtering.
AllTheThings.Zones = { { objectID = 101 }, { objectID = 102 }, { objectID = 103 } }
GlobalDBs = { ObjectDB = {
	[101] = { text = "First Lua" },
	[102] = { text = { en = "Middle Lua", tw = "Middle" } },
	[103] = { text = "Last Lua" },
} }
