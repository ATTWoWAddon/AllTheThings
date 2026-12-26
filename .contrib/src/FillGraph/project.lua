-- Read visible category constructors into an occurrence graph. No Parser,
-- SavedVariables, UI callbacks or database exports run in this process.
assert(_VERSION == "Lua 5.1", "requires Lua 5.1")
local database = assert(arg[1])
local function read(path)
	local f = assert(io.open(path, "rb"))
	local text = f:read("*a")
	f:close()
	return (text:gsub("^\239\187\191", ""):gsub("\r\n", "\n"))
end

-- Generated handlers run with a small set of construction-time services.
-- Unknown factories retain their fields but create no state in this view.
local function noop() end
-- Constructors accept a bare array of children as shorthand for g.
local function fields(_, a, b)
	local t = type(b) == "table" and b or type(a) == "table" and a or {}
	if t[1] then
		return { g = t }
	end
	return t
end
local function region(t) return t end
local app = {
	asset = noop,
	EmptyFunction = noop,
	OnInitDB = { RegionExclusiveCN = region, RegionExclusiveEU = region },
	OnUpdateDB = {},
	OnClickDB = {},
	OnTooltipDB = {},
	Modules = { FactionData = {}, Color = {} },
	L = { HEADER_NAMES = {} },
	FactionID = arg[2] == "Horde" and 2 or 1,
	RaceIndex = 1,
	ClassIndex = 1,
	Level = 90,
	WOWAPI = { GetItemCount = function() return 0 end },
	IsQuestFlaggedCompleted = noop,
	Settings = { Get = noop },
	CurrentCharacter = { Achievements = {} },
	ResolveQuestData = region,
	indexOf = noop,
}
-- These OnInit helpers only add display behavior. Unknown helpers still fail.
setmetatable(app.OnInitDB, {
	__index = function(_, k)
		if k:match("^GenerateCompareOtherKey_") or k:match("^ShouldExcludeFromTooltipForBuffs_") then
			return region
		end
	end,
})
assert(loadfile("lib/Table.lua"))("AllTheThings", app)
local base = read("src/base.lua")
local resolve = assert(base:match("(app.ResolveQuestData = function.-\nend)\n"))
assert(loadstring("local app,HORDE_FACTION_ID,tinsert=...\n" .. resolve, "@src/base.lua"))(app, 2, table.insert)
-- Without transmog ATT returns an Item with a source field.
local transmog = database == "Standard" or database == "Cata" or database == "Mists"
local kinds = {
	CreateItem = "itemID",
	CreateCurrencyClass = "currencyID",
	CreateQuest = "questID",
	CreateItemSource = transmog and "sourceID" or "itemID",
	CreateObject = "objectID",
}
local indexed = { itemIDAsCost = {}, currencyIDAsCost = {}, spellIDAsCost = {}, objectID = {} }
local sources, rows = {}, {}
local file, built
local serial = 0
local function factory(name)
	local key = kinds[name]
	if not key then
		return fields
	end
	return function(id, first, second)
		local data = fields(nil, first, second)
		if name == "CreateItemSource" then
			data.sourceID = id
			data.itemID = assert(tonumber(first), "missing source item ID")
			sources[id] = sources[id] or data
			if not transmog then
				id = data.itemID
			end
		end
		assert(not data.__serial, "constructor reused an occurrence")
		data.__type = name
		serial = serial + 1
		data[key] = id
		data.__serial, data.__key = serial, key
		data.__file = file
		data.__line = debug.getinfo(2, "l").currentline
		rows[#rows + 1] = data
		return data
	end
end
setmetatable(app, {
	__index = function(t, k)
		if k:match("^Create") then
			local fn = factory(k)
			t[k] = fn
			return fn
		end
	end,
})
app.AddEventHandler = function(event, fn)
	assert(event == "OnBuildDataCache", event)
	fn({})
	built = true
end

-- Use ATT's own reverse indexing rules. An NPC provider, for example,
-- does not create an item purchase. Both qs and qss index starter items.
local converters = {}
local field
local function cache(o, k, id)
	if indexed[k] then
		local list = indexed[k][id] or {}
		indexed[k][id] = list
		list[#list + 1] = { o.__serial, field }
	end
end
local code = read("src/Cache.lua")
local first = assert(code:find("local function cacheCreatureID(group, creatureID)", 1, true))
local last = assert(code:find("-- Attunements (requirements", first, true))
assert(loadstring("local app,fieldConverters,CacheField=...\n" .. code:sub(first, last - 1), "@src/Cache.lua"))(
	app,
	converters,
	cache
)

-- Resolve modified IDs, base-item fallbacks and spell costs in the same
-- order as Item.lua, after indexing purchases in every category.
local item = read("src/Classes/Item.lua")
local function lookup(name, id) return indexed[name][id] end
local function itemFunction(name)
	local body = assert(item:match("(local function " .. name .. "%b().-\nend)\n"))
	return assert(
		loadstring(
			"local app,GetRawField,GetGroupItemIDWithModID=...\n" .. body .. "\nreturn " .. name,
			"@src/Classes/Item.lua"
		)
	)(app, lookup, app.GetGroupItemIDWithModID)
end
app.GetGroupItemIDWithModID = itemFunction("GetGroupItemIDWithModID")
local findCost = itemFunction("FindCostCollectibles")
app.SearchForObject = function(key, id)
	assert(key == "sourceID")
	return sources[id]
end
local function purchases(o)
	local matches
	if o.itemID and (o.__key == "itemID" or o.__key == "sourceID") then
		matches = findCost(o)
	elseif o.__key == "currencyID" then
		matches = indexed.currencyIDAsCost[o.currencyID]
	elseif o.__key == "objectID" then
		matches = indexed.objectID[o.objectID]
	end
	for _, link in ipairs(matches or {}) do
		io.write("R\t", o.__serial, "\t", link[1], "\t", o.__key == "objectID" and "providers.object" or link[2], "\n")
	end
end

-- Only a single select/gather can be followed directly. Later commands
-- (pop, exclude, subroutines, etc.) can change the result completely.
local function symbolic(o)
	local sym = o.sym
	if not sym then
		return
	end
	local cmd = sym[1]
	if
		#sym == 1
		and cmd
		and (cmd[1] == "select" or cmd[1] == "gather")
		and (cmd[2] == "itemID" or cmd[2] == "currencyID" or cmd[2] == "questID" or cmd[2] == "sourceID" or cmd[2] == "objectID")
		and #cmd >= 3
	then
		for i = 3, #cmd do
			io.write("S\t", o.__serial, "\t", cmd[2], ":", cmd[i], "\t", cmd[1], "\n")
		end
	else
		local commands = {}
		for i, step in ipairs(sym) do
			commands[i] = tostring(step[1])
		end
		io.write("U\t", o.__serial, "\t", table.concat(commands, " + "), "\n")
	end
end

-- A direct child belongs to this occurrence only. Joining by ID here would
-- invent paths between unrelated copies, including alternate reward lists.
local function emit(o)
	local key = o.__key
	io.write(
		"N\t",
		o.__serial,
		"\t",
		key,
		":",
		o[key],
		"\t",
		o.__file,
		":",
		o.__line,
		"\t",
		o.skipFull and "1" or "0",
		"\t",
		o.nomerge and "1" or "0",
		"\t",
		tostring(o.skipFill or "-"),
		"\t",
		o.modID or 0,
		"\t",
		o.bonusID or 0,
		"\t",
		o.extraID or 0,
		"\t",
		o.rank or 0,
		"\t",
		key == "sourceID" and o.itemID or 0,
		"\n"
	)
	purchases(o)
	for _, child in ipairs(o.g or {}) do
		if child.__serial then
			io.write("G\t", o.__serial, "\t", child.__serial, "\n")
		end
	end
	symbolic(o)
end

-- Build reverse references only on a fresh popout. Following these as
-- ordinary list steps would turn a one-way select into a fictitious loop.
local function popouts()
	local h = dofile(".contrib/src/FillGraph/harness.lua")
	local indexReference, build = h.references()
	local make = {
		itemID = h.item,
		questID = h.quest,
		currencyID = h.currency,
		sourceID = h.src,
		objectID = h.app.CreateClass("Object", "objectID", {}),
	}
	h.app.ThingKeys.objectID, h.app.ThingKeys.sourceID = true, true
	h.app.MODE_DEBUG_OR_ACCOUNT = true
	local function copy(o)
		return make[o.__key](
			o[o.__key],
			{
				itemID = o.itemID,
				sym = o.sym,
				symselector = o.symselector,
				skipFull = o.skipFull,
				occurrence = o.__serial,
			}
		)
	end
	for _, o in ipairs(rows) do
		if o.sym then
			indexReference(copy(o), o.sym)
		end
	end
	local function selected(key, id)
		local refs, gather = h.cache[key .. "Ref"], h.cache[key .. "GatherRef"]
		return (refs and refs[id]) or (gather and gather[id])
	end
	for _, o in ipairs(rows) do
		if
			selected(o.__key, o[o.__key])
			or (o.itemID and selected("itemID", o.itemID))
			or (o.symselector and selected("symselector", o.symselector))
		then
			local root = copy(o)
			build(root)
			local header = assert(root.g and root.g[1], "missing reference header")
			for _, ref in ipairs(header.g) do
				assert(not ref.g and not ref.sym and ref.parent == header, "reference retained children")
				h.emit("P", o.__serial, assert(ref.occurrence), header.skipFull and 1 or 0, ref.skipFull and 1 or 0)
			end
		end
	end
end

local env = {
	tinsert = table.insert,
	Enum = { FlightPathFaction = { Horde = 2 } },
	GetCVar = function() return "US" end,
	C_Seasons = { GetActiveSeason = function() return database == "VanillaSOD" and 2 or 0 end },
	tonumber = tonumber,
	tostring = tostring,
	type = type,
	string = string,
	math = math,
	table = table,
	ipairs = ipairs,
	pairs = pairs,
	select = select,
	unpack = unpack,
	setmetatable = setmetatable,
}
for i = 4, #arg do
	file, built = arg[i], false
	local fn = assert(loadstring(read(file), "@" .. file))
	setfenv(fn, env)("AllTheThings", app)
	assert(built, "missing OnBuildDataCache in " .. file)
end
for _, o in ipairs(rows) do
	if o.itemID then
		o.modItemID = app.GetGroupItemIDWithModID(o)
	end
	for _, k in ipairs({ "cost", "qs", "qss", "providers" }) do
		field = k
		if o[k] then
			converters[k](o, o[k])
		end
	end
end
for _, o in ipairs(rows) do
	emit(o)
end
if arg[3] == "sym" then
	popouts()
end
