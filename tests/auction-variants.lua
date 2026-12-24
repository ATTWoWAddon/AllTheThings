-- Run from the repository root: lua5.1 tests/auction-variants.lua
-- Checks how the Auctions window tells apart the appearances which share one itemID (e.g. the difficulties of a raid
-- BoE): which items count as having several, the price kept for each one, and which auctions Buy All accepts.
-- The appearance of a link is faked, since only the game can read it.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end
local file = assert(io.open(root .. "/src/UI/Windows/Auctions.lua", "r"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local first = assert(source:find("-- Item Variants\n", 1, true))
local last = assert(source:find("-- API Differences\n", first, true))
local chunk = "local app, math_min, GoldCap = ...\n" .. source:sub(first, last - 1)
	.. "\nreturn { Sources = GetVariantSources, Add = AddVariantPrice, Wanted = IsWantedVariant, Prices = auctionVariants }\n"

local lookups = 0
-- 144400: a cloak with a Raid Finder (84551) and a Mythic (84550) appearance; the Mythic one is listed twice
-- 100: a normal item, 200: an item without appearances
local groups = {
	[144400] = {
		{ itemID = 144400, sourceID = 84551 },
		{ itemID = 144400, sourceID = 84550 },
		{ itemID = 144400, sourceID = 84550 },
	},
	[100] = { { itemID = 100, sourceID = 5 }, { itemID = 100, sourceID = 5 } },
	[200] = { { itemID = 200 } },
	-- something else cached under the itemID (e.g. a quest which rewards it) doesn't add an appearance
	[300] = { { itemID = 300, sourceID = 7 }, { itemID = 301, sourceID = 8 } },
}
local links = { lfr = 84551, mythic = 84550, unknown = 99999 }
local app = {
	EmptyTable = {},
	GetRawField = function(field, id) assert(field == "itemID") lookups = lookups + 1 return groups[id] end,
	-- (an unloaded item has no appearance yet)
	GetSourceID = function(link, quick) assert(quick, "the scan must not use the dressing room") return links[link] end,
}
local module = assert(loadstring(chunk))(app, math.min, 99999999999)

-- Only items with several appearances count
local sources = module.Sources(144400)
check(sources and sources[84551] and sources[84550], "both difficulties are known")
check(module.Sources(100) == false, "the same appearance twice is one appearance")
check(module.Sources(200) == false, "no appearance")
check(module.Sources(300) == false, "another item's appearance doesn't count")
check(module.Sources(12345) == false, "an item ATT doesn't know")
local before = lookups
module.Sources(144400) module.Sources(12345)
check(lookups == before, "each item is only looked up once")

-- The cheapest price of each appearance is kept
check(module.Add(144400, "mythic", 900) == true, "a readable link")
module.Add(144400, "mythic", 500)
module.Add(144400, "mythic", 700)
check(module.Prices[144400][84550] == 500, "the cheapest Mythic price")
check(module.Prices[144400][84551] == nil, "no Raid Finder auction, so no Raid Finder price")
module.Add(144400, "lfr", 100)
check(module.Prices[144400][84551] == 100 and module.Prices[144400][84550] == 500, "each appearance has its own price")
-- Unreadable links are reported, so they can be read again once the item loaded
check(module.Add(144400, "notloaded", 1) == false, "an unloaded item")
check(module.Add(144400, nil, 1) == false, "no link")
check(module.Add(144400, "unknown", 1) == true, "readable, but not in ATT")
check(module.Prices[144400][99999] == nil, "an appearance ATT doesn't know isn't listed")
check(module.Prices[144400][84550] == 500, "and changes no other price")

-- Buy All only accepts the appearance of its row
check(module.Wanted({ sourceID = 84551 }, "lfr") == true, "the wanted difficulty")
check(module.Wanted({ sourceID = 84551 }, "mythic") == false, "another difficulty")
check(module.Wanted({ sourceID = 84551 }, "notloaded") == false, "never buy what can't be read")
check(module.Wanted({ sourceID = 84551 }, nil) == false, "never buy without a link")
check(module.Wanted({}, nil) == true, "items with one appearance accept every auction")

-- Game versions without appearances
local classic = assert(loadstring(chunk))({ EmptyTable = {}, GetRawField = app.GetRawField }, math.min, 99999999999)
check(classic.Sources(144400) == false, "no appearances in this game version")

print(("auction-variants: %d assertions passed"):format(total))
