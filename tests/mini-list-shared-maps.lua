-- Run from the repository root: lua5.1 tests/mini-list-shared-maps.lua
-- Checks which maps the data built by the Mini List (src/UI/Windows/Mini List.lua) is kept for. An instance with many
-- floors is built once for all of its maps, but a map which has another instance or map group of its own needs its own:
-- the old raid Zul'Gurub is on maps 233 and 337 and the dungeon only on 337, so what is built for 233 has no dungeon.
-- Runs the real code which builds the data, with small stand-ins for the functions which create and merge groups.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end
local file = assert(io.open(root .. "/src/UI/Windows/Mini List.lua", "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local first = assert(source:find("local groups, nested, headerKeys", 1, true), "start of the code not found")
local last = assert(source:find("-- Shared Mini List Behaviours", first, true), "end of the code not found")

-- The database: which groups are found for each map
local raid = { key = "instanceID", instanceID = 76, maps = { 233, 337 }, g = { { name = "Hakkar" } } }
local dungeon = { key = "instanceID", instanceID = 76, UiMapID = 337, g = { { name = "Heroic" } } }
local quest = { key = "questID", questID = 29153, name = "Quest" }
local floors = { key = "instanceID", instanceID = 768, maps = { 777, 778 }, g = { { name = "Boss" } } }
local clue = { key = "objectID", objectID = 1, name = "Clue" }
local byMap = {
	[233] = { raid }, [337] = { raid, dungeon, quest },
	[777] = { floors }, [778] = { floors, clue },
}
local function copy(t)
	local result = {}
	for k,v in pairs(t) do result[k] = v end
	return result
end
local function append(g, list) for _,o in ipairs(list or {}) do g[#g + 1] = o end end
local function contains(t, value)
	for _,v in ipairs(t) do if v == value then return true end end
end
local app = {
	EmptyTable = {},
	Settings = { GetTooltipSetting = function() end },
	-- Every lookup, including the other roots of a shared floor, uses the UI map index.
	SearchForField = function(field, id)
		assert(field == "UiMapID", "Mini List searched the wrong map field")
		return byMap[id] or {}
	end,
	AssignFieldValue = function(t, field, value) t[field] = value end,
	CreateInstance = function(_, t) return t end,
	AssignChildren = function() end,
	CloneClassInstance = copy,
	PrintDebug = function() end,
}
local env = setmetatable({
	app = app, L = {}, contains = contains, rawget = rawget, CreateObject = copy,
	subGroupKeys = {}, subGroupInstanceKeys = {}, TopLevelHeaders = {}, ignoredHeaders = {},
	wipearray = function(t) for i=#t,1,-1 do t[i] = nil end end,
	IsInInstance = function() return true, "party" end,
	GetRelativeGroup = function() end,
	GetTimePreciseSec = function() return 0 end,
	MergeProperties = function(g, t) for k,v in pairs(t) do if g[k] == nil then g[k] = v end end end,
	NestObjects = function(p, g) append(p.g, g) end,
	MergeObject = function(g, t) g[#g + 1] = t end,
}, { __index = _G })
local build = setfenv(assert(loadstring(source:sub(first, last - 1) .. "\nreturn BuildMapData", "Mini List")), env)()

local function names(data)
	local t = {}
	for _,o in ipairs(data and data.g or {}) do t[#t + 1] = o.name end
	return table.concat(t, " ")
end

-- Zoning in on map 233 first
local cached = {}
check(names(build(cached, 233)) == "Hakkar", "map 233 only has the old raid")
check(cached[233] and cached[337] == nil, "which isn't kept for map 337: the dungeon would be missing")
check(names(build(cached, 337)) == "Hakkar Heroic Quest", "map 337 has the raid, the dungeon and the quest")

-- Straight to map 337
cached = {}
local data = build(cached, 337)
check(data.UiMapID == 337 and data.mapID == nil, "the list header carries the requested UI view")
check(cached[337] == data and cached[233] == data, "map 233 shares it, since nothing of its own is missing")

-- The floors of one instance still share one list
cached = {}
data = build(cached, 777)
check(cached[777] == data and cached[778] == data, "all floors of an instance share its data")

print("mini-list-shared-maps.lua: " .. total .. " assertions passed")
