-- Run with Lua 5.1 from the repository root: lua tests/combat-object-tooltip.lua
-- In combat, Forever hides an Object's name from addons, so Tooltip.lua lets the client match it against the map's
-- Objects. Scenario: three Objects on one map are called "Stone of Binding" and one "Chest".
-- Expected: hovering a stone shows only the one nearest to the player, also after the player moves; every stone when no
-- nearest one is known; and a differently named Object is unaffected.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."

local file = assert(io.open(root .. "/src/Modules/Tooltip.lua", "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local first = assert(source:find("local SecretUnitTooltip = {}", 1, true), "start of the matcher not found")
local last = assert(source:find("app.SecretUnitTooltip = SecretUnitTooltip", first, true), "end of the matcher not found")

-- The client's secret-safe functions: equal strings compare as 0, 0 truncates to "" and wrapping "" gives ""
Enum = { CollationStrength = { Identical = 1 }, NormalizationForm = { Nfc = 1 } }
C_Intl = {
	CompareStrings = function(a, b) return a == b and 0 or 1 end,
	IsNormalized = function(text) return text == "" end,
}
C_StringUtil = {
	TruncateWhenZero = function(value) return value == 0 and "" or tostring(value) end,
	WrapString = function(text, prefix, suffix) return text == "" and "" or prefix .. text .. suffix end,
}
C_CurveUtil = { EvaluateColorValueFromBoolean = function(state, yes, no) if state then return yes end return no end }
debugprofilestop = function() return 0 end
wipe = function(t) for key in pairs(t) do t[key] = nil end return t end
GetInstanceInfo = function() end

local names = { [1] = "Stone of Binding", [2] = "Stone of Binding", [3] = "Stone of Binding", [4] = "Chest" }
local nearest = 1
local searches = 0
local tooltipInfo = {}
local app = {
	GameBuildVersion = 16001,
	CurrentMapID = 1419,
	ObjectNames = names,
	NPCNameFromID = {},
	EmptyTable = {},
	Modules = {
		RetrievingData = { IsRetrieving = function() return false end },
		Color = { GetProgressColorText = function(progress, total) return progress .. "/" .. total end },
	},
	SetSkipLevel = function() end,
	AddEventHandler = function() end,
	GetCachedSearchResults = function(_, _, id)
		searches = searches + 1
		local group = { progress = 0, total = 1 }
		tooltipInfo[group] = { { left = "Quest of " .. id }, { left = "Object ID", right = id }, { summaryText = "sum" .. id } }
		return group
	end,
}
local env = setmetatable({
	app = app,
	L = { OBJECT_ID = "Object ID", CREATURE_ID = "Creature ID" },
	issecretvalue = function() return false end,
	table_concat = table.concat,
	TooltipInfoCache = tooltipInfo,
	SearchForObject = function() end,
	SearchForField = function() return { { g = { { objectID = 1 }, { objectID = 2 }, { objectID = 3 }, { objectID = 4 } } } } end,
	SafeGetName = function() return "TestTooltip" end,
	GetBestObjectIDForName = function(name) return name == "Chest" and 4 or nearest end,
}, { __index = _G })
local chunk = assert(loadstring(source:sub(first, last - 1) .. "\nreturn SecretUnitTooltip"))
local matcher = setfenv(chunk, env)()

local summary
env.TestTooltipTextRight1 = { SetText = function(_, text) summary = text end, Show = function() end }
_G.TestTooltipTextRight1 = env.TestTooltipTextRight1

-- Hovers an Object and returns the text ATT added: the rows and the progress on the first row
local function Hover(name)
	local added
	summary = nil
	assert(matcher.TryAttach({ AddDoubleLine = function(_, left, right) added = left .. "\n" .. right end }, name, "object"))
	return added, summary
end
local function Shown(text)
	local ids = {}
	for id in text:gmatch("Quest of (%d)") do ids[#ids + 1] = id end
	table.sort(ids)
	return table.concat(ids, ",")
end

local text, progress = Hover("Stone of Binding")
assert(Shown(text) == "1", "only the nearest stone is shown, got " .. Shown(text))
assert(progress:find("sum1", 1, true) and not progress:find("0/3", 1, true), "the progress is that of the nearest stone")

-- Moving to another stone picks that one without building the candidates again
local before = searches
nearest = 3
text, progress = Hover("Stone of Binding")
assert(Shown(text) == "3", "the choice follows the player, got " .. Shown(text))
assert(progress:find("sum3", 1, true), "the progress follows the player")
assert(searches == before, "moving doesn't build the candidates again")

nearest = nil
text, progress = Hover("Stone of Binding")
assert(Shown(text) == "1,2,3", "every stone is shown when the nearest one isn't known, got " .. Shown(text))
assert(progress:find("0/3", 1, true), "their progress is added up")

text = Hover("Chest")
assert(Shown(text) == "4", "an Object with its own name is unaffected, got " .. Shown(text))
print("combat-object-tooltip: 8 assertions passed")
