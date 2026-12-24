-- Run from the repository root: lua5.1 tests/packed-coords.lua
-- Checks the functions which read 'coords' (lib/Table.lua) with every way points can be stored: one packed number,
-- a list of them, { x, y, mapID } points made while playing, and lists which mix both. Also runs the map caching of
-- src/Cache.lua to check that every map is cached once, and only outside of groups which already cover it.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end
local app = {}
assert(loadfile(root .. "/lib/Table.lua"))("ATT", app)

-- Lists the points as text, e.g. "2393:51.84,48.53"
local function text(coords)
	local t = {}
	for i,x,y,mapID in app.EachCoord(coords) do
		assert(i == #t + 1, "points are numbered in order")
		t[i] = mapID .. ":" .. x .. "," .. y
	end
	return table.concat(t, " ")
end
local function maps(coords)
	local t = {}
	for _,mapID in app.EachCoordMap(coords) do t[#t + 1] = mapID end
	return table.concat(t, " ")
end
local ONE, TWO, OTHER = 23930518404853, 23930100002000, 10000000000	-- 51.84,48.53 and 10,20 on 2393; 0,0 on map 1
check(text(ONE) == "2393:51.84,48.53", "one packed point")
check(text({ OTHER, TWO, ONE }) == "1:0,0 2393:10,20 2393:51.84,48.53", "a list of packed points on two maps")
check(text({ { 47.7, -3, 84 } }) == "84:47.7,-3", "a point which a number can't hold")
check(text({ { 1.5, 2.5, 84 }, ONE }) == "84:1.5,2.5 2393:51.84,48.53", "both kinds in one list")
check(text({}) == "", "an empty list has no points")
check(text(11000010000) == "1:100,100", "the far corner of map 1")

-- Every value with 2 decimals comes back as exactly the number the database had
for value=0,10000 do
	for _,x,y,mapID in app.EachCoord(2652 * 1e10 + value * 1e5 + (10000 - value)) do
		assert(mapID == 2652 and x == tonumber(("%.2f"):format(value / 100))
			and y == tonumber(("%.2f"):format((10000 - value) / 100)), "exact value " .. value)
	end
end
total = total + 1

check(maps(ONE) == "2393", "the map of one point")
check(maps({ OTHER, TWO, ONE }) == "1 2393", "each map once")
check(maps({ TWO, OTHER, ONE, { 1, 2, 1 }, { 1, 2, 84 } }) == "2393 1 84", "each map once when the points aren't sorted")
check(maps({}) == "", "no maps without points")
check(app.HasCoordOnMap(ONE, 2393) and not app.HasCoordOnMap(ONE, 1), "one point is on its map only")
check(app.HasCoordOnMap({ OTHER, ONE }, 2393) and app.HasCoordOnMap({ { 1, 2, 84 } }, 84), "a list is on each of its maps")
check(not app.HasCoordOnMap({ OTHER }, 84) and not app.HasCoordOnMap(ONE, nil), "not on another map, or no map")

-- Collecting the points of several Things doesn't change where they came from
local source = { OTHER, TWO }
local list = app.AppendCoords(app.AppendCoords({}, ONE), source)
check(#list == 3 and list[1] == ONE and list[3] == TWO and #source == 2, "a lone point and a list are both added")

-- By map and back, for the exploration harvest and older saved data
local byMap = app.CoordsByMap({ OTHER, TWO, ONE })
check(#byMap[2393] == 2 and byMap[2393][1][1] == 10 and byMap[1][1][2] == 0, "points by map")
local back = app.CoordsByMap(app.CoordsFromMaps(byMap))
check(#back[2393] == 2 and back[2393][2][1] == 51.84 and #back[1] == 1, "and back without a change")

-- The map caching of Cache.lua (the rest of the file needs the whole addon)
local file = assert(io.open(root .. "/src/Cache.lua", "rb"))
local cache = file:read("*a"):gsub("\r\n", "\n")
file:close()
local function section(from, to)
	local first = assert(cache:find(from, 1, true), "not found in Cache.lua: " .. from)
	return cache:sub(first, assert(cache:find(to, first, true), "not found in Cache.lua: " .. to) - 1)
end
local cached
local chunk = assert(loadstring("local app, CacheField = ...\n"
	-- the locals which the whole file can use; anything the caching needs from another block stays nil and fails here
	.. section("local next, rawget", "-- CRIEVE NOTE")
	.. "app.ReturnTrue = function() return true end app.ReturnFalse = function() return false end\n"
	.. section("local fieldConverters, runners", "app.AddGenericFieldConverter")
	.. section("local allowMapCaching = true", "end\ndo	-- Map Remapping") .. "\nend\nreturn _CacheFields", "@Cache.lua"))
local CacheFields = chunk(app, function(group, field, value)
	if field == "UiMapID" then cached[#cached + 1] = group.name .. "@" .. value end
end)
local function run(group)
	cached = {}
	CacheFields(group)
	table.sort(cached)
	return table.concat(cached, " ")
end
check(run({ name = "a", key = "questID", coords = { OTHER, TWO, ONE } }) == "a@1 a@2393", "a Thing is cached once per map")
check(run({ name = "zone", key = "UiMapID", UiMapID = 2393, g = {
	{ name = "in", key = "questID", coords = ONE },
	{ name = "out", key = "questID", coords = { OTHER, ONE } },
	{ name = "obj", key = "objectiveID", coords = OTHER },
} }) == "out@1 zone@2393", "only maps which the parents don't cover, and not for objectives")
check(run({ name = "root", key = "x", g = {
	{ name = "npc", key = "npcID", coords = OTHER, g = { { name = "item", key = "itemID", coords = OTHER } } },
	{ name = "after", key = "npcID", coords = OTHER },
	{ name = "maps", key = "npcID", maps = { 1 }, g = { { name = "sub", key = "itemID", coords = OTHER } } },
	{ name = "last", key = "npcID", maps = { 1 } },
} }) == "after@1 last@1 maps@1 npc@1", "a group covers its maps for its own content only")
-- An Object which is only a provider gets the coords of the groups using it (AllTheThings.lua)
do
	local file = assert(io.open(root .. "/AllTheThings.lua", "rb"))
	local source = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	local first = assert(source:find("local function CreateObjectFromProviderReferences", 1, true))
	local last = assert(source:find("app.CreateObjectFromProviderReferences =", first, true))
	local env = setmetatable({ app = setmetatable({ ObjectIcons = { [5] = 1 } }, { __index = app }), CreateObject = function(t) return t end }, { __index = _G })
	local Create = setfenv(assert(loadstring(source:sub(first, last - 1) .. "\nreturn CreateObjectFromProviderReferences")), env)()
	local providers = { { "o", 5 } }
	assert(#Create(5, { { providers = providers, coords = 23930481005420 } }).coords == 1, "a single point")
	local coords = Create(5, { { providers = providers, coords = 23930481005420 }, { providers = providers, coords = { 14440744004340, 23930450005520 } } }).coords
	assert(#coords == 3 and app.HasCoordOnMap(coords, 1444) and app.HasCoordOnMap(coords, 2393), "the points of every group")
	assert(Create(5, { { providers = providers } }).coords == nil, "no coords without any")
end
print("packed-coords.lua: " .. total .. " assertions passed")
