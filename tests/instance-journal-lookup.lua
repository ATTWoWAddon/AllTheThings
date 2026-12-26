-- Run from the repository root with lua5.1 tests/instance-journal-lookup.lua .
-- Exercise the real instance class, its cache and both directions of journal links.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local function noop() end
local function identity(value) return value end

-- Supply the WoW services used at file load. The cases use plain link payloads.
C_Map = { GetMapInfo = function(id) return { name = "Map " .. id } end }
C_MapExplorationInfo = {}
function string:split(value)
	local parts = {}
	for part in (value .. self):gmatch("(.-)" .. self) do parts[#parts + 1] = part end
	return unpack(parts)
end

-- Each client gets fresh class definitions, field indexes and cached API results.
local function client(build, lookup)
	EJ_GetInstanceInfo = lookup
	local app = {
		GameBuildVersion = build, EmptyTable = {}, CallbackHandlers = {}, MetaTable = {},
		L = { MAP_ID_TO_ZONE_TEXT = {}, HEADER_NAMES = { [1] = "Custom" }, HEADER_ICONS = {}, HEADER_LORE = {} },
		Memory = { AddRoot = noop, AddClassCache = noop }, ChatCommands = { Add = noop },
		AddEventHandler = noop, AddEventRegistration = noop, asset = identity,
		ReturnTrue = function() return true end, ReturnFalse = function() return false end,
		PrintDebug = error, PrintTable = error,
		CloneDictionary = function(from, to)
			for key, value in pairs(from) do
				if to[key] == nil then to[key] = value end
			end
		end,
		Modules = { Item = { CleanLink = identity }, Filter = { Filters = {} } },
		GetGroupItemIDWithModID = noop, GetItemIDAndModID = noop, NestObject = noop,
		__CreateObject = noop, CreateVisualHeaderWithGroups = noop,
		Sort = noop, SortDefaults = {}, wipearray = noop,
	}
	local function loadModule(file)
		assert(loadfile(root .. "/src/" .. file .. ".lua"))("AllTheThings", app)
	end
	loadModule("Cache")
	loadModule("Classes/base")
	loadModule("Classes/Maps")
	app.AddEventHandler = function(event, handler)
		if event == "OnLoad" then handler() end
	end
	loadModule("Modules/Search")
	return app
end

-- Simulate two wings sharing an ATT key and a map. The journal ID alone selects
-- the entry. An instance with no journal must never pick up a namesake's cache.
local calls = {}
local app = client(120107, function(id)
	calls[id] = (calls[id] or 0) + 1
	return "Wing " .. id, "Lore " .. id, nil, nil, nil, id + 1000, nil, "journal:0:" .. id
end)
local function wing(key, journal)
	return app.CreateInstance(key, { mapID = 234, gameMapID = 429, journalInstanceID = journal })
end
local gardens, warpwood, retired = wing(429, 230), wing(429, 1276), wing(230)
assert(gardens.name == "Wing 230" and gardens.icon == 1230 and gardens.lore == "Lore 230")
assert(gardens.silentLink == "journal:0:230" and warpwood.name == "Wing 1276")
assert(retired.name == "Map 234" and retired.icon == "Category_Zones")
assert(retired.lore == nil and retired.silentLink == nil)
assert(wing(1234, 230).name == gardens.name and calls[230] == 1 and calls[1276] == 1)
assert(calls[429] == nil and calls[1234] == nil)

-- An instance link may share its number with another instance, a boss's
-- journal entry and a different boss's ATT key. Keep all three separate.
local boss = { key = "encounterID", encounterID = 231, journalEncounterID = 230 }
local unlisted = { key = "encounterID", encounterID = 230 }
app.AddGenericFieldConverter("encounterID")
app.AddGenericFieldConverter("journalEncounterID")
app.CacheFields({ g = { gardens, warpwood, retired, boss, unlisted } })
local function match(link, field, target)
	local rows, key, id = app.SearchForLink(link)
	assert(key == field and id == target[field] and #rows == 1 and rows[1] == target, link)
end
match(gardens.silentLink, "journalInstanceID", gardens)
match("journal:0:1276:1", "journalInstanceID", warpwood)
match("journalInstanceID:230", "journalInstanceID", gardens)
match("instanceID:230", "instanceID", retired)
match("journal:1:230", "journalEncounterID", boss)
match("encounterID:230", "encounterID", unlisted)
assert(#app.SearchForLink("journal:0:429") == 0)

-- The second copy of an entry belongs in the same journal result list. The
-- two keys continue to address different rows when searching ATT directly.
local holiday = wing(1234, 230)
app.CacheFields(holiday)
local entries = app.SearchForLink("journal:0:230")
assert(#entries == 2 and entries[1] == gardens and entries[2] == holiday)
match("instanceID:1234", "instanceID", holiday)

-- Attunements rebuilds both the instance and a difficulty's source parent.
-- Neither copy should lose its journal name or change its ATT search key.
local window = { SetData = function(self, data) self.data = data end }
app.CreateWindow = function(_, _, settings) settings.OnInit(window) end
app.CreateDifficulty = function(_, data) return data end
app.GetRelativeValue = noop
app.IsInDatabase = app.ReturnTrue
app.WOWAPI = {}
gardens.attunement = { { "i", 1 } }
local difficulty = { key = "difficultyID", difficultyID = 2, parent = gardens, attunement = gardens.attunement }
app.CacheFields({ g = { gardens, difficulty } })
assert(loadfile(root .. "/src/UI/Windows/Attunements.lua"))("AllTheThings", app)
window.data:OnUpdate()
local rows = window.data.g
assert(rows[1].name == gardens.name and rows[2].sourceParent.name == gardens.name)
assert(rows[1].attunementSearch == "instanceID:429" and rows[2].attunementSearch == "instanceID:429")

-- Missing or blank results keep the UI map and default icon. A later reply
-- can supply a missing field without losing previously returned lore.
local ready
local mists = client(50504, function(id)
	assert(id == 228)
	if ready then return "Blackrock Depths", nil, nil, nil, nil, 387 end
	return "", "History", nil, nil, nil, 0, nil, ""
end)
local depths = mists.CreateInstance(230, { maps = { 242 }, journalInstanceID = 228 })
assert(depths.name == "Map 242" and depths.icon == "Category_Zones")
assert(depths.lore == "History" and depths.silentLink == nil)
ready = true
assert(depths.name == "Blackrock Depths" and depths.icon == 387 and depths.lore == "History")
local custom = mists.CreateInstance(230, { headerID = 1, journalInstanceID = 228 })
assert(custom.name == "Custom")

-- No API, an unsupported build or a missing ID must skip the lookup entirely.
local function skip(clientApp, journal)
	local t = clientApp.CreateInstance(76, { mapID = 337, gameMapID = 859, savedInstanceID = 859, journalInstanceID = journal })
	assert(t.name == "Map 337" and t.icon == "Category_Zones" and not t.lore and not t.silentLink)
end
skip(client(120107, nil), 76)
skip(client(40402, error), 76)
skip(client(50504, error), nil)
skip(client(50504, error), 0)
print("Instance journal lookup passed.")
