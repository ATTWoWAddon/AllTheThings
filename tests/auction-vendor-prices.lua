-- Regression coverage for the price limits of the Auctions window, with "Hide Overpriced Vendor Items" in particular.
-- Run from the repository root: lua5.1 tests/auction-vendor-prices.lua [repository-root]
--
-- Runs the price section of src/UI/Windows/Auctions.lua (from the vendor sell prices up to Buy All) with a small set of
-- items, and checks the highest buyout it allows for each: only what a vendor sells to everyone for gold is limited.
local root = (arg and arg[1]) or "."
local tests = 0
local function check(name, actual, expected)
	if actual ~= expected then
		error(("FAILED: %s: got %s, expected %s"):format(name, tostring(actual), tostring(expected)), 2)
	end
	tests = tests + 1
end

local file = assert(io.open(root .. "/src/UI/Windows/Auctions.lua", "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local first = assert(source:find("local AuctionsWindow;", 1, true), "price section not found")
local last = assert(source:find("\n-- Buy All\n", first, true), "end of the price section not found")

local VENDORS, COMMON, TREASURES, GoldCap = -58, -22, -57, 99999999999
-- Item data: sell price and item class (2 weapon, 4 armor, 9 recipe, 0 consumable)
local sellPrices, classes = {}, {}
local sources = {}
-- Adds an item with its sources. 'parents' lists the groups above it, from the nearest to the outermost.
local function AddItem(itemID, sellPrice, classID, fields, parents)
	sellPrices[itemID], classes[itemID] = sellPrice, classID
	local group = fields or {}
	group.itemID = itemID
	local child = group
	for _,parent in ipairs(parents) do
		child.parent = parent
		child = parent
	end
	sources[itemID] = sources[itemID] or {}
	table.insert(sources[itemID], group)
end
local onEvent, refreshes = nil, 0
local env = setmetatable({
	GoldCap = GoldCap, MaximumPrice = GoldCap, MaximumAboveVendor = GoldCap,
	math_min = math.min, math_floor = math.floor,
	app = {
		HeaderConstants = { VENDORS = VENDORS, COMMON_VENDOR_ITEMS = COMMON },
		SearchForField = function(_, itemID) return sources[itemID] or {} end,
		Modules = { Filter = { Filters = {
			Race = function(o) return not o.nmr end,
			Phase = function(o) return not o.phase end,
			Event = function(o) return not o.e end,
		} } },
	},
	GetItemInfo = function(itemID)
		if sellPrices[itemID] then return "Item", nil, 1, 1, 1, "", "", 1, "", 1, sellPrices[itemID] end
	end,
	GetItemInfoInstant = function(itemID) return itemID, "", "", "", 1, classes[itemID], 0 end,
	CreateFrame = function()
		return { RegisterEvent = function() end, SetScript = function(_, _, handler) onEvent = handler end }
	end,
	C_Timer = { After = function(_, callback) callback() end },
}, { __index = _G })
local chunk = assert(loadstring(source:sub(first, last) .. [[
AuctionsWindow = { Update = function() OnRefresh() end };
return GetMaximumPriceForItem, function(hide, price, above)
	HideOverpricedVendorItems, MaximumPrice, MaximumAboveVendor = hide, price or GoldCap, above or GoldCap;
	wipe(SoldByVendor);
end]], "Auctions.lua price section"))
env.OnRefresh = function() refreshes = refreshes + 1 end
env.wipe = function(t) for k in pairs(t) do t[k] = nil end end
setfenv(chunk, env)
local GetMaximumPriceForItem, SetOptions = chunk()

-- A vendor below the Vendors header, and one with extra fields
local function Vendor(fields)
	fields = fields or {}
	fields.npcID = 1
	return { fields, { headerID = VENDORS }, { mapID = 1 } }
end
AddItem(1, 100, 2, nil, Vendor())							-- weapon
AddItem(2, 100, 0, nil, Vendor())							-- consumable
AddItem(3, 100, 9, nil, Vendor())							-- recipe
AddItem(4, 100, 4, nil, { { filterID = 1 }, { headerID = COMMON } })		-- armor in the common vendor items
AddItem(5, 100, 2, nil, { { npcID = 2 }, { headerID = TREASURES } })		-- not from a vendor
AddItem(6, 100, 2, { isLimited = true }, Vendor())
AddItem(7, 100, 2, { cost = { { "i", 99, 1 } } }, Vendor())
AddItem(8, 100, 2, nil, Vendor({ minReputation = { 1, 2 } }))
AddItem(9, 100, 2, nil, Vendor({ nmr = true }))				-- the other faction's vendor
AddItem(10, 100, 2, { u = 2 }, Vendor())					-- no longer sold
AddItem(11, 100, 2, nil, { { itemID = 50 }, unpack(Vendor()) })		-- inside another item
AddItem(12, 100, 2, { cost = 700 }, Vendor())				-- ATT knows the price
AddItem(13, 0, 2, nil, Vendor())							-- can't be sold
AddItem(14, 100, 2, nil, { { npcID = 2 }, { headerID = TREASURES } })		-- dropped, and sold as well
AddItem(14, 100, 2, nil, Vendor())

SetOptions(nil)
check("option off: no limit", GetMaximumPriceForItem(1), GoldCap)
SetOptions(true)
check("weapon costs 5 times its sell price", GetMaximumPriceForItem(1), 504)
check("consumable costs 4 times its sell price", GetMaximumPriceForItem(2), 403)
check("recipe uses the higher price", GetMaximumPriceForItem(3), 504)
check("common vendor items count", GetMaximumPriceForItem(4), 504)
check("drops are not limited", GetMaximumPriceForItem(5), GoldCap)
check("limited stock is not limited", GetMaximumPriceForItem(6), GoldCap)
check("other currencies are not limited", GetMaximumPriceForItem(7), GoldCap)
check("reputation vendors are not limited", GetMaximumPriceForItem(8), GoldCap)
check("vendors of the other faction are not limited", GetMaximumPriceForItem(9), GoldCap)
check("removed items are not limited", GetMaximumPriceForItem(10), GoldCap)
check("contents of an item are not limited", GetMaximumPriceForItem(11), GoldCap)
check("ATT's own price is used", GetMaximumPriceForItem(12), 700)
check("no sell price, no limit", GetMaximumPriceForItem(13), GoldCap)
check("one vendor is enough", GetMaximumPriceForItem(14), 504)
check("without an item", GetMaximumPriceForItem(nil), GoldCap)

-- The other limits still apply, and the lowest one wins
SetOptions(true, 300)
check("Maximum Price is lower", GetMaximumPriceForItem(1), 300)
SetOptions(true, nil, 50)
check("Maximum Above Vendor Price is lower", GetMaximumPriceForItem(1), 150)
SetOptions(nil, nil, 50)
check("Maximum Above Vendor Price by itself", GetMaximumPriceForItem(5), 150)

-- An item which isn't loaded yet: hidden until its price is known, then the window refreshes once
AddItem(20, nil, 2, nil, Vendor())
AddItem(21, nil, 2, nil, { { headerID = TREASURES } })
SetOptions(true)
local price, known = GetMaximumPriceForItem(20)
check("unknown price: nothing allowed", price, 0)
check("unknown price: not known", known, false)
check("drops don't wait for a price", select(2, GetMaximumPriceForItem(21)), true)
sellPrices[20] = 100
onEvent(nil, "GET_ITEM_INFO_RECEIVED", 20, true)
check("refreshed once the price arrived", refreshes, 1)
check("price known", GetMaximumPriceForItem(20), 504)
-- An item the game can't load doesn't stay hidden
AddItem(22, nil, 2, nil, Vendor())
GetMaximumPriceForItem(22)
onEvent(nil, "GET_ITEM_INFO_RECEIVED", 22, false)
check("failed load: no limit", GetMaximumPriceForItem(22), GoldCap)

print(("PASS auction vendor prices (%d checks)"):format(tests))
