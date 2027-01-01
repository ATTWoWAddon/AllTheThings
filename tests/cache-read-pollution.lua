-- Run from the repository root: lua5.1 tests/cache-read-pollution.lua
-- Verifies that read-only search cache lookups in src/Cache.lua (SearchForField, SearchForFieldInAllCaches,
-- SearchForManyInAllCaches, SearchForObject) return the expected groups without creating phantom field tables,
-- permanently storing empty lists on misses, or prematurely promoting LoneThings into wrapper tables.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(condition, message)
	assert(condition, message)
	total = total + 1
end

-- Stub unused WoW globals referenced when src/Cache.lua initializes.
local stub
stub = setmetatable({}, { __index = function() return stub end, __call = function() end })
setmetatable(_G, { __index = function() return stub end })
C_Map = { GetAreaInfo = function() return nil end, GetMapInfo = function() return nil end }
tremove = table.remove

local memoryRoots = {}
local app = setmetatable({
	EmptyFunction = function() end,
	EmptyTable = setmetatable({}, { __newindex = function() end }),
	ReturnTrue = function() return true end,
	ReturnFalse = function() return false end,
	L = { MAP_ID_TO_ZONE_TEXT = {}, HEADER_NAMES = {} },
	Memory = { AddRoot = function(name, t) memoryRoots[name] = t end },
	FunctionRunner = { Run = function() end, Queue = function() end },
	AddEventHandler = function() end,
	Sort = table.sort,
	SortDefaults = { Accessibility = function(a, b) return (a.rank or 0) < (b.rank or 0) end },
}, { __index = function() return stub end })

assert(loadfile(root .. "/lib/Table.lua"))("AllTheThings", app)
assert(loadfile(root .. "/src/Cache.lua"))("AllTheThings", app)

local AllCaches = assert(memoryRoots["search caches"], "search caches memory root missing")
local LoneThings = assert(memoryRoots["search caches: lone Things"], "lone Things memory root missing")
local dynamicCache = app.CreateDataCache("dynamic")

-- Populate default cache with lone and multi-entry groups, plus a separate dynamic cache entry.
local loneQuest = { key = "questID", questID = 10 }
local multiQuestA = { key = "questID", questID = 20, rank = 1 }
local multiQuestB = { key = "questID", questID = 20, rank = 2 }
local loneItem = { key = "itemID", itemID = 300, modItemID = 300 }
local modItem = { key = "itemID", itemID = 400, modItemID = 400.005 }
local loneFaction = { key = "factionID", factionID = 50 }
local dynamicQuest = { key = "questID", questID = 10, fromDynamic = true }

app.CacheFields({ g = { loneQuest, multiQuestA, multiQuestB, loneItem, modItem, loneFaction } }, true)
dynamicCache.CacheFields({ g = { dynamicQuest } }, true)

local defaultCache = AllCaches.default
local questTable = rawget(defaultCache, "questID")
local factionTable = rawget(defaultCache, "factionID")
local itemTable = rawget(defaultCache, "itemID")
local modItemTable = rawget(defaultCache, "modItemID")

-- SearchForField misses return EmptyTable without creating empty lists or new field tables.
local missField = app.SearchForField("nextQuests", 999)
check(missField == app.EmptyTable and #missField == 0, "missing field returns EmptyTable")
check(rawget(defaultCache, "nextQuests") == nil, "missing field does not create a field table")

local missID = app.SearchForField("questID", 999)
check(missID == app.EmptyTable and #missID == 0, "missing id returns EmptyTable")
check(rawget(questTable, 999) == nil, "missing id does not allocate an empty list in the cache")

-- SearchForFieldInAllCaches and SearchForManyInAllCaches merge caches without polluting or promoting lone Things.
local allFor10 = app.SearchForFieldInAllCaches("questID", 10)
check(#allFor10 == 2, "SearchForFieldInAllCaches finds lone Things across default and dynamic caches")
check(rawget(questTable, 10) == nil and LoneThings[questTable][10] == loneQuest,
	"SearchForFieldInAllCaches keeps default lone Thing unwrapped")
check(rawget(rawget(dynamicCache, "questID"), 10) == nil,
	"SearchForFieldInAllCaches keeps dynamic lone Thing unwrapped")

local allMiss = app.SearchForFieldInAllCaches("factionID", 999)
check(#allMiss == 0, "SearchForFieldInAllCaches miss returns empty result")
check(rawget(factionTable, 999) == nil, "SearchForFieldInAllCaches miss does not store empty list in default cache")
check(rawget(dynamicCache, "factionID") == nil, "SearchForFieldInAllCaches does not create missing field table in dynamic cache")

local many = app.SearchForManyInAllCaches("questID", { 10, 20, 888 })
check(#many == 4, "SearchForManyInAllCaches returns all matching groups across caches")
check(rawget(questTable, 888) == nil, "SearchForManyInAllCaches miss does not store empty list")
check(rawget(questTable, 10) == nil and LoneThings[questTable][10] == loneQuest,
	"SearchForManyInAllCaches keeps lone Thing unwrapped")

-- SearchForObject preserves LoneThings while supporting key/field matching and modItemID fallback.
check(app.SearchForObject("factionID", 50, "key") == loneFaction, "SearchForObject finds lone faction by key")
check(rawget(factionTable, 50) == nil and LoneThings[factionTable][50] == loneFaction,
	"SearchForObject keeps lone faction unwrapped")
check(app.SearchForObject("factionID", 999, "key") == nil, "SearchForObject miss returns nil")
check(rawget(factionTable, 999) == nil, "SearchForObject miss does not allocate an empty list")

check(app.SearchForObject("itemID", 300, "key") == loneItem, "SearchForObject finds plain lone item")
check(rawget(itemTable, 300) == nil and LoneThings[itemTable][300] == loneItem,
	"SearchForObject keeps lone item unwrapped")
check(app.SearchForObject("itemID", 400.005, "key") == modItem, "SearchForObject finds exact modItemID match")
check(rawget(modItemTable, 400.005) == nil and LoneThings[modItemTable][400.005] == modItem,
	"SearchForObject keeps lone modItemID unwrapped")
check(app.SearchForObject("itemID", 300.009, "key") == loneItem, "SearchForObject falls back from unknown modItemID to base itemID")
check(app.SearchForObject("questID", 20, "key") == multiQuestA, "SearchForObject sorts multi-entry results")

-- GetField continues to return a live mutable cache list for callers that insert into it.
local mutableList = app.GetField("explorationID", 777)
mutableList[#mutableList + 1] = { explorationID = 777 }
check(app.SearchForField("explorationID", 777)[1].explorationID == 777,
	"GetField still returns the live cache list for callers that append to it")

print(("cache-read-pollution: %d assertions passed"):format(total))
