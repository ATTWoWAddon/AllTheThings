-- Memory Lib
-- Estimates where ATT's memory sits, by walking every table which can be reached from the addon.
--   /att memory			walks and shows the report in a copyable box (add a number for more rows)
--   /att memory reads		reloads the UI and records which search cache lists get asked for, for the report
--   /att memory holders	shows what else refers to the lists a root is meant to hold alone (the Mini Lists kept per map)
--   /att memory leaked		the same, and takes apart the lists which were released but are still there, to show which
--							of their Things something holds (reload the UI afterwards)
-- The same from code: AllTheThings.Memory.Report(rows)
-- What it can see: tables reachable from the addon table and its saved variables (fields, keys and metatables).
-- What it can not see: tables only held by a file's local variables or by a function, the functions' own code,
-- and garbage which was not collected yet. Those are the 'not reached' remainder of the report.
-- Sizes: a table, an array slot and a hash slot are measured in this client at the start of each report (by making
-- tables of known shapes and reading how much the heap grew); 72, 24 and 56 bytes if that fails (hash parts
-- grow in powers of two). A table is counted once, for whichever root reaches it in the fewest steps.
local appName, app = ...;

local pairs, next, type, getmetatable, rawget, tostring, pcall, math_floor, table_sort, collectgarbage, coroutine
	= pairs, next, type, getmetatable, rawget, tostring, pcall, math.floor, table.sort, collectgarbage, coroutine

local TABLE_BYTES, SLOT_BYTES, NODE_BYTES, STRING_BYTES, FUNCTION_BYTES = 72, 24, 56, 32, 48
-- How many tables are walked before waiting for the next frame
local TABLES_PER_FRAME = 40000
local SavedVariableNames = {
	"ATTCharacterData", "ATTAccountWideData", "AllTheThingsSavedVariables", "AllTheThingsSettings",
	"AllTheThingsAD", "AllTheThingsProfiles", "AllTheThingsAuctionData", "AllTheThingsAuctionMarketData",
	"AllTheThingsDebugData", "AllTheThingsHarvestItems", "AllTheThingsSettingsPerCharacter",
}
-- Fields which are worked out while playing: a Thing having the same in one as its parent is a coincidence, not
-- something it was given by its parent
local NotInherited = {
	parent = true, sourceParent = true, total = true, progress = true, costTotal = true, upgradeTotal = true,
	visible = true, forceShow = true, expanded = true, indent = true, back = true, nmc = true, nmr = true,
	TLUG = true, _SettingsRefresh = true, _cached = true, window = true, filledType = true, filledCost = true,
	collectibleAsCost = true, isCost = true, isOwnedCost = true, isUpgrade = true, AccessibilityScore = true,
}
-- Fields which only a Thing of the database has: only such a table is asked for its type,
-- since asking any other table with a metatable could create fields in it
local ThingFields = { "parent", "hash", "g", "total", "progress" }

