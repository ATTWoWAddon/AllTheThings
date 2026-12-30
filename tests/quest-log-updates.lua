-- Regression coverage for how quest log events reach the cached search results and the Objectives in lists.
-- Run from the repository root: lua5.1 tests/quest-log-updates.lua [repository-root]
--
-- Runs the quest event section of the production src/Classes/Quests.lua with the real lib/Callback.lua, a fake clock and
-- a fake quest log. Expected: quest log updates are only listened to until the quest log has loaded, quest progress marks
-- the cached results a second later, and only a quest with a newly finished Objective is Updated.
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
	RegisterEvent = function() end, UnregisterEvent = function(_, event) events[event] = nil end, RegisterFuncEvent = function() end,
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
local last = assert(text:find("app.AddEventRegistration(\"QUEST_TURNED_IN\"", first, true), "end of the section not found")
setfenv(assert(loadstring(text:sub(first, last - 1), "@Quests.lua")), setmetatable({
	app = app, LockedQuestCache = {}, LockedBreadcrumbCache = {}, RefreshAllQuestInfo = function() end,
	ResetQuestName = function() end, PrintQuestInfoViaCallback = function() end, CheckFollowupQuests = function() end,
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

-- Quest log updates are listened to until the quest log is there; the first check Updates every quest in it
local loaded = log; log = {}
events.QUEST_LOG_UPDATE(); advance(5)
assert(events.QUEST_LOG_UPDATE and #updated == 0, "quest log not loaded yet")
log = loaded; reset(); events.QUEST_LOG_UPDATE(); events.QUEST_LOG_UPDATE(); advance(10)
assert(scans == 1 and #updated == 2 and not events.QUEST_LOG_UPDATE, "first check")
-- Progress marks the results a second later without Updating the quest's groups, in combat as well
reset(); combat = true; events.QUEST_WATCH_UPDATE(); advance(10.5); log[1][2][1] = 4; advance(10.9)
assert(marks == 0, "too early"); advance(12)
assert(marks == 1 and #updated == 0, "progress")
-- A finished Objective Updates its quest only
reset(); log[1][2][1] = 5; events.QUEST_WATCH_UPDATE(); advance(20)
assert(#updated == 1 and updated[1] == 10 and costUpdates == 1, "finished Objective")
combat = false
-- A new quest is known by the time its first Objective is finished
log[3] = { 30, { 0 } }; events.QUEST_ACCEPTED(3, 30); advance(30)
reset(); log[3][2][1] = 5; events.QUEST_WATCH_UPDATE(); advance(40)
assert(#updated == 1 and updated[1] == 30, "new quest")
-- A quest which left the quest log has its costs looked at again
table.remove(log, 2); reset(); events.QUEST_REMOVED(20); advance(50)
assert(costUpdates == 1, "left the quest log")
-- The later mark comes even when a new item has the earlier one waiting already
reset(); events.BAG_NEW_ITEMS_UPDATED(); events.QUEST_WATCH_UPDATE(); advance(50.9)
assert(marks == 1, "early mark"); advance(51.1)
assert(marks == 2, "mark after the quest progress")
print("quest-log-updates: 7 cases passed")
