-- Run from the repository root with lua5.1 tests/instance-journal-ids.lua .
-- Check the Parser's physical maps and journal IDs before the addon queries any game API.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."

-- Load each category with the game's season gate and enough context for unrelated
-- faction and holiday wrappers. Other constructors pass their fields through.
Enum = { FlightPathFaction = { Horde = 2 } }
GetCVar = function() return "US" end
local function fields(_, data)
	return type(data) == "table" and data or {}
end
local function identity(t) return t end

-- The retired Zul'Gurub raid uses map 309 even in builds whose lockout lookup
-- resolves ATT key 76 to the Cataclysm dungeon on 859.
local originalRaids = { [76] = 309, [77] = 568, [754] = 533 }

-- A false journal expectation means the instance must exist with no journal field.
-- A missing journal table means the entire flavor has no journal. Check physical
-- maps separately so absent journal and lockout entries cannot hide missing maps.
local function checkCategory(flavor, category, expected, maps, restoredMaps)
	local file = "db/" .. flavor .. "/Categories/" .. category .. ".lua"
	local seen, retired, restored = {}, {}, {}
	local function checkMap(id, data, label, map)
		local actual = data and data.gameMapID
		assert(type(actual) == "number" and actual > 0, label .. " is missing a physical map")
		if map then
			assert(actual == map, label .. " expected physical map " .. map .. ", got " .. actual)
		end
		if flavor == "Camelot" or id == 959 then
			assert(data.savedInstanceID == nil, label .. " unexpectedly acquired a lockout")
		end
		-- Invasion Points uses its scenario map even though the journal row
		-- points to the Emerald Nightmare. Check the main and hidden listings.
		if id == 959 then
			assert(actual == 1779, label .. " lost the invasion scenario map")
		end
	end
	C_Seasons = { GetActiveSeason = function() return flavor == "VanillaSOD" and 2 or 1 end }
	local app = setmetatable({
		L = {}, Settings = {}, OnTooltipDB = {}, OnUpdateDB = {},
		OnInitDB = setmetatable({}, { __index = function() return identity end }),
		WOWAPI = { GetItemCount = function() return 0 end },
		-- Keep the quest groups that Camelot's faction wrapper processes during load.
		ResolveQuestData = identity,
		AddEventHandler = function(_, build) build({}) end,
		-- The restored dungeons are spell and achievement headers under the
		-- newer listings. They have their own maps without a new journal entry.
		CreateHeader = function(id, data)
			if restoredMaps and restoredMaps[id] then
				checkMap(id, data, file .. " restored header " .. id, restoredMaps[id])
				assert(data.journalInstanceID == nil and data.savedInstanceID == nil)
				restored[id] = true
			end
			return fields(id, data)
		end,
		-- Nightmare Grove exports as a named header with an explicit instanceID.
		CreateCustomHeader = function(id, data)
			if data and data.instanceID == 2832 then
				checkMap(2832, data, file .. " Nightmare Grove", 2832)
				seen[2832] = true
			end
			return fields(id, data)
		end,
		CreateInstance = function(id, data)
			local actual = data and data.journalInstanceID
			local label = file .. " inst(" .. id .. ")"
			-- Zul'Gurub (76), Zul'Aman (77) and Naxxramas (754) reuse the original raid keys.
			-- Check both records so an absent version cannot hide a bad merge.
			if data and data.rwp and originalRaids[id] then
				checkMap(id, data, label, originalRaids[id])
				assert(actual == nil, label .. " linked the retired raid to a later version")
				retired[id] = true
				return data
			end
			checkMap(id, data, label, maps[id])
			-- The revamped Zul'Gurub dungeon still opens UI map 337.
			if id == 76 and category == "Instances" and expected then
				assert(data.mapID == 337 and data.gameMapID == 859, label .. " mixed UI and physical maps")
			end
			if not expected or expected[id] == false then
				assert(actual == nil, label .. " has no journal row")
			elseif expected[id] then
				assert(actual == expected[id], label .. " expected journal ID " .. expected[id])
			end
			seen[id] = true
			return data or {}
		end,
	}, { __index = function() return fields end })
	assert(loadfile(root .. "/" .. file))("ATT", app)
	assert(next(seen), file .. " did not load any instances")
	for id in pairs(expected or {}) do
		assert(seen[id], file .. " is missing inst(" .. id .. ")")
	end
	for id in pairs(maps) do
		assert(seen[id], file .. " is missing instance key " .. id)
	end
	for id in pairs(restoredMaps or {}) do
		assert(restored[id], file .. " is missing restored header " .. id)
	end
	if expected and category == "Instances" then
		assert(retired[76] and retired[77] and retired[754], file .. " is missing a retired raid")
	end
end

-- Scholomance and Scarlet Monastery keep their original maps through Cataclysm.
-- Forever's Barrow Deeps has a custom key. Trader groups inherit dungeon maps.
local original = { [228] = 230, [230] = 429, [246] = 289, [316] = 189 }
for _, flavor in ipairs({ "Vanilla", "TBC", "Wrath" }) do
	checkCategory(flavor, "Instances", nil, original)
end
checkCategory("VanillaSOD", "Instances", nil, { [76] = 309, [754] = 533, [2832] = 2832, [2856] = 2856 })
checkCategory("Camelot", "Instances", nil, { [246] = 289, [316] = 189, [78790] = 3052 })
checkCategory("Camelot", "ExpansionFeatures", nil, { [228] = 230, [230] = 429, [2974] = 2974, [3001] = 3001 })

-- Both journals list Deadmines (63). Mists adds Blackrock Depths (228).
-- Neither Classic journal lists Molten Core (741) or Naxxramas (754).
local revamped = { [76] = 859, [77] = 568, [228] = 230, [230] = 429, [246] = 1007, [316] = 1004 }
checkCategory("Cata", "Instances", { [63] = 63, [76] = 76, [77] = 77, [228] = false, [741] = false, [754] = false }, original)
checkCategory("Mists", "Instances", { [63] = 63, [76] = 76, [77] = 77, [228] = 228, [741] = false, [754] = false }, revamped)

-- Blackrock Depths (228) uses physical map 230. Dire Maul's Capital Gardens (230)
-- and Warpwood Quarter (1276) share map 429. Invasion Points (959) has no lockout mapping.
-- The holiday list also has Stratholme's Service Entrance (1292) and the
-- 20th Anniversary Blackrock Depths raid (1301).
for _, flavor in ipairs({ "Standard", ".ptr", ".beta" }) do
	checkCategory(flavor, "Instances", {
		[76] = 76, [77] = 77, [228] = 228, [230] = 230, [741] = 741, [754] = 754, [959] = 959,
	}, revamped, { [18368] = 289, [419654] = 189 })
	checkCategory(flavor, "Holidays", { [230] = 230, [1276] = 1276, [1292] = 1292, [1301] = 1301 },
		{ [230] = 429, [1276] = 429, [1292] = 329, [1301] = 2792 })
	checkCategory(flavor, "HiddenQuestTriggers", { [76] = 76, [77] = 77, [959] = 959 },
		{ [76] = 859, [77] = 568 })
end
print("Instance maps and journal IDs passed for all flavors.")
