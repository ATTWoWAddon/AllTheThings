-- Run from the repository root: lua5.1 tests/item-no-costs.lua
-- Checks 'costCollectibles' of Items (src/Classes/Item.lua): what an Item is a Cost for is found once and kept in the
-- cache of Items, and an Item which isn't a Cost for anything is remembered without getting a table in that cache.
-- Runs the real code of the cache (src/Classes/base.lua) and of the Item, with a small set of made up Costs.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end
-- Returns the text of a file between two markers (including the first one)
local function section(path, from, to)
	local file = assert(io.open(root .. path, "rb"))
	local text = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	local first = assert(text:find(from, 1, true), "not found in " .. path .. ": " .. from)
	local last = assert(text:find(to, first, true), "not found in " .. path .. ": " .. to)
	return text:sub(first, last - 1)
end
local function run(code, env, name)
	return setfenv(assert(loadstring(code, name)), setmetatable(env, { __index = _G }))()
end

-- What is a Cost: Item 100, Item 200 with modID 5, Spell 77, and Item 300 with modID 1 (which has SourceID 9)
local A, B, C, D = {}, {}, {}, {}
local costs = {
	itemIDAsCost = { [100] = { A }, [200.005] = { B }, [300.001] = { D }, [700] = {} },
	spellIDAsCost = { [77] = { C } },
}
local lookups = 0
local app = {
	EmptyTable = setmetatable({}, { __newindex = function() end }),
	Memory = { AddRoot = function() end, AddClassCache = function() end },
	PrintDebug = function() end,
	PrintTable = function() end,
	ArrayAppend = function(t, ...)
		for i=1,select("#", ...) do
			for _,o in ipairs(select(i, ...) or {}) do t[#t + 1] = o end
		end
		return t
	end,
	SearchForObject = function(field, id) if id == 9 then return { modItemID = 300.001 } end end,
}
run(section("/src/Classes/base.lua", "app.CreateCache = function", "app.GetOrCreateCache = "),
	{ app = app, ClassDataCaches = {} }, "CreateCache")
local cache = app.CreateCache("modItemID")
local item = run(section("/src/Classes/Item.lua", "local NoCosts = {}", "local itemFields = {")
	.. "\nreturn { NoCosts = NoCosts,\n"
	.. section("/src/Classes/Item.lua", "	costCollectibles = function(t)", "	collectibleAsCost = ") .. "}", {
	app = app, cache = cache,
	GetRawField = function(field, id) lookups = lookups + 1 return costs[field][id] end,
	GetGroupItemIDWithModID = function(_, itemID, modID) return itemID + (modID or 0) / 1000 end,
}, "Item")
local function get(t)
	t.modItemID = t.modItemID or (t.itemID and t.itemID + (t.modID or 0) / 1000)
	return item.costCollectibles(t)
end

-- Costs are found the same ways as ever, and kept in the cache
check(get({ itemID = 100 })[1] == A, "an Item which is a Cost")
check(cache[100].costCollectibles[1] == A, "is kept in the cache")
check(get({ itemID = 200, modID = 5 })[1] == B, "a Cost by modItemID")
check(get({ itemID = 100, modID = 3 })[1] == A, "a variant falls back to the plain Item")
check(get({ itemID = 300, modID = 2, sourceID = 9 })[1] == D, "a variant uses the Item of its SourceID")
local both = get({ itemID = 100, modID = 4, spellID = 77 })
check(#both == 2 and both[1] == A and both[2] == C, "the Item and its Spell are both Costs")
check(#costs.itemIDAsCost[100] == 1, "the list of the search cache isn't changed by that")
lookups = 0
check(get({ itemID = 100 })[1] == A and lookups == 0, "found only once")

-- Not a Cost: an empty list, without a table in the cache, and only searched for once
for _,itemID in ipairs({ 500, 700 }) do
	local none = get({ itemID = itemID })
	check(none == app.EmptyTable and #none == 0, "an empty list for Item " .. itemID)
	check(cache[itemID] == nil and item.NoCosts[itemID], "no table in the cache for Item " .. itemID)
	lookups = 0
	check(get({ itemID = itemID }) == app.EmptyTable and lookups == 0, "searched only once for Item " .. itemID)
end
check(get({ itemID = 200 }) == app.EmptyTable and get({ itemID = 200, modID = 5 })[1] == B, "variants don't share an answer")

-- An Item which already has cached information keeps it
cache.SetCachedField({ modItemID = 600 }, "name", "Six")
check(get({ itemID = 600 }) == app.EmptyTable, "a named Item which isn't a Cost")
check(cache[600].name == "Six" and cache[600].costCollectibles == nil, "keeps its name")
cache.SetCachedField({ modItemID = 500 }, "name", "Five")
check(cache[500].name == "Five" and get({ itemID = 500 }) == app.EmptyTable, "and can get one later")
check(get({}) == nil, "nothing without an id")

print(("item-no-costs: %d assertions passed"):format(total))
