-- Table Lib
local _, app = ...;

-- Dependencies

-- Concepts:
-- Encapsulates the functionality concerning consistent and complex operations on Lua Tables

-- Global locals
local pairs, select, table_concat,next,type,math_floor
	= pairs, select, table.concat,next,type,math.floor

-- App locals

-- ID Fields
-- A Thing with a single ID of one of these has it as a plain number in the field on the left, so that it doesn't need a
-- table. With more it has a list of them in the field on the right. The Parser picks which one to write.
-- Code which adds IDs while playing can use the list for a single ID as well. The list counts when both are there.
-- Read them with the functions below: they take the values of both fields, and either can be nil.
app.SINGLE_ID_FIELDS = {
	cr = "crs",
	qg = "qgs",
	qi = "qis",
	qs = "qss",
	sourceQuest = "sourceQuests",
};
local function NextID(ids, i)
	i = i + 1;
	if type(ids) == "number" then
		if i == 1 then return i, ids; end
	else
		local id = ids[i];
		if id then return i, id; end
	end
end
local NO_IDS = {};
-- Iterates every ID, without making any tables:
--	for i,creatureID in app.EachID(group.cr, group.crs) do
app.EachID = function(id, ids)
	return NextID, ids or id or NO_IDS, 0;
end
-- The number of IDs
app.CountIDs = function(id, ids)
	return ids and #ids or id and 1 or 0;
end
-- The first ID, or nil without any
app.FirstID = function(id, ids)
	if ids then return ids[1]; end
	return id;
end
-- All of the IDs in a new list, or nil without any
app.ListIDs = function(id, ids)
	if not ids then return id and { id } or nil; end
	if #ids == 0 then return; end
	local list = {};
	for i=1,#ids do list[i] = ids[i]; end
	return list;
end

-- Coordinates
-- 'coords' holds every point of a Thing, whatever map it is on. The Parser writes a point as one number,
-- 'mapID * 1e10 + x * 1e7 + y * 100' (x and y with 2 decimals, 5 digits each): { 51.84, 48.53 } on map 2393 is
-- 2393 05184 04853. A single point is the number itself, more are a list of them, sorted by map.
-- Points made while playing, and those a number can't hold (negative or more precise), are { x, y, mapID } in a list.
-- Always read them with the functions below.
local function NextCoord(coords, i)
	i = i + 1;
	local point;
	if type(coords) ~= "number" then
		point = coords[i];
		if not point then return; end
	elseif i == 1 then
		point = coords;
	else
		return;
	end
	if type(point) == "number" then
		local xy = point % 1e10;
		local y = xy % 1e5;
		return i, (xy - y) / 1e7, y / 100, (point - xy) / 1e10;
	end
	return i, point[1], point[2], point[3];
end
local function MapOfPoint(point)
	return type(point) == "number" and math_floor(point / 1e10) or point[3];
end
local function NextCoordMap(coords, i)
	if type(coords) == "number" then
		if i == 0 then return 1, math_floor(coords / 1e10); end
		return;
	end
	local mapID, listed;
	for index=i+1,#coords do
		mapID = MapOfPoint(coords[index]);
		listed = nil;
		-- the points of a map are usually next to each other, so look backwards
		for j=index-1,1,-1 do
			if MapOfPoint(coords[j]) == mapID then
				listed = true;
				break;
			end
		end
		if not listed then return index, mapID; end
	end
end
-- Iterates every point, without making any tables:
--	for _,x,y,mapID in app.EachCoord(group.coords) do
app.EachCoord = function(coords)
	return NextCoord, coords, 0;
end
-- Iterates the maps which have a point, each of them once:
--	for _,mapID in app.EachCoordMap(group.coords) do
app.EachCoordMap = function(coords)
	return NextCoordMap, coords, 0;
end
-- Whether any of the points is on the map
app.HasCoordOnMap = function(coords, mapID)
	if not mapID then return; end
	if type(coords) == "number" then
		return math_floor(coords / 1e10) == mapID;
	end
	for i=1,#coords do
		if MapOfPoint(coords[i]) == mapID then return true; end
	end
