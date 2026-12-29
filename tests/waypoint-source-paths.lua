-- Regression coverage for restoring the Things of saved TomTom waypoints.
-- Run from the repository root: lua5.1 tests/waypoint-source-paths.lua [repository-root]
--
-- Loads the production ResolveSourcePaths from src/UI/Waypoints.lua and CreateClassInstance from
-- src/Classes/base.lua with small class stubs. The database never finds a path, unless a case adds it,
-- so every path has to be turned back into a Thing from its key and ID.
-- Also plots Things through the production PlotCachedCoords, to check which waypoints may be removed once done.
-- An assertion failure ends the run with a nonzero exit.
local root = (arg and arg[1]) or "."

-- Returns the part of a source file between two markers, without the second one
local function section(path, from, to)
	local file = assert(io.open(root .. "/" .. path, "rb"))
	local contents = file:read("*a")
	file:close()
	local first = assert(contents:find(from, 1, true), from)
	return contents:sub(first, assert(contents:find(to, first, true), to) - 1)
end

-- WoW's split treats every character of the delimiter as a delimiter and keeps empty parts
function string.split(delimiters, text)
	local parts, part = {}, ""
	for char in text:gmatch(".") do
		if delimiters:find(char, 1, true) then
			parts[#parts + 1], part = part, ""
		else
			part = part .. char
		end
	end
	parts[#parts + 1] = part
	return unpack(parts)
end

-- Classes set their key like the real ones; the base class has none
local function Class(classKey)
	return function(id, t)
		t = t or {}
		t[classKey] = id
		return setmetatable(t, { __index = { key = classKey, __type = classKey } })
	end
end
local classesByKey = { questID = Class("questID"), npcID = Class("npcID"), headerID = Class("headerID") }
local app = {
	BaseClass = { __index = {} }, Colors = {}, PrintDebug = function() end, PrintTable = function() end,
	Modules = { Color = { Colorize = function(text) return text end } },
	GetDatabaseRoot = function() return { g = {} } end,
}
local sourced = {}
function app.SearchForSourcePath(_, hashes) return sourced[table.concat(hashes, ">")] end

local env = setmetatable({ app = app, classesByKey = classesByKey, ClassPriorityLookup = { "mapID", "questID", "text" } }, { __index = _G })
local function load(code, name)
	return setfenv(assert(loadstring(code, name)), env)()
end
app.CreateClassInstance = load(section("src/Classes/base.lua", "local function CreateClassInstance", "local function CloneClassInstance")
	.. "\nreturn CreateClassInstance", "@CreateClassInstance")
local Resolve = load(section("src/UI/Waypoints.lua", "local function ResolveSourcePaths", "app.AddEventHandler(\"OnReady\"")
	.. "\nreturn ResolveSourcePaths", "@ResolveSourcePaths")

local function check(path, key, id)
	local groups = Resolve(path)
	if not key then
		assert(#groups == 0, path .. " should not resolve")
		return
	end
	assert(#groups == 1 and groups[1].key == key and groups[1][key] == id, path .. " should resolve to " .. key .. id)
end
-- a path the database still knows returns the sourced Thing itself
sourced["All The Things>questID1"] = { key = "questID", questID = 1 }
assert(Resolve("All The Things>questID1")[1] == sourced["All The Things>questID1"], "sourced Thing")
-- a lone Thing, and one below a parent which only has a name (this one raised an error, GitHub #2896)
check("questID97241", "questID", 97241)
check("Quest Objectives>questID97241", "questID", 97241)
-- faction headers have a prefix in front of their key
check("F2headerID-44", "headerID", -44)
-- a key without a class, and paths without a usable ID, are skipped instead of raising an error
check("Some Window>unknownID5")
check("npcID5-14")
check("Quest Objectives")
-- several Things keep their order, without the ones which can't be restored
local groups = Resolve("npcID5;Some Window>unknownID5;Popout>questID6")
assert(#groups == 2 and groups[1].npcID == 5 and groups[2].questID == 6, "several Things")

-- Which plotted Things count as done, and which waypoints keep the paths used to remove them
local waypoint
env.TomTom = { AddWaypoint = function(_, _, _, _, options) waypoint = options end }
env.SearchForObject, env.CollectedByAnyCharacter = function() end, 2
app.FirstID = function() end
app.WOWAPI = { issecretvalue = function() return false end }
app.GenerateSourceHash = function(group) return group.key .. group.keyval end
env.__TomTomWaypointCache, env.__TomTomWaypointCount = {}, 1
local Done, Plot = setfenv(assert(loadstring(section("src/UI/Waypoints.lua", "-- Whether a plotted Thing", "-- Tracks attempted addition")
	.. "\nreturn IsThingDone, PlotCachedCoords", "@PlotCachedCoords")), env)()
-- Debug Mode makes the hidden quests of treasures collectible, with credit from every character
local function Treasure(id, collected, saved)
	return { key = "questID", keyval = id, questID = id, text = "Treasure", collectible = true, collected = collected, saved = saved }
end
assert(not Done(Treasure(1, 2)), "looted by another character only")
assert(Done(Treasure(1, 1, true)) and Done(Treasure(1, 2, true)), "looted by this character")
assert(not Done(Treasure(1)), "not looted yet")
assert(Done({ collectible = true, collected = 2 }), "account-wide Things without a quest are done")
assert(Done({ trackable = true, saved = true }) and not Done({ trackable = true }), "saves")
assert(Done({ total = 2, progress = 2 }) and not Done({ total = 2, progress = 1 }) and not Done({}), "contents")
-- Returns the paths saved with the waypoint of the Things plotted at one spot
local function Paths(...)
	env.__TomTomWaypointCache = { [1] = { [500] = { [500] = { ... } } } }
	Plot()
	return waypoint.thingPaths
end
assert(Paths(Treasure(1, 2)) == "questID1", "an open treasure is removed once looted")
assert(Paths(Treasure(1, 1, true)) == nil, "a treasure plotted after it was looted keeps its waypoint")
assert(Paths(Treasure(1, 1, true), Treasure(2)) == "questID1;questID2", "one open Thing is enough")
print("waypoint-source-paths: all cases passed")
