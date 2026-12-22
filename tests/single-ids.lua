-- Run from the repository root: lua5.1 tests/single-ids.lua
-- A Thing with a single ID has it as a number (qg = 5) instead of in a list (qgs = { 5 }), see app.SINGLE_ID_FIELDS in
-- lib/Table.lua. Checks the functions which read them, that merging keeps both forms one property (src/DataHandling.lua
-- and app.ResolveQuestData of src/base.lua), that both are cached the same (src/Cache.lua), and that the Parser writes
-- the same fields as the addon reads.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end
local function read(path)
	local file = assert(io.open(root .. path, "rb"))
	local text = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	return text
end
-- The part of a file from one text up to another
local function section(text, from, to)
	local first = assert(text:find(from, 1, true), "not found: " .. from)
	return text:sub(first, assert(text:find(to, first + 1, true), "not found: " .. to) - 1)
end
local app = { EmptyFunction = function() end, FactionID = 1 }
assert(loadfile(root .. "/lib/Table.lua"))("ATT", app)

-- Reading
local function text(id, ids)
	local t = {}
	for i,value in app.EachID(id, ids) do
		assert(i == #t + 1, "IDs are numbered in order")
		t[i] = value
	end
	assert(app.CountIDs(id, ids) == #t, "the count matches")
	assert(app.FirstID(id, ids) == t[1], "the first ID matches")
	local list = app.ListIDs(id, ids)
	assert((list and table.concat(list, " ") or "") == table.concat(t, " "), "the list matches")
	assert(not list or list ~= ids, "the list is a new one")
	return table.concat(t, " ")
end
check(text(5) == "5", "a single ID")
check(text(nil, { 7, 8 }) == "7 8", "a list")
check(text(nil, { 7 }) == "7", "a list of one")
check(text(5, { 7, 8 }) == "7 8", "the list counts when both are there")
check(text() == "" and text(nil, {}) == "" and app.ListIDs(nil, {}) == nil, "nothing")

-- Merging
local data = read("/src/DataHandling.lua")
local Replace, Missing = assert(loadstring("local app, MergeSkipFields, SourceSpecificFields = ...\n"
	.. section(data, "-- Group Merge Handling", "-- Merges the properties of the t group") .. "\nreturn MergeFuncByKey, MergeFuncByKeyNoReplace"))(app, {}, {})
local function merge(funcs, g, t)
	for k,v in pairs(t) do funcs[k](g, k, v) end
	return text(g.qg, g.qgs)
end
check(merge(Replace, { qg = 1 }, { qgs = { 2, 3 } }) == "2 3" and merge(Replace, { qgs = { 2, 3 } }, { qg = 1 }) == "1",
	"replacing works across both forms")
check(merge(Missing, { qg = 1 }, { qgs = { 2, 3 } }) == "1" and merge(Missing, { qgs = { 2, 3 } }, { qg = 1 }) == "2 3"
	and merge(Missing, {}, { qg = 1 }) == "1", "only what's missing is added, across both forms")

-- The common data of a quest with separate Alliance and Horde data
assert(loadstring("local app, tinsert, HORDE_FACTION_ID, ALLIANCE_ONLY, HORDE_ONLY = ...\n"
	.. section(read("/src/base.lua"), "app.ResolveQuestData = function(t)", "\n-- External API")))(app, table.insert, 2, {}, {})
local quest = app.ResolveQuestData({ aqd = { qg = 1 }, hqd = { qg = 2 }, qgs = { 3, 4 }, sourceQuest = 9, qis = { 5, 6 } })
check(text(quest.qg, quest.qgs) == "1", "the faction's own quest giver isn't replaced by the common ones")
check(quest.sourceQuest == 9 and #quest.qis == 2, "the common data is still added")

-- Caching
local cached
local cache = read("/src/Cache.lua")
local converters = {}
local env = setmetatable({ fieldConverters = converters, CacheField = function(_, field, id) cached[#cached + 1] = field .. id end }, { __index = _G })
for _,part in ipairs({
	section(cache, "local function cacheCreatureID(", "\n-- Object ID"),
	section(cache, "fieldConverters.sourceQuest = ", "\n--[["),
	section(cache, "fieldConverters.qi = ", "\n-- offeredDuring"),
}) do setfenv(assert(loadstring(part)), env)() end
for one,many in pairs(app.SINGLE_ID_FIELDS) do
	cached = {}
	assert(converters[many], many .. " is cached")({}, { 5 })
	local expected = table.concat(cached, " ")
	cached = {}
	assert(converters[one], one .. " is cached")({}, 5)
	check(expected ~= "" and table.concat(cached, " ") == expected, one .. " is cached like " .. many)
end

-- The Parser
local parser = section(read("/.contrib/src/Parser/Export/Export (Compressed Lua).cs"), "SingleIDFields = new", "};")
local count = 0
for many,one in parser:gmatch('{ "(%w+)", "(%w+)" }') do
	check(app.SINGLE_ID_FIELDS[one] == many, "the addon reads " .. one)
	count = count + 1
end
for _ in pairs(app.SINGLE_ID_FIELDS) do count = count - 1 end
check(count == 0, "the Parser and the addon have the same fields")
print("single-ids.lua: " .. total .. " assertions passed")
