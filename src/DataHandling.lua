---
--- Contains functionality to handle the manipulation of data within ATT
--- Dependencies: Runner, Callback
---

local _, app = ...

--- @type function,function,function,function,function,function,function,function,function,function
local pairs,rawget,tinsert,tonumber,GetTimePreciseSec,tremove,select,setmetatable,getmetatable,type
	= pairs,rawget,tinsert,tonumber,GetTimePreciseSec,tremove,select,setmetatable,getmetatable,type

--- @type function
local DelayedCallback = app.CallbackHandlers.DelayedCallback
--- @type function
local Callback = app.CallbackHandlers.Callback
local Runner = app.CreateRunner("update")
app.UpdateRunner = Runner
--- @type function,function,function,function,function,function
local c_create, c_resume, c_status, c_yield, c_running, debugprofilestop
	= coroutine.create, coroutine.resume, coroutine.status, coroutine.yield, coroutine.running, debugprofilestop

-- Module Locals
local L,Colorize
app.AddEventHandler("OnLoad", function()
	L = app.L
	if app.Modules.Color then
		Colorize = app.Modules.Color.Colorize
	else
		Colorize = function(text) return text end
	end
end)

---- Update Group Data ----

local DefaultGroupVisibility, DefaultThingVisibility
local UpdateGroups
-- Only assigned while a pausable Update is running (see StartPausableUpdate). It is called for each group
-- and returns true when the Update is being cancelled
local PauseCheck
-- Whether the PauseCheck puts the BoE filter back before it pauses (then it may also pause inside of a BoE Item),
-- and whether the Update is inside of a BoE Item right now
local PauseRestoresFilters, InsideUnboundItem
local RecursiveGroupRequirementsFilter, GroupFilter, GroupVisibilityFilter, ThingVisibilityFilter, TrackableFilter
local WipeFilterCache
-- Whether Bounties are listed (the Show Bounties setting)
local ShowBounties
local FilterSet, FilterGet, Filters_ItemUnbound, ItemUnboundSetting
-- Entering a BoE Item turns the Character filters off for what is inside of it (and ItemUnboundSetting, so that nothing
-- in there does it again). Leaving it goes back to the setting as it is by then, never simply to 'on': the setting can
-- be turned off while ItemUnboundSetting still has the old value (until OnSettingsRefreshed), and turning the filter
-- 'on' again here would keep it on until the next change of settings
local function EnterUnboundItem()
	InsideUnboundItem = true
	ItemUnboundSetting = nil
	FilterSet.InsideUnboundItem(true)
end
local function LeaveUnboundItem()
	InsideUnboundItem = nil
	FilterSet.InsideUnboundItem()
	ItemUnboundSetting = FilterGet.ItemUnbound()
end
--- @type function,function,function,function
local SetGroupVisibility, SetThingVisibility, BaseSetGroupVisibility, BaseSetThingVisibility
local function SetDefaultVisibility(parent, group)
	group.visible = true
end
-- Visibility checks, including OnSetVisibility, return nil to try the next check.
-- A row without progress can also keep its parents visible up to the root.
---@enum ATTVisibility
local Visibility = {
	Show = true,
	ShowWithParents = 2,
}
app.Visibility = Visibility

local function Visibility_ForceShow(group)
	if group.forceShow then
		group.forceShow = nil
		-- Continue the forceShow visibility outward
		return Visibility.ShowWithParents
	end
end
local function Visibility_Total_Group(group)
	local total = group.total
	if total > 0 then
		return group.progress < total or GroupVisibilityFilter(group)
	end
end
local function Visibility_Total_Thing(group)
	local total = group.total
	if total > 0 then
		return group.progress < total or ThingVisibilityFilter(group)
	end
end
local function Visibility_Cost(group)
	if (group.costTotal or 0) > 0 then
		-- app.PrintDebug("SGV.cost",group.hash,visible,group.costTotal)
		return true
	end
end
local function Visibility_Upgrade(group)
	if (group.upgradeTotal or 0) > 0 then
		-- if debug then print("SGV.hasUpgrade",group.hash,visible) end
		return true
	end
end
local function Visibility_Trackable_Group(group)
	if TrackableFilter(group) then
		local visible = not group.saved or GroupVisibilityFilter(group)
		return visible and Visibility.ShowWithParents or nil
	end
end
local function Visibility_Trackable_Thing(group)
	if TrackableFilter(group) then
		local visible = not group.saved or ThingVisibilityFilter(group)
		return visible and Visibility.ShowWithParents or nil
	end
end
-- A Bounty (isBounty) is listed like an Objective: it shows (and keeps what it is inside of in the list) without
-- counting toward any total, so players can find it and report what it drops
local function Visibility_Bounty_Group(group)
	if ShowBounties and group.isBounty then
		return (not group.saved or GroupVisibilityFilter(group)) and Visibility.ShowWithParents or nil
	end
end
local function Visibility_Bounty_Thing(group)
	if ShowBounties and group.isBounty then
		return (not group.saved or ThingVisibilityFilter(group)) and Visibility.ShowWithParents or nil
	end
end
local function Visibility_Custom(group)
	if group.OnSetVisibility then
		return group:OnSetVisibility()
	end
end
local function Visibility_LootMode(group)
	if ((group.itemID and group.f) or group.sym) then
		return Visibility.ShowWithParents
	end
end
if app.__perf then
	Visibility_ForceShow = app.__perf.CaptureFunction(Visibility_ForceShow, "Visibility_ForceShow", "app.Modules.DataHandling")
	Visibility_Total_Group = app.__perf.CaptureFunction(Visibility_Total_Group, "Visibility_Total_Group", "app.Modules.DataHandling")
	Visibility_Total_Thing = app.__perf.CaptureFunction(Visibility_Total_Thing, "Visibility_Total_Thing", "app.Modules.DataHandling")
	Visibility_Cost = app.__perf.CaptureFunction(Visibility_Cost, "Visibility_Cost", "app.Modules.DataHandling")
	Visibility_Upgrade = app.__perf.CaptureFunction(Visibility_Upgrade, "Visibility_Upgrade", "app.Modules.DataHandling")
	Visibility_Trackable_Group = app.__perf.CaptureFunction(Visibility_Trackable_Group, "Visibility_Trackable_Group", "app.Modules.DataHandling")
	Visibility_Trackable_Thing = app.__perf.CaptureFunction(Visibility_Trackable_Thing, "Visibility_Trackable_Thing", "app.Modules.DataHandling")
	Visibility_Custom = app.__perf.CaptureFunction(Visibility_Custom, "Visibility_Custom", "app.Modules.DataHandling")
	Visibility_Bounty_Group = app.__perf.CaptureFunction(Visibility_Bounty_Group, "Visibility_Bounty_Group", "app.Modules.DataHandling")
	Visibility_Bounty_Thing = app.__perf.CaptureFunction(Visibility_Bounty_Thing, "Visibility_Bounty_Thing", "app.Modules.DataHandling")
	Visibility_LootMode = app.__perf.CaptureFunction(Visibility_LootMode, "Visibility_LootMode", "app.Modules.DataHandling")