end
-- Adds the points to a list, as they are stored. The points themselves are not copied.
app.AppendCoords = function(list, coords)
	if type(coords) == "number" then
		list[#list + 1] = coords;
	else
		for i=1,#coords do
			list[#list + 1] = coords[i];
		end
	end
	return list;
end
-- Converts points by map, { [mapID] = { { x, y }, ... } } (what the source files and the exploration harvest use),
-- to the format of 'coords', and back
app.CoordsFromMaps = function(byMap)
	local coords = {};
	for mapID,points in pairs(byMap) do
		for i=1,#points do
			coords[#coords + 1] = { points[i][1], points[i][2], mapID };
		end
	end
	return coords;
end
app.CoordsByMap = function(coords)
	local byMap = {};
	for _,x,y,mapID in NextCoord,coords,0 do
		local points = byMap[mapID];
		if not points then
			points = {};
			byMap[mapID] = points;
		end
		points[#points + 1] = { x, y };
	end
	return byMap;
end

-- Module locals
app.contains = function(arr, value)
	local count = #arr;
	for i=1,count,1 do
		if arr[i] == value then return true; end
	end
end
app.containsAny = function(arr, arr2)
	local count, otherCount = #arr, #arr2;
	for i=1,count,1 do
		local a = arr[i];
		for j=1,otherCount,1 do
			if a == arr2[j] then return true; end
		end
	end
end
app.containsValue = function(dict, value)
	for _,value2 in next,dict do
		if value2 == value then return true; end
	end
end
app.containsAnyKey = function(dict, arr)
	local count = #arr
	local k
	for j=1,count do
		k = arr[j]
		if dict[k] ~= nil then return k end
	end
end
app.indexOf = function(arr, value)
	local count = #arr;
	for i=1,count,1 do
		if arr[i] == value then return i; end
	end
end
-- Simply wipes the array portion of a table
-- NOTE: compared to base wipe() this is giga-fast
app.wipearray = function(t)
	for i=1,#t do t[i] = nil end
end
-- Performs table.concat(tbl, sep, i, j) on the given table, but uses the specified field of table values if provided,
-- with a default fallback value if the field does not exist on the table entry
app.TableConcat = function(tbl, field, def, sep, i, j)
	if tbl then
		sep = sep or ""
		if field then
			local tblvals = {};
			for i=1,#tbl do
				tblvals[#tblvals + 1] = tbl[i][field] or def
			end
			return table_concat(tblvals, sep, i, j);
		else
			return table_concat(tbl, sep, i, j);
		end
	end
	return "";
end
-- Performs table.concat(tbl, sep, i, j) on the given array, but safely handles concat manually if any values are secrets
-- Currently table.concat will throw an exception if tbl contains any secrets values, but repeated use of .. is acceptable
app.TableConcatWithSecrets = function(tbl, sep, i, j)
	if tbl then
		sep = sep or ""
		-- testing /dump ATTC.TableConcatWithSecrets({secretwrap(1,2,3)}," : ")
		if issecrettable(tbl) then
			app.PrintDebug("table is secret??")
			app.PrintTable(tbl)
		else
			-- if any value is a secret, table.concat fails
			local issecret
			local issecretvalue = issecretvalue
			for i=1,#tbl do
				if issecretvalue(tbl[i]) then
					issecret = true
					break
				end
			end
			if issecret then
				local s = ""
				local c = #tbl
				if c == 0 then return s end
				if c == 1 then return tbl[1] end
				local last = tbl[c]
				c = c - 1
				for i=1,c do
					s = s..tbl[i]..sep
				end
				s = s..last
				return s
			else
				return table_concat(tbl, sep, i, j)
			end
		end
	end
	return ""
end
-- Concats all the key/value pairs in the table into a string
app.StringifyTable = function(tbl, sep)
	if tbl then
		local tostring = tostring
		sep = sep or ""
		local tblvals = {};
		for k,v in pairs(tbl) do
			tblvals[#tblvals + 1] = k..":"..tostring(tbl[k])
		end
		return table_concat(tblvals, sep)
	end
	return "";
end
-- Allows efficiently appending the content of multiple arrays (in sequence) onto the end of the provided array, or new empty array
app.ArrayAppend = function(a1, ...)
	local arrs = select("#", ...);
	if arrs > 0 then
		a1 = a1 or {};
		local a
		for n=1,arrs do
			a = select(n, ...);
			if a then
				for ai=1,#a do
					a1[#a1 + 1] = a[ai];
				end
			end
		end
	end
	return a1;
end
-- Allows efficiently appending the unique content of multiple arrays (in sequence) onto the end of the provided array, or new empty array
app.ArrayAppendDistinct = function(a1, ...)
	local arrs = select("#", ...)
	if arrs > 0 then
		a1 = a1 or {}
		-- either simply use contains checks for small counts or a temp hash table check
		if #a1 > 200 then
			local h = {}
			for i=1,#a1 do
				h[a1[i]] = true
			end
			local a, b
			for n=1,arrs do
				a = select(n, ...)
				if a then
					for ai=1,#a do
						b = a[ai]
						if not h[b] then
							h[b] = true
							a1[#a1 + 1] = b
						end
					end
				end
			end
		else
			local a, b
			local contains = app.contains
			for n=1,arrs do
				a = select(n, ...)
				if a then
					for ai=1,#a do
						b = a[ai]
						if not contains(a1, b) then
							a1[#a1 + 1] = a[ai]
						end
					end
				end
			end
		end
	end
	return a1
end
-- Allows for returning a reversed array. Will do nothing for un-ordered tables or tables with a single entry
app.ReverseOrder = function(a)
	if a and a[1] and a[2] then
		local b, n, j = {}, #a, 1;
		for i=n,1,-1 do
			b[j] = a[i];
			j = j + 1;
		end
		return b;
	end
	return a;
end
-- Returns true if the two tables have any difference in assigned keys
app.TableKeyDiff = function(a,b)
	if not a then
		if b then return true end
		return
	elseif not b then
		if a then return true end
		return
	end
	-- Check keys in a that are missing in b
	for k in next,a do
		if b[k] == nil then
			return true
		end
	end

	-- Check keys in b that are missing in a
	for k in next,b do
		if a[k] == nil then
			return true
		end
	end
end
-- Returns true if the two tables do not have any key-based differences
app.TablesIdentical = function(a, b)
	if type(a) ~= "table" or type(b) ~= "table" then return end
	if a == b then return true end

	for k, va in next,a do
		if b[k] ~= va then return end
	end
	for k, vb in next,b do
		if a[k] ~= vb then return end
	end

	return true
end
app.CountTable = function(a)
	if type(a) ~= "table" then return -1 end

	local c = 0
	for _ in next,a do
		c = c + 1
	end
	return c
end
app.UnpackTable = function(t,withKeys)
	local tmp = {}
	local tostring = tostring
	if withKeys then
		for k,v in next,t do
			tmp[#tmp+1] = tostring(k)..":"..tostring(v)
		end
	else
		for _,v in next,t do
			tmp[#tmp+1] = v
		end
	end
	return unpack(tmp)
end
