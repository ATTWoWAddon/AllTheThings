-- Run from the repository root: lua5.1 tests/warband-cache.lua
-- Loads the Warband Cache module with a fake game API and checks which quests a scan keeps.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end

-- What the game reports as completed on the Warband
local onAccount = {}
C_QuestLog = { IsQuestFlaggedCompletedOnAccount = function(questID) return onAccount[questID] end }
time = os.time
wipe = function(t) for k in pairs(t) do t[k] = nil end return t end

-- Every source of each quest in ATT's database
local quests = {
	[1] = { {} },									-- permanent, only on the Warband
	[2] = { {} },									-- permanent, done by a known character
	[3] = { {} },									-- permanent, already tracked Account-Wide
	[4] = { {} },									-- permanent, not completed
	[5] = { { repeatable = true } },				-- repeatable, only on the Warband
	[6] = { {}, { repeatable = true } },			-- repeatable in only one of its sources
	[7] = { {} },									-- permanent, done earlier by a known character
}
for _,questID in ipairs({ 1, 2, 3, 5, 6, 7 }) do onAccount[questID] = true end

local handlers, printed = {}, nil
local characters = {
	["Player-1"] = { Quests = { [2] = 1 }, PriorQuests = { [7] = 1 } },
}
local app = {
	L = {}, IsRetail = true, Modules = {},
	AccountWideQuestsDB = { [3] = true },
	Settings = { GetTooltipSetting = function() return false end },
	AddEventHandler = function(event, method) handlers[event] = method end,
	ChatCommands = { Add = function() end },
	HasCachedField = function() return true end,
	CachedFieldIDs = function() return next, quests end,
	SearchForField = function(field, id) return field == "questID" and quests[id] or {} end,
	StartCoroutine = function(_, method)
		local thread = coroutine.create(method)
		while coroutine.status(thread) ~= "dead" do assert(coroutine.resume(thread)) end
	end,
	print = function(text) printed = text end,
}
assert(loadfile(root .. "/src/Modules/WarbandCache.lua"))("AllTheThings", app)
handlers.OnSavedVariablesAvailable(nil, nil, characters)

local cache = app.Modules.WarbandCache
-- An older scan kept a repeatable quest: the next scan has to drop it
cache.GetEntry(true).Quests = { [5] = 1 }
cache.Scan(true)

local found = cache.GetEntry().Quests
check(found[1], "keeps a permanent quest only the Warband has")
check(not found[2], "skips a quest a known character has done")
check(not found[7], "skips a quest a known character has done before")
check(not found[3], "skips Account-Wide quests")
check(not found[4], "skips quests that are not completed")
check(not found[5], "skips repeatable quests, also those from an older scan")
check(not found[6], "skips quests that are repeatable in any of their sources")
check(cache.GetEntry().WarbandQuestCount == 1, "counts only the listed quests")
check(printed and printed:find("1 quests", 1, true), "prints the number of listed quests")

print(("warband-cache.lua: %d assertions passed"):format(total))
