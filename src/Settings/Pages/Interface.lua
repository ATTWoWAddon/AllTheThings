local appName, app = ...;
local L, settings = app.L, app.Settings;

-- Settings: Interface Page (the ATT lists; tooltips have their own page)
local child = settings:CreateOptionsPage(L.INTERFACE_PAGE, appName);

-- Only popouts (dynamic windows) can show the Also Available From, Total Cost and Total Reagents headers, so only they
-- need an update
local function UpdatePopouts()
	for _,window in pairs(app.Windows) do
		if window.dynamic and window:IsVisible() then window:Update(true); end
	end
end

settings.CreateOptionSections(child, {
	{ title = L.WINDOWS_PAGE, options = {
		{ type = "slider", name = "ATTsliderMainListScale", key = "MainListScale", text = L.MAIN_LIST_SLIDER_LABEL, tooltip = L.MAIN_LIST_SCALE_TOOLTIP, min = 0.1, max = 4, step = 0.1, format = "%.2f" },
		{ type = "slider", name = "ATTsliderMiniListScale", key = "MiniListScale", text = L.MINI_LIST_SLIDER_LABEL, tooltip = L.MINI_LIST_SCALE_TOOLTIP, min = 0.1, max = 4, step = 0.1, format = "%.2f" },
		{ type = "slider", name = "ATTsliderInactiveWindowAlpha", key = "InactiveWindowAlpha", advanced = true, text = L.INACTIVE_WINDOW_ALPHA_LABEL, tooltip = L.INACTIVE_WINDOW_ALPHA_TOOLTIP, min = 0.1, max = 1, step = 0.05, format = "%.2f" },
	} },
	{ title = L.INTERFACE_GROUP_ROWS, options = {
		{ type = "check", key = "Adjust:RowIndents", advanced = true, text = L.ADJUST_ROW_INDENTS_CHECKBOX, tooltip = L.ADJUST_ROW_INDENTS_TOOLTIP },
		{ type = "check", key = "IconPortraits", text = L.SHOW_ICON_PORTRAIT_CHECKBOX, tooltip = L.SHOW_ICON_PORTRAIT_CHECKBOX_TOOLTIP },
		{ type = "check", key = "IconPortraitsForQuests", advanced = true, text = L.SHOW_ICON_PORTRAIT_FOR_QUESTS_CHECKBOX, tooltip = L.SHOW_ICON_PORTRAIT_FOR_QUESTS_CHECKBOX_TOOLTIP, indent = 1, requires = { "IconPortraits" } },
		{ type = "check", key = "Models", text = L.SHOW_MODELS_CHECKBOX, tooltip = L.SHOW_MODELS_CHECKBOX_TOOLTIP },
	} },
	{ title = L.INTERFACE_GROUP_PROGRESS, options = {
		{ type = "check", key = "Show:Remaining", advanced = true, text = L.SHOW_REMAINING_CHECKBOX, tooltip = L.SHOW_REMAINING_CHECKBOX_TOOLTIP },
		{ type = "check", key = "Show:Percentage", text = L.PERCENTAGES_CHECKBOX, tooltip = L.PERCENTAGES_CHECKBOX_TOOLTIP },
		{ type = "slider", name = "ATTsliderPercentagePrecision", key = "Precision", advanced = true, text = L.PRECISION_SLIDER, tooltip = L.PRECISION_SLIDER_TOOLTIP, min = 0, max = 8, step = 1, format = "%.0f", indent = 1, requires = { "Show:Percentage" } },
	} },
	{ title = L.INTERFACE_GROUP_EXPANDING, options = {
		{ type = "check", key = "Expand:MiniList", text = L.EXPAND_MINILIST_CHECKBOX, tooltip = L.EXPAND_MINILIST_CHECKBOX_TOOLTIP },
		{ type = "check", key = "Expand:Achievements", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_ACHIEVEMENTS_CHECKBOX") or "Expand Achievements", tooltip = rawget(L, "EXPAND_ACHIEVEMENTS_CHECKBOX_TOOLTIP") or "Enable this option to expand the Achievements header with the rest of the Mini List." },
		{ type = "check", key = "Expand:BattlePets", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_BATTLE_PETS_CHECKBOX") or "Expand Battle Pets", tooltip = rawget(L, "EXPAND_BATTLE_PETS_CHECKBOX_TOOLTIP") or "Enable this option to expand the Battle Pets and Pet Battles headers with the rest of the Mini List." },
		{ type = "check", key = "Expand:CommonBossDrops", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_COMMON_BOSS_DROPS_CHECKBOX") or "Expand Common Boss Drops", tooltip = rawget(L, "EXPAND_COMMON_BOSS_DROPS_CHECKBOX_TOOLTIP") or "Enable this option to expand the Common Boss Drops header (loot shared by several bosses) with the rest of the Mini List." },
		{ type = "check", key = "Expand:Exploration", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_EXPLORATION_CHECKBOX") or "Expand Exploration", tooltip = rawget(L, "EXPAND_EXPLORATION_CHECKBOX_TOOLTIP") or "Enable this option to expand the Exploration header with the rest of the Mini List." },
		{ type = "check", key = "Expand:Factions", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_FACTIONS_CHECKBOX") or "Expand Factions", tooltip = rawget(L, "EXPAND_FACTIONS_CHECKBOX_TOOLTIP") or "Enable this option to expand the Factions header with the rest of the Mini List." },
		{ type = "check", key = "Expand:Holidays", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_HOLIDAYS_CHECKBOX") or "Expand Holidays", tooltip = rawget(L, "EXPAND_HOLIDAYS_CHECKBOX_TOOLTIP") or "Enable this option to expand the Holidays header with the rest of the Mini List." },
		{ type = "check", key = "Expand:Professions", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_PROFESSIONS_CHECKBOX") or "Expand Professions", tooltip = rawget(L, "EXPAND_PROFESSIONS_CHECKBOX_TOOLTIP") or "Enable this option to expand the Professions header with the rest of the Mini List." },
		{ type = "check", key = "Expand:Quests", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_QUESTS_CHECKBOX") or "Expand Quests", tooltip = rawget(L, "EXPAND_QUESTS_CHECKBOX_TOOLTIP") or "Enable this option to expand the Quests header with the rest of the Mini List." },
		{ type = "check", key = "Expand:Rares", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_RARES_CHECKBOX") or "Expand Rares", tooltip = rawget(L, "EXPAND_RARES_CHECKBOX_TOOLTIP") or "Enable this option to expand the Rares header with the rest of the Mini List." },
		{ type = "check", key = "Expand:Vendors", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_VENDORS_CHECKBOX") or "Expand Vendors", tooltip = rawget(L, "EXPAND_VENDORS_CHECKBOX_TOOLTIP") or "Enable this option to expand the Vendors header with the rest of the Mini List." },
		{ type = "check", key = "Expand:ZoneDrops", indent = 1, requires = { "Expand:MiniList" }, text = rawget(L, "EXPAND_ZONE_DROPS_CHECKBOX") or "Expand Zone Drops", tooltip = rawget(L, "EXPAND_ZONE_DROPS_CHECKBOX_TOOLTIP") or "Enable this option to expand the Zone Drops header with the rest of the Mini List." },
		{ type = "check", key = "Expand:Difficulty", text = L.EXPAND_DIFFICULTY_CHECKBOX, tooltip = L.EXPAND_DIFFICULTY_CHECKBOX_TOOLTIP },
		{ type = "check", key = "MiniList:MergeRemoteZones", text = rawget(L, "MERGE_REMOTE_ZONES_CHECKBOX") or "Merge Remote Zones", tooltip = rawget(L, "MERGE_REMOTE_ZONES_CHECKBOX_TOOLTIP") or "Enable this option to list the Things of other zones that show in your Mini List under its own headers (Quests, Factions, ...) instead of a separate Remote Zones header.", OnChanged = function() app.LocationTrigger(true); end },
		{ type = "check", key = "MiniList:MergeInstances", text = rawget(L, "MERGE_INSTANCES_CHECKBOX") or "Merge Dungeons & Raids", tooltip = rawget(L, "MERGE_INSTANCES_CHECKBOX_TOOLTIP") or "Enable this option to list the Things of dungeons and raids that show in your Mini List outside of them under its own headers (Quests, Zone Drops, ...) instead of under Dungeons & Raids and the instance.", OnChanged = function() app.LocationTrigger(true); end },
		{ type = "check", key = "WorldQuestsList:Currencies", advanced = true, text = L.FILL_DYNAMIC_QUESTS_CHECKBOX, tooltip = L.FILL_DYNAMIC_QUESTS_CHECKBOX_TOOLTIP },
		{ type = "dropdown", key = "QuestChain:Layout", advanced = true, OnChanged = function() if app.RebuildQuestChains then app.RebuildQuestChains() end end, text = rawget(L, "QUEST_CHAIN_LAYOUT") or "Quest Chains", tooltip = rawget(L, "QUEST_CHAIN_LAYOUT_TOOLTIP") or "How a popout of a quest shows its quest chain.\n\nFlat: every quest of the chain in the order it is played, then what completing it leads to.\nNested: the quest's requirements nested under it, the earliest the deepest.\nUpon Completion: the earliest quest first, each next step nested under the one before it.", width = 140, labelWidth = 100, choices = {
			{ value = "flat", text = rawget(L, "QUEST_CHAIN_LAYOUT_FLAT") or "Flat" },
			{ value = "nested", text = rawget(L, "QUEST_CHAIN_LAYOUT_NESTED") or "Nested" },
			{ value = "upon", text = rawget(L, "QUEST_CHAIN_LAYOUT_UPON") or "Upon Completion" },
		} },
		{ type = "check", key = "Popout:AvailableFrom", advanced = true, text = L.POPOUT_AVAILABLE_FROM_CHECKBOX, tooltip = L.POPOUT_AVAILABLE_FROM_CHECKBOX_TOOLTIP, OnChanged = UpdatePopouts },
		{ type = "check", key = "Popout:Totals", text = rawget(L, "POPOUT_TOTALS_CHECKBOX") or "Show Total Cost & Reagents", tooltip = rawget(L, "POPOUT_TOTALS_CHECKBOX_TOOLTIP") or "Enable this option if you want popouts to list the Total Cost and Total Reagents of everything in them.\n\nThis does not affect the Cost of the Thing itself.", OnChanged = UpdatePopouts },
		{ type = "check", key = "Sort:Progress", advanced = true, text = L.SORT_BY_PROGRESS_CHECKBOX, tooltip = L.SORT_BY_PROGRESS_CHECKBOX_TOOLTIP },
		-- (the Dynamic Categories style is on the Windows page, next to the layout of each window)
	} },
},
-- Preview: a fixed sample of a list.
{ preview = L.PREVIEW_LABEL, Update = function(preview)
	local function Get(key) return settings:GetTooltipSetting(key); end
	local GetProgressColorText = app.Modules.Color.GetProgressColorText;
	-- Indents grow with the depth of the rows above when they aren't adjusted
	local base = Get("Adjust:RowIndents") and 0 or 2;
	local expandAll, expandDifficulty = Get("Expand:MiniList"), Get("Expand:Difficulty");
	local portrait = Get("IconPortraits") and "player" or nil;
	local questPortrait = portrait and Get("IconPortraitsForQuests") and "player" or nil;
	local missing = app.GetCollectionIcon(false);

	preview:AddLine(L.PREVIEW_ZONE, GetProgressColorText(60, 100), { icon = "Interface\\Icons\\INV_Misc_Map_01" });
	preview:AddLine(L.PREVIEW_CREATURE, GetProgressColorText(2, 3), { indent = base + 1, portrait = portrait, icon = "Interface\\Icons\\INV_Misc_Head_Human_01" });
	preview:AddLine(L.PREVIEW_QUEST, GetProgressColorText(0, 2), { indent = base + 1, portrait = questPortrait, icon = "Interface\\GossipFrame\\AvailableQuestIcon" });
	if expandAll then
		preview:AddLine(L.PREVIEW_REWARD:format(1), missing, { indent = base + 2, icon = "Interface\\Icons\\INV_Misc_Bag_10" });
	end
	-- Only the difficulty you're in is expanded when that's enabled
	preview:AddLine(PLAYER_DIFFICULTY1 or "Normal", GetProgressColorText(4, 8), { indent = base + 1, icon = "Interface\\Icons\\INV_Misc_Key_03" });
	if expandAll or expandDifficulty then
		preview:AddLine(L.PREVIEW_REWARD:format(2), missing, { indent = base + 2, icon = "Interface\\Icons\\INV_Misc_Bag_10" });
	end
	preview:AddLine(PLAYER_DIFFICULTY2 or "Heroic", GetProgressColorText(0, 8), { indent = base + 1, icon = "Interface\\Icons\\INV_Misc_Key_04" });
	if expandAll and not expandDifficulty then
		preview:AddLine(L.PREVIEW_REWARD:format(3), missing, { indent = base + 2, icon = "Interface\\Icons\\INV_Misc_Bag_10" });
	end
	-- Things of other zones and of dungeons or raids: under their own headers, or merged into this zone's
	local function HeaderText(name, fallback)
		local id = rawget(app.HeaderConstants, name);
		local header = id and app.CreateCustomHeader(id);
		return header and header.name or fallback;
	end
	local remoteQuest = rawget(L, "PREVIEW_REMOTE_QUEST") or "Remote Quest";
	if Get("MiniList:MergeRemoteZones") then
		preview:AddLine(remoteQuest, GetProgressColorText(0, 1), { indent = base + 1, portrait = questPortrait, icon = "Interface\\GossipFrame\\AvailableQuestIcon" });
	else
		preview:AddLine(HeaderText("REMOTE_ZONES", "Remote Zones"), GetProgressColorText(0, 1), { indent = base + 1, icon = app.IsTBC and "Interface\\Icons\\INV_Misc_Map_01" or "Interface\\Icons\\INV_Misc_Map02" });
		preview:AddLine(remoteQuest, GetProgressColorText(0, 1), { indent = base + 2, portrait = questPortrait, icon = "Interface\\GossipFrame\\AvailableQuestIcon" });
	end
	local dungeonQuest = rawget(L, "PREVIEW_DUNGEON_QUEST") or "Dungeon Quest";
	if Get("MiniList:MergeInstances") then
		preview:AddLine(dungeonQuest, GetProgressColorText(0, 1), { indent = base + 1, portrait = questPortrait, icon = "Interface\\GossipFrame\\AvailableQuestIcon" });
	else
		preview:AddLine(HeaderText("DUNGEONS_AND_RAIDS", "Dungeons & Raids"), GetProgressColorText(0, 1), { indent = base + 1, icon = "Interface\\Icons\\INV_Misc_Key_03" });
		preview:AddLine(rawget(L, "PREVIEW_DUNGEON") or "Sample Dungeon", GetProgressColorText(0, 1), { indent = base + 2, icon = "Interface\\Icons\\INV_Misc_Key_04" });
		preview:AddLine(dungeonQuest, GetProgressColorText(0, 1), { indent = base + 3, portrait = questPortrait, icon = "Interface\\GossipFrame\\AvailableQuestIcon" });
	end
end });
