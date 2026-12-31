-- App locals
local _, app = ...;
local L = app.L
local InsertChatLink = app.WOWAPI.InsertChatLink;

-- Global locals
local coroutine,ipairs,pairs,pcall,math,rawget,select,tostring,type,tremove,wipe,tonumber
	= coroutine,ipairs,pairs,pcall,math,rawget,select,tostring,type,tremove,wipe,tonumber
local CreateFrame,GetCursorPosition,IsModifierKeyDown,GetTimePreciseSec
	= CreateFrame,GetCursorPosition,IsModifierKeyDown,GetTimePreciseSec;
local GetAddOnMetadata = app.WOWAPI.GetAddOnMetadata;
local wipearray = app.wipearray

--- Shared game tooltip extended with ATT icon, model, and reference display helpers.
---@class ATTGameTooltip: GameTooltip
local GameTooltip = GameTooltip;
local RETRIEVING_DATA = RETRIEVING_DATA;
local IsRetrieving = app.Modules.RetrievingData.IsRetrieving;
local issecretvalue = app.WOWAPI.issecretvalue
local debugprofilestop = debugprofilestop;
local Callback = app.CallbackHandlers.Callback
local DelayedCallback = app.CallbackHandlers.DelayedCallback

-- Some common UI functions (TBD)
app.UI = {
	OnClick = {
		IgnoreClicks = function()
			return true
		end,
		IgnoreRightClick = function(row, button)
			return button == "RightButton"
		end,
		OnlySortingRightClick = function(row, button)
			if button == "LeftButton" then return end

			return button == "RightButton" and not IsShiftKeyDown()
		end,
	}
}

-- Expand States
-- What 'expanded' of a group in a window means:
--   nil: collapsed, unless the group above it passes its state down (see 2): then as that one
--   false: collapsed, whatever the group above it is
--   1 (or true): expanded, and nothing more: the groups in it are as expanded as they are themselves
--   2: expanded along with everything below it. A group below it which is left at nil takes on this state (and passes
--      it on in turn), so content which is added or copied anew later on shows expanded as well, and expanding
--      everything is no walk through every group.
-- A group which is given 2 (or everything in it collapsed) has the states of the groups below it cleared first, so
-- that all of them take on its state again (see SetExpandedAll).
-- A group marked 'collapsedByDefault' and left at nil doesn't take on a 2 from above it.
local EXPAND_ALL = 2
app.EXPAND_ALL = EXPAND_ALL
-- Whether the group takes on a 2 from the groups above it
local function InheritsExpandAll(group)
	local parent = group.parent
	local e
	while parent do
		e = parent.expanded
		if e == EXPAND_ALL then return true end
		-- (anything else stops it: 1 passes nothing down, and a collapsed one shows nothing below it)
		if e ~= nil or parent.collapsedByDefault then return false end
		parent = parent.parent
	end
	return false
end
-- The state of a group as it shows: nil (collapsed), 1 or true (expanded), or 2 (expanded, as is all of its content).
-- 'inherited': whether the group above it passes down a 2, when the caller knows that already.
local function GetExpandedState(group, inherited)
	local e = group.expanded
	if e == nil then
		if group.collapsedByDefault then return end
		if inherited == nil then inherited = InheritsExpandAll(group) end
		return inherited and EXPAND_ALL or nil
	end
	return e or nil
end
app.GetExpandedState = GetExpandedState
-- Clears the states of what is in the group, so that it takes on the group's state again.
-- 'expanding': a group marked 'collapsedByDefault' stays collapsed through the first time everything around it is
-- expanded (e.g. in a new popout), and takes it on from then on.
local function ClearExpandedBelow(group, expanding, visited)
	local g = group.g
	if not g then return end
	local o
	for i=1,#g do
		o = g[i]
		-- (a group which is listed in more than one place is cleared once)
		if not visited[o] then
			visited[o] = true
			if expanding and o.collapsedByDefault then
				o.collapsedByDefault = nil
				-- (one which was opened by itself stays open, as does what is in it)
				if not o.expanded then o.expanded = false end
			else
				o.expanded = nil
				ClearExpandedBelow(o, expanding, visited)
			end
		end
	end
end
-- Expands the group along with everything in it (2), or collapses it and everything in it
local function SetExpandedAll(group, expanded)
	if expanded then
		group.expanded = EXPAND_ALL
	else
		group.expanded = false
	end
	ClearExpandedBelow(group, expanded, {})
end
app.SetExpandedAll = SetExpandedAll

local GetProgressColorText = app.Modules.Color.GetProgressColorText;
local function GetPhaseTexture(group, id)
	if not id then return; end
	local phase = L.PHASES[id];
	if phase then
		if not phase.buildVersion and group.itemID then
			local b = group.b or 0;
			if id ~= 1 and (b == 2 or b == 0) then	-- BoE or Unbound on non-NYI
				return L.UNOBTAINABLE_ITEM_TEXTURES[2];
			end
		end
		if not phase.buildVersion or app.GameBuildVersion < phase.buildVersion then
			return L.UNOBTAINABLE_ITEM_TEXTURES[phase.state];
		end
	end
end
local function GetUnobtainableTexture(group)
	if not group then return; end
	if type(group) ~= "table" then
		-- This function shouldn't be used with only u anymore!
		app.report("Invalid use of GetUnobtainableTexture", group);
		return;
	end

	-- Determine the texture color, default is green for events.
	local texture = GetPhaseTexture(group, group.u) or GetPhaseTexture(group, group.phase);
	if texture then return texture; end
	if group.e then
		return L.UNOBTAINABLE_ITEM_TEXTURES[app.Modules.Events.FilterIsEventActive(group) and 5 or 4];
	end
	-- any item which is 'missing' will show as unobtainable to differentiate itself (maybe new icon sometime?)
	if group.itemID and group._missing then
		return L.UNOBTAINABLE_ITEM_TEXTURES[6]
	end
end
local function GetCatalystIcon(data, iconOnly)
	if data.filledCatalyst then
		return L[iconOnly and "CATALYST_ICON" or "CATALYST_TEXT"];
	end
end
-- The legend reserves texture index zero for content unavailable to this
-- character. Quest tooltips also use it when listing related quests.
app.UI.UnavailableOnCharacterIcon = "|T" .. L.UNOBTAINABLE_ITEM_TEXTURES[0] .. ":0|t"
local function GetCollectibleIcon(data, iconOnly)
	if data.isOneTimeQuestUnavailable then
		if iconOnly then return app.UI.UnavailableOnCharacterIcon end
		-- Before the Parser exports this label, indexing L would cache UNKNOWN.
		return rawget(L, "QUEST_UNAVAILABLE_ON_CHARACTER") or "Unavailable to this character"
	end
	if data.collectible then
		local collected = data.collected
		if not collected and data.collectedwarband then
			return iconOnly and L.COLLECTED_WARBAND_ICON or L.COLLECTED_WARBAND;
		end
		return iconOnly and app.GetCollectionIcon(collected) or app.GetCollectionText(collected);
	end
end
local function GetCostIconForRow(data, iconOnly)
	-- cost only if itself is a cost
	if data.isCost or data.isOwnedCost or (data.progress == data.total and (data.costTotal or 0) > 0) then
		return L[iconOnly and "COST_ICON" or "COST_TEXT"];
	end
end
local function GetCostIconForTooltip(data, iconOnly)
	-- cost only if itself is a cost
	if data.isCost or data.isOwnedCost then
		return L[iconOnly and "COST_ICON" or "COST_TEXT"];
	end
end
local function GetIndicatorIcon(group)
	-- Returns an applicable Indicator Icon Texture for the specific group if one can be determined
	-- Use the group's own indicator if defined
	local groupIndicator = group.indicatorIcon
	if groupIndicator then return groupIndicator end

	-- Otherwise use some common logic
	if group.saved then
		if group.parent and group.parent.locks or group.repeatable then
			return app.asset("known");
		else
			return app.asset("known_green");
		end
	end
	return GetUnobtainableTexture(group);
