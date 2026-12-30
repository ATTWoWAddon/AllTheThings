local _, app = ...;

-- Global locals
local next, rawget, rawset, setmetatable
	= next, rawget, rawset, setmetatable

-- App locals (used by several of the blocks below)
local EachCoordMap = app.EachCoordMap

-- CRIEVE NOTE: This might look weird, but keeping this out of the scope made it run really quite fast.
local CacheFields;
-- Finishes a pausable CacheFields which is currently paused (see app.CacheFieldsPausable)
local FinishPausedCacheFields;

-- A cache is 'cache[field][id] = { Things }'. Most ids have one Thing, and most of those lists are never asked for,
-- so a Thing which is alone under its id is kept without a list: in a table of its own beside the field's table
-- ('LoneThings'), from where it becomes a list in the field's table the first time something asks for that id.
-- Whoever indexes a field's table by id gets a list as always. Whoever goes through the whole table of a field
-- (pairs/next) would miss the lone Things, so the functions which hand out a whole table give every lone Thing of
-- that field its list first, and from then on that field keeps lists only ('ListsOnly').
local LoneThings, ListsOnly = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })
local FieldTableMeta = {
	__index = function(t, id)
		local lone = LoneThings[t]
		local thing = lone[id]
		local list
		if thing ~= nil then
			lone[id] = nil
			list = { thing }
		else
			list = {}
		end
		rawset(t, id, list)
		return list
	end
}
local CacheMeta = {
	__index = function(t, field)
		local fieldTable = setmetatable({}, FieldTableMeta)
		LoneThings[fieldTable] = {}
		rawset(t, field, fieldTable)
		return fieldTable
	end
}
-- Gives every lone Thing of a field's table its list, and has that table keep lists only from then on
local function UseListsOnly(fieldTable)
	if ListsOnly[fieldTable] then return end
	ListsOnly[fieldTable] = true
	local lone = LoneThings[fieldTable]
	if lone then
		for id,thing in next,lone do
			lone[id] = nil
			rawset(fieldTable, id, { thing })
		end
	end
