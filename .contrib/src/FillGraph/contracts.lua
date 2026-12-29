-- Exercise the actual headers, detached copies and asynchronous reward phases.
-- The checker compares their flags and visits to independent stop/open rules.
local runtime = dofile(".contrib/src/FillGraph/harness.lua")
local app, env, cache, hooks, visit, emit =
	runtime.app, runtime.env, runtime.cache, runtime.hooks, runtime.visit, runtime.emit
local flag, noop, no, source, chunk, fragment =
	runtime.flag, runtime.noop, runtime.no, runtime.source, runtime.chunk, runtime.fragment
local extract, module, item, quest = runtime.extract, runtime.module, runtime.item, runtime.quest
local src, setid, sourceID = runtime.src, runtime.setid, runtime.sourceID
local FILL = app.FillGroups
-- Measure both ordinary descent and a new Fill started at a descendant.
-- A positive control makes sure the parent and the test child are live.
local function boundary(name, parent, header)
	assert(header and header ~= parent, "missing boundary: " .. name)
	-- A unique inert child exposes descent even for otherwise empty headers.
	local child = item(999901)
	header.g = header.g or {}
	table.insert(header.g, child)
	app.AssignChildren(parent)
	assert(child.parent == header and header.parent == parent, "wrong structure " .. name)
	for _, scheduled in ipairs({ false, true }) do
		local seen = visit(parent, scheduled)
		local _, entered = visit(child, scheduled)
		local saved = rawget(header, "skipFull")
		header.skipFull = nil -- negative control on this test object only
		local positive = visit(parent, scheduled)
		local _, enteredOpen = visit(child, scheduled)
		header.skipFull = saved
		assert(positive[header] and positive[child] and enteredOpen == 1, "control failed for " .. name)
		emit(
			"boundary",
			name,
			scheduled and "fifo" or "direct",
			flag(header),
			not not seen[parent],
			not not seen[header],
			not not seen[child],
			entered,
			flag(parent),
			flag(child),
			not not app.GetRelativeRawWithField(child, "skipFull")
		)
	end
	table.remove(header.g)
end
local popups = assert(hooks.OnNewPopoutGroup)

-- Resolve public handlers by file and function name, not their skipFull writes.
local function builder(filename, fnName)
	for _, fn in ipairs(popups) do
		local inf = debug.getinfo(fn, "S")
		if inf.source == "@" .. filename then
			local s = source(filename)
			local curr = 0
			for line in s:gmatch("([^\n]*)\n") do
				curr = curr + 1
				if curr == inf.linedefined and line:find("function " .. fnName .. "(", 1, true) then
					return fn
				end
			end
		end
	end
	error("handler not found: " .. fnName)
