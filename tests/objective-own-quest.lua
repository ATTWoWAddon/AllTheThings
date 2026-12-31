-- Run from the repository root: lua5.1 tests/objective-own-quest.lua
-- Checks an Objective which is listed inside of another Quest than its own: the Warsong Saw Blades are an Objective of
-- Warsong Supplies (6571), and are listed inside of the Quest which gives them (6581). Its state (src/Classes/Quests.lua)
-- and what the COST Filler (src/Modules/Costs.lua) lists for its item have to follow its own Quest.
-- Runs the real code of both, with made up Quests, and made up versions of the search, the clones and the quest log.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local total = 0
local function check(value, message)
	assert(value, message)
	total = total + 1
end
-- Returns the text of a file between two markers (including the first one)
local function section(path, from, to)
	local file = assert(io.open(root .. path, "rb"))
	local text = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	local first = assert(text:find(from, 1, true), "not found in " .. path .. ": " .. from)
	local last = assert(text:find(to, first, true), "not found in " .. path .. ": " .. to)
	return text:sub(first, last - 1)
end

-- The quest log: whether the character is on a quest, and whether it's complete or its objectives are finished
local onQuest, complete, finished = {}, {}, {}
local quests = {}
local fields
local app = {
	CreateClass = function(_, _, class) fields = class end,
}
setfenv(assert(loadstring(section("/src/Classes/Quests.lua", "local function GetObjectiveQuest(t)",
	'app.AddEventHandler("OnLoad", function()\n\tapp.Settings.CreateInformationType("Objectives"'), "Quests")), setmetatable({
	app = app,
	Search = function(field, id, require)
		assert(field == "questID" and require == "key", "only Quests are searched, not their Objectives")
		return quests[id]
	end,
	C_QuestLog_IsOnQuest = function(questID) return onQuest[questID] end,
	C_QuestLog_IsComplete = function(questID) return complete[questID] end,
	C_QuestLog_GetQuestObjectives = function(questID)
		local objectives = {}
		for i=1,4 do objectives[i] = { finished = finished[questID .. "." .. i] or false } end
		return objectives
	end,
}, { __index = _G }))()

local objectiveMeta = { __index = function(t, key)
	local field = fields[key]
	if type(field) == "function" then return field(t) end
	return field
end }
local questMeta = { __index = function(t, key)
	if key == "hash" then return "q" .. rawget(t, "questID") end
	if key == "collectible" then return true end
end }
local function group(t, meta)
	for _,o in ipairs(t.g or {}) do o.parent = t end
	return setmetatable(t, meta)
end
local function quest(id, g)
	quests[id] = group({ questID = id, g = g }, questMeta)
	return quests[id]
end
local function objective(id, t)
	t = t or {}
	t.objectiveID = id
	return setmetatable(t, objectiveMeta)
end

local gun = objective(1, { cost = { { "i", 4369, 1 } } })
local blades = objective(1, { questID = 6571, providers = { { "i", 16742 } } })
local shipment = objective(2, { providers = { { "i", 16745 } } })
local pixel = quest(6581, { gun, blades })
local supplies = quest(6571, { pixel, shipment })

-- The Quest of an Objective
check(app.GetObjectiveQuest(blades) == supplies, "an Objective with another questID belongs to that Quest")
check(app.GetObjectiveQuest(gun) == pixel, "an Objective without a questID belongs to the Quest which contains it")
check(app.GetObjectiveQuest(shipment) == supplies, "also when it's next to a nested Quest")
local unknown = objective(1, { questID = 5 })
quest(6, { unknown })
check(app.GetObjectiveQuest(unknown) == quests[6], "a Quest which isn't listed falls back to the one which contains it")

-- Whether its item is needed
check(not blades.collectibleAsCost, "the blades aren't needed without the Quest")
onQuest[6571] = true
check(blades.collectibleAsCost, "the blades are needed on Warsong Supplies")
pixel.collected, pixel.saved = 1, 1
check(blades.collectibleAsCost, "and still are after Pixel's Quest is done")
check(not blades.collected and not blades.saved, "which doesn't finish the Objective")
check(not gun.collectibleAsCost, "the gun isn't needed anymore")
finished["6571.1"] = true
check(blades.collected == 1 and blades.saved == 1 and not blades.collectibleAsCost, "a finished Objective needs no blades")
finished["6571.1"] = nil
supplies.collected, supplies.saved = 1, 1
check(blades.collected == 1 and blades.saved == 1 and not blades.collectibleAsCost, "neither does a finished Quest")
supplies.collected, supplies.saved, pixel.collected, pixel.saved = nil, nil, nil, nil

-- What the COST Filler lists for an item
local filler
local function clone(t)
	local result = {}
	for k,v in pairs(t) do if k ~= "parent" then result[k] = v end end
	if t.g then
		result.g = {}
		for i,o in ipairs(t.g) do result.g[i] = clone(o) end
	end
	return group(result, getmetatable(t))
end
app.AddEventHandler = function(_, handler) handler() end
app.Modules = { Fill = { AddFiller = function(_, fill) filler = fill end } }
app.asset = function() end
app.L = {}
setfenv(assert(loadstring(section("/src/Modules/Costs.lua", "local function AddMovedObjectives(", "\tend,\n\t{\n\t\tSettingsIcon = app.asset(\"Currency\")")
	.. "\tend)\nend)", "Costs")), setmetatable({
	app = app,
	CreateObject = clone,
	ShouldFillPurchases = function() return true end,
	SkipPurchases = { LearnedTypes = {} },
}, { __index = _G }))()
local function fill(...)
	local item = { hash = "item", costCollectibles = { ... } }
	return filler(item, { Root = item })
end
local groups = fill(blades)
check(#groups == 1 and groups[1].questID == 6571, "the blades list Warsong Supplies")
check(#groups[1].g == 1 and groups[1].g[1].questID == 6571 and groups[1].g[1].objectiveID == 1, "with only their Objective")
check(groups[1].g[1].parent == groups[1], "which is inside of it")
check(#supplies.g == 2 and #pixel.g == 2 and blades.parent == pixel, "the listed Quests don't change")
groups = fill(gun)
check(#groups == 1 and groups[1].questID == 6581, "the gun lists Pixel's Quest")
groups = fill(shipment)
check(#groups == 1 and groups[1].questID == 6571 and #groups[1].g == 2, "the shipment lists its Quest as before")
groups = fill(blades, shipment)
check(#groups == 1 and #groups[1].g == 2, "a Quest with two Objectives for an item is listed once")
check(groups[1].g[1].objectiveID == 1 and groups[1].g[2].objectiveID == 2, "with both of them")

-- An Objective inside of an unrelated Quest, or of something which isn't a Quest, and a Quest without content
local treat = objective(1, { questID = 8311 })
quest(8355, { treat })
quest(8311)
groups = fill(treat)
check(#groups == 1 and groups[1].questID == 8311 and #groups[1].g == 1 and groups[1].g[1].objectiveID == 1, "another Quest")
check(quests[8311].g == nil, "the Quest itself still has no content")
local looted = objective(1, { questID = 8311 })
group({ objectID = 1, hash = "o1", g = { looted } })
check(fill(looted)[1].questID == 8311, "an Objective inside of an Object lists its Quest")

print(("objective-own-quest: %d checks passed"):format(total))