end
-- Adds a group to the list of an id in a field's table
local function AddToFieldTable(fieldTable, id, group)
	local list = rawget(fieldTable, id)
	if list then
		list[#list + 1] = group
		return
	end
	local lone = LoneThings[fieldTable]
	local thing = lone[id]
	if thing ~= nil then
		lone[id] = nil
		rawset(fieldTable, id, { thing, group })
	elseif ListsOnly[fieldTable] then
		rawset(fieldTable, id, { group })
	else
		lone[id] = group
	end
end

-- Cache a given group into the current cache for the provided field and value
local currentCache;
local AllCaches = setmetatable({}, {
	__index = function(t, name)
		local cache = { name = name, skipMapCaching = false };
		t[name] = cache;
		cache.CacheField = function(group, field, value)
			AddToFieldTable(cache[field], value, group)
		end
		cache.CacheFields = function(groups, skipMapCaching)
			-- a paused caching belongs to the cache which was current when it paused
			FinishPausedCacheFields()
			local oldCache = currentCache;
			currentCache = cache;
			CacheFields(groups, skipMapCaching or cache.skipMapCaching);
			currentCache = oldCache;
		end
		setmetatable(cache, CacheMeta);
		cache.npcID = cache.creatureID;	-- identical cache as creatureID (probably deprecate creatureID use eventually)
		return cache;
	end,
});
app.Memory.AddRoot("search caches", AllCaches)
app.Memory.AddRoot("search caches: lone Things", LoneThings, "search caches")
-- The lone Things of a field's table, by id (for the memory report)
app.GetCacheLoneThings = function(fieldTable)
	return LoneThings[fieldTable]
end
currentCache = AllCaches.default;

do	-- Cache & Search Functions
local ipairs, print, type, math_floor
	= ipairs, print, type, math.floor

-- Only assigned while '/att memory reads' is recording (see lib/Memory.lua): the lists which were asked for by id,
-- and how often the whole table of a field was asked for
local ReadLists, ReadContainers
app.SetCacheReadTracking = function(lists, containers)
	ReadLists, ReadContainers = lists, containers
end

-- Appends all groups cached under 'id' in 'fieldCache' to 'groups' without creating empty lists
-- or promoting lone Things into wrapper lists.
local function AppendFieldThings(groups, fieldCache, id)
	local list = rawget(fieldCache, id)
	if list then
		if ReadLists then ReadLists[list] = true end
		for i=1,#list do
			groups[#groups + 1] = list[i]
		end
		return
	end
	local lone = LoneThings[fieldCache]
	local thing = lone and lone[id]
	if thing ~= nil then
		groups[#groups + 1] = thing
	end
end

-- All Cache Searching
app.SearchForFieldInAllCaches = function(field, id)
	-- Returns: A table containing all groups which contain the provided id for a given field from all established data caches.
	-- Uses raw lookups so cache misses do not create phantom field tables or empty lists, and lone Things stay unwrapped.
	local groups = {};
	local fieldCache
	for _,cache in next,AllCaches do
		fieldCache = rawget(cache, field)
		if fieldCache then
			AppendFieldThings(groups, fieldCache, id)
		end
	end
	return groups;
end;
app.SearchForManyInAllCaches = function(field, ids)
	-- Returns: A table containing all groups which contain the provided each of the provided ids for a given field from all established data caches.
	-- Uses raw lookups so cache misses do not create phantom field tables or empty lists, and lone Things stay unwrapped.
	local groups = {};
	local fieldCache
	for _,cache in next,AllCaches do
		fieldCache = rawget(cache, field);
		if fieldCache then
			for i=1,#ids do
				AppendFieldThings(groups, fieldCache, ids[i])
			end
		end
	end
	return groups;
end
app.CreateDataCache = function(name)
	-- Returns: An object which can be used for holding cached data by various keys allowing for quick updates of data states.
	return AllCaches[name];
end

-- Cache-Based Searching
app.GetField = function(field, id)
	-- Returns: A table containing all groups which contain the provided id for a given field.
	local list = currentCache[field][id];
	if ReadLists then ReadLists[list] = true end
	return list;
end
app.GetFieldContainer = function(field)
	-- Returns: A table containing all groups which contain a given field.
	-- (to go through all of it: every id has a list from here on. See HasCachedField and CachedFieldIDs otherwise)
	if ReadContainers then ReadContainers[field] = (ReadContainers[field] or 0) + 1 end
	local container = currentCache[field];
	UseListsOnly(container)
	return container;
end
local function GetRawField(field, id)
	-- Returns: A table containing all groups which contain the provided id for a given field.
	-- NOTE: Can be nil for simplicity in use
	local container = rawget(currentCache, field)
	if container then
		local list = rawget(container, id)
		-- (a lone Thing gets its list by being asked for)
		if list == nil and LoneThings[container][id] ~= nil then list = container[id] end
		if ReadLists and list then ReadLists[list] = true end
		return list
	end
end
app.GetRawField = GetRawField;
app.GetRawFieldContainer = function(field)
	-- Returns: The actual table containing all groups which contain a given field
	-- NOTE: Can be nil for simplicity in use
	-- (to go through all of it: every id has a list from here on. See HasCachedField and CachedFieldIDs otherwise)
	if ReadContainers then ReadContainers[field] = (ReadContainers[field] or 0) + 1 end
	local container = rawget(currentCache, field);
	if container then UseListsOnly(container) end
	return container;
end
-- The ids cached under the field, as a list of their own
app.GetCachedFieldIDList = function(field)
	local ids, count = {}, 0
	for id in app.CachedFieldIDs(field) do
		count = count + 1
		ids[count] = id
	end
	return ids
end
-- What is cached under an id of the field, without making a list for a Thing which is alone there:
-- returns the list (or nil), or nil and the lone Thing
local function GetRawFieldThings(field, id)
	local container = rawget(currentCache, field)
	if container then
		local list = rawget(container, id)
		if list then
			if ReadLists then ReadLists[list] = true end
			return list
		end
		return nil, LoneThings[container][id]
	end
end
app.GetRawFieldThings = GetRawFieldThings
-- Whether anything was ever cached or asked for under the field (what 'GetRawFieldContainer(field) ~= nil' tells,
-- without asking for the whole table)
app.HasCachedField = function(field)
	return rawget(currentCache, field) ~= nil
end
-- Whether any id is cached under the field
app.HasCachedFieldIDs = function(field)
	local container = rawget(currentCache, field)
	return container ~= nil and (next(container) ~= nil or next(LoneThings[container]) ~= nil)
end
-- Goes through the ids cached under the field, without their Things: 'for id in app.CachedFieldIDs(field) do'
-- (nothing may be cached under the field meanwhile)
app.CachedFieldIDs = function(field)
	local container = rawget(currentCache, field)
	if not container then return next, app.EmptyTable end
	local lone = LoneThings[container]
	-- (the lone ones first: asking for one of them by id meanwhile moves it into the other table)
	local inLone, id = true, nil
	return function()
		if inLone then
			id = next(lone, id)
			if id ~= nil then return id end
			inLone = false
		end
		id = next(container, id)
		return id
	end
end

-- NOTE: Planning on repurposing these to build the results if they're missing.
-- For situations where you don't want that, use GetRaw or GetField
local function BuildFieldContainerRecursively(group, field, cache)
	if group[field] then
		local r = cache[group[field]];
		r[#r + 1] = group
	end
	if group.g then
		-- Go through the sub groups and determine if any of them have a response.
		for i, subgroup in ipairs(group.g) do
			BuildFieldContainerRecursively(subgroup, field, cache);
		end
	end
end
app.SearchForFieldContainer = function(field)
	-- Returns: A table containing all groups which contain a given field.
	if ReadContainers then ReadContainers[field] = (ReadContainers[field] or 0) + 1 end
	local cache = rawget(currentCache, field);
	if not cache then
		-- Build the cache now, this will create and store it in the current cache
		cache = currentCache[field];
		BuildFieldContainerRecursively(app:GetDatabaseRoot(), field, cache);
	end
	UseListsOnly(cache)
	return cache;
end
-- Whether the group is a part of the main list (app:GetDatabaseRoot()): not only of a hidden list such as Unsorted,
-- Never Implemented or the Hidden Quest Triggers, and not a copy made for another window.
-- The field caches above hold the groups of every one of those lists, so windows which build their content from a
-- cache (and show as Dynamic Categories in the main list) use this to list only the real Things.
-- The answer is kept for every group it walks through (they share most of their parents, and groups don't move
-- once loaded); all of it is dropped when the database root is another one than before.
local InDatabase, InDatabaseRoot = setmetatable({}, { __mode = "k" }), nil
app.IsInDatabase = function(group)
	local root = app:GetDatabaseRoot()
	if root ~= InDatabaseRoot then
		InDatabase = setmetatable({}, { __mode = "k" })
		InDatabaseRoot = root
		if root then InDatabase[root] = true end
	end
	-- walk up until a group with a known answer, or the top of its list
	local path, count, known = {}, 0, nil
	while group do
		known = InDatabase[group]
		if known ~= nil then break end
		count = count + 1
		-- (nothing is that deep: a loop in the parents)
		if count > 64 then return false end
		path[count] = group
		group = rawget(group, "parent")
	end
	known = known or false
	for i=1,count do InDatabase[path[i]] = known end
	return known
end
app.SearchForField = function(field, id)
	-- Returns: A table containing all groups which contain the provided id for a given field.
	-- Missing fields and IDs return the shared read-only EmptyTable instead of storing permanent empty lists in the cache.
	return GetRawField(field, id) or app.EmptyTable;
end

-- Recursive Searching
local function SearchForFieldRecursively(group, field, value)
	-- Returns: A table containing all subgroups which contain a given value of field relative to the group or nil.
	if group.g then
		-- Go through the sub groups and determine if any of them have a response.
		local first
		for i, subgroup in ipairs(group.g) do
			local g = SearchForFieldRecursively(subgroup, field, value);
			if g then
				if first then
					-- Merge!
					for j,data in ipairs(g) do
						first[#first + 1] = data;
					end
				else
					-- Cool! (This should be the most common occurrence)
					first = g;
				end
			end
		end
		if group[field] == value then
			-- OH BOY, WE FOUND IT!
			if first then
				first[#first + 1] = group
				return first
			else
				return { group };
			end
		end
		return first;
	elseif group[field] == value then
		-- OH BOY, WE FOUND IT!
		return { group };
	end
end
app.SearchForFieldRecursively = SearchForFieldRecursively;

-- Search for a thing that matches some requirements
app.SearchForObject = function(field, id, require, allowMultiple)
	-- app.PrintDebug("SFO",field,id,require,allowMultiple)
	-- This method performs the SearchForField logic, but then may verifies that ONLY a specific matching, filtered-priority object is returned
	-- require - Determine the required level of matching found objects:
	-- * "key" - only accept objects whose key is also the field with value
	-- * "field" - only accept objects which contain the exact field with value
	-- * none - accept any object which is cached against the specific field value
	-- allowMultiple - Whether to return multiple matching objects as an array (within the 'require' restriction)
	local fcache, loneObj, count
	-- Direct search by modItemID means not to allow an itemID fallback in the search
	-- however, base itemIDs are not cached by modItemID, so a modItemID search on a base itemID
	-- should instead be considered as an itemID search
	if field == "modItemID" then
		local idBase = math_floor(id)
		if idBase == id then
			id = idBase
			field = "itemID"
		end
	-- Items are cached by base ItemID and ModItemID, so when searching by ItemID, use ModItemID for
	-- match requirement accuracy if possible, with fallback to base itemID
	elseif field == "itemID" then
		-- try searching by modItemID cache, any results are the EXACT id searched for
		fcache, loneObj = GetRawFieldThings("modItemID", id)
		if loneObj ~= nil or (fcache and #fcache > 0) then
			-- use modItemID as the field for 'require' since it returned results
			field = "modItemID"
			require = "field"
		else
			local idBase = math_floor(id)
			-- if we're NOT searching for a plain itemID and found no results, we can revert to the plain itemID
			if idBase ~= id then
				id = idBase
			end
			fcache = nil
		end
	end
	if not fcache and loneObj == nil then
		fcache, loneObj = GetRawFieldThings(field, id)
	end
	count = loneObj ~= nil and 1 or (fcache and #fcache or 0);
	if count == 0 then
		-- app.PrintDebug("SFO:",field,id,require,"0~")
		return allowMultiple and app.EmptyTable or nil
	end
	local fcacheObj;
	require = (require == "key" and 2) or (require == "field" and 1) or 0;
	-- quick escape for single cache results! hooray!
	if count == 1 then
		fcacheObj = loneObj ~= nil and loneObj or fcache[1];
		if (require == 0) or
			(require == 1 and fcacheObj[field] == id) or
			(require == 2 and fcacheObj.key == field and fcacheObj[field] == id)
		then
			-- app.PrintDebug("SFO:",field,id,require,"1=",fcacheObj.hash)
			return allowMultiple and {fcacheObj} or fcacheObj
		end
		-- one result, but doesn't meet the 'require'
		-- app.PrintDebug("SFO:",field,id,require,"1~",fcacheObj.hash)
		return allowMultiple and app.EmptyTable or nil
	end

	local results

	-- split logic based on require to reduce conditionals within loop
	if require == 2 then
		-- Key require
		results = {}
		for i=1,count,1 do
			fcacheObj = fcache[i];
			-- field matching id
			if fcacheObj[field] == id then
				if fcacheObj.key == field then
					-- with keyed-field matching key
					results[#results + 1] = fcacheObj
				end
			end
		end
	elseif require == 1 then
		-- Field require
		results = {}
		for i=1,count,1 do
			fcacheObj = fcache[i];
			-- field matching id
			if fcacheObj[field] == id then
					-- with field matching id
					results[#results + 1] = fcacheObj
			end
		end
	else
		-- No require
		results = fcache
	end
	-- app.PrintDebug("SFO:",field,id,require,"?>",#results)
	-- if only 1 or no result, no point to try filtering
	if #results <= 1 then return allowMultiple and results or results[1] end
	-- try out accessibility sort on multiple results instead of filtering
	app.Sort(results, app.SortDefaults.Accessibility)
	return allowMultiple and results or results[1]
end

-- Source Path Generation
local function GenerateSourceHash(group)
	local parent = group.parent;
	if parent then
		return GenerateSourceHash(parent) .. ">" .. (group.hash or group.name or group.text);
	else
		return group.hash or group.name or group.text or "NOHASH"..app.UniqueCounter.SourceHash
	end
end
app.GenerateSourceHash = GenerateSourceHash;

-- Hash-Based Searching
local function SearchForSourcePath(g, hashes, level, count)
	if not g then return end

	local hash = hashes[level];
	if hash then
		local o
		for i=1,#g do
			o = g[i]
			if (o.hash or o.name or o.text) == hash then
				if level == count then return o; end
				return SearchForSourcePath(o.g, hashes, level + 1, count);
			end
		end
	end
end
local function SearchForSpecificGroups(t, group, hashes)
	-- Search a group for objects whose hash matches a hash found in hashes and append it to table t.
	if group then
		if hashes[group.hash] then
			t[#t + 1] = group
		end
		local g = group.g;
		if g then
			for i=1,#g do
				SearchForSpecificGroups(t, g[i], hashes);
			end
		end
	end
end
app.SearchForSourcePath = SearchForSourcePath;
app.SearchForSpecificGroups = SearchForSpecificGroups;

-- Cache Verification
local function VerifyRecursion(group, checked)
	-- Verify no infinite parent recursion exists for a given group
	if type(group) ~= "table" then return; end
	if not checked then
		checked = { };
		-- print("test",group.key,group[group.key]);
	end
	for k,o in next,checked do
		if o.key ~= nil and o.key == group.key and o[o.key] == group[group.key] then
			-- print("Infinite .parent Recursion Found:");
			-- print the parent chain to the loop point
			-- for a,b in next,checked do
				-- print(b.key,b[b.key],b,"=>");
			-- end
			-- print(group.key,group[group.key],group);
			-- print("---");
			return;
		end
	end
	if group.parent then
		checked[#checked + 1] = group
		return VerifyRecursion(group.parent, checked);
	end
	return true;
end
app.VerifyCache = function(cache)
	-- Verify that the current cache does not have any recursive issues.
	print("VerifyCache Starting...");
	for i,keyCache in next,(cache or currentCache) do
		print("Cache", i);
		for k,valueCache in next,keyCache do
			-- print("valueCache",k);
			for o,group in next,valueCache do
				-- print("group",o);
				if not VerifyRecursion(group) then
					print("Caused infinite .parent recursion",group.key,group[group.key]);
				end
			end
		end
	end
	print("VerifyCache Completed");
end
end
do	-- Field Caching & Converters
local function CacheField(group, field, value)
	-- comment this in for testing if some caching issue happens
	-- if not (field and value) then print("Attempting to cache invalid data", field, value, group.text); end
	AddToFieldTable(currentCache[field], value, group)
end
local fieldConverters, runners = {}, {};
local mapKeyUncachers;
-- Only assigned while a pausable CacheFields is running: called for each group, and may yield
local PauseCheck
local function _CacheFields(group)
	if PauseCheck then PauseCheck() end
	local mapKeys
	local hasG = rawget(group, "g")
	for key,value in next,group do
		local _converter = fieldConverters[key];
		if _converter and _converter(group, value) then
			if mapKeys then mapKeys[key] = value
			else mapKeys = { [key] = value }; end
		end
	end
	if hasG then
		for i=1,#hasG do
			_CacheFields(hasG[i]);
		end
	end
	if mapKeys then
		for key,value in next,mapKeys do
			mapKeyUncachers[key](group, value);
		end
	end
end
app.AddGenericFieldConverter = function(field)
	fieldConverters[field] = function(group, value)
		CacheField(group, field, value);
	end
end

local allowMapCaching = true
do	-- MapID & ExplorationID Key Cache
-- Whether or not to ignore the mapID in a coord for a given key.
local IsKeyIgnoredForCoord = setmetatable({
	instanceID = app.ReturnTrue,
	mapID = app.ReturnTrue,
	objectiveID = app.ReturnTrue,
	difficultyID = app.ReturnTrue,
}, {
	__index = function(t, key)
		--print("IsKeyIgnoredForCoord?", key);
		local func = app.ReturnFalse;
		t[key] = func;
		return func;
	end
});
IsKeyIgnoredForCoord.headerID = function(group)
	local parent = group.parent;
	return parent and IsKeyIgnoredForCoord[parent.key](parent);
end

-- MapID Caching
local currentMapGroup = {}
-- Returns true only if the group became the caching group of the map, which its uncacher has to undo.
-- (a group without sub-groups never does, so most Things with coords or maps have nothing to undo)
local function cacheMapID(group, mapID)
	-- already are within a caching group for this mapID or not allowing map caching, don't cache
	if currentMapGroup[mapID] or not allowMapCaching then return end
	-- this group should not be map-cached into its coord map
	-- if the group has no sub-groups, then we allow caching for this new mapID, but don't capture it as a mapgroup
	local captured = rawget(group, "g") and true
	if captured then
		-- otherwise capture this group as the containing cache group of this mapID
		-- app.PrintDebug(">>>map:",mapID,group.key,group[group.key])
		currentMapGroup[mapID] = group
	end

	CacheField(group, "mapID", mapID);
	return captured
end
fieldConverters.mapID = cacheMapID;
fieldConverters.maps = function(group, value)
	local captured
	for i=1,#value do
		captured = cacheMapID(group, value[i]) or captured
	end
	return captured
end
fieldConverters.flightpathID = function(group, value)
	CacheField(group, "flightpathID", value);
	for mapID,_ in next,currentMapGroup do
		CacheField(group, "flightPathsByMapID", mapID);
	end
end
fieldConverters.coords = function(group, coords)
	if not IsKeyIgnoredForCoord[group.key](group) then
		local captured
		for _,mapID in EachCoordMap(coords) do
			captured = cacheMapID(group, mapID) or captured
		end
		return captured
	end
end
fieldConverters.explorationID = function(group, value)
	CacheField(group, "explorationID", value);
end

-- Map Uncachers
local function uncacheMap(group, mapID)
	-- remove this group's mapID if it is the current map group for this mapID
	if currentMapGroup[mapID] == group then
		-- app.PrintDebug("<<<map:",mapID,group.key,group[group.key])
		currentMapGroup[mapID] = nil
	end
end
mapKeyUncachers = {
	["mapID"] = uncacheMap,
	["maps"] = function(group, maps)
		for i=1,#maps do
			uncacheMap(group, maps[i]);
		end
	end,
	["coords"] = function(group, coords)
		for _,mapID in EachCoordMap(coords) do
			uncacheMap(group, mapID);
		end
	end,
};
end
do	-- Map Remapping / Zone Text Parsing
-- Map Remapping
-- This feature takes the original mapID and allows modifications on it to
-- change the displayed name and the content of the mini list.
local C_Map_GetAreaInfo, C_Map_GetMapInfo, tremove, nextCustomMapID, L
	= C_Map.GetAreaInfo, C_Map.GetMapInfo, tremove, -2, app.L
local MapRemapping = setmetatable({}, app.MetaTable.AutoTableOfTables);
local function zoneArtIDRunner(group, value)
	-- If this group uses a normal map, we want to rip out the cache for it.
	-- Doing it after the cache is finished allows us to still prevent the coordinates
	-- on relative objects and npcs from getting cached to the parent mapID.
	local originalMaps = group.maps;
	local originalMapID = group.mapID or (originalMaps and originalMaps[1]);
	if originalMapID then
		-- Generate a new unique mapID (negative)
		local mapID = nextCustomMapID;
		nextCustomMapID = nextCustomMapID - 1;
		if originalMaps then
			if group.mapID then
				originalMaps[#originalMaps + 1] = mapID
			else
				group.mapID = nil;
			end
		else
			group.maps = {mapID};
		end

		-- Manually assign the name of this map since it is not a real mapID.
		CacheField(group, "mapID", mapID);
		L.MAP_ID_TO_ZONE_TEXT[mapID] = group.text

		-- Remap the original mapID to the new mapID when it encounters any of these artIDs.
		local artIDs = MapRemapping[originalMapID].artIDs;
		for i=1,#value do
			artIDs[value[i]] = mapID;
		end

		-- Uncache the original mapID
		local mapIDCache = currentCache.mapID;
		mapIDCache = mapIDCache[originalMapID];
		for i=#mapIDCache,1,-1 do
			if mapIDCache[i] == group then
				tremove(mapIDCache, i)
				break;
			end
		end
	end
end
local function zoneTextAreasRunner(group, value)
	local mapID = group.mapID;
	if not mapID then
		-- Generate a new unique mapID (negative)
		mapID = nextCustomMapID;
		nextCustomMapID = nextCustomMapID - 1;
		local maps = group.maps
		if maps then maps[#maps + 1] = mapID
		else group.maps = {mapID} end

		-- Manually assign the name of this map since it is not a real mapID.
		CacheField(group, "mapID", mapID);
	end

	-- Use the localizer to force the minilist to display this as if it was a map file.
	local name = C_Map_GetAreaInfo(value[1]);
	if name then L.MAP_ID_TO_ZONE_TEXT[mapID] = name end

	-- Remap the original mapID to the new mapID when it encounters any of these artIDs.
	local mapIDs, info = {}, nil;
	local coords = group.coords
	if coords then
		for _,parentMapID in EachCoordMap(coords) do
			if not mapIDs[parentMapID] then
				mapIDs[parentMapID] = 1;
				info = C_Map_GetMapInfo(parentMapID);
				if info and info.parentMapID then
					mapIDs[info.parentMapID] = 1;
				end
			end
		end
	else
		local parentMapID = app.GetRelativeValue(group.parent, "mapID");
		if parentMapID then
			mapIDs[parentMapID] = 1;
			info = C_Map_GetMapInfo(parentMapID);
			if info and info.parentMapID then
				mapIDs[info.parentMapID] = 1;
			end
		end
	end
	local maps = group.maps
	if maps then
		local parentMapID
		for i=1,#maps do
			parentMapID = maps[i]
			if not mapIDs[parentMapID] then
				mapIDs[parentMapID] = 1;
				info = C_Map_GetMapInfo(parentMapID);
				if info and info.parentMapID then
					mapIDs[info.parentMapID] = 1;
				end
			end
		end
	end
	for parentMapID,_ in next,mapIDs do
		local areaIDs = MapRemapping[parentMapID].areaIDs;
		for i=1,#value do
			areaIDs[value[i]] = mapID;
		end
	end
end
local function zoneTextNamesRunner(group, value)
	local mapID = group.mapID;
	if not mapID then
		-- Generate a new unique mapID (negative)
		mapID = nextCustomMapID;
		nextCustomMapID = nextCustomMapID - 1;
		local maps = group.maps
		if maps then maps[#maps + 1] = mapID
		else group.maps = {mapID} end

		-- Manually assign the name of this map since it is not a real mapID.
		CacheField(group, "mapID", mapID);
	end

	-- Remap the original mapID to the new mapID when it encounters any of these artIDs.
	if group.coords then
		for _,originalMapID in EachCoordMap(group.coords) do
			local names = MapRemapping[originalMapID].names;
			for i=1,#value do
				names[value[i]] = mapID;
			end
		end
	else
		local originalMapID = app.GetRelativeValue(group.parent, "mapID");
		if originalMapID then
			local names = MapRemapping[originalMapID].names;
			for i=1,#value do
				names[value[i]] = mapID;
			end
		end
	end
end
local function zoneTextHeaderIDRunner(group, value)
	value = L.HEADER_NAMES[value]
	if value then zoneTextNamesRunner(group, { value }); end
end
app.MapRemapping = MapRemapping;

-- Localization Helpers
fieldConverters.instanceID = function(group, value)
	CacheField(group, "instanceID", value);
	if group.headerID then
		runners[#runners + 1] = function()
			zoneTextHeaderIDRunner(group, group.headerID);
		end
	end
end
fieldConverters.isContinent = function(group, value)
	runners[#runners + 1] = function()
		local mapID = group.mapID;
		if mapID then
			MapRemapping[mapID].isContinent = true;
		end
		local maps = group.maps;
		if maps then
			for i=1,#maps,1 do
				MapRemapping[maps[i]].isContinent = true;
			end
		end
	end
end
fieldConverters.zoneTextArtIDs = function(group, value)
	runners[#runners + 1] = function()
		zoneArtIDRunner(group, value);
	end
end
fieldConverters.zoneTextAreaID = function(group, value)
	runners[#runners + 1] = function()
		zoneTextAreasRunner(group, { value });
	end
end
fieldConverters.zoneTextAreaIDs = function(group, value)
	runners[#runners + 1] = function()
		zoneTextAreasRunner(group, value);
	end
end
fieldConverters.zoneTextNames = function(group, value)
	runners[#runners + 1] = function()
		zoneTextNamesRunner(group, value);
	end
end
end
do	-- ItemID Key Cache & CacheFields Scope
local cacheGroupForModItemID = {}
local function cacheItemID(group, value)
	CacheField(group, "itemID", value);
	cacheGroupForModItemID[#cacheGroupForModItemID + 1] = group
end
fieldConverters.itemID = cacheItemID;
fieldConverters.otherItemID = cacheItemID;
-- (also by its own field, like Toys: the Mount Mods window and its Dynamic Category list them by it)
fieldConverters.mountmodID = function(group, value)
	CacheField(group, "mountmodID", value);
	cacheItemID(group, value);
end
fieldConverters.heirloomID = cacheItemID;
fieldConverters.toyID = function(group, value)
	CacheField(group, "toyID", value);
	CacheField(group, "itemID", value);
end
fieldConverters.sourceID = function(group, value)
	CacheField(group, "sourceID", value);
end
-- fieldConverters.c_s = function(group, sourceIDs)
-- 	local __subcache = {parent=group}
-- 	group.__subcache = __subcache
-- 	for i=1,#sourceIDs do
-- 		CacheField(__subcache, "sourceID", sourceIDs[i])
-- 	end
-- 	group.c_s = nil
-- end

-- Now that we have the runners and post scripts, we can declare the CacheFields method.
--local GetTimePreciseSec = GetTimePreciseSec;
CacheFields = function(group, skipMapCaching, cacheName)
	-- app.PrintDebug("CacheFields",app:SearchLink(group),skipMapCaching,cacheName)
	if cacheName then
		return AllCaches[cacheName].CacheFields(group, skipMapCaching)
	end

	-- caching keeps state between groups, so a paused caching has to be finished before another one starts
	FinishPausedCacheFields()
	--local start = GetTimePreciseSec();
	allowMapCaching = not skipMapCaching
	_CacheFields(group);
	for i=1,#runners do
		if PauseCheck then PauseCheck() end
		runners[i]()
	end
	app.wipearray(runners);

	-- Execute Post Scripts
	-- Item Mod ID conversion for bonus IDs
	if #cacheGroupForModItemID > 0 then
		local modItemID,group
		-- app.PrintDebug("caching for modItemID",#cacheGroupForModItemID)
		for i=1,#cacheGroupForModItemID do
			if PauseCheck then PauseCheck() end
			group = cacheGroupForModItemID[i]
			modItemID = group.modItemID
			if modItemID then
				CacheField(group, "modItemID", modItemID)
				if modItemID ~= group.itemID then
					CacheField(group, "itemID", modItemID)
				end
			end
		end
		app.wipearray(cacheGroupForModItemID)
		-- app.PrintDebug("caching for modItemID done")
	end
	--print(("Cache Fields: %.3f %s"):format((GetTimePreciseSec() - start) * 1000, group.text));
	return group;
end
app.CacheFields = CacheFields;

-- Pausable CacheFields, to spread the caching of a lot of data over many frames.
-- Must be called inside a coroutine. 'check' is called once for each group about to be cached and may yield that
-- coroutine; resuming it continues the caching where it paused.
-- If anything else needs to cache fields while this is paused, the paused caching is finished first (without pausing).
local c_running, c_resume, c_status = coroutine.running, coroutine.resume, coroutine.status
local PausableCoroutine, PausableCheck
app.CacheFieldsPausable = function(group, check, skipMapCaching)
	local co = c_running()
	if not co then
		-- not in a coroutine, so it cannot pause
		return CacheFields(group, skipMapCaching)
	end
	-- (when this coroutine is being finished early, nothing is allowed to pause anymore)
	if PausableCoroutine ~= co then
		PausableCoroutine, PausableCheck = co, check
	end
	PauseCheck = PausableCheck
	CacheFields(group, skipMapCaching)
	PauseCheck = nil
	if PausableCheck then PausableCoroutine = nil end
	return group
end
FinishPausedCacheFields = function()
	local co = PausableCoroutine
	if not co or co == c_running() then return end
	-- app.PrintDebug("CacheFields: finishing the paused caching first")
	-- no check anymore: the rest of what that coroutine caches runs straight through
	PausableCheck, PauseCheck = nil, nil
	while PausableCoroutine == co and c_status(co) == "suspended" do
		local ok, err = c_resume(co)
		if not ok then
			PausableCoroutine = nil
			app.PrintError(err, "CacheFieldsPausable", co)
		end
	end
	PausableCoroutine = nil
end
end
do	-- FactionID Key Cache
local function cacheFactionID(group, id)
	CacheField(group, "factionID", id);
end
fieldConverters.factionID = cacheFactionID;
fieldConverters.maxReputation = function(group, value)
	cacheFactionID(group, value[1]);
end
fieldConverters.minReputation = function(group, value)
	cacheFactionID(group, value[1]);
end

-- we need special handling since the data in the 'otherQuestData' needs to cache against the 'group' not the other data itself
local IgnoredOtherFactionFields = {
	coords = true,
	maps = true,
	g = true,
};
local _converter
fieldConverters.otherQuestData = function(group, otherFactionData)
	-- if the other faction data was actually made into a Type, then cache it against itself
	if otherFactionData.__type then
		_CacheFields(otherFactionData)
	else
		for key,value in next,otherFactionData do
			_converter = fieldConverters[key]
			if _converter and not IgnoredOtherFactionFields[key] then
				_converter(group, value)
			end
		end
	end
end
end
do	-- Cost & Provider Key Cache (Creature, Object, Currency As Cost, Item As Cost, Spell as Cost)
-- Creature ID
local function cacheCreatureID(group, creatureID)
	if creatureID > 0 then
		CacheField(group, "creatureID", creatureID);
	end
end
local function cacheQuestStarterItem(group, qsItemID)
	CacheField(group, "itemIDAsCost", qsItemID);
	CacheField(group, "qItemID", qsItemID);
end
fieldConverters.creatureID = cacheCreatureID;
fieldConverters.npcID = cacheCreatureID;
fieldConverters.cr = cacheCreatureID;
fieldConverters.qg = cacheCreatureID;
fieldConverters.qs = cacheQuestStarterItem;
fieldConverters.crs = function(group, value)
	for i=1,#value do
		cacheCreatureID(group, value[i]);
	end
end
fieldConverters.qgs = function(group, value)
	for i=1,#value do
		cacheCreatureID(group, value[i]);
	end
end
fieldConverters.qss = function(group, value)
	for i=1,#value do
		cacheQuestStarterItem(group, value[i])
	end
end

-- Object ID
local function cacheObjectID(group, objectID)
	if group.__ignoreCaching then return end
	CacheField(group, "objectID", objectID);
end
if app.Debugging and app.Version == "[Git]" then
	cacheObjectID = function(group, objectID)
		if group.__ignoreCaching then return end
		if not app.ObjectNames[objectID] then
			app.report("Object Missing Name ", objectID);
			app.ObjectNames[objectID] = "Object #" .. objectID;
		end
		CacheField(group, "objectID", objectID);
	end
end
fieldConverters.objectID = cacheObjectID;

-- Providers Helper
local providerTypeConverters = {
	["n"] = cacheCreatureID,
	["o"] = cacheObjectID,
	["s"] = function(group, providerID)
		CacheField(group, "spellIDAsCost", providerID);
	end,
	["c"] = function(group, providerID)
		CacheField(group, "currencyIDAsCost", providerID);
	end,
	["i"] = cacheQuestStarterItem,
};
local function cacheProvider(group, provider)
	providerTypeConverters[provider[1]](group, provider[2]);
end
fieldConverters.providers = function(group, value)
	for i=1,#value do
		cacheProvider(group, value[i]);
	end
end

-- Cost & Currency
local type = type
local costTypeConverters = {
	["c"] = function(group, providerID)
		CacheField(group, "currencyIDAsCost", providerID);
	end,
	["i"] = function(group, providerID)
		CacheField(group, "itemIDAsCost", providerID);
	end,
	-- Do nothing, nothing to cache.
	["g"] = app.EmptyFunction
};
local function cacheCost(group, cost)
	costTypeConverters[cost[1]](group, cost[2]);
end
fieldConverters.cost = function(group, value)
	if type(value) == "table" then
		for i=1,#value do
			cacheCost(group, value[i]);
		end
	end
end
-- Attunements (requirements to enter, never costs): cache the groups so the Attunements window can find them,
-- and the attunement items so the Costs module keeps them visible until the character has one.
fieldConverters.attunement = function(group, value)
	CacheField(group, "attunement", true);
	for i=1,#value do
		local attunement = value[i];
		if attunement[1] == "i" then
			CacheField(group, "itemIDAsAttunement", attunement[2]);
		end
	end
end
fieldConverters.currencyID = function(group, value)
	CacheField(group, "currencyID", value);
end
end
do	-- AchievementID Key Cache
local function cacheAchievementID(group, value)
	CacheField(group, "achievementID", value);
end
fieldConverters.achievementID = cacheAchievementID;
fieldConverters.achID = cacheAchievementID;
fieldConverters.altAchID = cacheAchievementID;
fieldConverters.guildAchievementID = cacheAchievementID;
end
do	-- HeaderID Key Cache
-- CRIEVE NOTE: I'm not sure if this one super necessary, maybe only for debugging?
-- headerID is used by many pvp sub routine symlinks still
-- potentially could slap NPC providers on every group of Items sold by a given vendor and NPC Filler would just handle it
-- plus it would show the Source information for the Header
-- however it would be nice to somehow automate or batch the relationship between vendor NPCs and their provided groups
local function cacheHeaderID(group, headerID)
	CacheField(group, "headerID", headerID);
end
if app.Debugging and app.Version == "[Git]" then
	cacheHeaderID = function(group, headerID)
		if not group.type and not app.L.HEADER_NAMES[headerID] then
			app.report("Header Missing Name ", headerID);
			app.L.HEADER_NAMES[headerID] = "Header #" .. headerID;
		end
		CacheField(group, "headerID", headerID);
	end
end
fieldConverters.autoHeaderID = cacheHeaderID;
fieldConverters.headerID = cacheHeaderID;
end
do	-- QuestID Key Cache
local function cacheQuestID(group, questID)
	CacheField(group, "questID", questID);
end
fieldConverters.questID = cacheQuestID;
fieldConverters.questIDA = cacheQuestID;
fieldConverters.questIDH = cacheQuestID;
fieldConverters.nextQuests = function(group, value)
	for i=1,#value do
		CacheField(group, "nextQuests", value[i])
	end
end
fieldConverters.lc = function(group, value)
	for i=2,#value,2 do
		if value[i] == "questID" then
			CacheField(group, "nextQuests", value[i + 1])
		end
	end
end
fieldConverters.sourceQuest = function(group, value)
	CacheField(group, "sourceQuestID", value);
end
fieldConverters.sourceQuests = function(group, value)
	for i=1,#value do
		CacheField(group, "sourceQuestID", value[i]);
	end
end
--[[
-- CRIEVE NOTE: This might be something to cache to a different field some day.
fieldConverters.altQuests = function(group, value)
	for i=1,#value do
		cacheQuestID(group, value[i]);
	end
end
]]--
end
do	-- SpellID Key Cache
local function cacheSpellID(group, value)
	CacheField(group, "spellID", value);
end
fieldConverters.spellID = cacheSpellID;
fieldConverters.recipeID = function(group, value)
	CacheField(group, "recipeID", value);
	cacheSpellID(group, value);
end
fieldConverters.mountID = function(group, value)
	CacheField(group, "mountID", value);
	cacheSpellID(group, value);
end
end
do	-- SpeciesID Key Cache
-- This was considered for the Chopping Block,
-- but referenced in Achievement Data for Pre-Wrath Classic and Tooltips
-- also referenced by the Battle Pets Window Extension
fieldConverters.speciesID = function(group, value)
	CacheField(group, "speciesID", value);
end
end
do	-- Simple Key Cache
-- Move Keys to the Chopping Block after we've verified they aren't used by ATT calculations
-- User Searches should use a SearchForFieldRecursively call instead if a key is not cached.
-- Search using a RegEx for this:
-- ^(?=.*SearchForField)(?=.*artifactID).*$
-- ^(?=.*GetField)(?=.*artifactID).*$
-- ^(?=.*GetRawField)(?=.*artifactID).*$
-- ^(?=.*SearchForObject)(?=.*artifactID).*$
-- ^(?=.*CreateDynamicHeader)(?=.*artifactID).*$
-- "select",\s?"artifactID"

fieldConverters.catalystID = function(group, value)	-- Referenced in Modules/Catalyst
	CacheField(group, "catalystID", value);
end
fieldConverters.professionID = function(group, value)	-- Used in Tooltips > Summarize Things (AddContainsData)
	CacheField(group, "professionID", value);
end
fieldConverters.up = function(group, up)			-- Referenced in Modules/Upgrade
	CacheField(group, "up", up);
end
fieldConverters.poiIDs = function(group, value)		-- Referenced in World Quests Window
	for i=1,#value do
		CacheField(group, "poiID", value[i])
	end
end
fieldConverters.qi = function(group, value)
	CacheField(group, "qItemID", value);
end
fieldConverters.qis = function(group, value)		-- Referenced in Modules/Search
	for i=1,#value do
		CacheField(group, "qItemID", value[i])
	end
end
-- offeredDuring: the questID during which this quest is offered. Referenced in Classes/Quests (CheckFollowupQuests)
fieldConverters.offeredDuring = function(group, value)
	CacheField(group, "offeredDuring", value);
end
-- symselector will make it easier to select specific headers when many share the same ID without having to traverse huge grouping selections
fieldConverters.symselector = function(group, value)
	CacheField(group, "symselector", value);
end
-- Reverse lookup for symselector: caches each group whose sym selects a given symselector under 'symselectorRef',
-- so the groups which pull in a shared header (e.g. vendors selecting a vendor armor set) can be listed for it.
-- A sym which is exactly one 'select' does the same for any ID type, under '<field>Ref' (e.g. a container selecting
-- its contents by itemID is cached under 'itemIDRef' for each item), since it fills like a symlink and is a Source of
-- what it selects. Any further command could change what is selected, so only a lone 'select' counts.
-- A 'gather' command (from the gather() shortcut on gathering nodes) is cached the same way under '<field>GatherRef',
-- so gathering nodes can be shown or hidden on their own.
-- Referenced in Modules/Symlink (GetSymSelectorReferences, GetReferencesForGroup) and the Source Locations tooltip
fieldConverters.sym = function(group, value)
	local cmd, refField
	if #value == 1 then
		cmd = value[1]
		if type(cmd) == "table" and cmd[1] == "select" and cmd[2] then
			refField = cmd[2] .. "Ref"
			for j=3,#cmd do
				CacheField(group, refField, cmd[j]);
			end
			return
		end
	end
	for i=1,#value do
		cmd = value[i]
		if type(cmd) == "table" and cmd[2] then
			if cmd[1] == "gather" then
				refField = cmd[2] .. "GatherRef"
				for j=3,#cmd do
					CacheField(group, refField, cmd[j]);
				end
			elseif cmd[1] == "select" and cmd[2] == "symselector" then
				for j=3,#cmd do
					CacheField(group, "symselectorRef", cmd[j]);
				end
			end
		end
	end
end
end

do	-- Async Runner keys
local Runner = app.FunctionRunner
app.AddEventHandler("OnInit", function() Runner.Run() end)
local function CheckGroupSourceQuestsForUnlock(group)
	local sq, sqs = group.sourceQuest, group.sourceQuests
	if not sq and not sqs then return end	-- this should be verified by parser

	local IsQuestFlaggedCompleted = app.IsQuestFlaggedCompleted
	local req = group.sqreq or app.CountIDs(sq, sqs)
	for _,questID in app.EachID(sq, sqs) do
		if IsQuestFlaggedCompleted(questID) then
			req = req - 1
		end
	end
	if req <= 0 then
		app.AssignFieldValue(group, "u", nil)
	end
end
local ProviderTypeUnlocks = {
	i = function(id)
		return (app.WOWAPI.GetItemCount(id, true, nil, true, true) or 0) > 0
	end,
	n = app.EmptyFunction,
	o = app.EmptyFunction,
	s = function(id)
		return app.WOWAPI.IsSpellKnown(id)
	end,
}
local function CheckGroupProvidersForUnlock(group)
	local ps = group.providers
	if not ps then return end	-- this should be verified by parser

	local p
	local req = #ps
	for i=1,#ps do
		p = ps[i]
		if ProviderTypeUnlocks[p[1]](p[2]) then
			req = req - 1
		end
	end
	if req <= 0 then
		app.AssignFieldValue(group, "u", nil)
		app.DirectGroupUpdate(group)
	end
end
-- Removes the unobtainable marker from a group if the character has completed the necessary sourceQuests linked to the group
fieldConverters.u_sqs = function(group, value)
	Runner.Queue(CheckGroupSourceQuestsForUnlock, group)
	group.u_sqs = nil
end
-- Removes the unobtainable marker from a group if the character has available all the providers linked to the group
fieldConverters.u_providers = function(group, value)
	Runner.Queue(CheckGroupProvidersForUnlock, group)
	group.u_providers = nil
end
end
--[[
do	-- Chopping Block
fieldConverters.achievementCategoryID = function(group, value)
	CacheField(group, "achievementCategoryID", value);
end
fieldConverters.heirloomUnlockID = function(group, value)
	CacheField(group, "heirloomUnlockID", value);
end
fieldConverters.raceID = function(group, value)
	CacheField(group, "raceID", value);
end
fieldConverters.sourceAchievements = function(group, value)
	for i=1,#value do
		CacheField(group, "sourceAchievementID", value[i]);
	end
end

-- The tradeskill windows use a recursive build function rather than this
fieldConverters.requireSkill = function(group, value)
	CacheField(group, "requireSkill", value);
end
end
]]--

-- Performance Tracking for Caching
if app.__perf then
	app.__perf.CaptureTable(fieldConverters, "CacheFields");
end
setmetatable(fieldConverters, {
	__index = function(t, key)
		--print("Ignoring Field Cache: ", key);
		t[key] = false;
		return false;
	end,
});
end
