-- Run from the repository root: lua5.1 tests/reagents-season.lua
-- Exercises how the recipes of Season of Discovery are added to the ReagentsDB of the Classic Era client.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end

local file = assert(io.open(root .. "/src/base.lua", "r"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local first = assert(source:find("-- ReagentsDB[reagentItemID]", 1, true))
local last = assert(source:find("if not app.ForceFillDB then", 1, true))
local chunk = source:sub(first, last - 1)

local function load(app, seasons)
	setfenv(assert(loadstring(chunk)), { app = app, C_Seasons = seasons, pairs = pairs })()
	return app
end
local function era()
	return {
		ReagentsDB = { [2589] = { [2963] = 29960002 } },
		SeasonOfDiscoveryReagentsDB = { [2589] = { [400001] = 2100010005 }, [210138] = { [400002] = 2100020001 } },
	}
end
local function season(id)
	return { GetActiveSeason = function() return id end }
end

local app = load(era(), season(2))
check(app.UnpackReagent(app.ReagentsDB[2589][2963]) == 2996, "the recipes of Era are kept in Season of Discovery")
check(select(2, app.UnpackReagent(app.ReagentsDB[2589][400001])) == 5, "a recipe is added to a known reagent")
check(app.UnpackReagent(app.ReagentsDB[210138][400002]) == 210002, "a new reagent is added")
check(app.SeasonOfDiscoveryReagentsDB == nil, "the separate table is released")

for name, seasons in pairs({ none = season(0), hardcore = season(3), missing = false }) do
	app = load(era(), seasons or nil)
	check(not app.ReagentsDB[2589][400001] and not app.ReagentsDB[210138], "outside of the season nothing is added: " .. name)
	check(app.SeasonOfDiscoveryReagentsDB == nil, "and the table is released: " .. name)
end

app = load({}, season(2))
check(next(app.ReagentsDB) == nil, "a flavour without a ReagentsDB gets an empty one")

-- The crafted item and the count of a pair are one number
for _,pair in ipairs({ { 2682, 1 }, { 284552, 1000 }, { 999999, 9999 } }) do
	local itemID, count = app.UnpackReagent(app.PackReagent(pair[1], pair[2]))
	check(itemID == pair[1] and count == pair[2], "the same pair comes back: " .. pair[1])
end
local itemID, count = app.UnpackReagent(app.PackReagent(nil, 3))
check(itemID == nil and count == 3, "a recipe without a crafted item has none")

print(("reagents-season: %d assertions passed"):format(total))
