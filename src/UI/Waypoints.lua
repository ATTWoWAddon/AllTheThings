-- Map Information Lib
do
local _, app = ...;
local L = app.L
local pairs, ipairs, type, math_floor, tinsert
	= pairs, ipairs, type, math.floor, tinsert;
local C_SuperTrack = C_SuperTrack;
local C_QuestLog_IsOnQuest = C_QuestLog.IsOnQuest;
local AttachTooltipSearchResults = app.Modules.Tooltip.AttachTooltipSearchResults;
local GetDisplayID = app.GetDisplayID;
local IsRetrieving = app.Modules.RetrievingData.IsRetrieving;
local ResolveSymbolicLink = app.ResolveSymbolicLink;
local SearchForField = app.SearchForField
local SearchForObject = app.SearchForObject;
local WaypointRunner = app.CreateRunner("waypoint");
WaypointRunner.SetPerFrameDefault(5)
local __TomTomWaypointCache = setmetatable({}, app.MetaTable.AutoTableOfTablesOfTables);
local __TomTomWaypointCount, __PlottedGroup;
-- TomTom persists two independent lists of ATT paths. Mark each whole list
-- once so a future mapID can coexist with the old spelling of UiMapID.
local TomTomPathPrefix = "ATTv2:";
---@type ATTQuestRow? # The chain root stays valid through queued source searches.
local plottedQuestChain
-- Determine the best (closest) waypoint compared to player location
local function PlotBestWaypoint()
	local pmap, px, py = app.GetPlayerPosition()

	local bestMap, bestX, bestY
	local bestDist = 999999

	-- app.PrintDebug("check best coord for player loc",pmap,px,py)
	for mapID, c in pairs(__TomTomWaypointCache) do
		for x, d in pairs(c) do
			for y, datas in pairs(d) do
				local dist
				if mapID == pmap then
					-- Same map → direct Euclidean distance
					dist = (px - x/10)^2 + (py - y/10)^2
					-- app.PrintDebug("on map dist",dist,"for",px,x/10,py,y/10)
				else
					-- Different map → treat as "far but valid"
					dist = 999999 - 1
					-- app.PrintDebug("other map dist",dist)
				end

				if dist < bestDist then
					bestDist = dist
					bestMap = mapID
					bestX = x/10
					bestY = y/10
					-- app.PrintDebug("new best coord @ dist",bestDist,bestMap,bestX,bestY)
				end
			end
		end
	end

	if bestMap then
		C_SuperTrack.SetSuperTrackedUserWaypoint(false)
		C_Map.ClearUserWaypoint()
		local mapPoint = UiMapPoint.CreateFromCoordinates(bestMap, bestX / 100, bestY / 100)
		-- app.PrintDebug("plotting waypoint in map",bestMap)
		-- app.PrintTable(mapPoint)
		C_Map.SetUserWaypoint(mapPoint)
		C_SuperTrack.SetSuperTrackedUserWaypoint(true)
	end
