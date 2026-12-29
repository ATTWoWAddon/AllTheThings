-- Replay one closed walk at a time, with real ATT Fill, COST and SYMLINK.
-- Read a tab-delimited list of rows on stdin, never executable test input.
local h = dofile(".contrib/src/FillGraph/harness.lua")
local app = h.app
local make = h.make
local object = assert(app.Modules.Fill.GetFiller("OBJECT"))
local cost = assert(app.Modules.Fill.GetFiller("COST"))
local sym = assert(app.Modules.Fill.GetFiller("SYMLINK"))
local gather = assert(app.Modules.Fill.GetFiller("GATHERING_NODES"))

-- Keep an isolated search result per walk. Never share the first walk's
-- ResolveCache with a different choice of the same Thing's children.
app.ThingKeys.sourceID, app.ThingKeys.objectID = true, true
if arg[1] then
	local ref = h.source("db/" .. arg[1] .. "/ReferenceDB.lua")
	-- Do not execute unrelated ReferenceDB callbacks. ForceFillDB only
	-- affects Included, so load it for replay and never for the cut proof.
	if ref:find("_.ForceFillDB", 1, true) then
		local expr = assert(ref:match("_%.ForceFillDB%s*=%s*(%b{})"), "ForceFillDB changed")
		local forced = setfenv(assert(loadstring("return " .. expr)), {})()
		for k, v in pairs(forced) do
			app.ForceFillDB[k] = v
		end
	end
end

-- One input line describes a single walk in display order.
local function decode(line)
	local rows = {}
	for record in line:gmatch("[^\t]+") do
		local step, context = record:match("^([^|]+)(.*)$")
		local node, field, fresh, skip, matches = step:match("^([^,]+),([^,]+),([01]),([^,]+),?([%d:]*)$")
		local key, id = node:match("^(%a+):([%d.%-]+)")
		local values = { nomerge = fresh == "1" or nil, skipFill = skip == "true" or tonumber(skip) }
		for name, num in node:gmatch(":(%a+):([%d.%-]+)") do
			values[name] = tonumber(num)
		end
		-- Let ATT compute the hash from the actual fields. The node string
		-- used to detect a return must remain independent of these values.
		for name, encoded in context:gmatch("|(%a+)=([^|]+)") do
			if name == "crs" or name == "c" or name == "races" then
				local ids = {}
				for id in encoded:gmatch("[^:]+") do
					ids[#ids + 1] = assert(tonumber(id))
				end
				values[name] = ids
			else
				values[name] = assert(tonumber(encoded))
			end
		end
		rows[#rows + 1] =
			{ node = node, key = key, id = tonumber(id), field = field, values = values, matches = matches }
	end
	return rows
end

-- Supply just the selected purchase / symbolic target to the real filler.
-- Static g children are already present when their parent is cloned.
local function replay(index, rows, scheduled)
	h.env.wipe(h.cache)
	h.resetResolution()
	local objects = {}
	for i, r in ipairs(rows) do
		objects[i] = assert(make[r.key])(r.id, app.CloneDictionary(r.values))
		objects[i].walkIndex = i
	end
	assert(rows[1].field ~= "g", "a replay needs a dynamic first step")
	for i, r in ipairs(rows) do
		local nextIndex = i % #rows + 1
		local target = objects[nextIndex]
		if r.field == "g" then
			objects[i].g = { target }
		elseif r.field == "sym.resolved" then
			-- The full query ran over the database during projection. A
			-- single path has no siblings for pop/where/sub to search.
			-- Use Symlink.lua's resolved-result path for this exact edge.
			objects[i].sym = {}
		elseif r.field:match("^sym%.") then
			-- A sourceID row can be selected via its itemID. Preserve the
			-- selector instead of silently substituting the target's key.
			local cmd, key = r.field:match("^sym%.(%a+)%.(%a+)$")
			assert(cmd and target[key], "unknown symbolic lookup")
			objects[i].sym = { { cmd, key, target[key] } }
		elseif r.matches ~= "" then
			-- COST reads the raw objective index and parent for every hit.
			-- The parent carries just this walk's selected child. Passing it
			-- directly would bypass the real objective filter in Costs.lua.
			local hits = {}
			for id in r.matches:gmatch("%d+") do
				hits[#hits + 1] = make.objectiveID(tonumber(id), { parent = target })
			end
			objects[i].costCollectibles = hits
		elseif r.field ~= "providers.object" then
			objects[i].costCollectibles = { target }
		end
	end
	local start = app.__CreateObject(objects[1])
	local calls, filtered = 0, {}
	local seen = h.visit(start, scheduled, function(t, fd)
		calls = calls + 1
		-- Even with broken guards, never request another complete lap.
		if calls > #rows + 1 then
			return
		end
		local target = objects[t.walkIndex % #rows + 1]
		if rows[t.walkIndex].field == "sym.resolved" then
			t.resolved = { target }
			return sym(t, fd)
		end
		if t.sym then
			local select = t.sym[1]
			h.cache[select[2]] = { [select[3]] = target }
			local filler = t.sym[1][1] == "gather" and gather or sym
			return filler(t, fd)
		end
		if rows[t.walkIndex].field == "providers.object" then
			-- Projection already compared the candidate with the direct
			-- children of this row and its copy. Keep those other g paths
			-- out of this walk so they cannot count as new attachments.
			h.cache.objectID = { [t.objectID] = { target } }
			return object(t, fd)
		end
		local groups = cost(t, fd)
		-- COST returns nil for a skipped filler, but an empty list when
		-- it evaluated our single candidate and rejected the same hash.
		-- Record that distinction without crediting an untraversed edge.
		if groups and #groups == 0 and target.hash == t.hash then
			filtered[t] = true
		end
		return groups
	end, 8 * #rows + 24)
	local t, steps, prior = start, 0, {}
	local outcome
	for i = 1, #rows + 1 do
		local r = rows[(i - 1) % #rows + 1]
		assert(t.key == r.key and t[t.key] == r.id and t.walkIndex == (i - 1) % #rows + 1, "wrong replay occurrence")
		-- The typed entity, not ATT's merge hash, defines a repeated row.
		if not seen[t] then
			if i == #rows + 1 then
				outcome = "stopped-at-return"
			elseif prior[r.node] then
				outcome = "stopped-at-earlier-identity"
			else
				outcome = "ended-earlier"
			end
			break
		end
		if prior[r.node] and r.field ~= "g" and t.g and #t.g > 0 then
			outcome = "reexpanded"
			break
		end
		if i == #rows + 1 then
			outcome = "entered-without-attachment"
			break
		end
		if not t.g or not t.g[1] then
			outcome = filtered[t] and "filtered-by-cost-hash" or "ended-earlier"
			break
		end
		prior[r.node] = true
		t = t.g[1]
		steps = steps + 1
	end
	h.emit(index, scheduled and "fifo" or "direct", outcome, steps)
end

local count = 0
for line in io.lines() do
	count = count + 1
	local rows = decode(line)
	replay(count, rows, false)
	replay(count, rows, true)
end
