-- Read visible category constructors into an occurrence graph. No Parser,
-- SavedVariables, UI callbacks or database exports run in this process.
assert(_VERSION == "Lua 5.1", "requires Lua 5.1")
local database = assert(arg[1])
local symbolic = arg[3] == "sym" or arg[3] == "sym-items"
local runtime = {}
local h = assert(loadfile(".contrib/src/FillGraph/harness.lua"))(runtime)
local function read(path)
	local f = assert(io.open(path, "rb"))
	local text = f:read("*a")
	f:close()
	return (text:gsub("^\239\187\191", ""):gsub("\r\n", "\n"))
end

-- Generated handlers run with a small set of construction-time services.
-- Keep the construction environment separate from the runtime class stubs.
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
-- Preserve the constructor's key. An explicit itemID is also searchable,
-- but does not turn a mount, recipe, pet or character unlock into an Item.
-- Containers have their own keys because pop/find need the real hierarchy.
local kinds = {
	CreateAchievement = "achievementID",
	CreateAchievementCriteria = "criteriaID",
	CreateArtifact = "artifactID",
	CreateAzeriteEssence = "azeriteessenceID",
	CreateCategory = "categoryID",
	CreateCharacterClass = "classID",
	CreateCharacterUnlockQuest = "questID",
	CreateCharacterUnlockSpell = "spellID",
	CreateConduit = "conduitID",
	CreateCurrencyClass = "currencyID",
	CreateCustomHeader = "headerID",
	CreateDecor = "decorID",
	CreateDifficulty = "difficultyID",
	CreateEncounter = "encounterID",
	CreateEnsemble = "itemID",
	CreateEnsembleSpell = "spellID",
	CreateExpansion = "expansionID",
	CreateExploration = "explorationID",
	CreateFaction = "factionID",
	CreateFilter = "filterID",
	CreateFirstCraft = "firstcraftID",
	CreateFlightPath = "flightpathID",
	CreateFollower = "followerID",
	CreateGarrisonBuilding = "garrisonbuildingID",
	CreateGarrisonMission = "missionID",
	CreateGarrisonTalent = "garrisonTalentID",
	CreateGearSet = "setID",
	CreateGuildAchievement = "achievementID",
	CreateGuildAchievementCriteria = "criteriaID",
	CreateHQT = "questID",
	CreateHQTBonusRep = "questID",
	CreateHeader = "autoHeaderID",
	CreateHeirloom = "itemID",
	CreateIllusion = "illusionID",
	CreateInstance = "instanceID",
	CreateItem = "itemID",
	CreateItemSource = transmog and "sourceID" or "itemID",
	CreateMap = "mapID",
	CreateMount = "mountID",
	CreateMountMod = "mountmodID",
	CreateNPC = "npcID",
	CreateObject = "objectID",
	CreatePVPRank = "pvprankID",
	CreateProfession = "professionID",
	CreateProfessionNode = "professionnodeID",
	CreateQuest = "questID",
	CreateQuestObjective = "objectiveID",
	CreateRace = "raceID",
	CreateRecipe = "recipeID",
	CreateRuneforgeLegendary = "runeforgepowerID",
	CreateSpecies = "speciesID",
	CreateSpell = "spellID",
	CreateTitle = "titleID",
	CreateToy = "toyID",
	CreateWarbandScene = "campsiteID",
}
local indexed = { itemIDAsCost = {}, currencyIDAsCost = {}, spellIDAsCost = {}, objectID = {} }
local sources, rows = {}, {}
local file, built
-- All supported Classic clients predate interface 60000. Use ATT's own
-- fallback without the Encounter Journal. It chooses an NPC or Object and
-- keeps encounterID searchable. Leave registration and line tracking here.
local classicEncounter
if database ~= "Standard" then
	local legacy = {
		CreateNPC = h.make.npcID,
		CreateObject = h.make.objectID,
		FirstID = app.FirstID,
		AddGenericFieldConverter = noop,
	}
	local function invalid(message) error("Unmodeled Classic encounter in " .. file .. ": " .. message) end
	setfenv(assert(loadfile("src/Classes/Encounter.lua")), { print = invalid })("AllTheThings", legacy)
	classicEncounter = assert(legacy.CreateEncounter)
