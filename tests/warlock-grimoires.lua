-- Run from the repository root: lua5.1 tests/warlock-grimoires.lua
-- Exercises the SPELLS_CHANGED handler of src/Classes/Spell.lua: the game only reports a demon's spells while it is
-- summoned, so summoning one collects the Grimoires it knows, including the lower ranks of the same spell.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end

local file = assert(io.open(root .. "/src/Classes/Spell.lua", "r"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local first = assert(source:find("	-- Recipes the character never knows directly", 1, true))
local last = assert(source:find("	-- saved vars handled by Spell", first, true))
source = 'local KEY, CACHE = "recipeID", "Spells"\n' .. source:sub(first, last - 1)

-- Suffering 1-3 (Voidwalker), Seduction without a rank (Succubus), a tailoring pattern, a robe-like recipe for two
-- classes, and a Hunter ability taught through another spell
local names = { [11] = "Suffering", [12] = "Suffering", [13] = "Suffering", [21] = "Seduction", [31] = "Pattern", [32] = "Shared", [41] = "Bite" }
local things = {
	[11] = { itemID = 1, c = { 9 }, rank = 1 },
	[12] = { itemID = 2, c = { 9 }, rank = 2 },
	[13] = { itemID = 3, c = { 9 }, rank = 3 },
	[21] = { itemID = 4, c = { 9 } },
	[31] = { itemID = 5 },
	[32] = { itemID = 6, c = { 8, 9 } },
	[41] = { teachSpellID = 141, c = { 3 } },
}

-- Loads the handlers for a class and flavour. Returns the SPELLS_CHANGED handler (nil when not registered),
-- the collected spells, how often each was collected, and the spells the game currently reports.
local function load(classID, flavour, withoutTeachSpells)
	local known, cached, count, handler = {}, {}, {}, nil
	local app = {
		ClassIndex = classID,
		SetBatchCached = function() end,
		IsCached = function(_, id) return cached[id] end,
		SetThingCollected = function(_, id) cached[id] = 1 count[id] = (count[id] or 0) + 1 end,
		GetCachedFieldIDList = function()
			local ids = {}
			for id in pairs(things) do
				if not (withoutTeachSpells and things[id].teachSpellID) then ids[#ids + 1] = id end
			end
			return ids
		end,
		GetRawFieldThings = function(_, id)
			-- one of the ids is listed several times in the database
			if id == 13 then return { { itemID = 9 }, things[id] } end
			return nil, things[id]
		end,
		AddEventRegistration = function(event, func)
			assert(event == "SPELLS_CHANGED")
			handler = func
		end,
	}
	if flavour then app[flavour] = true end
	app.AddEventHandler = function(event, func) if event == "OnLoad" then func() end end
	local env = setmetatable({
		app = app,
		IsSpellKnownHelper = function(id) return known[id] end,
		GetSpellName = function(id) return names[id] end,
	}, { __index = _G })
	setfenv(assert(loadstring(source)), env)()
	return handler, cached, count, known
end

local handler, cached, count, known = load(9, "IsForever")
handler()
check(next(cached) == nil, "nothing is collected without a demon")
known[13] = true
handler()
check(cached[13] and cached[12] and cached[11], "the highest rank also collects the lower ranks")
check(not cached[21], "the spells of another demon stay uncollected")
known[13] = nil
known[21], known[31], known[32] = true, true, true
handler()
check(cached[21], "summoning the other demon collects its Grimoire")
check(cached[13], "a dismissed demon's Grimoires stay collected")
check(not cached[31] and not cached[32], "recipes which aren't only for Warlocks are left alone")
handler()
check(count[21] == 1 and count[11] == 1, "each Grimoire is collected once")

handler, cached, count, known = load(9, "IsForever")
known[12] = true
handler()
check(cached[11] and cached[12] and not cached[13], "higher ranks aren't collected")

check(load(9, "IsClassic", true), "Classic Warlocks are watched")
check(not load(9, nil, true), "Retail has no Grimoires to watch")
check(not load(1, "IsForever", true), "other classes don't watch without taught recipes")

handler, cached, count, known = load(3, "IsForever")
known[141], known[21] = true, true
handler()
check(cached[41] and not cached[21], "Hunters still collect taught recipes, and no Grimoires")

print(("warlock-grimoires: %d checks passed"):format(total))