end
local GroupVisibilityChecks = {
	Visibility_ForceShow,
	Visibility_Total_Group,
	Visibility_Cost,
	Visibility_Upgrade,
	Visibility_Trackable_Group,
	Visibility_Bounty_Group,
	Visibility_Custom,
}
local ThingVisibilityChecks = {
	Visibility_ForceShow,
	Visibility_Total_Thing,
	Visibility_Cost,
	Visibility_Upgrade,
	Visibility_Trackable_Thing,
	Visibility_Bounty_Thing,
	Visibility_Custom,
}
-- Local caches for some heavily used functions within updates
local function CacheFilterFunctions()
	local FilterApi = app.Modules.Filter
	FilterSet = FilterApi.Set
	FilterGet = FilterApi.Get
	Filters_ItemUnbound = FilterApi.Filters.ItemUnbound
	ItemUnboundSetting = FilterGet.ItemUnbound()
	-- (the walk up from each group is kept for the rest of the Update, see Cached Recursive Filters in Filter)
	RecursiveGroupRequirementsFilter = FilterApi.Filters.CachedRecursiveGroupRequirementsFilter
	WipeFilterCache = FilterApi.WipeCache
	GroupFilter = app.GroupFilter
	GroupVisibilityFilter, ThingVisibilityFilter = app.GroupVisibilityFilter, app.CollectedItemVisibilityFilter
	TrackableFilter = app.ShowTrackableThings
	ShowBounties = app.Settings:Get("Show:Bounties")
	DefaultGroupVisibility, DefaultThingVisibility = app.DefaultGroupFilter(), app.DefaultThingFilter()
	-- app.PrintDebug("CacheFilterFunctions","DG",DefaultGroupVisibility,"DT",DefaultThingVisibility)
	-- app.PrintDebug("ItemUnboundSetting",ItemUnboundSetting)
	SetGroupVisibility = DefaultGroupVisibility and SetDefaultVisibility or BaseSetGroupVisibility
	SetThingVisibility = DefaultThingVisibility and SetDefaultVisibility or BaseSetThingVisibility
	-- Add Loot Visibility if in Settings
	if app.Settings.Collectibles.Loot then
		local found = false
		for i=#ThingVisibilityChecks,1,-1 do
			if ThingVisibilityChecks[i] == Visibility_LootMode then
				found = true
				break
			end
		end
		if not found then
			ThingVisibilityChecks[#ThingVisibilityChecks + 1] = Visibility_LootMode
		end
	else
		for i=#ThingVisibilityChecks,1,-1 do
			if ThingVisibilityChecks[i] == Visibility_LootMode then
				tremove(ThingVisibilityChecks, i)
				break
			end
		end
	end
end
app.AddEventHandler("OnStartup", function()
	CacheFilterFunctions()
	app.AddEventHandler("OnSettingsRefreshed", CacheFilterFunctions)
end)

---@alias ATTUpdateGroup fun(group: ATTVisibilityRow, parent?: ATTVisibilityRow)

--- Fields used to keep a visible row's path open during incremental updates.
---@class ATTVisibilityRow
---@field parent? ATTVisibilityRow
---@field g? ATTVisibilityRow[]
---@field visible? boolean
---@field forceShow? boolean
---@field sourceIgnored? boolean
---@field OnUpdate? fun(self: ATTVisibilityRow, parent?: ATTVisibilityRow, updateGroup?: ATTUpdateGroup): boolean?

-- forceShow is consumed during each pass. Remember which rows asked to keep
-- their parents visible. Weak keys let closed windows release their rows.
---@type table<ATTVisibilityRow, boolean>
local KeepsParentsVisible = setmetatable({}, { __mode = "k" })

--- A visible source-ignored row also needs its path because it adds no progress.
---@param parent? ATTVisibilityRow
---@param group ATTVisibilityRow
---@param visibility ATTVisibility
local function ShowRow(parent, group, visibility)
	group.visible = true
	if visibility == Visibility.ShowWithParents or group.sourceIgnored then
		KeepsParentsVisible[group] = true
		if parent then parent.forceShow = true end
	end
end

BaseSetGroupVisibility = function(parent, group)
	-- Set visible initially based on the global 'default' visibility, or whether the group should inherently be shown
	local visible
	for i=1,#GroupVisibilityChecks do
		visible = GroupVisibilityChecks[i](group)
		-- Apply the visibility to the group
		if visible then
			return ShowRow(parent, group, visible)
		end
	end
end
BaseSetThingVisibility = function(parent, group)
	local visible
	for i=1,#ThingVisibilityChecks do
		visible = ThingVisibilityChecks[i](group)
		-- Apply the visibility to the group
		if visible then
			return ShowRow(parent, group, visible)
		end
	end
end
-- Whether a missing 'progress' and 'total' read as 0 for Things with this metatable, which is so unless their Class
-- has its own functions for them. For those Things a 0 is not kept on the Thing: nearly every Thing has one or both
-- at 0, and a field on each of them costs memory
local ReadsZeroWhenMissing = setmetatable({}, { __mode = "k", __index = function(t, meta)
	local class, zero = meta.__class, app.BaseClass.__class.total
	local result = class and class.progress == zero and class.total == zero or false
	t[meta] = result
	return result
end })
local function UpdateGroup(group, parent)
	group.visible = nil
	if KeepsParentsVisible[group] then KeepsParentsVisible[group] = nil end

	-- local debug = group.itemID == 202183
	-- if debug then app.PrintDebug("UG",group.hash,parent and parent.hash) end

	-- Determine if this user can enter the instance or acquire the item and item is equippable/usable
	-- Things which are determined to be a cost for something else which meets user filters will
	-- be shown anyway, so don't need to undergo a filtering pass
	local isCost = group.isCost
	local valid = isCost or group.forceShow or group.wasFilled
	-- if valid and debug then app.PrintDebug("Pre-valid group as from cost/forceShow/wasFilled/upgrade",group.isCost,group.forceShow,group.wasFilled,group.isUpgrade,app:SearchLink(group)) end
	-- A group with a source parent means it has a different 'real' hierarchy than in the current window
	-- so need to verify filtering based on that instead of only itself
	if not valid then
		if rawget(group, "sourceParent") then
			valid = RecursiveGroupRequirementsFilter(group)
			-- if debug then app.PrintDebug("UG.RGRF",valid,"=>",group.sourceParent.hash) end
		else
			valid = GroupFilter(group)
			-- if debug then app.PrintDebug("UG.GF",valid) end
		end
	end

	if valid then
		-- Set total/progress for this object using its cost/custom information if any
		local customTotal = group.customTotal or 0
		local customProgress = customTotal > 0 and group.customProgress or 0
		local total, progress = customTotal, customProgress

		-- if debug then app.PrintDebug("UG.Init","custom",customProgress,customTotal,"=>",progress,total) end

		-- If this item is collectible, then mark it as such.
		if group.collectible then
			total = total + 1
			if group.collected then
				progress = progress + 1
			end
		end

		-- Set the total/progress on the group
		-- if debug then print("UG.prog",progress,total,group.collectible) end
		local meta = getmetatable(group)
		if meta and ReadsZeroWhenMissing[meta] then
			group.progress = progress > 0 and progress or nil
			group.total = total > 0 and total or nil
		else
			group.progress = progress
			group.total = total
		end
		-- (the cost and upgrade counters are only kept on the group while above 0: a missing one reads as 0,
		-- and most groups have neither, so a field on each of them costs memory)
		group.costTotal = isCost and 1 or nil
		group.upgradeTotal = group.isUpgrade and 1 or nil

		-- Check if this is a group
		local g = group.g
		if g then
			-- if debug then app.PrintDebug("UpdateGroup.g",group.progress,group.total,group.__type) end

			-- skip Character filtering for sub-groups if this Item meets the Ignore BoE filter logic, since it can be moved to the designated character
			-- local ItemBindFilter, NoFilter = app.ItemBindFilter, app.NoFilter
			-- (ItemUnboundSetting is out of date between a change of the setting and OnSettingsRefreshed)
			if ItemUnboundSetting and Filters_ItemUnbound(group) and FilterGet.ItemUnbound() then
				-- app.ItemBindFilter = NoFilter
				-- Toggle only Account-level filtering within this Item and turn off the ItemUnboundSetting to ignore sub-checks for the same logic
				EnterUnboundItem()
				-- app.PrintDebug("Within BoE",group.hash,group.link)
				-- Update the subgroups recursively...
				-- (only pause in here if the pause puts the filter back meanwhile: otherwise the changed filter would be
				-- seen by everything else which runs until it continues)
				local pause = PauseCheck
				if not PauseRestoresFilters then PauseCheck = nil end
				UpdateGroups(group, g)
				PauseCheck = pause
				-- reapply the previous BoE filter
				-- app.PrintDebug("Leaving BoE",group.hash,group.link)
				LeaveUnboundItem()
				-- app.ItemBindFilter = ItemBindFilter
			else
				UpdateGroups(group, g)
			end

			-- if debug then app.PrintDebug("UpdateGroup.g.Updated",group.progress,group.total,group.__type) end
			SetGroupVisibility(parent, group)
		else
			SetThingVisibility(parent, group)
		end

		-- Increment the parent group's totals if the group is not ignored for sources
		if parent and not group.sourceIgnored then
			-- (a group can show its own progress without adding it to its parent's, e.g. a popout's Quest Chain)
			if not group.skipParentTotal then
				local groupTotal, groupProgress = group.total, group.progress
				if groupTotal > 0 then parent.total = parent.total + groupTotal end
				if groupProgress > 0 then parent.progress = parent.progress + groupProgress end
			end
			local cost, upgrade = group.costTotal or 0, group.upgradeTotal or 0
			if cost > 0 then parent.costTotal = (parent.costTotal or 0) + cost end
			if upgrade > 0 then parent.upgradeTotal = (parent.upgradeTotal or 0) + upgrade end
		-- else
			-- print("Ignoring progress/total",group.progress,"/",group.total,"for group",group.text)
		end
	end

	-- if debug then app.PrintDebug("UpdateGroup.Done",group.progress,group.total,group.visible,group.__type) end
	-- debug = nil
	-- return group.visible
end
UpdateGroups = function(parent, g)
	if g then
		local group, onUpdate
		for i=1,#g do
			if PauseCheck and PauseCheck() then return end
			group = g[i]
			-- (groups can be removed while an Update is paused)
			if not group then return end
			onUpdate = group.OnUpdate
			if onUpdate then
				if not onUpdate(group, parent, UpdateGroup) then
					UpdateGroup(group, parent)
				elseif group.visible then
					UpdateGroups(group, group.g)
				end
			else
				UpdateGroup(group, parent)
			end
		end
	end
end
app.UpdateGroups = UpdateGroups

--[[
-- CRIEVE NOTE: This was Classic's UpdateGroups.
-- Keeping this here to do a deep dive later
local UpdateGroups;
local function UpdateGroup(group, parent)
	local visible = false;

	-- Determine if this user can enter the instance or acquire the item.
	if app.GroupFilter(group) then
		-- Check if this is a group
		if group.g then
			-- If this item is collectible, then mark it as such.
			if group.collectible then
				-- An item is a special case where it may have both an appearance and a set of items
				group.progress = group.collected and 1 or 0;
				group.total = 1;
			else
				-- Default to 0 for both
				group.progress = 0;
				group.total = 0;
			end

			-- Update the subgroups recursively...
			visible = UpdateGroups(group, group.g);

			-- If the 'can equip' filter says true
			if app.GroupFilter(group) then
				if not group.sourceIgnored then
					-- Increment the parent group's totals.
					parent.total = (parent.total or 0) + group.total;
					parent.progress = (parent.progress or 0) + group.progress;
				end

				-- If this group is trackable, then we should show it.
				if group.total > 0 and app.GroupVisibilityFilter(group) then
					visible = true;
				elseif app.ShowTrackableThings(group) and not group.saved then
					visible = true;
				elseif ((group.itemID and group.f) or group.sym) and app.Settings.Collectibles.Loot then
					visible = true;
				end
			else
				visible = false;
			end
		else
			-- If the 'can equip' filter says true
			if app.GroupFilter(group) then
				if group.collectible then
					-- Increment the parent group's totals.
					parent.total = (parent.total or 0) + 1;

					-- If we've collected the item, use the "Show Collected Items" filter.
					if group.collected then
						parent.progress = (parent.progress or 0) + 1;
						if app.CollectedItemVisibilityFilter(group) then
							visible = true;
						end
					else
						visible = true;
					end
				elseif app.ShowTrackableThings(group) and not group.saved then
					-- If this group is trackable, then we should show it.
					visible = true;
				elseif ((group.itemID and group.f) or group.sym) and app.Settings.Collectibles.Loot then
					visible = true;
				elseif app.MODE_DEBUG then
					visible = true;
				end
			elseif app.MODE_DEBUG then
				visible = true;
			else
				visible = false;
			end
		end
	end

	-- Set the visibility
	group.visible = visible;
	return visible;
end
UpdateGroups = function(parent, g)
	if g then
		local visible = false;
		for i=1,#g,1 do
			local group = g[i];
			if group.OnUpdate then
				if not group:OnUpdate(parent, UpdateGroup) then
					if UpdateGroup(group, parent) then
						visible = true;
					end
				elseif group.visible then
					visible = true;
				end
			elseif UpdateGroup(group, parent) then
				visible = true;
			end
		end
		return visible;
	end
end
app.UpdateGroups = UpdateGroups;
local GetTimePreciseSec = GetTimePreciseSec;
local TopLevelUpdateGroup = function(group, forceShow)
	-- TODO: Switch to using the DataHandling function "TopLevelUpdateGroup"
	if not SetThingVisibility then return end	-- filters aren't cached before OnStartup (see below)
	group.TLUG = GetTimePreciseSec()
	group.progress = 0;
	group.total = 0;
	group.costTotal = nil
	group.upgradeTotal = nil
	-- app.PrintDebug("TLUG",group.hash)
	-- Root data in Windows should ALWAYS be visible
	-- Data can also be force-shown externally (i.e. when as a search result)
	if group.window or forceShow then
		-- app.PrintDebug("Root Group",group.text)
		group.forceShow = true
	end
	if not (group.OnUpdate and group:OnUpdate()) then
		UpdateGroups(group, group.g);
	end
end
app.TopLevelUpdateGroup = TopLevelUpdateGroup;
]]--

--- A direct update skips siblings, including +Locked quests. Reuse their
--- last visibility checks only if the parent previously needed them.
---@param parent ATTVisibilityRow
---@return boolean?
local function HasChildKeepingParentVisible(parent)
	local children = parent.g
	if not children then return end
	for i=1,#children do
		local child = children[i]
		if KeepsParentsVisible[child] and child.visible then return true end
	end
end

--- Rebuild a single level of the path without recounting any sibling.
---@param parent ATTVisibilityRow
---@param changed ATTVisibilityRow
local function UpdateParentVisibility(parent, changed)
	local wasForced = KeepsParentsVisible[parent]
	if wasForced then KeepsParentsVisible[parent] = nil end

	-- The Tracker keeps log headers and active quests visible even when the
	-- last follow-up reward is collected. Don't rerun other OnUpdate handlers.
	local onUpdate = parent.OnUpdate
	if (onUpdate and onUpdate == app.ForceShowUpdate)
		or KeepsParentsVisible[changed]
		or (wasForced and HasChildKeepingParentVisible(parent)) then
		parent.forceShow = true
	end
	parent.visible = nil
	SetGroupVisibility(rawget(parent, "parent"), parent)
end

-- Adjusts the progress/total of the group's parent chain, and refreshes visibility based on the new values
local function AdjustParentProgress(group, progChange, totalChange, costChange, upgradeChange)
	-- rawget, .parent will default to sourceParent in some cases
	local parent = group and rawget(group, "parent")
	if not parent then return end

	-- app.PrintDebug("APP:",parent.progress,progChange,parent.total,totalChange,costChange,upgradeChange,app:SearchLink(parent))
	-- The tracker lists follow-up quests under a source-ignored header.
	-- They can keep the path visible without contributing any counters.
	if group.sourceIgnored then
		totalChange, progChange, costChange, upgradeChange = 0, 0, 0, 0
	elseif group.skipParentTotal then
		totalChange, progChange = 0, 0
	end
	if totalChange ~= 0 then parent.total = parent.total + totalChange end
	if progChange ~= 0 then parent.progress = parent.progress + progChange end
	if costChange ~= 0 then
		local cost = (parent.costTotal or 0) + costChange
		parent.costTotal = cost ~= 0 and cost or nil
	end
	if upgradeChange ~= 0 then
		local upgrade = (parent.upgradeTotal or 0) + upgradeChange
		parent.upgradeTotal = upgrade ~= 0 and upgrade or nil
	end
	-- Assign cost cache
	-- app.PrintDebug("END:",parent.progress,parent.total)
	-- verify visibility of the group, always a 'group' since it is already a parent of another group, as long as it's not the root window data
	if not parent.window then
		UpdateParentVisibility(parent, group)
	end
	AdjustParentProgress(parent, progChange, totalChange, costChange, upgradeChange)
end
local function AdjustParentVisibility(group)
	local parent = group and rawget(group, "parent")
	if not parent then return end

	if not parent.window then
		group.visible = nil
	end
	if not group.window then
		SetGroupVisibility(parent, group)
	end
	-- app.PrintDebug("APV:",app:SearchLink(group),group.visible,"->",app:SearchLink(parent))
	AdjustParentVisibility(parent)
end

-- For directly applying the full Update operation for the top-level data group within a window
local function TopLevelUpdateGroup(group, forceShow)
	-- The filters are only cached on OnStartup, which waits for the database to load (progressively by default).
	-- Other addons can search through ATT before that (e.g. item overlays at login): leave the group as it is until then
	if not SetThingVisibility then return end
	group.TLUG = GetTimePreciseSec()
	-- (results of the filters from before this Update may be out of date by now)
	if WipeFilterCache then WipeFilterCache() end
	group.progress = 0;
	group.total = 0;
	group.costTotal = nil
	group.upgradeTotal = nil
	-- app.PrintDebug("TLUG",group.hash)
	-- Root data in Windows should ALWAYS be visible
	-- Data can also be force-shown externally (i.e. when as a search result)
	if group.window or forceShow then
		-- app.PrintDebug("Root Group",group.text)
		group.forceShow = true
	end
	-- OnUpdate returns "whether it handled the update for itself"
	-- Recursion to .g should always persist if the group is visible
	if group.OnUpdate then
		if not group:OnUpdate(nil, UpdateGroup) then
			UpdateGroup(group)
		elseif group.visible then
			UpdateGroups(group, group.g)
		end
	else
		UpdateGroup(group)
	end
	-- app.PrintDebugPrior("TLUG",group.hash,group.visible)
end
app.TopLevelUpdateGroup = TopLevelUpdateGroup
-- The pausable Updates which are not yet complete, by the window of their group
local PausedUpdates, PausedUpdateCount = {}, 0
local DGUDelay = 0.5
-- Allows changing the Delayed group update frequency between 0 - 2 seconds, mainly for testing
app.SetDGUDelay = function(delay)
	DGUDelay = math.min(2, math.max(0, tonumber(delay)))
end
-- For directly applying the full Update operation at the specified group, and propagating the difference upwards in the parent hierarchy,
-- then triggering a delayed soft-update of the Window containing the group if any. 'got' indicates that this group was 'gotten'
-- and was the cause for the update
local function DirectGroupUpdate(group)
	-- A paused Update of the whole window has stale totals in the groups it has yet to reach, so a change
	-- inside of it cannot be applied until that Update is done
	if PausedUpdateCount > 0 then
		local window = app.GetRelativeRawWithField(group, "window")
		local update = window and PausedUpdates[window]
		if update then
			local deferred = update.deferred
			if not deferred then
				deferred = {}
				update.deferred = deferred
			end
			if not deferred[group] then
				deferred[group] = true
				deferred[#deferred + 1] = group
			end
			return
		end
	end
	-- DGU OnUpdate needs to run regardless of filtering
	if group.DGUOnUpdate then
		-- app.PrintDebug("DGU:OnUpdate",group.hash)
		group:DGUOnUpdate()
	end
	local window = app.GetRelativeRawWithField(group, "window")
	if window then window:ToggleExtraFilters(true) end
	local wasHidden = app.GetRawRelativeField(group, "visible")
	-- starting an update from a non-top-level group means we need to verify this group should even handle updates based on current filters first
	if wasHidden and not app.RecursiveDirectGroupRequirementsFilter(group) then
		-- app.PrintDebug("DGU:Filtered",group.visible,app:SearchLink(group))
		if window then window:ToggleExtraFilters() end
		return
	end
	local prevTotal, prevProg, prevCost, prevUpgrade
		= group.total, group.progress, group.costTotal or 0, group.upgradeTotal or 0
	local keptParentsVisible = KeepsParentsVisible[group]
	TopLevelUpdateGroup(group)
	local progChange, totalChange, costChange, upgradeChange
		= group.progress - prevProg, group.total - prevTotal, (group.costTotal or 0) - prevCost, (group.upgradeTotal or 0) - prevUpgrade
	-- A +Locked row can appear or disappear without changing any totals.
	if keptParentsVisible ~= KeepsParentsVisible[group]
		or progChange ~= 0 or totalChange ~= 0 or costChange ~= 0 or upgradeChange ~= 0 then
		local isHidden = not group.visible
		-- app.PrintDebug("DGU:Change",window.Suffix,wasHidden,"=>",isHidden,app:SearchLink(group),progChange, totalChange, costChange, upgradeChange)
		if not isHidden or isHidden ~= wasHidden then
			AdjustParentProgress(group, progChange, totalChange, costChange, upgradeChange)
		end
	end
	-- TODO: find some way to handle the link to Fill logic via an Event
	-- After completing the Direct Update, setup a soft-update on the affected Window, if any
	if window then
		-- sometimes we may want to trigger a delayed fill operation on a group, but when attempting the fill originally,
		-- the group may not yet be in a state for proper filling... so we can instead assign the group to trigger a fill
		-- once it received a direct update within a window
		-- TODO: use an Event for this check eventually
		if group.DGU_Fill then
			group.DGU_Fill = nil
			-- app.PrintDebug("DGU_Fill",app:SearchLink(group))
			app.FillGroups(group)
		end
		-- app.PrintDebug("DGU:Update",app:SearchLink(group),">",DGUDelay,window.Suffix,window.Update,window.isQuestChain)
		DelayedCallback(window.Update, DGUDelay, window, window.isQuestChain)
		window:ToggleExtraFilters()
	elseif group.DGU_Fill then
		-- group wants to fill, but isn't yet in a window... so do a delayed DGU again
		if not tonumber(group.DGU_Fill) then
			group.DGU_Fill = 3
		else
			group.DGU_Fill = group.DGU_Fill - 1
		end
		-- give up after a few tries if it doesn't get into a window...
		if group.DGU_Fill <= 0 then
			group.DGU_Fill = nil
			-- app.PrintDebug("DGU_Fill ignored",app:SearchLink(group))
			return
		end
		-- app.PrintDebug("Delayed DGU_Fill",app:SearchLink(group))
		Runner.Run(DirectGroupUpdate, group)
	end
end
app.DirectGroupUpdate = DirectGroupUpdate
app.AdjustParentProgress = AdjustParentProgress

-- Pausable Updates
-- A full Update of a huge group (the Main list) takes far longer than a frame, so it can be run inside a coroutine
-- which gives control back each time it has used its share of a frame. Until it is done:
--   * the totals and visibility inside the group are incomplete
--   * a DirectGroupUpdate inside the group's window is kept in 'update.deferred' for the caller to run afterwards
local SliceStarted, SliceBudget, SliceCalls, CancellingUpdate = 0, 0, 0, nil
-- The pausable Update which is running right now: counts the groups it has reached (in steps of 50)
local SliceUpdate
-- How many groups the last complete pausable Update of a top-level group reached, which is what the progress of
-- its next one is measured against
local LastGroupCounts = setmetatable({}, { __mode = "k" })
local function CheckPause()
	if CancellingUpdate then return true end
	-- only look at the clock every so often
	SliceCalls = SliceCalls + 1
	if SliceCalls >= 50 then
		SliceCalls = 0
		SliceUpdate.count = SliceUpdate.count + 50
		if debugprofilestop() - SliceStarted >= SliceBudget then
			c_yield()
			return CancellingUpdate
		end
	end
end
local function ResumeUpdate(update, check)
	local co = update.co
	-- only this coroutine may pause: whatever else runs an Update while it is paused does it in one go
	PauseCheck = check
	local ok, err = c_resume(co)
	PauseCheck = nil
	if not ok then app.PrintError(err, "PausableUpdate", co) end
	return not ok or c_status(co) == "dead"
end
local function ReleaseUpdate(update)
	update.done = true
	if PausedUpdates[update.window] == update then
		PausedUpdates[update.window] = nil
		PausedUpdateCount = PausedUpdateCount - 1
	end
end
-- Stops a pausable Update. The groups it was inside of are left with incomplete totals, so it has to be
-- followed by another Update of the same group
local function CancelPausableUpdate(update)
	if update.done then return end
	if c_running() ~= update.co then
		-- let it leave every group it is inside of, so that none of them keeps a 'forceShow' meant for this Update
		CancellingUpdate = true
		ResumeUpdate(update, CheckPause)
		CancellingUpdate = nil
	end
	update.deferred = nil
	ReleaseUpdate(update)
	-- (as if it was never Updated, for whoever looks at the group later, e.g. a Mini List's data which is shown again)
	update.group.TLUG = nil
end
app.CancelPausableUpdate = CancelPausableUpdate
-- Whether the Update which is running right now can pause. A group's OnUpdate which has a lot to do
-- should then leave that for later instead (see RunAfterPausedUpdates), since it cannot be paused itself
app.IsUpdatePausable = function() return PauseCheck ~= nil end
-- For the OnUpdate of a group which has a lot to do before the Update can go on (building what it lists): pauses
-- the Update right here once its time for this frame is up. Not from inside a pcall.
-- Returns true when the Update was cancelled in the meantime: whatever was being built is to be dropped then, the
-- next Update asks for it again. Does nothing in an Update which is done in one go.
app.PauseUpdateIfDue = function()
	if PauseCheck ~= CheckPause then return end
	if CancellingUpdate then return true end
	if debugprofilestop() - SliceStarted >= SliceBudget then
		c_yield()
		return CancellingUpdate
	end
end
-- Whether PauseUpdateIfDue would pause (or say that the Update was cancelled) right now. For what has to put
-- something away before it can pause, and doesn't want to do that for nothing.
app.IsUpdatePauseDue = function()
	if PauseCheck ~= CheckPause then return end
	return CancellingUpdate or debugprofilestop() - SliceStarted >= SliceBudget
end
-- A full Update of the group which yields the coroutine it is running in (not from inside a pcall) each time
-- 'isDue' returns true, e.g. a search result built in the background. 'isDue' is called for each group it reaches
app.TopLevelUpdateGroupPausable = function(group, forceShow, isDue)
	if PauseCheck or not isDue then
		return TopLevelUpdateGroup(group, forceShow)
	end
	local function check()
		if not isDue() then return end
		-- Nothing else which Updates while this is paused may use this pause, or see the BoE filter as it is inside of a BoE Item
		PauseCheck, PauseRestoresFilters = nil, nil
		local unbound = InsideUnboundItem
		if unbound then LeaveUnboundItem() end
		c_yield()
		if unbound then EnterUnboundItem() end
		PauseCheck, PauseRestoresFilters = check, true
	end
	PauseCheck, PauseRestoresFilters = check, true
	TopLevelUpdateGroup(group, forceShow)
	PauseCheck, PauseRestoresFilters = nil, nil
end
-- For whoever runs such a coroutine: when it ended with an error, what it had set is still there
app.ClearCoroutinePauses = function()
	PauseCheck, PauseRestoresFilters = nil, nil
	NestPause = nil
	if InsideUnboundItem then LeaveUnboundItem() end
end
-- Prepares a pausable Update of the top-level data group of a window. Nothing runs until ContinuePausableUpdate
app.StartPausableUpdate = function(group)
	local window = group.window or group
	local existing = PausedUpdates[window]
	if existing then CancelPausableUpdate(existing) end
	local update = {
		window = window,
		group = group,
		co = c_create(function() TopLevelUpdateGroup(group) end),
		count = 0,
	}
	PausedUpdates[window] = update
	PausedUpdateCount = PausedUpdateCount + 1
	return update
end
-- Returns about how far along a pausable Update is, as a whole number from 0 to 99, or nil when that isn't known
-- (no earlier Update of the same group to measure it against). Changed filters or content can make it jump.
app.GetPausableUpdatePercent = function(update)
	local last = LastGroupCounts[update.group]
	if not last then return end
	return math.min(99, math.floor(100 * update.count / last))
end
-- Runs a pausable Update for 'budgetMs' milliseconds, or to its end without a budget.
-- Returns true once the Update is complete
app.ContinuePausableUpdate = function(update, budgetMs)
	if update.done then return true end
	-- (asked to continue by something the Update itself is running)
	if c_running() == update.co then return end
	local check
	if budgetMs then
		-- (SliceCalls carries over from the last slice, so that no groups are missing from the count)
		SliceStarted, SliceBudget, SliceUpdate = debugprofilestop(), budgetMs, update
		check = CheckPause
	else
		-- (the rest is done without counting)
		update.uncounted = true
	end
	if ResumeUpdate(update, check) then
		if not update.uncounted and update.count > 0 then LastGroupCounts[update.group] = update.count end
		ReleaseUpdate(update)
		return true
	end
end
-- Trigger a soft-Update of the window containing the specific group, regardless of Filtering/Visibility of the group
local function DirectGroupRefresh(group, immediate)
	local isForceShown = group.forceShow
	-- Allow adjusting visibility only if needed
	if isForceShown then
		AdjustParentVisibility(group)
	end
	local window = app.GetRelativeRawWithField(group, "window")
	if window then
		if immediate then
			-- app.PrintDebug("DGR:Refresh:Now",group.hash,window.Suffix)
			Callback(window.Update, window)
		else
			-- app.PrintDebug("DGR:Refresh:Delay",group.hash,window.Suffix)
			DelayedCallback(window.Update, DGUDelay, window)
		end
	else
		-- app.PrintDebug("DGR:Refresh",group.hash,">",DGUDelay,"No window!",app:SearchLink(group),app.GenerateSourceHash(group))
		-- app.PrintTable(group)
		-- this scenario happens when the meta-group of a DLO used in /att list triggers a DGR on itself
		-- due to it being completely detached from the actual 'list' window
		-- perhaps this is niche enough of an occurrence that we can just try to refresh the 'list' window
		-- in this situation
		-- local window = app.Windows.List
		-- if window and window:IsVisible() then
		-- 	DelayedCallback(window.Update, DGUDelay, window)
		-- end
	end
end
app.DirectGroupRefresh = DirectGroupRefresh
-- Trigger a Redraw of the window containing the specific group
local function DirectGroupRedraw(group, immediate)
	local window = app.GetRelativeRawWithField(group, "window")
	if window then
		if immediate then
			-- app.PrintDebug("DGR:Redraw:Now",group.hash,window.Suffix)
			Callback(window.Redraw, window)
		else
			-- app.PrintDebug("DGR:Redraw:Delay",group.hash,window.Suffix)
			DelayedCallback(window.Redraw, DGUDelay, window)
		end
	else
		-- app.PrintDebug("DGR:Redraw",group.hash,">",DGUDelay,"No window!")
		-- app.PrintTable(group)
		-- this scenario happens when the meta-group of a DLO used in /att list triggers a DGR on itself
		-- due to it being completely detached from the actual 'list' window
		-- perhaps this is niche enough of an occurrence that we can just try to refresh the 'list' window
		-- in this situation
		local window = app.Windows.list
		if window then
			DelayedCallback(window.Redraw, DGUDelay, window)
		end
	end
end
app.DirectGroupRedraw = DirectGroupRedraw
local LIMIT_UPDATE_SEARCH_RESULTS = 10
-- Performs an individual Update pass (either by the provided updateFunc or DirectGroupUpdate) against all search results (e.g. Main list) as well as any hash-matching groups within any other visible ATT windows
-- 'keepSearchCache' is for changes which only alter the Update outcome of cached search results (e.g. the quest log):
-- those results are re-updated on their next use instead of being rebuilt
local function UpdateSearchResults(searchResults, updateFunc, keepSearchCache)
	-- app.PrintDebug("UpdateSearchResults",searchResults and #searchResults)
	if not searchResults or #searchResults == 0 then return end
	-- in extreme cases of tons of search results to update all at once, we will split up the updates to remove the apparent stutter
	if #searchResults > LIMIT_UPDATE_SEARCH_RESULTS then
		local subresults = {}
		for i=1,#searchResults do
			subresults[#subresults + 1] = searchResults[i]
			if i % LIMIT_UPDATE_SEARCH_RESULTS == 0 then
				Runner.Run(UpdateSearchResults, subresults, updateFunc, keepSearchCache)
				subresults = {}
			end
		end
		Runner.Run(UpdateSearchResults, subresults, updateFunc, keepSearchCache)
		return
	end
	-- Update all the results within visible windows
	local hashes = {}
	local found = {}
	local HandleEvent = app.HandleEvent
	updateFunc = updateFunc or DirectGroupUpdate
	-- Directly update the Source groups of the search results, and collect their hashes for updates in other windows
	local result
	for i=1,#searchResults do
		result = searchResults[i]
		hashes[result.hash] = true
		found[#found + 1] = result
	end

	-- loop through visible ATT windows and collect matching groups
	-- app.PrintDebug("Checking Windows...")
	local SearchForSpecificGroups = app.SearchForSpecificGroups
	for suffix,window in pairs(app.Windows) do
		-- Collect matching groups from the updating groups from visible windows other than Main list
		if window.Suffix ~= "Prime" and window:IsVisible() then
			-- app.PrintDebug(window.Suffix)
			SearchForSpecificGroups(found, window.data, hashes)
		end
	end
	-- and the copies in the Shortcuts of the Main list, which aren't the groups in the database
	local shortcuts = app.GetShortcutsGroup and app.GetShortcutsGroup()
	if shortcuts and shortcuts.visible then
		SearchForSpecificGroups(found, shortcuts, hashes)
	end

	-- apply direct updates to all found groups
	-- app.PrintDebug("Updating",#found,"groups")
	for i=1,#found do
		updateFunc(found[i])
	end

	-- Make sure any update events are handled for this Thing in popouts if it actually needs an Update
	if updateFunc == DirectGroupUpdate then
		for i=1,#found do
			HandleEvent("OnSearchResultUpdate", found[i])
		end
		-- TODO: use event
		if keepSearchCache then
			app.MarkSearchResultsForUpdate()
		else
			app.WipeSearchCache()
		end
	end
	-- app.PrintDebug("UpdateSearchResults Done",#searchResults,"=>",#found)
end
-- Pulls all cached fields for the field/id and passes the results into UpdateSearchResults
local function UpdateRawID(field, id, updateFunc, keepSearchCache)
	-- app.PrintDebug("UpdateRawID",field,id)
	if field and id then
		local Timing = app.Timing
		if Timing and Timing.Enabled then Timing.Count("UpdateRawID: " .. tostring(field) .. (updateFunc and updateFunc ~= DirectGroupUpdate and " (redraw only)" or "")) end
		local searchRefs = app.SearchForFieldInAllCaches(field, id)
		if #searchRefs == 0 then return end

		local searchObjs = {}
		-- only updates against actual objs for that field/id are needed, hooked refs via provider or crs etc. are not needed
		local ref
		for i=1,#searchRefs do
			ref = searchRefs[i]
			if ref[field] == id then
				searchObjs[#searchObjs + 1] = ref
			-- 	app.PrintDebug("include",app:SearchLink(ref))
			-- else app.PrintDebug("exclude",app:SearchLink(ref))
			end
		end
		UpdateSearchResults(searchObjs, updateFunc, keepSearchCache)
	end
end
app.UpdateRawID = UpdateRawID
-- Pulls all cached fields for the field/ids and passes the results into UpdateSearchResults
local function UpdateRawIDs(field, ids, updateFunc)
	-- app.PrintDebug("UpdateRawIDs",field,ids and #ids)
	if field and ids and #ids > 0 then
		local Timing = app.Timing
		if Timing and Timing.Enabled then Timing.Count("UpdateRawIDs: " .. tostring(field)) end
		local searchRefs = app.SearchForManyInAllCaches(field, ids)
		if #searchRefs == 0 then return end

		local idHash = {}
		-- simple lookup of the ids
		for i=1,#ids do
			idHash[ids[i]] = true
		end
		local searchObjs = {}
		-- only updates against actual objs for that field/id are needed, hooked refs via provider or crs etc. are not needed
		local ref
		for i=1,#searchRefs do
			ref = searchRefs[i]
			if idHash[ref[field]] then
				searchObjs[#searchObjs + 1] = ref
			-- 	app.PrintDebug("include",app:SearchLink(ref))
			-- else app.PrintDebug("exclude",app:SearchLink(ref))
			end
		end
		UpdateSearchResults(searchObjs, updateFunc)
	end
end
app.UpdateRawIDs = UpdateRawIDs
-- Pulls all cached fields for the field/ids and passes the results into UpdateSearchResults
local function UpdateRawGroups(groups, updateFunc)
	-- app.PrintDebug("UpdateRawGroups",groups and #groups)
	local Timing = app.Timing
	if Timing and Timing.Enabled then Timing.Count("UpdateRawGroups") end
	if groups and #groups > 0 then
		UpdateSearchResults(groups, updateFunc)
	end
end
app.UpdateRawGroups = UpdateRawGroups


---- Group Handling Functionality (creation/merging/nesting) ----


-- Fields which are dynamic or pertain only to the specific ATT window and should never merge automatically
-- Maybe build/add from /base.lua:DefaultFields since those always are able to be dynamic
local MergeSkipFields = {
	-- true -> never
	expanded = true,
	indent = true,
	g = true,
	nmr = true,
	nmc = true,
	progress = true,
	total = true,
	visible = true,
	modItemID = true,
	rawlink = true,
	sourceIgnored = true,
	isCost = true,
	costTotal = true,
	isUpgrade = true,
	upgradeTotal = true,
	iconPath = true,
	hash = true,
	sharedDescription = true,
	-- fields added to a group from GetSearchResults
	tooltipInfo = true,
	working = true,
	-- update cached info
	TLUG = true,
	-- 1 -> only when cloning
	e = 1,
	u = 1,
	phase = 1,
	c = 1,
	up = 1,
	pb = 1,
	pvp = 1,
	races = 1,
	isDaily = 1,
	isWeekly = 1,
	isMonthly = 1,
	isYearly = 1,
	OnUpdate = 1,
	requireSkill = 1,
	modID = 1,
	bonusID = 1,
}
-- Fields on a Thing which are specific to where the Thing is Sourced or displayed in a ATT window
local SourceSpecificFields = {
-- Returns the 'most obtainable' event value from the provided set of event values
	e = function(...)
		-- print("GetMostObtainableValue:")
		-- app.PrintTable(vals)
		local e
		local vals = select("#", ...)
		for i=1,vals do
			e = select(i, ...)
			-- missing e value means NOT requiring an event
			if not e then return end
		end
		return e
	end,
-- Returns the 'most obtainable' unobtainable value from the provided set of unobtainable values
	u = function(...)
		-- app.PrintDebug("GetMostObtainableValue:",...)
		local max, check, new = -1, nil, nil
		local phases = L.PHASES
		local phase, u
		local vals = select("#", ...)
		for i=1,vals do
			u = select(i, ...)
			-- missing u value means NOT unobtainable
			if not u then return end
			phase = phases[u]
			if phase then
				check = phase.state or 0
			else
				-- otherwise it's an invalid unobtainable filter
				app.report("Invalid Unobtainable Filter",u)
				return
			end
			-- track the highest unobtainable value, which is the most obtainable (according to PHASES)
			if check > max then
				new = u
				max = check
			elseif u > new then
				new = u
			end
		end
		-- app.PrintDebug("new:",new)
		return new
	end,
-- Returns the 'most obtainable' phase value from the provided set of phase values (the earliest released phase)
	phase = function(...)
		local phases = L.PHASES
		local new, newBuild, phase, build
		local vals = select("#", ...)
		for i=1,vals do
			phase = select(i, ...)
			-- missing phase value means available in all phases
			if not phase then return end
			build = phases[phase]
			build = build and (build.buildVersion or build.minimumBuildVersion) or 0
			if not new or build < newBuild or (build == newBuild and phase < new) then
				new = phase
				newBuild = build
			end
		end
		return new
	end,
-- Returns the 'earliest' Added with Patch value from the provided set of `awp` values
	awp = function(...)
		local min, awp
		local vals = select("#", ...)
		for i=1,vals do
			awp = select(i, ...)
			-- ignore missing awp...
			-- track the lowest awp value, which is the furthest-future patch
			if awp and (not min or awp < min) then
				min = awp
			end
		end
		return min
	end,
-- Returns the 'highest' Removed with Patch value from the provided set of `rwp` values
	rwp = function(...)
		local max, rwp = -1,nil
		local vals = select("#", ...)
		for i=1,vals do
			rwp = select(i, ...)
			-- missing rwp value means NOT removed
			if not rwp then return end
			-- track the highest rwp value, which is the furthest-future patch
			if rwp > max then
				max = rwp
			end
		end
		return max
	end,
-- Simple boolean
	pvp = true,
	pb = true,
	requireSkill = true,
	-- could be more complex, but for now just prevent showing when not true for all sources
	minReputation = true,
	maxReputation = true,
}
-- Group Merge Handling
local function Assign_Direct(g, k, v)
	g[k] = v
end
local function Assign_Missing(g, k, v)
	if rawget(g, k) == nil then g[k] = v end
end
local function Assign_sourceParent(g, k, v)
	g.sourceParent = v
end
local MergeFuncByKey = setmetatable({
	parent = Assign_sourceParent,

}, { __index = function(t,key)
	return Assign_Direct
end})
local MergeFuncByKeyNoReplace = setmetatable({
	parent = Assign_sourceParent,

}, { __index = function(t,key)
	return Assign_Missing
end})
local MergeFuncByKeyClone = setmetatable({
	parent = Assign_sourceParent,

}, { __index = function(t,key)
	return Assign_Direct
end})
-- The two fields of a single ID and of a list of them are one property (see app.SINGLE_ID_FIELDS): when merging one of
-- them, the other can't stay next to it (or isn't missing when the other one is there)
for one,many in pairs(app.SINGLE_ID_FIELDS) do
	for field,other in pairs({ [one] = many, [many] = one }) do
		MergeFuncByKey[field] = function(g, k, v)
			g[k] = v
			if rawget(g, other) ~= nil then g[other] = nil end
		end
		MergeFuncByKeyNoReplace[field] = function(g, k, v)
			if rawget(g, k) == nil and rawget(g, other) == nil then g[k] = v end
		end
	end
end
-- have merge skip fields do nothing
for k,v in pairs(MergeSkipFields) do
	MergeFuncByKey[k] = app.EmptyFunction
	MergeFuncByKeyNoReplace[k] = app.EmptyFunction
	if v == true then
		MergeFuncByKeyClone[k] = app.EmptyFunction
	end
end
-- have source specific fields do nothing
for k,v in pairs(SourceSpecificFields) do
	MergeFuncByKey[k] = app.EmptyFunction
	MergeFuncByKeyNoReplace[k] = app.EmptyFunction
	MergeFuncByKeyClone[k] = app.EmptyFunction
end
-- Merges the properties of the t group into the g group, making sure not to alter the filterability of the group.
-- Additionally can specify that the object is being cloned so as to skip special merge restrictions
local function MergeProperties(g, t, noReplace, clone)
	if not g or not t then return end
	if g ~= t then
		g.__merge = t.__merge or t
	end
	if noReplace then
		for k,v in pairs(t) do
			MergeFuncByKeyNoReplace[k](g,k,v)
		end
	elseif clone then
		for k,v in pairs(t) do
			MergeFuncByKeyClone[k](g,k,v)
		end
	else
		for k,v in pairs(t) do
			MergeFuncByKey[k](g,k,v)
		end
	end
	-- custom special logic for fields which need to represent the commonality between all Sources of a group
	-- loop through specific fields for custom logic
	-- initial creation of a g object, has no key
	if not g.key then
		for k,_ in pairs(SourceSpecificFields) do
			g[k] = t[k]
		end
	else
		local gk, tk
		for k,f in pairs(SourceSpecificFields) do
			-- existing is set
			gk = g[k]
			-- app.PrintDebug("SSF",k,g,t,gk,rawget(t, k))
			if gk then
				tk = t[k]
				-- no value on merger
				if tk == nil then
					-- app.PrintDebug(g.hash,"remove",k,gk,tk)
					g[k] = nil
				elseif f and type(f) == "function" then
					-- two different values with a compare function
					-- app.PrintDebug(g.hash,"compare",k,gk,tk)
					g[k] = f(gk, tk)
					-- app.PrintDebug(g.hash,"result",g[k])
				end
			end
		end
	end
	-- only copy metatable to g if another hasn't been set already
	if not getmetatable(g) then
		local tmeta = getmetatable(t)
		if tmeta then
			setmetatable(g, tmeta)
		end
	end
end
app.MergeProperties = MergeProperties

-- The base logic for turning a Table of data into an 'object' that provides dynamic information concerning the type of object which was identified
-- based on the priority of possible key values
-- TODO: this priority-based object creation will move to Classes/base.lua -- CloneClassInstance does not suffice in its current state
-- A caller which creates a lot of objects inside of a coroutine (the Mini List building a zone) can set a function
-- which is called for each group whose content is being created, to yield from once its time for the frame is up.
-- It has to take itself away again before it yields: whatever else creates objects meanwhile isn't in that coroutine
local CreateObjectPause
app.SetCreateObjectPause = function(pause) CreateObjectPause = pause end
local function CreateObject(t, rootOnly)
	-- app.PrintDebug("CO",t);
	if not t then return {}; end
	-- already an object, so need to create a new instance of the same data
	if t.key then
		local result = {};
		-- app.PrintDebug("CO.key",t.key,t[t.key],"=>",result);
		MergeProperties(result, t, nil, true);
		-- include the raw g since it will be replaced at the end with new objects
		result.g = t.g;
		t = result;
		-- if not getmetatable(t) then
		-- 	app.PrintDebug(Colorize("Bad CreateObject (key without metatable) used:",app.Colors.ChatLinkError))
		-- 	app.PrintTable(t)
		-- end
		-- app.PrintDebug("Merge done",result.key,result[result.key], t, result);
	-- is it an array of raw data which needs to be turned into an array of usable objects
	elseif t[1] then
		local result = {};
		-- array
		-- app.PrintDebug("CO.[]","=>",result);
		for i=1,#t do
			result[i] = CreateObject(t[i], rootOnly);
		end
		return result;
	-- use the highest-priority piece of data which exists in the table to turn it into an object
	else
		t = app.CreateClassInstance(nil, nil, t)
	end

	-- allows for copying an object without all of the sub-groups
	if rootOnly then
		t.g = nil;
	else
		-- app.PrintDebug("CreateObject key/value",t.key,t[t.key]);
		-- if g, then replace each object in all sub groups with an object version of the table
		local g = t.g;
		if g then
			if CreateObjectPause then CreateObjectPause() end
			local gNew = {};
			for i=1,#g do
				gNew[i] = CreateObject(g[i])
			end
			t.g = gNew;
		end
	end

	return t;
end
app.__CreateObject = CreateObject;
-- Function to ensure a table and recursively any .g groups are properly 'objects', without replacing the table references themselves
local function EnsureObject(t)
	-- app.PrintDebug("EO",t)
	if not t then return end
	-- is it an array of raw data which needs to be turned into an array of usable objects
	if t[1] then
		-- array
		-- app.PrintDebug("EO.[]","=>",t)
		for i=1,#t do
			EnsureObject(t[i])
		end
	-- not an object, so need to convert to an object
	elseif not t.__type then
		-- use the highest-priority piece of data which exists in the table to turn it into an object
		-- no re-assign needed because t itself is now an object
		app.CreateClassInstance(nil, nil, t)
	end

	-- app.PrintDebug("EO key/value",app:SearchLink(t))
	-- ensure objects on all sub-groups
	EnsureObject(t.g)
end
app.EnsureObject = EnsureObject

local function GetHash(t)
	local hash = app.CreateHash(t);
	app.PrintDebug(Colorize("No base .hash for t:",app.Colors.ChatLinkError),hash,t.text,t.__type);
	app.PrintTable(t)
	return hash;
end
local NestObjects
-- Set while a nest of many Objects runs inside a coroutine which may pause during it (see PriorityNestObjectsPausable)
local NestPause
-- Merges an Object into an existing set of Objects so as to not duplicate any incoming Objects
local function MergeObject(g, t, index, newCreate)
	if g and t then
		local hash = t.hash or GetHash(t);
		local o
		for i=1,#g do
			o = g[i]
			if (o.hash or GetHash(o)) == hash then
				MergeProperties(o, t, true);
				NestObjects(o, t.g, newCreate);
				return
			end
		end
		if newCreate then t = CreateObject(t); end
		if index then
			tinsert(g, index, t);
		else
			g[#g + 1] = t
		end
	end
end
-- Nests an Object under another Object, only creating the 'g' group if necessary
-- ex. NestObject(parent, new, newCreate, index)
local function NestObject(p, t, newCreate, index)
	if not p or not t then return end
	local g = p.g;
	if g then
		MergeObject(g, t, index, newCreate);
	elseif newCreate then
		p.g = { CreateObject(t) };
	else
		p.g = { t };
	end
end
-- Merges multiple Objects into an existing set of Objects so as to not duplicate any incoming Objects
-- ex. MergeObjects(group, group2, newCreate)
local function MergeObjects(g, g2, newCreate)
	if not g or not g2 then return end
	if #g2 > 25 then
		local t, hash, hashObj
		local hashTable = {}
		local o
		for i=1,#g do
			o = g[i]
			local hash = o.hash or GetHash(o);
			if hash then
				-- are we merging the same object multiple times from one group?
				hashObj = hashTable[hash]
				if hashObj then
					-- don't replace existing properties
					MergeProperties(hashObj, o, true);
				else
					hashTable[hash] = o;
				end
			end
		end
		if newCreate then
			for i=1,#g2 do
				if NestPause then NestPause() end
				o = g2[i]
				hash = o.hash or GetHash(o);
				-- print("_",hash);
				if hash then
					t = hashTable[hash];
					if t then
						MergeProperties(t, o, true);
						NestObjects(t, o.g, newCreate);
					else
						t = CreateObject(o);
						hashTable[hash] = t;
						g[#g + 1] = t
					end
				else
					g[#g + 1] = CreateObject(o)
				end
			end
		else
			for i=1,#g2 do
				if NestPause then NestPause() end
				o = g2[i]
				hash = o.hash or GetHash(o);
				-- print("_",hash);
				if hash then
					t = hashTable[hash];
					if t then
						MergeProperties(t, o, true);
						NestObjects(t, o.g);
					else
						hashTable[hash] = o;
						g[#g + 1] = o
					end
				else
					g[#g + 1] = CreateObject(o)
				end
			end
		end
	else
		for i=1,#g2 do
			MergeObject(g, g2[i], nil, newCreate)
		end
	end
end
-- Nests multiple Objects under another Object, only creating the 'g' group if necessary
-- ex. NestObjects(parent, groups, newCreate)
NestObjects = function(p, g, newCreate)
	if not g then return; end
	local pg = p.g;
	if pg then
		MergeObjects(pg, g, newCreate);
	elseif #g > 0 then
		pg = {}
		p.g = pg
		MergeObjects(pg, g, newCreate);
	end
end
-- Nests multiple Objects under another Object using an optional set of functions to determine priority on the adding of objects, only creating the 'g' group if necessary
-- ex. PriorityNestObjects(parent, groups, newCreate, function1, function2, ...)
local function PriorityNestObjects(p, g, newCreate, ...)
	if not g or #g == 0 then return; end
	local pFuncs = {...};
	if pFuncs[1] then
		-- app.PrintDebug("PriorityNestObjects",#pFuncs,"Priorities",#g,"Objects")
		-- setup containers for the priority buckets
		local pBuckets, pBucket, skipped = {}, nil, nil;
		for i=1,#pFuncs do
			pBuckets[i] = {}
		end
		-- check each object
		local o
		for i=1,#g do
			if NestPause then NestPause() end
			o = g[i]
			-- check each priority function
			for i=1,#pFuncs do
				-- if the function matches, put the object in the bucket
				if pFuncs[i](o) then
					-- app.PrintDebug("Matched Priority Function",i,o.hash)
					pBucket = pBuckets[i];
					pBucket[#pBucket + 1] = o
					break;
				end
			end
			-- no bucket was found, put in skipped
			if not pBucket then
				-- app.PrintDebug("No Priority",o.hash)
				if skipped then skipped[#skipped + 1] = o
				else skipped = { o }; end
			end
			-- reset bucket
			pBucket = nil;
		end
		-- then nest each bucket in order of priority
		for i=1,#pBuckets do
			-- app.PrintDebug("Nesting Priority Bucket",i,#pBucket)
			NestObjects(p, pBuckets[i], newCreate);
			-- app.PrintDebug(".g",p.g and #p.g)
		end
		-- and nest anything skipped
		-- app.PrintDebug("Nesting Skipped",skipped and #skipped)
		NestObjects(p, skipped, newCreate);
		-- app.PrintDebug(".g",p.g and #p.g)
	else
		NestObjects(p, g, newCreate);
	end
	-- app.PrintDebug("PNO-Done",#pFuncs,"Priorities",#g,"Objects",p.g and #p.g)
end
-- Merges multiple sources of an object into a single object. Can specify to clean out all sub-groups of the result
app.MergedObject = function(group, rootOnly)
	if not group or not group[1] then return group; end
	local merged = CreateObject(group[1], rootOnly);
	for i=2,#group do
		MergeProperties(merged, group[i]);
	end
	-- for a merged object, clean any other references it might still have
	merged.sourceParent = nil;
	merged.parent = nil;
	if rootOnly then
		merged.g = nil;
	end
	return merged;
end
app.MergeObject = MergeObject
app.MergeObjects = MergeObjects
app.NestObject = NestObject
app.NestObjects = NestObjects
app.PriorityNestObjects = PriorityNestObjects
-- PriorityNestObjects which calls 'pause' for each Object. 'pause' may yield the coroutine this is running in
-- (it must not be called from inside a pcall), e.g. a search result built in the background
app.PriorityNestObjectsPausable = function(pause, p, g, newCreate, ...)
	if NestPause or not pause then
		return PriorityNestObjects(p, g, newCreate, ...)
	end
	local function check()
		-- (nothing else which nests while this is paused may use this pause)
		NestPause = nil
		pause("nest")
		NestPause = check
	end
	NestPause = check
	PriorityNestObjects(p, g, newCreate, ...)
	NestPause = nil
end
