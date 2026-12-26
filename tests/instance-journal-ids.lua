-- Run from the repository root with lua5.1 tests/instance-journal-ids.lua .
-- Check the Parser's actual instance arguments before the addon queries any game API.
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

-- A false expectation means the instance must exist with no journal field.
-- A missing expectation table means the entire flavor has no journal.
local function checkCategory(flavor, category, expected)
	local file = "db/" .. flavor .. "/Categories/" .. category .. ".lua"
	local seen, retired = {}, {}
	C_Seasons = { GetActiveSeason = function() return flavor == "VanillaSOD" and 2 or 1 end }
	local app = setmetatable({
		L = {}, Settings = {}, OnTooltipDB = {}, OnUpdateDB = {},
		OnInitDB = setmetatable({}, { __index = function() return identity end }),
		WOWAPI = { GetItemCount = function() return 0 end },
		AddEventHandler = function(_, build) build({}) end,
		CreateInstance = function(id, data)
			local actual = data and data.journalInstanceID
			local label = file .. " inst(" .. id .. ")"
			-- Zul'Gurub (76), Zul'Aman (77) and Naxxramas (754) reuse the original raid keys.
			-- Check both records so an absent version cannot hide a bad merge.
			if data and data.rwp and (id == 76 or id == 77 or id == 754) then
				assert(actual == nil, label .. " linked the retired raid to a later version")
				retired[id] = true
				return data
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
	if expected and category == "Instances" then
		assert(retired[76] and retired[77] and retired[754], file .. " is missing a retired raid")
	end
end

-- Sharing the inst() declarations with a later flavor does not provide a journal.
for _, flavor in ipairs({ "Vanilla", "VanillaSOD", "TBC", "Wrath", "Camelot" }) do
	checkCategory(flavor, "Instances")
end

-- Both journals list Deadmines (63). Mists adds Blackrock Depths (228).
-- Neither Classic journal lists Molten Core (741) or Naxxramas (754).
checkCategory("Cata", "Instances", { [63] = 63, [76] = 76, [77] = 77, [228] = false, [741] = false, [754] = false })
checkCategory("Mists", "Instances", { [63] = 63, [76] = 76, [77] = 77, [228] = 228, [741] = false, [754] = false })

-- Blackrock Depths (228) uses physical map 230. Dire Maul's Capital Gardens (230)
-- and Warpwood Quarter (1276) share map 429. Invasion Points (959) has no lockout mapping.
-- The holiday list also has Stratholme's Service Entrance (1292) and the
-- 20th Anniversary Blackrock Depths raid (1301).
for _, flavor in ipairs({ "Standard", ".ptr", ".beta" }) do
	checkCategory(flavor, "Instances", {
		[76] = 76, [77] = 77, [228] = 228, [230] = 230, [741] = 741, [754] = 754, [959] = 959,
	})
	checkCategory(flavor, "Holidays", { [230] = 230, [1276] = 1276, [1292] = 1292, [1301] = 1301 })
	checkCategory(flavor, "HiddenQuestTriggers", { [76] = 76, [77] = 77, [959] = 959 })
end
print("Instance journal IDs passed for all flavors.")
