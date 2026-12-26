-- Run from the repository root with lua5.1 tests/encounter-journal-lookup.lua .
-- Exercise both directions of boss lookups through ATT's classes, guide cache,
-- field indexes, links and tooltip filters without a running WoW client.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local function noop() end
local function yes() return true end
local function no() return false end

-- Only the shared helpers and tooltip handlers are needed from files that
-- also start the addon, install UI hooks or load the full item database.
local function section(file, first, after)
	local handle = assert(io.open(root .. "/" .. file, "r"))
	local source = handle:read("*a"):gsub("\r\n", "\n")
	handle:close()
	local start = assert(source:find(first, 1, true), first)
	local stop = assert(source:find(after, start, true), after)
	return source:sub(start, stop - 1)
end

-- The tests run inside a heroic dungeon. NPC names and displays are seeded
-- directly, so no model or tooltip needs to be drawn by the client.
C_Item, C_Map = {}, {}
TOOLTIP_UNIT_LEVEL, TOOLTIP_UNIT_LEVEL_TYPE, ELITE = "%s", "%s %s", "Elite"
CreateFrame = function() return { SetPoint = noop, SetSize = noop, Hide = noop } end
GetDifficultyInfo, IsInInstance = tostring, yes
GetInstanceInfo = function() return "Grim Batol", "party", 2 end
function string:split(value)
	local parts = {}
	for part in (value .. self):gmatch("(.-)" .. self) do parts[#parts + 1] = part end
	return unpack(parts)
end

-- Each simulated client has fresh class definitions and caches. Only the
-- quest fields imported by the encounter, NPC and object classes are needed.
local function client(build, lookup, creature)
	EJ_GetEncounterInfo, EJ_GetCreatureInfo = lookup, creature
	local app = {
		GameBuildVersion = build, EmptyTable = {}, CallbackHandlers = {}, MetaTable = {}, WOWAPI = {},
		L = { HEADER_EVENTS = {} }, ObjectNames = { [10] = "Chest" },
		ChatCommands = { Add = noop }, Memory = { AddRoot = noop, AddClassCache = noop },
		AddEventHandler = noop, AddEventHandlerOnce = noop, AddEventRegistration = noop,
		asset = tostring, ReturnTrue = yes, ReturnFalse = no, PrintDebug = error, PrintTable = error,
		Modules = { Events = { Fields = {} }, RetrievingData = {},
			Filter = { Filters = { RecursiveCharacterRequirementsFilter = yes } } },
		NestObject = noop, CreateVisualHeaderWithGroups = noop, TopLevelUpdateGroup = noop, FillGroups = noop,
		Sort = noop, SortDefaults = {},
	}
	local function loadModule(path)
		assert(loadfile(root .. "/" .. path .. ".lua"))("ATT", app)
	end
	loadModule("lib/Table")
	assert(loadstring("local app = ...\n" .. section("src/base.lua",
		"local function AssignChildren(", "app.GetNameFromProvider =")))(app)
	loadModule("src/Cache")
	loadModule("src/Classes/base")
	loadModule("src/Classes/Difficulty")
	app.CreateClass("Quest", "questID", {
		saved = yes, trackable = yes, altcollected = no, isOneTimeQuestUnavailable = no, OnSetVisibility = noop,
	})
	app.GlobalVariants.AndLockCriteria = { __name = "AndLockCriteria", __condition = no }
	loadModule("src/Classes/Encounter")
	loadModule("src/Classes/NPC")
	loadModule("src/Classes/Objects")
	assert(loadstring(section("src/Classes/Item.lua", "local _, app = ...", 'local CLASS = "Item"')))("ATT", app)
	app.__CreateObject = app.CloneObject
	app.AddEventHandler = function(event, handler)
		if event == "OnLoad" then handler() end
	end
	loadModule("src/Modules/Search")
	return app
end

-- Sorting is disabled above so the expected matches can use insertion order.
local function matches(app, link, field, id, ...)
	local rows, key, value = app.SearchForLink(link)
	local expected = { ... }
	assert(key == field and value == id and #rows == #expected, link)
	for i, row in ipairs(expected) do assert(rows[i] == row, link) end
end

-- Grim Batol has multiple difficulties under one ATT key. The fake journal
-- returns two models to exercise both the row portrait and the whole tooltip.
local calls, models = {}, {}
local app = client(120107, function(id)
	assert(id == 2617 or id == 191)
	calls[id] = (calls[id] or 0) + 1
	local name = id == 2617 and "General Umbriss" or "Daakara"
	return name, "Lore " .. id, id, nil, "|cffffd100|Hjournal:1:" .. id .. ":2|h[" .. name .. "]|h|r"
end, function(i, id)
	assert(id == 2617 or id == 191)
	models[id] = (models[id] or 0) + 1
	if i <= 2 then return i, nil, nil, id * 10 + i end
end)
local normal = app.CreateEncounter(131, { npcID = 39625, journalEncounterID = 2617, g = { { itemID = 56115 } } })
local heroic = app.CreateEncounter(131, { npcID = 39625, journalEncounterID = 2617, g = { { itemID = 56440 } } })
local holiday = app.CreateEncounter(131, { npcID = 39625, journalEncounterID = 2617, e = 587 })
local instance = { g = {
	app.CreateDifficulty(1, { normal }), app.CreateDifficulty(2, { heroic }), app.CreateDifficulty(24, { holiday }),
} }
app.AssignChildren(instance)
app.CacheFields(instance)
assert(normal.key == "encounterID" and normal.hash == "encounterID131:39625-1")
assert(heroic.hash == "encounterID131:39625-2" and heroic.icon:find("Heroic"))
assert(normal.name == "General Umbriss" and heroic.lore == "Lore 2617")
assert(heroic.displayID == 26171 and normal.displayInfo[2] == 26172)
assert(heroic.displayInfo == normal.displayInfo and #heroic.displayInfo == 2)
matches(app, normal.silentLink, "journalEncounterID", 2617, normal, heroic, holiday)
matches(app, "journalEncounterID:2617", "journalEncounterID", 2617, normal, heroic, holiday)
matches(app, "encounterID:131", "encounterID", 131, normal, heroic, holiday)
matches(app, "journal:1:131", "journalEncounterID", 131)
matches(app, "journal:0:2617", "journalInstanceID", 2617)
assert(app.SearchForObject("encounterID", 131, "key") == normal)
assert(app.SearchForObject("itemID", 56440) == heroic.g[1])
assert(holiday.e == 587 and holiday.name == normal.name)
-- Synthetic alternate keys isolate cache identity from both ATT key and
-- difficulty. A selector still refers to the original encounter key.
local copy = app.CreateEncounter(9001, { journalEncounterID = 2617 })
local other = app.CreateEncounter(131, { journalEncounterID = 191 })
assert(copy.name == normal.name and copy.displayInfo == normal.displayInfo)
assert(other.name == "Daakara" and other.displayID == 1911)
local selector = { sym = { { "select", "encounterID", 131 } } }
app.CacheFields(selector)
assert(app.SearchForObject("encounterIDRef", 131) == selector)
assert(not app.SearchForObject("journalEncounterIDRef", 2617))
assert(calls[2617] == 1 and models[2617] == 3)

-- Raw searches include all rows. Guide pins and links must filter them
-- before merging loot. An item button on the same pin stays an item tooltip.
local env = setmetatable({
	app = app, GetRelativeValue = app.GetRelativeValue, CreateObject = app.CloneObject,
	GroupMatchesParams = app.GroupMatchesParams, UpdatedAtGeneration = {}, SearchUpdateGeneration = 0,
	SearchForObject = app.SearchForObject, CanAttachTooltips = yes, SafeGetOwner = function(t) return t.owner end,
	TooltipUtil = { GetDisplayedItem = noop, GetDisplayedUnit = noop }, SafeGetName = noop, SafelyCheckTooltipForUnitInfo = noop,
	issecretvalue = no, IgnoredTypes = {}, TooltipTypes = { Item = "itemID" },
}, { __index = _G })
local search = setfenv(assert(loadstring(section("AllTheThings.lua",
	"local function GetSearchResults(", "-- Track the NPC whose merchant window") .. "return GetSearchResults")), env)()
local result = search(app.SearchForLink, normal.silentLink)
assert(result.key == "encounterID" and result.encounterID == 131 and result.difficultyID == 2)
assert(#result.g == 1 and result.g[1].itemID == 56440)
local tooltip = "src/Modules/Tooltip.lua"
local attach = setfenv(assert(loadstring(section(tooltip, "local AttachTypicalSearchResults", "-- Secret Unit Tooltips")
	.. section(tooltip, "local function AttachTooltip(self, ttdata)", 'app.AddEventRegistration("TOOLTIP_DATA_UPDATE"')
	.. "return AttachTooltip")), env)()
local pin = { AllTheThingsOnTooltipClearedHook = true, owner = { encounterID = 2617 } }
env.AttachTooltipSearchResults = function(self, method, field, id, options)
	assert(field == "journalEncounterID" and id == 2617 and options.AppendSearchParams[1] == "field")
	self.result = search(method, field, id, options)
end
assert(attach(pin) and pin.result.encounterID == 131 and pin.result.g[1].itemID == 56440)
pin.owner.itemID = 56440
env.AttachTooltipSearchResults = function(_, _, field, id) assert(field == "itemID" and id == 56440) end
assert(attach(pin, { type = "Item", id = 56440 }) and pin.ATT_SearchField == "itemID")

-- Only the newer Zul'Aman has a journal. Warming Daakara's cache must not
-- change Zul'jin's name, models or links, even though both are e(191).
app.NPCNameFromID[130255], app.NPCDisplayIDFromID[130255] = "Zul'jin", 987
local zuljin = app.CreateEncounter(191, { npcID = 130255 })
local daakara = app.CreateEncounter(191, { npcID = 23863, journalEncounterID = 191 })
app.CacheFields({ g = { zuljin, daakara } })
assert(daakara.name == "Daakara" and daakara.displayInfo[1] == 1911)
assert(zuljin.name == "Zul'jin" and not zuljin.lore and not zuljin.silentLink)
assert(not zuljin.displayInfo and not zuljin.displayID and app.GetDisplayID(zuljin) == 987)
matches(app, "journal:1:191", "journalEncounterID", 191, daakara)
matches(app, "encounterID:191", "encounterID", 191, zuljin, daakara)

-- Retail Ribbly and invalid tags have no guide details. The fake API would
-- reject any attempt to look up the ATT key. Keep provider and NPC names.
app.NPCNameFromID[9543] = "Ribbly"
local ribbly = app.CreateEncounter(9543, { npcID = 9543 })
app.CacheFields(ribbly)
assert(ribbly.name == "Ribbly" and not ribbly.silentLink)
matches(app, "journal:1:9543", "journalEncounterID", 9543)
assert(app.CreateEncounter(1, { providers = { { "o", 10 } } }).name == "Chest")
for _, id in ipairs({ 0, -1, 0.5, "191" }) do
	local invalid = app.CreateEncounter(9543, { crs = { 9543 }, journalEncounterID = id })
	assert(invalid.name == "Ribbly" and not invalid.lore and not invalid.silentLink)
	assert(not invalid.displayID and not invalid.displayInfo)
	app.CacheFields(invalid)
end
for _, id in ipairs({ 0, -1, 0.5 }) do matches(app, "journal:1:" .. id, "journalEncounterID", id) end

-- The NPC fallback is temporary. On the same row a later guide reply fills
-- the missing name, link and models without replacing the earlier lore.
local ready, secondModel
local partial = client(60000, function(id)
	assert(id == 2617)
	if ready then return "Umbriss", nil, nil, nil, "journal:1:2617" end
	return "", "History", nil, nil, ""
end, function(i, id)
	assert(id == 2617)
	if i == 1 then return i, nil, nil, ready and 123 or 0 end
	if i == 2 then return i, nil, nil, secondModel end
end)
partial.NPCNameFromID[39625], partial.NPCDisplayIDFromID[39625] = "NPC", 987
local boss = partial.CreateEncounter(131, { npcID = 39625, journalEncounterID = 2617, questID = 1 })
assert(boss.trackable and boss.saved and boss.name == "NPC" and boss.lore == "History" and not boss.silentLink)
assert(not boss.displayInfo and partial.GetDisplayID(boss) == 987)
ready = true
assert(boss.name == "Umbriss" and boss.silentLink == "journal:1:2617" and boss.lore == "History")
assert(partial.GetDisplayID(boss) == 123 and not boss.displayInfo)
secondModel = 456
assert(boss.displayInfo[1] == 123 and boss.displayInfo[2] == 456)
local textOnly = client(120107, function() return "Umbriss" end)
local text = textOnly.CreateEncounter(131, { journalEncounterID = 2617 })
assert(text.name == "Umbriss" and not text.displayID and not text.displayInfo)

-- Older clients keep NPC/object classes. The tag is still searchable in
-- Mists and Cataclysm, even where the APIs exist but cannot be called.
local mists = client(50504, error, error)
local dwarf = mists.CreateEncounter(9543, { npcID = 9543, journalEncounterID = 382 })
local charlga = mists.CreateEncounter(901, { cr = 4421, providers = {}, journalEncounterID = 442 })
mists.CacheFields({ g = { dwarf, charlga } })
assert(dwarf.key == "npcID" and dwarf.encounterID == 9543 and charlga.npcID == 4421)
matches(mists, "journal:1:382", "journalEncounterID", 382, dwarf)
matches(mists, "journalEncounterID:442", "journalEncounterID", 442, charlga)
matches(mists, "journal:1:901", "journalEncounterID", 901)
matches(mists, "encounterID:901", "encounterID", 901, charlga)
local cata = client(40402, error, error)
local raid = cata.CreateEncounter(191, { npcID = 23863 })
local dungeon = cata.CreateEncounter(191, { npcID = 23863, journalEncounterID = 191 })
cata.CacheFields({ g = { raid, dungeon } })
matches(cata, "journal:1:191", "journalEncounterID", 191, dungeon)
matches(cata, "encounterID:191", "encounterID", 191, raid, dungeon)
local missing = client(120107, nil, error)
local chest = missing.CreateEncounter(131, { providers = { { "o", 10 } }, journalEncounterID = 2617 })
missing.CacheFields(chest)
assert(chest.key == "objectID" and chest.name == "Chest" and chest.encounterID == 131)
matches(missing, "journal:1:2617", "journalEncounterID", 2617, chest)
print("Encounter journal lookup passed.")
