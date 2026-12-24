-- Run from the repository root: lua5.1 tests/rare-macro-world-bosses.lua
-- Checks which NPCs the Rare Target Macro lists in a zone: its Rares, and the world bosses from before Mists of
-- Pandaria (which respawn as rarely as Rares do), but not the ones from later expansions.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local file = assert(io.open(root .. "/src/Modules/RareMacro.lua", "r"))
local source = file:read("*a"):gsub("\r\n", "\n") .. "\nreturn GetRaresForMap\n"
file:close()

local total = 0
local RARES, WORLD_BOSSES, OTHER = -16, -61, -1
local ZONE = 198

-- Loads the module for a game version, with a zone and lists of world bosses, and returns the npcIDs it would list
local function list(build)
	local results = {}
	local function add(parent, o)
		o.parent = parent
		o.g = {}
		if parent then parent.g[#parent.g + 1] = o end
		return o
	end
	local function npc(parent, id)
		local o = add(parent, { key = "npcID", npcID = id })
		results[#results + 1] = o	-- (its coords are in the zone)
		return o
	end
	local zone = add(nil, { key = "UiMapID", UiMapID = ZONE })
	results[1] = zone
	npc(add(zone, { key = "headerID", headerID = RARES }), 1)
	npc(add(zone, { key = "headerID", headerID = OTHER }), 2)
	npc(add(zone, { key = "headerID", headerID = WORLD_BOSSES }), 3)
	for expansionID = 1, 6 do
		local expansion = add(nil, { key = "expansionID", expansionID = expansionID })
		npc(add(expansion, { key = "headerID", headerID = WORLD_BOSSES }), 100 + expansionID)
	end
	-- something which a world boss lists, but which isn't one
	npc(results[5], 200)
	local app = {
		L = {}, Modules = { Filter = { Filters = {} } }, GameBuildVersion = build,
		HeaderConstants = { RARES = RARES, WORLD_BOSSES = WORLD_BOSSES },
		AddEventHandler = function() end,
		EachID = function() return function() end end,
		SearchForField = function(field, id) return field == "UiMapID" and id == ZONE and results or nil end,
	}
	local env = setmetatable({ C_Timer = {}, tinsert = table.insert }, { __index = _G })
	local GetRaresForMap = setfenv(assert(loadstring(source)), env)("AllTheThings", app)
	local ids, others = {}, nil
	local rares
	rares, others = GetRaresForMap(ZONE)
	for i, o in ipairs(rares) do ids[i] = o.npcID end
	table.sort(ids)
	return table.concat(ids, ","), others
end
local function check(value, expected, message)
	assert(value == expected, message .. ": " .. tostring(value))
	total = total + 1
end

local retail, others = list(120001)
check(retail, "1,101,102,103,104", "Retail lists the Rares, and the world bosses up to Cataclysm")
check(others[2], true, "other NPCs of the zone are only kept to tell names apart")
check(list(50504), "1,101,102,103,104", "Mists lists the same")
-- before Mists every world boss is one, also those which are listed by zone or without an expansion (e.g. in Forever)
check(list(16001), "1,3,101,102,103,104,105,106", "earlier versions list every world boss they have")

print(("rare-macro-world-bosses: %d assertions passed"):format(total))