end
local function factory(name)
	local key = kinds[name]
	-- Do not silently drop new constructors or treat them as empty leaves.
	if not key then
		return function() error("Unmodeled constructor " .. name .. " in " .. file) end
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
		-- ResolveQuestData sometimes hands a typed NPC to a header. ATT
		-- reuses that table, so update its slot instead of adding a second row.
		local serial = data.__serial or (#rows + 1)
		if name == "CreateToy" or name == "CreateMountMod" then
			data.itemID = id
		elseif name == "CreateRecipe" or name == "CreateMount" then
			-- Cache.lua also indexes these keys as spells. Both classes
			-- expose spellID to exact field searches and Item cost lookups.
			data.spellID = data.spellID or id
		elseif name == "CreateHeader" then
			data.headerID = id
		elseif name == "CreateEnsemble" then
			data.__type = "EnsembleItem"
		elseif name == "CreateEnsembleSpell" then
			data.__type = "EnsembleSpell"
		end
		if name == "CreateEncounter" and classicEncounter then
			data = classicEncounter(id, data)
		else
			data = h.make[key](id, data)
		end
		data.__factory = name
		data.__serial, data.__key = serial, data.key
		data.__file = file
		data.__line = debug.getinfo(2, "l").currentline
		rows[serial] = data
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
-- Item selectors also match rows that have no costCollectibles, e.g.
-- achievement criteria and Artifact appearances. Only Item subclasses and
-- classes importing that field can use FindCostCollectibles. Ensemble.lua
-- explicitly disables it, even though EnsembleItem extends Item.
local itemClass = {
	CreateItem = true,
	CreateItemSource = true,
	CreateCharacterUnlockQuest = true,
	CreateCharacterUnlockSpell = true,
	CreateConduit = true,
	CreateDecor = true,
	CreateHeirloom = true,
	CreateMountMod = true,
	CreateRuneforgeLegendary = true,
	CreateToy = true,
}
-- Classic/Mounts & Battle Pets.lua supplies different classes before Wrath.
-- Forever uses the modern definitions even on its earlier client.
local modernCompanions = database ~= "Vanilla" and database ~= "VanillaSOD" and database ~= "TBC"
local importsItemCosts = {
	CreateGarrisonBuilding = true,
	CreateIllusion = true,
	CreateRecipe = true,
	CreateSpell = true,
	CreateMount = modernCompanions,
	CreateSpecies = modernCompanions,
}
-- COST and OBJECT are independent Fillers. An item with an objectID can
-- both buy something and supply a separate provider lookup on the same Fill.
local function purchases(o)
	local matches
	if o.itemID and (itemClass[o.__factory] or importsItemCosts[o.__factory]) then
		matches = findCost(o)
	elseif o.__key == "currencyID" then
		matches = indexed.currencyIDAsCost[o.currencyID]
	elseif o.__key == "spellID" or o.__key == "recipeID" then
		matches = indexed.spellIDAsCost[o[o.__key]]
	end
	return matches
end

-- ATT hashes these indices within an owner. A detached symbolic copy can
-- recover the owner from the original occurrence. Without either source,
-- keep its location so a replay cannot infer a return from the index alone.
local ownerFields = { objectiveID = "questID", criteriaID = "achievementID" }

-- Capture the effective inputs to Classes/base.lua's CreateHash before a
-- replay detaches a row from its source parents. Only fixed field names and
-- numbers enter this JSON column. An unknown value must not look absent.
local relative = h.app.GetRelativeValue
local function hashContext(o)
	local key = o.key
	if
		key ~= "npcID"
		and key ~= "creatureID"
		and key ~= "encounterID"
		and key ~= "difficultyID"
		and key ~= "headerID"
	then
		return ""
	end
	local fields = {}
	local function scalar(name, value)
		if value then
			if
				type(value) ~= "number"
				or not (math.abs(value) < math.huge)
				or (name ~= "headerID" and value % 1 ~= 0)
			then
				return false
			end
			fields[#fields + 1] = '"' .. name .. '":' .. value
		end
		return true
	end
	local function list(name, values, limit)
		if not values then
			return true
		end
		if type(values) ~= "table" then
			return false
		end
		local ids = {}
		-- EachID reads an array. For header requirements ATT uses pairs,
		-- so accept only lists whose iteration order we can reproduce.
		for i, value in pairs(values) do
			if i ~= #ids + 1 then
				return false
			end
			if limit and i > limit then
				break
			end
			if type(value) ~= "number" or value % 1 ~= 0 then
				return false
			end
			ids[i] = value
		end
		if #ids > 0 then
			fields[#fields + 1] = '"' .. name .. '":[' .. table.concat(ids, ",") .. "]"
		end
		return true
	end
	local known
	if key == "difficultyID" then
		local instance = relative(o, "instanceID")
		local header = not instance and relative(o, "headerID")
		if header then
			known = scalar("headerID", header)
		else
			known = scalar("instanceID", instance or (o.symParent and o.symParent.instanceID))
		end
	elseif key == "headerID" then
		known = list("c", o.c) and scalar("r", o.r) and (o.r or list("races", o.races))
	else
		known = scalar("difficultyID", relative(o, "difficultyID"))
		if known and key == "encounterID" then
			known = scalar("npcID", o.npcID)
			if o.crs then
				known = known and list("crs", o.crs, 3)
			else
				known = known and scalar("cr", o.cr)
			end
		end
	end
	if not known then
		return "null"
	end
	return #fields > 0 and "{" .. table.concat(fields, ",") .. "}" or ""
end
runtime.hashContext = hashContext

-- OBJECT checks the effective difficulty at both ends, even for classes
-- whose merge hash ignores it. Never treat an unknown value as unrestricted.
local function objectDifficulty(o)
	local id = relative(o, "difficultyID")
	if not id then
		return "-"
	end
	if type(id) ~= "number" or id % 1 ~= 0 then
		return "?"
	end
	return id
end

-- OBJECT tests the candidate against its immediate children, including
-- children from another location with the same ATT hash. Quests.lua uses
-- ob:<index>:0 under a non-quest parent (object 188367). That is a known
-- lookup hash, even though it cannot identify the quest for cycle replay.
-- A truly detached objective may receive a new orphan ID instead.
local getDirectChildHashes = h.extract("src/Modules/Symlink.lua", "GetDirectChildHashes")
local function knownHash(row)
	if row.key == "objectiveID" and not (row.questID or row.sourceParent or row.parent) then
		return nil
	end
	if row.key == "criteriaID" and (not row.achievementID or row.achievementID == 0) then
		return nil
	end
	if hashContext(row) == "null" then
		return nil
	end
	local hash = row.hash
	if type(hash) == "string" and hash ~= "" then
		return hash
	end
end

-- A fresh ATT copy drops cached hashes. Check both forms once per source
-- occurrence. Only direct children matter here, so never copy descendants.
local function childHashes(group)
	local copies = {}
	for i, child in ipairs(group.g) do
		local copy = h.app.__CreateObject(child, true)
		if not knownHash(child) or not knownHash(copy) then
			return nil
		end
		copies[i] = copy
	end
	return getDirectChildHashes(group), getDirectChildHashes({ g = copies })
end

-- A detached symbolic copy may keep every serial but change a child's
-- hash. Only reuse a lookup when the relevant children still agree.
runtime.sameObjectChild = function(left, right)
	local hash = knownHash(left)
	return hash and hash == knownHash(right)
end

-- OBJECT reads group.objectID regardless of its primary key. Encounter
-- 1626, for example, selects the value by faction after construction.
-- Keep it separate from identity. An unusable key leaves a gap.
local function objectLookup(o)
	local id = o.objectID
	if not id then
		return "-"
	end
	if type(id) ~= "number" or id % 1 ~= 0 or id <= 0 then
		return "?"
	end
	return id
end

-- COST can remove a direct objective which would otherwise hide the
-- candidate. Recheck the children retained for this payer (via).
local function emitObject(o, index, id, via, objectives)
	local matches = indexed.objectID[id]
	if not matches then
		return
	end
	local children = o.g
	if objectives and children then
		children = {}
		for _, child in ipairs(o.g) do
			local objective = rawget(child, "objectiveID")
			if not objective or objectives[objective] then
				children[#children + 1] = child
			end
		end
	end
	local existing, copied
	local checkChildren = children and #children > 0
	if checkChildren then
		existing, copied = childHashes({ g = children })
	end
	for _, link in ipairs(matches) do
		local target = rows[link[1]]
		-- Exclude the object itself, including copies indexed by their
		-- own provider. Keep pre-existing g edges independently.
		if target.objectID ~= id then
			local status = "open"
			if checkChildren then
				local hash = knownHash(target)
				if not hash or not existing or not copied or existing[hash] ~= copied[hash] then
					status = "unknown"
				elseif existing[hash] then
					status = "present"
				end
			end
			if status ~= "present" then
				h.emit(
					"R",
					index,
					target.__serial,
					"providers.object",
					objectDifficulty(o),
					objectDifficulty(target),
					status,
					via or "-"
				)
			end
		end
	end
end

-- Generated occurrences (N) are entries. A resolver-created header, pruned
-- clone or filled result (D) exists only below its particular query owner.
local function emit(o, index, owner)
	local key = o.key
	local objectID = objectLookup(o)
	local field = ownerFields[key]
	local qualifier = ""
	if field then
		local base = rows[o.__serial]
		local id = o[field] or (base and base[field])
		qualifier = id and id ~= 0 and ":" .. field .. ":" .. id or ":occurrence:" .. index
	end
	io.write(
		owner and "D\t" or "N\t",
		index,
		"\t",
		key,
		":",
		o[key],
		qualifier,
		"\t",
		owner or o.__file .. ":" .. o.__line,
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
		-- Lua zero is truthy. CreateHash appends ".0" for an explicit
		-- rank of zero, so only a missing rank uses the "-" sentinel.
		o.rank or "-",
		"\t",
		key ~= "itemID" and o.itemID or 0,
		"\t",
		key == "objectID" and objectID ~= "?" and "-" or objectID,
		"\t",
		owner and (o.__serial or 0) or o.__factory,
		"\t",
		hashContext(o),
		"\n"
	)
	-- A finalized groupfill has already attached its children. A subsequent
	-- Fill stops at skipFill=2 independently of all the skipFull contracts.
	if owner and o.skipFill == 2 then
		return
	end
	if type(objectID) == "number" then
		emitObject(o, index, objectID)
	end
	local selections
	for _, link in ipairs(purchases(o) or {}) do
		local target = rows[link[1]]
		-- COST groups raw objective hits by parent. Preserve each index so
		-- this entry can filter the quest's children without changing the
		-- original quest. OBJECT above always receives the provider itself.
		local parent = rawget(target, "parent")
		if rawget(target, "objectiveID") and parent and rawget(parent, "questID") then
			h.emit("O", index, parent.__serial, link[2], target.objectiveID)
			if parent.objectID and indexed.objectID[objectLookup(parent)] then
				selections = selections or {}
				local ids = selections[parent] or {}
				selections[parent] = ids
				ids[target.objectiveID] = true
			end
		else
			h.emit("R", index, target.__serial, link[2])
		end
	end
	if selections then
		for parent, ids in pairs(selections) do
			emitObject(parent, parent.__serial, parent.objectID, index, ids)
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
	for _, child in ipairs(o.g or {}) do
		-- A plain table would disappear from the graph and make the
		-- checker undercount both children and nested queries.
		assert(child.__serial, "Unmodeled child at " .. o.__file .. ":" .. o.__line)
		-- Both faction copies may point to the same children.
		if not child.parent or o.otherQuestData then
			child.parent = o
		end
	end
end
-- Artifact appearances use a separate synthetic modifier with an off-hand
-- discriminator. Read only the helper, without executing the expansion.
local artifactModifier = database == "Standard" and h.extract("src/Expansions/Legion.lua", "GetArtifactModItemID")
for _, o in ipairs(rows) do
	-- Criteria use their explicit achievement or inherit it from the
	-- parent. Both are relevant for hashing and partial_achievement.
	if o.__key == "criteriaID" then
		o.achievementID = o.achievementID or o.achID or (o.parent and o.parent.achievementID)
	end
	if o.itemID then
		if o.__factory == "CreateArtifact" then
			o.modItemID = artifactModifier(o.itemID, o.artifactID, o.isOffHand)
		elseif itemClass[o.__factory] or o.__factory == "CreateEnsemble" then
			o.modItemID = app.GetGroupItemIDWithModID(o)
		else
			-- The base class returns the plain item ID for non-Item types.
			o.modItemID = o.itemID
		end
	end
	for _, k in ipairs({ "cost", "qs", "qss", "providers" }) do
		field = k
		if o[k] then
			converters[k](o, o[k])
		end
	end
end
for _, o in ipairs(rows) do
	emit(o, o.__serial)
	-- Direct children belong to an occurrence, never all copies of its ID.
	for _, child in ipairs(o.g or {}) do
		h.emit("G", o.__serial, child.__serial)
	end
end
if symbolic then
	-- The OBJECT filler asks for raw provider references during groupfill.
	runtime.objectProviders = indexed.objectID
	local resolveQueries = dofile(".contrib/src/FillGraph/symbolic.lua")
	resolveQueries(h, runtime, database, rows, purchases, emit)
end
