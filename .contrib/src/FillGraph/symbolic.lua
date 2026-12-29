-- Resolve generated queries against occurrence-backed ATT classes. Only the
-- search data and available Fill services are supplied by the offline harness.
-- All commands, nested pop lookups and subroutines run in Symlink.lua.
local function loadTables(h, database)
	-- Load constants only. NameDB and the addon entry point contain unrelated
	-- event handlers that must never run during offline inspection.
	local function constants(path, name)
		local expr = assert(h.source(path):match("%." .. name .. "%s*=%s*(%b{})"), name)
		return setfenv(assert(loadstring("return " .. expr)), {})()
	end
	local app = h.app
	app.ThingKeys = constants("AllTheThings.lua", "ThingKeys")
	app.HeaderConstants = constants("db/" .. database .. "/NameDB.lua", "HeaderConstants")
	-- The merge code needs phase availability, never localized phase text.
	app.L.PHASES = {}
	local phases = assert(h.source("db/" .. database .. "/NameDB.lua"):match("local phases = (%b{})"))
	for id, fields in phases:gmatch("%[(%d+)%]%s*=%s*(%b{})") do
		local state = fields:match("state%s*=%s*(%d+)")
		app.L.PHASES[tonumber(id)] = { state = tonumber(state) }
	end
	if database ~= "Standard" then
		return
	end
	app.TW_EventIDs = constants("db/Standard/ReferenceDB.lua", "TW_EventIDs")

	-- The expansion files also initialize live collection APIs. Register just
	-- their existing subroutines, with the helpers they close over.
	local function expansion(file, names)
		local path = "src/Expansions/" .. file .. ".lua"
		for _, name in ipairs(names) do
			app.RegisterSymlinkSubroutine(name, h.extract(path, name))
		end
	end
	h.env.ContainsValue = h.extract("src/Expansions/Battle For Azeroth.lua", "ContainsValue")
	expansion("Battle For Azeroth", {
		"bfa_azerite_armor_chest_dungeons",
		"bfa_azerite_armor_chest_warfront",
		"bfa_azerite_armor_chest_zonedrops",
		"bfa_azerite_armor_chest",
		"common_island_expedition_salvage",
	})
	expansion("Warlords", { "common_wod_dungeon_drop", "common_wod_dungeon_drop_tw" })
	expansion("Shadowlands", { "korthian_armaments" })
	h.env.ResolveRelicType = function() error({ "requires game API", "relic type" }) end
	expansion("Legion", { "legion_relinquished_base", "legion_relinquished", "legion_relinquished_relic" })
end

