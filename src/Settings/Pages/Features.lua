local appName, app = ...;
local L, settings = app.L, app.Settings;

-- Settings: Features Page
local child = settings:CreateOptionsPage(L.FEATURES_PAGE, appName)

local function UpdateMinimapButton()
	app.SetMinimapButtonSettings(
		settings:GetTooltipSetting("MinimapButton"),
		settings:GetTooltipSetting("MinimapSize"));
end

-- Cutscenes
local cutsceneSkipper = CreateFrame("Frame");
cutsceneSkipper:SetScript("OnEvent", function(self, event, movieID)
	-- print(self, "OnEvent", event, movieID)
	if settings:GetTooltipSetting("Skip:Cutscenes:SeenOnly") then
		-- Only movies report an ID, so in-engine cinematics always play in this mode.
		if event ~= "PLAY_MOVIE" or not movieID then return end
		local seen = ATTAccountWideData.SeenMovies
		if not seen then
			seen = {}
			ATTAccountWideData.SeenMovies = seen
		end
		-- First viewing on this account: remember it and let it play.
		if not seen[movieID] then
			seen[movieID] = true
			return
		end
	end
	MovieFrame:Hide()
	CinematicFrame_CancelCinematic()
	app.print(RENOWN_LEVEL_UP_SKIP_BUTTON,CINEMATICS)
end)
local function UpdateCutsceneSkipper()
	if settings:GetTooltipSetting("Skip:Cutscenes") then
		cutsceneSkipper:RegisterEvent("PLAY_MOVIE")
		cutsceneSkipper:RegisterEvent("CINEMATIC_START")
	else
		cutsceneSkipper:UnregisterEvent("PLAY_MOVIE")
		cutsceneSkipper:UnregisterEvent("CINEMATIC_START")
	end
end

-- Timerunning
local HasTimerunning = app.IsRetail;
-- TODO: revise with Legion Remix so that Minilist can grab/assign extra filters without needing to be loaded immediately
-- in case someone isn't even using it
local function AddTimerunningToCurrentInstance()
	local active = settings:GetTooltipSetting("Filter:MiniList:Timerunning")
	local minilist = app:GetWindow("MiniList", true)
	if minilist then minilist.Filters = active and { Timerunning = true } or nil end
end
if HasTimerunning then
	app.AddEventHandler("OnLoad", AddTimerunningToCurrentInstance)
end

