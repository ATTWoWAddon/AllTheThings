-- Run from the repository root: lua5.1 tests/retail-learned-recipes.lua
-- Exercises which recipes the Tradeskills window marks as known, or no longer known, when a profession is opened.
-- The window's own list decides, but a recipe stays known when the game says the character knows its spell.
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

-- What the profession window reports for each recipe ([rank] = the answer when asked for that rank)
local LEARNED, UNLEARNED, BANDAGE, DISABLED, NEXT_RANK = 1, 2, 45545, 4, 5
local recipes = {
	[LEARNED] = { learned = true },
	[UNLEARNED] = { learned = false },
	[BANDAGE] = { learned = false },
	[DISABLED] = { learned = false, disabled = true },
	[NEXT_RANK] = { learned = true, unlockedRecipeLevel = 1, [2] = { learned = false } },
}
-- Spells which the game says the character knows
local known = { [LEARNED] = true, [BANDAGE] = true, [DISABLED] = true, [NEXT_RANK] = true }

local charSpells = { [UNLEARNED] = 1, [BANDAGE] = 1, [DISABLED] = 1, [NEXT_RANK] = 1 }
local events = 0
local app = {
	CurrentCharacter = { Spells = charSpells },
	SearchForObject = function() end,
	IsSpellKnownHelper = function(spellID) return known[spellID] end,
	UpdateRawIDs = function() end,
	HandleEvent = function() events = events + 1 end,
}
local env = setmetatable({
	app = app,
	wipe = function(t) for key in pairs(t) do t[key] = nil end end,
	MissingRecipes = {},
	ATTAccountWideData = { Spells = {} },
	AllTheThingsAD = { LocalizedCategoryNames = { [1] = "Bandages" } },
	C_TradeSkillUI = { GetAllRecipeIDs = function() return { LEARNED, UNLEARNED, BANDAGE, DISABLED, NEXT_RANK } end },
	C_TradeSkillUI_GetRecipeInfo = function(recipeID, rank)
		local info = recipes[recipeID]
		if rank then info = info[rank] end
		return { recipeID = recipeID, categoryID = 1, learned = info.learned, disabled = info.disabled, unlockedRecipeLevel = info.unlockedRecipeLevel }
	end,
}, { __index = _G })
local update = setfenv(assert(loadstring(
	read("/src/UI/Windows/Retail/Tradeskills.lua", "local function UpdateLearnedRecipes(", "-- Custom SearchValueCriteria")
	.. "\nreturn UpdateLearnedRecipes")), env)()

update({}, {})
check(charSpells[LEARNED] == 1, "a learned recipe is known")
check(env.ATTAccountWideData.Spells[LEARNED] == 1 and events == 1, "and reported as newly collected")
check(charSpells[UNLEARNED] == nil, "a recipe which neither the window nor the game knows is removed")
check(charSpells[BANDAGE] == 1, "a recipe listed as unlearned stays known when the character knows the spell")
check(charSpells[DISABLED] == nil, "a disabled recipe is removed either way")
check(charSpells[NEXT_RANK] == nil, "a recipe with a rank left to learn is removed even though its spell is known")

-- Dropping the profession takes the spell away as well
known[BANDAGE] = nil
update({}, {})
check(charSpells[BANDAGE] == nil, "the recipe is removed once the character no longer knows the spell")

-- Only look up the recipe type when it can change which spells the character keeps.
local NEW, LOCKED, ENABLE = 6, 7, 8
recipes[NEW] = { learned = false }
recipes[LOCKED] = { learned = true, disabled = true }
recipes[ENABLE] = { learned = false }
charSpells[LOCKED], charSpells[ENABLE] = 1, 1
env.C_TradeSkillUI.GetAllRecipeIDs = function() return { LEARNED, NEW, DISABLED, LOCKED, ENABLE } end
local lookups = {}
app.SearchForObject = function(field, id, require)
	assert(field == "recipeID" and require == "key")
	lookups[#lookups+1] = id
	if id == LOCKED or id == ENABLE then return { isEnableTypeRecipe = 1 } end
end
update({}, {})
check(#lookups == 2 and lookups[1] == LOCKED and lookups[2] == ENABLE, "only possible enable-type exceptions need a lookup")
check(not charSpells[LOCKED], "a disabled learned enable-type recipe is removed")
check(charSpells[ENABLE] == 1, "an unlearned enable-type recipe stays known while enabled")

print(("retail-learned-recipes: %d assertions passed"):format(total))
