-- Run from the repository root: lua5.1 tests/reagents-harvest.lua
-- Exercises the harvested ReagentsDB of the Tradeskills window: the addon keeps numbers (see src/base.lua), while the
-- Saved Variables get the readable format of ReagentsDB.Retail.lua, which contributors paste into that file.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end
local function read(path, from, to)
	local file = assert(io.open(root .. path, "r"))
	local source = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	local first = assert(source:find(from, 1, true))
	return source:sub(first, assert(source:find(to, first, true)) - 1)
end

local saved = {}
local app = {
	ReagentsDB = { [2675] = { [2545] = 26820001 } },
	PhaseConstants = { NEVER_IMPLEMENTED = 1 },
	SearchForObject = function() return {} end,
	LocalizeGlobal = function() return saved end,
}
local env = setmetatable({
	app = app,
	C_TradeSkillUI_GetRecipeInfo = function() return { craftable = true } end,
	C_TradeSkillUI_GetRecipeSchematic = function(recipeID)
		return { outputItemID = recipeID * 10, reagentSlotSchematics = {
			{ required = true, quantityRequired = 3, reagents = { { itemID = 2675 }, { itemID = 5000 } } },
			{ required = false, quantityRequired = 1, reagents = { { itemID = 6000 } } },
		} }
	end,
}, { __index = _G })
setfenv(assert(loadstring(read("/src/base.lua", "-- ReagentsDB[reagentItemID]", "if not app.ReagentsDB then"))), env)()
local start, cache = setfenv(assert(loadstring(
	read("/src/UI/Windows/Retail/Tradeskills.lua", "local MissingRecipes = {}", "local function UpdateLocalizedCategories(")
	.. "\nreturn StartReagentHarvest, CacheRecipeSchematic")), env)()

cache(100)
check(app.ReagentsDB[2675][100] == 10000003, "a recipe is added as a number")
check(saved.ReagentsDB == nil, "nothing is saved without a harvest")

start()
check(saved.ReagentsDB[2675][2545][1] == 2682 and saved.ReagentsDB[2675][2545][2] == 1, "the harvest starts with the known pairs, readable")
check(app.ReagentsDB[2675][2545] == 26820001, "the addon keeps its numbers")

cache(200)
check(app.ReagentsDB[5000][200] == 20000003, "a harvested pair is a number in the addon")
for _,reagentItemID in ipairs({ 2675, 5000 }) do
	local pair = saved.ReagentsDB[reagentItemID][200]
	check(pair[1] == 2000 and pair[2] == 3, "and readable in the Saved Variables: " .. reagentItemID)
end
check(not app.ReagentsDB[6000] and not saved.ReagentsDB[6000], "optional reagents are left out")

local harvested = saved.ReagentsDB
start()
check(saved.ReagentsDB == harvested, "a second harvest continues with the same table")

print(("reagents-harvest: %d assertions passed"):format(total))
