-- Run from the repository root: lua5.1 tests/search-pausable.lua
-- Checks searches which pause (BuildTargettedSearchResponse in src/Modules/Search.lua) when a function of a Runner runs
-- them, like the profession list does. Runs the real code of the search and of Runner.RunPausable with made up Things
-- and a made up clock, where every group which is looked at takes one millisecond.
-- Expected: the search is spread over many frames, finds the same as one which is done in one go, and another search
-- which runs while it is paused changes nothing about either of them.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local function readFile(path)
	local file = assert(io.open(root .. path, "rb"))
	local text = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	return text
end
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end

-- The database: 20 zones with 50 Things each, every second one needs the skill
local clock, searchCost, buildCost = 0, 1, 0
local database = { g = {} }
for z=1,20 do
	local zone = { parent = database, name = "zone" .. z, g = {} }
	database.g[z] = zone
	for i=1,50 do
		zone.g[i] = { parent = zone, name = z .. ":" .. i, skill = i % 2 + 1, spellID = i, unusable = i % 10 == 1 }
	end
end

local function clone(t, rootOnly)
	local c = {}
	for k,v in pairs(t) do c[k] = v end
	if rootOnly then c.g = nil end
	c.parent = nil
	return c
end
local app = {
	GetDatabaseRoot = function() return database end,
	HasCachedField = function() return false end,
	ReturnTrue = function() return true end,
	PauseUpdateIfDue = function() end,
	IsUpdatePauseDue = function() end,
	PrintDebug = function() end,
	Modules = { Filter = { SettingsFilters = { IgnoreBoEFilter = function(o)
		clock = clock + buildCost
		return not o.unusable
	end } } },
}
local text = readFile("/src/Modules/Search.lua")
local first = assert(text:find("-- Search Results\nlocal IncludeUnavailableRecipes", 1, true))
local last = assert(text:find("-- Performs the internal logic of searching ATT", first, true))
setfenv(assert(loadstring(text:sub(first, last - 1), "@Search.lua")), setmetatable({
	app = app,
	api = {},
	tremove = table.remove,
	wipe = function(t) for k in pairs(t) do t[k] = nil end return t end,
	GetRelativeRawWithField = function() end,
	CreateObject = clone,
	CreateWrapFilterHeader = function(o) return clone(o, true) end,
	NestObject = function(parent, o)
		if not parent.g then parent.g = {} end
		parent.g[#parent.g + 1] = o
	end,
}, { __index = _G }))()

-- The real RunPausable, with a queue which is run by hand: one function each frame, again while it asks to repeat
local queue, errors, repeats = {}, {}, false
local runner = readFile("/lib/Runner.lua")
first = assert(runner:find("	Runner.RunPausable = function", 1, true))
last = assert(runner:find("	Runner.Reset = Reset", first, true))
local Runner = { Run = function(func, ...) queue[#queue + 1] = { func, ... } end }
local environment = setmetatable({
	Runner = Runner,
	debugprofilestop = function() return clock end,
	c_create = coroutine.create, c_resume = coroutine.resume, c_status = coroutine.status, c_yield = coroutine.yield,
	err = function(msg) errors[#errors + 1] = msg end,
}, { __index = _G, __newindex = function(_, key, value) assert(key == "RepeatStep"); repeats = value end })
setfenv(assert(loadstring(runner:sub(first, last - 1), "@Runner.lua")), environment)()

local function names(groups)
	local list = {}
	for _,zone in ipairs(groups) do
		for _,o in ipairs(zone.g) do list[#list + 1] = zone.name .. "/" .. o.name end
	end
	return table.concat(list, ",")
end
local function criteria(ignoreUnavailable)
	return {
		IgnoreUnavailableRecipes = ignoreUnavailable,
		SearchValueCriteria = { function(o, field, value) clock = clock + searchCost return o[field] == value end },
	}
end
local function search(value, ignoreUnavailable, pause)
	return app:BuildSearchResponseRetailStyle("skill", value, nil, criteria(ignoreUnavailable), pause)
end

local expected, expectedOther = names(search(2, true)), names(search(1))
check(expected ~= "" and expected ~= names(search(2)), "unusable recipes are only left out when the criteria asks for it")

-- Runs the search from the Runner until it is done, with something else running between its frames
local function runPaused(betweenFrames)
	local result
	Runner.RunPausable(function(pause, value)
		result = search(value, true, pause)
	end, 100, 2)
	local step, frames, longest = queue[#queue], 0, 0
	repeat
		repeats = false
		local started = clock
		step[1](unpack(step, 2))
		frames, longest = frames + 1, math.max(longest, clock - started)
		if repeats and betweenFrames then betweenFrames() end
	until not repeats
	check(#errors == 0, errors[1])
	return names(result), frames, longest
end
local result, frames, longest = runPaused()
check(result == expected, "a search which paused finds the same")
check(frames > 5, "the search is spread over many frames")
check(longest < 200, "no frame goes on much longer than its time")

local others = 0
result = runPaused(function()
	others = others + 1
	check(names(search(1)) == expectedOther, "a search between the frames isn't changed by the paused one")
end)
check(others > 5 and result == expected, "a paused search isn't changed by another one")

-- Building the hierarchy of the results pauses as well: here only that takes time
searchCost, buildCost = 0, 10
result, frames, longest = runPaused(function()
	check(names(search(1)) == expectedOther, "a search isn't changed by one which paused while it builds its results")
end)
check(result == expected, "a search which paused while it builds its results finds the same")
check(frames > 5 and longest < 400, "building the results is spread over many frames")

print(("search-pausable: %d checks passed"):format(total))
