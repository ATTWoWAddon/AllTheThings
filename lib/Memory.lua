-- Memory Lib
-- Estimates where ATT's memory sits, by walking every table which can be reached from the addon.
--   /att memory			walks and shows the report in a copyable box (add a number for more rows)
--   /att memory reads		reloads the UI and records which search cache lists get asked for, for the report
-- The same from code: AllTheThings.Memory.Report(rows)
-- What it can see: tables reachable from the addon table and its saved variables (fields, keys and metatables).
-- What it can not see: tables only held by a file's local variables or by a function, the functions' own code,
-- and garbage which was not collected yet. Those are the 'not reached' remainder of the report.
-- Sizes are estimates for WoW's Lua: 72 bytes per table, 24 per array slot and 56 per hash slot (hash parts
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
-- Fields which only a Thing of the database has: only such a table is asked for its type,
-- since asking any other table with a metatable could create fields in it
local ThingFields = { "parent", "hash", "g", "total", "progress" }

local Memory = {}
app.Memory = Memory
-- Tables which only a file's local variables hold can be given to the report as a root of their own.
-- They are walked after everything else, so they only count what nothing else reaches
local ExtraRoots = {}
-- ('label': the root it is listed under, when that is another one's name)
Memory.AddRoot = function(name, t, label)
	ExtraRoots[#ExtraRoots + 1] = { name = name, t = t, label = label or name }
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

local function Walk(rows)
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

		local arraySize, hashSize = #t, 0
		for k,v in next,t do
			local keyType, valueType = type(k), type(v)
			if keyType == "number" and k >= 1 and k <= arraySize and k == math_floor(k) then
				-- array part
			else
				hashSize = hashSize + 1
				Note(k, keyType)
				if isThing and keyType == "string" then
					local row = byField[k]
					if not row then
						row = { name = k, bytes = 0, count = 0 }
						byField[k] = row
					end
					row.count = row.count + 1
					row.bytes = row.bytes + NODE_BYTES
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
		local capacity = HashCapacity(hashSize)
		local bytes = TABLE_BYTES + arraySize * SLOT_BYTES + capacity * NODE_BYTES
		tableCount = tableCount + 1
		tableBytes = tableBytes + bytes
		slotCount = slotCount + arraySize
		nodeCount = nodeCount + capacity
		Add(byRoot, root, bytes)
		if isThing then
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
	Line("Lua heap, all addons, after a collection: %.2f MB", heapKB / 1024)
	if addonKB then Line("ATT according to the game: %.2f MB", addonKB / 1024) end
	Line("Reached by the walk (estimate): %.2f MB", reached / MB)
	Line("  tables: %.2f MB (%d tables, %d array slots, %d hash slots)", tableBytes / MB, tableCount, slotCount, nodeCount)
	Line("  strings: %.2f MB (%d different ones, also counted when the game or another addon shares them)", stringBytes / MB, stringCount)
	Line("  functions: %.2f MB (%d, without their code and local variables)", functionBytes / MB, functionCount)
	Line("  userdata values seen: %d", userdataCount)
	Line("Things which are copies of another Thing (have '__o'): %d, %.2f MB for their own fields", copyCount, copyBytes / MB)
	if addonKB then
		Line("Not reached (file locals, function code, tables only functions hold): %.2f MB", addonKB / 1024 - reached / MB)
	end
	Section("Tables by root (the nearest one):", byRoot, "tables")
	for _,row in pairs(byClass) do
		row.name = ("%s | %.1f fields | slots 4: %d, 8: %d, 16: %d, 32+: %d"):format(row.name, row.fields / row.count,
			row[4] or 0, row[8] or 0, row[16] or 0, row[32] or 0)
	end
	Section("Things by type (only the Thing's own fields | average fields | how many have 4, 8, 16 or more hash slots):", byClass, "Things")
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

-- Walks every table reachable from the addon and shows the report ('rows' per section, 25 by default)
Memory.Report = function(rows)
	rows = rows and rows > 0 and rows or 25
	app.print("Building the memory report: the game may stutter for a few seconds.")
	app.StartCoroutine("MemoryReport", function() Walk(rows) end)
end
