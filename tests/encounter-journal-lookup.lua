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

-- Start in Heroic Grim Batol, then change instances and difficulties.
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
local function tooltipSearch(app)
	local env = setmetatable({
		app = app, GetRelativeValue = app.GetRelativeValue, CreateObject = app.CloneObject,
		GroupMatchesParams = app.GroupMatchesParams, UpdatedAtGeneration = {}, SearchUpdateGeneration = 0,
		SearchForObject = app.SearchForObject, CanAttachTooltips = yes, SafeGetOwner = function(t) return t.owner end,
		TooltipUtil = { GetDisplayedItem = noop, GetDisplayedUnit = noop }, SafeGetName = noop, SafelyCheckTooltipForUnitInfo = noop,
		issecretvalue = no, IgnoredTypes = {}, TooltipTypes = { Item = "itemID" },
	}, { __index = _G })
	local search = setfenv(assert(loadstring(section("AllTheThings.lua",
		"local function GetSearchResults(", "-- Track the NPC whose merchant window") .. "return GetSearchResults")), env)()
	return search, env
end
local search, env = tooltipSearch(app)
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
Enum = { FlightPathFaction = { Horde = 1, Alliance = 2 } }
GetCVar = function() return "US" end
C_Seasons = { GetActiveSeason = function() return 1 end }
local function identity(data) return data end
-- Some holiday item wrappers inspect and mutate their constructor result.
-- Give each unused object its own table even though we discard its loot.
local function emptyObject() return {} end

