-- Run from the repository root: lua5.1 tests/quest-chain-starters.lua
-- Exercises how the Quest Chain of a popout (src/Classes/Quests.lua) follows the Items which start quests: the Item is
-- listed under its quest, and the quests it has to be obtained from are part of the chain in every layout.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end

-- The chain code is a slice of the file: everything it uses from the rest of the addon is replaced below
local file = assert(io.open(root .. "/src/Classes/Quests.lua", "r"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()
local first = assert(source:find("local _reportedBadQuestSequence;", 1, true))
local last = assert(source:find('app.AddEventHandler("OnNewPopoutGroup", BuildSourceQuestChain)', 1, true))
local chunk = source:sub(first, last - 1) .. "\nreturn BuildSourceQuestChain"

-- A small database with the caches which the chain uses
local cache
local function Cache(field, id, o)
	cache[field] = cache[field] or {}
	cache[field][id] = cache[field][id] or {}
	table.insert(cache[field][id], o)
end
local function Add(o, parent)
	o.parent = parent
	-- The Parser writes a single ID without a list (see app.SINGLE_ID_FIELDS)
	if single then
		for one,many in pairs({ qs = "qss", sourceQuest = "sourceQuests" }) do
			if o[many] and #o[many] == 1 then o[one] = o[many][1]; o[many] = nil end
		end
	end
	if o.questID then Cache("questID", o.questID, o) end
	if o.itemID then Cache("itemID", o.itemID, o) end
	for _,id in ipairs(o.sourceQuests or { o.sourceQuest }) do Cache("sourceQuestID", id, o) end
	for _,id in ipairs(o.qss or { o.qs }) do Cache("qItemID", id, o) end
	for _,p in ipairs(o.providers or {}) do if p[1] == "i" then Cache("qItemID", p[2], o) end end
	for _,child in ipairs(o.g or {}) do Add(child, o) end
	return o
end
local function Q(id, t) t = t or {}; t.key = "questID"; t.questID = id; return t end
local function I(id, t) t = t or {}; t.key = "itemID"; t.itemID = id; t.b = t.b or 1; return t end
local function N(id, t) t = t or {}; t.key = "npcID"; t.npcID = id; return t end
local function Clone(o, ignoreChildren)
	local c = {}
	for k,v in pairs(o) do c[k] = v end
	if o.g then
		c.g = nil
		if not ignoreChildren then
			c.g = {}
			for i,child in ipairs(o.g) do c.g[i] = Clone(child) end
		end
	end
	return c
end

local layout, reports
local single
local app = {
	EmptyTable = {},
	ReturnTrue = function() return true end,
	UI = { OnClick = {} },
	Settings = { GetTooltipSetting = function() return layout end },
	report = function(...) reports = reports + 1 end,
	contains = function(t, value) for i=1,#t do if t[i] == value then return true end end end,
	CloneArray = function(t) local c = {}; for i=1,#t do c[i] = t[i] end; return c end,
	CloneClassInstance = Clone,
	__CreateObject = Clone,
	CreateItem = function(id) return I(id) end,
	CreateRawText = function(text, t) t.text = text; return t end,
	CheckCustomCollects = function() return true end,
	RecursiveGroupRequirementsFilter = function() return true end,
	CollectedItemVisibilityFilter = function() return true end,
	CurrentCharacterFilters = function(o) return not o.otherClass end,
	NestObject = function(p, o, _, index)
		p.g = p.g or {}
		table.insert(p.g, index or (#p.g + 1), o)
	end,
}
assert(loadfile(root .. "/lib/Table.lua"))("ATT", app)
app.NestObjects = function(p, g) for i=1,#g do app.NestObject(p, g[i]) end end
local env = setmetatable({
	app = app,
	L = { UPON_COMPLETION = "Upon Completion" },
	wipe = function(t) for k in pairs(t) do t[k] = nil end end,
	tremove = table.remove,
	WrapNestedQuest = function(o) return o end,
	GetRelativeValue = function() return {} end,
	SearchForField = function(field, id) return cache[field] and cache[field][id] or {} end,
	Search = function(field, id, _, multiple)
		local results = cache[field] and cache[field][id] or {}
		return multiple and results or not multiple and results[1] or nil
	end,
}, { __index = _G })
env.createQuest = Q
local Build = setfenv(assert(loadstring(chunk)), env)()

-- Every row of the chain of a quest in the order they are listed, e.g. "q1 i10 q2 > q3" ('>' is "Upon Completion")
local function Rows(g, rows)
	for _,o in ipairs(g or {}) do
		if o.questID then rows[#rows + 1] = "q" .. o.questID
		elseif o.itemID then rows[#rows + 1] = "i" .. o.itemID
		elseif o.text == "Upon Completion" then rows[#rows + 1] = ">" end
		Rows(o.g, rows)
	end
	return rows
end
local function Chain(name, database, questID)
	layout, reports, cache = name, 0, {}
	for _,o in ipairs(database()) do Add(o) end
	local group = Clone(cache.questID[questID][1], true)
	Build(group)
	check(reports == 0, "nothing is reported")
	return table.concat(Rows(group.g and group.g[1].g, {}), " "), group
end
local function Expect(name, database, questID, expected, message)
	-- both ways the source quests and starter items can be stored
	for _,form in ipairs({ "lists", "single IDs" }) do
		single = form == "single IDs"
		local actual = Chain(name, database, questID)
		check(actual == expected, message .. " (" .. form .. "): expected '" .. expected .. "', got '" .. actual .. "'")
	end
end

-- Quest 1 rewards Item 10, which starts quest 2, which quest 3 requires
local function Reward()
	return { Q(1, { g = { I(10) } }), Q(2, { qss = { 10 } }), Q(3, { sourceQuests = { 2 } }) }
end
Expect("flat", Reward, 3, "q1 i10 q2 i10", "the chain continues through the Item which starts a quest")
Expect("flat", Reward, 2, "q1 i10 > q3", "the quest itself can be the one started by an Item")
Expect("flat", Reward, 1, "> q2 i10 q3", "a quest leads to those started by its rewards")
Expect("nested", Reward, 3, "q2 i10 q1", "the Nested layout continues as well")
Expect("upon", Reward, 3, "q1 i10 q2 i10 q3", "the Upon Completion layout continues as well")
do
	local _, group = Chain("flat", Reward, 2)
	check(group.sourceQuests == nil, "the quests of its Item don't become requirements of the quest")
	check(cache.questID[2][1].sourceQuests == nil, "the database isn't changed")
end

-- Item 10 drops from something that is only there after quest 1
Expect("flat", function()
	return { Q(1), N(5, { sourceQuests = { 1 }, g = { I(10) } }), Q(2, { qss = { 10 } }), Q(3, { sourceQuests = { 2 } }) }
end, 3, "q1 q2 i10", "the closest requirement of the Item's Source counts")
Expect("flat", function()
	return { Q(1), N(5, { sourceQuests = { 1 }, g = { I(10) } }), Q(2, { qss = { 10 } }) }
end, 1, "> q2 i10", "and leads to the quest it starts")

-- Items which can be obtained without the quest don't continue the chain
local function OtherSource()
	return { Q(1, { g = { I(10) } }), N(5, { g = { I(10) } }), Q(2, { qss = { 10 } }), Q(3, { sourceQuests = { 2 } }) }
end
Expect("flat", OtherSource, 3, "q2 i10", "an Item with a Source that needs no quest only shows the Item")
Expect("flat", OtherSource, 1, "", "nor does its quest follow the one which rewards it")
Expect("flat", function()
	return { Q(1, { g = { I(10, { b = 2 }) } }), Q(2, { qss = { 10 } }), Q(3, { sourceQuests = { 2 } }) }
end, 3, "q2 i10", "neither does an Item which can be traded")

-- Lost Mail: the last quest of the chain gives the Item which starts the first one
local function Loop()
	return { Q(1, { qss = { 10 } }), Q(2, { sourceQuests = { 1 } }), Q(3, { sourceQuests = { 2 }, g = { I(10) } }) }
end
Expect("flat", Loop, 3, "q1 i10 q2", "a chain which loops through its Item ends")
Expect("nested", Loop, 3, "q2 q1 i10", "a chain which loops through its Item ends when nested")
Expect("upon", Loop, 3, "q1 i10 q2 q3", "a chain which loops through its Item ends in the Upon Completion layout")

-- Item in the providers, unknown to the database, and an Item which provides an objective
Expect("flat", function()
	return { Q(2, { providers = { { "i", 10 }, { "n", 7 } } }), Q(3, { sourceQuests = { 2 } }) }
end, 3, "q2 i10", "an Item without a Source is still shown")
Expect("flat", function()
	return { Q(1, { g = { I(10) } }), Q(2, { g = { { key = "objectiveID", objectiveID = 1, providers = { { "i", 10 } } } } }) }
end, 1, "", "an Item for an objective starts nothing")

print(("quest-chain-starters: %d assertions passed"):format(total))