end
-- Bounty (marks a Thing which players are asked to report on; uses the Bounty window's icon)
local BountyIcon, BountyText
local function GetBountyIcon(data, iconOnly)
	if data.isBounty then
		if not BountyIcon then
			local header = app.CreateCustomHeader(app.HeaderConstants.UI_BOUNTY_WINDOW)
			BountyIcon = "|T" .. (header and header.icon or 236188) .. ":0|t"
			BountyText = BountyIcon .. " |cffdedade" .. (L.BOUNTY or "Bounty") .. "|r"
		end
		return iconOnly and BountyIcon or BountyText
	end
end
local function GetReagentIcon(data, iconOnly)
	if data.filledReagent then
		return L[iconOnly and "REAGENT_ICON" or "REAGENT_TEXT"];
	end
end
local function GetUpgradeIconForRow(data, iconOnly)
	-- upgrade only for filled groups, or if itself is an upgrade
	if data.isUpgrade or (data.progress == data.total and (data.upgradeTotal or 0) > 0) then
		return L[iconOnly and "UPGRADE_ICON" or "UPGRADE_TEXT"];
	end
end
local function GetUpgradeIconForTooltip(data, iconOnly)
	-- upgrade only if itself has an upgrade
	if data.collectibleAsUpgrade then
		return L[iconOnly and "UPGRADE_ICON" or "UPGRADE_TEXT"];
	end
end
local function GetTrackableIcon(data, iconOnly, forSaved)
	if data.trackable then
		local saved = data.saved;
		-- only show if the data is saved, or is not repeatable
		if saved or not rawget(data, "repeatable") then
			if forSaved then
				-- if for saved, we ignore if it is un-saved for less clutter
				if saved then
					return iconOnly and app.GetCompletionIcon(saved) or app.GetSavedText(saved);
				end
			else
				return iconOnly and app.GetCompletionIcon(saved) or app.GetCompletionText(saved);
			end
		end
	end
end

local __Text = {}
local function GetProgressTextForRow(data, forceTracking)
	-- build the row text from left to right with possible info
	-- Reagent (show reagent icon)
	-- NOTE: creating a new table is *slightly* (0-0.5%) faster but generates way more garbage memory over time
	app.wipearray(__Text)
	local icon = GetReagentIcon(data, true);
	if icon then
		__Text[#__Text + 1] = icon
	end
	-- Cost (show cost icon)
	icon = GetCostIconForRow(data, true);
	if icon then
		__Text[#__Text + 1] = icon
	end
	-- Upgrade (show upgrade icon)
	icon = GetUpgradeIconForRow(data, true);
	if icon then
		__Text[#__Text + 1] = icon
	end
	-- Upgrade (show upgrade icon)
	icon = GetCatalystIcon(data, true);
	if icon then
		__Text[#__Text + 1] = icon
	end
	-- Progress Achievement
	local statistic = data.statistic
	if statistic then
		__Text[#__Text + 1] = "["..statistic.."]"
	end
	-- Collectible
	local stateIcon = GetCollectibleIcon(data, true)
	if stateIcon then
		__Text[#__Text + 1] = stateIcon
		-- don't need to force tracking icon since it's a collectible Thing directly
		forceTracking = nil
	end
	-- Container
	local isContainer = data.isContainer
	if isContainer then
		__Text[#__Text + 1] = GetProgressColorText(data.progress or 0, data.total)
	end
	-- Non-collectible/total Container (only contains visible, non-collectibles...)
	if not stateIcon and not isContainer then
		local g = data.g;
		if g and #g > 0 then
			local headerText;
			if GetExpandedState(data) then
				headerText = "---";
			else
				headerText = "+++";
			end
			__Text[#__Text + 1] = headerText
		end
	end

	-- Trackable (Only if no other text available)
	if #__Text == 0 or forceTracking then
		stateIcon = GetTrackableIcon(data, true)
		if stateIcon then
			__Text[#__Text + 1] = stateIcon
		end
	end

	-- Bounty
	icon = GetBountyIcon(data, true)
	if icon then
		__Text[#__Text + 1] = icon
	end

	return app.TableConcat(__Text, nil, "", " ");
end
local function GetProgressTextForTooltip(data)
	-- build the row text from left to right with possible info
	-- NOTE: creating a new table is *slightly* (0-0.5%) faster but generates way more garbage memory over time
	app.wipearray(__Text)
	local iconOnly = app.Settings:GetTooltipSetting("ShowIconOnly");
	-- Reagent (show reagent icon)
	local icon = GetReagentIcon(data, iconOnly);
	if icon then
		__Text[#__Text + 1] = icon
	end
	-- Cost (show cost icon)
	icon = GetCostIconForTooltip(data, iconOnly);
	if icon then
		__Text[#__Text + 1] = icon
	end
	-- Upgrade (show upgrade icon)
	icon = GetUpgradeIconForTooltip(data, iconOnly);
	if icon then
		__Text[#__Text + 1] = icon
	end
	-- Catalyst (show catalyst icon)
	icon = GetCatalystIcon(data, iconOnly);
	if icon then
		__Text[#__Text + 1] = icon
	end
	-- Collectible
	local stateIcon = GetCollectibleIcon(data, iconOnly)
	if stateIcon then
		__Text[#__Text + 1] = stateIcon
	end
	-- Saved (only certain data types)
	if data.npcID then
		stateIcon = GetTrackableIcon(data, iconOnly, true)
		if stateIcon then
			__Text[#__Text + 1] = stateIcon
		end
	end
	-- After a chain redraw the account setting can make the quest look
	-- collectible again. A single remaining reward still needs its count.
	if data.isContainer or (data.total == 1 and data.isOneTimeQuestUnavailable) then
		__Text[#__Text + 1] = GetProgressColorText(data.progress or 0, data.total)
	end

	-- Trackable (Only if no other text available)
	if #__Text == 0 then
		stateIcon = GetTrackableIcon(data, iconOnly)
		if stateIcon then
			__Text[#__Text + 1] = stateIcon
		end
	end

	-- Bounty
	icon = GetBountyIcon(data, iconOnly)
	if icon then
		__Text[#__Text + 1] = icon
	end

	return app.TableConcat(__Text, nil, "", " ");
end
app.GetProgressTextForRow = GetProgressTextForRow;
app.GetProgressTextForTooltip = GetProgressTextForTooltip
app.GetIndicatorIcon = GetIndicatorIcon
app.GetUnobtainableTexture = GetUnobtainableTexture

--[[
-- This was Classic's original version.
local function GetProgressTextForRow(data)
	local total = data.total;
	if total and (total > 1 or (total > 0 and not data.collectible)) then
		return GetProgressColorText(data.progress or 0, total);
	elseif data.collectible then
		return app.GetCollectionIcon(data.collected);
	elseif data.trackable then
		return app.GetCompletionIcon(data.saved);
	end
end
local function GetProgressTextForTooltip(data)
	local iconOnly = app.Settings:GetTooltipSetting("ShowIconOnly");
	if iconOnly then return GetProgressTextForRow(data); end

	if data.total and (data.total > 1 or (data.total > 0 and not data.collectible)) then
		return GetProgressColorText(data.progress or 0, data.total);
	elseif data.collectible or (data.spellID and data.itemID and data.trackable) then
		return app.GetCollectionText(data.collected);
	elseif data.trackable then
		return app.GetCompletionText(data.saved);
	end
end
app.GetProgressTextForRow = GetProgressTextForRow;
app.GetProgressTextForTooltip = GetProgressTextForTooltip;
]]--

-- Generates a summary string containing race, class, and progress text
local __Summary = {}
local function BuildDataSummary(data)
	-- NOTE: creating a new table is *slightly* (0-0.5%) faster but generates way more garbage memory over time
	app.wipearray(__Summary)
	local requireSkill = data.requireSkill
	if requireSkill then
		local profIcon = app.WOWAPI.GetTradeSkillTexture(requireSkill) or app.WOWAPI.GetSpellIcon(requireSkill)
		if profIcon then
			__Summary[#__Summary + 1] = "|T"
			__Summary[#__Summary + 1] = profIcon
			__Summary[#__Summary + 1] = ":0|t "
		end
	end
	-- TODO: races
	local specs = data.specs;
	if specs and #specs > 0 then
		__Summary[#__Summary + 1] = app.GetSpecsString(specs, false, false)
	else
		local classes = data.c
		if classes and #classes > 0 then
			__Summary[#__Summary + 1] = app.GetClassesString(classes, false, false)
		end
	end
	__Summary[#__Summary + 1] = GetProgressTextForRow(data) or ""
	return app.TableConcat(__Summary, nil, "", "")
end
app.ExtendBaseClassHandler("summaryText", BuildDataSummary);

if not C_ContentTracking then
	app.AddContentTracking = function(group)
		app.print("Content Tracking is not supported in this game version!")
	end
else
	local IsTracking, StartTracking, StopTracking
		= C_ContentTracking.IsTracking, C_ContentTracking.StartTracking, C_ContentTracking.StopTracking
	app.AddContentTracking = function(group)
		-- if this group is currently tracked
		local sourceID, mountID, achievementID, questID = group.sourceID, group.mountJournalID, group.achievementID, group.questID
		local type = sourceID and 0
					or mountID and 1
					or achievementID and 2
					or nil
		if type then
			local id = type == 1 and mountID
					or type == 2 and achievementID
					or sourceID
			if IsTracking(type,id) then
				-- app.PrintDebug("StopTracking",type,id)
				StopTracking(type, id, Enum.ContentTrackingStopType.Manual)
			else
				-- app.PrintDebug("StartTracking",type,id)
				StartTracking(type, id)
			end
			return true
		end
		-- Quests can be tracked using another API
		if questID then
			-- Add tracking
			if C_QuestLog.AddQuestWatch(questID) or C_QuestLog.AddWorldQuestWatch(questID) then
				return true
			end
			-- Remove tracking
			if C_QuestLog.RemoveQuestWatch(questID) or C_QuestLog.RemoveWorldQuestWatch(questID) then
				return true
			end
		end
	end
end

-- Window Creation
app.WindowDefinitions = {};
app.Windows = {};

-- Window Color Management
local function ApplyWindowColor(window)
	-- Apply the user-set colours
	local rBg, gBg, bBg, aBg, rBd, gBd, bBd, aBd = app.Settings.GetWindowColors()

	if window then
		window:SetBackdropColor(rBg, gBg, bBg, aBg)
		window:SetBackdropBorderColor(rBd, gBd, bBd, aBd)
	else
		for suffix, window in pairs(app.Windows) do
			window:SetBackdropColor(rBg, gBg, bBg, aBg)
			window:SetBackdropBorderColor(rBd, gBd, bBd, aBd)
		end
	end
end

-- Window Style Management (see the Appearance settings)
local WindowStyle = {
	outline = "",
	scale = 1,
	spacing = 4,
	scrollBar = true,
};
local SQUARE_TEXTURE = "Interface\\Buttons\\WHITE8X8";
local Backdrops = {
	default = {
		bgFile = 137056,
		edgeFile = 137057,
		tile = true, tileSize = 16, edgeSize = 16,
		insets = { left = 4, right = 4, top = 4, bottom = 4 }
	},
	noborders = {
		bgFile = 137056,
		tile = true, tileSize = 16,
		insets = { left = 0, right = 0, top = 0, bottom = 0 }
	},
	-- Square borders by their thickness
	square = setmetatable({}, { __index = function(t, size)
		local backdrop = {
			bgFile = 137056,
			edgeFile = SQUARE_TEXTURE,
			tile = true, tileSize = 16, edgeSize = size,
			insets = { left = size, right = size, top = size, bottom = size }
		};
		t[size] = backdrop;
		return backdrop;
	end }),
}
local function GetWindowBackdrop()
	if WindowStyle.hideBorders then return Backdrops.noborders; end
	return WindowStyle.inset and Backdrops.square[WindowStyle.inset] or Backdrops.default;
end
app.GetWindowBackdrop = GetWindowBackdrop;
-- The fonts of the rows are copies of the game's fonts, unless nothing is customized
local RowFonts = {};
local function UpdateRowFont(name, font)
	local path, size, flags = _G[name]:GetFont();
	font:CopyFontObject(_G[name]);
	size = size * WindowStyle.scale;
	if WindowStyle.outline ~= "" then flags = WindowStyle.outline; end
	-- Not every font file can be used
	if WindowStyle.font and pcall(font.SetFont, font, WindowStyle.font, size, flags or "") and font:GetFont() == WindowStyle.font then return; end
	font:SetFont(path, size, flags or "");
end
local function GetRowFont(name)
	if not WindowStyle.customFont then return name; end
	local font = RowFonts[name];
	if not font then
		font = CreateFont("ATTRowFont" .. name);
		RowFonts[name] = font;
		UpdateRowFont(name, font);
	end
	return font;
end
app.GetRowFont = GetRowFont;
local function UpdateWindowStyle()
	local settings = app.Settings;
	local fontName = settings:GetTooltipSetting("Row:Font") or "";
	WindowStyle.font = fontName ~= "" and settings.GetFontPath(fontName) or nil;
	WindowStyle.outline = settings:GetTooltipSetting("Row:FontOutline") or "";
	WindowStyle.scale = tonumber(settings:GetTooltipSetting("Row:FontScale")) or 1;
	WindowStyle.spacing = tonumber(settings:GetTooltipSetting("Row:Spacing")) or 4;
	WindowStyle.customFont = WindowStyle.font or WindowStyle.outline ~= "" or WindowStyle.scale ~= 1;
	WindowStyle.scrollBar = settings:GetTooltipSetting("Window:ShowScrollBar") and true or false;
	WindowStyle.hideBorders = settings:GetTooltipSetting("Window:HideBorders");
	-- The space the border takes up, the rounded one has its own
	WindowStyle.inset = WindowStyle.hideBorders and 0
		or settings:GetTooltipSetting("Window:BorderStyle") == "square" and (tonumber(settings:GetTooltipSetting("Window:BorderSize")) or 1) or nil;
	WindowStyle.titleColor = settings:Get("Window:TitleColor");
	WindowStyle.highlightColor = settings:Get("Window:HighlightColor");
	if WindowStyle.customFont then
		for name,font in pairs(RowFonts) do UpdateRowFont(name, font); end
	end
end
-- Without the scroll bar, only the first row leaves room for the close button
local CLOSE_BUTTON_ROOM = 16;
local function ApplyRowStyle(row)
	local font = GetRowFont(row.lastFont or "GameFontNormal");
	row.Label:SetFontObject(font);
	row.Summary:SetFontObject(font);
	local rowHeight = select(2, row.Label:GetFont()) + WindowStyle.spacing;
	row:SetHeight(rowHeight);

	-- The icons are as high as the text
	local lineHeight = row.Label:GetLineHeight();
	local pad = (rowHeight - lineHeight) / 2;
	row.Texture:SetPoint("BOTTOM", row, "BOTTOM", 0, pad);
	row.Texture:SetPoint("TOP", row, "TOP", 0, -pad);
	row.Texture:SetWidth(lineHeight);
	row.Texture.context = nil;
	row.Texture.Background.atlas = nil;
	row.Texture.Background:SetWidth(rowHeight);
	row.Texture.Border:SetWidth(rowHeight);
	row.Indicator:SetPoint("RIGHT", row.Texture, "LEFT", -pad, 0);
	row.Indicator:SetPoint("BOTTOM", row, "BOTTOM", 0, pad);
	row.Indicator:SetPoint("TOP", row, "TOP", 0, -pad);
	row.Indicator:SetWidth(lineHeight);

	local color = WindowStyle.highlightColor;
	local highlight = row:GetHighlightTexture();
	if color and highlight then
		-- The game's highlight is yellow, so it needs to lose its color to get another one
		local r, g, b, a = tonumber(color.r) or 1, tonumber(color.g) or 1, tonumber(color.b) or 1, tonumber(color.a) or 1;
		highlight:SetDesaturated(r < 1 or g < 1 or b < 1);
		highlight:SetVertexColor(r, g, b, a);
	end

	local room = WindowStyle.scrollBar and 0 or CLOSE_BUTTON_ROOM;
	if row.index == 0 then
		row:SetPoint("TOPRIGHT", -room, 0);
		-- The title background also goes behind the close button
		local container = row:GetParent();
		row.TitleBackground:ClearAllPoints();
		row.TitleBackground:SetPoint("TOPLEFT", row);
		row.TitleBackground:SetPoint("BOTTOM", row);
		row.TitleBackground:SetPoint("RIGHT", container:GetParent(), "RIGHT", -(WindowStyle.inset or 5), 0);
		color = WindowStyle.titleColor;
		if color then
			row.TitleBackground:SetColorTexture(tonumber(color.r) or 0, tonumber(color.g) or 0, tonumber(color.b) or 0, tonumber(color.a) or 0);
		end
	elseif row.index == 1 then
		row:SetPoint("TOPRIGHT", row.aboveRow, "BOTTOMRIGHT", room, 0);
	end
end
local function ApplyWindowStyle(window)
	window:SetContainerPoints(WindowStyle.hideBorders)
	window:SetCloseButtonPoints(WindowStyle.hideBorders)
	window:SetScrollBarPoints(WindowStyle.hideBorders)
	window:SetGripPoints(WindowStyle.hideBorders)
	-- Rows are created when they're first indexed, so only go through the existing ones
	local rows = window.Container.rows;
	for i=1,#rows do ApplyRowStyle(rows[i]); end
end
local function ApplyStyleToAllWindows()
	UpdateWindowStyle();
	for suffix, window in pairs(app.Windows) do
		ApplyWindowStyle(window);
	end
	ApplyWindowColor();
	for suffix, window in pairs(app.Windows) do
		if window:IsShown() then window:Refresh(); end
	end
end
app.ApplyStyleToAllWindows = ApplyStyleToAllWindows;
local OnSetHooks = {
	General = {
		["Window:BackgroundColor"] = ApplyWindowColor,
		["Window:BorderColor"] = ApplyWindowColor,
		["Window:TitleColor"] = ApplyStyleToAllWindows,
		["Window:HighlightColor"] = ApplyStyleToAllWindows,
	},
	Tooltips = {
		["Window:UseClassForBorder"] = ApplyWindowColor,
		["Window:HideBorders"] = ApplyStyleToAllWindows,
		["Window:BorderStyle"] = ApplyStyleToAllWindows,
		["Window:BorderSize"] = ApplyStyleToAllWindows,
		["Window:ShowScrollBar"] = ApplyStyleToAllWindows,
		["Row:Font"] = ApplyStyleToAllWindows,
		["Row:FontOutline"] = ApplyStyleToAllWindows,
		["Row:FontScale"] = ApplyStyleToAllWindows,
		["Row:Spacing"] = ApplyStyleToAllWindows,
	}
}
app.AddEventHandler("Settings.OnSet", function(context, setting, value)
	context = OnSetHooks[context]
	if not context then return end

	context = context[setting]
	if not context then return end

	context()
end)
app.AddEventHandler("OnStartup", function()
	ApplyWindowColor();
end)
app.AddEventHandler("OnRefreshComplete", function()
	app.HandleEvent("OnUpdateWindows", true)
end, true)

-- Expand / Collapse Functions
-- Headers which stay collapsed when a list expands, unless their own setting says to expand them too
local HeaderSkipSettings = {};
for name,setting in pairs({
	ACHIEVEMENTS = "Expand:Achievements",
	COMMON_BOSS_DROPS = "Expand:CommonBossDrops",
	EXPLORATION = "Expand:Exploration",
	FACTIONS = "Expand:Factions",
	HOLIDAYS = "Expand:Holidays",
	PROFESSIONS = "Expand:Professions",
	PET_BATTLES = "Expand:BattlePets",
	QUESTS = "Expand:Quests",
	RARES = "Expand:Rares",
	VENDORS = "Expand:Vendors",
	ZONE_DROPS = "Expand:ZoneDrops",
}) do
	local headerID = rawget(app.HeaderConstants, name)
	if headerID then HeaderSkipSettings[headerID] = setting end
end
-- (zones list their Battle Pets under the Battle Pets filter as well)
local FilterSkipSettings = {
	[101] = "Expand:BattlePets",
};
local ExpandHeaderSettings = {};
for _,setting in pairs(HeaderSkipSettings) do ExpandHeaderSettings[setting] = true end
for _,setting in pairs(FilterSkipSettings) do ExpandHeaderSettings[setting] = true end
local HeaderSkipKeys, FilterSkipKeys = {}, {};
local function UpdateHeaderSkipKeys()
	local GetTooltipSetting = app.Settings.GetTooltipSetting
	for id,setting in pairs(HeaderSkipSettings) do
		HeaderSkipKeys[id] = not GetTooltipSetting(app.Settings, setting) or nil
	end
	for id,setting in pairs(FilterSkipSettings) do
		FilterSkipKeys[id] = not GetTooltipSetting(app.Settings, setting) or nil
	end
end
local ObjectSkipKeys = {
	[375368] = true,	-- Creation Catalyst Console
	[382621] = true,	-- Revival Catalyst Console
	[456208] = true,	-- The Catalyst
};
local DoExpansion
local function DefaultSkipExpand(group)
	-- never skip expansion from the root group
	if group.window then return end

	return not DoExpansion and true
end
local ShouldSkipAutoExpandForKey = setmetatable({
	def_headerID = function(group) return HeaderSkipKeys[group.headerID]; end,
	def_objectID = function(group) return ObjectSkipKeys[group.objectID]; end,
	def_filterID = function(group) return FilterSkipKeys[group.filterID]; end,
	-- Item/Difficulty as Headers should not expand
	itemID = app.ReturnTrue,
	def_difficultyID = function(group)
		-- If we were passed in a hash table for difficulties, then run against that
		local difficultyHash = group.difficultyHash;
		-- app.PrintDebug("check diff expand",group.difficultyID)
		-- app.PrintTable(app.GetCurrentDifficulties())
		-- app.PrintTable(difficultyHash)
		for id,_ in pairs(app.GetCurrentDifficulties()) do
			if difficultyHash[id] then
				return 1
			end
		end
		-- If no match, then skip and also minimize the group
		group.expanded = false;
		return true;
	end,
	KEYLESS = function(group)
		print("ShouldSkipAutoExpandForKey - Group Missing valid 'key':");
		for key,value in pairs(group) do
			print(" ", key, value);
		end
		if group.g then
			print("  ", "#g", #group.g);
			for key,value in pairs(group.g[1]) do
				print("  ", key, value);
			end
		end
		return false;
	end,
}, {
	__index = function(t, key)
		return DefaultSkipExpand
	end,
});
app.AddEventHandler("Settings.OnSet", function(container,key,val)
	if container ~= "Tooltips" then return end

	if key == "Expand:Difficulty" then
		ShouldSkipAutoExpandForKey.difficultyID = val and ShouldSkipAutoExpandForKey.def_difficultyID or nil
	elseif key == "Expand:MiniList" then
		DoExpansion = val
		ShouldSkipAutoExpandForKey.headerID = val and ShouldSkipAutoExpandForKey.def_headerID or nil
		ShouldSkipAutoExpandForKey.objectID = val and ShouldSkipAutoExpandForKey.def_objectID or nil
		ShouldSkipAutoExpandForKey.filterID = val and ShouldSkipAutoExpandForKey.def_filterID or nil
	elseif ExpandHeaderSettings[key] then
		UpdateHeaderSkipKeys()
	end
end)
app.AddEventHandler("OnLoad", function()
	UpdateHeaderSkipKeys()
	local doDiffExpand = app.Settings:GetTooltipSetting("Expand:Difficulty")
	ShouldSkipAutoExpandForKey.difficultyID = doDiffExpand and ShouldSkipAutoExpandForKey.def_difficultyID or nil

	DoExpansion = app.Settings:GetTooltipSetting("Expand:MiniList")
	ShouldSkipAutoExpandForKey.headerID = DoExpansion and ShouldSkipAutoExpandForKey.def_headerID or nil
	ShouldSkipAutoExpandForKey.objectID = DoExpansion and ShouldSkipAutoExpandForKey.def_objectID or nil
	ShouldSkipAutoExpandForKey.filterID = DoExpansion and ShouldSkipAutoExpandForKey.def_filterID or nil
end)
-- Returns true if any subgroup of the provided group is currently expanded, otherwise nil
local function HasExpandedSubgroup(group)
	if not group then return end

	local g = group.g
	if not g then return end

	-- (all of them take on a 2 of the group itself)
	if GetExpandedState(group) == EXPAND_ALL then return true end
	for i=1,#g do
		-- dont need recursion since a group has to be expanded for a subgroup to be visible within it
		if GetExpandedState(g[i], false) then
			return true;
		end
	end
end
-- Expands the sub-group which has all of what the expanded group is missing, and so on inside of it
local function HandleExpandSelfAndMatchingSubGroups(group, remaining)
	local g = group.g
	if not g or app.IsComplete(group) then return end
	local state = GetExpandedState(group)
	-- (one which expands everything below it shows those already)
	if not state or state == EXPAND_ALL then return end

	remaining = remaining or (group.total - group.progress)
	local o
	for i=1,#g do
		o = g[i]
		-- (not one which is only opened by itself: a Dynamic Category lists again what is next to it, e.g. All Recipes)
		if remaining == (o.total - o.progress) and not o.collapsedByDefault then
			-- (one which is expanded already keeps how it is)
			if not o.expanded then o.expanded = 1 end
			HandleExpandSelfAndMatchingSubGroups(o, remaining)
			break
		end
	end
end
local IgnoreSavedExpansionTypes = {
	Instance = true,
	Difficulty = true,
	DifficultyGroup = true,
}
-- Only considers the default rules for ignoring expansion and does not check any skip conditions
local function PassivelyExpandGroupsRecursively(group, expanded)
	local g = group.g
	-- app.PrintDebug("EGR.P",app:SearchLink(group),expanded,ShouldSkipAutoExpandForKey[group.key or "KEYLESS"](group))
	if g and
		-- incomplete things actually exist below itself
		((group.total or 0) > (group.progress or 0)) and
		-- not something Filled
		not (group.filledReagent or group.filledCost or group.filledUpgrade) and
		-- account/debug mode is active or it is not a 'saved' thing for this character
		(app.MODE_DEBUG_OR_ACCOUNT or not group.saved or IgnoreSavedExpansionTypes[group.__type])
	then
		group.expanded = expanded
		if not expanded then return end
		for i=1,#g do
			PassivelyExpandGroupsRecursively(g[i], expanded)
		end
	end
end
local function ConditionallyExpandGroupsRecursively(group, expanded)
	local g = group.g
	-- app.PrintDebug("EGR.C",app:SearchLink(group),expanded,ShouldSkipAutoExpandForKey[group.key or "KEYLESS"](group))
	if g and
		-- incomplete things actually exist below itself
		((group.total or 0) > (group.progress or 0)) and
		-- not something Filled
		not (group.filledReagent or group.filledCost or group.filledUpgrade) and
		-- account/debug mode is active or it is not a 'saved' thing for this character
		(app.MODE_DEBUG_OR_ACCOUNT or not group.saved or IgnoreSavedExpansionTypes[group.__type])
	then
		-- check the skip condition for this group
		local doSkipType = ShouldSkipAutoExpandForKey[group.key or "KEYLESS"](group)
		if not doSkipType or doSkipType == 1 then
			group.expanded = expanded
		else
			-- a skip condition which should not propagate to sub-groups
			group.expanded = nil
			return
		end
		if not expanded then return end
		local Expander = doSkipType == 1 and PassivelyExpandGroupsRecursively or ConditionallyExpandGroupsRecursively
		for i=1,#g do
			Expander(g[i], expanded)
		end
	end
end
-- Remembers with each Update of a window whether its completion can still be reported: 'PlayCompleteSound' is set once
-- it was, or when there is nothing to report because its data was complete (or empty) from the start. Seeing the data
-- incomplete allows it again, e.g. when the Mini List goes on to another zone.
local function TrackCompletion(window, data)
	local total = data.total or 0
	if total > 0 and (data.progress or 0) < total then
		window.PlayCompleteSound = nil
	elseif window.CompletionData ~= data then
		window.PlayCompleteSound = true
	end
	window.CompletionData = data
end
local function ExpandGroupsRecursively(group, expanded, force)
	expanded = expanded and true or nil
	-- app.PrintDebug("EGR",app:SearchLink(group),expanded,force)
	if force then
		SetExpandedAll(group, expanded);
	else
		ConditionallyExpandGroupsRecursively(group, expanded);
	end
end
app.ExpandGroupsRecursively = ExpandGroupsRecursively;

-- Configuration Functions
local AdjustRowIndents = false;
local SetPortraitTexture = SetPortraitTexture;
local SetPortraitTextureFromDisplayID = SetPortraitTextureFromCreatureDisplayID;
local PortaitSettingsCache = setmetatable({}, {__index = app.ReturnTrue });
local function SetPortraitIcon(self, data)
	local icon = data.icon;
	-- Quests started by an item show that item's icon rather than the quest giver's portrait
	if PortaitSettingsCache.ALL and (not icon or PortaitSettingsCache[data.key]) and not (icon and (data.qs or data.qss)) then
		local displayID = app.GetDisplayID(data);
		if displayID then
			if self.context ~= "displayID" or self.texture ~= displayID then
				SetPortraitTextureFromDisplayID(self, displayID);
				self:SetWidth(self:GetHeight());
				self:SetTexCoord(0, 1, 0, 1);
				self.context = "displayID";
				self.texture = displayID;
			end
			return true;
		else
			local unit = data.unit;
			if unit and not icon then
				if self.context ~= "unit" or self.texture ~= unit then
					SetPortraitTexture(self, unit);
					self:SetWidth(self:GetHeight());
					self:SetTexCoord(0, 1, 0, 1);
					self.context = "unit";
					self.texture = unit;
				end
				return true;
			end
		end
	end

	-- Fallback to a traditional icon.
	local atlas = data.atlas;
	if atlas then
		-- This isn't a part of the main conditional because
		-- an atlas can have multiple backgrounds and borders
		if self.context ~= "atlas" or self.texture ~= atlas then
			self:SetAtlas(data.atlas);
			self:SetWidth(self:GetHeight());
			self:SetTexCoord(0, 1, 0, 1);
			self.context = "atlas";
			self.texture = atlas;
		end
		atlas = data["atlas-background"];
		if atlas and self.Background.atlas ~= atlas then
			self.Background.atlas = atlas;
			self.Background:SetAtlas(atlas);
			self.Background:SetWidth(self:GetHeight());
			self.Background:Show();
		end
		atlas = data["atlas-border"];
		if atlas then
			-- could make this more complicated, but if we don't SetAtlas, then SetVertexColor won't have any effect it seems
			-- if self.Border.atlas ~= atlas then
				self.Border.atlas = atlas;
				self.Border:SetAtlas(atlas);
				self.Border:SetWidth(self:GetHeight());
				self.Border:Show();
			-- end
			atlas = data["atlas-color"];
			if self.Border.atlasColor ~= atlas then
				self.Border.atlasColor = atlas;
				if atlas then
					self.Border:SetVertexColor(atlas[1] or 1, atlas[2] or 1, atlas[3] or 1, atlas[4] or 1);
				else
					self.Border:SetVertexColor(1, 1, 1, 1);
				end
			end
		end
		return true;
	elseif icon then
		if self.context ~= "icon" or self.texture ~= icon then
			self:SetWidth(self:GetHeight());
			self:SetTexture(data.icon);
			self.context = "icon";
			self.texture = icon;
			local texcoord = data.texcoord;
			if texcoord then
				self:SetTexCoord(texcoord[1], texcoord[2], texcoord[3], texcoord[4]);
			else
				self:SetTexCoord(0, 1, 0, 1);
			end
		end
		return true;
	end
	-- anything without an icon ends up with weird spacing in lists
	if self.context ~= "icon" or self.texture ~= QUESTION_MARK_ICON then
		self:SetTexture(QUESTION_MARK_ICON);
		self.context = "icon";
		self.texture = QUESTION_MARK_ICON;
	end
	return true
end
-- Caches the settings used to draw the rows. Filled on OnStartup as well: the settings are first refreshed
-- (OnSettingsRefreshed) only once one changes, so the rows drawn after login would go without them until then
local function CacheWindowSettings()
	AdjustRowIndents = app.Settings:GetTooltipSetting("Adjust:RowIndents");
	PortaitSettingsCache.ALL = app.Settings:GetTooltipSetting("IconPortraits");
	PortaitSettingsCache.questID = app.Settings:GetTooltipSetting("IconPortraitsForQuests");
end
app.AddEventHandler("OnStartup", CacheWindowSettings)
app.AddEventHandler("OnSettingsRefreshed", CacheWindowSettings)

-- Row & Group Processing Functions
local function CalculateRowBack(data)
	if data.back then return data.back; end
	if data.parent then
		return CalculateRowBack(data.parent) * 0.5;
	else
		return 0;
	end
end
local function CalculateRowIndent(data)
	if data.indent then return data.indent; end
	if data.parent then
		return CalculateRowIndent(data.parent) + 1;
	else
		return 0;
	end
end
local function SetRowData(self, row, data)
	if row.ref ~= data then
		-- New data, update everything
		row.ref = data;
		if not data then
			row.back = 0;
			row:SetHighlightLocked(false);
			row.Background:SetAlpha(0);
			row.Background:Hide();
			row.Texture:Hide();
			row.Texture.Background:Hide();
			row.Texture.Border:Hide();
			row.Indicator:Hide();
			row.Summary:Hide();
			row.Label:Hide();
			row:Hide();
			return;
		end

		if not (data.__type or data.__dlo) or getmetatable(data) == nil then
			print(data.text, " does not have a metatable! This is NOT allowed!", data.__type, getmetatable(data));
		end

		-- Calculate the indent
		row.indent = (CalculateRowIndent(data) or 0) + 1;

		local font = data.font or "GameFontNormal";
		if font ~= row.lastFont then
			local fontObject = GetRowFont(font);
			row.Label:SetFontObject(fontObject);
			row.Summary:SetFontObject(fontObject);
			row:SetHeight(select(2, row.Label:GetFont()) + WindowStyle.spacing);
			row.lastFont = font;
		end

		-- Every valid row has a summary, label, and texture
		row.Texture.Background:Hide();
		row.Texture.Border:Hide();
		row.Texture:Show();
		row.Summary:Show();
		row.Label:Show();
		row:Show();
	elseif not data then
		return true;	-- Already cleared
	end

	-- If we are searching for a given value, lock its highlight
	if self.HightlightDatas[data] then
		row:SetHighlightLocked(true)
	else
		row:SetHighlightLocked(false)
	end

	-- Calculate the back color
	local back = CalculateRowBack(data);
	if back ~= row.back then
		row.back = back;
		if back > 0 then
			row.Background:SetAlpha(back);
			row.Background:Show();
		else
			row.Background:Hide();
		end
	end

	-- Update the Summary Text (this will be the thing that updates the most)
	local summaryText = data.summaryText or ""
	if summaryText ~= "" and IsRetrieving(summaryText) then
		-- This means the link is still rendering
		summaryText = RETRIEVING_DATA;

		local AsyncRefreshFunc = data.AsyncRefreshFunc
		if AsyncRefreshFunc then
			AsyncRefreshFunc(data)
		else
			-- app.PrintDebug("No Async Redraw Func for Type!",data.__type,data.hash)
			Callback(self.Redraw, self)
		end
	end
	if summaryText ~= (row.summaryText or "") then
		row.Summary:SetText(summaryText);
		row.summaryText = summaryText;
	end

	-- Check to see what the text is currently
	local text = data.text;
	if issecretvalue(text) then
		row.text = "<secret>"
		row.Label:SetText(text)
	else
		if IsRetrieving(text) then
			-- This means the link is still rendering
			text = RETRIEVING_DATA;

			local AsyncRefreshFunc = data.AsyncRefreshFunc
			if AsyncRefreshFunc then
				AsyncRefreshFunc(data)
			else
				-- app.PrintDebug("No Async Redraw Func for Type!",data.__type,data.hash)
				Callback(self.Redraw, self)
			end
		end
		if text ~= row.text then
			row.text = text;
			row.Label:SetText(text);
		end
	end

	-- If the data has a texture, assign it.
	SetPortraitIcon(row.Texture, data);

	-- If we have a texture, let's assign it.
	local indicatorTexture = app.GetIndicatorIcon(data);
	if indicatorTexture then
		row.Indicator:SetTexture(indicatorTexture);
		row.Indicator:Show();
	else
		row.Indicator:Hide();
	end
end
-- Allow re-attempting the RowOnEnter logic for a row
local function RedrawRowTooltip()
	-- app.PrintDebug("RedrawRowTooltip",GameTooltip and GameTooltip:IsVisible(),GameTooltip and GameTooltip:GetOwner())
	if GameTooltip and GameTooltip:IsVisible() then
		local row = GameTooltip:GetOwner()
		if row and row.ref then
			-- app.PrintDebug("owner.ref",app:SearchLink(row.ref))
			-- force tooltip to refresh since the scroll has changed but the tooltip is still visible
			local OnLeave = row:GetScript("OnLeave")
			local OnEnter = row:GetScript("OnEnter")
			-- rebuild in place: hiding the tooltip would blank its model preview for a frame
			OnLeave(row, "redraw")
			OnEnter(row)
			GameTooltip.ATT_RedrawReference = nil
		end
	end
end
local function StopMovingOrSizing(self)
	self:StopMovingOrSizing();
	self.isMoving = false;
end
local function SelfSizeRefresher(self)
	while self.isMoving do
		self:Refresh();
		coroutine.yield();
	end
	self:RecordSettings();
end
local function SelfMoveRefresher(self)
	while self.isMoving do
		coroutine.yield();
	end
	self:RecordSettings();
end
local function StartMovingOrSizing(self)
	if self.isMoving then
		StopMovingOrSizing(self);
	elseif not (self:IsMovable() or self:IsResizable()) or self.isLocked then
		return
	else
		self.isMoving = true;
		if ((select(2, GetCursorPosition()) / self:GetEffectiveScale()) < math.max(self:GetTop() - 40, self:GetBottom() + 10)) then
			self:StartSizing();
			self:StartATTCoroutine("StartMovingOrSizing (Sizing)", SelfSizeRefresher);
		elseif self:IsMovable() then
			self:StartMoving();
			self:StartATTCoroutine("StartMovingOrSizing (Moving)", SelfMoveRefresher);
		end
	end
end

-- Shared Panel Functions
local function GenerateSourcePathForTSM(group, l)
	local parent = group.sourceParent or group.parent;
	if parent then
		if l < 1 or not group.text then
			return GenerateSourcePathForTSM(parent, l + 1);
		else
			return GenerateSourcePathForTSM(parent, l + 1) .. "`" .. group.text;
		end
	end
	return L.TITLE
end

-- Row ClickHandlers
local ClickHandlers
do
local function HandleRightClickShift(self, reference, window)
	if app.Settings:GetTooltipSetting("Sort:Progress") then
		app.print("Sorting selection by total progress...");
		app:StartATTCoroutine("Sorting", function()
			app.SortGroup(reference, "progress");
			window:Update();
			app.print("Finished Sorting.");
		end);
	else
		app.print("Sorting selection alphabetically...");
		app:StartATTCoroutine("Sorting", function()
			app.SortGroup(reference, "name");
			window:Update();
			app.print("Finished Sorting.");
		end);
	end
	return true;
end

local function HandleRightClickDefault(self, reference, window)
	if self.index > 0 then
		if not reference.IgnorePopout then
			app:CreateMiniListForGroup(reference.__o or reference)
		end
	else
		app.Settings:Open()
	end
end

local function HandleLeftClickDefault(self, reference, window)
	if self.index > 0 then
		if GetExpandedState(reference) then
			reference.expanded = false;
		else
			-- One in a group which expands everything below it takes that on again, otherwise it is expanded by itself
			if InheritsExpandAll(reference) and not reference.collapsedByDefault then
				reference.expanded = nil;
			else
				reference.expanded = 1;
			end
			HandleExpandSelfAndMatchingSubGroups(reference)
		end
		window:Update();
	else
		if not GetExpandedState(reference) then
			reference.expanded = 1;
			HandleExpandSelfAndMatchingSubGroups(reference)
			window:Update();
		end
		if window:IsMovable() then
			self:SetScript("OnMouseUp", function(self)
				self:SetScript("OnMouseUp", nil);
				StopMovingOrSizing(window);
			end);
			StartMovingOrSizing(window);
		end
	end
end

-- Finds the deepest Auction House category which contains the item, as the path Auctionator names it, like
-- "Armor/Leather/Hands". Nothing for items without a category (tabards aren't listed under Armor, for example).
-- A category for the slot of the item goes first: cloaks have their own, next to the one for all Cloth.
-- Also returns whether the category is for that slot.
local function GetAuctionCategoryPath(categories, parentFilters, classID, subClassID, inventoryType)
	local otherPath;
	for _,category in ipairs(categories) do
		-- A sub category which shares the filters of its parent is only another way to show all of it
		local filters, subCategories = category.filters, category.subCategories;
		if filters and filters ~= parentFilters then
			for _,filter in ipairs(filters) do
				if filter.classID == classID and (not filter.subClassID or filter.subClassID == subClassID)
					and (not filter.inventoryType or filter.inventoryType == inventoryType) then
					local path, isSlot;
					if subCategories then
						path, isSlot = GetAuctionCategoryPath(subCategories, filters, classID, subClassID, inventoryType);
					end
					if path then
						path = category.name .. "/" .. path;
					else
						path, isSlot = category.name, filter.inventoryType ~= nil;
					end
					if isSlot then return path, true; end
					otherPath = otherPath or path;
					break;
				end
			end
		end
	end
	return otherPath, false;
end

-- Builds the Auctionator search for an item. Auctions of weapons and armor of Uncommon quality or better can have a random
-- suffix like "of the Eagle", so these can't be searched by their exact name: their category and quality keep out
-- other items (like the recipe to craft it) instead. Everything else is an exact search.
local function CreateAuctionatorSearch(item)
	local itemID = item.itemID;
	local classID, subClassID = select(6, app.WOWAPI.GetItemInfoInstant(itemID));
	-- Without a known quality, assume it can have a suffix
	local quality = select(3, app.WOWAPI.GetItemInfo(itemID)) or item.q;
	local isGear = classID == 2 or classID == 4;
	if classID and (not isGear or (quality and quality < 2)) then
		return { searchString = item.name, isExact = true };
	end
	return {
		searchString = item.name,
		isExact = false,
		categoryKey = isGear and AuctionCategories and GetAuctionCategoryPath(AuctionCategories, nil, classID, subClassID,
			C_Item and C_Item.GetItemInventoryTypeByID and C_Item.GetItemInventoryTypeByID(itemID)) or nil,
		-- Bonus IDs (added in 6.0) can upgrade the quality of an item, so only the older versions can rely on it
		quality = app.GameBuildVersion < 60000 and quality or nil,
	};
end

local function HandleLeftClickShift(self, reference, window)
	-- If we're at the Auction House
	local isTSMOpen = TSM_API and TSM_API.IsUIVisible("AUCTION");
	if isTSMOpen or (AuctionFrame and AuctionFrame:IsShown()) or (AuctionHouseFrame and AuctionHouseFrame:IsShown()) then
		local missingItems = {};
		app.Modules.Search.SearchForMissingItemsRecursively(reference, missingItems);
		local count = #missingItems;
		if count > 0 then
			if isTSMOpen then
				-- This is the new, unusable POS API that I don't understand. lol
				local dict, path, itemString, group = {}, nil, nil, nil;
				for i=1,#missingItems do
					group = missingItems[i]
					path = GenerateSourcePathForTSM(group, 0);
					if path then
						itemString = dict[path];
						if itemString then
							dict[path] = itemString .. ",i:" .. group.itemID;
						else
							dict[path] = "i:" .. group.itemID;
						end
					end
				end
				local search,first = "",true;
				for path,itemString in pairs(dict) do
					if first then
						first = false;
					else
						search = search .. ",";
					end
					search = search .. "group:" .. path .. "," .. itemString;
				end
				app:ShowPopupDialogWithMultiLineEditBox(search, nil, rawget(L, "TSM_IMPORT_POPUP") or "Copy this to your TSM Import Group Popup");
				return true;
			elseif Auctionator and Auctionator.API and (AuctionatorShoppingFrame and (AuctionatorShoppingFrame:IsVisible() or count > 1)) then
				-- Auctionator needs unique Item Names. Items which share a name share one search, which has to find all of them.
				-- The searches keep the order of the rows. Older versions of Auctionator only take names.
				local MultiSearchAdvanced = Auctionator.API.v1.MultiSearchAdvanced;
				local searchByName, arr = {}, {};
				for i=1,#missingItems do
					local item = missingItems[i];
					local name = item.name;
					if name then
						local search = CreateAuctionatorSearch(item);
						local other = searchByName[name];
						if not other then
							searchByName[name] = search;
							arr[#arr + 1] = MultiSearchAdvanced and search or name;
						else
							other.isExact = other.isExact and search.isExact;
							if other.categoryKey ~= search.categoryKey then other.categoryKey = nil; end
							if other.quality ~= search.quality then other.quality = nil; end
						end
					end
				end

				(MultiSearchAdvanced or Auctionator.API.v1.MultiSearch)(L.TITLE, arr);
				return;
			elseif TSMAPI and TSMAPI.Auction then
				-- This was the old, better, TSM API that made sense.
				local itemList, search, group = {}, nil, nil
				for i=1,#missingItems do
					group = missingItems[i]
					search = group.tsm or TSMAPI.Item:ToItemString(group.link or group.itemID);
					if search then itemList[search] = GenerateSourcePathForTSM(group, 0); end
				end
				app:ShowPopupDialog(L.TSM_WARNING_1 .. L.TITLE .. L.TSM_WARNING_2,
				function()
					TSMAPI.Groups:CreatePreset(itemList);
					app.print(L.PRESET_UPDATE_SUCCESS);
					if not TSMAPI.Operations:GetFirstByItem(search, "Shopping") then
						print(L.SHOPPING_OP_MISSING_1);
						print(L.SHOPPING_OP_MISSING_2);
					end
				end);
				return true;
			elseif reference.g and #reference.g > 0 and not reference.link then
				app.print(L.AUCTIONATOR_GROUPS);
				return true;
			end
		end

		-- Attempt to search manually with the link.
		local name, link = reference.name, reference.link or reference.silentLink;
		if name and link and app.HandleModifiedItemClick(link) then
			if C_AuctionHouse and C_AuctionHouse.SendBrowseQuery then
				local query = app.AuctionHouseQuery;
				if not query then
					query = {
						sorts = {
							-- {sortOrder = Enum.AuctionHouseSortOrder.Name, reverseSort = false},
							{sortOrder = Enum.AuctionHouseSortOrder.Price, reverseSort = false},
							-- {sortOrder = Enum.AuctionHouseSortOrder.Buyout, reverseSort = false},
						},
						filters = {},
					};
					app.AuctionHouseQuery = query
				end
				query.searchString = name
				C_AuctionHouse.SendBrowseQuery(query)
			elseif AuctionHouseFrame and AuctionHouseFrame.SearchBar then
				AuctionHouseFrame.SearchBar:StartSearch();
			else
				AuctionFrameBrowse_Search();
			end
			return true;
		end
	else
		-- Not at the Auction House
		-- If this reference has a link, then attempt to preview the appearance or write to the chat window.
		local link = reference.link or reference.silentLink;
		if link then
			if app.HandleModifiedItemClick(link) or (InsertChatLink and InsertChatLink(link)) then return true; end
			local _, dialog = StaticPopup_Visible("ALL_THE_THINGS_EDITBOX");
			if dialog then
				local editBox = dialog.editBox or dialog.EditBox or (dialog.GetEditBox and dialog:GetEditBox())
				editBox:SetText(link);
				return true;
			end
		end
		app.RefreshCollections();
		return true;
	end
end

local function HandleLeftClickControl(self, reference, window)
	if reference.illusionID then
		-- Illusions are a nasty animal that need to be displayed a special way.
		DressUpVisual(reference.illusionLink);
		return true;
	else
		local link = reference.link or reference.silentLink;
		if link and app.HandleModifiedItemClick(link) then
			return true;
		end
	end

	-- If this reference is anything else, expand the groups.
	if reference.g then
		-- mark the window if it is being fully-collapsed
		if self.index < 1 then
			window.fullCollapsed = HasExpandedSubgroup(reference);
		end
		-- the header: expand if all immediate subgroups are collapsed, otherwise collapse.
		-- any other group: the opposite of how it shows: expand everything in it if collapsed, otherwise collapse
		local expand
		if self.index < 1 then
			expand = not window.fullCollapsed
		else
			expand = not GetExpandedState(reference)
		end
		ExpandGroupsRecursively(reference, expand, true);
		window:Update();
		return true;
	end
end

local function HandleLeftClickAlt(self, reference, window)
	-- Alt Click on a data row attempts to (un)track the group/nested groups, not from window header unless a popout window
	if self.index > 0 or window.ExpireTime then
		if app.AddContentTracking(reference) then
			return true;
		end
	end
	-- Toggle lock/unlock by holding Alt when clicking the header of a Window if it is movable
	if self.index <= 0 and window:IsMovable() then
		window.isLocked = not window.isLocked;
		window:RecordSettings();

		-- force tooltip to refresh since locked state drives tooltip content
		RedrawRowTooltip()
		return true
	end
end
local function HandleRightClickAlt(self, reference, window)
	app.AddTomTomWaypoint(reference)
end
local function HandleRightClickControl(self, reference, window)
	-- Ctrl Right Click on a data row adds it to (or removes it from) the Shortcuts at the top of the Main list
	if self.index > 0 and app.ToggleShortcut then
		return app.ToggleShortcut(reference)
	end
end

ClickHandlers = {
	RightButton = {
		{handler = HandleRightClickDefault},
		{ctrl = 1, handler = HandleRightClickControl},
		-- {shift = 1, ctrl = 1, handler = nil},
		{shift = 1, handler = HandleRightClickShift},
		{alt = 1, handler = HandleRightClickAlt},
		-- {alt = 1, ctrl = 1, handler = nil},
		-- {alt = 1, shift = 1, handler = nil},
		-- {alt = 1, shift = 1, ctrl = 1, handler = nil},
	},
	LeftButton = {
		{handler = HandleLeftClickDefault},
		{ctrl = 1, handler = HandleLeftClickControl},
		-- {shift = 1, ctrl = 1, handler = nil},
		{shift = 1, handler = HandleLeftClickShift},
		{alt = 1, handler = HandleLeftClickAlt},
		-- {alt = 1, ctrl = 1, handler = nil},
		-- {alt = 1, shift = 1, handler = nil},
		-- {alt = 1, shift = 1, ctrl = 1, handler = nil},
	}
}
end

local function RowOnClick(self, button)
	local reference = self.ref;
	if not reference then return end

	-- If the row data itself has an OnClick handler... execute that first.
	if reference.OnClick and reference.OnClick(self, button) then
		return true
	end

	local window = self:GetParent():GetParent();
	local alt = IsAltKeyDown() and 1 or nil
	local shift = IsShiftKeyDown() and 1 or nil
	local ctrl = IsControlKeyDown() and 1 or nil

	local combos = ClickHandlers[button]
	local combo
	if combos then
		for i=1,#combos do
			combo = combos[i]
			if combo.alt == alt and combo.shift == shift and combo.ctrl == ctrl then
				if combo.handler then
					if combo.handler(self, reference, window) then return true end
				end
				return
			end
		end
	end
end
local function AddQuestInfoToTooltip(info, quests, reference)
	-- Adds ATT information about the list of Quests into the provided tooltip
	if not quests then return end

	local currentMapID = app.CurrentMapID;
	local text, mapID, q
	for i=1,#quests do
		q = quests[i]
		text = q.text;
		if IsRetrieving(text) then
			text = RETRIEVING_DATA;
			reference.working = true;
		end
		text = app.GetCompletionIcon(q.saved) .. " [" .. q.questID .. "] " .. text;
		mapID = app.GetBestMapForGroup(q, currentMapID);
		if mapID and mapID ~= currentMapID then text = text .. " (" .. app.GetMapName(mapID) .. ")"; end
		info[#info + 1] = { left = text }
	end
end
local function RowOnEnter(self)
	local reference = self.ref;
	-- Lets a click on an Objective use its quest item (see Quest Items.lua)
	local questItemID = app.UpdateQuestItemButton(self);
	-- app.PrintDebug("RowOnEnter",app:SearchLink(reference),reference and reference.working,GameTooltip.ATT_IsRefreshing,GameTooltip.ATT_AttachComplete,GameTooltip.ATT_IsModifierKeyDown)
	if not reference then return; end
	reference.working = nil;
	local tooltip = GameTooltip;
	if not tooltip then return end;
	local modifier = IsModifierKeyDown();
	local IsRefreshing = tooltip.ATT_IsRefreshing;
	if IsRefreshing then
		local modded = not not tooltip.ATT_IsModifierKeyDown;
		if modded ~= modifier then
			tooltip.ATT_IsModifierKeyDown = modifier;
		elseif tooltip.ATT_AttachComplete == true then
			return;
		end
	else
		tooltip.ATT_IsModifierKeyDown = modifier;
		tooltip.ATT_IsRefreshing = true;
		tooltip:ClearATTReferenceTexture(tooltip.ATT_RedrawReference == reference);
	end

	-- Always display tooltip data when viewing information from our windows.
	local wereTooltipIntegrationsDisabled = not app.Settings:GetTooltipSetting("Enabled");
	if wereTooltipIntegrationsDisabled then app.Settings:SetTooltipSetting("Enabled", true); end

	-- Build tooltip information.
	local tooltipInfo, working = {}, nil;
	tooltip:ClearLines();
	tooltip.ATT_AttachComplete = nil
	app.ActiveRowReference = reference;
	local window = self:GetParent():GetParent();
	if window.HightlightDatas[reference] then
		window.HightlightDatas[reference] = nil
		self:SetHighlightLocked(false)
	end
	local anchor = window.TooltipAnchor;
	if not anchor then
		if self:GetCenter() > (UIParent:GetWidth() / 2) and (not AuctionFrame or not AuctionFrame:IsVisible()) then
			anchor = "ANCHOR_LEFT";
		else
			anchor = "ANCHOR_RIGHT";
		end
	end
	tooltip:SetOwner(self, anchor);

	-- Attempt to show the object as a hyperlink in the tooltip
	-- Items always use their links
	if reference.itemID
		-- Quest links are ignored if 'Objectives' is enabled
		or (reference.key ~= (app.Settings:GetTooltipSetting("Objectives") and "questID" or "_Z_"))
	then
		local linkSuccessful
		local link = reference.link or reference.tooltipLink or reference.silentLink
		if link and link:sub(1, 1) ~= "[" then
			local ok = pcall(tooltip.SetHyperlink, tooltip, link);
			if ok and tooltip:NumLines() > 2 then
				linkSuccessful = true;
			else
				-- if a link fails to render a tooltip, it clears the tooltip and the owner
				-- so we have to re-assign it here for it to use :Show()
				tooltip:SetOwner(self, anchor);
			end
		end

		-- Only if the link was unsuccessful.
		if (not linkSuccessful or tooltip.ATT_AttachComplete == nil) and reference.currencyID then
			---@diagnostic disable-next-line: redundant-parameter
			tooltip:SetCurrencyByID(reference.currencyID, 1);
		end
	end

	-- Default top row line if nothing is generated from a link.
	if tooltip:NumLines() < 1 then
		tooltipInfo[#tooltipInfo + 1] = { left = reference.text or RETRIEVING_DATA }
	end

	-- Process all Information Types
	if tooltip.ATT_AttachComplete == nil then
		app.ProcessInformationTypes(tooltipInfo, reference);
	end

	-- Further conditional texts that can be displayed

	if app.Settings:GetTooltipSetting("Show:TooltipHelp") then
		if reference.g and not reference.HideRowInstructions then
			-- If we're at the Auction House
			if (AuctionFrame and AuctionFrame:IsShown()) or (AuctionHouseFrame and AuctionHouseFrame:IsShown()) then
				tooltipInfo[#tooltipInfo + 1] = {
					left = L[(self.index > 0 and "OTHER_ROW_INSTRUCTIONS_AH") or "TOP_ROW_INSTRUCTIONS_AH"],
				}
			else
				tooltipInfo[#tooltipInfo + 1] = {
					left = L[(self.index > 0 and "OTHER_ROW_INSTRUCTIONS") or "TOP_ROW_INSTRUCTIONS"],
				}
			end
		end
		if reference.questID then
			tooltipInfo[#tooltipInfo + 1] = {
				left = L.QUEST_ROW_INSTRUCTIONS,
			}
		end
		if questItemID then
			-- (rawget: databases which aren't rebuilt yet don't have this text)
			tooltipInfo[#tooltipInfo + 1] = {
				left = (rawget(L, "QUEST_ITEM_ROW_INSTRUCTIONS") or "Left Click to use %s"):format(select(2, app.WOWAPI.GetItemInfo(questItemID)) or ("item:" .. questItemID)),
			}
		end
	end
	-- Add info in tooltip for the header of a Window for whether it is locked or not
	if self.index == 0 then
		if window.isLocked then
			tooltipInfo[#tooltipInfo + 1] = {
				left = L.TOP_ROW_TO_UNLOCK,
			}
		elseif app.Settings:GetTooltipSetting("Show:TooltipHelp") then
			tooltipInfo[#tooltipInfo + 1] = {
				left = L.TOP_ROW_TO_LOCK,
			}
		end
	end

	--[[ ROW DEBUGGING ]
	tooltipInfo[#tooltipInfo + 1] = {
		left = "Self",
		right = tostring(reference),
	}
	tooltipInfo[#tooltipInfo + 1] = {
		left = "Base",
		right = tostring(getmetatable(reference)),
	});
	tooltipInfo[#tooltipInfo + 1] = {
		left = "Parent",
		right = tostring(rawget(reference, "parent")),
	}
	tooltipInfo[#tooltipInfo + 1] = {
		left = "ParentText",
		right = tostring((rawget(reference, "parent") or app.EmptyTable).text),
	}
	tooltipInfo[#tooltipInfo + 1] = {
		left = "SourceParent",
		right = tostring(rawget(reference, "sourceParent")),
	}
	tooltipInfo[#tooltipInfo + 1] = {
		left = "SourceParentText",
		right = tostring((rawget(reference, "sourceParent") or app.EmptyTable).text),
	}
	tooltipInfo[#tooltipInfo + 1] = {
		left = "-- Ref Fields:",
	}
	for key,val in pairs(reference) do
		if key ~= "lore" and key ~= "description" then
			tooltipInfo[#tooltipInfo + 1] = {
				left = key,
				right = tostring(val),
			}
		end
	end
	local fields = {
		"__type",
		-- "key",
		-- "hash",
		-- "name",
		-- "link",
		-- "sourceIgnored",
		-- "collectible",
		-- "collected",
		-- "trackable",
		-- "saved",
		"collectibleAsCost",
		"costTotal",
		"isCost",
		"filledCost",
		"isUpgrade",
		"collectibleAsUpgrade",
		"upgradeTotal",
		"filledUpgrade",
		"skipFill",
		-- "itemID",
		-- "modItemID"
	};
	tooltipInfo[#tooltipInfo + 1] = {
		left = "-- Extra Fields:",
	}
	for _,key in ipairs(fields) do
		tooltipInfo[#tooltipInfo + 1] = {
			left = key,
			right = tostring(reference[key]),
		}
	end
	tooltipInfo[#tooltipInfo + 1] = {
		left = "Row Indent",
		right = tostring(CalculateRowIndent(reference)),
	}
	-- END DEBUGGING]]

	-- Attach all of the Information to the tooltip.
	app.Modules.Tooltip.AttachTooltipInformation(tooltip, tooltipInfo);
	if not IsRefreshing then tooltip:SetATTReferenceForTexture(reference); end
	-- Defer Show() to the next frame to break the addon taint chain.
	-- Without this, Backdrop.lua tries arithmetic on secret-tainted width/height values.
	-- This fix does not fully resolve the taint issue and also introduces horrible tooltip flickering on ATT lists in some cases. Removing for now
	-- Callback(function() tooltip:Show() end)
	tooltip:Show()

	-- Reactivate the original tooltip integrations setting.
	if wereTooltipIntegrationsDisabled then app.Settings:SetTooltipSetting("Enabled", false); end

	-- Tooltip for something which was not attached via search, so mark it as complete here
	working = working or reference.working
	-- don't capture working in the reference itself
	reference.working = nil
	tooltip.ATT_AttachComplete = not working and tooltip.ATT_AttachComplete ~= false
	-- app.PrintDebug("RowOnEnter.Complete",reference.hash,tooltip.ATT_AttachComplete,working)
	if not tooltip.ATT_AttachComplete then
		-- data is still loading: retry shortly instead of rebuilding the tooltip every frame
		DelayedCallback(RedrawRowTooltip, 0.1)
	end
end
local function RowOnLeave(self, redraw)
	-- The mouse is still on the row, only the button for its quest item is in between (see Quest Items.lua)
	if redraw ~= "redraw" and app.IsQuestItemButtonOver(self) then return; end
	local reference = self.ref;
	if reference then reference.working = nil; end
	app.ActiveRowReference = nil;
	GameTooltip.ATT_AttachComplete = nil;
	GameTooltip.ATT_IsRefreshing = nil;
	GameTooltip.ATT_IsModifierKeyDown = nil;
	-- RedrawRowTooltip enters the row again right away, so leave the tooltip shown
	if redraw == "redraw" then
		GameTooltip.ATT_RedrawReference = reference;
		return;
	end
	app.HideQuestItemButton();
	GameTooltip.ATT_RedrawReference = nil;
	GameTooltip:ClearATTReferenceTexture();
	GameTooltip:ClearLines();
	GameTooltip:Hide();
end
local function CreateRow(container, rows, i)
	-- apparently Blizzard's frame debugger doesn't index for numeric values on this table! Rude.
	i = tonumber(i)
	if not i then return end

	--- Interactive window row displaying an object, its icon, and collection progress.
	---@class ATTRowClass: ATTButtonClass
	local row = CreateFrame("Button", nil, container);
	row.index = i - 1;
	rows[i] = row;
	if i == 1 then
		-- This means relative to the parent.
		row:SetPoint("TOPLEFT");
		row:SetPoint("TOPRIGHT");
		row.TitleBackground = row:CreateTexture(nil, "BACKGROUND", nil, -1);
		row.TitleBackground:SetColorTexture(0, 0, 0, 0);
	else
		-- This means relative to the row above this one.
		local aboveRow = rows[row.index];
		row:SetPoint("TOPLEFT", aboveRow, "BOTTOMLEFT");
		row:SetPoint("TOPRIGHT", aboveRow, "BOTTOMRIGHT");
		row.aboveRow = aboveRow;
	end

	-- Setup highlighting and event handling
	row:SetHighlightAtlas("Options_List_Active");
	row:RegisterForClicks("LeftButtonDown","RightButtonDown");
	row:SetScript("OnClick", RowOnClick);
	row:SetScript("OnEnter", RowOnEnter);
	row:SetScript("OnLeave", RowOnLeave);
	-- GameTooltip calls its owner's UpdateTooltip each tick; RowOnEnter rebuilds when the modifier state changes
	row.UpdateTooltip = RowOnEnter;
	row:EnableMouse(true);

	-- Label is the text information you read.
	row.Label = row:CreateFontString(nil, "ARTWORK", "GameFontNormal");
	row.Label:SetJustifyH("LEFT");
	row.Label:SetPoint("BOTTOM");
	row.Label:SetPoint("TOP");

	-- Summary is the completion summary information. (percentage text)
	row.Summary = row:CreateFontString(nil, "ARTWORK", "GameFontNormal");
	row.Summary:SetJustifyH("CENTER");
	row.Summary:SetPoint("BOTTOM");
	row.Summary:SetPoint("RIGHT");
	row.Summary:SetPoint("TOP");

	-- Background is used by the Map Highlight functionality.
	row.Background = row:CreateTexture(nil, "BACKGROUND");
	row.Background:SetAllPoints();
	row.Background:SetPoint("LEFT", 4, 0);
	row.Background:SetTexture(136810);

	-- Texture is the icon.
	--- Object icon texture displayed in an ATT window row.
	---@class ATTRowTextureClass: Texture
	row.Texture = row:CreateTexture(nil, "ARTWORK");
	row.Texture:SetPoint("LEFT", row, "LEFT");
	row.Texture.Background = row:CreateTexture(nil, "BACKGROUND");
	row.Texture.Background:SetPoint("LEFT", row.Texture);
	row.Texture.Background:SetPoint("BOTTOM");
	row.Texture.Background:SetPoint("TOP");
	row.Texture.Border = row:CreateTexture(nil, "BORDER");
	row.Texture.Border:SetPoint("LEFT", row.Texture);
	row.Texture.Border:SetPoint("BOTTOM");
	row.Texture.Border:SetPoint("TOP");

	-- Indicator is used by the Instance Saves functionality.
	row.Indicator = row:CreateTexture(nil, "ARTWORK");

	-- The sizes depend on the style of the rows
	ApplyRowStyle(row);

	-- The Label should be sandwiched between the summary and the texture
	row.Label:SetPoint("RIGHT", row.Summary, "LEFT", 0, 0);
	row.Label:SetPoint("LEFT", row.Texture, "RIGHT", 2, 0);

	-- Clear the Row Data Initially
	row.ref = false
	SetRowData(container, row, nil);
	return row;
end

-- Window Creation
local AllWindowSettings, AllSettingsApplied;
local DefaultWindowSettings = {
	backdrop = Backdrops.default,
	resizable = true,
	visible = false,
	movable = true,
	alpha = 1,
	x = 0,
	y = 0,
	width = 300,
	height = 300,
	scale = 1,
	backdropColor = { 0, 0, 0, 1 },
	borderColor = { 1, 1, 1, 1 },
}
local function ClearSettingsForWindow(self)
	if not AllWindowSettings then return; end
	AllWindowSettings[self.Suffix] = nil;
end
local function ReclaimSettingsForWindow(self)
	local windowSettings = self.Settings;
	if windowSettings then
		AllWindowSettings[self.Suffix] = windowSettings;
	end
end
local function LoadSettingsForWindow(self)
	if not AllWindowSettings then return; end
	local name = self.Suffix;
	local settings = AllWindowSettings[name];
	if not settings then
		settings = {};
		AllWindowSettings[name] = settings;
	end
	-- try to load settings from the Profile since Retail allows per-Profile window management
	-- TODO: in later phase make Layouts and Profiles separate such that
	-- - Layouts only control Window positions/behaviors
	-- - Profiles control settings as they currently do
	app.Settings.GetWindowSettingsFromProfile(name, settings)
	self.Settings = settings;
	self:Load();
end
app.AddEventHandler("OnInit", function()
	if AllWindowSettings then return end

	-- Setup the Saved Variables if they aren't already.
	local savedVariables = AllTheThingsSavedVariables;
	if not savedVariables then
		savedVariables = {};
		AllTheThingsSavedVariables = savedVariables;
	end

	-- Load the Window Settings
	local windowSettings = savedVariables.Windows;
	if not windowSettings then
		windowSettings = {};
		savedVariables.Windows = windowSettings;
	end
	AllWindowSettings = windowSettings;

	-- Rename the old mini list settings container.
	local oldMiniListData = windowSettings.CurrentInstance;
	if oldMiniListData then
		app.PrintDebug("Found old Mini List Data settings");
		windowSettings.CurrentInstance = nil;
		windowSettings.MiniList = oldMiniListData;
	end

	-- Clean out non-visible dynamic windows and cache the rest
	local dynamicWindows = {};
	for name, settings in pairs(AllWindowSettings) do
		if settings.dynamic then
			if settings.visible then
				dynamicWindows[name] = settings;
			else
				AllWindowSettings[name] = nil;
			end
		end
	end

	-- Load settings for all of the windows other than Prime.
	-- (it stays available meanwhile: a window which is open already asks it to Update while loading its Flat setting)
	local primeWindow = app.Windows.Prime;
	for name, window in pairs(app.Windows) do
		if window ~= primeWindow then
			LoadSettingsForWindow(window);
			dynamicWindows[name] = nil;
		end
	end

	-- Okay, now load Prime settings last since Prime Load triggers Classic Dynamic window stuff
	LoadSettingsForWindow(primeWindow);
	AllSettingsApplied = true;

	-- Setup a method to load all window settings for when Profiles are changed after windows are loaded
	app.LoadSettingsForAllWindows = function()
		for name, window in pairs(app.Windows) do
			LoadSettingsForWindow(window)
		end
	end

	-- Okay, NOW apply visible to any Built windows
	for name, window in pairs(app.Windows) do
		local settings = window.Settings;
		if settings and (settings.visible or settings.ShouldAutomaticallyOpen) then
			window:Show()
		end
	end

	-- Now apply visible to any Defined windows
	for name, definition in pairs(app.WindowDefinitions) do
		local settings = AllWindowSettings[name];
		if settings and (settings.visible or settings.ShouldAutomaticallyOpen) then
			app:GetWindow(name):Show()
		end
	end

	-- Regenerate the Dynamic Windows
	for name,settings in pairs(dynamicWindows) do
		settings.visible = false;
		app:CreateMiniListFromSource(settings.key, settings.id, settings.sourcePath);
	end
end);

-- Automatic Opening Opt-In Methods
local GetShouldAutomaticallyOpen = function(self)
	return self.Settings and self.Settings.ShouldAutomaticallyOpen;
end
local SetShouldAutomaticallyOpen = function(self, shouldAutomaticallyOpen)
	if self.Settings then
		self.Settings.ShouldAutomaticallyOpen = shouldAutomaticallyOpen;
	end
end

-- Window UI Event Handlers
local tinsert = tinsert;
local InCombatLockdown = InCombatLockdown;
local function InternalBuildFlatSearchFilteredResponse(groups, filter, t)
	if groups then
		for i,group in ipairs(groups) do
			if not group.IgnoreBuildRequests then
				if filter(group) then
					t[#t+1] = app.CloneClassInstance(group)
				elseif group.g then
					InternalBuildFlatSearchFilteredResponse(group.g, filter, t);
				end
			end
		end
	end
end
function app:BuildFlatSearchFilteredResponse(...)
	return InternalBuildFlatSearchFilteredResponse(...);
end
function app:BuildFlatSearchResponse(groups, field, value, t)
	if field == "requireSkill" then
		InternalBuildFlatSearchFilteredResponse(groups, function(group)
			local v = group[field];
			return v and (v == value or app.SkillDB.SpellToSkill[app.SkillDB.SpecializationSpells[v] or 0] == value);
		end, t);
	else
		InternalBuildFlatSearchFilteredResponse(groups, function(group)
			return group[field] == value;
		end, t);
	end
end
function app:BuildFlatSearchResponseForField(groups, field, t)
	InternalBuildFlatSearchFilteredResponse(groups, function(group)
		return group[field];
	end, t);
end

-- A search through every group for the data of a window pauses along with an Update of that window which is spread
-- over many frames (see app.PauseUpdateIfDue). When that Update is cancelled while it is paused, nothing is returned
local SearchCalls, SearchCancelled = 0, nil
local function InternalBuildSearchFilteredResponse(groups, filter)
	if groups then
		local t;
		for i,group in ipairs(groups) do
			if SearchCancelled then return; end
			SearchCalls = SearchCalls + 1;
			if SearchCalls >= 64 then
				SearchCalls = 0;
				if app.PauseUpdateIfDue() then
					SearchCancelled = true;
					return;
				end
			end
			if not group.IgnoreBuildRequests then
				if filter(group) then
					if not t then t = {}; end
					t[#t+1] = app.CloneClassInstance(group)
				else
					local response = InternalBuildSearchFilteredResponse(group.g, filter);
					if response then
						if not t then t = {}; end
						local clone = app.CloneClassInstance(group, true);
						clone.g = response;
						t[#t+1] = clone
					end
				end
			end
		end
		return t;
	end
end
local function BuildSearchFilteredResponse(groups, filter)
	SearchCancelled = nil;
	local t = InternalBuildSearchFilteredResponse(groups, filter);
	if SearchCancelled then
		SearchCancelled = nil;
		return;
	end
	return t;
end
function app:BuildSearchFilteredResponse(...)
	return BuildSearchFilteredResponse(...);
end
function app:BuildSearchResponse(groups, field, value)
	if field == "requireSkill" then
		return BuildSearchFilteredResponse(groups, function(group)
			local v = group[field];
			return v and (v == value or app.SkillDB.SpellToSkill[app.SkillDB.SpecializationSpells[v] or 0] == value);
		end);
	else
		return BuildSearchFilteredResponse(groups, function(group)
			return group[field] == value;
		end);
	end
end
function app:BuildSearchResponseForField(groups, field)
	return BuildSearchFilteredResponse(groups, function(group)
		return group[field];
	end);
end
local function RemoveIgnoredBuildRequests(data)
	if data.IgnoreBuildRequests then
		return true;
	end
	if data.g then
		for i=#data.g,1,-1 do
			if RemoveIgnoredBuildRequests(data.g[i]) then
				tremove(data.g, i);
			end
		end
	end
end
function app:RemoveIgnoredBuildRequests(data)
	RemoveIgnoredBuildRequests(data);
end
local function OnCloseButtonPressed(self)
	self:GetParent():Hide();
end
local function OnEventDebugging(self, ...)
	-- app.PrintDebug(self.Suffix, ...);
end
local function OnMouseWheelForWindow(self, delta)
	if IsShiftKeyDown() then
		delta = 5 * delta
	elseif IsControlKeyDown() then
		delta = delta * (self.ScrollBar.VisibleRows or 1)
	end
	-- app.PrintDebug("MouseScroll",delta,"from",self.ScrollBar.CurrentIndex)
	-- (scrolling by hand wins over a row which was to be kept in place, see PinRow)
	self.PinInfo = nil
	self.ScrollBar:SetValue(self.ScrollBar.CurrentIndex - delta);
end
local function OnScrollBarValueChanged(self, value)
	if self.CurrentIndex ~= value then
		self.CurrentIndex = value;
		-- app.PrintDebug("ScrollBarValueChanged:", value);
		local window = self:GetParent()
		Callback(window.Refresh, window)
	end
end
local VisibilityFilter, SortGroup
-- 'inherited': whether the group above it passes down a 2 (see Expand States), when that is known already
local function ProcessGroup(data, object, inherited)
	if not VisibilityFilter(object) then return end
	data[#data + 1] = object;
	local state = GetExpandedState(object, inherited)
	local g = state and object.g
	if not g then return; end
	-- Delayed sort operation for this group prior to being shown
	local sortType = object.SortType;
	if sortType then SortGroup(object, sortType); end
	inherited = state == EXPAND_ALL
	for i=1,#g do
		ProcessGroup(data, g[i], inherited);
	end
end
-- Pausable Updates (windows with 'PausableUpdate', i.e. the Main list)
-- The full Update of the window's data is spread over many frames, see StartPausableUpdate in DataHandling
local PAUSED_UPDATE_BUDGET_MS, PAUSED_UPDATE_BUDGET_HIDDEN_MS = 20, 8
-- (while a window which is shown has nothing but early rows to show: whoever opened it is waiting for it)
local PAUSED_UPDATE_BUDGET_EARLY_MS = 40
-- Early Rows (windows with 'GetEarlyRow', i.e. the Main list)
-- A window whose full Update is spread over many frames has no rows to show until that is done the first time.
-- Such a window can show its top-level groups right away instead: each as a stand-in row the window provides
-- (GetEarlyRow(group): a row of its own with what it remembers of the group, or false to leave it out) until the
-- Update is done with that group, and as the group itself from then on.
-- The Update goes through the groups in order, and a group it has yet to start is marked: its 'visible' is this
-- value, which the Update replaces when it starts on the group. The last group which isn't marked is the one being
-- Updated, and everything ahead of it is done. (A group which Updates itself without touching 'visible' keeps the
-- mark, and gets back what it had once the Update is over.)
local EARLY_ROW_PENDING = {}
local function GetLastStartedEarlyRow(g)
	for i=#g,1,-1 do
		if g[i].visible ~= EARLY_ROW_PENDING then return i end
	end
	return 0
end
local function MarkEarlyRows(self)
	local prior = self.__earlyRowsPrior
	if not prior then
		prior = {}
		self.__earlyRowsPrior = prior
	end
	self.__earlyRows = self.__earlyRows or {}
	self.__earlyRowsLast = nil
	local g = self.data.g
	if not g then return end
	local o, visible
	for i=1,#g do
		o = g[i]
		visible = o.visible
		if visible ~= EARLY_ROW_PENDING then
			-- (false for nothing: a group which is new here has none to get back either)
			prior[o] = visible or false
			o.visible = EARLY_ROW_PENDING
		end
	end
end
local function EndEarlyRows(self)
	self.__earlyRows = nil
	local prior = self.__earlyRowsPrior
	if not prior then return end
	self.__earlyRowsPrior = nil
	for o,visible in pairs(prior) do
		if o.visible == EARLY_ROW_PENDING then o.visible = visible or nil end
	end
end
local function BuildEarlyRows(self, rowData, data)
	wipearray(rowData)
	rowData[1] = data
	local g = data.g
	if not g then return end
	local standIns = self.__earlyRows
	local last = GetLastStartedEarlyRow(g)
	self.__earlyRowsLast = last
	VisibilityFilter, SortGroup = self.VisibilityFilter or app.VisibilityFilter, app.SortGroup
	local o, row
	local inherited = GetExpandedState(data) == EXPAND_ALL
	for i=1,#g do
		o = g[i]
		if i < last then
			ProcessGroup(rowData, o, inherited)
		else
			row = standIns[o]
			if row == nil then
				row = self:GetEarlyRow(o) or false
				standIns[o] = row
			end
			if row then rowData[#rowData + 1] = row end
		end
	end
end
local PausedUpdateRunner
-- While the Update of a window is spread over many frames, the totals of its root group are incomplete. Until it is
-- done, that group has a 'summaryText' of its own instead, which says how far along the Update is once that is known
-- (see GetPausableUpdatePercent in DataHandling).
-- Called for each step of the Update. The row is only drawn anew when the text changes.
local function ShowPausedUpdateProgress(self, update)
	-- (replaced by another one during its own step: nothing would give the group its text back)
	if self.__pausedUpdate ~= update then return end
	local percent = app.GetPausableUpdatePercent(update)
	-- (the game's own localized "Processing...")
	local text = "|TInterface\\Icons\\INV_Misc_PocketWatch_01:0|t " .. (BLIZZARD_STORE_PROCESSING or "...")
	if percent then text = text .. " " .. percent .. "%" end
	local group = update.group
	local current = rawget(group, "summaryText")
	if current == text then return end
	-- (a text the group had by itself, or was given by its OnUpdate meanwhile, is kept for afterwards)
	if current ~= update.progressText then update.priorSummaryText = current end
	update.progressText = text
	group.summaryText = text
	if self:IsShown() then
		local row = self.Container.rows[1]
		if row.ref == group then SetRowData(self, row, group) end
	end
end
-- Forgets the Update of the window which is spread over many frames, if any, and gives its root group back the
-- 'summaryText' it had (usually none of its own, so that the one of its Class shows again).
-- Has to be used wherever such an Update ends, is cancelled or is replaced by another
local function ClearPausedUpdate(self)
	local update = self.__pausedUpdate
	if not update then return end
	self.__pausedUpdate = nil
	local text = update.progressText
	if text and rawget(update.group, "summaryText") == text then
		update.group.summaryText = update.priorSummaryText
	end
end
local function ReplayDeferredUpdates(deferred, from)
	local DirectGroupUpdate = app.DirectGroupUpdate
	for i=from,math.min(#deferred, from + 9) do
		DirectGroupUpdate(deferred[i])
	end
end
local function CompletePausedUpdate(self, update)
	ClearPausedUpdate(self)
	EndEarlyRows(self)
	-- the remaining part of the Update (rows, events, OnUpdate of the window) happens as usual
	self.__pausedUpdateDone = true
	self:ForceUpdate(true)
	self.__pausedUpdateDone = nil
	-- then apply the changes which happened inside the window in the meantime, a few each frame
	local deferred = update.deferred
	if deferred then
		update.deferred = nil
		for i=1,#deferred,10 do
			PausedUpdateRunner.Run(ReplayDeferredUpdates, deferred, i)
		end
	end
end
-- The Awaited Window
-- The pausable Updates of the windows run one after the other, and the one of a hidden window with a small budget:
-- nobody is waiting for it. Unless somebody is: a Dynamic Category which was just clicked shows what its window
-- lists, and without this that click did nothing until every window ahead of it was done. The window which is
-- awaited goes first, whoever's turn it is, with the budget of a window which is shown.
local AwaitedWindow, AwaitedUntil = nil, 0
local AWAITED_SECONDS = 15
-- (each window has these as window:IsAwaited() and window:AwaitUpdate(), see FieldDefaults)
local function IsWindowAwaited(window)
	return AwaitedWindow == window and GetTimePreciseSec() < AwaitedUntil
end
-- Says that someone is waiting for the Update of the window, and starts the one it has pending
local function AwaitWindowUpdate(window)
	AwaitedWindow, AwaitedUntil = window, GetTimePreciseSec() + AWAITED_SECONDS
	if window.UpdateInBackground then window:UpdateInBackground() end
end
-- The last window other than the Main list which started such an Update while it was shown. The Main list takes far
-- longer than any of them, so it lets that one go first instead of keeping it waiting (the Mini List, usually)
local ShownWindow
local function ContinuePausedUpdate(self, update)
	-- replaced or finished in the meantime
	if self.__pausedUpdate ~= update then return end
	-- the window got other data in the meantime (a Mini List in another zone): that one has yet to be Updated
	if update.group ~= self.data then
		app.CancelPausableUpdate(update)
		ClearPausedUpdate(self)
		EndEarlyRows(self)
		return
	end
	-- Is someone waiting for another window? Then this frame goes to that one, and this one keeps its turn
	local awaited = AwaitedWindow
	if awaited and awaited ~= self then
		local awaitedUpdate = awaited.__pausedUpdate
		if awaitedUpdate and IsWindowAwaited(awaited) then
			ContinuePausedUpdate(awaited, awaitedUpdate)
			PausedUpdateRunner.RepeatNextFrame()
			return
		end
	end
	if self.IsTopLevel and ShownWindow and not IsWindowAwaited(self) then
		local shownUpdate = ShownWindow.__pausedUpdate
		if shownUpdate and ShownWindow:IsShown() then
			ContinuePausedUpdate(ShownWindow, shownUpdate)
			PausedUpdateRunner.RepeatNextFrame()
			return
		end
	end
	local budget = self.__earlyRows and PAUSED_UPDATE_BUDGET_EARLY_MS or PAUSED_UPDATE_BUDGET_MS
	if not self:IsShown() and not IsWindowAwaited(self) then
		-- nobody is waiting for it
		if InCombatLockdown() then
			-- (to the back of the queue: there can be many hidden windows waiting, and a window which is shown
			-- must not wait behind them until combat is over)
			PausedUpdateRunner.Run(ContinuePausedUpdate, self, update)
			return
		end
		budget = PAUSED_UPDATE_BUDGET_HIDDEN_MS
	end
	-- (the rows are built in a frame of their own: together with the last part of the Update that frame would be too long)
	if update.walked then
		-- app.PrintDebug("PU:Complete",self.Suffix,"after",GetTimePreciseSec() - update.dbgStart)
		CompletePausedUpdate(self, update)
		return
	end
	local Timing = app.Timing
	local started = Timing and Timing.Enabled and Timing.Begin()
	-- if not update.dbgSteps then
	-- 	update.dbgSteps = 0
	-- 	app.PrintDebug("PU:FirstStep",self.Suffix,"waited",GetTimePreciseSec() - update.dbgStart)
	-- end
	-- update.dbgSteps = update.dbgSteps + 1
	self:ToggleExtraFilters(true)
	local done = app.ContinuePausableUpdate(update, budget)
	self:ToggleExtraFilters()
	-- (which window a long step belongs to: one which builds what it lists in one go shows up here)
	if started then Timing.End("window sliced update: " .. tostring(self.Suffix), started) end
	if done then
		-- app.PrintDebug("PU:Walked",self.Suffix,"steps",update.dbgSteps,"groups",update.count,"after",GetTimePreciseSec() - update.dbgStart)
		update.walked = true
	elseif self.__earlyRows and self:IsShown() then
		-- the Update is done with another of the groups which are shown as early rows: show that group itself now
		local g = update.group.g
		if g and GetLastStartedEarlyRow(g) ~= self.__earlyRowsLast then self:Update() end
	end
	ShowPausedUpdateProgress(self, update)
	PausedUpdateRunner.RepeatNextFrame()
end
local function StartPausedUpdate(self)
	if not PausedUpdateRunner then PausedUpdateRunner = app.CreateRunner("window-update") end
	-- (this also cancels a previous one for the window)
	local update = app.StartPausableUpdate(self.data)
	-- (for debugging how long these Updates wait and take: enable all of the 'dbg' and 'PU:' lines together)
	-- update.dbgStart = GetTimePreciseSec()
	-- app.PrintDebug("PU:Start",self.Suffix,self.__pausedUpdate and "RESTARTED" or "NEW")
	ClearPausedUpdate(self)
	self.__pausedUpdate = update
	if not self.IsTopLevel and self:IsShown() then ShownWindow = self end
	self.HasPendingUpdate = true
	ShowPausedUpdateProgress(self, update)
	-- Early rows, where the window has them and no rows of an earlier Update to keep showing meanwhile
	local rowData = self.rowData
	if self.GetEarlyRow and (self.__earlyRows or not rowData or #rowData <= 1) then
		MarkEarlyRows(self)
	else
		EndEarlyRows(self)
	end
	PausedUpdateRunner.Run(ContinuePausedUpdate, self, update)
end
-- Runs the function (with up to 2 parameters) in a frame of its own, once the pausable Updates which are in progress are done
-- 'window' is who it is for: while that is hidden, the function waits until combat is over
local function RunAfterPausedUpdatesStep(window, func, a, b)
	if window and InCombatLockdown() and not window:IsShown() then
		PausedUpdateRunner.RepeatNextFrame()
		return
	end
	func(a, b)
end
app.RunAfterPausedUpdates = function(window, func, a, b)
	if not PausedUpdateRunner then PausedUpdateRunner = app.CreateRunner("window-update") end
	PausedUpdateRunner.Run(RunAfterPausedUpdatesStep, window, func, a, b)
end
local function ApplyAlphaForWindow(self)
	if self:IsMouseOver() then
		self:SetAlpha(1.0);
	else
		self:SetAlpha(self.__ALPHA);
	end
end
local function RefreshAndCallback(self, ...)
	self:OriginalDefaultRefresh(...)
	if self.RegisteredRefreshCallbacks then
		local TLUG = self.data.TLUG;
		if TLUG ~= self.__lastTLUG then
			self.__lastTLUG = TLUG;
			for i=1,#self.RegisteredRefreshCallbacks do
				self.RegisteredRefreshCallbacks[i](TLUG);
			end
		end
	end
end
local function RegisterRefreshCallback(self, callback)
	if not self.RegisteredRefreshCallbacks then
		self.RegisteredRefreshCallbacks = { callback };
	else
		self.RegisteredRefreshCallbacks[#self.RegisteredRefreshCallbacks + 1] = callback;
	end
end
local FieldDefaults = {
	AddEventHandler = function(self, event, handler, keepGlobal)
		-- allows a window to keep track of any specific custom handler functions it creates
		self.Handlers = self.Handlers or {}
		-- goal: self:handler(...)
		-- event call: handler(...)
		-- TODO: eventually reconcile window-based event handling to always have a self reference
		if not keepGlobal then
			-- maybe eventually a different way to trigger an event when within scope of a Window so that it is attached directly??
			local function __handler(...)
				-- app.PrintDebug("__handler",event,...)
				handler(self, ...)
			end
			-- app.PrintDebug("AddEventHandler.__handler",self.Suffix,event)
			app.AddEventHandler(event, __handler)
			self.Handlers[#self.Handlers + 1] = __handler
		else
			-- app.PrintDebug("AddEventHandler.handler",self.Suffix,event)
			app.AddEventHandler(event, handler)
			self.Handlers[#self.Handlers + 1] = handler
		end
	end,
	RemoveEventHandlers = function(self)
		-- allows a window to remove all event handlers it created
		local handlers = self.Handlers
		if handlers then
			self.Handlers = nil
			for i=1,#handlers do
				app.RemoveEventHandler(handlers[i])
			end
		end
	end,
	RecordSettings = function(self)
		local windowSettings = self.Settings;
		-- (until its settings were applied the frame has none of them yet, e.g. it isn't movable)
		if windowSettings and self.SettingsApplied then
			local point, relativeTo, relativePoint, xOfs, yOfs = self:GetPoint()
			if xOfs then
				windowSettings.width = self:GetWidth();
				windowSettings.height = self:GetHeight();
				windowSettings.x = xOfs;
				windowSettings.y = yOfs;
				windowSettings.point = point;
				windowSettings.relativePoint = relativePoint;
				windowSettings.relativeTo = relativeTo and relativeTo:GetName();
			end
			windowSettings.isLocked = self.isLocked;
			windowSettings.scale = self:GetScale();
			windowSettings.visible = not not self:IsVisible();
			windowSettings.movable = not not self:IsMovable();
			windowSettings.resizable = not not self:IsResizable();
			windowSettings.alpha = self:GetAlpha();
			windowSettings.backdrop = self:GetBackdrop();
			local r, g, b, a = self:GetBackdropColor();
			windowSettings.backdropColor = { r or 0, g or 0, b or 0, a or 1 };
			r, g, b, a = self:GetBackdropBorderColor();
			windowSettings.borderColor = { r or 0, g or 0, b or 0, a or 1 };
			if self.data then
				windowSettings.Progress = self.data.progress;
				windowSettings.Total = self.data.total;
			end
			if self.OnRecordSettings then
				self:OnRecordSettings(windowSettings)
			end
			app.Settings.SetWindowSettingsToProfile(self.Suffix, windowSettings)
		end
		return windowSettings;
	end,
	ApplyWindowSettings = function(self, windowSettings)
		local oldRecordSettings = self.RecordSettings
		self.RecordSettings = app.EmptyFunction

		windowSettings = windowSettings or self.Settings
		self:SetMovable(windowSettings.movable);
		self:SetResizable(windowSettings.resizable);
		self.isLocked = windowSettings.isLocked;
		if windowSettings.scale then self:SetScale(windowSettings.scale); end
		if windowSettings.movable then
			self:ClearAllPoints();
			if windowSettings.x then
				local relativeTo = windowSettings.relativeTo;
				if relativeTo and not _G[relativeTo] then relativeTo = UIParent; end
				self:SetPoint(windowSettings.point or "CENTER", relativeTo or UIParent, windowSettings.relativePoint or "CENTER", windowSettings.x, windowSettings.y);
			else
				self:SetPoint("CENTER", UIParent, "CENTER");
			end
		end
		if windowSettings.width then
			self:SetSize(windowSettings.width, windowSettings.height);
		end
		if windowSettings.alpha then
			self:SetAlpha(windowSettings.alpha);
		end
		if windowSettings.backdrop then
			self:SetBackdrop(windowSettings.backdrop);
		end
		if windowSettings.backdropColor then
			local r, g, b, a = unpack(windowSettings.backdropColor);
			self:SetBackdropColor(r or 0, g or 0, b or 0, a or 0);
		end
		if windowSettings.borderColor then
			local r, g, b, a = unpack(windowSettings.borderColor);
			self:SetBackdropBorderColor(r or 0, g or 0, b or 0, a or 0);
		end
		if windowSettings.Progress and self.data then
			self.data.progress = windowSettings.Progress;
			self.data.total = windowSettings.Total;
		end

		self.RecordSettings = oldRecordSettings;
	end,
	ApplyGlobalSettings = function(self)
		-- ideally the window sequence would never try to pre-call settings before they exist...
		local appsettings = app.Settings
		if not appsettings then return end

		local oldRecordSettings = self.RecordSettings
		self.RecordSettings = app.EmptyFunction

		UpdateWindowStyle()
		ApplyWindowStyle(self)
		self:SetBackgroundColor()

		self.RecordSettings = oldRecordSettings
	end,
	Load = function(self)
		local windowSettings = self.Settings
		if not windowSettings then
			windowSettings = {}
			self.Settings = windowSettings
		end
		-- Hierarchy: self.Settings -> self.Defaults -> DefaultWindowSettings
		if self.Defaults then setmetatable(self.Defaults, { __index = DefaultWindowSettings }) end
		setmetatable(windowSettings, { __index = self.Defaults or DefaultWindowSettings })
		-- A window which failed to load used to be saved as one that can't be moved, and those aren't given a position:
		-- it was open, but nowhere on the screen. Only the windows whose own default says so really can't be moved
		if rawget(windowSettings, "movable") == false then
			windowSettings.movable = nil
			if windowSettings.movable then windowSettings.resizable = nil end
		end
		if self.OnLoad then self:OnLoad(windowSettings) end
		self:ApplyWindowSettings()
		self.SettingsApplied = true
		self:ApplyGlobalSettings()
	end,
	Save = function(self)
		-- Save Settings on Logout
		local windowSettings = self:RecordSettings()
		if windowSettings and self.OnSave then
			self:OnSave(windowSettings)
		end
	end,
	SetVisible = function(self, show)
		if show then
			self:Show();
		else
			self:Hide();
		end
	end,
	Toggle = function(self)
		self:SetVisible(not self:IsVisible());
	end,
	SetData = function(self, data)
		-- Allows a Window to set the root data object to itself and link the Window to the root data, if data exists
		if data then
			-- app.PrintDebug("Window:SetData",self.Suffix,data.text)
			data.window = self;
			self.data = data;
		end
	end,
	ExpandData = function(self, expanded)
		ExpandGroupsRecursively(self.data, expanded, true);
	end,
	SetMinMaxValues = function(self, rowCount, totalRowCount)
		-- Every possible row is visible
		if totalRowCount - rowCount < 1 then
			-- app.PrintDebug("Hide scrollbar")
			self.ScrollBar:SetMinMaxValues(1, 1);
			self.ScrollBar:SetStepsPerPage(0);
			self.ScrollBar:Hide();
		else
			-- self.ScrollBar:Show();
			totalRowCount = totalRowCount + 1;
			self.ScrollBar:SetMinMaxValues(1, totalRowCount - rowCount);
			self.ScrollBar:SetStepsPerPage(rowCount - 1);
			self.ScrollBar.VisibleRows = rowCount - 1
		end
	end,
	-- Keeps the row of 'ref' where it is on screen through the next Update of the list, by scrolling to wherever
	-- that Update moved it. With 'at': puts it where the row of 'at' is now (the row which takes the place of one
	-- that is about to move away). Nothing happens when that place isn't on screen or the row is gone afterwards.
	PinRow = function(self, ref, at)
		local pin = self.PinInfo
		-- (pinned again before the Update came: where it was pinned first is where it stays)
		if pin and pin.ref == ref then
			pin.time = GetTimePreciseSec()
			return
		end
		local rowData = self.rowData
		if not rowData then return end
		at = at or ref
		local current = self.ScrollBar.CurrentIndex
		for i=2,#rowData do
			if rowData[i] == at then
				local row = i - current + 1
				if row >= 2 and row <= (self.rowCount or 0) then
					self.PinInfo = { ref = ref, row = row, time = GetTimePreciseSec() }
				end
				return
			end
		end
	end,
	ScrollTo = function(self, field, value)
		self.ScrollInfo = { field, value }
	end,
	ToggleExtraFilters = function(self, active)
		if self.Filters then
			local func
			for name,_ in pairs(self.Filters) do
				func = app.Modules.Filter.Set[name]
				if func then func(active) end
			end
		end
	end,
	GetRunner = function(self)
		-- returns a Runner specific to the 'self' window
		local Runner = self.__Runner
		if Runner then return Runner end
		Runner = app.CreateRunner(self.Suffix)
		self.__Runner = Runner
		return Runner
	end,
	OnEvent = function(self, e, ...)
		Callback(self.Update, self);
	end,

	-- Automatic Opening Opt-In Methods
	GetShouldAutomaticallyOpen = GetShouldAutomaticallyOpen,
	SetShouldAutomaticallyOpen = SetShouldAutomaticallyOpen,

	-- Rendering Functions
	HasPendingUpdate = true,
	AssignChildren = function(self)
		app.AssignChildren(self.data);
	end,
	-- Completes the Update of the window now when it is being done over many frames
	FinishUpdate = function(self)
		local update = self.__pausedUpdate
		if not update then return end
		self:ToggleExtraFilters(true)
		local done = app.ContinuePausableUpdate(update)
		self:ToggleExtraFilters()
		if done then CompletePausedUpdate(self, update) end
	end,
	DefaultUpdate = function(self, force)
		local data = self.data;
		if not data then return; end
		local visible = self:IsShown();
		local forced = force
		force = force or self.HasPendingUpdate;
		-- app.PrintDebug(app.Modules.Color.Colorize("Update:", app.DefaultColors.ATT),self.Suffix,
		-- 	force and "FORCE" or "SOFT",
		-- 	visible and "VISIBLE" or "HIDDEN",
		-- 	self.HasPendingUpdate and "PENDING" or "")
		if force or visible then
			local rowData = self.rowData
			local pausedUpdateDone = self.__pausedUpdateDone
			if not pausedUpdateDone and not self.doesOwnUpdate and force then
				if self.PausableUpdate and not self.__syncUpdate then
					-- The full Update is done over many frames: start it, unless there's one in progress which is still good
					-- (the root of a window is always expanded, as everything in it is when it was given a 2)
					if not data.expanded then data.expanded = true; end
					local pausedUpdate = self.__pausedUpdate
					local otherData = pausedUpdate and pausedUpdate.group ~= data
					if forced or not pausedUpdate or otherData then StartPausedUpdate(self) end
					-- Keep the current rows until it is done, unless they are of other data
					if not rowData then
						rowData = {}
						self.rowData = rowData
					elseif #rowData > 0 and (otherData or rowData[1] ~= data) then
						wipearray(rowData)
					end
					if self.__earlyRows and visible then
						-- nothing to keep: its top-level groups, as far as the Update is with them (see Early Rows)
						BuildEarlyRows(self, rowData, data)
					elseif #rowData < 1 then
						rowData[1] = data
					end
					return true
				elseif self.__pausedUpdate then
					-- being updated in one go instead
					app.CancelPausableUpdate(self.__pausedUpdate)
					ClearPausedUpdate(self)
					EndEarlyRows(self)
				end
			end
			if not rowData then
				rowData = {};
				self.rowData = rowData
			else
				wipearray(rowData)
			end

			local Timing = app.Timing
			local started = Timing and Timing.Enabled and Timing.Begin()
			local didUpdate
			if not data.expanded then data.expanded = true; end
			if pausedUpdateDone then
				-- (a new stamp, so that what reacted to the Update when it began does so again now that it is complete)
				data.TLUG = GetTimePreciseSec()
				self.HasPendingUpdate = nil;
				didUpdate = true
			elseif not self.doesOwnUpdate and force then
				self:ToggleExtraFilters(true)
				-- app.PrintDebug(app.Modules.Color.Colorize("TLUG", app.Colors.Time),self.Suffix)
				app.TopLevelUpdateGroup(data);
				self.HasPendingUpdate = nil;
				-- app.PrintDebugPrior("Done")
				self:ToggleExtraFilters()
				didUpdate = true
			end

			-- Should the groups in this window be expanded prior to processing the rows for display
			if self.ExpandInfo then
				-- app.PrintDebug("ExpandInfo",self.Suffix,self.ExpandInfo.Expand,self.ExpandInfo.Force)
				ExpandGroupsRecursively(data, self.ExpandInfo.Expand, self.ExpandInfo.Force);
				self.ExpandInfo = nil;
			end

			-- cache a couple heavily referenced functions within ProcessGroup
			VisibilityFilter, SortGroup = self.VisibilityFilter or app.VisibilityFilter, app.SortGroup
			ProcessGroup(rowData, data);
			-- app.PrintDebug("Update:RowData",#rowData)

			-- Does this user have everything?
			if data.total then
				if data.total <= data.progress then
					if #rowData < 1 then
						data.back = 1;
						rowData[#rowData + 1] = data;
					end
					-- only add this info row if there is actually nothing visible in the list
					-- always a header row
					-- print("any data",#self.Container,#rowData,#data)
					if #rowData < 2 and not app.ThingKeys[data.key] then
						rowData[#rowData + 1] = app.CreateRawText(L.NO_ENTRIES, {
							OnClick = app.UI.OnClick.IgnoreRightClick,
							preview = app.asset("Discord_2_128"),
							description = L.NO_ENTRIES_DESC,
						});
					end
				end
			end
			TrackCompletion(self, data)

			-- app.PrintDebugPrior("Update:Done")
			if started then
				Timing.End((pausedUpdateDone and "window paused update end: " or didUpdate and "window full update: " or "window rows: ") .. self.Suffix, started)
			end
			-- (the rows are what they will be: a row which was to be kept in place can be, see DefaultRefresh)
			if self.PinInfo then self.PinInfo.ready = true end
			app.HandleEvent("OnWindowUpdated", self, self.Suffix, didUpdate)
			return true;
		end
		-- app.PrintDebugPrior("Update:None")
	end,
	DefaultRefresh = function(self)
		-- app.PrintDebug(app.Modules.Color.Colorize("Refresh:", app.Colors.TooltipDescription),self.Suffix)
		-- If there is no raw data, then return immediately.
		local rowData = self.rowData;
		if not rowData then return; end
		local height = self:GetHeight();
		if height > 80 then
			self.ScrollBar:SetShown(WindowStyle.scrollBar);
			self.CloseButton:Show();
		elseif height > 40 then
			self.ScrollBar:Hide();
			self.CloseButton:Show();
		else
			self.ScrollBar:Hide();
			self.CloseButton:Hide();
		end

		-- Make it so that if you scroll all the way down, you have the ability to see all of the text every time.
		local totalRowCount = #rowData;
		if totalRowCount > 0 then
			local container = self.Container;
			local rows = container.rows;
			local firstRowHeight = rows[1]:GetHeight()
			local rowHeight = rows[2]:GetHeight()
			local maxRows = math.floor((container:GetHeight() - firstRowHeight) / rowHeight) + 1
			local rowCount = math.min(maxRows, #rowData)
			self:SetMinMaxValues(rowCount, totalRowCount)
			self.rowCount = rowCount

			-- Should this window attempt to scroll to specific data?
			if self.ScrollInfo then
				local field, value = self.ScrollInfo[1], self.ScrollInfo[2]
				-- app.PrintDebug("ScrollInfo",field,value)
				wipe(self.HightlightDatas)
				local foundAt, ref
				for i=2,totalRowCount do
					ref = rowData[i]
					if ref and ref[field] == value then
						if not foundAt then foundAt = i end
						self.HightlightDatas[ref] = true
					end
				end
				self.ScrollInfo = nil

				if foundAt then
					-- app.PrintDebug("Index",foundAt)
					-- Actually do the scroll if it was determined above
					-- Estimate the expected scroll position based on row heights in the current window
					-- app.PrintDebug("Possible Rows:",maxRows)
					local scrollIndex = math.max(1, math.min(foundAt - (maxRows / 2), totalRowCount - maxRows))
					local currentScroll = self.ScrollBar.CurrentIndex
					-- app.PrintDebug("Scrolling to:",scrollIndex,"from",currentScroll)
					if currentScroll ~= scrollIndex then
						self.ScrollBar:SetValue(scrollIndex)
						return
					end
				end
			end

			-- Is there a row to keep where it was on screen? (see PinRow)
			local pin = self.PinInfo
			if pin and pin.ready then
				self.PinInfo = nil
				-- (not one from long ago whose Update never came)
				if GetTimePreciseSec() - pin.time < 5 then
					local pinned = pin.ref
					for i=2,totalRowCount do
						if rowData[i] == pinned then
							local _, maxValue = self.ScrollBar:GetMinMaxValues()
							local scrollIndex = math.max(1, math.min(i - pin.row + 1, maxValue or 1))
							if self.ScrollBar.CurrentIndex ~= scrollIndex then
								self.ScrollBar:SetValue(scrollIndex)
								return
							end
							break
						end
					end
				end
			end

			-- Redraw the data into the rows
			self:Redraw()

			-- Apply the Indent adjustment if there are any rows to indent
			if rowCount > 1 then
				local minIndent = rows[2].indent
				for i=3,rowCount do
					local indent = rows[i].indent
					if indent and minIndent > indent then
						minIndent = indent
					end
				end

				local shift = math.floor(rowHeight / 2 + 0.1)
				local row
				local indentOffset = AdjustRowIndents and (minIndent - 2) or 0
				for i=2,rowCount do
					row = rows[i];
					if row.indent then
						row.Texture:SetPoint("LEFT", row, "LEFT", (row.indent - indentOffset) * shift, 0);
					end
				end
			end

			-- Hide the extra rows if any exist in the row container
			for i=math.max(2, rowCount + 1),#rows do
				-- Ignoring cleaning rows beyond already cleaned ones seems fine as long as people don't be weird
				if SetRowData(self, rows[i], nil) then break end
			end

			-- app.PrintDebugPrior("UpdateVisibleRowDataComplete:",self.Suffix,rowCount,"/",#rows)
			RedrawRowTooltip()
		end
	end,
	DefaultRedraw = function(self)
		-- app.PrintDebug(app.Modules.Color.Colorize("Redraw:", app.DefaultColors.TooltipLore),self.Suffix,
		-- 	self.rowData and #self.rowData,
		-- 	self:IsShown() and "VISIBLE" or "HIDDEN")
		-- If there is no raw data or we aren't visible, then ignore this action.
		local rowData = self.rowData;
		if not rowData then return; end
		if not self:IsShown() then return end

		local totalRowCount = #rowData
		local container = self.Container;
		local rows = container.rows;

		local Timing = app.Timing
		local started = Timing and Timing.Enabled and Timing.Begin()
		-- Ensure that the first row doesn't move out of position.
		SetRowData(self, rows[1], rowData[1]);

		-- Fill the remaining rows up to the (visible) row count.
		local current = math.max(1, math.min(self.ScrollBar.CurrentIndex, totalRowCount)) + 1
		local rowCount = self.rowCount
		if not rowCount then
			app.PrintDebug("Redraw without Refresh!", self.Suffix)
			rowCount = 1
		end

		for i=2,rowCount do
			SetRowData(self, rows[i], rowData[current]);
			current = current + 1;
		end
		if started then Timing.End("window redraw: " .. self.Suffix, started) end
		-- app.PrintDebugPrior(app.Modules.Color.Colorize("Redraw:", app.DefaultColors.TooltipLore),self.Suffix)
	end,
	OnInactiveAlphaChanged = function(self, value)
		value = tonumber(value)
		if value >= 1 then
			self.__ALPHA = 1
			self:SetScript("OnUpdate", nil);
			self:SetAlpha(1.0);
		else
			self.__ALPHA = value
			self:SetScript("OnUpdate", ApplyAlphaForWindow);
		end
	end,
	SetContainerPoints = function(self, hideBorders)
		local container = self.Container
		local scrollbar = self.ScrollBar
		local inset = hideBorders and 0 or WindowStyle.inset or 5
		container:SetPoint("TOPLEFT", self, "TOPLEFT", inset, -inset)
		container:SetPoint("BOTTOM", self, "BOTTOM", 0, inset)
		self:SetBackdrop(GetWindowBackdrop())
		if WindowStyle.scrollBar then
			container:SetPoint("RIGHT", scrollbar, "LEFT", -1, 0)
		else
			container:SetPoint("RIGHT", self, "RIGHT", -inset - 3, 0)
		end
		container:Show()
	end,
	SetCloseButtonPoints = function(self, hideBorders)
		local closeButton = self.CloseButton
		local inset = hideBorders and 0 or WindowStyle.inset
		if inset then
			closeButton:SetPoint("TOPRIGHT", self, "TOPRIGHT", 1 - inset, 1 - inset)
		else
			closeButton:SetPoint("TOPRIGHT", self, "TOPRIGHT", -2, -2)
		end
	end,
	SetScrollBarPoints = function(self, hideBorders)
		local scrollbar = self.ScrollBar
		local closeButton = self.CloseButton
		local inset = hideBorders and 0 or WindowStyle.inset
		if inset then
			scrollbar:SetPoint("BOTTOMRIGHT", self, "BOTTOMRIGHT", -inset, 32 + inset)
		else
			scrollbar:SetPoint("BOTTOMRIGHT", self, "BOTTOMRIGHT", -4, 36)
		end
		scrollbar:SetPoint("TOP", closeButton, "BOTTOM", 0, -15)
	end,
	SetGripPoints = function(self, hideBorders)
		local grip = self.Grip
		local inset = hideBorders and 0 or WindowStyle.inset
		-- It would cover the last row without the scroll bar
		grip:SetShown(WindowStyle.scrollBar)
		if inset then
			grip:SetPoint("BOTTOMRIGHT", -inset, inset)
		else
			grip:SetPoint("BOTTOMRIGHT", -5, 5)
		end
	end,
	SetBackgroundColor = ApplyWindowColor,

	-- Refresh Callbacks
	RegisterRefreshCallback = function(self, ...)
		-- Once a window registers for refresh callbacks, then we inject the functionality to replace the Default Refresh.
		if not self.OriginalDefaultRefresh then
			self.OriginalDefaultRefresh = self.DefaultRefresh
		end
		self.DefaultRefresh = RefreshAndCallback;
		self.RegisterRefreshCallback = RegisterRefreshCallback;
		self:RegisterRefreshCallback(...);
	end,
};
-- Reports every open window which is complete now, but wasn't when it was last seen (see TrackCompletion)
local function CheckOpenWindowsForCompletion()
	for suffix,window in pairs(app.Windows) do
		-- app.PrintDebug("check window complete",suffix,window:IsVisible(),window.AllowCompleteSound,window.PlayCompleteSound,window.data.total,app.IsComplete(window.data))
		-- a window can be shown before it has data (e.g. a popout still being built)
		local data = window.data
		if data and not window.PlayCompleteSound and window:IsVisible() and (data.total or 0) > 0 and app.IsComplete(data) then
			if window.AllowCompleteSound then
				app.Audio:PlayCompleteSound()
				if app.Settings:GetTooltipSetting("Report:CompletedCategories") then
					local text = data.text or window.Suffix
					app.print((rawget(app.L, "REPORT_COMPLETED_CATEGORY") or "%s is now complete!"):format(tostring(text)))
				end
			end
			window.PlayCompleteSound = true
		end
	end
end
-- When something is collected, fire a delayed check against open windows to see if any are freshly-100%
app.AddEventHandler("OnThingCollected", function()
	app.CallbackHandlers.DelayedCallback(CheckOpenWindowsForCompletion, 2)
end)
local DefaultEventHandlers = {
	["Settings.OnSet"] = function(self,container,setting,value)
		if container ~= "Tooltips" then return end

		if setting == "MiniListScale" then
			self:SetScale(value)
		elseif setting == "InactiveWindowAlpha" then
			self:OnInactiveAlphaChanged(value)
		end
	end,
}
local ReservedFields = {
	OnInit = true,
	OnCommand = true,
	Load = true,
	Save = true,
	OnRebuild = true,
	OnRefresh = true,
	OnUpdate = true,
	IgnoreQuestUpdates = true,
	IgnorePetBattleEvents = true,
	GetShouldAutomaticallyOpen = true,
	SetShouldAutomaticallyOpen = true,
};
local function SetupCommandsForDefinition(definition)
	if not definition or definition.BuiltCommands then return end
	definition.BuiltCommands = true

	local suffix = definition.Suffix
	-- remember which commands belong to windows, since a definition is gone once its window was built
	if definition.Commands or definition.RootCommands then
		local windows = app.ChatCommands.Windows
		windows[#windows + 1] = definition
	end
	-- direct /[command] accessibility
	if definition.Commands then
		app.AddSlashCommands(definition.Commands, function(cmd, params)
			local window = app:GetWindow(suffix)
			if not cmd or cmd == "" then
				window:Toggle()
			else
				window:ProcessCommand(app.ParseCommandArgsAndParams(cmd))
			end
		end)
	end
	-- /att [cmd] accessibility
	if definition.RootCommands then
		local windowCmdHandler = function(args, params)
			app:GetWindow(suffix):ProcessCommand(args, params)
		end
		local commands = definition.RootCommands
		local help = {
			definition.UsageText or ("Usage: /att [ " .. app.TableConcat(commands, nil, nil, " | ").." ]"),
			definition.HelpText or ("Toggles the " .. (definition.SettingsName or suffix) .. " Window"),
		}
		-- Lets GetLocalizedHelp translate the generic window description (COMMANDS_TOGGLES).
		if not definition.HelpText then help.SettingsName = definition.SettingsName or suffix end
		for i=1,#commands do
			app.ChatCommands.Add(commands[i], windowCmdHandler, help)
		end
	end
	-- Whatever works as /att[name] also works as /att [name]: for each direct command which no command of
	-- /att has the name of yet (one which is added later takes its place)
	if definition.Commands then
		local toggleHandler = function(args, params)
			local window = app:GetWindow(suffix)
			if args and #args > 0 then
				window:ProcessCommand(args, params)
			else
				window:Toggle()
			end
		end
		local commands = definition.Commands
		local command, name
		for i=1,#commands do
			command = commands[i]
			name = type(command) == "string" and command:lower():match("^att(.+)$")
			if name and not app.ChatCommands[name] then
				local help = {
					"Usage: /att " .. name,
					definition.HelpText or ("Toggles the " .. (definition.SettingsName or suffix) .. " Window"),
				}
				if not definition.HelpText then help.SettingsName = definition.SettingsName or suffix end
				app.ChatCommands.Add(name, toggleHandler, help)
			end
		end
	end
end
local function BuildWindow(suffix)
	local definition = app.WindowDefinitions[suffix];
	if not definition then
		app.print("No Window Definition Found for",suffix);
		return
	else
		app.WindowDefinitions[suffix] = nil;
	end

	-- Create the window instance.
	--- ATT content window with configurable behavior, scrolling rows, and saved display settings.
	---@class ATTWindow: BackdropTemplate, ATTFrameClass
	local window = CreateFrame("Frame", "ATTWindow"..suffix, UIParent, BackdropTemplateMixin and "BackdropTemplate");
	window:SetClampedToScreen(true);
	window:SetToplevel(true);
	window:EnableMouse(true);
	if window.SetResizeBounds then
		window:SetResizeBounds(96, 32);
	else
		---@diagnostic disable-next-line: undefined-field
		window:SetMinResize(96, 32);
	end
	app.Windows[suffix] = window;
	window.HightlightDatas = {};
	window.Suffix = suffix;
	window:Hide();

	-- Apply Field Defaults
	for field,value in pairs(FieldDefaults) do
		window[field] = value;
	end

	-- Copy all non-reserved fields on the definition to the window frame.
	for field,value in pairs(definition) do
		if not ReservedFields[field] then
			window[field] = value;
		end
	end

	-- Setup the Event Handlers
	local handlers = {
		PLAYER_LOGOUT = function()
			-- Save Settings on Logout
			window:Save()
		end,
	};
	if definition.Debugging then window:SetScript("OnEvent", OnEventDebugging); end
	local onEvent = window.OnEvent;
	window:HookScript("OnEvent", function(o, e, ...)
		local handler = handlers[e];
		if handler then
			handler(o, ...);
		else
			onEvent(o, e, ...);
		end
	end);

	-- Some Window functions should be triggered from ATT events
	window:AddEventHandler("OnUpdateWindows", function(...)
		window:Update(...)
	end, true)
	window:AddEventHandler("OnRefreshWindows", function(...)
		window:Refresh(...)
	end, true)
	window:AddEventHandler("OnRedrawWindows", function()
		window:Redraw()
	end, true)
	window:AddEventHandler("OnWindowCreated", function()
		-- ugh the sequencing of things is still so wacky. windows being created before settings exist is still happening
		if app.Settings._Initialize then
			window:OnInactiveAlphaChanged(app.Settings:GetTooltipSetting("InactiveWindowAlpha"))
		end
	end, true)
	local eventHandlers = definition.EventHandlers or DefaultEventHandlers
	if eventHandlers then
		for e,f in pairs(eventHandlers) do
			window:AddEventHandler(e,f)
		end
	end

	-- Register events to allow settings to be recorded.
	window:SetScript("OnMouseDown", StartMovingOrSizing);
	window:SetScript("OnMouseUp", StopMovingOrSizing);
	window:SetScript("OnHide", function(self)
		StopMovingOrSizing(self);
		if self.OnHide then self:OnHide() end
		self:RecordSettings();
	end);
	window:SetScript("OnShow", function(self)
		-- app.PrintDebug(self.Suffix,":OnShow",self.data)
		if not app.__FirstRefresh then
			if not self.data then
				self:Rebuild();
			else
				self:Update();
			end
		end
		if self.OnShow then self:OnShow() end
		self:RecordSettings();
	end);

	-- Replace some functions to allow settings to be recorded.
	local oldSetBackdropColor = window.SetBackdropColor;
	local oldSetBackdropBorderColor = window.SetBackdropBorderColor;
	local oldStopMovingOrSizing = window.StopMovingOrSizing;
	window.SetBackdropColor = function(self, ...)
		oldSetBackdropColor(self, ...);
		self:RecordSettings();
	end
	window.SetBackdropBorderColor = function(self, ...)
		oldSetBackdropBorderColor(self, ...);
		self:RecordSettings();
	end
	window.StopMovingOrSizing = function(self, ...)
		oldStopMovingOrSizing(self, ...);
		self:RecordSettings();
	end

	-- Rendering Pipeline
	-- Phase 1: Rebuild, which prepares the data for row data generation (first pass filters checking)
	-- Phase 2: Update, which takes the prepared data and revalidates it.
	-- Phase 3: Refresh, which simply refreshes the rows as they are with the row data.
	-- Phase 4: Redraw, which only updates the rows that already have row data visually.
	local onRebuild = definition.OnRebuild;
	if onRebuild then
		-- NOTE: You can return true from the rebuild function to call the default on your new group data.
		if definition.Debugging then
			function window:ForceRebuild()
				print("ForceRebuild: " .. suffix);
				local lastUpdate = debugprofilestop();
				local response = onRebuild(self);
				if self.data then
					if response then self:AssignChildren(); end
					print("ForceRebuild (DATA): " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
					self.data.window = window;
					self:ForceUpdate(true);
				else
					print("ForceRebuild (NO DATA): " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
				end
			end
			function window:Rebuild()
				print("Rebuild: " .. suffix);
				local lastUpdate = debugprofilestop();
				local response = onRebuild(self);
				if self.data then
					if response then self:AssignChildren(); end
					print("Rebuild (DATA): " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
					self.data.window = self;
					self:Update(true);
				else
					print("Rebuild (NO DATA): " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
				end
			end
		else
			function window:ForceRebuild()
				local response = onRebuild(self);
				if self.data then
					if response then self:AssignChildren(); end
					self.data.window = self;
					self:ForceUpdate(true);
				end
			end
			function window:Rebuild()
				local response = onRebuild(self);
				if self.data then
					if response then self:AssignChildren(); end
					self.data.window = self;
					self:Update(true);
				end
			end
		end
	else
		if definition.Debugging then
			function window:ForceRebuild()
				if self.data then
					print("ForceRebuild: " .. suffix);
					local lastUpdate = debugprofilestop();
					self.data.window = self;
					self:AssignChildren();
					print("ForceRebuild: " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
					self.data.window = self;
					self:ForceUpdate(true);
				end
			end
			function window:Rebuild()
				if self.data then
					print("Rebuild: " .. suffix);
					local lastUpdate = debugprofilestop();
					self:AssignChildren();
					print("Rebuild: " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
					self.data.window = self;
					self:Update(true);
				end
			end
		else
			function window:ForceRebuild()
				if self.data then
					self:AssignChildren();
					self.data.window = self;
					self:ForceUpdate(true);
				end
			end
			function window:Rebuild()
				-- app.PrintDebug(self.Suffix,":Rebuild",self.data)
				if self.data then
					self:AssignChildren();
					self.data.window = self;
					self:Update(true);
				end
			end
		end
	end

	local OnUpdate = definition.OnUpdate;
	if OnUpdate then
		if definition.Debugging then
			function window:ForceUpdate(force, trigger)
				print("ForceUpdate: " .. suffix, force, trigger);
				local lastUpdate = debugprofilestop();
				local result = OnUpdate(self, force, trigger) or self:DefaultUpdate(force, trigger);
				print("ForceUpdate: " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
				self:Refresh();
				return result;
			end
			function window:Update(force, trigger)
				if self:IsShown() then
					print("UpdateWindow: " .. suffix, force, trigger);
					local lastUpdate = debugprofilestop();
					local result = OnUpdate(self, force, trigger) or self:DefaultUpdate(force, trigger);
					print("UpdateWindow: " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
					self:Refresh();
					return result;
				else
					self.HasPendingUpdate = self.HasPendingUpdate or force or (trigger and not self.IsTopLevel)
				end
			end
		else
			function window:ForceUpdate(force, trigger)
				local result = OnUpdate(self, force, trigger) or self:DefaultUpdate(force, trigger);
				self:Refresh();
				return result;
			end
			function window:Update(force, trigger)
				-- app.PrintDebug(self.Suffix,":Update+OnUpdate",self:IsShown(),self.HasPendingUpdate,force,trigger)
				if self:IsShown() then
					local result = OnUpdate(self, force, trigger) or self:DefaultUpdate(force, trigger);
					self:Refresh();
					return result;
				else
					self.HasPendingUpdate = self.HasPendingUpdate or force or (trigger and not self.IsTopLevel)
				end
			end
		end
	else
		if definition.Debugging then
			function window:ForceUpdate(force, trigger)
				print("ForceUpdate: " .. suffix, force, trigger);
				local lastUpdate = debugprofilestop();
				local result = self:DefaultUpdate(force, trigger);
				print("ForceUpdate: " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
				self:Refresh();
				return result;
			end
			function window:Update(force, trigger)
				if self:IsShown() then
					print("UpdateWindow: " .. suffix, force, trigger);
					local lastUpdate = debugprofilestop();
					local result = self:DefaultUpdate(force, trigger);
					print("UpdateWindow: " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
					self:Refresh();
					return result;
				else
					self.HasPendingUpdate = self.HasPendingUpdate or force or (trigger and not self.IsTopLevel)
				end
			end
		else
			function window:ForceUpdate(force, trigger)
				local result = self:DefaultUpdate(force, trigger);
				self:Refresh();
				return result;
			end
			function window:Update(force, trigger)
				-- app.PrintDebug(self.Suffix,":Update",self:IsShown(),self.HasPendingUpdate,force,trigger)
				if self:IsShown() then
					local result = self:DefaultUpdate(force, trigger);
					self:Refresh();
					return result;
				else
					self.HasPendingUpdate = self.HasPendingUpdate or force or (trigger and not self.IsTopLevel)
				end
			end
		end
	end

	if definition.PausableUpdate then
		-- ForceUpdate is for callers which need the result at once
		local forceUpdate, update = window.ForceUpdate, window.Update
		function window:ForceUpdate(...)
			self.__syncUpdate = true
			local result = forceUpdate(self, ...)
			self.__syncUpdate = nil
			return result
		end
		function window:Update(force, trigger)
			-- a forced Update of the hidden window only marks it as pending, which a paused Update already in progress wouldn't notice
			if force and self.__pausedUpdate and not self:IsShown() then
				StartPausedUpdate(self)
			end
			return update(self, force, trigger)
		end
		-- Does the pending Update of the window while it is hidden, so that it is ready by the time it is shown
		function window:UpdateInBackground()
			if self.data and self.HasPendingUpdate and not self.__pausedUpdate and not self:IsShown() then
				self:DefaultUpdate()
			end
		end
	end

	local onRefresh = definition.OnRefresh;
	if onRefresh then
		if definition.Debugging then
			function window:Refresh()
				if self:IsShown() then
					print("Refresh: " .. suffix);
					local lastUpdate = debugprofilestop();
					if onRefresh(self) then self:DefaultRefresh(); end
					print("Refresh: " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
					app.HandleEvent("OnWindowRefreshed", self, self.Suffix)
				end
			end
		else
			function window:Refresh()
				if self:IsShown() and onRefresh(self) then
					self:DefaultRefresh();
					app.HandleEvent("OnWindowRefreshed", self, self.Suffix)
				end
			end
		end
	else
		if definition.Debugging then
			function window:Refresh()
				if self:IsShown() then
					print("Refresh: " .. suffix);
					local lastUpdate = debugprofilestop();
					self:DefaultRefresh();
					print("Refresh: " .. suffix, ("%d ms"):format(debugprofilestop() - lastUpdate));
					app.HandleEvent("OnWindowRefreshed", self, self.Suffix)
				end
			end
		else
			function window:Refresh()
				-- app.PrintDebug(self.Suffix,":Refresh",self:IsShown())
				if self:IsShown() then
					self:DefaultRefresh();
					app.HandleEvent("OnWindowRefreshed", self, self.Suffix)
				end
			end
		end
	end
	function window:Redraw()
		-- app.PrintDebug(self.Suffix,":Redraw")
		window:DefaultRedraw();
	end

	-- The Close Button.
	local closeButton = CreateFrame("Button", nil, window, "UIPanelCloseButton");
	closeButton:SetScript("OnClick", OnCloseButtonPressed);
	closeButton:SetSize(20, 20);
	window.CloseButton = closeButton;

	-- The Scroll Bar.
	--- Slider controlling the first visible row in an ATT window.
	---@class ATTWindowScrollBar: Slider
	local scrollbar = CreateFrame("Slider", nil, window, "UIPanelScrollBarTemplate");
	scrollbar:SetScript("OnValueChanged", OnScrollBarValueChanged);
	scrollbar.back = scrollbar:CreateTexture(nil, "BACKGROUND");
	scrollbar.back:SetColorTexture(0.1,0.1,0.1,1);
	scrollbar.back:SetAllPoints(scrollbar);
	scrollbar:SetMinMaxValues(1, 1);
	scrollbar:SetValueStep(1);
	scrollbar:SetValue(1);
	scrollbar:SetObeyStepOnDrag(true);
	scrollbar:SetWidth(16);
	scrollbar.CurrentIndex = 1;
	scrollbar:EnableMouseWheel(true);
	window.ScrollBar = scrollbar;
	window:EnableMouseWheel(true);
	window:SetScript("OnMouseWheel", OnMouseWheelForWindow);

	-- The Corner Grip. (this isn't actually used, but it helps indicate to players that they can do something)
	local grip = window:CreateTexture(nil, "ARTWORK");
	grip:SetTexture(app.asset("grip"));
	grip:SetSize(16, 16);
	grip:SetTexCoord(0,1,0,1);
	window.Grip = grip;

	-- The Row Container. This contains all of the row frames.
	--- Frame holding lazily created display rows for an ATT window.
	---@class ATTRowContainer: Frame
	local container = CreateFrame("Frame", nil, window);
	window.Container = container;
	-- The title background is a part of the first row, and goes behind the close button
	closeButton:SetFrameLevel(container:GetFrameLevel() + 10);
	container.rows = setmetatable({}, {
		__index = function(rows, i)
			return CreateRow(container, rows, i);
		end,
	});

	-- Events which only matter while the window is shown. They're registered in OnShow and dropped in OnHide,
	-- since the Update in OnShow already catches the window up on anything it missed while hidden.
	local shownOnlyEvents
	if not definition.IgnoreQuestUpdates and app.SupportsObjectives then
		shownOnlyEvents = { "BAG_UPDATE_DELAYED", "QUEST_WATCH_UPDATE", "QUEST_ITEM_UPDATE", "QUEST_LOG_UPDATE" };
		-- Delayed calls run the window method after 'delay' seconds, or once combat ends if the player is in combat then.
		-- Further calls for the same method are merged into the pending one until it runs.
		local AfterCombatCallback = app.CallbackHandlers.AfterCombatCallback
		local AfterCombatOrDelayedCallback = app.CallbackHandlers.AfterCombatOrDelayedCallback
		local delayedMethods = {};
		local function GetDelayedMethod(method)
			local func = delayedMethods[method]
			if not func then
				func = function(force)
					if InCombatLockdown() then
						AfterCombatCallback(func, force)
						return
					end
					window[method](window, force);
				end
				delayedMethods[method] = func
			end
			return func
		end
		window.DelayedCall = function(self, method, delay, force)
			AfterCombatOrDelayedCallback(GetDelayedMethod(method), delay or 1, force)
		end
		function window:DelayedRebuild()
			self:DelayedCall("Rebuild", 0);
		end
		function window:DelayedRefresh()
			self:DelayedCall("Refresh", 0);
		end
		function window:DelayedUpdate(force)
			self:DelayedCall("Update", 0.2, force);
		end
		local delayedRefresh = function()
			window:DelayedRefresh();
		end;
		handlers.BAG_UPDATE_DELAYED = delayedRefresh;
		handlers.QUEST_WATCH_UPDATE = delayedRefresh;
		handlers.QUEST_ITEM_UPDATE = delayedRefresh;

		-- QUEST_LOG_UPDATE does not specify any payload and comes with ANY interaction with the quest log (clicking a
		-- quest, etc.). Objectives are not counted by the list (see OnSetVisibilityForObjective in Classes/Quests), so
		-- what a row shows of one only has to be drawn anew. The quests whose Objectives were finished meanwhile have
		-- their groups Updated from there (CheckObjectiveStates), once for all windows.
		handlers.QUEST_LOG_UPDATE = delayedRefresh;
	end
	if not definition.IgnorePetBattleEvents and (app.GameBuildVersion >= 50004 or app.IsForever) then
		-- Pet Battles were added with MOP and we want all of our windows to hide when participating.
		local WasHiddenByPetBattle;
		handlers.PET_BATTLE_OPENING_START = function()
			if window:IsVisible() then
				WasHiddenByPetBattle = true;
				window:Hide();
			else
				WasHiddenByPetBattle = nil;
			end
		end
		handlers.PET_BATTLE_CLOSE = function()
			if WasHiddenByPetBattle then
				WasHiddenByPetBattle = nil;
				window:Show();
			end
		end
	end

	-- Add command processing
	local onCommand = definition.OnCommand;
	if onCommand then
		function window:ProcessCommand(args, params)
			if not onCommand(self, args, params) then
				self:Toggle();
			end
		end
	else
		window.ProcessCommand = window.Toggle;
	end
	-- register the default handlers for the window
	local registerEvent = window.RegisterEvent
	local isShownOnly = {}
	if shownOnlyEvents then
		for i=1,#shownOnlyEvents do
			isShownOnly[shownOnlyEvents[i]] = true
		end
		local unregisterEvent = window.UnregisterEvent
		window:HookScript("OnShow", function(self)
			for i=1,#shownOnlyEvents do
				pcall(registerEvent, self, shownOnlyEvents[i])
			end
		end)
		window:HookScript("OnHide", function(self)
			for i=1,#shownOnlyEvents do
				pcall(unregisterEvent, self, shownOnlyEvents[i])
			end
		end)
	end
	local isShown = window:IsShown()
	for event in pairs(handlers) do
		if isShown or not isShownOnly[event] then
			pcall(registerEvent, window, event)
		end
	end
	if definition.OnInit then
		definition.OnInit(window, handlers);
	end
	if not window.SettingsName then
		window.SettingsName = definition.SettingsName
	end
	SetupCommandsForDefinition(definition)

	-- If window settings were already loaded, then load this window's definition now
	-- Windows created after startup would otherwise fail to load their definition.
	if AllWindowSettings and AllSettingsApplied then
		LoadSettingsForWindow(window);
	end

	-- Inform event registers that a new window has been created.
	app.HandleEvent("OnWindowCreated", window, suffix);
	return window;
end

-- Localized display names for Windows.
-- Maps a Window's suffix (the key passed to app:CreateWindow) to the localization constant used for its display name.
-- Allows the Settings > Windows list & tooltips to show translated Window names instead of the raw English key.
local LocalizedWindowNames = {
	["Account Management"] = "ACCOUNT_MANAGEMENT",
	["Achievements"] = "ACHIEVEMENTS",
	["Added With Patch"] = "ADDED_WITH_PATCH",
	["All-Hidden"] = "ALL_HIDDEN",
	["Attunements"] = "ATTUNEMENTS",
	["Auctions"] = "AUCTIONS",
	["Bounty"] = "BOUNTY",
	["Breadcrumbs"] = "BREADCRUMBS",
	["Character Unique Data"] = "CHARACTER_UNIQUE_DATA",
	["Class Specific Things"] = "CLASS_SPECIFIC_THINGS",
	["Collected Sources"] = "COLLECTED_SOURCES",
	["Commands"] = "COMMANDS",
	["Dailies"] = "DAILIES",
	["Debugger"] = "SESSION_HISTORY",
	["Exploration"] = "EXPLORATION",
	["Export"] = "EXPORT",
	["Factions"] = "FACTIONS",
	["Flight Paths"] = "FLIGHT_PATHS",
	["Future Unobtainables"] = "FUTURE_UNOBTAINABLE",
	["Heirlooms"] = "HEIRLOOMS",
	["Hidden Achievement Triggers"] = "HIDDEN_ACHIEVEMENT_TRIGGERS",
	["Hidden Currency Triggers"] = "HIDDEN_CURRENCY_TRIGGERS",
	["Hidden Quest Triggers"] = "HIDDEN_QUEST_TRIGGERS",
	["Illusions"] = "ILLUSIONS",
	["Import"] = "IMPORT",
	["Item Filter"] = "ITEM_FILTER",
	["List"] = "LIST_WINDOW",
	["Local List"] = "LOCAL_LIST",
	["Locked"] = "LOCKED",
	["Maps"] = "MAPS",
	["MiniList"] = "MINI_LIST",
	["Missing Quests"] = "MISSING_QUESTS",
	["Mounts"] = "MOUNTS",
	["Never Implemented"] = "NEVER_IMPLEMENTED",
	["New With Patch"] = "NEW_WITH_PATCH",
	["Objects"] = "OBJECTS",
	["Pet Battles"] = "PET_BATTLES",
	["Prime"] = "MAIN_LIST",
	["Quests"] = "QUESTS",
	["Race Specific Things"] = "RACE_SPECIFIC_THINGS",
	["RaidAssistant"] = "RAID_ASSISTANT",
	["Random"] = "RANDOM",
	["Recipes: Alchemy"] = "RECIPES_ALCHEMY",
	["Recipes: Blacksmithing"] = "RECIPES_BLACKSMITHING",
	["Recipes: Cooking"] = "RECIPES_COOKING",
	["Recipes: Enchanting"] = "RECIPES_ENCHANTING",
	["Recipes: Engineering"] = "RECIPES_ENGINEERING",
	["Recipes: First Aid"] = "RECIPES_FIRST_AID",
	["Recipes: Fishing"] = "RECIPES_FISHING",
	["Recipes: Herbalism"] = "RECIPES_HERBALISM",
	["Recipes: Inscription"] = "RECIPES_INSCRIPTION",
	["Recipes: Jewelcrafting"] = "RECIPES_JEWELCRAFTING",
	["Recipes: Leatherworking"] = "RECIPES_LEATHERWORKING",
	["Recipes: Mining"] = "RECIPES_MINING",
	["Recipes: Skinning"] = "RECIPES_SKINNING",
	["Recipes: Tailoring"] = "RECIPES_TAILORING",
	["Removed From Game"] = "REMOVED_FROM_GAME",
	["Season of Discovery"] = "SEASON_OF_DISCOVERY",
	["Sourceless"] = "SOURCELESS",
	["Titles"] = "TITLES",
	["Toys"] = "TOYS",
	["Tradeskills"] = "TRADESKILLS",
	["Unsorted"] = "UNSORTED",
	["White and Gray Transmog"] = "WHITE_GRAY_TRANSMOG",
	["WorldQuests"] = "WORLD_QUESTS",
};
local function GetLocalizedWindowName(suffix)
	local constant = LocalizedWindowNames[suffix];
	-- Note: rawget avoids triggering the Localization table's fallback (which would report a MISSING LOCALE & return UNKNOWN)
	return constant and rawget(L, constant) or nil;
end
-- Players can turn off a window's Dynamic Category (its entry in the Main List) per window.
-- The choice is saved with the window's settings and applies the next time the data loads (/reload).
-- Note: reads the saved table directly, since a window may still hold a temporary Settings table
-- (not yet linked to the saved variables) while the data cache is being built.
local function GetSavedWindowSettings(suffix, create)
	local savedVariables = AllTheThingsSavedVariables;
	if not savedVariables then return; end
	local windows = savedVariables.Windows;
	if not windows then
		if not create then return; end
		windows = {};
		savedVariables.Windows = windows;
	end
	local windowSettings = windows[suffix];
	if not windowSettings and create then
		windowSettings = {};
		windows[suffix] = windowSettings;
	end
	return windowSettings;
end
-- Whether the window's Dynamic Category is activated: a category of the Main list which is built and kept up to date.
-- One which isn't activated is a 'lazy' row, which does nothing until it is clicked; that click activates it.
-- Where these lists are small (Classic, Forever) the windows made to be one ('IsDynamicCategory') are activated unless
-- turned off. Everything else starts out lazy: all of them in Retail, and other windows which are offered as one.
local function IsDynamicCategoryActivatedByDefault(suffix)
	if not (app.IsClassic or app.IsForever) then return false; end
	-- (a window which has been created is no longer among the definitions, and has the fields of its own)
	local definition = app.WindowDefinitions[suffix] or app.Windows[suffix];
	-- ('DynamicCategoryLazy': one made to be a Dynamic Category which still waits to be asked for)
	return definition and definition.IsDynamicCategory and not definition.DynamicCategoryLazy and true or false;
end
local function IsDynamicCategoryEnabled(suffix)
	local windowSettings = GetSavedWindowSettings(suffix);
	local value = windowSettings and windowSettings.DynamicCategory;
	if value == nil then return IsDynamicCategoryActivatedByDefault(suffix); end
	return value and true or false;
end
app.IsDynamicCategoryEnabled = IsDynamicCategoryEnabled;
app.SetDynamicCategoryEnabled = function(suffix, enabled)
	-- only store the non-default value (note: 'x and false or nil' would always give nil)
	local value;
	enabled = enabled and true or false;
	if enabled ~= IsDynamicCategoryActivatedByDefault(suffix) then value = enabled; end
	local windowSettings = GetSavedWindowSettings(suffix, true);
	if windowSettings then
		windowSettings.DynamicCategory = value;
	end
	-- keep the window's own Settings table in step, in case it isn't the saved one
	local window = app.Windows[suffix];
	if window and window.Settings and window.Settings ~= windowSettings then
		window.Settings.DynamicCategory = value;
	end
end
-- How the window lists its content, where the user chose that for this window (Settings > Features > Windows):
-- "simple", "nested", "categorized" or "flat". Without one it follows the 'Dynamic:Style' setting.
-- (what each means and which windows have which: see Modules/DynamicCategories)
app.GetWindowLayout = function(suffix)
	local windowSettings = GetSavedWindowSettings(suffix);
	return windowSettings and windowSettings.Layout or nil;
end
app.SaveWindowLayout = function(suffix, layout)
	local windowSettings = GetSavedWindowSettings(suffix, true);
	if windowSettings then
		windowSettings.Layout = layout;
	end
	-- keep the window's own Settings table in step, in case it isn't the saved one
	local window = app.Windows[suffix];
	if window and window.Settings and window.Settings ~= windowSettings then
		window.Settings.Layout = layout;
	end
end
function app:CreateWindow(suffix, definition)
	app.WindowDefinitions[suffix] = definition;
	if not definition then
		app.report("Cannot create a Window without a definition",suffix)
		return
	end

	if definition.Suffix and definition.Suffix ~= suffix then
		app.report("Window re-using Definition from another Window",suffix,"==>",definition.Suffix)
	end
	definition.Suffix = suffix
	-- A window which can be a Dynamic Category of the Main list is Updated for it while hidden, and there can be
	-- many of them: their full Update is spread over many frames, like the one of the Main list itself
	if definition.IsDynamicCategory then definition.PausableUpdate = true; end
	-- Dynamic Categories are neat, but currently only a Classic Feature (for now?)
	if definition.IsDynamicCategory and (app.IsClassic or app.IsForever) then
		definition.SupportsDynamicCategory = true;
		if definition.DynamicCategoryHeader then
			app.AddEventHandler("OnDataCached", function(categories)
				-- (one which isn't activated is a lazy row in the same place)
				local lazy = not IsDynamicCategoryEnabled(suffix) or nil;
				local category = categories.Professions;
				if category then
					for i,group in ipairs(category.g) do
						if group.requireSkill == definition.DynamicProfessionID then
							local recipesList = app.CreateDynamicCategory(suffix);
							recipesList.lazy = lazy;
							recipesList.ownName = true;
							recipesList.requireSkill = group.requireSkill;
							recipesList.IgnoreBuildRequests = true;
							recipesList.name = L.ALL_RECIPES;
							recipesList.icon = 134939;
							recipesList.parent = group;
							local g = group.g;
							if not g then
								g = {};
								group.g = g;
							end
							tinsert(g, 1, recipesList);
						end
					end
				end
			end);
		else
			app.AddEventHandler("OnBuildDataCache", function(categories)
				-- (one which isn't activated is a lazy row instead, see Modules/DynamicCategories)
				if not IsDynamicCategoryEnabled(suffix) then return; end
				categories["Dynamic" .. suffix] = app.CreateDynamicCategory(suffix, {
					SortPriority = 100,
					sourceIgnored = 1
				});
			end);
		end
	end

	definition.SettingsName = definition.SettingsName or GetLocalizedWindowName(suffix) or suffix
	if definition.Preload then
		-- This window still needs to be loaded right away
		return app:GetWindow(suffix);
	end

	SetupCommandsForDefinition(definition)
end
-- Extension addons whose window is now built into ATT, by the suffix of the built-in window.
-- If one is still installed, its window and commands are skipped so they don't replace ATT's.
local BuiltInAddonWindows = {
	["ATT-Window-Battle-Pets"] = "Battle Pets",
};
function app:CreateWindowForAddon(addonName, definition)
	local builtInSuffix = BuiltInAddonWindows[addonName];
	if builtInSuffix then
		-- Note: rawget avoids the Localization table's MISSING LOCALE fallback until the string is exported
		local text = rawget(L, "ADDON_NOW_BUILT_IN") or "%s is now built into ATT. You can disable or uninstall it.";
		-- wait until ATT is ready, plus a few seconds, so the other login messages don't bury it
		app.AddEventHandler("OnReady", function()
			C_Timer.After(3, function()
				app.print(text:format(addonName));
			end);
		end);
		return;
	end
	local title = GetAddOnMetadata(addonName, "Title");
	if title then
		local titleSplit = { (":"):split(title) };
		definition.Title = titleSplit[#titleSplit]:trim();
	end
	definition.Notes = GetAddOnMetadata(addonName, "Notes");
	definition.IconTexture = GetAddOnMetadata(addonName, "IconTexture");
	local cmdStr = GetAddOnMetadata(addonName, "X-Commands");
	if cmdStr then
		local commands = definition.Commands;
		if not commands then
			commands = {};
			definition.Commands = commands;
		end
		for i,cmd in ipairs({(","):split(cmdStr)}) do
			commands[#commands+1] = cmd:trim()
		end
	end
	return app:CreateWindow(GetAddOnMetadata(addonName, "X-Suffix") or addonName, definition);
end
function app:GetWindow(suffix, passive)
	return app.Windows[suffix] or (not passive and BuildWindow(suffix))
end

-- Dynamic Popouts for Quest Chains and other Groups
local OnInitForPopout;
function app:CreateMiniListForGroup(group)

	-- This re-directs basic Criteria popouts to instead popout their Achievement
	local achievementID = not (group.providers or group.cost) and group.achievementID;
	if achievementID and group.criteriaID then
		group = app.SearchForObject("achievementID", achievementID, "key") or group
	end

	-- This re-directs Objective popouts to instead popout their Quest
	local questID, parent = group.questID, group.parent;
	if questID and parent and parent.questID == questID then
		group = parent;
	elseif questID and group.key == "objectiveID" then
		-- an Objective listed under something else (e.g. under the creature it asks you to kill)
		group = app.SearchForObject("questID", questID, "key") or group;
	end

	-- Pop Out Functionality! :O
	local suffix = app.GenerateSourceHash(group)
	local popout = app:GetWindow(suffix, true)
	-- we've already got this specific window, so toggle it instead of trying to create again
	if popout then
		popout:Toggle()
		return
	end

	popout = app:CreateWindow(suffix, {
		AllowCompleteSound = true,
		--Debugging = true,
		Preload = true,
		Defaults = {
			visible = true,
		},
		OnInit = function(self)
			OnInitForPopout(self, (group.OnPopout and group:OnPopout()) or group)
			self:AssignChildren();

			-- always expand all groups on initial creation if enabled
			if app.Settings:GetTooltipSetting("Expand:MiniList") then
				self:ExpandData(true);
			end
			self:Update(true);
		end,
		OnShow = ReclaimSettingsForWindow,
		OnHide = ClearSettingsForWindow,
		OnLoad = function(self, settings)
			self.dynamic = true;
			settings.dynamic = true;
			settings.sourcePath = self.Suffix;

			-- This might be something we can rebuild
			local key = group.key;
			if key then
				settings.key = key;
				settings.id = group[key];
			end
		end,
		OnSave = function(self, settings)
			if not settings.visible then
				ClearSettingsForWindow(self);
			end
		end,
	});
	popout:SetVisible(true);
end
function app:CreateMiniListFromSource(key, id, sourcePath)
	-- If we provided the original source path, then we can find the exact element to popout.
	if sourcePath then
		local hashes = { (">"):split(sourcePath) };
		local ref = app.SearchForSourcePath(app:GetDatabaseRoot().g, hashes, 2, #hashes);
		if ref then
			app:CreateMiniListForGroup(ref);
			return;
		end
	end

	-- Without this it can't be recovered. :(
	if key and id then
		if sourcePath then
			-- Try to find an exact match.
			local searchResults = app.SearchForField(key, id);
			if #searchResults > 0 then
				for i,ref in ipairs(searchResults) do
					if app.GenerateSourceHash(ref) == sourcePath then
						app:CreateMiniListForGroup(ref);
						return;
					end
				end
			end
		end

		-- Search for the Link in the database
		local cmd = key .. ":" .. id;
		local ref = app.GetCachedSearchResults(app.SearchForLink, cmd);
		if ref then
			app:CreateMiniListForGroup(ref);
			return;
		end

		-- Search for the field/value pair everywhere in the DB.
		local t = {};
		app:BuildFlatSearchResponse(app:GetDatabaseRoot().g, key, id, t);
		if t and #t > 0 then
			local ref = #t == 1 and t[1] or app.CloneClassInstance({ hash = key .. id, key = key, [key] = id, g = t });
			if ref then
				app:CreateMiniListForGroup(ref);
				return;
			end
		end
	end
end
app.CreatePopoutForSearch = function(search)
	if search:match("^expansion:?") and not app.Debugging then	-- Keep expansion search only when debugging
		app.print("Expansion command is deprecated. Please use the Added With Patch command instead. Example: \"/att awp tww\"")
		return
	end
	-- Performs a search for ATT content, then opens the single result in a new popout window
	app.SetSkipLevel(2)
	local group = app.GetCachedSearchResults(app.SearchForLink, search, nil, {SkipFill=true,IgnoreCache=true})
	app.SetSkipLevel(0)
	-- make sure it's 'something' returned from the search before throwing it into a window
	if group then
		if group.criteriaID and not group.achievementID then
			app.print("Unsourced Criteria",group.criteriaID,"Use /att criteriaID:achievementID to view unsourced Criteria info")
			return true
		end
		if group.link or group.name or group.text or group.key then
			-- if it's a specific item link, then make sure that link is forced in the resulting group
			app.ImportRawLink(group, search)
			app:CreateMiniListForGroup(group)
			return true
		end
	end
end

OnInitForPopout = function(self, group)
	if not group or type(group) ~= "table" then
		app.PrintDebug("OnInitForPopout received invalid group",self.Suffix,tostring(group))
		return
	end
	-- being a search result means it has already received certain processing
	if not group.isBaseSearchResult then
		local skipFull = app.GetRelativeValue(group, "skipFull")
		-- clone/search initially so as to not let popout operations modify the source data
		group = app.__CreateObject(group);
		self:SetData(group);
		group.visible = true;
		group.skipFull = skipFull

		-- make a search for this group if it is an item/currency/achievement and not already a container for things
		local key = group.key;
		if not group.g and not group.criteriaID and app.ThingKeys[key] then
			local cmd = group.link or key .. ":" .. group[key];
			app.SetSkipLevel(2);
			local groupSearch = app.GetCachedSearchResults(app.SearchForLink, cmd, nil, {SkipFill=true,IgnoreCache=true});
			app.SetSkipLevel(0);
			app.MergeProperties(group, groupSearch, true)
			group.g = groupSearch.g
		end
	else
		self:SetData(group);
	end
	group.indent = 0;

	app.HandleEvent("OnNewPopoutGroup", self.data)
	-- Sort any content added to the Popout data by the Global sort (not for popped out difficulty groups)
	-- 'skipPopoutSort': the group's content is already in the order it should show (sorting very large lists lags)
	if not (self.data.difficultyID or self.data.instanceID or self.data.skipPopoutSort) then
		app.Sort(self.data.g, app.SortDefaults.Global)
	end

	-- Adjust some update/redraw logic if this is a Quest Chain window
	if self.isQuestChain then
		-- A Quest Chain shows what this character has done, whatever the Account-Wide Quests and Quests settings are.
		-- The settings are swapped while the window works out its groups (Update) and while it draws its rows (Redraw).
		-- A Refresh draws its rows through Redraw, so it needs no swap of its own.
		local function WithQuestChainSettings(method)
			return function(self, ...)
				local Settings = app.Settings
				local oldQuestAccountWide = Settings.AccountWide.Quests;
				local oldQuestCollection = Settings.Collectibles.Quests;
				Settings.Collectibles.Quests = true;
				Settings.AccountWide.Quests = false;
				local result = method(self, ...);
				Settings.Collectibles.Quests = oldQuestCollection;
				Settings.AccountWide.Quests = oldQuestAccountWide;
				return result;
			end
		end
		self.Update = WithQuestChainSettings(self.Update);
		self.Redraw = WithQuestChainSettings(self.Redraw);
		-- Populate the Quest Rewards
		-- think this causes quest popouts to somehow break...
		-- app.TryPopulateQuestRewards(group)
	else
		-- Non-Quest Chains should filter for Timerunning
		local oldDefaultUpdate = self.DefaultUpdate;
		self.DefaultUpdate = function(self, ...)
			-- Add Timerunning filter to the popout
			self.Filters = app.Settings:GetTooltipSetting("Filter:MiniList:Timerunning") and { Timerunning = true } or nil
			oldDefaultUpdate(self, ...);
		end
	end
end

-- Dynamic Search Function Templates
-- TODO: Move this to a Search Module
local table_concat
	= table.concat
local api = {};
FieldDefaults.SearchAPI = api;
-- The Awaited Window (see there)
FieldDefaults.IsAwaited = IsWindowAwaited;
FieldDefaults.AwaitUpdate = AwaitWindowUpdate;

-- Search Filter Function Templates
-- This table stores uniquely keyed filter functions and allows users
-- to reuse filter functions without needing to create additional ones
-- for the same combination of class types. This will ensure the speed
-- of code generation and prevent explosive memory use by similar logic.
local SearchFiltersByClassTypes = {};
local BaseSearchFilterMetatable = {
	__index = function(t, __type)
		if __type then t[__type] = false; end
		return false;
	end,
};
local function BuildSearchFilterForClassTypes(classTypesKey, classTypes)
	local searchFilter = SearchFiltersByClassTypes[classTypesKey];
	if not searchFilter then
		local filter = {};
		for i,__type in pairs(classTypes) do filter[__type] = true; end
		local FilterByClassType = setmetatable(filter, BaseSearchFilterMetatable);
		searchFilter = function(t) return FilterByClassType[t.__type]; end
		SearchFiltersByClassTypes[classTypesKey] = searchFilter;
	end
	return searchFilter;
end
api.BuildSearchFilterForClassTypes = BuildSearchFilterForClassTypes;

-- Categorized Search Function Templates
-- This table stores uniquely keyed search functions that looks first for
-- specified class types (__type keyed) and additionally filters results
-- by a unique key on the instances of those results to build an OnUpdate function.
-- This specific function builds a categorized hierarchy lookup for a dynamic category.
local CategorizedSearchFunctionsByClassTypes = {};
local CategorizedRelativeFields = { "u", "phase", "e", "awp", "rwp", "r", "c", "coords", "maps" };
local CategoryByRelativeFields = {
	-- Look for specific tags first, a PvP item will display as "vendor" or "achievement" instead, which isn't correct.
	{ "pvp", function(o) return app.HeaderConstants.PVP; end },

	-- Root Categories
	{ "RootCategory",
		function(o, value, categories)
			local rootCategory = app.GetRelativeGroup(o, "RootCategory", true);
			local hash = rootCategory.headerID or rootCategory.hash;
			local category = categories[hash];
			if not category then
				category = app.CloneClassInstance(rootCategory, true);
				category.g = {};
				categories[hash] = category;
			end
			return hash;
		end
	},

	-- Keys
	{ "achievementID", function(o) return app.HeaderConstants.ACHIEVEMENTS; end },
	{ "instanceID", function(o) return "raid"; end },	-- Determine if we want to split by raid and/or dungeon
	{ "headerID",
		function(o, value, categories)
			if value == app.HeaderConstants.VENDORS or value == app.HeaderConstants.QUESTS or value == app.HeaderConstants.FACTIONS then
				return value;
			end
			if value == app.HeaderConstants.COMMON_BOSS_DROPS or value == app.HeaderConstants.RARES then
				return app.HeaderConstants.DROPS;
			end
			local group = app.GetRelativeGroup(o, "headerID", true);
			if group and group.type then
				local parentGroup = group.parent;
				if parentGroup and parentGroup.headerID and not parentGroup.type then
					return parentGroup.headerID;
				end
				if group.type == "fa" then
					return app.HeaderConstants.FACTIONS;
				elseif group.type == "a" then
					return app.HeaderConstants.ACHIEVEMENTS;
				elseif app.GetRelativeField(o, "headerID", app.HeaderConstants.QUESTS) then
					return app.HeaderConstants.QUESTS;
				--else
				--	print(group.type);
				end
				local hash = group.hash;
				local category = categories[hash];
				if not category then
					local clone = {};
					for key,value in pairs(group) do
						clone[key] = value;
					end
					category = app.CreateHeader(group[group.key], clone);
					category.g = {};
					categories[hash] = category;
				end
				return hash;
			end
			return value;
		end
	},
	{ "questID", function(o) return app.HeaderConstants.QUESTS; end },
};
local function AssignCategoryForResult(self, categories, result)
	-- Cache the original object for the result in the hierarchy.
	local o = result.__o;
	--[[
	for _,field in ipairs(CategorizedRelativeFields) do
		if not rawget(result, field) then
			result[field] = app.GetRelativeValue(o, field);
		end
	end
	if not o.sourceQuests then
		local questID = app.GetRelativeValue(o, "questID");
		if questID then
			if not result.sourceQuests then
				result.sourceQuests = {};
			end
			if not app.contains(result.sourceQuests, questID) then
				result.sourceQuests[#result.sourceQuests+1] = questID
			end
		else
			local sourceQuests = app.GetRelativeValue(o, "sourceQuests");
			if sourceQuests then
				if not result.sourceQuests then
					result.sourceQuests = {};
					for k,questID in ipairs(sourceQuests) do
						result.sourceQuests[#result.sourceQuests+1] = questID
					end
				else
					for k,questID in ipairs(sourceQuests) do
						if not app.contains(result.sourceQuests, questID) then
							result.sourceQuests[#result.sourceQuests+1] = questID
						end
					end
				end
			end
		end
	end
	]]--


	-- Find the first category type that fits our search result
	local categoryType;
	for i,dataSet in ipairs(CategoryByRelativeFields) do
		local value = app.GetRelativeValue(o, dataSet[1]);
		if value then
			value = dataSet[2](o, value, categories, self);
			if value then
				categoryType = value;
				break;
			end
		end
	end
	if not categoryType then
		print("FAILED TO FIND CATEGORY TYPE", o.text);
		categoryType = app.HeaderConstants.DROPS;
	end

	-- Determine the type of category to put the thing into.
	local category = categories[categoryType];
	if not category then
		if categoryType == "raid" then
			category = app.CreateRawText(GROUP_FINDER, {
				icon = app.asset("Category_D&R"),
			});
		elseif type(categoryType) == "number" then
			category = app.CreateCustomHeader(categoryType);
		else
			print("Unhandled Category Type", categoryType);
		end
		if not categories[categoryType] then
			categories[categoryType] = category;
			category.g = {};
		end
	end
	tinsert((category or self).g, result);
	return result;
end
local function BuildCategorizedSearchFunctionForClassTypes(key, fallbackText, ...)
	local classTypes = {...};
	local classTypesKey = table_concat(classTypes, "");
	local uniqueKey = key .. classTypesKey;
	local OnUpdate = CategorizedSearchFunctionsByClassTypes[uniqueKey];
	if not OnUpdate then
		local SearchForClassTypes = BuildSearchFilterForClassTypes(classTypesKey, classTypes);
		OnUpdate = function(data)
			local g = data.g;
			if #g < 1 then
				local results = {};
				app:BuildFlatSearchFilteredResponse(app:GetDatabaseRoot().g, SearchForClassTypes, results);
				local headers, resultsByKey = {}, {};
				for i,result in pairs(results) do
					local id = result[key];
					if id then
						if not resultsByKey[id] then
							resultsByKey[id] = { result };
						else tinsert(resultsByKey[id], result); end
					end
				end

				-- If this object previously had categories, clear them out for reuse.
				local categories = data.categories;
				if categories then
					for key,category in pairs(categories) do
						wipe(category.g);
					end
				else
					categories = {};
					data.categories = categories;
				end

				-- For each of the results, find the most accessible one and then assign it to a category.
				for i,searchResults in pairs(resultsByKey) do
					app.Sort(searchResults, app.SortDefaults.Accessibility);
					local __o = searchResults[1];	-- This will be marked as the original source object for future popouts
					local o = app.CloneClassInstance(__o);
					o.sourceParent = __o.parent;
					o.__o = __o;
					AssignCategoryForResult(data, categories, o);
				end
				for key,category in pairs(categories) do
					data.g[#data.g+1] = category
					category.SortType = "name";
					category.parent = data;
				end
				data.SortType = "name";
				if #g < 1 then
					tinsert(g, app.CreateRawText(fallbackText or UNKNOWN, {
						OnUpdate = app.AlwaysShowUpdate,
						IgnorePopouts = true
					}));
				end
				app.AssignChildren(data);
			end
		end
		CategorizedSearchFunctionsByClassTypes[uniqueKey] = OnUpdate;
	end
	return OnUpdate;
end
api.BuildCategorizedSearchFunctionForClassTypes = BuildCategorizedSearchFunctionForClassTypes;

-- Flat Search Function Templates
-- This specific function builds a flat hierarchy lookup for a dynamic category.
local FlatSearchFunctionsByClassTypes = {};
local function BuildFlatSearchFunctionForClassTypes(key, fallbackText, ...)
	local classTypes = {...};
	local classTypesKey = table_concat(classTypes, "");
	local uniqueKey = key .. classTypesKey;
	local OnUpdate = FlatSearchFunctionsByClassTypes[uniqueKey];
	if not OnUpdate then
		local SearchForClassTypes = BuildSearchFilterForClassTypes(classTypesKey, classTypes);
		OnUpdate = function(data)
			local g = data.g;
			if #g < 1 then
				local results = {};
				app:BuildFlatSearchFilteredResponse(app:GetDatabaseRoot().g, SearchForClassTypes, results);
				local headers, resultsByKey = {}, {};
				for i,result in pairs(results) do
					local id = result[key];
					if id then
						if not resultsByKey[id] then
							resultsByKey[id] = { result };
						else tinsert(resultsByKey[id], result); end
					end
				end
				for i,searchResults in pairs(resultsByKey) do
					app.Sort(searchResults, app.SortDefaults.Accessibility);
					local __o = searchResults[1];	-- This will be marked as the original source object for future popouts
					local o = app.CloneClassInstance(__o);
					o.sourceParent = __o.parent;
					o.__o = __o;
					g[#g+1] = o
				end
				if #g < 1 then
					tinsert(g, app.CreateRawText(fallbackText or UNKNOWN, {
						OnUpdate = app.AlwaysShowUpdate,
						IgnorePopouts = true
					}));
				end
				app.AssignChildren(data);
				data.SortType = "name";
			end
		end
		FlatSearchFunctionsByClassTypes[uniqueKey] = OnUpdate;
	end
	return OnUpdate;
end
api.BuildFlatSearchFunctionForClassTypes = BuildFlatSearchFunctionForClassTypes;

-- Helper Function for Generating Both Search Function Templates
api.BuildCategorizedAndFlatSearchFunctionsForClassTypes = function(self, key, fallbackText, ...)
	self.OnUpdateCategorized = BuildCategorizedSearchFunctionForClassTypes(key, fallbackText, ...);
	self.OnUpdateFlat = BuildFlatSearchFunctionForClassTypes(key, fallbackText, ...);
end

-- Field Search Function Templates
-- The same two lists as above for the Things which have the field 'key', taken from the field cache instead of a
-- search through the whole database for class types. One row for each ID, or for each value 'groupBy' returns for a
-- source (the ranks of an Azerite Essence are Things of their own with the same ID)
-- Only what is in the database itself: not what is in Never Implemented, Unsorted or the other hidden lists, which
-- are cached as well
local function CollectSourcesForField(key, groupBy)
	local sourcesByID = {};
	local container = app.GetRawFieldContainer(key);
	if not container then return sourcesByID; end
	local IsInDatabase = app.IsInDatabase;
	local source, id, list, things
	for cacheID,sources in pairs(container) do
		-- The Things themselves, where there are any among what is cached for the ID
		things = nil;
		for i=1,#sources do
			source = sources[i];
			if source.key == key and IsInDatabase(source) then
				if things then things[#things + 1] = source; else things = { source }; end
			end
		end
		if not things then
			-- (a copy: the lists of the cache aren't ours to sort)
			things = {};
			for i=1,#sources do
				source = sources[i];
				if IsInDatabase(source) then things[#things + 1] = source; end
			end
		end
		for i=1,#things do
			source = things[i];
			id = groupBy and groupBy(source) or cacheID;
			if id ~= nil then
				list = sourcesByID[id];
				if list then list[#list + 1] = source; else sourcesByID[id] = { source }; end
			end
		end
	end
	return sourcesByID;
end
-- A copy of the most accessible of the sources, for the list
local function CloneMostAccessibleSource(sources)
	if #sources > 1 then app.Sort(sources, app.SortDefaults.Accessibility); end
	local __o = sources[1];	-- This will be marked as the original source object for future popouts
	local o = app.CloneClassInstance(__o);
	o.sourceParent = __o.parent;
	o.__o = __o;
	return o;
end
local function AddFallbackRow(g, fallbackText)
	if #g < 1 then
		tinsert(g, app.CreateRawText(fallbackText or UNKNOWN, {
			OnUpdate = app.AlwaysShowUpdate,
			IgnorePopouts = true
		}));
	end
end
api.BuildCategorizedAndFlatSearchFunctionsForField = function(self, key, fallbackText, groupBy)
	self.OnUpdateCategorized = function(data)
		local g = data.g;
		if #g < 1 then
			-- If this object previously had categories, clear them out for reuse.
			local categories = data.categories;
			if categories then
				for _,category in pairs(categories) do
					wipe(category.g);
				end
			else
				categories = {};
				data.categories = categories;
			end
			-- (during an Update which is spread over many frames this pauses along with it, see PauseUpdateIfDue.
			-- Nothing is in the list before the end: one which is cancelled meanwhile starts over the next time)
			local PauseIfDue, sincePause = app.PauseUpdateIfDue, 0;
			for _,sources in pairs(CollectSourcesForField(key, groupBy)) do
				AssignCategoryForResult(data, categories, CloneMostAccessibleSource(sources));
				sincePause = sincePause + 1;
				if sincePause >= 16 then
					sincePause = 0;
					if PauseIfDue() then return; end
				end
			end
			for _,category in pairs(categories) do
				g[#g + 1] = category;
				category.SortType = "name";
				category.parent = data;
			end
			data.SortType = "name";
			AddFallbackRow(g, fallbackText);
			app.AssignChildren(data);
		end
	end
	self.OnUpdateFlat = function(data)
		if #data.g < 1 then
			local g = {};
			local PauseIfDue, sincePause = app.PauseUpdateIfDue, 0;
			for _,sources in pairs(CollectSourcesForField(key, groupBy)) do
				g[#g + 1] = CloneMostAccessibleSource(sources);
				sincePause = sincePause + 1;
				if sincePause >= 16 then
					sincePause = 0;
					if PauseIfDue() then return; end
				end
			end
			data.g = g;
			AddFallbackRow(g, fallbackText);
			app.AssignChildren(data);
			data.SortType = "name";
		end
	end
end


-- Dynamic Categories (Delayed)
local DynamicCategoryHeaders = {
	{ id = "achievementID", name = ACHIEVEMENTS, icon = app.asset("Category_Achievements") },
	{ id = "sourceID", name = L.APPEARANCES, icon = 135276 },
	{ id = "speciesID", name = AUCTION_CATEGORY_BATTLE_PETS, icon = app.asset("Category_PetJournal") },
	{ id = "characterUnlock", name = CHARACTER .. " " .. UNLOCK .. "s", icon = app.asset("Category_ItemSets") },
	{ id = "currencyID", name = CURRENCY, icon = app.asset("Interface_Vendor") },
	{ id = "explorationID", name = L.EXPLORATION, icon = app.asset("Category_Exploration") },
	{ id = "factionID", name = L.FACTIONS, icon = app.asset("Category_Factions") },
	{ id = "flightpathID", name = L.FLIGHT_PATHS, icon = app.asset("Category_FlightPaths") },
	{ id = "mountID", name = MOUNTS, icon = app.asset("Category_Mounts") },
	{ id = "questID", name = TRACKER_HEADER_QUESTS, icon = app.asset("Interface_Quest_header") },
	{ id = "recipeID", name = AUCTION_CATEGORY_RECIPES, icon = app.asset("Category_Professions") },
	{ id = "titleID", name = PAPERDOLL_SIDEBAR_TITLES, icon = app.asset("Category_Titles") },
	{ id = "toyID", name = TOY_BOX, icon = app.asset("Category_ToyBox") },
};
app.AddDynamicCategoryHeader = function(header)
	DynamicCategoryHeaders[#DynamicCategoryHeaders+1] = header
end
local TypeGroupOverridesForDynamicCategoryHeader = {
	visible = true
};
local function OnUpdateForDynamicCategoryHeader(t)
	-- nothing to show so don't be visible
	if not t.g or #t.g == 0 then
		return
	end
	local o
	for i=#t.g,1,-1 do
		o = t.g[i]
		if o.__empty then
			tremove(t.g, i)
		end
	end
	if #t.g == 0 then
		return
	end
	t.progress = 0;
	t.total = 0;
	t.visible = true
	return true
end
local function CreateTypeGroupsForHeader(header, searchResults)
	-- TODO: professions would be more complex since it's so many sub-groups to organize
	-- maybe just simpler to look for the 'requireSkill' field and put all those results into one 'Professions' group?
	-- app.PrintDebug("Creating type group header",header.name, header.id, searchResults and #searchResults)
	local results = {};
	app:BuildFlatSearchResponseForField(searchResults, header.id, results);
	--app:BuildTargettedSearchResponse(searchResults, header.id, nil, {g=true})
	-- app.PrintDebug("Found",#data,"search groups for",header.id)
	if #results == 0 then
		header.__empty = true
	else
		local g = {};
		app.MergeObjects(g, results);
		header.g = g;
		app.AssignChildren(header)
	end
	app.DirectGroupUpdate(header)
	return header
end
api.BuildDynamicCategorySummaryForSearchResults = function(searchResults)
	local g = {};
	local dcsRoot = app.CreateRawText(L.CLICK_TO_CREATE_FORMAT:format(L.DYNAMIC_CATEGORY_LABEL), {
		icon = app.asset("Interface_CreateDynamic"),
		OnUpdate = OnUpdateForDynamicCategoryHeader,
		sourceIgnored = true,
		SortType = "text",
		SortPriority = 99,	-- always appear at the end of a group if sorted
		g = g
	});

	-- Loop through the dynamic headers and insert them into the "g" field of dynamic category
	for _, template in ipairs(DynamicCategoryHeaders) do
		local header = app.CloneClassInstance(app.CreateRawText(template.name, template));
		header.SortType = "name";
		header.parent = dcsRoot
		g[#g + 1] = app.DelayLoadedObject(CreateTypeGroupsForHeader, "text",
			TypeGroupOverridesForDynamicCategoryHeader, header, searchResults)
	end
	return dcsRoot;
end
