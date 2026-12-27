-- Run from the repository root: lua5.1 tests/information-prerequisites.lua
-- Exercises the actual QuestPreReqs Information processor without the game UI.
-- Quests 1 to 4 exist and are visible; the scenario decides which are completed.
-- Each scenario checks which quests are listed and whether the "any of these"
-- line shows, with and without a required amount (sqreq).
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local file = assert(io.open(root .. "/src/Classes/Quests.lua", "r"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local definition = assert(source:match('CreateInformationType%("QuestPreReqs", (%b{})%)'), "QuestPreReqs not found")

local total = 0
local completed, hidden, breadcrumbs = {}, {}, {}
local app = { MODE_DEBUG = false }
-- Mirrors app.EachID: iterates a single ID or a list of IDs.
function app.EachID(one, many)
	return ipairs(many or { one })
end
function app.GroupFilter(quest)
	return not hidden[quest.questID]
end
local env = setmetatable({
	app = app,
	L = { PREREQUISITE_QUESTS = "PREREQS", PREREQUISITE_QUESTS_ANY = "ANY %d", BREADCRUMBS_WARNING = "BREADCRUMBS" },
	IsQuestFlaggedCompleted = function(id) return completed[id] end,
	SearchForField = function(_, id) return { { questID = id, isBreadcrumb = breadcrumbs[id] } } end,
	createQuest = function(id) return { questID = id } end,
	AddQuestInfoToTooltip = function(info, quests)
		for i = 1, #quests do info[#info + 1] = { left = tostring(quests[i].questID) } end
	end,
}, { __index = _G })
local chunk = assert(loadstring("return " .. definition, "@QuestPreReqs"))
setfenv(chunk, env)
local Process = chunk().Process

-- Runs the processor and compares its lines, joined by "|".
local function check(message, reference, done, expected)
	completed = {}
	for i = 1, #done do completed[done[i]] = true end
	local info, lines = {}, {}
	Process(nil, reference, info)
	for i = 1, #info do lines[i] = info[i].left end
	local actual = table.concat(lines, "|")
	assert(actual == expected, message .. ": expected '" .. expected .. "', got '" .. actual .. "'")
	total = total + 1
end

local all = { sourceQuests = { 1, 2, 3 } }
check("all quests needed", all, {}, "PREREQS|1|2|3")
check("all quests needed, one done", all, { 2 }, "PREREQS|1|3")
check("all quests done", all, { 1, 2, 3 }, "")
check("single quest", { sourceQuest = 1 }, {}, "PREREQS|1")
check("nothing required", {}, {}, "")

local one = { sourceQuests = { 1, 2 }, sqreq = 1 }
check("either quest, none done", one, {}, "PREREQS|ANY 1|1|2")
check("either quest, first done", one, { 1 }, "")
check("either quest, second done", one, { 2 }, "")

local some = { sourceQuests = { 1, 2, 3, 4 }, sqreq = 3 }
check("three of four, none done", some, {}, "PREREQS|ANY 3|1|2|3|4")
check("three of four, two done", some, { 1, 4 }, "PREREQS|ANY 1|2|3")
check("three of four, three done", some, { 1, 2, 4 }, "")
check("as many as listed needs no extra line", { sourceQuests = { 1, 2 }, sqreq = 2 }, { 1 }, "PREREQS|2")

hidden[2] = true
check("no extra line when the only visible quest is needed", one, {}, "PREREQS|1")
hidden[2] = nil

breadcrumbs[2] = true
check("breadcrumb warnings are kept", one, { 1 }, "BREADCRUMBS|2")
breadcrumbs[2] = nil

app.MODE_DEBUG = true
check("Debug Mode lists everything", one, { 1 }, "PREREQS|1|2")
app.MODE_DEBUG = false

check("completed quest shows nothing", { sourceQuests = { 1, 2 }, sqreq = 1, saved = true }, {}, "")
print("Information prerequisite tests passed: " .. total .. " checks")