end
local function PlotCachedCoords()
	if TomTom then
		-- app.PrintDebug("WP:TomTom:Plot",__PlottedGroup.text,__TomTomWaypointCount)
		local xnormal;
		for mapID,c in pairs(__TomTomWaypointCache) do
			for x,d in pairs(c) do
				xnormal = x / 1000;
				for y,datas in pairs(d) do
					-- Determine the Root and simplify NPC/Object data.
					-- An NPC/Object can contain all of the other types by reference and don't need individual entries.
					local root,rootByCreatureID,rootByObjectID = {},{},{};
					for key,group in pairs(datas) do
						local creatureID, objectID;
						if group.npcID then
							creatureID = group.npcID
						elseif group.objectID then
							objectID = group.objectID;
						else
							if group.providers then
								for i,provider in ipairs(group.providers) do
									if provider[1] == "n" then
										if provider[2] > 0 then
											creatureID = provider[2];
										end
									elseif provider[1] == "o" then
										if provider[2] > 0 then
											objectID = provider[2];
										end
									end
								end
							end
							creatureID = app.FirstID(group.cr, group.crs) or app.FirstID(group.qg, group.qgs) or creatureID;
						end
						if creatureID then
							if not rootByCreatureID[creatureID] then
								rootByCreatureID[creatureID] = group;
								root[#root+1] = app.CreateNPC(creatureID)
							end
						elseif objectID then
							if not rootByObjectID[objectID] then
								rootByObjectID[objectID] = group;
								local object = app.CreateObject(objectID)
								-- objects without an icon of their own use the icon of their content (e.g. the book they hold),
								-- which the sourced object provides through its children; the fresh object has none
								if not app.ObjectIcons[objectID] then
									local source = group.objectID == objectID and group or SearchForObject("objectID", objectID, "field")
									local icon = source and source.icon
									if icon then
										object.icon = icon
									end
								end
								root[#root+1] = object
							end
						else
							root[#root+1] = group
						end
					end

					local first = root[1];
					if first then
						local sourcePath = app.GenerateSourceHash(first);
						for i=2,#root,1 do sourcePath = sourcePath .. ";" .. app.GenerateSourceHash(root[i]); end
						-- app.PrintDebug("plot.sourcePath",sourcePath,app.WOWAPI.issecretvalue(sourcePath))
						-- app.PrintDebug("plot.title",first.text,app.WOWAPI.issecretvalue(first.text))
						-- The Things plotted at this spot (not their NPC/Object roots), so the waypoint can be removed once
						-- they are all done; saved with the waypoint like sourcePath, so it works after a reload too
						local thingPaths;
						for _,group in pairs(datas) do
							thingPaths = (thingPaths and (thingPaths .. ";") or "") .. app.GenerateSourceHash(group);
						end
						local isSecret = app.WOWAPI.issecretvalue(first.text)
						TomTom:AddWaypoint(mapID, xnormal, y / 1000, {
							from = "ATT",
							persistent = true,
							sourcePath = TomTomPathPrefix .. sourcePath,
							thingPaths = thingPaths and TomTomPathPrefix .. thingPaths,
							title = (isSecret and EVENTTRACE_SECRET_FMT:format(NAME)) or first.text or RETRIEVING_DATA
						}, root);
					end
				end
			end
		end
		if TomTom.SetClosestWaypoint then
			TomTom:SetClosestWaypoint();
		end
	elseif C_SuperTrack then
		-- app.PrintDebug("WP:C_SuperTrack:Plot",__PlottedGroup.text,__TomTomWaypointCount)
		if C_SuperTrack.SetSuperTrackedUserWaypoint and C_Map.SetUserWaypoint then
			PlotBestWaypoint()
		end
		-- or navigate by active quest
		if __PlottedGroup.questID and C_QuestLog_IsOnQuest(__PlottedGroup.questID) then
			__TomTomWaypointCount = -1;
			C_SuperTrack.SetSuperTrackedQuestID(__PlottedGroup.questID);
		end
	end
	-- no coords actually plotted, notify in chat
	if __TomTomWaypointCount == 0 then
		app.print(L.NO_COORDINATES_FORMAT:format(__PlottedGroup.text));
	end
end
-- Tracks attempted addition of coordinates. Sometimes we want to 'know' that coords exist but don't actually want to plot them
local function TryAddGroupWaypoints(group)
	local coords = group.coords;
	if coords then
		for _,x,y,mapID in app.EachCoord(coords) do
			__TomTomWaypointCache[mapID][math_floor(x * 10)][math_floor(y * 10)][group.key .. ":" .. group.keyval] = group;
			__TomTomWaypointCount = __TomTomWaypointCount + 1;
			-- app.PrintDebug("WP:Cache",__TomTomWaypointCount,math_floor(x * 10),math_floor(y * 10),mapID,app:SearchLink(group))
		end
	end
end
-- Each click replaces the shared coordinate cache and the Runner's end callback.
-- Ignore older searches, including provider lookups queued in a previous frame.
local waypointRequest = 0
---@param request integer
---@param search function
local function RunWaypointSearch(request, search, ...)
	if request == waypointRequest then search(...) end
end

--- Schedule a search in the current click's quest chain and coordinate cache.
---@param search function
local function QueueWaypointSearch(search, ...)
	WaypointRunner.Run(RunWaypointSearch, waypointRequest, search, ...)
end

--- A starter's sourceParent or a search can point outside the chain. Use
--- the displayed root for related quests, including hidden NPCs and objects.
--- Objectives and independent unlocks keep their own tracking rules.
---@param source {CACHE?: string, characterUnlock?: boolean, isOneTimeQuestUnavailable?: boolean}
---@return boolean?
local function IsUnavailableQuestSource(source)
	if plottedQuestChain and source.CACHE == "Quests" and not source.characterUnlock then
		return app.IsOneTimeQuestUnavailable(source, plottedQuestChain)
	end
	return source.isOneTimeQuestUnavailable
end
-- Quests started by an item (qs/qss) also plot where that item is obtained:
-- the nearest available source of each item (e.g. the object a book is looted from).
-- A reward's parent quest can be unavailable even when the item is visible.
local function TryAddQuestStarterWaypoints(group)
	for _,itemID in app.EachID(group.qs, group.qss) do
		for _,o in ipairs(SearchForObject("itemID", itemID, "field", true)) do
			local source = o;
			while source do
				if source.coords and not IsUnavailableQuestSource(source) then
					TryAddGroupWaypoints(source);
					break;
				end
				source = source.sourceParent or source.parent;
			end
		end
	end
end
local function AddTomTomParentCoords(group)
	-- app.PrintDebug("WP:ParentChain")
	local parent = group.sourceParent or group.parent;
	while parent do
		-- app.PrintDebug("WP:Parent:",parent.hash)
		-- A visible reward can lead back to an unavailable quest. Only a
		-- direct click on that quest should plot its coordinates.
		if not IsUnavailableQuestSource(parent) then
			TryAddGroupWaypoints(parent);
		end
		if __TomTomWaypointCount > 0 then
			break;
		end
		parent = parent.sourceParent or parent.parent;
	end
end
local AddTomTomProviderResults
-- Attempt to add TomTom waypoints for all directly nested/symlinked content from the group
local function AddNestedTomTomWaypoints(group, depth, rootOnly)
	if group.visible or depth == 0 then
		if group.plotting then return false; end
		group.plotting = true;
		-- app.PrintDebug("WP:depth",depth,app:SearchLink(group))
		-- +Locked can show a quest already done by another character. Skip its
		-- locations on group clicks, but still visit independently visible children.
		local skipQuest = depth > 0 and IsUnavailableQuestSource(group)
		if depth == 0 or not (skipQuest or group.saved or group.missingSourceQuests) then
			-- app.PrintDebug("WP:Group",app:SearchLink(group))
			TryAddGroupWaypoints(group);
			TryAddQuestStarterWaypoints(group);
		end
		-- sub-groups coords?
		if not rootOnly then
			if group.g then
				-- app.PrintDebug("WP:SubGroups",app:SearchLink(group))
				for _,o in ipairs(group.g) do
					AddNestedTomTomWaypoints(o, depth + 1);
				end
			end
			-- symlink of the group coords?
			local searchResults = ResolveSymbolicLink(group);
			if searchResults then
				-- app.PrintDebug("WP:Sym",app:SearchLink(group))
				for _,o in ipairs(searchResults) do
					AddNestedTomTomWaypoints(o, depth + 1);
				end
			end
		end
		-- if the Thing is specifically NOT a Quest
		-- check for the search result of the source quests of the Thing
		-- e.g. Achievement using sourceQuest
		if not skipQuest and group.key ~= "questID" then
			for _,questID in app.EachID(group.sourceQuest, group.sourceQuests) do
				for _,o in ipairs(SearchForObject("questID", questID, "field", true)) do
					-- app.PrintDebug("WP:sq-Search:",o.hash)
					AddNestedTomTomWaypoints(o, depth + 1)
				end
			end
		end
		group.plotting = nil;
		-- no waypoints added yet, then try adding waypoints via the providers afterwards
		if not skipQuest and __TomTomWaypointCount == 0 then
			AddTomTomProviderResults(group, 0)
		end
	end
end
local function AddTomTomParentChainWaypoint(group, depth)
	if group.visible then
		if group.plotting then return false; end
		group.plotting = true;
		-- also check for first coord(s) on parent chain of plotted group if no coords at or below the plotted group
		if depth == 0 and __TomTomWaypointCount == 0 then
			AddTomTomParentCoords(group);
		end
		group.plotting = nil;
	end
end
-- Searches restart at depth zero. Only a lookup for the clicked row itself
-- may use a restricted quest's coordinates, even if a provider has the same ID.
local function AddTomTomRawSearchResultWaypoints(field, value, direct)
	if not field or not app.ThingKeys[field] or not tonumber(value) or tonumber(value) < 1 then return end

	for _,o in ipairs(SearchForObject(field, value, "field", true)) do
		-- app.PrintDebug("WP:Search:",o,field,value,app:RawSearchLink(field, value))
		if direct or not IsUnavailableQuestSource(o) then
			AddNestedTomTomWaypoints(o, 0, true);
			AddTomTomParentCoords(o);
		end
	end
end
local function AddTomTomSearchResultWaypoints(group)
	if not group.visible then return end
	local direct = group == __PlottedGroup
	if not direct and IsUnavailableQuestSource(group) then return end

	local key = group.key;
	if not key then return end

	AddTomTomRawSearchResultWaypoints(key, group[key], direct)
end
local function AddTomTomAlternateDirectResults(group, depth)
	if not group.visible then return end

	-- also check for first coord(s) on alternate search results/parents of the group if it's a Thing and no other coords found
	if __TomTomWaypointCount == 0 and app.ThingKeys[group.key or 0] then
		-- app.PrintDebug("WP:Search",group.hash)
		AddTomTomSearchResultWaypoints(group);
	end
	-- if STILL nothing was found to plot (plotting meta-achievements whose achievements are under other groups)
	-- pop off the first/second layer of groups under the plotted group to plot their possible waypoints via the various means (nested & search)
	if __TomTomWaypointCount == 0 and depth == 0 then
		-- app.PrintDebug("WP:NestedSearchScan",group.hash)
		-- queue searches for 2 layers of groups
		local g = group.g
		if g then
			for _,o in ipairs(g) do
				QueueWaypointSearch(AddTomTomSearchResultWaypoints, o)
				local og = o.g
				if og then
					for _,p in ipairs(og) do
						QueueWaypointSearch(AddTomTomSearchResultWaypoints, p)
					end
				end
			end
		end
	end
end
local ProviderToField = {
	o = "objectID",
	i = "itemID",
	n = "npcID",
	s = "spellID",
	c = "currencyID",
}
AddTomTomProviderResults = function(group, depth)
	if not group.visible then return end

	-- app.PrintDebug("WP:Providers",app:SearchLink(group))
	-- grab providers from this group and try to plot their waypoints...
	if group.providers then
		for _,p in ipairs(group.providers) do
			QueueWaypointSearch(AddTomTomRawSearchResultWaypoints, ProviderToField[p[1]], p[2])
		end
	end
	for _,npcID in app.EachID(group.cr, group.crs) do
		QueueWaypointSearch(AddTomTomRawSearchResultWaypoints, "npcID", npcID)
	end
	-- is Cost really something that we'd plot for a waypoint? Probably not...
end
-- A new selection supersedes any unfinished route, even across windows.
function app.AddTomTomWaypoint(group)
	-- app.PrintDebug("WP:Global",app:SearchLink(group))
	waypointRequest = waypointRequest + 1
	wipe(__TomTomWaypointCache);
	__TomTomWaypointCount = 0;
	__PlottedGroup = group;
	-- Use the displayed parent path before any lookup follows sourceParent.
	local root = app.GetRelativeGroup(group, "window")
	plottedQuestChain = root and app.IsQuestChainRow(root) and root or nil
	-- attempt to cache all coords
	QueueWaypointSearch(AddNestedTomTomWaypoints, group, 0)
	QueueWaypointSearch(AddTomTomParentChainWaypoint, group, 0)
	QueueWaypointSearch(AddTomTomAlternateDirectResults, group, 0)
	-- actually send the coords now that every coord has been cached
	WaypointRunner.OnEnd(PlotCachedCoords);
end
-- A newer ATT may have changed either list. Leave the whole waypoint to
-- TomTom in that case, including when checking completed Things for removal.
local function CanReadPaths(paths)
	if paths == nil then return true; end
	if type(paths) ~= "string" then return false; end
	local prefix = paths:match("^ATTv[^:;>]*:");
	return not prefix or prefix == TomTomPathPrefix;
end
local function CanReadWaypoint(waypoint)
	return CanReadPaths(waypoint.sourcePath) and CanReadPaths(waypoint.thingPaths);
end

-- A standalone map or a detached pair such as UiMapID12>UiMapID83 has no
-- matching parent in the database. Only use the leaf ID with its own class.
-- External saves can contain keys that this version of ATT hasn't registered.
local function RestoreDetachedGroup(hashes)
	if #hashes == 0 or #hashes > 2 then return end
	local key, id = hashes[#hashes]:match("^(%a+ID)(%-?%d+)$");
	if not key then return end
	if #hashes == 2 and hashes[1]:match("^(%a+ID)%-?%d+$") ~= key then return end
	if key == "creatureID" then key = "npcID"; end
	local create = app.GetClassConstructor(nil, key);
	if create then return create(tonumber(id)); end
end

-- Decode a supported list locally. TomTom owns the saved string and can
-- restore unversioned paths long after ATT's account migration has run.
local function ResolveSourcePaths(sourceString)
	local current = sourceString:sub(1, #TomTomPathPrefix) == TomTomPathPrefix;
	if current then sourceString = sourceString:sub(#TomTomPathPrefix + 1); end
	local database = app:GetDatabaseRoot();
	local rootHash = database.hash or database.name or database.text;
	local groups = {};
	---@diagnostic disable-next-line: undefined-field
	local sourceStrings = { (";"):split(sourceString) };
	for i,sourcePath in ipairs(sourceStrings) do
		if not current then sourcePath = app.UpgradeUiMapSourcePath(sourcePath); end
		---@diagnostic disable-next-line: undefined-field
		local hashes = { (">"):split(sourcePath) };
		-- Searching from the second segment assumes the first is the root.
		-- Skipping a detached parent could match an unrelated top-level Thing.
		local ref;
		if hashes[1] == rootHash or hashes[1] == database.key then
			ref = app.SearchForSourcePath(database.g, hashes, 2, #hashes);
		else
			ref = RestoreDetachedGroup(hashes);
		end
		-- A partial list can look complete while a missing Thing still needs visiting.
		if not ref then return nil; end
		groups[#groups+1] = ref;
	end
	if groups[1] then return groups; end
end
-- Whether a plotted Thing no longer needs visiting: collected, saved (completed), or all of its content done.
-- Anything without progress to check (e.g. a vendor with nothing left listed) keeps its waypoint.
local function IsThingDone(o)
	if o.collectible then return o.collected and true or false end
	if o.trackable then return o.saved and true or false end
	local total = o.total;
	if total and total > 0 then return (o.progress or 0) >= total end
	return false;
end
app.AddEventHandler("OnReady", function()
	local tomTom = TomTom;
	if tomTom then
		-- TomTom can copy the options. Remember successful reads by saved path
		-- and retry missing sources on later updates as the database fills in.
		local resolvedSources = {};
		local function HasResolvedSource(sourcePath)
			if not sourcePath then return false; end
			if resolvedSources[sourcePath] then return true; end
			if not ResolveSourcePaths(sourcePath) then return false; end
			resolvedSources[sourcePath] = true;
			return true;
		end
		local oldAddWaypoint = tomTom.AddWaypoint;
		tomTom.AddWaypoint = function(self, m, x, y, opts, ...)
			if type(opts) == "table" and opts.from == "ATT" and opts.sourcePath then
				local sourceString = opts.sourcePath;
				if CanReadWaypoint(opts) then
					-- Fresh ATT plots already supply the groups as the first extra argument.
					local root = ...;
					if root == nil then
						root = ResolveSourcePaths(sourceString);
					end
					if type(root) == "table" and type(root[1]) == "table" then
						resolvedSources[sourceString] = true;
						local first = root[1];
						if IsRetrieving(opts.title) then
							local text = first.text;
							if text and not app.WOWAPI.issecretvalue(text) then
								opts.title = text;
							end
						end
						local displayID = GetDisplayID(first);
						if displayID then
							opts.minimap_displayID = displayID;
							opts.worldmap_displayID = displayID;
						end
						if first.icon then
							opts.minimap_icon = first.icon;
							opts.worldmap_icon = first.icon;
						end
						---@diagnostic disable-next-line: undefined-global
						if TomTom.DefaultCallbacks then
							---@diagnostic disable-next-line: undefined-global
							local callbacks = TomTom:DefaultCallbacks();
							callbacks.minimap.tooltip_update = nil;
							callbacks.minimap.tooltip_show = function(event, tooltip, uid, dist)
								tooltip:ClearLines();
								for i,o in ipairs(root) do
									tooltip:AddLine(o.text);
									if o.title and not o.explorationID then tooltip:AddLine(o.title); end
									local key = o.key;
									if key == "objectiveID" then
										if o.parent and o.parent.questID then tooltip:AddLine("Objective for " .. o.parent.text); end
									elseif key == "criteriaID" then
										local achGroup = SearchForObject("achievementID", o.achievementID, "key")
										tooltip:AddDoubleLine(L.CRITERIA_FOR, achGroup.text or GetAchievementLink(o.achievementID));
									else
										if key == "creatureID" then key = "npcID"; end
										AttachTooltipSearchResults(tooltip, SearchForField, key, o.keyval);
									end
								end
								tooltip:Show();
							end
							callbacks.world.tooltip_update = nil;
							callbacks.world.tooltip_show = callbacks.minimap.tooltip_show;
							opts.callbacks = callbacks;
						end
						return oldAddWaypoint(self, m, x, y, opts, root, select(2, ...));
					end
					resolvedSources[sourceString] = nil;
				end
			end
			-- Failed or unsupported restores still belong to TomTom. Preserve
			-- the exact argument list, including omitted and nil arguments.
			return oldAddWaypoint(self, m, x, y, opts, ...);
		end

		local function AreAnyATTWaypointsPersisted()
			-- If there are any persisted waypoints, recover their tooltips
			-- Addons standing in for TomTom can keep other values in here, so only tables are read
			local waypointsByMapID = tomTom.waypoints;
			if type(waypointsByMapID) ~= "table" then return false; end

			for mapID,waypointsByMap in pairs(waypointsByMapID) do
				if type(waypointsByMap) == "table" then
					for waypointUID,waypoint in pairs(waypointsByMap) do
						if type(waypoint) == "table" and waypoint.from == "ATT" then
							return true;
						end
					end
				end
			end
			return false;
		end
		if AreAnyATTWaypointsPersisted() then tomTom:ReloadWaypoints(); end

		-- Remove ATT's waypoints once every Thing plotted at them is done (e.g. the area was explored).
		-- Waypoints plotted before this existed carry no thingPaths and are left alone.
		if tomTom.RemoveWaypoint then
			local ThingsByPaths = {};
			local function RemoveCompletedWaypoints()
				if not app.Settings:GetTooltipSetting("Waypoints:AutoRemove") then return end
				local waypointsByMapID = tomTom.waypoints;
				if type(waypointsByMapID) ~= "table" then return end
				local done;
				for _,waypointsByMap in pairs(waypointsByMapID) do
					if type(waypointsByMap) == "table" then
						for _,waypoint in pairs(waypointsByMap) do
							local thingPaths = type(waypoint) == "table" and waypoint.from == "ATT" and waypoint.thingPaths;
							if thingPaths and CanReadWaypoint(waypoint) and HasResolvedSource(waypoint.sourcePath) then
								-- The prefix is part of the cache key. Identical untagged and
								-- v2 path text can refer to different groups.
								local things = ThingsByPaths[thingPaths];
								if not things then
									things = ResolveSourcePaths(thingPaths);
									if things then ThingsByPaths[thingPaths] = things; end
								end
								if things then
									local complete = true;
									for i=1,#things do
										if not IsThingDone(things[i]) then complete = false; break; end
									end
									if complete then
										done = done or {};
										done[#done + 1] = waypoint;
									end
								end
							end
						end
					end
				end
				-- removing changes the tables iterated above, so remove afterwards
				if done then
					for i=1,#done do tomTom:RemoveWaypoint(done[i]); end
				end
			end
			-- Collection changes come in bursts: check once things settle
			local queued;
			local function QueueRemoveCompletedWaypoints()
				if queued then return end
				queued = true;
				C_Timer.After(1, function()
					queued = nil;
					RemoveCompletedWaypoints();
				end);
			end
			app.AddEventHandler("OnSearchResultUpdate", QueueRemoveCompletedWaypoints);
			app.AddEventHandler("OnThingCollected", QueueRemoveCompletedWaypoints);
			app.AddEventHandler("OnUpdateWindows", QueueRemoveCompletedWaypoints);
			app.AddEventHandler("OnSavesUpdated", QueueRemoveCompletedWaypoints);
			app.AddEventHandler("OnRefreshComplete", QueueRemoveCompletedWaypoints);
		end
	end
end);
end	-- Map Information Lib
