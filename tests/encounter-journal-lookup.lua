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

-- Start in Heroic Grim Batol, then change difficulties in the Deadmines.
-- Seed NPC names and displays so the client need not draw a model or tooltip.
C_Item, C_Map = {}, {}
TOOLTIP_UNIT_LEVEL, TOOLTIP_UNIT_LEVEL_TYPE, ELITE = "%s", "%s %s", "Elite"
CreateFrame = function() return { SetPoint = noop, SetSize = noop, Hide = noop } end
GetDifficultyInfo, IsInInstance = tostring, yes
local dungeonName, currentDifficulty = "Grim Batol", 2
GetInstanceInfo = function() return dungeonName, "party", currentDifficulty end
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

-- Grim Batol shares a journal entry across difficulties. Glubtok has two.
-- Distinct lore and model IDs make cache collisions visible even for one NPC.
local names = { [2617] = "General Umbriss", [191] = "Daakara", [89] = "Glubtok", [2624] = "Glubtok" }
local calls, models = {}, {}
local app = client(120107, function(id)
	local name = assert(names[id])
	calls[id] = (calls[id] or 0) + 1
	local difficulty = id == 89 and 1 or 2
	return name, "Lore " .. id, id, nil, "|cffffd100|Hjournal:1:" .. id .. ":" .. difficulty .. "|h[" .. name .. "]|h|r"
end, function(i, id)
	assert(names[id])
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

-- Index both versions of Glubtok with the client's battle and journal IDs.
-- Keep one drop per difficulty to detect any merging of the two loot tables.
local function cacheGlubtok(app, normalBattle, heroicBattle, heroicJournal)
	local first = app.CreateEncounter(89, {
		npcID = 47162, dungeonEncounterID = normalBattle, journalEncounterID = 89, g = { { itemID = 2169 } },
	})
	local second = app.CreateEncounter(89, {
		npcID = 47162, dungeonEncounterID = heroicBattle, journalEncounterID = heroicJournal, g = { { itemID = 65163 } },
	})
	local groups = { g = { app.CreateDifficulty(1, { first }), app.CreateDifficulty(2, { second }) } }
	app.AssignChildren(groups)
	app.CacheFields(groups)
	return first, second
end

-- Each Retail link resolves to its own version before tooltip filtering,
-- even though both bosses have the same ATT key and NPC.
local glubtok, glubtokHeroic = cacheGlubtok(app, 2976, 2981, 2624)
assert(glubtok.lore == "Lore 89" and glubtokHeroic.lore == "Lore 2624")
assert(glubtok.displayInfo[1] == 891 and glubtokHeroic.displayInfo[1] == 26241)
matches(app, glubtok.silentLink, "journalEncounterID", 89, glubtok)
matches(app, glubtokHeroic.silentLink, "journalEncounterID", 2624, glubtokHeroic)
matches(app, "journalEncounterID:2624", "journalEncounterID", 2624, glubtokHeroic)
matches(app, "encounterID:89", "encounterID", 89, glubtok, glubtokHeroic)
-- Both the shared key and the matching guide link show the current loot table.
for difficulty, boss in ipairs({ glubtok, glubtokHeroic }) do
	dungeonName, currentDifficulty = "The Deadmines", difficulty
	for _, link in ipairs({ "encounterID:89", boss.silentLink }) do
		local found = search(app.SearchForLink, link)
		assert(found.journalEncounterID == boss.journalEncounterID and found.dungeonEncounterID == boss.dungeonEncounterID)
		assert(#found.g == 1 and found.g[1].itemID == boss.g[1].itemID)
	end
end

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
-- Both Classic journals list a single Glubtok entry for the two difficulties.
-- The Retail Heroic entry must not find either NPC on these clients.
for _, classic in ipairs({ cata, mists }) do
	local first, second = cacheGlubtok(classic, 1064, 1064, 89)
	matches(classic, "journal:1:89", "journalEncounterID", 89, first, second)
	matches(classic, "journal:1:2624", "journalEncounterID", 2624)
end
local missing = client(120107, nil, error)
local chest = missing.CreateEncounter(131, { providers = { { "o", 10 } }, journalEncounterID = 2617 })
missing.CacheFields(chest)
assert(chest.key == "objectID" and chest.name == "Chest" and chest.encounterID == 131)
matches(missing, "journal:1:2617", "journalEncounterID", 2617, chest)

-- Retail exports one side of these faction pairs. Count all placements,
-- including Galakras in World Events. The Nexus exports both commanders.
-- Key the expectations by journal ID, independently of the ATT boss key.
local factionCounts = {
	[634] = 2, [834] = 0,		-- Grand Champions
	[881] = 14, [868] = 0,		-- Galakras
	[1562] = 1, [1764] = 0,		-- Chess Event
	[1626] = 4, [1627] = 0,		-- Icecrown Gunship Battle
	[2323] = 5, [2341] = 0,		-- Jadefire Masters
	[2340] = 5, [2325] = 0,		-- Grong
	[2344] = 5, [2333] = 0,		-- Champion of the Light
	[2533] = 2, [2534] = 0,		-- Time-Lost Battlefield
	[833] = 2, [617] = 2,		-- Commander Kolurg and Commander Stoutbeard
}

-- Run the exported constructors with the US, non-seasonal inputs used by
-- the ID suite. Only boss fields enter the real cache, so unrelated items
-- and initialization hooks don't need their game APIs.
Enum = { FlightPathFaction = { Horde = 2 } }
GetCVar = function() return "US" end
C_Seasons = { GetActiveSeason = function() return 1 end }
local function identity(data) return data end
-- Some holiday item wrappers inspect and mutate their constructor result.
-- Give each unused object its own table even though we discard its loot.
local function emptyObject() return {} end

-- Load the actual no-journal exports through ATT's Classic encounter class.
-- Check the displayed NPC or chest for each battle, including fights that
-- the Parser would merge if both loot lists used the same ATT key.
local function checkClassicSources(flavor, build, season, npcs, objects)
	local classic, seen = client(build, nil, error), {}
	local sharedBattles = { [259906] = 3485, [665113] = 3487 }
	local function item(id) return { itemID = id } end
	local function hasDrop(group, id)
		for _, child in ipairs(group.g or group) do
			if child.itemID == id then return true end
		end
	end
	C_Seasons.GetActiveSeason = function() return season end
	local source = setmetatable({
		L = {}, Settings = {}, OnTooltipDB = {}, OnUpdateDB = {},
		OnInitDB = setmetatable({}, { __index = function() return identity end }),
		ResolveQuestData = identity, AddEventHandler = function(_, load) load({}) end,
		CreateItem = item, CreateItemSource = function(_, id) return item(id) end,
		CreateEncounter = function(id, data)
			if not (npcs[id] or objects[id]) then return {} end
			local label = flavor .. " e(" .. id .. ")"
			local field = objects[id] and "objectID" or "npcID"
			local row = classic.CreateEncounter(id, data)
			assert(not seen[id] and row.encounterID == id, label .. " duplicate or lost key")
			assert(row.key == field and row[field] == (npcs[id] or objects[id]), label .. " wrong source")
			local battle = sharedBattles[id] or id
			assert(row.dungeonEncounterID == battle and not row.journalEncounterID, label .. " wrong IDs")
			seen[id] = row
			return row
		end,
		CreateCustomHeader = function(_, data)
			-- Find the Opera by its shared loot, independent of the Parser's header number.
			if flavor == "VanillaSOD" and type(data) == "table" and hasDrop(data, 235889) then
				local plays = {}
				for _, child in ipairs(data.g or data) do
					if child.encounterID then plays[child.encounterID] = true end
				end
				assert(plays[3144] and plays[3168] and plays[3169], "Opera split its shared drops")
				seen.opera = true
			end
			return {}
		end,
	}, { __index = function() return emptyObject end })
	assert(loadfile(root .. "/db/" .. flavor .. "/Categories/Instances.lua"))("ATT", source)
	for id in pairs(npcs) do assert(seen[id], flavor .. " lost boss " .. id) end
	for id in pairs(objects) do assert(seen[id], flavor .. " lost chest " .. id) end
	if flavor == "Camelot" then
		assert(hasDrop(seen[3485], 279036) and hasDrop(seen[259906], 278964), "Sayaad drops merged")
		assert(hasDrop(seen[3487], 278940) and hasDrop(seen[665113], 278943), "Del'lynar drops merged")
		assert(seen[3490].npcID == 259912 and hasDrop(seen[3490], 269027), "Sonya lost her cache")
	else
		assert(seen.opera and not seen[3144].g and not seen[3168].g and not seen[3169].g, "Opera loot duplicated")
		local riders = seen[3145].crs
		assert((riders[1] == 238055 or riders[2] == 238055) and #seen[3145].cost == 3, "Dark Rider lost a reference")
	end
end

-- Barrow Deeps has nine battles but eleven separate loot sources. The
-- other three bosses have different names in the battle and NPC tables.
checkClassicSources("Camelot", 16001, 1, {
	[3483] = 259866, [3484] = 259907, [3485] = 259905, [259906] = 259906, [3486] = 259904,
	[3487] = 259911, [3488] = 259913, [3489] = 259902, [3491] = 259867,
	[3301] = 246016, [3355] = 250660, [3495] = 261316,
}, { [665113] = 665113, [3490] = 651023 })

-- Keep SoD bosses distinct from the removed dungeons on the same maps.
checkClassicSources("VanillaSOD", 11509, 2, {
	[2694] = 202699, [2697] = 201722, [2699] = 204068, [2704] = 204921,
	[2710] = 207356, [2825] = 209678, [2891] = 213334,
	[2899] = 215728, [2925] = 217280, [2927] = 220072, [2928] = 220007, [2935] = 218242, [2940] = 218537,
	[2952] = 218624, [2953] = 218819, [2954] = 221637, [2955] = 220833,
	[2956] = 221394, [2957] = 218721, [2958] = 221943, [2959] = 218571,
	[3018] = 227939, [3023] = 226923, [3024] = 227019, [3026] = 230302, [3027] = 6109,
	[3028] = 228022, [3029] = 226922, [3030] = 227140, [3031] = 227028, [3079] = 231494, [3080] = 232632,
	[3111] = 234880, [3112] = 235180, [3113] = 235197, [3114] = 235232,
	[3141] = 237964, [3143] = 237439, [3144] = 238428, [3145] = 238365, [3146] = 238024,
	[3152] = 238678, [3168] = 238422, [3169] = 238416, [3170] = 238233, [3171] = 238213, [3172] = 238234,
}, {})
C_Seasons.GetActiveSeason = function() return 1 end

-- Capture expected matches directly from the export before ATT indexes
-- them. An untagged boss with a matching ATT key must not become a match.
local function checkFactionLinks(flavor, build)
	local retail = client(build, error, error)
	local bosses, expected = {}, {}
	for id in pairs(factionCounts) do expected[id] = {} end
	local source = setmetatable({
		L = {}, Settings = {}, OnTooltipDB = {}, OnUpdateDB = {},
		OnInitDB = setmetatable({}, { __index = function() return identity end }),
		WOWAPI = { GetItemCount = function() return 0 end }, ResolveQuestData = identity,
		AddEventHandler = function(_, buildData) buildData({}) end,
		CreateEncounter = function(id, data)
			if type(data) ~= "table" then data = {} end
			local rows = expected[data.journalEncounterID]
			if rows or expected[id] then
				local boss = retail.CreateEncounter(id, {
					journalEncounterID = data.journalEncounterID, dungeonEncounterID = data.dungeonEncounterID,
				})
				bosses[#bosses + 1] = boss
				if rows then rows[#rows + 1] = boss end
			end
			return data
		end,
	}, { __index = function() return emptyObject end })
	for _, category in ipairs({ "Instances", "Holidays", "WorldEvents", "ExpansionFeatures" }) do
		assert(loadfile(root .. "/db/" .. flavor .. "/Categories/" .. category .. ".lua"))("ATT", source)
	end
	retail.CacheFields({ g = bosses })
	-- A shared battle or name cannot substitute for the other faction's
	-- entry. Give every chat link the same label to isolate its journal ID.
	for id, count in pairs(factionCounts) do
		local link = "journal:1:" .. id
		local rows = expected[id]
		assert(#rows == count, flavor .. " " .. link .. " expected " .. count .. " entries, got " .. #rows)
		matches(retail, link, "journalEncounterID", id, unpack(rows))
		matches(retail, "|cffffd100|H" .. link .. ":0|h[Boss]|h|r", "journalEncounterID", id, unpack(rows))
	end
end
checkFactionLinks("Standard", 120107)
checkFactionLinks(".ptr", 120200)
checkFactionLinks(".beta", 120001)
print("Encounter journal lookup passed.")