settings.CreateOptionSections(child, {
	{ title = L.MINIMAP_LABEL, options = {
		{ type = "check", key = "MinimapButton", text = L.MINIMAP_BUTTON_CHECKBOX, tooltip = L.MINIMAP_BUTTON_CHECKBOX_TOOLTIP, OnChanged = UpdateMinimapButton },
		{ type = "slider", name = "ATTsliderMinimapButtonSize", key = "MinimapSize", text = L.MINIMAP_SLIDER, tooltip = L.MINIMAP_SLIDER_TOOLTIP, min = 18, max = 48, step = 1, format = "%.0f", indent = 1, requires = { "MinimapButton" }, OnChanged = UpdateMinimapButton },
		{ type = "check", key = "WorldMapButton", text = L.WORLDMAP_BUTTON_CHECKBOX, tooltip = L.WORLDMAP_BUTTON_CHECKBOX_TOOLTIP },
	} },
	{ title = L.MODULES_LABEL, options = {
		{ type = "check", key = "Skip:Cutscenes", text = L.SKIP_CUTSCENES_CHECKBOX, tooltip = L.SKIP_CUTSCENES_CHECKBOX_TOOLTIP, OnRefresh = UpdateCutsceneSkipper },
		{ type = "check", key = "Skip:Cutscenes:SeenOnly", text = L.SKIP_SEEN_CUTSCENES_ONLY_CHECKBOX, tooltip = L.SKIP_SEEN_CUTSCENES_ONLY_CHECKBOX_TOOLTIP, indent = 1, requires = { "Skip:Cutscenes" } },
		HasTimerunning and { type = "check", key = "Filter:MiniList:Timerunning", advanced = true, text = L.FILTER_MINI_LIST_FOR_TIMERUNNING_CHECKBOX, tooltip = L.FILTER_MINI_LIST_FOR_TIMERUNNING_CHECKBOX_TOOLTIP,
			usable = function() return app.Modules.Events.IsTimerunningActive; end,
			OnChanged = function()
				AddTimerunningToCurrentInstance()
				app.LocationTrigger(true)
				-- changing this now needs to update Costs again since they now depend on this Filter
				app.HandleEvent("OnRecalculate_NewSettings")
			end,
		},
		app.IsClassic and { type = "check", key = "Auto:ProfessionList", text = L.AUTO_PROF_LIST_CHECKBOX, tooltip = L.AUTO_PROF_LIST_CHECKBOX_TOOLTIP },
		app.IsClassic and { type = "check", key = "Auto:AuctionList", text = L.AUTO_AUCTION_LIST_CHECKBOX, tooltip = L.AUTO_AUCTION_LIST_CHECKBOX_TOOLTIP,
			OnChanged = function()
				if settings:GetTooltipSetting("Auto:AuctionList") then
					local window = app:GetWindow("Auctions");
					if window then window:UpdatePosition(); end
				end
			end,
		},
		-- Retail and Forever show the Auction Module as a tab on the Auction House, which this hides completely.
		-- Note: rawget avoids the Localization table's MISSING LOCALE fallback (Forever doesn't export these strings yet)
		not app.IsClassic and { type = "check", key = "Show:AuctionTab",
			text = rawget(L, "AUCTION_TAB_CHECKBOX") or "Show the Auction House Module Tab",
			tooltip = rawget(L, "AUCTION_TAB_CHECKBOX_TOOLTIP") or "Enable this option if you want to see the Auction House Module provided with ATT.",
			OnChanged = function()
				local window = app:GetWindow("Auctions", true);
				if window and window.UpdatePosition then window:UpdatePosition(); end
			end,
		},
		-- Retail and Forever show the Profession List as a tab beside the profession window, which can cover other addons' tabs
		not app.IsClassic and { type = "check", key = "Show:ProfessionTab", text = L.PROFESSION_TAB_CHECKBOX, tooltip = L.PROFESSION_TAB_CHECKBOX_TOOLTIP,
			OnChanged = function()
				if app.TradeskillTab then app.TradeskillTab:SetShown(settings:GetTooltipSetting("Show:ProfessionTab") and true or false); end
			end,
		},
		-- ATT removes its TomTom waypoints once every Thing plotted at them is done; this keeps them instead
		-- Note: rawget avoids the Localization table's MISSING LOCALE fallback until the strings are exported
		{ type = "check", key = "Waypoints:AutoRemove",
			text = rawget(L, "WAYPOINTS_AUTO_REMOVE_CHECKBOX") or "Remove Completed Waypoints",
			tooltip = rawget(L, "WAYPOINTS_AUTO_REMOVE_CHECKBOX_TOOLTIP") or "Enable this option to have ATT remove the TomTom waypoints it plotted once everything at that waypoint is done or collected.\n\nDisable it to keep your waypoints until you remove them yourself.",
		},
	} },
	{ title = rawget(L, "MACROS_LABEL") or "Macros", options = {
		-- Note: rawget avoids the Localization table's MISSING LOCALE fallback until the strings are exported
		{ type = "check", key = "Feature:RareMacro",
			text = rawget(L, "RARE_MACRO_CHECKBOX") or "Rare Target Macro",
			tooltip = rawget(L, "RARE_MACRO_CHECKBOX_TOOLTIP") or "Enable this option to keep an account macro named 'ATT Rares' with a /tar line for each Rare that ATT lists in your current zone, and each world boss from before Mists of Pandaria. It updates when you change zones; drag it from the macro window to an action bar. Macros hold 255 characters, so names are shortened when needed and Rares you haven't finished come first. If they still don't fit, the rest go into a second macro, 'ATT Rares 2'. Turning this off leaves the macros in place.",
			OnChanged = function()
				if app.UpdateRareMacro then app.UpdateRareMacro(); end
			end,
		},
	} },
	-- Retail can ask the game which quests are completed on the Warband
	app.Modules.WarbandCache and { title = rawget(L, "WARBAND_CACHE_LABEL") or "Warband Cache", options = {
		-- Note: rawget avoids the Localization table's MISSING LOCALE fallback until the strings are exported
		{ type = "check", key = "WarbandCache:Scan",
			text = rawget(L, "WARBAND_CACHE_SCAN_CHECKBOX") or "Scan Warband Quests",
			tooltip = rawget(L, "WARBAND_CACHE_SCAN_CHECKBOX_TOOLTIP") or "Enable this option to have ATT check once per session which quests the game reports as completed on your Warband, but that none of the characters ATT knows about has completed. They are kept as a 'Warband (game only)' entry in your character list, so you can compare them with ATT's own data (/att warband list).",
		},
		{ type = "check", key = "WarbandCache:Count", indent = 1, requires = { "WarbandCache:Scan" },
			text = rawget(L, "WARBAND_CACHE_COUNT_CHECKBOX") or "Count Toward Progress",
			tooltip = rawget(L, "WARBAND_CACHE_COUNT_CHECKBOX_TOOLTIP") or "Enable this option to count the Warband Cache like another character when tracking Quests Account-Wide.\n\nThe game sometimes reports quests as completed that were never done, so this is off by default.",
			OnChanged = function()
				app.Modules.WarbandCache.OnCountChanged();
			end,
		},
		{ type = "buttons", perRow = 3, buttons = {
			{ text = rawget(L, "WARBAND_CACHE_SCAN_BUTTON") or "Scan Now",
				tooltip = rawget(L, "WARBAND_CACHE_SCAN_BUTTON_TOOLTIP") or "Check the Warband quests again now (/att warband).",
				OnClick = function()
					app.Modules.WarbandCache.Scan(true);
				end,
			},
			{ text = rawget(L, "WARBAND_CACHE_LIST_BUTTON") or "Show List",
				tooltip = rawget(L, "WARBAND_CACHE_LIST_BUTTON_TOOLTIP") or "Show the quests in the Warband Cache (/att warband list).",
				OnClick = function()
					app.Modules.WarbandCache.ShowList();
				end,
			},
			{ text = rawget(L, "WARBAND_CACHE_CLEAR_BUTTON") or "Clear",
				tooltip = rawget(L, "WARBAND_CACHE_CLEAR_BUTTON_TOOLTIP") or "Remove the Warband Cache entry (/att warband clear).",
				OnClick = function()
					app.Modules.WarbandCache.Clear();
				end,
			},
		} },
	} } or false,
	{ title = rawget(L, "CACHE_LABEL") or "Cache", options = {
		{ type = "buttons", perRow = 3, buttons = {
			{ text = rawget(L, "CACHE_QUEST_NAMES") or "Quest Names",
				tooltip = rawget(L, "CACHE_QUEST_NAMES_TOOLTIP") or "ATT saves the quest names the server sends, so quests don't show as 'Retrieving data' every time you log in. They start over with each game patch. Click to forget them all if a name looks wrong; they're asked for again as quests are shown.",
				usable = function()
					return app.GetSavedQuestNamesSize() > 0;
				end,
				OnTooltip = function(self, tooltipInfo)
					local count, kB = app.GetSavedQuestNamesSize();
					tinsert(tooltipInfo, { left = " " });
					tinsert(tooltipInfo, { left = rawget(L, "SAVED_QUEST_NAMES") or "Quest names", right = tostring(count) });
					tinsert(tooltipInfo, { left = rawget(L, "RARE_MACRO_MEMORY") or "Approximate memory", right = ("%.1f kB"):format(kB) });
				end,
				OnClick = function(self)
					app.ClearSavedQuestNames();
					self:OnRefresh();
					-- update the open tooltip's counts
					if GameTooltip:GetOwner() == self then self:GetScript("OnEnter")(self); end
				end,
			},
			{ text = rawget(L, "CACHE_NPC_NAMES") or "NPC Names",
				tooltip = rawget(L, "CACHE_NPC_NAMES_TOOLTIP") or "ATT saves the NPC names and titles it reads, so they show right away when you log in, and inside instances, where the client hides NPC names. They start over with each game patch. Click to forget them all if a name looks wrong; they're looked up again as NPCs are shown.",
				usable = function()
					local names, titles = app.GetSavedNPCNamesSize();
					return names + titles > 0;
				end,
				OnTooltip = function(self, tooltipInfo)
					local names, titles, kB = app.GetSavedNPCNamesSize();
					tinsert(tooltipInfo, { left = " " });
					tinsert(tooltipInfo, { left = rawget(L, "SAVED_NPC_NAMES") or "NPC names", right = tostring(names) });
					tinsert(tooltipInfo, { left = rawget(L, "SAVED_NPC_TITLES") or "NPC titles", right = tostring(titles) });
					tinsert(tooltipInfo, { left = rawget(L, "RARE_MACRO_MEMORY") or "Approximate memory", right = ("%.1f kB"):format(kB) });
				end,
				OnClick = function(self)
					app.ClearSavedNPCNames();
					self:OnRefresh();
					-- update the open tooltip's counts
					if GameTooltip:GetOwner() == self then self:GetScript("OnEnter")(self); end
				end,
			},
			{ text = rawget(L, "CACHE_RARE_NAMES") or "Rare Names",
				tooltip = rawget(L, "RARE_MACRO_CLEAR_NAMES_TOOLTIP") or "The Rare Target Macro saves the names of NPCs you see in each zone, so a shortened name can't target the wrong mob, and the names of Rares inside instances, where the client hides them. Click to forget them all; they're learned again as you play with the option on.",
				usable = function()
					local _, seen, rares = app.Modules.RareMacro.GetNameCacheSize();
					return seen + rares > 0;
				end,
				OnTooltip = function(self, tooltipInfo)
					local zones, seen, rares, kB = app.Modules.RareMacro.GetNameCacheSize();
					tinsert(tooltipInfo, { left = " " });
					tinsert(tooltipInfo, { left = rawget(L, "RARE_MACRO_SEEN_NAMES") or "NPC names seen", right = seen .. " (" .. zones .. " " .. (rawget(L, "RARE_MACRO_ZONES") or "zones") .. ")" });
					tinsert(tooltipInfo, { left = rawget(L, "RARE_MACRO_RARE_NAMES") or "Rare names", right = tostring(rares) });
					tinsert(tooltipInfo, { left = rawget(L, "RARE_MACRO_MEMORY") or "Approximate memory", right = ("%.1f kB"):format(kB) });
				end,
				OnClick = function(self)
					app.Modules.RareMacro.ClearNameCache();
					self:OnRefresh();
					-- update the open tooltip's counts
					if GameTooltip:GetOwner() == self then self:GetScript("OnEnter")(self); end
				end,
			},
		} },
	} },
}, {
	notes = {
		{ title = L.ICON_LEGEND_STATUS_LABEL, text = L.ICON_LEGEND_STATUS_TEXT },
		{ title = L.ICON_LEGEND_MISC_LABEL, text = L.ICON_LEGEND_MISC_TEXT },
	},
});
