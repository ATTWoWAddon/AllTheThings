-- Regression coverage for how quest log events reach the cached search results and the Objectives in lists.
-- Run from the repository root: lua5.1 tests/quest-log-updates.lua [repository-root]
--
-- Runs the quest event section of the production src/Classes/Quests.lua with the real lib/Callback.lua, a fake clock and
-- a fake quest log. Expected: a burst of quest log updates without any progress marks nothing and is checked once every
-- 3 seconds, progress marks the cached results, and only a quest with a newly finished Objective is Updated.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = (arg and arg[1]) or "."
local now, timers, combat = 0, {}, false
C_Timer = { After = function(d, f) timers[#timers+1] = { at = now + d, f = f } end }
InCombatLockdown = function() return combat end
wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
local function advance(to)
	while true do
		local best
		for i, t in ipairs(timers) do if t.at <= to and (not best or t.at < timers[best].at) then best = i end end
		if not best then break end
		local t = table.remove(timers, best); now = t.at; t.f()
	end
	now = to
end

local marks, scans, updated, costUpdates, events = 0, 0, {}, 0, {}
local app = {
	SupportsObjectives = true,
	RegisterEvent = function() end, UnregisterEvent = function() end, RegisterFuncEvent = function() end,
	AddEventRegistration = function(event, f) events[event] = f end,
	MarkSearchResultsForUpdate = function() marks = marks + 1 end,
	UpdateRawID = function(_, id) updated[#updated+1] = id end,
	SearchForField = function() return { { g = { { objectiveID = 1, cost = {} } } } } end,
	HandleEvent = function() costUpdates = costUpdates + 1 end,
}
assert(loadfile(root .. "/lib/Callback.lua"))("ATT", app)

-- The fake quest log: the counts of each quest's Objectives, each of which is finished at 5
local log, complete = { { 10, { 0, 0 } }, { 20, { 1 } } }, {}
C_QuestLog = {
	GetNumQuestLogEntries = function() scans = scans + 1; return #log end,
	GetInfo = function(i) return { questID = log[i][1] } end,
}
local file = assert(io.open(root .. "/src/Classes/Quests.lua", "rb"))
local text = file:read("*a"):gsub("\r\n", "\n")
file:close()
local first = assert(text:find("local softRefresh = function()", 1, true), "start of the section not found")
local last = assert(text:find("-- Objectives need to be updated, whereas", first, true), "end of the section not found")
setfenv(assert(loadstring(text:sub(first, last - 1), "@Quests.lua")), setmetatable({
	app = app, LockedQuestCache = {}, LockedBreadcrumbCache = {}, RefreshAllQuestInfo = function() end,
	CallbackThrottled = app.CallbackHandlers.CallbackThrottled,
	C_QuestLog_IsComplete = function(id) return complete[id] end,
	C_QuestLog_GetQuestObjectives = function(id)
		for _, quest in ipairs(log) do
			if quest[1] == id then
				local objectives = {}
				for i, count in ipairs(quest[2]) do objectives[i] = { numFulfilled = count, finished = count >= 5 } end
				return objectives
			end
		end
	end,
}, { __index = _G }))()
local function reset() marks, scans, updated, costUpdates = 0, 0, {}, 0 end

-- The first check after loading Updates every quest in the quest log
events.QUEST_LOG_UPDATE(); advance(10)
assert(scans == 1 and #updated == 2 and marks == 1, "first check")
-- A burst of updates which change nothing: checked every 3 seconds, and the cached results stay as they are
reset(); for i = 0, 59 do advance(20 + i * 0.1); events.QUEST_LOG_UPDATE() end; advance(40)
assert(scans == 3 and marks == 0 and #updated == 0 and costUpdates == 0, "nothing changed")
-- Progress marks the results without Updating the quest's groups, in combat as well
reset(); combat = true; log[1][2][1] = 4; events.QUEST_LOG_UPDATE(); advance(50)
assert(marks == 1 and #updated == 0, "progress")
-- A finished Objective Updates its quest only
reset(); log[1][2][1] = 5; events.QUEST_LOG_UPDATE(); advance(60)
assert(marks == 1 and #updated == 1 and updated[1] == 10 and costUpdates == 1, "finished Objective")
combat = false
-- A quest which left the quest log only has its costs looked at again
reset(); table.remove(log, 2); events.QUEST_LOG_UPDATE(); advance(70)
assert(marks == 0 and #updated == 0 and costUpdates == 1, "left the quest log")
-- QUEST_WATCH_UPDATE marks a second later, even when a new item has the earlier mark waiting already
reset(); events.BAG_NEW_ITEMS_UPDATED(); events.QUEST_WATCH_UPDATE(); advance(70.5)
assert(marks == 1, "early mark"); advance(70.9); assert(marks == 1); advance(71.1)
assert(marks == 2, "mark after the quest progress")
print("quest-log-updates: 6 cases passed")