-- Load the first Siege encounter from the export. Keep the real difficulty
-- and faction checks, but only the item IDs from the loot constructors.
local function checkBoralusLinks(flavor, build, faction)
	local retail = client(build, function(id) return "Boss", "", id, nil, "journal:1:" .. id end)
	retail.FactionID = faction
	local groups, bosses = {}, {}
	local function item(id) return { itemID = id } end
	local source = setmetatable({
		L = {}, Settings = {}, OnTooltipDB = {}, OnUpdateDB = {}, FactionID = faction,
		OnInitDB = setmetatable({}, { __index = function() return identity end }),
		WOWAPI = { GetItemCount = function() return 0 end }, ResolveQuestData = identity,
		AddEventHandler = function(_, load) load({}) end,
		CreateItem = item, CreateItemSource = function(_, id) return item(id) end,
		CreateEncounter = function(id, data)
			-- Other faction wrappers still need their original providers.
			if id ~= 2132 and id ~= 2133 then return data or {} end
			local boss = retail.CreateEncounter(id, data)
			bosses[id] = boss
			return boss
		end,
		CreateDifficulty = function(id, data)
			if not data then return {} end
			local rows = {}
			for _, row in ipairs(data.g or data) do
				if row.encounterID then rows[#rows + 1] = row end
			end
			if #rows > 0 then
				groups[#groups + 1] = retail.CreateDifficulty(id, { difficulties = data.difficulties, g = rows })
			end
			return {}
		end,
	}, { __index = function() return emptyObject end })
	assert(loadfile(root .. "/db/" .. flavor .. "/Categories/Instances.lua"))("ATT", source)
	local siege = { g = groups }
	retail.AssignChildren(siege)
	retail.CacheFields(siege)
	local lookup = tooltipSearch(retail)
	dungeonName = "Siege of Boralus"
	local redhook = { 159972, 159973, 159968, 159965, 159427, 159969, 159251, 162541 }
	local boss = assert(bosses[2132])
	assert(boss.silentLink == "journal:1:2654" and boss.npcID == 128650 and not boss.nmr)
	assert(bosses[2133].npcID == 128649 and not bosses[2133].silentLink and #bosses[2133].g == 8)
	-- The source only has Heroic+. Preserve both lists and never resolve
	-- a Normal guide link against the high-difficulty version of either boss.
	matches(retail, "journal:1:2132", "journalEncounterID", 2132)
	matches(retail, "journal:1:2133", "journalEncounterID", 2133)
	matches(retail, boss.silentLink, "journalEncounterID", 2654, boss)
	matches(retail, "encounterID:2133", "encounterID", 2133, bosses[2133])
	for _, difficulty in ipairs({ 1, 2, 8, 23 }) do
		currentDifficulty = difficulty
		local found = lookup(retail.SearchForLink, boss.silentLink)
		local label = flavor .. " Redhook difficulty " .. difficulty
		if difficulty == 1 then
			assert(not (found and found.g), label .. " leaked Heroic+ loot")
		else
			assert(found and found.journalEncounterID == 2654 and #found.g == 8, label)
			local drops = {}
			for _, row in ipairs(found.g) do drops[row.itemID] = true end
			for _, drop in ipairs(redhook) do assert(drops[drop], label) end
		end
	end
end

-- Cache real NPC and object sources without routing them through the
-- encounter constructor. Their original keys, quest costs and loot survive.
local function checkDirectSources(flavor, build, season)
	local app = client(build, error, error)
	local rows, byID = {}, {}
	local battalion, council
	C_Seasons.GetActiveSeason = function() return season end
	local function item(id) return { itemID = id } end
	local function keep(kind, id, data, create)
		if type(data) ~= "table" then return {} end
		if data.dungeonEncounterID or data.journalEncounterID then
			local row = create(id, data)
			assert(row.key == kind and row[kind] == id and not row.encounterID, flavor .. " rekeyed " .. id)
			rows[#rows + 1] = row
			byID[id] = row
		end
		return data
	end
	local function hasDrop(row, itemID)
		for _, drop in ipairs(row.g or row) do if drop.itemID == itemID then return true end end
	end
	local source = setmetatable({
		L = {}, Settings = {}, OnTooltipDB = {}, OnUpdateDB = {},
		OnInitDB = setmetatable({}, { __index = function() return identity end }),
		WOWAPI = { GetItemCount = function() return 0 end }, ResolveQuestData = identity,
		AddEventHandler = function(_, load) load({}) end,
		CreateItem = item, CreateItemSource = function(_, id) return item(id) end,
		-- Cache the two Hyjal fights together to catch misplaced members.
		-- Leave other encounters raw for wrappers like Gunship's faction chest.
		CreateEncounter = function(id, data)
			if flavor == "Camelot" and (id == 3339 or id == 3347) then
				local boss = app.CreateEncounter(id, data)
				rows[#rows + 1] = boss
				if id == 3339 then battalion = boss else council = boss end
			end
			return data or {}
		end,
		CreateNPC = function(id, data) return keep("npcID", id, data, app.CreateNPC) end,
		CreateObject = function(id, data) return keep("objectID", id, data, app.CreateObject) end,
		CreateCustomHeader = function(_, data)
			-- Opera rotates three plays over one existing set of drops.
			if flavor == "VanillaSOD" and type(data) == "table" and hasDrop(data, 235889) then
				assert(not data.dungeonEncounterID and #(data.g or data) == 5, "Opera lost its shared loot")
				byID.opera = true
			end
			return {}
		end,
	}, { __index = function() return emptyObject end })
	assert(loadfile(root .. "/db/" .. flavor .. "/Categories/Instances.lua"))("ATT", source)
	app.CacheFields({ g = rows })
	if flavor == "Camelot" then
		-- Basaltus and Astraea can both find the Battalion's drops, never
		-- the Council. The first NPC still supplies each Classic name.
		assert(battalion.hash == "npcID250080" and council.hash == "npcID250082", "Hyjal source path changed")
		assert(hasDrop(battalion, 278498) and hasDrop(battalion, 278269), "missing Battalion drops")
		for _, npc in ipairs({ 250080, 261790 }) do
			local found
			for _, row in ipairs(app.SearchForField("creatureID", npc)) do
				assert(row ~= council, "Battalion member found the Council")
				if row == battalion then found = true end
			end
			assert(found, "missing Battalion member " .. npc)
		end
		assert(hasDrop(byID[259905], 279036) and hasDrop(byID[259906], 278964), "Sayaad drops merged")
		assert(hasDrop(byID[259911], 278940) and hasDrop(byID[665113], 278943), "Del'lynar drops merged")
		assert(hasDrop(byID[651023], 269027), "Sonya lost her cache")
	elseif flavor == "VanillaSOD" then
		assert(byID.opera and #byID[238365].cost == 3, "Karazhan Crypts lost a source")
		assert(hasDrop(byID[228429], 227533) and hasDrop(byID[228438], 227728), "lost 20-player drops")
		assert(hasDrop(byID[228437], 18703) and byID[220833].providers[1][2] == 220864, "lost provider")
	else
		-- One guide link finds all three Lost Dwarves in Mists. Their
		-- individual drops and faction restrictions must stay on the NPCs.
		if flavor == "Mists" then
			matches(app, "journal:1:468", "journalEncounterID", 468, byID[6906], byID[6907], byID[6908])
			for npc, itemID in pairs({ [6906] = 9399, [6907] = 9394, [6908] = 9404 }) do
				local dwarf = assert(byID[npc], "lost dwarf " .. npc)
				assert(dwarf.r == 1 and #dwarf.g == 3 and hasDrop(dwarf, itemID), "mixed dwarf loot")
			end
			-- These Mists entries have a zero battle pointer. Check the guide
			-- search, the independent battle and each member's journal drops.
			local function boss(npc, battle, ...)
				local row = assert(byID[npc], "missing Mists boss " .. npc)
				assert(row.dungeonEncounterID == battle, "wrong battle on NPC " .. npc)
				for _, id in ipairs({ ... }) do
					assert(hasDrop(row, id), "missing item " .. id .. " on NPC " .. npc)
				end
				return row
			end
			local function guide(id, ...)
				matches(app, "journal:1:" .. id, "journalEncounterID", id, ...)
			end
			-- Blackfathom Deeps and the original Upper Blackrock Spire.
			guide(368, boss(4887, 219, 6907, 6908))
			guide(436, boss(4831, 220, 888, 11121, 3078))
			guide(426, boss(6243, 221, 6905, 6906))
			guide(447, boss(4830, 224, 6904, 6901, 6902))
			guide(437, boss(4832, 225, 1155, 6903))
			guide(444, boss(4829, 226, 6909, 6910, 6911))
			guide(397, boss(9816, 276, 12905, 12929, 12926, 12927))
			guide(398, boss(10264, 277, 12609, 12603, 12589, 12606))
			local gyth = boss(10339, nil, 12960, 22225, 12952, 12953)
			local rend = boss(10429, 278, 12583, 12935, 22247, 12936, 12587, 12939, 12940, 12590, 18102, 18103, 18104)
			guide(399, gyth, rend)
			assert(not hasDrop(gyth, 12583) and not hasDrop(rend, 12960), "mixed Gyth and Rend loot")
			guide(400, boss(10430, 279, 12963, 12964, 12709, 12965, 12966, 12967, 12968, 12969))
			guide(401, boss(10363, 280, 12592, 13141, 13142, 12602, 13098, 22267, 22268, 22269, 22253))
			-- Razorfen Downs and Razorfen Kraul. Guide entry 440 belongs
			-- to Ramtusk and Spearhide, while battle 440 belongs to Jargba.
			guide(432, boss(7355, 434, 10776, 10777, 10775))
			guide(433, boss(7357, 435, 10769, 10770, 10771))
			guide(434, boss(8567, 436, 10772, 10774))
			guide(435, boss(7358, 437, 10761, 10762, 10763, 10764, 10765))
			guide(439, boss(4424, 439, 6681))
			guide(438, boss(4428, 440, 2816, 6682, 6685))
			local spearhide = boss(4438, nil, 6679)
			local ramtusk = boss(4420, 441, 6686, 6687)
			guide(440, spearhide, ramtusk)
			assert(not hasDrop(spearhide, 6686) and not hasDrop(ramtusk, 6679), "mixed Ramtusk and Spearhide loot")
			guide(441, boss(4422, 883, 6690, 6691))
		end
		-- Each dungeon guide link returns its original NPC, never the raid battle.
		for journal, npc in pairs({ [177] = 52258, [178] = 52271, [179] = 52269, [180] = 52286 }) do
			local row = assert(byID[npc], flavor .. " lost Cache of Madness NPC " .. npc)
			matches(app, "journal:1:" .. journal, "journalEncounterID", journal, row)
			assert(#row.g == 2 and not row.dungeonEncounterID, "wrong Cache of Madness drops")
		end
	end
end
checkDirectSources("Camelot", 16001, 1)
checkDirectSources("VanillaSOD", 11509, 2)
checkDirectSources("Cata", 40402, 1)
checkDirectSources("Mists", 50504, 1)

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
	checkDirectSources(flavor, build, 1)
	checkBoralusLinks(flavor, build, Enum.FlightPathFaction.Horde)
	checkBoralusLinks(flavor, build, Enum.FlightPathFaction.Alliance)
end
checkFactionLinks("Standard", 120107)
checkFactionLinks(".ptr", 120200)
checkFactionLinks(".beta", 120001)
print("Encounter journal lookup passed.")
