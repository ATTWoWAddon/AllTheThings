-- Independent offline probes of ATT's hand-maintained skipFull boundaries.
-- Lua 5.1. Read trusted checkout only. No edits to addon files or DB.
assert(_VERSION == "Lua 5.1", "requires Lua 5.1")
-- All paths are relative to the trusted checkout. Stub game services, but use
-- the checkout's classes, hashes, cloning, nesting, Fill, COST and SYMLINK.
local root = "."
-- Projection installs data-backed search and nested Fill before Symlink.lua
-- captures its locals. Guard probes and isolated replays keep their stubs.
local projection = ...
local function noop() end
local function yes() return true end
local function no() return false end
local function emit(...)
	local values = {}
	for i = 1, select("#", ...) do
		local value = select(i, ...)
		values[i] = tostring(value):gsub("[\t\r\n]", " ")
	end
	io.write(table.concat(values, "\t"), "\n")
end
local function flag(o) return not not o.skipFull end
local hooks, cache = {}, {}
local app = {
	TryColorizeName = function(_, name) return name end,
	Modules = {
		Filter = {
			Filters = { RecursiveCharacterRequirementsFilter = yes, RecursiveGroupRequirementsFilter = yes },
			Get = { ItemUnbound = no },
			Set = {},
		},
	},
	ReagentsDB = {},
	ForceFillDB = {},
	WOWAPI = {},
	Settings = { CreateInformationType = noop },
	L = setmetatable({}, { __index = function(_, k) return k end }),
	IsQuestAvailable = yes,
	EmptyFunction = noop,
	EmptyTable = {},
	CallbackHandlers = {},
	ReturnTrue = yes,
	AlwaysShowUpdate = yes,
	GameBuildVersion = 120107,
	UI = { OnClick = {} },
	AddEventHandler = function(event, fn)
		hooks[event] = hooks[event] or {}
		table.insert(hooks[event], fn)
	end,
	HandleEvent = function(event, ...)
		for _, fn in ipairs(hooks[event] or {}) do
			fn(...)
		end
	end,
	SearchForObject = function(k, id, _, all)
		local match = cache[k] and cache[k][id]
		if all then
			return match and { match } or {}
		end
		return match
	end,
	SearchForField = function(k, id) return cache[k] and cache[k][id] or {} end,
	GetRawField = function(k, id) return cache[k] and cache[k][id] end,
	HeaderData = {},
	HeaderConstants = {},
	ThingKeys = { itemID = true, questID = true, currencyID = true },
	Colors = {},
	report = noop,
	CreateRunner = function() return { SetPerFrameDefault = noop, DefaultOnStart = noop, DefaultOnReset = noop } end,
	asset = noop,
}
local env = setmetatable({
	app = app,
	L = app.L,
	tinsert = table.insert,
	tremove = table.remove,
	wipe = function(t)
		for k in pairs(t) do
			t[k] = nil
		end
		return t
	end,
}, { __index = _G })
local function source(file)
	local f = assert(io.open(root .. "/" .. file, "r"))
	local s = f:read("*a"):gsub("\r\n", "\n")
	f:close()
	return s
end
local function chunk(file, code) return setfenv(assert(loadstring(code or source(file), "@" .. file)), env) end
local function module(file) chunk(file)("AllTheThings", app) end
-- Some constructors are file-local. A missing anchor fails the probe so
-- a refactor cannot accidentally turn an untested boundary into a pass.
local function extract(file, name)
	local s = source(file)
	local pat = "\n(local function " .. name .. "%([^\n]*\n.-\nend);?%s*\n"
	local body = assert(s:match(pat), "missing " .. name)
	return chunk(file, body .. "\nreturn " .. name)()