-- Mirror exact-field lookups, including secondary IDs. Preserve construction
-- order in this view. Live accessibility sorting is not modeled.
local function searchIndex(h, rows, objectProviders)
	local index = h.cache
	local function add(o, key, id)
		if not id then
			return
		end
		local bucket = index[key]
		if not bucket then
			bucket = {}
			index[key] = bucket
		end
		local list = bucket[id]
		if not list then
			list = {}
			bucket[id] = list
		end
		list[#list + 1] = o
	end
	for _, o in ipairs(rows) do
		-- A key may have a secondary representation (e.g. toyID and itemID).
		-- The generated names are the only indexable fields in this view.
		for key, value in pairs(o) do
			if type(key) == "string" and (key:sub(-2) == "ID" or key == "symselector") and type(value) == "number" then
				add(o, key, value)
			end
		end
		if o.achID and o.achID ~= o.achievementID then
			add(o, "achievementID", o.achID)
		end
	end
	-- The OBJECT filler uses SearchForField, including provider references.
	-- SearchForObject still filters those out of exact objectID selectors.
	for id, links in pairs(objectProviders) do
		for _, link in ipairs(links) do
			local row = rows[link[1]]
			if row.objectID ~= id then
				add(row, "objectID", id)
			end
		end
	end
	-- Reuse ATT's exact match, modified item ID and base-item fallback rules.
	-- Never resolve ambiguous single results by guessing the active
	-- character's first match.
	local lookup = { EmptyTable = {}, Sort = h.noop, SortDefaults = {} }
	local source = h.fragment(
		"src/Cache.lua",
		"app.SearchForObject = function(field, id, require, allowMultiple)",
		"-- Source Path Generation"
	)
	h.chunk("src/Cache.lua", "local app, GetRawField, math_floor=...\n" .. source)(
		lookup,
		h.app.GetRawField,
		math.floor
	)
	return lookup.SearchForObject
end

-- groupfill runs the actual synchronous Fill with the same modeled fillers
-- as projection. The original source tables are never used as Fill targets.
local function nestedFill(h, rows, purchases)
	local get = h.app.Modules.Fill.GetFiller
	local cost = get("COST")
	local function purchased(t, fd)
		local matches = purchases(t)
		if not matches then
			return
		end
		local contents = {}
		for _, link in ipairs(matches) do
			contents[#contents + 1] = rows[link[1]]
		end
		t.costCollectibles = contents
		return cost(t, fd)
	end
	local options = { Fillers = { purchased, get("OBJECT"), get("SYMLINK"), get("GATHERING_NODES") } }
	return function(fill, group) return fill(group, options) end
end

-- Distinguish plain lookups from a cached final result. Only a lone simple
-- selector can be replayed against just the chosen target without its context.
local function replayField(sym, target)
	local first = sym[1]
	if
		#sym == 1
		and (first[1] == "select" or first[1] == "gather")
		and (first[2] == target.__key or first[2] == "itemID")
	then
		return "sym." .. first[1] .. "." .. first[2]
	end
	return "sym.resolved"
end

-- Nested subroutine arguments must never serialize as Lua table addresses.
local function describeValue(value)
	if type(value) ~= "table" then
		return tostring(value)
	end
	local parts = {}
	for i, v in ipairs(value) do
		parts[i] = describeValue(v)
	end
	return "{" .. table.concat(parts, ",") .. "}"
end

local function describe(sym)
	local clauses = {}
	for i, cmd in ipairs(sym) do
		local text = {}
		for j, value in ipairs(cmd) do
			text[j] = describeValue(value)
		end
		clauses[i] = table.concat(text, " ")
	end
	return table.concat(clauses, " + ")
end

-- Popout copies and their protected header are a separate role, never a
-- reverse link in the ordinary list. The same index includes ancestor selectors.
local function popouts(h, rows, hashContext)
	local app = h.app
	local index, build = h.references()
	app.MODE_DEBUG_OR_ACCOUNT = true
	for _, o in ipairs(rows) do
		if o.sym then
			index(o, o.sym)
		end
	end
	for _, o in ipairs(rows) do
		if app.Modules.Symlink.GetReferencesForGroup(o) then
			local root = app.CloneObject(o, true)
			root.g = nil
			build(root)
			local header = assert(root.g and root.g[1], "missing reference header")
			for _, ref in ipairs(header.g) do
				assert(not ref.g and not ref.sym and ref.parent == header, "reference retained children")
				h.emit(
					"P",
					o.__serial,
					assert(ref.__serial),
					header.skipFull and 1 or 0,
					ref.skipFull and 1 or 0,
					hashContext(ref)
				)
			end
		end
	end
end

-- Supply the two item services used by Symlink.lua without initializing
-- the live Transmog or game API modules.
local function itemServices(app, runtime, database, withItems)
	-- Only an explicitly supplied Retail Item table can answer the slot
	-- question. Other GetItemInfoInstant fields have no offline substitute.
	local slots = {}
	if withItems then
		assert(database == "Standard")
		for line in io.lines() do
			local item, slot = line:match("^(%d+)%s+(INVTYPE_[A-Z0-9_]+)$")
			slots[assert(tonumber(item))] = assert(slot)
		end
	end
	runtime.inventory = function(item)
		if slots[item] then
			return item, nil, nil, slots[item]
		end
		if withItems then
			error({ "missing inventory type", "itemID:" .. item })
		end
		error({ "requires game API", "GetItemInfoInstant" })
	end
	app.RefreshItemGroup = function(t)
		t.hash = nil
		t.modItemID = app.GetGroupItemIDWithModID(t)
		if t.sourceID then
			error({ "requires game API", "GetSourceID" })
		end
	end
end

-- Allocate derived states after all original rows, across every query.
local function resultWriter(h, rows, emit, missing, runtime)
	local hashContext = runtime.hashContext
	-- Project a result by provenance, never by looking up its ID again.
	-- Preserve synthetic headers from push and the actual children left by
	-- prune/groupfill. A modified copy must not reopen its unmodified subtree.
	local serial, detached = #rows, {}
	local function materialize(t, owner)
		local base = rows[t.__serial]
		local changedContext = false
		if
			base
			and t.key == base.key
			and t.keyval == base.keyval
			and t.itemID == base.itemID
			and t.modID == base.modID
			and t.bonusID == base.bonusID
			and t.extraID == base.extraID
			and t.rank == base.rank
			and t.nomerge == base.nomerge
			and t.skipFill == base.skipFill
			and t.skipFull == base.skipFull
			and t.sym == base.sym
			and #(t.g or {}) == #(base.g or {})
		then
			local same = true
			for i, child in ipairs(t.g or {}) do
				if
					child.__serial ~= base.g[i].__serial
					or (
						t.objectID
						and runtime.objectProviders[t.objectID]
						and not runtime.sameObjectChild(child, base.g[i])
					)
				then
					same = false
					break
				end
			end
			if same then
				-- Symlink can prune a field or detach a row from the
				-- difficulty it inherited, without changing its Thing.
				local context = hashContext(t)
				-- A copy can lose a secondary objectID or its inherited
				-- difficulty without changing the primary Thing or its hash.
				local sameLookup = t.objectID == base.objectID
					and (
						not t.objectID
						or h.app.GetRelativeValue(t, "difficultyID") == h.app.GetRelativeValue(base, "difficultyID")
					)
				if sameLookup and context == hashContext(base) then
					return base.__serial
				end
				changedContext = context ~= "null"
			end
		end
		if not base and t.key ~= "headerID" and t.key ~= "filterID" then
			missing("no generated occurrence", t.key or "anonymous")
			return
		end
		serial = serial + 1
		local index = serial
		emit(t, index, owner)
		if t.skipFill ~= 2 then
			if t.sym then
				-- Re-evaluate an otherwise identical query on the detached
				-- copy. Only direct owners can enqueue copies, so cyclic
				-- transformations cannot grow the queue indefinitely.
				if changedContext and owner <= #rows then
					detached[#detached + 1] = { row = t, index = index }
				else
					missing("transformed query", t.key .. ":" .. t.keyval)
				end
			end
			for _, child in ipairs(t.g or {}) do
				local sub = materialize(child, owner)
				if sub then
					h.emit("G", index, sub)
				end
			end
		end
		return index
	end
	return materialize, detached
end

-- Unavailable inputs affect only the query being resolved. Never invent
-- character-specific ordering or turn a missing selector into an empty hit.
local function installSearch(h, runtime, rows, query, missing)
	local app = h.app
	local search = searchIndex(h, rows, runtime.objectProviders)
	app.report = function(reason, value)
		-- The resolver has intentionally removed an identical source.
		if reason == "Symlink group pulled itself into finalized results!" then
			return
		end
		error({ reason, describeValue(value) })
	end
	app.print = function(reason, ...)
		-- Missing lookups were already recorded at the point of search.
		if reason == "Failed to select achievementID" then
			return
		end
		error({ "resolver warning", tostring(reason) .. " " .. describeValue({ ... }) })
	end
	-- partial_achievement uses SearchForField instead of SearchForObject.
	-- Distinguish an absent achievement from an existing one with no criteria.
	local raw = app.SearchForField
	app.SearchForField = function(field, id)
		local hits = raw(field, id)
		if field == "achievementID" and #hits == 0 then
			missing("no direct target", field .. ":" .. id)
		end
		return hits
	end
	runtime.search = function(field, id, require, multiple)
		local hits = search(field, id, require, true)
		if #hits == 0 then
			-- A decimal literal and ATT's computed variant may differ by
			-- one rounding step. Expose the mismatch, never substitute an
			-- object that the live exact-key search did not return.
			local reason = "no direct target"
			if field == "modItemID" then
				-- Item.lua allocates 8 decimal places to mod/bonus IDs.
				-- Compare at that precision only for diagnostic classification.
				for _, row in ipairs(app.GetRawField("itemID", math.floor(id)) or {}) do
					local variant = row.modItemID
					if variant and variant ~= id and string.format("%.8f", variant) == string.format("%.8f", id) then
						reason = "modified ID precision mismatch"
						break
					end
				end
			end
			missing(reason, field .. ":" .. tostring(id))
			return multiple and {} or nil
		end
		if not multiple then
			for j = 2, #hits do
				if hits[j].parent ~= hits[1].parent then
					error({ "ambiguous parent", field .. ":" .. tostring(id) })
				end
			end
			local chosen = app.CloneObject(hits[1], true)
			if chosen.parent then
				chosen.parent = app.CloneObject(chosen.parent)
			end
			return chosen
		end
		-- Commands can merge achievements, nest results under new headers,
		-- or cache nested pop results on non-Things. Work on query-local
		-- copies. A literal self-selection must still be the owner object.
		local copies = {}
		for i, row in ipairs(hits) do
			copies[i] = row == query.current and query.owner or app.CloneObject(row)
		end
		return copies
	end
end

-- Isolate failures and caches by query. Never turn an API-dependent filter,
-- an unrecognized command or a resource limit into an empty, successful result.
return function(h, runtime, database, rows, purchases, emit)
	loadTables(h, database)
	local app = h.app
	app.IsComplete = h.no
	runtime.fill = nestedFill(h, rows, purchases)
	itemServices(app, runtime, database, arg[3] == "sym-items")
	local query = {}
	local function missing(reason, detail) h.emit("U", query.index, reason, detail) end
	installSearch(h, runtime, rows, query, missing)
	local materialize, detached = resultWriter(h, rows, emit, missing, runtime)
	-- The command processor can recurse via pop or groupfill. Bound each
	-- query as well as the whole subprocess, including on cyclic test data.
	local ticks
	local function limit()
		ticks = ticks + 1
		if ticks > 200 then
			error({ "resolver limit", "instruction budget" })
		end
	end
	-- Keep the occurrence index separate from __serial, which still
	-- identifies the original constructor for a detached symbolic copy.
	local function resolve(o, index)
		if o.sym then
			query.current, query.index = o, index
			h.emit("Q", index, describe(o.sym))
			h.resetResolution()
			-- CloneObject(o, true) would share the original g table. Nested
			-- pop and fill must never cache or prune a later query's input.
			query.owner = app.CloneObject(o)
			ticks = 0
			debug.sethook(limit, "", 50000)
			local ok, results = pcall(app.ResolveSymbolicLink, query.owner, true)
			debug.sethook()
			if not ok then
				if type(results) == "table" then
					missing(results[1], results[2])
				elseif tostring(results):match("stack overflow") then
					missing("resolver limit", "recursion")
				else
					error(o.__file .. ":" .. o.__line .. " " .. tostring(results))
				end
			else
				for _, result in ipairs(results or {}) do
					local target = materialize(result, index)
					if target then
						h.emit("S", index, target, replayField(o.sym, result))
					end
				end
			end
		end
	end
	for _, o in ipairs(rows) do
		resolve(o, o.__serial)
	end
	for _, copy in ipairs(detached) do
		resolve(copy.row, copy.index)
	end
	popouts(h, rows, runtime.hashContext)
end
