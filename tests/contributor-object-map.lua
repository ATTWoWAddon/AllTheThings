-- Run from the repository root: lua5.1 tests/contributor-object-map.lua
-- The Contributor module checks the position of an Object against its coords. An Object which is sourced in several zones
-- has to be checked with the coords of the zone the player is in, or it reports "No Coordinates on current Map!".
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local file = assert(io.open((arg[1] or ".") .. "/src/Modules/Contributor.lua", "r"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local total = 0
local function check(value, message) assert(value, message); total = total + 1 end

local body = assert(source:match("(local function GetObjectForCurrentMap%(id%).-\nend)\n"))
local found, currentMap
local env = {
	SearchForObject = function(field, id, require, allowMultiple)
		assert(field == "objectID" and require == "field" and allowMultiple, "asks for every sourced copy")
		return found
	end,
	app = {
		GetPlayerPosition = function() return currentMap, 50, 50 end,
		HasCoordOnMap = function(coords, mapID) return coords.map == mapID end,
	},
}
local chunk = assert(loadstring(body .. "\nreturn GetObjectForCurrentMap"))
setfenv(chunk, env)
local GetObjectForCurrentMap = chunk()

local east, west, bare = { coords = { map = 1423 } }, { coords = { map = 1422 } }, {}
currentMap = 1422
found = {}
check(GetObjectForCurrentMap(1) == nil, "nothing when the Object isn't sourced")
found = { east }
check(GetObjectForCurrentMap(1) == east, "the only copy, also on another map (that is still reported)")
found = { bare, east, west }
check(GetObjectForCurrentMap(1) == west, "the copy with coords on the current map")
currentMap = 1
check(GetObjectForCurrentMap(1) == bare, "the first copy when none is on the current map")
check(source:find("local objRef = GetObjectForCurrentMap(id)", 1, true), "the Object check uses it")
print("contributor-object-map.lua: " .. total .. " assertions passed")