end
local function fragment(file, first, last)
	local s = source(file)
	local start = assert(s:find(first, 1, true), first)
	local stop = assert(s:find(last, start + #first, true), last)
	return s:sub(start, stop - 1)
end

module("lib/Table.lua")
for _, name in ipairs({
	"CloneDictionary",
	"GetRelativeValue",
	"GetRelativeRawWithField",
	"AssignChildren",
	"GetAllNestedGroupsByFunc",
	"CloneArray",
}) do
	app[name] = extract("src/base.lua", name)
	env[name] = app[name]
end
module("src/Classes/base.lua")
module("src/DataHandling.lua")
app.DirectGroupUpdate = noop
module("src/Modules/Fill.lua")
module("src/Modules/Costs.lua")
module("src/Modules/Reagent.lua")
-- A one-member set exercises the return to a source in a different state.
-- Its IDs are test inputs, independent of any particular retail Wago export.
local setid, sourceID = 910, 6880
env.C_TransmogCollection = { GetSourceInfo = noop }
env.C_TransmogSets = {
	GetSetInfo = noop,
	GetAllSets = function() return { { setID = setid } } end,
	GetVariantSets = noop,
	GetAllSourceIDs = function(id)
		assert(id == setid)
		return { sourceID }
	end,
}
module("src/Classes/Gear Sets.lua")
app.GetGroupItemIDWithModID = extract("src/Classes/Item.lua", "GetGroupItemIDWithModID")
env.math_floor = math.floor
app.GetItemIDAndModID = extract("src/Classes/Item.lua", "GetItemIDAndModID")
app.Modules.Color = { Colorize = function(t) return t end }
if projection then
	-- ClassPriorityLookup captures this constructor during OnLoad. The
	-- island salvage subroutine pushes a plain { f = ... } filter.
	app.CreateFilter = app.CreateClass("Filter", "filterID", {})
	local fill = app.FillGroups
	app.FillGroups = function(group) return projection.fill(fill, group) end
	app.SearchForObject = function(...) return projection.search(...) end
	app.WOWAPI.GetItemInfoInstant = function(...) return projection.inventory(...) end
end
module("src/Modules/Symlink.lua")
app.HandleEvent("OnLoad")
local item = app.CreateClass("Item", "itemID", { modItemID = app.GetGroupItemIDWithModID })
local quest = app.CreateClass("Quest", "questID", {})
-- Quests.lua overrides the base hash for objectives. Load that exact
-- function without initializing QuestLog APIs. A detached row may supply
-- its own questID. Otherwise use ATT's source-parent precedence and leave
-- unknown owners unset instead of allocating a synthetic quest ID.
local questFile = "src/Classes/Quests.lua"
local objectiveFields =
	fragment(questFile, 'app.CreateQuestObjective = app.CreateClass("Objective"', "RefreshCollectionOnly = true")
local objectiveHash = assert(objectiveFields:match("\n\thash = (function%b().-\n\tend),"), "missing objective hash")
local objective = app.CreateClass("Objective", "objectiveID", {
	hash = chunk(questFile, "return " .. objectiveHash)(),
	questID = function(t)
		local parent = t.sourceParent or t.parent
		return parent and parent.questID
	end,
})
local currency = app.CreateClass("Currency", "currencyID", {})
local src = app.CreateClass("ItemWithAppearance", "sourceID", {})
app.CreateItem, app.CreateCurrencyClass = item, currency
app.CreateNPC = app.CreateClass("NPC", "npcID", {})
app.CreateAchievement = app.CreateClass("Achievement", "achievementID", {})
app.CreateCustomHeader = app.CreateClass("CustomHeader", "headerID", {})
app.CurrentCharacterFilters = yes
app.CreateCostItem = function(base) return app.CloneObject(base, true) end
app.CreateCostCurrency = app.CreateCostItem
-- Each generated query or replay must start cold, including copies whose
-- merge hash is also used by an unrelated occurrence in another category.
local function upvalue(fn, field)
	for i = 1, math.huge do
		local name, value = debug.getupvalue(fn, i)
		assert(name, "review symlink cache isolation: " .. field)
		if name == field then
			return value, i
		end
	end
end
local resolveCache = upvalue(app.ResolveSymbolicLink, "ResolveCache")
local commands = upvalue(app.ResolveSymbolicLink, "ResolveFunctions")
local _, selectMod = upvalue(commands.select, "SelectMod")
local function resetResolution()
	env.wipe(resolveCache)
	-- Unlike the other per-query flags, an unfinished usemodID can carry
	-- over if resolution failed before the select handler consumed it.
	debug.setupvalue(commands.select, selectMod, nil)
end

-- Reuse real class semantics for hashes and clones without live class APIs.
-- A key has one factory in a process, so its copies keep the same metatable.
local make = setmetatable({
	itemID = item,
	currencyID = currency,
	questID = quest,
	objectiveID = objective,
	sourceID = src,
	filterID = app.CreateFilter,
	npcID = app.CreateNPC,
	achievementID = app.CreateAchievement,
	headerID = app.CreateCustomHeader,
}, {
	__index = function(t, key)
		local fn = app.CreateClass("Offline" .. key, key, {})
		t[key] = fn
		return fn
	end,
})
local FILL = app.FillGroups
-- The FIFO runner drives ATT's actual layered queue. Limits and subprocess
-- timeouts make runaway regressions inconclusive, never a successful replay.
local function visit(start, scheduled, filler, limit)
	local jobs, seen, n, done = {}, {}, 0, nil
	local runner = {
		SetFrameBudget = noop,
		SetPerFrame = noop,
		OnEnd = function(fn) done = fn end,
		Run = function(fn, ...) jobs[#jobs + 1] = { fn, ... } end,
	}
	local window = rawget(start, "window")
	if scheduled then
		start.window = { Suffix = "MiniList", data = start, GetRunner = function() return runner end }
	end
	FILL(start, {
		Fillers = {
			function(t, fd)
				seen[t] = (seen[t] or 0) + 1
				n = n + 1
				if filler then
					return filler(t, fd)
				end
			end,
		},
	})
	local index = 1
	while jobs[index] do
		assert(index <= (limit or 128), "job limit")
		local job = jobs[index]
		job[1](unpack(job, 2))
		index = index + 1
	end
	if done then
		done()
	end
	start.window = window
	return seen, n
end
-- Use the cache's actual reverse selector rules and registered popout
-- callback. An available-from reference is a detached, stripped copy.
local function references()
	local converters = {}
	local code = assert(source("src/Cache.lua"):match("(fieldConverters%.sym = function.-\nend)\n"))
	chunk("src/Cache.lua", "local fieldConverters,CacheField=...\n" .. code)(converters, function(row, k, id)
		cache[k] = cache[k] or {}
		local list = cache[k][id] or {}
		cache[k][id] = list
		list[#list + 1] = row
	end)
	for _, fn in ipairs(hooks.OnNewPopoutGroup) do
		if debug.getinfo(fn, "S").source == "@src/Modules/Symlink.lua" then
			return converters.sym, fn
		end
	end
	error("missing reference builder")
end
return {
	make = make,
	resetResolution = resetResolution,
	references = references,
	app = app,
	env = env,
	cache = cache,
	hooks = hooks,
	visit = visit,
	emit = emit,
	flag = flag,
	noop = noop,
	no = no,
	source = source,
	chunk = chunk,
	fragment = fragment,
	extract = extract,
	module = module,
	item = item,
	quest = quest,
	currency = currency,
	src = src,
	setid = setid,
	sourceID = sourceID,
}
