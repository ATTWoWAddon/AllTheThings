-- Load after shared/.main.lua for the real ObjectDB proxy and API helpers.
-- Empty setup tables satisfy startup and strict global reads without game data.
ALLIANCE_ONLY, HORDE_ONLY, ALL_RACES, ALL_CLASSES = {}, {}, {}, {}
SKILL_ID_CONVERSION_TABLE, MERGE_OBJECT_FIELDS, MERGE_FROM_OBJECT_FIELDS = {}, {}, {}
MAPID_COORD_SHIFTS, MAPID_MERGE_REPLACEMENTS, FIRST_EXPANSION_PATCH = {}, {}, {}
SUPPORTED_LOCALES = { "en", "de", "es", "mx", "fr", "it", "ko", "pt", "ru", "cn", "tw" }
SORTABLE_FIELDS = { Fields = {} }
POST_PROCESSING_FUNCTIONS = {}
HeaderAssignments, SymSelectorAssignments, SymSelector, CustomHeaders = {}, {}, {}, {}
LocalizationStrings, Phases, RootCategoryHeaders = {}, {}, {}

-- IDs 101-103 are the shared controls. The CLI adds isolated ID maps separately.
-- Reference every ID so a failed merge cannot hide behind unused-name filtering.
AllTheThings.Zones = { { objectID = 101 }, { objectID = 102 }, { objectID = 103 } }
-- Standalone batch tests also use this fixture without .main.lua. When the
-- proxy is loaded, seed through it and keep its backing table for the merge.
local records = ObjectDB or {}
GlobalDBs = { ObjectDB = GlobalDBs and GlobalDBs.ObjectDB or records }
records[101] = { text = "First Lua" }
records[102] = { text = { en = "Middle Lua", tw = "Middle" }, model = 4321, ignoretsv = true }
records[103] = { text = "Last Lua" }
