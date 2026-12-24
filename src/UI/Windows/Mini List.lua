-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local ipairs, pairs, setmetatable, tinsert, math_floor, wipe
	= ipairs, pairs, setmetatable, tinsert, math.floor, wipe;
local C_Map_GetMapInfo,GetRealZoneText, GetSubZoneText, IsInInstance
	= C_Map.GetMapInfo,GetRealZoneText, GetSubZoneText, IsInInstance;
local rawget, rawset, tonumber, debugprofilestop, GetTimePreciseSec
	= rawget, rawset, tonumber, debugprofilestop, GetTimePreciseSec
local c_create, c_yield, c_resume, c_status
	= coroutine.create, coroutine.yield, coroutine.resume, coroutine.status
local contains = app.contains
local wipearray, CreateObject, MergeObject, MergeProperties, NestObjects, IsQuestFlaggedCompleted
	= app.wipearray, app.__CreateObject, app.MergeObject, app.MergeProperties, app.NestObjects, app.IsQuestFlaggedCompleted
local GetRelativeGroup = app.GetRelativeGroup;

-- Discord Error Reporting
local function BuildDiscordMapInfoTable(id, mapInfo)
	-- Builds a table to be used in the SetupReportDialog to display text which is copied into Discord for player reports
	mapInfo = mapInfo or C_Map_GetMapInfo(id)
	local info = {
		id and ("UiMapID:"..id.." ("..(mapInfo.name or ("Map ID #" .. id))..")") or "UiMapID:??",
		"real-name:"..(GetRealZoneText() or "?"),
		"sub-name:"..(GetSubZoneText() or "?"),
	};

	local mapID = mapInfo.parentMapID
	while mapID do
		mapInfo = C_Map_GetMapInfo(mapID)
		if mapInfo then
			info[#info+1] = "> parentMapID:"..mapID.." ("..(mapInfo.name or "??")..")"
			mapID = mapInfo.parentMapID;
		else break
		end
	end

	if app.GameBuildVersion >= 100000 then	-- Only include this after Dragonflight
		local acctUnlocks = {
			IsQuestFlaggedCompleted(72366) and "DF_CA" or "N",	-- Dragonflight Campaign Complete
			IsQuestFlaggedCompleted(75658) and "DF_ZC" or "N",	-- Dragonflight Zaralek Caverns Complete
			IsQuestFlaggedCompleted(79573) and "WW_CA" or "N",	-- The War Within Campaign Complete
		}
		tinsert(info, "unlocks:"..app.TableConcat(acctUnlocks, nil, nil, "/"))
	end
	tinsert(info, "lq:"..(app.TableConcat(app.MostRecentQuestTurnIns or app.EmptyTable, nil, nil, "<") or ""));

	local inInstance, instanceType = IsInInstance()
	info[#info+1] = "instance:"..(inInstance and "true" or "false")..":"..(instanceType or "")
	return info
end
local function ShowDiscordReportPopupForMapID(mapID)
	app.report("No data found for this Location!", app.UnpackTable(BuildDiscordMapInfoTable(mapID)))
end

-- Retail Style Mini List
-- local C_Map_GetMapChildrenInfo = C_Map.GetMapChildrenInfo;
-- Wraps a given object such that it can act as an unfiltered Header of the base group
local CreateWrapVisualHeader = app.CreateVisualHeaderWithGroups
-- Timing (see lib/Timing): which part of showing another zone takes how long
local function TimingBegin()
	local Timing = app.Timing
	return Timing and Timing.Enabled and Timing.Begin()
end
local function TimingEnd(name, started)
	if started then app.Timing.End(name, started) end
end
-- Returns the consolidated data format for the next header level
-- Headers are forced not collectible, and will have their content sorted, and can be copied from the existing Source header
local function CreateHeaderData(mapID, group, header)
	-- copy an uncollectible version of the existing header
	if header then
		-- special case for Difficulty headers, need to be actual difficulty groups to merge properly with any existing
		if header.difficultyID then
			header = CreateObject(header, true)
			header.g = { group }
			return header
		end
		-- special case for Map auto-headers, ignore re-nesting a Map header of the current Map
		if header.type == "m" and header.keyval == mapID then
			return group
		end
		header = CreateWrapVisualHeader(header, {group})
		header.SortType = "Global"
		return header
	else
		return { g = { group }, ["collectible"] = false, SortType = "Global" };
	end
end
-- set of keys for headers which can be nested in the minilist automatically, but not confined to a direct top header
local subGroupKeys = {
	"filterID",
	"professionID",
	"raceID",
	"eventID",
	"instanceID",
	"achievementID",
};
-- set of keys for headers which can be nested in the minilist within an Instance automatically, but not confined to a direct top header
local subGroupInstanceKeys = {
	"filterID",
	"professionID",
	"raceID",
	"eventID",
	"achievementID",
};
-- special headers which should always group by top-level for location-based visibility rather than by categorization
local TopLevelHeaders = {
	[app.HeaderConstants.RARES] = true,
}
-- Headers possible in a hierarchy that should just be ignored
local ignoredHeaders = app.HeaderData.IGNOREINMINILIST or app.EmptyTable;
local groups, nested, headerKeys, difficultyGroup, nextParent, headerID, topheader, isInInstance, instanceType
local rootGroups, mapGroups = {}, {};
-- TODO -- For now these have to be different. I don't know if __CreateObject works for all Classic scenarios due to explicit key checks
-- but CloneClassInstance doesn't properly clone the data in a way that cleanly represents the desired Minilist data
-- Hopefully can reconcile this more after Phase 1 of window consolidation
local DataCloner = (app.IsRetail or app.IsForever) and app.__CreateObject or app.CloneClassInstance
-- Building the data of a zone takes a while (most of it creating the objects), so the Mini List builds it inside of
-- a coroutine which is continued each frame (see StartBuild). 'AsyncPause' is only set while that coroutine is
-- running: it yields once its time for the frame is up. (true: now, whatever the time: a long step follows)
local AsyncPause
-- Returns whether map 'id' has an instance or map group which isn't one of 'results', the groups found for another map
-- e.g. the old raid Zul'Gurub is on maps 233 and 337, but the dungeon which replaced it only on 337
local function HasOtherRootGroups(id, results)
	local others = app.SearchForField("UiMapID", id)
	local other
	for i=1,#others do
		other = others[i]
		if (other.instanceID or other.key == "UiMapID") and not contains(results, other) then
			return true
		end
	end
end
local BuildMapData
local RetailMapDataStyleMetatable = {
	-- (not weak: a list is kept until it wasn't shown for a while, see ReleaseUnusedMapData)
	__index = function(cachedMapData, mapID)
		-- Asked for in one go (e.g. by another addon) while one is being built over frames: both use the same
		-- locals of this file, so that one is dropped, and started over by its next step
		if app.DropMiniListBuild then app.DropMiniListBuild() end
		return BuildMapData(cachedMapData, mapID)
	end,
};
BuildMapData = function(cachedMapData, mapID)
	do
		if not mapID then
			app.print("Invalid mapID for MiniList cache!",mapID)
			return
		end
		local mapData, cacheIDs;

		-- Get all results for this map
		local results = app.SearchForField("UiMapID", mapID)
		-- app.PrintDebug("RetailMapDataStyleMetatable.results",mapID,results and #results)
		if results and #results > 0 then
			-- I tend to like this way of finding sub-maps, but it does mean we rely on Blizzard and get whatever maps they happen to claim
			-- are children of a given map... sometimes has weird results like scenarios during quests being considered children in
			-- other zones. Since it can give us special top-level maps (Anniversary AV) also as children of other top-level maps (Hillsbarad)
			-- we would need to filter the results and add them properly into the results below via sub-groups if they are maps themselves
			-- local submapinfos = ArrayAppend(C_Map_GetMapChildrenInfo(mapID, 5), C_Map_GetMapChildrenInfo(mapID, 6))
			-- if submapinfos then
				-- for _,mapInfo in ipairs(submapinfos) do
					-- subresults = app.SearchForField("UiMapID", mapInfo.mapID)
					-- app.PrintDebug("Adding Sub-Map Results:",mapInfo.mapID,mapInfo.mapType,#subresults)
					-- results = ArrayAppend(results, subresults)
				-- end
			-- end
			-- See if there are any sub-maps we should also include by way of the 'maps' field on the 'real' map for this id
			local rootMap, result, altrootmap
			for i=1,#results do
				result = results[i]
				if result.key == "UiMapID" then
					if result.UiMapID == mapID then
						-- app.PrintDebug("Found Root Map Result:",mapID,app:SearchLink(result))
						rootMap = result
						break
					else
						-- app.PrintDebug("Found Alt-Root Map Result:",result.UiMapID,app:SearchLink(result))
						altrootmap = result
					end
				end
			end
			-- in case we enter a sub-map without hitting the root map first (i.e. reload in a cave, certain delve maps, etc.)
			if altrootmap and not rootMap then
				-- make sure to add the results for the root map
				results = app.ArrayAppendDistinct(results, app.SearchForField("UiMapID", altrootmap.UiMapID))
				rootMap = altrootmap
			end
			local rootMaps = rootMap and rootMap.maps
			if rootMaps then
				local subresults, subMapID
				for i=1,#rootMaps do
					subMapID = rootMaps[i]
					if subMapID ~= mapID then
						subresults = app.SearchForField("UiMapID", subMapID)
						-- app.PrintDebug("Adding Sub-Map Results:",subMapID,#subresults)
						results = app.ArrayAppendDistinct(results, subresults)
					end
				end
			end
			-- Simplify the returned groups
			wipearray(rootGroups);
			wipearray(mapGroups);
			local currentMaps = {[mapID] = true};
			isInInstance, instanceType = IsInInstance();
			-- don't act like an Instance Minilist in Neighborhood or Player housing
			if isInInstance and (instanceType == "neighborhood" or instanceType == "interior") then
				isInInstance = nil
			end
			headerKeys = isInInstance and subGroupInstanceKeys or subGroupKeys;
			-- outside of instances, Things of a dungeon or raid can go under this map's own headers instead of
			-- Dungeons & Raids > the instance
			local mergeInstances = not isInInstance and app.Settings:GetTooltipSetting("MiniList:MergeInstances")
			local drHeaderID = mergeInstances and rawget(app.HeaderConstants, "DUNGEONS_AND_RAIDS")
			local group, groupmapID, groupmaps
			-- split search results by whether they represent the 'root' of the minilist or some other mapped content
			for i=1,#results do
				if AsyncPause then AsyncPause() end
				-- do not use any raw Source groups in the final list
				group = DataCloner(results[i])
				groupmapID = group.UiMapID
				groupmaps = group.maps
				-- Instance/Map/Class/Header(of current map) groups are allowed as root of minilist
				if (group.instanceID or (groupmapID and (group.key == "UiMapID" or (group.headerID and groupmapID == mapID))) or group.key == "classID")
					-- and actually match this minilist...
					-- only if this group mapID matches the minilist mapID directly or by maps
					and (groupmapID == mapID or (groupmaps and contains(groupmaps, mapID))) then
					rootGroups[#rootGroups + 1] = group
				else
					mapGroups[#mapGroups + 1] = group
				end
			end
			groups = {};
			mapData = { UiMapID = mapID, g = groups }

			-- first merge all root groups into the list
			local groupMaps
			for i=1,#rootGroups do
				group = rootGroups[i]
				if group.UiMapID then
					currentMaps[group.UiMapID] = true
				end
				groupMaps = group.maps
				if groupMaps then
					for i=1,#groupMaps do
						currentMaps[groupMaps[i]] = true;
					end
				end
				-- app.PrintDebug("Merge as Root",group.hash)
				MergeProperties(mapData, group, true);
				NestObjects(mapData, group.g);
			end
			-- also some situations may merge the root from 2+ locations and may disrupt filtering based on the determined final sourceParent
			if #rootGroups > 1 then
				app.AssignFieldValue(mapData, "sourceParent", nil)
			end
			local externalMaps = {}
			-- then merge all mapped groups into the list
			for i=1,#mapGroups do
				if AsyncPause then AsyncPause() end
				group = mapGroups[i]
				-- app.PrintDebug("Mapping:",app:SearchLink(group))
				nested = nil;
				difficultyGroup = nil
				topheader = nil

				-- Get the header chain for the group
				nextParent = group.parent;

				-- Cache the difficultyGroup, if there is one and we are in an actual instance where the group is being mapped
				if isInInstance then
					difficultyGroup = GetRelativeGroup(nextParent, "difficultyID")
					-- app.PrintDebug("difficultyGroup:",app:SearchLink(difficultyGroup))
				end

				-- Building the header chain for each mapped Thing
				while nextParent do
					headerID = nextParent.headerID
					if mergeInstances and (nextParent.instanceID or (drHeaderID and headerID == drHeaderID)) then
						-- skipped: no instance or Dungeons & Raids header for it
					elseif headerID then
						-- all Headers implicitly are allowed as visual headers in minilist unless explicitly ignored
						if not ignoredHeaders[headerID] then
							-- top-headers get special treatment in that they will become the topheader for the nesting
							if not topheader and TopLevelHeaders[headerID] then
								topheader = nextParent
							else
								group = CreateHeaderData(mapID, group, nextParent)
								nested = true
							end
						end
					elseif nextParent.isMinilistHeader then
						group = CreateHeaderData(mapID, group, nextParent);
						nested = true;
					else
						for i=1,#headerKeys do
							if nextParent[headerKeys[i]] then
								-- create the specified group Type header
								group = CreateHeaderData(mapID, group, nextParent);
								nested = true;
								break;
							end
						end
					end
					nextParent = nextParent.parent;
					-- skip the difficultyGroup we found if any
					if difficultyGroup and nextParent == difficultyGroup then
						nextParent = nextParent.parent
					end
				end

				-- really really special cases...
				-- Battle Pets get an additional raw Filter nesting
				if not nested and group.key == "speciesID" then
					group = app.CreateFilter(101, CreateHeaderData(mapID, group));
				end

				-- Nest the topheader if any at the end
				if topheader then
					group = CreateHeaderData(mapID, group, topheader)
				end

				-- If relative to a difficultyGroup, then merge it into one.
				if difficultyGroup then
					group = CreateHeaderData(mapID, group, difficultyGroup);
					-- remove the name sorttype from the difficulty-based header
					group.SortType = nil
					-- link the difficulty group to the current window header so that it assumes its expected hash
					group.parent = mapData
					group.sourceParent = nil
				end

				-- If we're trying to map in another 'map', nest it into a special group for external maps
				if group.instanceID or group.UiMapID then
					externalMaps[#externalMaps + 1] = group
					group = nil
				end
				if group then
					-- app.PrintDebug("Merge as Mapped:",app:SearchLink(group))
					MergeObject(groups, group)
				end
			end

			-- Nest our external maps into a special header to reduce minilist header spam
			if #externalMaps > 0 then
				if app.Settings:GetTooltipSetting("MiniList:MergeRemoteZones") then
					-- or merge what each external map holds into this map's own headers (Quests, Factions, ...)
					local external, eg
					for i=1,#externalMaps do
						external = externalMaps[i]
						eg = external.g
						if eg and #eg > 0 then
							for j=1,#eg do
								MergeObject(groups, eg[j])
							end
						else
							MergeObject(groups, external)
						end
					end
				else
					local externalMapHeader = app.CreateCustomHeader(app.HeaderConstants.REMOTE_ZONES, {external=true})
					externalMapHeader.SortType = "Global";
					NestObjects(externalMapHeader, externalMaps)
					MergeObject(groups, externalMapHeader)
				end
			end

			if #rootGroups == 0 then
				-- if only one group in the map root, then shift it up as the map root instead
				local mapG = mapData.g;
				if #mapG == 1 then
					local topGroup = mapG[1]
					if not topGroup.external
						-- only shift up certain group types
						and (topGroup.instanceID or topGroup.classID or topGroup.UiMapID or topGroup.headerID)
					then
						mapData.g = nil;
						-- don't persist the parent links since this will now be a minilist root
						topGroup.parent = nil
						topGroup.sourceParent = nil
						MergeProperties(mapData, topGroup, true);
						NestObjects(mapData, topGroup.g);
					end
				else
					app.PrintDebug("No root Map groups!",mapID)
				end
			end

			if mapData.instanceID then
				mapData = app.CreateInstance(mapData.instanceID, mapData);
			else
				if mapData.classID then
					mapData = app.CreateCharacterClass(mapData.classID, mapData);
				elseif mapData.headerID then
					if mapData.headerID > 0 then
						mapData = app.CreateHeader(mapData.headerID, mapData)
					else
						mapData = app.CreateCustomHeader(mapData.headerID, mapData)
					end
				else
					mapData = app.CreateMap(mapData.UiMapID, mapData);
				end
				-- sort top level by name if not in an instance
				mapData.SortType = "Global";
			end

			-- Cache all of the Current Maps with the same data (e.g. the floors of an instance), except for a map which
			-- has more than what was found for this one: that one is built by itself once it is needed
			-- (kept only once the list is complete, see the end of this function)
			cacheIDs = {};
			for id,_ in pairs(currentMaps) do
				if id == mapID or not HasOtherRootGroups(id, results) then
					cacheIDs[#cacheIDs + 1] = id;
				end
			end
		else
			-- If we don't have any data cached for this mapID and it exists in game, report it to the chat window.
			local mapInfo = C_Map_GetMapInfo(mapID);
			if mapInfo then
				-- only report for mapIDs which actually exist
				ShowDiscordReportPopupForMapID(mapID);
			end
			mapData = app.CreateMap(mapID, {
				["name"] = L.MINI_LIST .. " [" .. mapID .. "]",
				["icon"] = 237385,
				["description"] = L.MINI_LIST_DESC,
				["visible"] = true,
				["g"] = {
					app.CreateRawText(L.UPDATE_LOCATION_NOW, {
						["icon"] = 134269,
						["description"] = L.UPDATE_LOCATION_NOW_DESC,
						["OnClick"] = function(row, button)
							app.LocationTrigger();
							return true;
						end,
						["OnUpdate"] = app.AlwaysShowUpdate,
					}),
				},
			});
			cacheIDs = { mapID };
		end
		-- The locals of this file which the build worked with still refer to what it made: the copies in 'rootGroups'
		-- and 'mapGroups' are inside of the list now, and each leads to the whole list through its 'parent'. Left as
		-- they are, the list which was built last stayed in memory after it was released, until the next build
		wipearray(rootGroups);
		wipearray(mapGroups);
		groups, nested, difficultyGroup, nextParent, topheader = nil, nil, nil, nil, nil
		if AsyncPause then AsyncPause(true) end
		app.AssignChildren(mapData);
		mapData._lastshown = GetTimePreciseSec()
		mapData._firstshow = true
		-- The list is only kept for its maps now that it is complete. A build over frames can be given up at any of its
		-- pauses (the map changed again, or another build restarted it): a list kept before the last pause stayed
		-- without its parents and '_lastshown' then, and showing that map again failed in TrySwapFromCache
		for i=1,#cacheIDs do
			cachedMapData[cacheIDs[i]] = mapData;
		end
		-- (for '/att memory': how many of the lists which were built are still in memory, kept here or not)
		if app.Memory then app.Memory.Track("Mini List built", mapData) end
		-- app.PrintDebug("Built new map data for",mapID)
		return mapData;
	end
end

-- Shared Mini List Behaviours
-- CRIEVE NOTE: I want to do some fancy Settings Menu Style thing to make it configurable,
-- maybe have a couple more styles or have them be extensible via an addon extension
local CachedMapData = setmetatable({}, RetailMapDataStyleMetatable);
-- (for '/att memory': the maps which were shown lately keep the list built for them here, and only this file holds them)
app.Memory.AddRoot("Mini Lists kept per map", CachedMapData, nil, true)
-- Kept lists
-- The list of a map stays for a while after another map is shown, so that moving back and forth over the border of
-- two zones doesn't build both of them again each time. One which wasn't shown for KEEP_MAP_DATA_SEC is released.
-- The check runs once that long after a map change, and then every RECHECK_MAP_DATA_SEC while other lists are kept.
local KEEP_MAP_DATA_SEC, RECHECK_MAP_DATA_SEC = 300, 30
local ReleaseUnusedMapData
ReleaseUnusedMapData = function()
	local window = app:GetWindow("MiniList", true)
	-- (the list which is shown has the time it was last swapped in, not how long it has been shown since)
	local shown = window and window.data
	local expired = GetTimePreciseSec() - KEEP_MAP_DATA_SEC
	local waiting
	for mapID,mapData in next,CachedMapData do
		if mapData ~= shown then
			if (mapData._lastshown or 0) <= expired then
				mapData.window = nil
				CachedMapData[mapID] = nil
			else
				waiting = true
			end
		end
	end
	if waiting then app.CallbackHandlers.DelayedCallback(ReleaseUnusedMapData, RECHECK_MAP_DATA_SEC) end
end
app.GetCachedDataForMapID = function(mapID)
	return CachedMapData[mapID];
end
app.AddEventHandler("OnSettingsNeedsRefresh", function()
	-- if settings change that require a refresh, wipe cached maps
	-- TODO: technically, we might only need to completely wipe if the active Fillers are changed
	wipe(CachedMapData)
end)
local function TrySwapFromCache(self)
	local now = GetTimePreciseSec()
	-- window to keep cached maps/not re-build & update them
	local expired = now - 60
	local mapID = self.UiMapID
	if mapID == 0 then return end

	local header = CachedMapData[mapID]
	if header._firstshow then
		header._firstshow = nil
		-- never built, allow rebuild
		-- app.PrintDebug("newData:rebuild")
		return
	elseif header._lastshown < expired or not header.TLUG then
		-- (no TLUG: its Update was still in progress when it was swapped out)
		-- app.PrintDebug("Do update for cached map",mapID,header._lastshown,expired)
		-- we don't necessarily need to wipe the data, it would just need a force update if used again
		self.HasPendingUpdate = true
	end
	local newData = header ~= self.data
	-- A shared list can be shown for different views. Expose the active key on its header.
	header.UiMapID = self.UiMapID;
	self:SetData(header)
	-- app.PrintDebug("Loaded Swap Map Data",mapID)
	-- Reset the Fill if needed
	if not header._fillcomplete then
		-- Reset the minilist Runner before filling again
		self:GetRunner().Reset()
		-- app.PrintDebug("Re-fill cached Map",mapID)
		local timed = TimingBegin()
		app.SetSkipLevel(2);
		app.FillGroups(header);
		app.SetSkipLevel(0);
		TimingEnd("minilist: start fill", timed)
	end
	-- If the new minilist is meant to be expanded, cache the expand info.
	if newData then
		self:TryAddAutoExpand()
	end
	app.CallbackHandlers.Callback(self.Update, self)
	return true
end
-- Building over frames
-- The data of a zone which isn't cached is built inside of a coroutine, a few milliseconds each frame, and shown once
-- it is complete. Until then the list keeps showing what it had.
local BUILD_BUDGET_MS = 8
local BuildRunner, ActiveBuild
local BuildStarted, BuildCalls = 0, 0
local function BuildPause(now)
	if not now then
		-- only look at the clock every so often
		BuildCalls = BuildCalls + 1
		if BuildCalls < 16 then return end
		BuildCalls = 0
		if debugprofilestop() - BuildStarted < BUILD_BUDGET_MS then return end
	end
	-- (nothing else which runs until this continues may pause)
	AsyncPause = nil
	app.SetCreateObjectPause(nil)
	c_yield()
end
local function NewBuildCoroutine(mapID)
	return c_create(function() return BuildMapData(CachedMapData, mapID) end)
end
local function ContinueBuild(self, build)
	-- replaced or cancelled in the meantime
	if ActiveBuild ~= build then return end
	if build.dropped then
		-- (something else built map data in one go meanwhile, with the same locals: see the metatable)
		build.dropped = nil
		build.co = NewBuildCoroutine(build.UiMapID)
	end
	local timed = TimingBegin()
	BuildStarted, BuildCalls = debugprofilestop(), 0
	AsyncPause = BuildPause
	app.SetCreateObjectPause(BuildPause)
	local ok, mapData = c_resume(build.co)
	AsyncPause = nil
	app.SetCreateObjectPause(nil)
	TimingEnd("minilist build step", timed)
	if ok and c_status(build.co) ~= "dead" then
		BuildRunner.RepeatNextFrame()
		return
	end
	ActiveBuild = nil
	if self.UiMapID ~= build.UiMapID then return end
	if not ok then
		-- It couldn't pause where it was asked to (inside of something which can't be yielded from): in one go then
		app.PrintDebug("MiniList build over frames failed:", mapData)
		timed = TimingBegin()
		mapData = BuildMapData(CachedMapData, build.UiMapID)
		TimingEnd("minilist build in one go", timed)
	end
	if mapData then
		rawset(CachedMapData, build.UiMapID, mapData)
		self:ShowMapData(build.UiMapID)
	end
end
local function StartBuild(self, mapID)
	if not BuildRunner then BuildRunner = app.CreateRunner("minilist-build") end
	local build = { UiMapID = mapID, co = NewBuildCoroutine(mapID) }
	ActiveBuild = build
	BuildRunner.Run(ContinueBuild, self, build)
end
-- Asked for map data in one go while one is being built over frames: that one starts over with its next step
app.DropMiniListBuild = function()
	if ActiveBuild then ActiveBuild.dropped = true end
end
local function TryAddAutoExpand(self)
	if not self.fullCollapsed then
		if app.Settings:GetTooltipSetting("Expand:MiniList")
			or (IsInInstance() and app.Settings:GetTooltipSetting("Expand:Difficulty")) then
			self.ExpandInfo = { Expand = true }
			return true
		end
	end
end

-- Implementation
app:CreateWindow("MiniList", {
	SettingsGroup = "Main",
	SettingsOrder = 2,
	AllowCompleteSound = true,
	SettingsName = L.MINI_LIST,
	-- The full Update of a big zone or instance is spread over a few frames
	PausableUpdate = true,
	-- IsTopLevel = true,
	-- Preload = true,
	-- Debugging = true,
	-- UiMapID = -1,
	Defaults = {
		["y"] = 0,
		["x"] = 0,
		["scale"] = 0.7,
		["width"] = 360,
		["height"] = 176,
		["visible"] = true,
		["point"] = "BOTTOMRIGHT",
		["relativePoint"] = "BOTTOMRIGHT",
	},
	Commands = { "attmini", "attminilist" },
	RootCommands = { "mini", "minilist" },
	-- Called when the minilist should be shown with the specified mapID
	SetMapID = function(self, mapID, force)
		if self.UiMapID and self.data then
			self.data._lastshown = GetTimePreciseSec()
		end
		-- don't allow bad values
		mapID = tonumber(mapID) or 0
		-- (already being built from scratch for this map: showing the window while it has no data asks for that)
		if ActiveBuild and ActiveBuild.UiMapID == mapID and self.UiMapID == mapID then
			self:Show();
			return
		end
		-- app.PrintDebug("SetMapID",mapID,force)
		if force and mapID ~= 0 then
			CachedMapData[mapID] = nil
			self.UiMapID = nil
		end
		if mapID == self.UiMapID then
			self:Show();
			return
		end
		-- app.PrintDebug("new map",self.UiMapID,"=>",mapID);
		self.UiMapID = mapID;
		-- (the list which is replaced, and any other still kept, goes once it wasn't shown for a while)
		app.CallbackHandlers.DelayedCallback(ReleaseUnusedMapData, KEEP_MAP_DATA_SEC + 1)

		-- Not built yet (or no longer kept): build it over a few frames first, see ShowMapData
		ActiveBuild = nil
		if mapID ~= 0 and rawget(CachedMapData, mapID) == nil then
			StartBuild(self, mapID)
			return
		end
		self:ShowMapData(mapID)
	end,
	-- Shows the data of the map, which is built by now
	ShowMapData = function(self, mapID)
		-- Swap will simply swap the data into the minilist and allow it to Refresh only, since it has already been Updated recently
		if self:TrySwapFromCache() then return end

		-- Reset the minilist Runner before building new data
		self:GetRunner().Reset()
		-- Detach the Window from the previous data (just in case)
		if self.data then
			self.data.window = nil
		end

		-- Assign the fresh data to the Window
		local mapData = CachedMapData[mapID];
		local timed = TimingBegin()
		self:SetData(mapData);
		TimingEnd("minilist: set data", timed)
		self.HasPendingUpdate = true

		-- If on a valid mapID, then expand and fill
		if mapID ~= 0 then
			-- If the minilist is meant to be expanded, cache the expand info.
			self:TryAddAutoExpand()

			-- Fill up the groups that need to be filled!
			mapData._fillcomplete = nil
			timed = TimingBegin()
			app.SetSkipLevel(2);
			app.FillGroups(mapData);
			app.SetSkipLevel(0);
			TimingEnd("minilist: start fill", timed)
		end

		-- Make sure to scroll to the top when being rebuilt
		self.ScrollBar:SetValue(1);
		app.CallbackHandlers.Callback(self.Update, self)
	end,
	-- Visible Mini List, and needs to verify the mapID to Set
	RefreshLocation = function(self)
		-- Acquire the new map ID.
		local mapID = app.CurrentMapID;
		-- app.PrintDebug("RefreshLocation",mapID)
		-- can't really do anything about this from here anymore
		if not mapID then return end
		-- don't auto-load minimap to anything higher than a 'Zone' if we are in an instance, unless it has no parent?
		if IsInInstance() then
			local mapInfo = app.CurrentMapInfo;
			if mapInfo and mapInfo.parentMapID and (mapInfo.mapType or 0) < 3 then
				-- app.PrintDebug("Don't load Large Maps in minilist",app.StringifyTable(mapInfo,","))
				return;
			end
		end

		self:SetMapID(mapID);
	end,
	TrySwapFromCache = TrySwapFromCache,
	CancelBuild = function(self) ActiveBuild = nil end,
	TryAddAutoExpand = TryAddAutoExpand,
	OnInit = function(self, handlers)
		self:AddEventHandler("OnCurrentDifficultiesChanged", function(difficulties)
			-- TODO: this is still excessive AF in Retail. Can't think of a situation where it would actually be needed
			if IsInInstance() then
				self:Rebuild();
			end
		end);
		app.AddEventHandler("OnWindowFillComplete", function(window)
			if window.Suffix ~= self.Suffix then return end
			local mapData = window.data
			local g = mapData and mapData.g
			if not g then return end

			-- check to expand groups after they have been built and updated
			-- dont re-expand if the user has previously full-collapsed the minilist
			-- need to force expand if so since the groups haven't been updated yet
			if self:TryAddAutoExpand() then
				window:Update();
			end
		end);
		app.AddEventHandler("Settings.OnSet", function(container,key,val)
			if container ~= "Tooltips" then return end

			if key == "Expand:Difficulty" then
				if IsInInstance() then
					self:Rebuild()
				end
			elseif key == "Expand:MiniList" then
				self:Rebuild()
			end
		end)
	end,
	OnLoad = function(self, settings)
		app.AddEventHandler("OnCurrentMapIDChanged", app.LocationTrigger)
	end,
	OnSave = function(self, settings)
		-- Retire the old saved field on the next window save.
		settings.UiMapID, settings.mapID = self.UiMapID, nil;
	end,
	-- This is called when showing the window when no data is present, or manually
	OnRebuild = function(self)
		self:SetMapID(app.CurrentMapID, true)
	end,
});

app.LocationTrigger = function(forceNewMap)
	local window = app:GetWindow("MiniList", true)
	-- app.PrintDebug("app.LocationTrigger",forceNewMap,window)
	if not window then return end

	if forceNewMap then
		wipe(CachedMapData)
		window.UiMapID = nil
	end
	if window:IsVisible() then
		app.CallbackHandlers.AfterCombatOrDelayedCallback(window.RefreshLocation, 0.1, window)
	else
		window:GetRunner().Reset()
		window.UiMapID = nil
		window.data = nil
		window:CancelBuild()
	end
end
app.ToggleMiniListForCurrentZone = function(mapID)
	local window = app:GetWindow("MiniList")
	if not mapID and window:IsVisible() then
		window:Hide();
	else
		window:SetMapID(mapID or app.CurrentMapID);
		window:Show()
	end
end