end
local costs = "src/Modules/Costs.lua"
local quests = "src/Classes/Quests.lua"
local function built(name, fn, parent)
	fn(parent)
	assert(parent.g and #parent.g == 1, name .. " expected one group")
	boundary(name, parent, parent.g[1])
end
-- Each builder should protect its header and leave its caller open.
local function runHeaders()
	built("Cost", builder(costs, "BuildCost"), item(120, { cost = { { "i", 7, 1 }, { "c", 12, 3 } } }))
	built("Provider", builder(costs, "BuildCost"), quest(130, { providers = { { "i", 8 } } }))
	built("QuestStarter", builder(costs, "BuildCost"), quest(140, { qss = { 9 } }))
	built("TotalCost", builder(costs, "BuildTotalCost"), item(150))
	built("Reagents", builder("src/Modules/Reagent.lua", "BuildReagents"), item(160))
	built("QuestItems", extract(quests, "AddQuestItems"), quest(170, { qis = { 7 } }))
	built("QuestMobs", extract(quests, "AddQuestMobs"), quest(180, { crs = { 91 } }))
	built("Objectives", extract(quests, "GroupQuestObjectives"), quest(190, { g = { item(10, { objectiveID = 2 }) } }))
	env.QuickAchievementCache = {}
	built(
		"RequiredAchievements",
		extract("src/Classes/Achievement.lua", "BuildSourceAchievements"),
		app.CreateAchievement(24, { sourceAchievements = { 23 } })
	)
end
-- A source can occur under its own set without reopening the set popout.
local function gear()
	local record = src(sourceID, { itemID = 16795 })
	local r = app.CloneObject(record, true)
	cache.sourceID = { [sourceID] = record }
	builder("src/Classes/Gear Sets.lua", "BuildGearSetInformationForGroup")(r)
	local h = assert(r.g[1])
	assert(record.sourceID == sourceID and record.itemID == 16795 and h.setID == setid and #h.g == 1)
	local leaf = h.g[1]
	assert(leaf.sourceID == r.sourceID and leaf ~= r)
	app.AssignChildren(r)
	emit("gear", r.sourceID, h.setID, leaf.sourceID, flag(r), flag(h), flag(leaf))
	boundary("GearSet", r, h)
	app.HeaderConstants = { SHARED_APPEARANCES = 1, UNIQUE_APPEARANCE = 2 }
	env.C_TransmogCollection_GetSourceInfo = function() return { visualID = 42 } end
	local appearance = extract("src/Classes/Transmog.lua", "BuildSourceInformationForPopout")
	for _, shared in ipairs({ true, false }) do
		cache.sourceID[9080] = src(9080, { itemID = 77778 })
		env.C_TransmogCollection_GetAllAppearanceSources = function()
			return shared and { sourceID, 9080 } or { sourceID }
		end
		built(shared and "SharedAppearance" or "UniqueAppearance", appearance, app.CloneObject(record, true))
	end
end
runHeaders()
gear()

-- Execute the real view constructors with bounded search results and UI stubs.
local function extraHeaders()
	local function eventBody(file)
		local fileText = source(file)
		local pattern = 'app%.AddEventHandler%("OnNewPopoutGroup", (function%(group%).-\n\t?end)%)'
		local body = assert(fileText:match(pattern), "new popout callback missing " .. file)
		return chunk(file, "return " .. body)()
	end
	-- An actual reverse symbolic reference must lose its own contents.
	local indexReference, references = runtime.references()
	for index, case in ipairs({ { "select", "itemID" }, { "gather", "itemID" }, { "select", "symselector" } }) do
		local id = 90 + index
		local ref = item(100 + index, { sym = { { case[1], case[2], id } }, g = { item(id) } })
		indexReference(ref, ref.sym)
		local target = item(id)
		if case[2] == "symselector" then
			target.sourceParent = { symselector = id }
		end
		built("Reference." .. case[1] .. "." .. case[2], references, target)
		local clone = target.g[1].g[1]
		assert(clone ~= ref and clone.itemID == ref.itemID and not clone.sym and not clone.g)
	end
	-- Exercise the separate Sources header in AllTheThings.lua, with one
	-- direct source to avoid unrelated map and profession lookups.
	env.SpecificSources = {}
	env.GetThingSources = function() return { quest(100) }, true end
	env.PriorityNestObjects, env.NestObject, env.CreateObject =
		app.PriorityNestObjects, app.NestObject, app.__CreateObject
	built("Sources", extract("AllTheThings.lua", "BuildSourceParent"), item(98))
	built(
		"RelatedThings",
		eventBody("src/Classes/Achievement Data.lua"),
		item(91, { GetRelatedThings = function(_, out) out[1] = item(52) end })
	)
	env.Search = noop
	env.MAX_FOLLOWUP_QUESTS = 50
	env.SearchForField = function(key, id)
		if key == "sourceQuestID" and id == 20 then
			return { quest(21) }
		end
		return {}
	end
	env.WrapNestedQuest = function(o) return o end
	env.GetStarterItemIDs = extract(quests, "GetStarterItemIDs")
	env.GetChainSourceQuests = extract(quests, "GetChainSourceQuests")
	env.ForEachFollowupQuest = function(id, action)
		if id == 20 then
			action(quest(21))
		end
	end
	env.NestStarterItems = extract(quests, "NestStarterItems")
	env.SortByChainStep = extract(quests, "SortByChainStep")
	env.NestSourceQuestsFlat = extract(quests, "NestSourceQuestsFlat")
	-- Supply one known predecessor. This probe checks the header, not quest satisfiability.
	env.NestSourceQuests = function(t) app.NestObject(t, quest(19)) end
	env.NestSourceQuestsNested = env.NestSourceQuests
	local build = extract(quests, "BuildSourceQuestChain")
	for _, layout in ipairs({ "nested", "normal", "flat" }) do
		app.Settings.GetTooltipSetting = function() return layout end
		local p = quest(20, { window = {}, sourceQuest = layout ~= "flat" and 19 or nil })
		build(p)
		p.window = nil
		local h = assert(p.g[1])
		boundary("QuestChain." .. layout, p, h)
		if layout == "flat" then
			local leads = h.g[1]
			assert(leads.g[1].questID == 21)
			-- Test the inner boundary independently of the enclosing chain header.
			boundary("UponCompletion", item(111, { g = { leads } }), leads)
		end
	end
end
extraHeaders()

-- Verify both dynamic layouts and detached copies that lost their parents.
local function dynamicHeaders()
	local misc = "src/Classes/Miscellaneous.lua"
	env.NestObjects, env.NestObject, env.CreateObject = app.NestObjects, app.NestObject, app.__CreateObject
	env.DynamicDataCache, env.Runner = { CacheFields = noop }, { Run = noop }
	app.BuildSearchResponseRetailStyle = function() return { item(1211) } end
	local dbroot = item(1212)
	local key = app.CreateRawText("dynamic item group", { parent = dbroot })
	local row = item(1213, { parent = key })
	app.GetDatabaseRoot = function() return dbroot end
	app.GetRawFieldContainer = function() return { { row } } end
	app.ThingKeys = { itemID = true }
	app.CreateVisualHeaderWithGroups = function(o) return app.CreateRawText(o.text, { g = {} }) end
	local code = fragment(misc, "local RecursiveParentMapping =", "local Filler\n")
	local nested, simple = chunk(misc, code .. "\nreturn DynamicCategory_Nested, DynamicCategory_Simple")()
	for i, fn in ipairs({ nested, simple }) do
		local header = app.CreateRawText("Dynamic", { dynamic = "itemID" })
		fn(header, true)
		assert(#header.g > 0)
		boundary(i == 1 and "DynamicNested" or "DynamicSimple", item(1261, { g = { header } }), header)
		local layout = extract("src/Modules/DynamicCategories.lua", "UseOwnLayout")
		layout({ data = header })
		local _, n = visit(header, false)
		emit("phase", "DynamicLayout." .. i, "open", flag(header), n)
	end
	-- The clone must carry the source branch's effective setting.
	local file = "src/UI/Window Definitions.lua"
	local init = fragment(file, "OnInitForPopout = function(self, group)", "-- Dynamic Search Function Templates")
	local fn = chunk(file, "local OnInitForPopout\n" .. init .. "\nreturn OnInitForPopout")()
	local saved = app.HandleEvent
	app.HandleEvent = noop
	app.Sort, app.SortDefaults = noop, {}
	for _, closed in ipairs({ true, false }) do
		local parent = app.CreateRawText("header", { skipFull = closed or nil })
		local selected = item(339, { g = {}, parent = parent })
		local window = { SetData = function(self, value) self.data = value end }
		fn(window, selected)
		local t = window.data
		assert(t ~= selected, "expected a copy")
		t.parent = nil
		local _, count = visit(t, false)
		emit("phase", "PopoutCopy." .. tostring(closed), closed and "stop" or "open", flag(t), count)
	end
	app.HandleEvent = saved
end
dynamicHeaders()

-- Instantiate the three patch windows with one matching search result.
local function windows()
	local registry = {}
	app.Modules.Color = { Colorize = noop }
	env.RETRIEVING_DATA = "retrieving"
	app.IsRetail = true
	app.CreateWindow = function(_, k, v) registry[k] = v end
	app.CreateExpansion = app.CreateClass("Expansion", "expansionID", {})
	app.BuildSearchResponseRetailStyle = function(_, field, val, _, criteria)
		local o = item(302, { awp = 120105 })
		if val == 120100 and field == "awp" then
			assert(criteria.SearchValueCriteria[1](o, field, val))
		end
		return { o }
	end
	app.BuildTargettedSearchResponse = function(_, rows) return rows end
	for _, name in ipairs({ "New With Patch", "Future Unobtainables", "Added With Patch" }) do
		module("src/UI/Windows/" .. name .. ".lua")
		local def = assert(registry[name])
		local w = {
			SetData = function(self, data) self.data = data end,
			AssignChildren = function(self) app.AssignChildren(self.data) end,
			SearchAPI = { BuildDynamicCategorySummaryForSearchResults = function() return item(174) end },
		}
		if name == "Added With Patch" then
			def.OnLoad(w, { MinPatch = 120100, MaxPatch = 120200 })
		end
		def.OnInit(w, {})
		w.data.OnUpdate(w.data)
		if name == "Added With Patch" then
			local h
			for _, o in ipairs(w.data.g) do
				if o.key == "expansionID" then
					h = o
				end
			end
			boundary("AddedWithPatch", w.data, h)
		else
			boundary(name:gsub(" ", ""), item(371, { g = { w.data } }), w.data)
		end
	end
end
windows()

-- Preserve order. A test which inspected just the final field would miss a
-- missing lock while waiting or a never-cleared lock before reward insertion.
local function rewards()
	local ready, waiting, kind, id, show, phase, screen
	env.CreateFrame = function()
		return { SetOwner = noop, SetQuestLogItem = noop, Hide = noop, GetItem = function() return nil, "item:" .. id end }
	end
	env.HaveQuestRewardData = function() return ready end
	env.GetNumQuestLogRewards = function() return kind == "item" and 1 or 0 end
	env.GetQuestLogRewardInfo = function() return nil, nil, nil, nil, nil, id end
	env.GetQuestRewardCurrencies = function() return kind == "currency" and { { currencyID = id } } or {} end
	env.RequestLoadQuestByID = function(_, q) waiting = q end
	env.SearchForField = function() return {} end
	env.Search = noop
	-- Keep the real DGU_Fill callback while bypassing unrelated UI progress updates.
	env.KeepsParentsVisible = {}
	env.PausedUpdateCount, env.TopLevelUpdateGroup, env.DelayedCallback = 0, noop, noop
	app.GetRawRelativeField = no
	app.DirectGroupUpdate = extract("src/DataHandling.lua", "DirectGroupUpdate")
	app.ImportRawLink = function(t) t.itemID = id end
	app.SearchForLink = noop
	app.Settings.GetTooltipSetting = function() return show end
	app.EnsureObject = function(t)
		if t.itemID then
			setmetatable(t, getmetatable(item(t.itemID)))
		end
	end
	local text = fragment(quests, "local SuperSpammyWorldQuestDrops =", "app.TryPopulateQuestRewards =")
	local populate = chunk(quests, text .. "\nreturn TryPopulateQuestRewards")()
	app.FillGroups = function(t)
		phase = phase + 1
		local saved = t.window
		t.window = nil
		local _, n = visit(t, false)
		t.window = saved
		emit("phase", screen .. (phase == 1 and ".before" or ".after"), phase == 1 and "open" or "stop", flag(t), n)
	end
	for _, which in ipairs({ "item", "currency" }) do
		kind = which
		for _, option in ipairs({ "allowed", "off", "spam" }) do
			id = option == "spam" and (which == "item" and 151568 or 1220) or 7
			show = option ~= "off"
			for _, delayed in ipairs({ false, true }) do
				screen = "WorldQuest." .. which .. "." .. option .. (delayed and ".delayed" or ".ready")
				ready, waiting, phase = not delayed, nil, 0
				local q = quest(
					42,
					{
						window = { ToggleExtraFilters = noop },
						progress = 0,
						total = 0,
						costTotal = 0,
						upgradeTotal = 0,
						CanRetry = true,
						isWorldQuest = true,
					}
				)
				populate(q)
				if delayed then
					assert(waiting == q and phase == 0)
					local w = q.window
					q.window = nil
					local _, n = visit(q, false)
					emit("phase", screen .. ".waiting", "stop", flag(q), n)
					q.window = w
					ready = true
					populate(waiting)
				end
				local child = assert(q.g[1])
				assert(child.parent == q and phase == 2 and child[which .. "ID"] == id, screen)
				-- Test a reward's own guard even when a parent guard would hide it.
				local isolated = app.CloneObject(child, true)
				isolated.parent = nil
				local _, n = visit(isolated, false)
				emit("phase", screen .. ".reward", option == "allowed" and "open" or "stop", flag(isolated), n)
			end
		end
	end
	app.FillGroups = FILL
end
rewards()