local Memory = {}
app.Memory = Memory
-- Tables which only a file's local variables hold can be given to the report as a root of their own.
-- They are walked after everything else, so they only count what nothing else reaches
local ExtraRoots = {}
-- ('label': the root it is listed under, when that is another one's name)
-- ('soleHolder': nothing else is meant to refer to its values, which '/att memory holders' then checks)
Memory.AddRoot = function(name, t, label, soleHolder)
	ExtraRoots[#ExtraRoots + 1] = { name = name, t = t, label = label or name, soleHolder = soleHolder }
end
-- Tables which are meant to go away at some point (e.g. each Mini List which is built) can be given to track: the
-- reports show how many of each name are still there after a collection, wherever they are held. Tracking doesn't
-- keep a table alive (weak keys, and the name it is kept with doesn't refer to it).
local Tracked = setmetatable({}, { __mode = "k" })
Memory.Track = function(name, t)
	Tracked[t] = name
end
-- Returns a line with how many tracked tables of each name are still there, or nil without any
local function TrackedLine()
	local counts, names = {}, {}
	for _,name in next,Tracked do
		if not counts[name] then
			counts[name] = 0
			names[#names + 1] = name
		end
		counts[name] = counts[name] + 1
	end
	if #names == 0 then return end
	table_sort(names)
	for i=1,#names do names[i] = names[i] .. ": " .. counts[names[i]] end
	return "Tracked tables which are still there: " .. table.concat(names, ", ")
end
-- The data caches of the Classes ('app.CreateCache': a table of fields for each id, e.g. the name, link and icon of
-- an Item). Only the Class which made one holds it, so each is given to the report as a root, and listed by itself
local ClassCaches = {}
Memory.AddClassCache = function(name, cache)
	ClassCaches[#ClassCaches + 1] = { name = name, t = cache }
	Memory.AddRoot("class cache: " .. name, cache, "class caches")
end
-- Which lists of the search caches were asked for by id, and how often the whole table of a field was asked for.
-- Recorded from the next load on (once), to see how much storing a lone Thing without a list of its own would save
local ReadLists, ReadContainers
Memory.TrackReadsOnNextLoad = function()
	AllTheThingsSavedVariables.MemoryReadsOnNextLoad = true
end
local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(self, _, addonName)
	if addonName ~= appName then return end
	self:UnregisterEvent("ADDON_LOADED")
	local saved = AllTheThingsSavedVariables
	if saved and saved.MemoryReadsOnNextLoad then
		saved.MemoryReadsOnNextLoad = nil
		ReadLists, ReadContainers = setmetatable({}, { __mode = "k" }), {}
		app.SetCacheReadTracking(ReadLists, ReadContainers)
		app.print("Memory: recording which search cache lists are asked for. '/att memory' shows them.")
	end
end)

local function Add(bucket, name, bytes)
	local row = bucket[name]
	if not row then
		row = { name = name, bytes = 0, count = 0 }
		bucket[name] = row
	end
	row.bytes = row.bytes + bytes
	row.count = row.count + 1
end
local function SortedRows(bucket)
	local list = {}
	for _,row in pairs(bucket) do list[#list + 1] = row end
	table_sort(list, function(a, b) return a.bytes > b.bytes end)
	return list
end
local function HashCapacity(count)
	if count == 0 then return 0 end
	local capacity = 1
	while capacity < count do capacity = capacity * 2 end
	return capacity
end
local function GetThingType(t)
	local ok, name = pcall(function() return t.__type end)
	return ok and type(name) == "string" and name or "Thing (no type)"
end

-- Measures what a table, an array slot, a hash slot and a string cost in this client: makes 'COUNT' of each shape
-- and reads how much the heap grew. Returns the line for the report
local CALIBRATION_COUNT = 20000
local function Calibrate()
	local COUNT = CALIBRATION_COUNT
	local keep = {}
	for i=1,COUNT do keep[i] = false end
	-- (the most of three: the collector may free something of another addon meanwhile, which only makes it less)
	local function Measure(make)
		local most = 0
		for attempt=1,3 do
			for i=1,COUNT do keep[i] = false end
			collectgarbage("collect")
			local before = collectgarbage("count")
			for i=1,COUNT do keep[i] = make(i) end
			local grown = (collectgarbage("count") - before) * 1024 / COUNT
			if grown > most then most = grown end
		end
		return most
	end
	local empty = Measure(function() return {} end)
	local array1 = Measure(function() return { true } end)
	local array4 = Measure(function() return { true, true, true, true } end)
	local hash1 = Measure(function() return { a = true } end)
	local hash2 = Measure(function() return { a = true, b = true } end)
	local hash4 = Measure(function() return { a = true, b = true, c = true, d = true } end)
	local hash8 = Measure(function() return { a = true, b = true, c = true, d = true, e = true, f = true, g = true, h = true } end)
	local format = string.format
	local text = Measure(function(i) return format("%032d", i) end)
	for i=1,COUNT do keep[i] = nil end
	keep = nil
	collectgarbage("collect")

	local slot = (array4 - array1) / 3
	local node = (hash8 - hash4) / 4
	local function Whole(value) return math_floor(value + 0.5) end
	local function IsWhole(value) return value > 0 and math.abs(value - Whole(value)) < 0.05 end
	-- (only used when every reading is a whole number of bytes and they agree with each other)
	local agrees = IsWhole(empty) and IsWhole(slot) and IsWhole(node)
		and math.abs((array1 - empty) - slot) < 0.05
		and math.abs((hash2 - hash1) - node) < 0.05 and math.abs((hash4 - hash2) / 2 - node) < 0.05
		and math.abs((hash1 - empty) - node) < 0.05
	local readings = ("empty %.1f, array of 1: %.1f, of 4: %.1f, hash of 1: %.1f, of 2: %.1f, of 4: %.1f, of 8: %.1f, string of 32: %.1f")
		:format(empty, array1, array4, hash1, hash2, hash4, hash8, text)
	if agrees then
		TABLE_BYTES, SLOT_BYTES, NODE_BYTES = Whole(empty), Whole(slot), Whole(node)
		if text > 32 and text < 200 then STRING_BYTES = Whole(text) - 32 end
		return ("Sizes measured in this client: table %d, array slot %d, hash slot %d, string %d + its length (bytes per table of each shape: %s)")
			:format(TABLE_BYTES, SLOT_BYTES, NODE_BYTES, STRING_BYTES, readings)
	end
	TABLE_BYTES, SLOT_BYTES, NODE_BYTES, STRING_BYTES = 72, 24, 56, 32
	return ("Sizes could not be measured (the readings disagree), so 72 / 24 / 56 are assumed. Bytes per table of each shape: %s")
		:format(readings)
end
local function Walk(rows)
	local calibration = Calibrate()
	collectgarbage("collect")
	local heapKB = collectgarbage("count")
	local addonKB
	if UpdateAddOnMemoryUsage and GetAddOnMemoryUsage then
		UpdateAddOnMemoryUsage()
		addonKB = GetAddOnMemoryUsage(appName)
	end

	local visited, seenStrings, seenFunctions = {}, {}, {}
	local queue, queueRoot, queueKey, queueFromFrame, head, tail = {}, {}, {}, {}, 1, 0
	local byRoot, byKey, byClass, byField = {}, {}, {}, {}
	local tableCount, tableBytes, slotCount, nodeCount = 0, 0, 0, 0
	local stringCount, stringBytes, functionCount, userdataCount = 0, 0, 0, 0

	local function Enqueue(t, root, key, fromFrame)
		if visited[t] then return end
		visited[t] = true
		tail = tail + 1
		queue[tail], queueRoot[tail], queueKey[tail], queueFromFrame[tail] = t, root, key, fromFrame
	end
	local function Note(value, valueType)
		if valueType == "string" then
			if not seenStrings[value] then
				seenStrings[value] = true
				stringCount = stringCount + 1
				stringBytes = stringBytes + STRING_BYTES + #value
			end
		elseif valueType == "function" then
			if not seenFunctions[value] then
				seenFunctions[value] = true
				functionCount = functionCount + 1
			end
		elseif valueType == "userdata" then
			userdataCount = userdataCount + 1
		end
	end

	-- Roots: the saved variables, then each field of the addon table
	visited[_G] = true
	visited[visited], visited[seenStrings], visited[seenFunctions] = true, true, true
	visited[queue], visited[queueRoot], visited[queueKey], visited[queueFromFrame] = true, true, true, true
	for _,name in pairs(SavedVariableNames) do
		local value = _G[name]
		if type(value) == "table" then Enqueue(value, "saved: " .. name, name) end
	end
	visited[app] = true
	local appFields, appHash = 0, 0
	for key,value in next,app do
		appFields = appFields + 1
		local keyType, valueType = type(key), type(value)
		Note(key, keyType)
		Note(value, valueType)
		if valueType == "table" then
			local name = tostring(key)
			if name == "Windows" then
				-- each window is a root of its own, to see which list holds what
				visited[value] = true
				for windowName,window in next,value do
					if type(window) == "table" then
						Enqueue(window, "window: " .. tostring(windowName), name)
					end
				end
			else
				Enqueue(value, "app." .. name, name)
			end
		end
	end
	appHash = TABLE_BYTES + HashCapacity(appFields) * NODE_BYTES
	tableCount, tableBytes = 1, appHash
	Add(byRoot, "app (its own fields)", appHash)

	-- What if: the memory which not writing a field would save, counting only the Things whose hash part gets smaller
	local whatIf = {
		{ name = "b not written when 1, on every Thing (nothing else changes)", bytes = 0, count = 0 },
		{ name = "b = 1 as the default of Things with a sourceID: the ones with b = 1 lose the field", bytes = 0, count = 0 },
		{ name = "  ... and the ones without a b need one then: memory ADDED, and Things which grow", bytes = 0, count = 0 },
		{ name = "one field less on every Thing (any field)", bytes = 0, count = 0 },
		{ name = "two fields less on every Thing (any fields)", bytes = 0, count = 0 },
	}
	local function WhatIf(index, capacity, hashSize, removed)
		if removed == 0 then return end
		local saved = (capacity - HashCapacity(hashSize - removed)) * NODE_BYTES
		if saved > 0 then
			local row = whatIf[index]
			row.bytes = row.bytes + saved
			row.count = row.count + 1
		end
	end
	local sinceYield, extrasQueued = 0, false
	local copyCount, copyBytes = 0, 0
	local sameFields, bySameField, sameThings, sameAllBytes, sameAllShrink = {}, {}, 0, 0, 0
	-- (how many keys a table has in each range of ids: 1, 2, 3-4, 5-8, ... up to 2^ID_KEY_BUCKETS)
	local ID_KEY_BUCKETS = 53
	local idKeyCounts, emptySlots, idTables, listRoom = {}, 0, 0, 0
	local sourceCount, sourceBound, sourceUnbound = 0, 0, 0
	while true do
	if head > tail then
		if extrasQueued then break end
		extrasQueued = true
		for i=1,#ExtraRoots do
			local extra = ExtraRoots[i]
			Enqueue(extra.t, "local: " .. extra.label, extra.name)
		end
	end
	while head <= tail do
		local t, root, key, fromFrame = queue[head], queueRoot[head], queueKey[head], queueFromFrame[head]
		queue[head], queueRoot[head], queueKey[head], queueFromFrame[head] = nil, nil, nil, nil
		head = head + 1

		-- A frame's table: its fields are walked, but not the other frames it points to (they lead to the whole UI)
		local isFrame = type(rawget(t, 0)) == "userdata"
		local mt = getmetatable(t)
		local isThing
		if type(mt) == "table" then
			Enqueue(mt, root, "(metatable)")
			if not isFrame then
				for i=1,#ThingFields do
					if rawget(t, ThingFields[i]) ~= nil then isThing = true break end
				end
			end
		end

		local parentThing = isThing and rawget(t, "parent")
		if type(parentThing) ~= "table" then parentThing = nil end
		local sameCount = 0
		local arraySize, hashSize = #t, 0
		-- (the whole-number keys from 1 up to the border '#t', and the ones past it)
		local inSequence, pastSequence = 0, 0
		for k,v in next,t do
			local keyType, valueType = type(k), type(v)
			if keyType == "number" and k >= 1 and k <= arraySize and k == math_floor(k) then
				-- array part
				inSequence = inSequence + 1
			else
				hashSize = hashSize + 1
				if keyType == "number" and k > arraySize and k == math_floor(k) then pastSequence = pastSequence + 1 end
				Note(k, keyType)
				if isThing and keyType == "string" then
					local row = byField[k]
					if not row then
						row = { name = k, bytes = 0, count = 0 }
						byField[k] = row
					end
					row.count = row.count + 1
					row.bytes = row.bytes + NODE_BYTES
					-- (a field which holds what the same field of the parent holds: it could be read from there)
					if parentThing and not NotInherited[k] and rawget(parentThing, k) == v then
						sameCount = sameCount + 1
						sameFields[sameCount] = k
					end
				end
			end
			Note(v, valueType)
			if valueType == "table" then
				if not (isFrame and type(rawget(v, 0)) == "userdata") then
					Enqueue(v, root, keyType == "string" and k or key)
				end
			end
			if keyType == "table" then Enqueue(k, root, key) end
		end
		if pastSequence > 0 then
			-- Keys which are ids, with gaps: Lua keeps the part of them in the array which fills more than half of it
			-- (a power of two long), and the rest in the hash part. Worked out the way Lua does when a table grows
			for i=0,ID_KEY_BUCKETS do idKeyCounts[i] = 0 end
			local total = 0
			for k in next,t do
				if type(k) == "number" and k >= 1 and k == math_floor(k) then
					local bucket, power = 0, 1
					while power < k and bucket < ID_KEY_BUCKETS do
						power = power * 2
						bucket = bucket + 1
					end
					idKeyCounts[bucket] = idKeyCounts[bucket] + 1
					total = total + 1
				end
			end
			local size, inArray, seen, power = 0, 0, 0, 1
			for bucket=0,ID_KEY_BUCKETS do
				if power / 2 >= total then break end
				seen = seen + idKeyCounts[bucket]
				if idKeyCounts[bucket] > 0 and seen > power / 2 then
					size, inArray = power, seen
				end
				power = power * 2
			end
			hashSize = hashSize - pastSequence + (total - inArray)
			arraySize = size
			emptySlots = emptySlots + (size - inArray)
			idTables = idTables + 1
		elseif arraySize > 0 then
			-- (a list which was added to one by one has room for a power of two: how much that could be at most)
			local room = 1
			while room < arraySize do room = room * 2 end
			listRoom = listRoom + (room - arraySize)
		end
		local capacity = HashCapacity(hashSize)
		local bytes = TABLE_BYTES + arraySize * SLOT_BYTES + capacity * NODE_BYTES
		tableCount = tableCount + 1
		tableBytes = tableBytes + bytes
		slotCount = slotCount + arraySize
		nodeCount = nodeCount + capacity
		Add(byRoot, root, bytes)
		if isThing then
			-- (per root: its Things, and the ones of them which were copied from elsewhere for a list)
			local rootRow = byRoot[root]
			rootRow.things = (rootRow.things or 0) + 1
			rootRow.thingBytes = (rootRow.thingBytes or 0) + bytes
			if rawget(t, "sourceParent") ~= nil then
				rootRow.copies = (rootRow.copies or 0) + 1
				rootRow.copyBytes = (rootRow.copyBytes or 0) + bytes
			end
			if sameCount > 0 then
				local less = (capacity - HashCapacity(hashSize - 1)) * NODE_BYTES
				for i=1,sameCount do
					local row = bySameField[sameFields[i]]
					if not row then
						row = { name = sameFields[i], bytes = 0, count = 0, shrink = 0 }
						bySameField[sameFields[i]] = row
					end
					row.count = row.count + 1
					if less > 0 then
						row.bytes = row.bytes + less
						row.shrink = row.shrink + 1
					end
				end
				sameThings = sameThings + 1
				local all = (capacity - HashCapacity(hashSize - sameCount)) * NODE_BYTES
				if all > 0 then
					sameAllBytes = sameAllBytes + all
					sameAllShrink = sameAllShrink + 1
				end
			end
			local name = GetThingType(t)
			Add(byClass, name, bytes)
			local row = byClass[name]
			row.fields = (row.fields or 0) + hashSize
			local size = capacity <= 4 and 4 or capacity <= 8 and 8 or capacity <= 16 and 16 or 32
			row[size] = (row[size] or 0) + 1
			if rawget(t, "__o") ~= nil then
				copyCount = copyCount + 1
				copyBytes = copyBytes + bytes
			end
			local b = rawget(t, "b")
			WhatIf(1, capacity, hashSize, b == 1 and 1 or 0)
			if rawget(t, "sourceID") ~= nil then
				sourceCount = sourceCount + 1
				if b == 1 then
					sourceBound = sourceBound + 1
					WhatIf(2, capacity, hashSize, 1)
				elseif b == nil then
					sourceUnbound = sourceUnbound + 1
					local added = (HashCapacity(hashSize + 1) - capacity) * NODE_BYTES
					if added > 0 then
						local row = whatIf[3]
						row.bytes = row.bytes + added
						row.count = row.count + 1
					end
				end
			end
			WhatIf(4, capacity, hashSize, hashSize > 1 and 1 or 0)
			WhatIf(5, capacity, hashSize, hashSize > 2 and 2 or 0)
		elseif isFrame then
			Add(byKey, "(frames)", bytes)
		else
			Add(byKey, tostring(key), bytes)
		end

		sinceYield = sinceYield + 1
		if sinceYield >= TABLES_PER_FRAME then
			sinceYield = 0
			coroutine.yield()
		end
	end
	end

	-- Build the report
	local MB = 1048576
	local lines = {}
	local function Line(text, ...)
		lines[#lines + 1] = select("#", ...) > 0 and text:format(...) or text
	end
	local function Section(title, bucket, countLabel)
		Line("")
		Line(title)
		local list = SortedRows(bucket)
		for i=1,math.min(rows, #list) do
			local row = list[i]
			Line("%8.2f MB | %8d %s | %s", row.bytes / MB, row.count, countLabel, row.name)
		end
		if #list > rows then
			local bytes, count = 0, 0
			for i=rows + 1,#list do
				bytes = bytes + list[i].bytes
				count = count + list[i].count
			end
			Line("%8.2f MB | %8d %s | (%d more rows)", bytes / MB, count, countLabel, #list - rows)
		end
	end
	local version, build = GetBuildInfo()
	local functionBytes = functionCount * FUNCTION_BYTES
	local reached = tableBytes + stringBytes + functionBytes
	Line("Memory: ATT %s | WoW %s (%s)", tostring(app.Version), tostring(version), tostring(build))
	Line(calibration)
	Line("Lua heap, all addons, after a collection: %.2f MB", heapKB / 1024)
	if addonKB then Line("ATT according to the game: %.2f MB", addonKB / 1024) end
	Line("Reached by the walk (estimate): %.2f MB", reached / MB)
	Line("  tables: %.2f MB (%d tables, %d array slots, %d hash slots)", tableBytes / MB, tableCount, slotCount, nodeCount)
	Line("  strings: %.2f MB (%d different ones, also counted when the game or another addon shares them)", stringBytes / MB, stringCount)
	Line("  functions: %.2f MB (%d, without their code and local variables)", functionBytes / MB, functionCount)
	Line("  userdata values seen: %d", userdataCount)
	Line("  tables with ids as keys: %d, with %d array slots which hold nothing (%.2f MB, counted above)", idTables, emptySlots, emptySlots * SLOT_BYTES / MB)
	Line("  not counted: room at the end of lists which were added to one by one, at most %.2f MB", listRoom * SLOT_BYTES / MB)
	Line("Things which are copies of another Thing (have '__o'): %d, %.2f MB for their own fields", copyCount, copyBytes / MB)
	if addonKB then
		Line("Not reached (file locals, function code, tables only functions hold): %.2f MB", addonKB / 1024 - reached / MB)
	end
	local tracked = TrackedLine()
	if tracked then Line("%s", tracked) end
	Section("Tables by root (the nearest one):", byRoot, "tables")
	-- The Things of each root, and how many of them are copies made for its list (they have a 'sourceParent')
	do
		local list = {}
		for _,row in pairs(byRoot) do
			if row.things then list[#list + 1] = row end
		end
		table_sort(list, function(a, b) return a.thingBytes > b.thingBytes end)
		Line("")
		Line("Things by root (their own fields | Things | of which copies made for a list, with a 'sourceParent'):")
		for i=1,math.min(rows, #list) do
			local row = list[i]
			Line("%8.2f MB | %8d Things | %8d copies, %8.2f MB | %s", row.thingBytes / MB, row.things, row.copies or 0, (row.copyBytes or 0) / MB, row.name)
		end
		if #list > rows then Line("(%d more rows)", #list - rows) end
	end
	for _,row in pairs(byClass) do
		row.name = ("%s | %.1f fields | slots 4: %d, 8: %d, 16: %d, 32+: %d"):format(row.name, row.fields / row.count,
			row[4] or 0, row[8] or 0, row[16] or 0, row[32] or 0)
	end
	Section("Things by type (only the Thing's own fields | average fields | how many have 4, 8, 16 or more hash slots):", byClass, "Things")
	Line("")
	-- Fields which hold what the same field of the Thing's parent holds
	do
		local list = {}
		for _,row in pairs(bySameField) do list[#list + 1] = row end
		table_sort(list, function(a, b) return a.bytes > b.bytes end)
		Line("")
		Line("Fields equal to the parent's, without the ones worked out while playing (memory saved if that field alone was read from the parent | Things with it equal | of which get a smaller hash part):")
		Line("%8.2f MB | %8d Things | %8d smaller | every such field together", sameAllBytes / MB, sameThings, sameAllShrink)
		for i=1,math.min(rows, #list) do
			local row = list[i]
			Line("%8.2f MB | %8d Things | %8d smaller | %s", row.bytes / MB, row.count, row.shrink, row.name)
		end
		if #list > rows then Line("(%d more rows)", #list - rows) end
	end
	Line("")
	Line("What if (memory saved | Things which get a smaller hash part):")
	for i=1,#whatIf do
		local row = whatIf[i]
		Line("%8.2f MB | %8d Things | %s", row.bytes / MB, row.count, row.name)
	end
	Line("Things with a sourceID: %d, of which %d have b = 1 and %d have no b. Net of the default: %.2f MB saved",
		sourceCount, sourceBound, sourceUnbound, (whatIf[2].bytes - whatIf[3].bytes) / MB)
	Section("Fields on Things (56 bytes each, before rounding up to a power of two):", byField, "Things")
	Section("Other tables by the field which holds them:", byKey, "tables")

	-- The data caches of the Classes: for each, how many ids it holds, the memory of their tables of fields alone
	-- (not of what the fields hold), and its most common fields
	if #ClassCaches > 0 then
		local list = {}
		local allIDs, allBytes = 0, 0
		for i=1,#ClassCaches do
			local entry = ClassCaches[i]
			local ids, bytes, fieldCounts = 0, 0, {}
			for id,fields in next,entry.t do
				if type(fields) == "table" and type(id) ~= "string" then
					ids = ids + 1
					local count = 0
					for field in next,fields do
						count = count + 1
						fieldCounts[field] = (fieldCounts[field] or 0) + 1
					end
					bytes = bytes + TABLE_BYTES + HashCapacity(count) * NODE_BYTES
				end
			end
			if ids > 0 then
				bytes = bytes + HashCapacity(ids) * NODE_BYTES
				local names = {}
				for field in next,fieldCounts do names[#names + 1] = field end
				table_sort(names, function(a, b) return fieldCounts[a] > fieldCounts[b] end)
				local text = {}
				for j=1,math.min(6, #names) do text[j] = ("%s %d"):format(tostring(names[j]), fieldCounts[names[j]]) end
				list[#list + 1] = { bytes = bytes, text = ("%8.2f MB | %7d ids | %s | %s"):format(bytes / MB, ids, entry.name, table.concat(text, ", ")) }
				allIDs, allBytes = allIDs + ids, allBytes + bytes
			end
		end
		table_sort(list, function(a, b) return a.bytes > b.bytes end)
		Line("")
		Line("Class data caches (their tables of fields alone | ids | cache | most common fields and how many ids have them):")
		Line("%8.2f MB | %7d ids | all of them", allBytes / MB, allIDs)
		for j=1,math.min(rows, #list) do Line(list[j].text) end
		if #list > rows then Line("(%d more rows)", #list - rows) end
	end

	-- The search caches: each is 'cache[field][id] = { Things }'. Asking for an id which has nothing leaves an empty list behind
	for i=1,#ExtraRoots do
		local extra = ExtraRoots[i]
		if extra.name == "search caches" then
			local list = {}
			local allIDs, allEmpty, allOne, allBytes = 0, 0, 0, 0
			-- (a list or a field's table can be used under more than one name: its memory is only counted the first time)
			local seenTables, sharedLists = {}, 0
			-- with '/att memory reads': the lists with one Thing which nothing asked for by id, and of those the ones in
			-- a field whose whole table was never asked for either
			local unreadOne, untouchedOne = 0, 0
			local allLone = 0
			-- (a table used under two field names was asked for as often as both of them together)
			local askedFor = {}
			if ReadContainers then
				for _,cache in next,extra.t do
					if type(cache) == "table" then
						for field,container in next,cache do
							if type(container) == "table" then
								askedFor[container] = (askedFor[container] or 0) + (ReadContainers[field] or 0)
							end
						end
					end
				end
			end
			for cacheName,cache in next,extra.t do
				if type(cache) == "table" then
					for field,container in next,cache do
						if type(container) == "table" then
							local ids, empty, one, slots, own, unread, ownOne = 0, 0, 0, 0, 0, 0, 0
							local asked = askedFor[container] or 0
							local sameTable = seenTables[container]
							seenTables[container] = true
							for _,things in next,container do
								if type(things) == "table" then
									ids = ids + 1
									local count = #things
									if count == 0 then empty = empty + 1 elseif count == 1 then one = one + 1 end
									if not seenTables[things] then
										seenTables[things] = true
										own = own + 1
										slots = slots + count
										if count == 1 then
											ownOne = ownOne + 1
											if ReadLists and not ReadLists[things] then unread = unread + 1 end
										end
									elseif not sameTable then
										sharedLists = sharedLists + 1
									end
								end
							end
							-- (the Things which are alone under their id are kept without a list, in a table beside this one)
							local loneCount = 0
							local lone = not sameTable and app.GetCacheLoneThings and app.GetCacheLoneThings(container)
							if lone then
								for _ in next,lone do loneCount = loneCount + 1 end
							end
							local listIDs = ids
							ids, one = ids + loneCount, one + loneCount
							allLone = allLone + loneCount
							if ids > 0 then
								local bytes = sameTable and 0 or (TABLE_BYTES + HashCapacity(listIDs) * NODE_BYTES + own * TABLE_BYTES + slots * SLOT_BYTES
									+ (lone and (TABLE_BYTES + HashCapacity(loneCount) * NODE_BYTES) or 0))
								list[#list + 1] = { bytes = bytes, text = ("%8.2f MB | %7d ids | %7d empty | %7d with one Thing | %s.%s%s"):format(
									bytes / MB, ids, empty, one, tostring(cacheName), tostring(field), sameTable and " (the same table as another field)" or "") }
								if lone then list[#list].text = list[#list].text .. (" | %d without a list"):format(loneCount) end
								if ReadLists then
									list[#list].text = list[#list].text .. (" | of %d such lists counted here (not shared with a field above), %d not asked for by id; table asked for %d times"):format(ownOne, unread, asked)
									unreadOne = unreadOne + unread
									if asked == 0 then untouchedOne = untouchedOne + unread end
								end
								allIDs, allEmpty, allOne, allBytes = allIDs + ids, allEmpty + empty, allOne + one, allBytes + bytes
							end
						end
					end
				end
			end
			table_sort(list, function(a, b) return a.bytes > b.bytes end)
			Line("")
			Line("Search caches by cache and field (estimate | ids | lists with nothing in them | lists with one Thing):")
			Line("%8.2f MB | %7d ids | %7d empty | %7d with one Thing | all of them", allBytes / MB, allIDs, allEmpty, allOne)
			Line("Lists which two fields share (counted once): %d", sharedLists)
			Line("Things alone under their id and kept without a list: %d (%.2f MB less than with one)", allLone, allLone * (TABLE_BYTES + SLOT_BYTES) / MB)
			if ReadLists then
				Line("Lists with one Thing which nothing asked for by id since the load: %d (%.2f MB)", unreadOne, unreadOne * (TABLE_BYTES + SLOT_BYTES) / MB)
				Line("  of those, in a field whose whole table was never asked for: %d (%.2f MB)", untouchedOne, untouchedOne * (TABLE_BYTES + SLOT_BYTES) / MB)
			else
				Line("('/att memory reads' reloads and records which lists get asked for)")
			end
			for j=1,math.min(rows, #list) do Line(list[j].text) end
			if #list > rows then Line("(%d more rows)", #list - rows) end
		end
	end

	visited, seenStrings, seenFunctions, queue, queueRoot, queueKey, queueFromFrame = nil, nil, nil, nil, nil, nil, nil
	collectgarbage("collect")
	app:ShowPopupDialogWithMultiLineEditBox(table.concat(lines, "\n"))
end

-- Holders: what else refers to the tables of a root which is meant to be their only holder
-- Such a root (given as 'soleHolder', e.g. the Mini Lists kept per map, or any root with weak values) releases a value
-- by removing it, which only frees the memory when nothing else refers to it. For each value it has after a
-- collection, this looks for the shortest way to it from the saved variables, the addon table and the other roots,
-- without going through that root itself, and shows that way as the fields to follow. The list which a window shows
-- at the moment is expected to be found (window > data). A table inside the value counts as well (its 'parent' leads back to it), so the way shown
-- ends where something outside first points into it.
-- It only follows tables: a value which only a function, a coroutine or the game itself still holds has no way
-- shown. Weak references are not followed, except that the values of a table with weak keys are (Lua 5.1 keeps
-- such a key alive when its own value refers to it).
local MAX_HOLDER_STEPS = 14
-- Leaked lists: which of their Things are held
-- A tracked list (see Memory.Track) which no root keeps any more but which is still there is held by something that
-- can't be followed. Every Thing inside a list leads to the whole list through its 'parent', so the holder may only
-- have one of them. This takes those lists apart ('parent', 'sourceParent', 'g' and 'window' removed from every
-- Thing inside), collects, and reports the Things which are still there: those are the ones something holds
-- directly, and their type and ids say where to look. The lists are not in use any more, but whatever holds one of
-- their Things has a Thing without a parent afterwards: reload the UI after reading the result.
local function DescribeThing(t)
	local ids = {}
	for key,value in next,t do
		if type(key) == "string" and type(value) == "number" and key:sub(-2) == "ID" then
			ids[#ids + 1] = key .. " " .. value
		end
	end
	table_sort(ids)
	local text = GetThingType(t)
	if #ids > 0 then text = text .. " (" .. table.concat(ids, ", ", 1, #ids > 3 and 3 or #ids) .. ")" end
	return text
end
-- Takes the tracked lists apart which aren't in 'kept'. Returns the Things they had (weak keys, with a description of
-- each), how many lists and how many Things that were
local function TakeLeakedListsApart(kept)
	local probe = setmetatable({}, { __mode = "k" })
	local queue, head, tail, lists, things = {}, 1, 0, 0, 0
	for list in next,Tracked do
		if not kept[list] then
			lists = lists + 1
			tail = tail + 1
			queue[tail] = list
		end
	end
	while head <= tail do
		local t = queue[head]
		queue[head] = nil
		head = head + 1
		if probe[t] == nil then
			things = things + 1
			local description = DescribeThing(t)
			local parent = rawget(t, "parent")
			if type(parent) == "table" then description = description .. " under " .. DescribeThing(parent) end
			probe[t] = description
			local g = rawget(t, "g")
			if type(g) == "table" then
				for i=1,#g do
					if type(g[i]) == "table" then
						tail = tail + 1
						queue[tail] = g[i]
					end
				end
			end
		end
	end
	-- (only once each has its description, which names its parent)
	for t in next,probe do
		rawset(t, "parent", nil)
		rawset(t, "sourceParent", nil)
		rawset(t, "g", nil)
		rawset(t, "window", nil)
	end
	return probe, lists, things
end
local MAX_HELD_ROWS = 40
-- Where the tables which could be followed point into the leaked lists (before they are taken apart): the Things
-- of those lists which were reached from something outside of their own list, grouped by where that way starts,
-- with one of them as an example. 'from' is what each table was first reached from, 'WayTo' gives the way as text
local MAX_ENTRY_ROWS = 20
local function ReportLeakedEntries(Line, kept, from, WayTo)
	local inList, things, queue, head, tail = {}, {}, {}, 1, 0
	for list in next,Tracked do
		if not kept[list] then
			tail = tail + 1
			queue[tail] = list
		end
	end
	if tail == 0 then return end
	while head <= tail do
		local t = queue[head]
		head = head + 1
		if not inList[t] then
			inList[t] = true
			things[#things + 1] = t
			local g = rawget(t, "g")
			if type(g) == "table" then
				inList[g] = true
				for i=1,#g do
					if type(g[i]) == "table" then
						tail = tail + 1
						queue[tail] = g[i]
					end
				end
			end
		end
	end
	local entries, counts, examples, starts = 0, {}, {}, {}
	for i=1,#things do
		local t = things[i]
		local holder = from[t]
		if holder ~= nil and not inList[holder] then
			entries = entries + 1
			local way, start = WayTo(t)
			if not counts[start] then
				counts[start] = 0
				starts[#starts + 1] = start
				examples[start] = DescribeThing(t) .. ": " .. way
			end
			counts[start] = counts[start] + 1
		end
	end
	Line("Of the Things in lists which are still there without a root keeping them, " .. entries
		.. " are referred to from outside of their list by a table which could be followed:")
	table_sort(starts, function(a, b) return counts[a] > counts[b] end)
	for i=1,#starts do
		if i > MAX_ENTRY_ROWS then
			Line("  (" .. (#starts - MAX_ENTRY_ROWS) .. " more places)")
			break
		end
		Line("  " .. counts[starts[i]] .. " x from " .. starts[i])
		Line("      e.g. " .. examples[starts[i]])
	end
	-- (emptied, not only dropped: what is left of them on the stack must not keep the Things for the check which follows)
	for key in next,inList do inList[key] = nil end
	for i=1,#things do things[i] = nil end
	for i=1,tail do queue[i] = nil end
end
local function ReportLeakedLists(Line, kept)
	local probe, lists, things = TakeLeakedListsApart(kept)
	if lists == 0 then
		Line("No tracked list is still there without a root keeping it.")
		return
	end
	collectgarbage("collect")
	collectgarbage("collect")
	local held, byType, types = 0, {}, {}
	for _,description in next,probe do
		held = held + 1
		local name = description:match("^[^(]+") or description
		if not byType[name] then
			byType[name] = 0
			types[#types + 1] = name
		end
		byType[name] = byType[name] + 1
	end
	Line(lists .. " lists were still there without a root keeping them, with " .. things .. " Things. Taken apart, "
		.. held .. " of those Things are still held by something:")
	table_sort(types, function(a, b) return byType[a] > byType[b] end)
	for i=1,#types do Line("  " .. byType[types[i]] .. " x " .. types[i]) end
	local shown = 0
	for _,description in next,probe do
		shown = shown + 1
		if shown > MAX_HELD_ROWS then
			Line("  (" .. (held - MAX_HELD_ROWS) .. " more)")
			break
		end
		Line("  held: " .. description)
	end
	Line("Reload the UI now: whatever holds these has Things without a parent.")
end
local function FindHolders(takeApart)
	collectgarbage("collect")
	local lines = {}
	local function Line(text) lines[#lines + 1] = text end
	local _, build = GetBuildInfo()
	Line("Memory holders: ATT " .. tostring(app.Version) .. " | build " .. tostring(build))

	-- the values to find, and the tables of their roots, which must not be followed
	local targets, targetOrder, skipped = {}, {}, {}
	for i=1,#ExtraRoots do
		local root = ExtraRoots[i]
		local meta = getmetatable(root.t)
		local mode = type(meta) == "table" and rawget(meta, "__mode")
		if root.soleHolder or (type(mode) == "string" and mode:find("v")) then
			skipped[root.t] = true
			for key,value in next,root.t do
				if type(value) == "table" then
					local target = targets[value]
					if not target then
						target = { root = root.name, keys = {} }
						targets[value] = target
						targetOrder[#targetOrder + 1] = value
					end
					target.keys[#target.keys + 1] = tostring(key)
				end
			end
		end
	end
	if #targetOrder == 0 then
		Line("The roots to check hold nothing at the moment.")
		app:ShowPopupDialogWithMultiLineEditBox(table.concat(lines, "\n"))
		return
	end

	-- breadth first from every root: 'from' is the table (or the root's name) each table was first reached from
	local from, fromKey = {}, {}
	local queue, head, tail = {}, 1, 0
	local function Enqueue(t, holder, key)
		if from[t] ~= nil or skipped[t] then return end
		from[t], fromKey[t] = holder, key
		tail = tail + 1
		queue[tail] = t
	end
	skipped[_G], skipped[from], skipped[fromKey], skipped[queue] = true, true, true, true
	skipped[targets], skipped[targetOrder], skipped[lines], skipped[ExtraRoots] = true, true, true, true
	for _,name in pairs(SavedVariableNames) do
		local value = _G[name]
		if type(value) == "table" then Enqueue(value, "saved: " .. name, nil) end
	end
	Enqueue(app, "app", nil)
	for i=1,#ExtraRoots do
		Enqueue(ExtraRoots[i].t, "local: " .. ExtraRoots[i].name, nil)
	end
	local sinceYield = 0
	while head <= tail do
		local t = queue[head]
		queue[head] = nil
		head = head + 1
		local meta = getmetatable(t)
		local weakKeys, weakValues
		if type(meta) == "table" then
			Enqueue(meta, t, "(metatable)")
			local mode = rawget(meta, "__mode")
			if type(mode) == "string" then
				weakKeys, weakValues = mode:find("k"), mode:find("v")
			end
		end
		-- (a table with weak values holds none of them; one with weak keys still holds its values)
		if not weakValues then
			for key,value in next,t do
				if type(value) == "table" then Enqueue(value, t, key) end
				if not weakKeys and type(key) == "table" then Enqueue(key, t, "(a key)") end
			end
		end
		sinceYield = sinceYield + 1
		if sinceYield >= TABLES_PER_FRAME then
			sinceYield = 0
			coroutine.yield()
		end
	end

	-- the way to each value, from its root down
	local function Describe(key)
		local keyType = type(key)
		if keyType == "string" then return key end
		if keyType == "number" then return "[" .. key .. "]" end
		return "[" .. keyType .. "]"
	end
	-- The fields which lead to the table from its root, and the first few of them alone (to group the ways by)
	local function WayTo(value)
		local steps, at, count = {}, value, 0
		-- (a root's own table was reached from its name, without a field)
		while type(from[at]) == "table" do
			count = count + 1
			steps[count] = Describe(fromKey[at])
			at = from[at]
		end
		at = from[at]
		local way = tostring(at)
		local start = way
		-- (only the steps nearest to the root and to the value are shown of a long way)
		local shown = 0
		for step=count,1,-1 do
			shown = shown + 1
			if shown <= 3 then start = start .. " > " .. steps[step] end
			if count <= MAX_HOLDER_STEPS or shown <= MAX_HOLDER_STEPS - 4 or step <= 4 then
				way = way .. " > " .. steps[step]
			elseif shown == MAX_HOLDER_STEPS - 3 then
				way = way .. " > ... (" .. (count - MAX_HOLDER_STEPS + 1) .. " more)"
			end
		end
		return way, start
	end
	local tracked = TrackedLine()
	if tracked then Line(tracked) end
	Line(tail .. " tables followed. Each value is shown with the fields which lead to it, or into it:")
	for i=1,#targetOrder do
		local value = targetOrder[i]
		local target = targets[value]
		local name = target.root .. " [" .. table.concat(target.keys, ", ") .. "]"
		local text = rawget(value, "text") or rawget(value, "name")
		if type(text) == "string" then name = name .. " (" .. text .. ")" end
		if from[value] == nil then
			Line(name .. ": nothing which can be followed refers to it (a file's local table, a function or a coroutine still may)")
		else
			Line(name .. ": " .. WayTo(value))
		end
	end
	if takeApart then ReportLeakedEntries(Line, targets, from, WayTo) end
	-- ('skipped' has these tables as keys, and they have every table which was followed)
	from, fromKey, queue, skipped = nil, nil, nil, nil
	collectgarbage("collect")
	if takeApart then ReportLeakedLists(Line, targets) end
	app:ShowPopupDialogWithMultiLineEditBox(table.concat(lines, "\n"))
end
-- Looks for what else refers to the values of the roots which are meant to be their only holder (see FindHolders)
-- 'takeApart': also takes the tracked lists apart which no root keeps, to see which of their Things are held
-- (see ReportLeakedLists; needs a reload of the UI afterwards)
Memory.Holders = function(takeApart)
	app.print("Looking for what holds on to kept tables: the game may stutter for a few seconds.")
	app.StartCoroutine("MemoryHolders", function() FindHolders(takeApart) end)
end

-- Walks every table reachable from the addon and shows the report ('rows' per section, 25 by default)
Memory.Report = function(rows)
	rows = rows and rows > 0 and rows or 25
	app.print("Building the memory report: the game may stutter for a few seconds.")
	app.StartCoroutine("MemoryReport", function() Walk(rows) end)
end
