-- Contains logic for injection of various 'dynamic' groups into the Main ATT list
local _, app = ...
local L = app.L
local rawget, type, pairs, ipairs, next, tostring, wipe, tinsert, tremove, table_sort
	= rawget, type, pairs, ipairs, next, tostring, wipe, table.insert, table.remove, table.sort


-- The ID of the header with this name, if this version of the game has it
-- (asking the constants for one they don't have prints that it is missing)
local function HeaderID(name)
	return rawget(app.HeaderConstants, name)
end

-- Returns {name,icon} for a known HeaderConstants NPCID
local function SimpleHeaderGroup(npcID, t)
	if t then
		t.name = L.HEADER_NAMES[npcID]
		t.icon = L.HEADER_ICONS[npcID]
		-- (a header which this version of the game doesn't have has no name)
		if t.suffix and t.name then
			t.name = t.name .. " (".. t.suffix ..")"
		end
		t.suffix = nil
	else
		t = {
				name = L.HEADER_NAMES[npcID],
				icon = L.HEADER_ICONS[npcID]
			}
	end
	return t
end


-- The header which the lazy Dynamic Categories of windows are listed under (see Classes/Dynamic Categories)
local LazyHeader
app.GetLazyDynamicCategoryHeader = function()
	return LazyHeader
end
-- The windows which have been given their place under the header
local PlacedWindows = {}
-- The dynamic header each of those windows stands in for.
local WindowTemplates = {}
-- The ones which never had such a header before they were a Dynamic Category: the Simple and Nested layouts are
-- there for them, but nobody knows them that way, so by default they list their own way whatever the style is
local WindowsWithoutLegacy = {}

-- Window Layouts
-- How a window lists its content:
--   "simple", "nested"    what the dynamic header it stands in for would list, built the same way (see the
--                         'Dynamic:Style' setting). Only for the windows which have such a header.
--   "categorized", "flat" what the window lists by itself. "flat" only for the windows with that option.
-- Each window can be given one (Settings > Features > Windows). Without one ("Default"), see GetDefaultLayout.
-- What a window lists without a layout of its own: where it has a header to stand in for, what that header lists in
-- the 'Dynamic:Style' (Simple or Nested), except in Classic and Forever, where the windows always listed their own
-- way; everything else lists its own way, Flat or not as it was left.
local function GetDefaultLayout(window, template)
	if template and not WindowsWithoutLegacy[window.Suffix] and not (app.IsClassic or app.IsForever) then
		return app.GetDynamicStyle() == 2 and "nested" or "simple"
	end
	return "own"
end
app.GetDefaultWindowLayout = function(window)
	return GetDefaultLayout(window, WindowTemplates[window.Suffix] and app.FillGroupLikeDynamicHeader)
end
local function GetEffectiveLayout(window)
	local layout = app.GetWindowLayout(window.Suffix)
	local template = WindowTemplates[window.Suffix] and app.FillGroupLikeDynamicHeader
	if layout == "simple" or layout == "nested" then
		if template then return layout end
		layout = nil
	end
	if layout == "flat" then
		if window.SetFlat then return layout end
		layout = "categorized"
	end
	if layout == "categorized" then return layout end
	return GetDefaultLayout(window, template)
end
-- The layouts the window can be given, in the order they are offered. Nothing for one without a choice
app.GetWindowLayoutOptions = function(window)
	local template = WindowTemplates[window.Suffix] and app.FillGroupLikeDynamicHeader
	local flat = window.SetFlat and window.GetFlat
	if not template and not flat then return end
	local options = { "default" }
	if template then
		options[#options + 1] = "simple"
		options[#options + 1] = "nested"
	end
	options[#options + 1] = "categorized"
	if flat then options[#options + 1] = "flat" end
	return options
end
-- Lists what the dynamic header of the window would, in the Simple (1) or Nested (2) style
local function UseTemplate(window, style)
	local template = WindowTemplates[window.Suffix]
	local data = window.data
	data.g = {}
	data.OnUpdate = function(data)
		if #data.g < 1 then app.FillGroupLikeDynamicHeader(data, template, style) end
	end
	window.DynamicTemplateStyle = style
end
-- Lists what the window does by itself again
local function UseOwnLayout(window)
	local data = window.data
	window.DynamicTemplateStyle = nil
	data.g = {}
	-- what the header's way of listing left behind
	data.dynamic, data.dynamic_value, data.dynamic_withsubgroups, data.dynamic_searchcriteria = nil, nil, nil, nil
	data.dynamicValueID, data.dynamic_valueField = nil, nil
	data.skipFull, data.SortType = nil, nil
	-- what a window remembers of having listed before (Achievements)
	if type(rawget(data, "achievements")) == "table" then wipe(data.achievements) end
	if type(rawget(data, "categories")) == "table" then wipe(data.categories) end
	if window.OnUpdateCategorized then
		data.OnUpdate = window:GetFlat() and window.OnUpdateFlat or window.OnUpdateCategorized
	else
		data.OnUpdate = window.OwnDataOnUpdate
	end
end
local function ApplyWindowLayout(window)
	local data = window.data
	if not data then return end
	local layout = GetEffectiveLayout(window)
	if layout == "simple" or layout == "nested" then
		local style = layout == "nested" and 2 or 1
		if window.DynamicTemplateStyle ~= style then
			UseTemplate(window, style)
			return true
		end
		return
	end
	local changed
	if layout ~= "own" and window.OwnSetFlat then
		local flat = layout == "flat"
		if (window:GetFlat() and true or false) ~= flat then
			window.OwnSetFlat(window, flat)
			-- (it is saved with the window on logout; record it now too so it isn't lost on a crash)
			if window.Settings and window.OnSave then window:OnSave(window.Settings) end
			changed = true
		end
	end
	if window.DynamicTemplateStyle then
		UseOwnLayout(window)
		changed = true
	end
	return changed
end
-- Has the window and its Dynamic Categories show what its layout is now
local function RefreshWindowLayout(window)
	window.HasPendingUpdate = true
	if window:IsShown() then window:Update(true) end
	if app.RefreshDynamicCategories then app.RefreshDynamicCategories(window.Suffix) end
end
-- Gives the window a layout of its own ("default" or nothing: none, it follows the setting)
app.SetWindowLayout = function(window, layout)
	if layout == "default" then layout = nil end
	app.SaveWindowLayout(window.Suffix, layout)
	if ApplyWindowLayout(window) then RefreshWindowLayout(window) end
end
-- The layout the window has been given, or "default"
app.GetWindowLayoutChoice = function(window)
	local layout = app.GetWindowLayout(window.Suffix)
	local options = app.GetWindowLayoutOptions(window)
	if layout and options then
		for i=1,#options do
			if options[i] == layout then return layout end
		end
	end
	return "default"
end
-- Switches the window between listing Flat and Categorized, for the ones with that option, and has its Dynamic
-- Categories show it. One which lists what a dynamic header would (Simple, Nested) lists Flat from then on.
app.ToggleWindowFlat = function(window)
	if not (window.SetFlat and window.GetFlat) then return end
	local layout = GetEffectiveLayout(window)
	if layout == "own" then
		-- (follows no layout of its own: its Flat option is all there is to change)
		window:SetFlat(not window:GetFlat())
		if window.Settings and window.OnSave then window:OnSave(window.Settings) end
		RefreshWindowLayout(window)
	else
		app.SetWindowLayout(window, layout == "flat" and "categorized" or "flat")
	end
	return true
end
app.AddEventHandler("OnWindowCreated", function(window)
	local data = window.data
	if not data then return end
	-- A window builds its content when its data is first Updated, and some forget how once they did
	if window.OwnDataOnUpdate == nil then window.OwnDataOnUpdate = rawget(data, "OnUpdate") or false end
	-- A window with the Flat option puts its own way of listing back whenever that is set (e.g. as its settings
	-- load), and that option may be changed from elsewhere
	local SetFlat = window.SetFlat
	if SetFlat and not window.OwnSetFlat then
		window.OwnSetFlat = SetFlat
		window.SetFlat = function(self, flat)
			SetFlat(self, flat)
			local layout = app.GetWindowLayout(self.Suffix)
			if layout == "flat" or layout == "categorized" then
				app.SaveWindowLayout(self.Suffix, self:GetFlat() and "flat" or "categorized")
			end
			if self.DynamicTemplateStyle then UseTemplate(self, self.DynamicTemplateStyle) end
		end
	end
	ApplyWindowLayout(window)
end)
-- The windows which follow the 'Dynamic:Style' setting do so right away
app.AddEventHandler("Settings.OnSet", function(container, key)
	if key ~= "Dynamic:Style" then return end
	for suffix in pairs(WindowTemplates) do
		local window = app.Windows[suffix]
		if window and ApplyWindowLayout(window) then RefreshWindowLayout(window) end
	end
end)
local function CreateLazyWindowCategory(suffix, name, icon, ownName)
	return app.CreateDynamicCategory(suffix, {
		name = name,
		icon = icon,
		ownName = ownName,
		lazy = true,
		back = 0.3,
		activateToRoot = true,
		sourceIgnored = 1,
	})
end
-- Returns the Dynamic Category of the window in place of the given dynamic header. While it is lazy, its window is
-- neither created nor built: clicking it activates it and moves it to the top level of the list.
-- One which is activated already (Settings > Features > Windows) is moved there by PlaceWindowCategories, unless
-- its window puts it there by itself (Classic, Forever: see CreateWindow), in which case 'false' is returned.
-- 'isNew': there was no such dynamic header before, so without its window there is nothing to list here
-- 'noTemplate': 'header' only says what it is called, and is not something the window could list like
local function WindowCategory(suffix, header, isNew, noTemplate)
	-- (a window which has been created is no longer among the definitions, and has the fields of its own)
	local definition = app.WindowDefinitions[suffix] or app.Windows[suffix]
	if not definition or not app.CreateDynamicCategory then return not isNew and header end
	PlacedWindows[suffix] = true
	-- (its full Update is spread over many frames, as for the windows made to be a Dynamic Category. Only where it
	-- has yet to be created: that is when a window is set up for it)
	local stillToCreate = app.WindowDefinitions[suffix]
	if stillToCreate then stillToCreate.PausableUpdate = true end
	WindowTemplates[suffix] = not noTemplate and header or nil
	WindowsWithoutLegacy[suffix] = isNew
	-- (one which exists already was asked about its layout before it had this)
	local created = app.Windows[suffix]
	if created and ApplyWindowLayout(created) then RefreshWindowLayout(created) end
	local activated = app.IsDynamicCategoryEnabled(suffix)
	if definition.SupportsDynamicCategory then
		-- (a window of that kind)
		if activated then return false end
	else
		-- (lets the Windows page offer the checkbox for it)
		definition.SupportsDynamicCategory = true
		local window = app.Windows[suffix]
		if window then window.SupportsDynamicCategory = true end
		local stillDefined = app.WindowDefinitions[suffix]
		if stillDefined then stillDefined.SupportsDynamicCategory = true end
	end
	local category = CreateLazyWindowCategory(suffix, rawget(header, "name"), rawget(header, "icon"), true)
	if activated then
		category.lazy = nil
		category.back = nil
		category.activateToRoot = nil
	end
	return category
end
-- Gives the groups of the header their order among each other, for a category which comes back to it later, and
-- moves the Dynamic Categories of windows which are activated to the top level of the list
local function PlaceWindowCategories(header, rootData)
	local g = header.g
	local o
	for i=#g,1,-1 do
		if not g[i] then tremove(g, i) end
	end
	for i=1,#g do g[i].lazyOrder = i end
	for i=#g,1,-1 do
		o = g[i]
		if o.__type == "DynamicCategory" then
			if not o.lazy then
				tremove(g, i)
				o.lazyParent = header
				o.parent = rootData
				o.SortPriority = 100
				rootData.g[#rootData.g + 1] = o
			end
		elseif rawget(o, "g") then
			PlaceWindowCategories(o, rootData)
		end
	end
end
-- Activate All
-- A row at the top of the header which activates every lazy Dynamic Category of a window listed under it, as a click
-- on each of them would. One each frame: activating one creates its window.
local function CollectLazyCategories(header, suffixes)
	local g = rawget(header, "g")
	if not g then return suffixes end
	local o
	for i=1,#g do
		o = g[i]
		if o.__type == "DynamicCategory" then
			if o.lazy then suffixes[#suffixes + 1] = o.suffix end
		elseif rawget(o, "g") then
			CollectLazyCategories(o, suffixes)
		end
	end
	return suffixes
end
-- (only there while there is something for it to activate)
local function OnUpdateActivateAll(o)
	local header = rawget(o, "parent")
	o.visible = header and #CollectLazyCategories(header, {}) > 0 or false
	return true
end
local function ActivateWindowCategory(suffix, row)
	-- (it may have been activated by a click meanwhile)
	if not app.IsDynamicCategoryEnabled(suffix) then
		-- (the row stays where it is on screen while the categories move to above it)
		local window = app.GetRelativeValue(row, "window")
		if window and window.PinRow then window:PinRow(row) end
		app.SetDynamicCategoryEnabled(suffix, true)
		app.ApplyDynamicCategoryState(suffix)
		-- (the Windows page of the Settings shows whether it is)
		app.HandleEvent("OnDynamicCategoryActivated", suffix, true)
	end
	-- (the list only draws its rows anew for this, which doesn't ask the row whether it still has something to do)
	OnUpdateActivateAll(row)
end
local function OnClickActivateAll(row, button)
	local header = row.ref and rawget(row.ref, "parent")
	if header and button ~= "RightButton" then
		local suffixes = CollectLazyCategories(header, {})
		if #suffixes < 1 then return true end
		local ref = row.ref
		-- It sits right under the header, so a quick second click after opening the header could land on it:
		-- ask first, since undoing it means deactivating every category again
		app:ShowPopupDialog((rawget(L, "DYNAMIC_CATEGORY_ACTIVATE_ALL_CONFIRM")
			or "Activate all %d Dynamic Categories?\n\nEach one moves to the top level of the list and is kept up to date from then on. Deactivate All turns them off again."):format(#suffixes),
		function()
			-- (some may have been activated by a click while the popup was open)
			local remaining = CollectLazyCategories(header, {})
			for i=1,#remaining do
				app.RunAfterPausedUpdates(nil, ActivateWindowCategory, remaining[i], ref)
			end
		end)
	end
	return true
end
local function CreateActivateAllRow()
	return app.CreateRawText(rawget(L, "DYNAMIC_CATEGORY_ACTIVATE_ALL") or "Activate All", {
		icon = app.asset("Interface_CreateDynamic"),
		description = rawget(L, "DYNAMIC_CATEGORY_ACTIVATE_ALL_TOOLTIP")
			or "Click to activate every Dynamic Category listed below at once. Each one moves to the top level of the list and is kept up to date from then on.\n\nA single one can be turned off again with Ctrl + Shift + Right Click, or in Settings > Features > Windows.",
		OnClick = OnClickActivateAll,
		OnUpdate = OnUpdateActivateAll,
		sourceIgnored = true,
	})
end
-- Deactivate All
-- A row below that one which turns every activated Dynamic Category at the top level of the list into a lazy one
-- again, as unchecking each of them in Settings > Features > Windows would
local function CollectActivatedCategories(suffixes)
	local root = app:GetDatabaseRoot()
	local g = root and root.g
	if not g then return suffixes end
	local o
	for i=1,#g do
		o = g[i]
		if o.__type == "DynamicCategory" and not o.lazy then suffixes[#suffixes + 1] = o.suffix end
	end
	return suffixes
end
-- (only there while there is something for it to deactivate)
local function OnUpdateDeactivateAll(o)
	o.visible = #CollectActivatedCategories({}) > 0
	return true
end
local function OnClickDeactivateAll(row, button)
	if button ~= "RightButton" then
		local suffixes = CollectActivatedCategories({})
		local suffix
		for i=1,#suffixes do
			suffix = suffixes[i]
			app.SetDynamicCategoryEnabled(suffix, false)
			app.ApplyDynamicCategoryState(suffix)
			app.HandleEvent("OnDynamicCategoryActivated", suffix, false)
		end
	end
	return true
end
local function CreateDeactivateAllRow()
	return app.CreateRawText(rawget(L, "DYNAMIC_CATEGORY_DEACTIVATE_ALL") or "Deactivate All", {
		icon = app.asset("Interface_CreateDynamic"),
		description = rawget(L, "DYNAMIC_CATEGORY_DEACTIVATE_ALL_TOOLTIP")
			or "Click to deactivate every Dynamic Category at the top level of the list at once. Each one moves back here and is no longer built or kept up to date until it is activated again.\n\nA single one can be deactivated with Ctrl + Shift + Right Click.",
		OnClick = OnClickDeactivateAll,
		OnUpdate = OnUpdateDeactivateAll,
		sourceIgnored = true,
	})
end
-- Both rows are there or not by what there is for them to do, whichever way a category was activated or deactivated
-- (the list only draws its rows anew for that, which doesn't ask them)
local ActivateAllRow, DeactivateAllRow
app.AddEventHandler("OnDynamicCategoryActivated", function()
	if ActivateAllRow then OnUpdateActivateAll(ActivateAllRow) end
	if DeactivateAllRow then OnUpdateDeactivateAll(DeactivateAllRow) end
end)
-- Whether there is anything a dynamic header of this field could ever list in this version of the game
-- (only asked outside of Retail, where every field has content)
local function HasContentForField(field)
	if type(field) ~= "string" or field:sub(-2) ~= "ID" then return true end
	local container = app.GetRawFieldContainer(field)
	return container and next(container) ~= nil
end

-- General Dynamic Categories: a header at the end of the list whose groups fill themselves when they are clicked.
-- The ones which have a window are the Dynamic Category of that window instead (see WindowCategory)
do
	app.AddEventHandler("OnLoad", function()
	-- Create Dynamic Groups Button
	local dynamicHeader = app.CreateRawText(L.CLICK_TO_CREATE_FORMAT:format(L.DYNAMIC_CATEGORY_LABEL), {
		icon = app.asset("Interface_CreateDynamic"),
		OnUpdate = app.AlwaysShowUpdate,
		SortPriority = 1000,
		sourceIgnored = true,
		-- ["OnClick"] = function(row, button)
			-- could implement logic to auto-populate all dynamic groups like before... will see if people complain about individual generation
		-- end,
		-- Top-Level Dynamic Categories
		g = {
			-- Future Unobtainable
			WindowCategory("Future Unobtainables", app.CreateDynamicHeader("rwp", {
				dynamic_withsubgroups = true,
				dynamic_value = app.GameBuildVersion,
				dynamic_searchcriteria = {
					SearchValueCriteria = {
						-- only include 'rwp' search results where the value is >= the current game version
						function(o,field,value)
							local rwp = o[field]
							if not rwp then return end
							return rwp >= value
						end
					}
				},
				name = L.FUTURE_UNOBTAINABLE,
				description = L.FUTURE_UNOBTAINABLE_TOOLTIP,
				icon = app.asset("Interface_Future_Unobtainable")
			})),

			-- Recently Added
			WindowCategory("New With Patch", app.CreateDynamicHeader("awp", {
				dynamic_value = app.GameBuildVersion,
				dynamic_withsubgroups = true,
				name = L.NEW_WITH_PATCH,
				description = L.NEW_WITH_PATCH_TOOLTIP,
				icon = app.asset("Interface_Newly_Added")
			})),

			-- Achievements
			WindowCategory("Achievements", app.CreateDynamicHeader("achievementID", SimpleHeaderGroup(HeaderID("ACHIEVEMENTS"), {
				dynamic_searchcriteria = {
					SearchCriteria = {
						-- don't include Criteria
						function(o) return not o.criteriaID end
					}
				},
			}))),

			-- Appearances
			-- (by slot. There was no header for these: far too many to list in one go)
			WindowCategory("Appearances", { name = L.APPEARANCES, icon = 135276 }, true, true),

			-- Artifacts
			WindowCategory("Artifacts", app.CreateDynamicHeader("artifactID", SimpleHeaderGroup(HeaderID("ARTIFACTS"), { minBuild = 70000 }))),

			-- Azerite Essences
			WindowCategory("Azerite Essences", app.CreateDynamicHeader("azeriteessenceID", SimpleHeaderGroup(HeaderID("AZERITE_ESSENCES"), { minBuild = 80200 }))),

			-- Battle Pets
			WindowCategory("Battle Pets", app.CreateDynamicHeader("speciesID", {
				name = AUCTION_CATEGORY_BATTLE_PETS,
				icon = app.asset("Category_PetJournal")
			})),

			-- Buildings
			WindowCategory("Buildings", app.CreateDynamicHeader("garrisonbuildingID", SimpleHeaderGroup(HeaderID("BUILDINGS"), { minBuild = 60000 }))),

			-- Campsites
			WindowCategory("Campsites", app.CreateDynamicHeader("campsiteID", {
				minBuild = 110100,
				name = WARBAND_SCENES,
				icon = app.asset("Category_Campsites")
			})),

			-- Character Unlocks
			WindowCategory("Character Unlocks", app.CreateDynamicHeader("characterUnlock", {
				minBuild = 60000,
				name = L.CHARACTERUNLOCKS_CHECKBOX,
				icon = app.asset("Category_ItemSets")
			})),

			-- Conduits
			WindowCategory("Conduits", app.CreateDynamicHeader("conduitID", SimpleHeaderGroup(HeaderID("CONDUITS"), {minBuild = 90000, suffix=EXPANSION_NAME8}))),

			-- Currencies
			app.CreateDynamicHeaderByValue("currencyID", {
				dynamic_withsubgroups = true,
				name = CURRENCY,
				icon = app.asset("Interface_Vendor")
			}),

			-- Decor
			WindowCategory("Decor", app.CreateDynamicHeader("decorID", {
				minBuild = 110207,
				name = CATALOG_SHOP_TYPE_DECOR,
				icon = app.asset("Category_Housing"),
				-- Decor Storage: owned / max (Decor.lua)
				OnTooltip = function(t, tooltipInfo)
					local OnTooltip = app.OnTooltipForDecorStorage
					if OnTooltip then OnTooltip(t, tooltipInfo) end
				end,
			})),

			-- Exploration
			WindowCategory("Exploration", app.CreateDynamicHeader("explorationID", SimpleHeaderGroup(HeaderID("EXPLORATION"))), true),

			-- Factions
			WindowCategory("Factions", app.CreateDynamicHeaderByValue("factionID", {
				dynamic_withsubgroups = true,
				name = L.FACTIONS,
				icon = app.asset("Category_Factions")
			})),

			-- First Crafts
			WindowCategory("First Crafts", app.CreateDynamicHeader("firstcraftID", {
				minBuild = 100000,
				name = rawget(L, "FIRST_CRAFTS_CHECKBOX"),	-- (only in the locales of the versions which have them)
				icon = app.asset("Category_Professions")	-- TODO: Make a new icon
			})),

			-- Flight Paths
			WindowCategory("Flight Paths", app.CreateDynamicHeader("flightpathID", {
				name = L.FLIGHT_PATHS,
				icon = app.asset("Category_FlightPaths")
			})),

			-- Followers
			WindowCategory("Followers", app.CreateDynamicHeader("followerID", SimpleHeaderGroup(HeaderID("FOLLOWERS"), { minBuild = 60000 }))),

			-- Heirlooms
			WindowCategory("Heirlooms", app.CreateDynamicHeader("heirloomID", SimpleHeaderGroup(HeaderID("HEIRLOOMS"), { minBuild = 30000 }))),

			-- Illusions
			WindowCategory("Illusions", app.CreateDynamicHeader("illusionID", {
				minBuild = 70000,
				name = L.FILTER_ID_TYPES[103],
				icon = app.asset("Category_Illusions")
			})),

			-- Instances
			-- (every dungeon and raid in one list, by how complete it is. There was no header for these)
			WindowCategory("Instances", { name = rawget(L, "ALL_INSTANCES") or "All Instances", icon = app.asset("Category_D&R") }, true, true),

			-- Mounts
			WindowCategory("Mounts", app.CreateDynamicHeader("mountID", {
				name = MOUNTS,
				icon = app.asset("Category_Mounts")
			})),

			-- Mount Mods
			WindowCategory("Mount Mods", app.CreateDynamicHeader("mountmodID", SimpleHeaderGroup(HeaderID("MOUNT_MODS"), { minBuild = 100000 }))),

			-- Pet Battles
			WindowCategory("Pet Battles", app.CreateDynamicHeader("pb", SimpleHeaderGroup(HeaderID("PET_BATTLES"), {dynamic_withsubgroups = true, minBuild = 50004}))),

			-- Professions
			app.CreateDynamicHeaderByValue("professionID", {
				dynamic_withsubgroups = true,
				dynamic_valueField = "requireSkill",
				name = TRADE_SKILLS,
				icon = app.asset("Category_Professions")
			}),

			-- Profession Nodes
			WindowCategory("Profession Nodes", app.CreateDynamicHeader("professionnodeID", {
				minBuild = 100000,
				name = L.PROFESSION_NODES_CHECKBOX,
				icon = app.asset("Category_Professions")	-- TODO: Make a new icon
			})),

			-- Runeforge Powers
			WindowCategory("Runeforge Powers", app.CreateDynamicHeader("runeforgepowerID", SimpleHeaderGroup(HeaderID("LEGENDARIES"), {minBuild = 90000, suffix=EXPANSION_NAME8}))),

			-- Titles
			WindowCategory("Titles", app.CreateDynamicHeader("titleID", {
				name = PAPERDOLL_SIDEBAR_TITLES,
				icon = app.asset("Category_Titles")
			})),

			-- Toys
			WindowCategory("Toys", app.CreateDynamicHeader("toyID", {
				name = TOY_BOX,
				icon = app.asset("Category_ToyBox")
			})),

			-- Various Quest groups
			app.CreateCustomHeader(HeaderID("QUESTS"), {
				visible = true,
				OnUpdate = app.AlwaysShowUpdate,
				g = {
					-- Breadcrumbs
					WindowCategory("Breadcrumbs", app.CreateDynamicHeader("isBreadcrumb", {
						name = L.BREADCRUMBS,
						icon = 134051
					})),

					-- Dailies
					WindowCategory("Dailies", app.CreateDynamicHeader("isDaily", {
						name = DAILY,
						icon = app.asset("Interface_Questd")
					})),

					-- Weeklies
					WindowCategory("Weeklies", app.CreateDynamicHeader("isWeekly", {
						name = CALENDAR_REPEAT_WEEKLY,
						icon = app.asset("Interface_Questw")
					})),

					-- HQTs
					app.CreateDynamicHeader("isHQT", {
						name = MINIMAP_TRACKING_HIDDEN_QUESTS,
						icon = app.asset("Interface_Quest"),
					}),

					-- All Quests
					-- this works but..... bad idea instead use /att list type=quest limit=79000
					-- app.CreateDynamicHeaderByValue("questID", {
					-- 	dynamic_withsubgroups = true,
					-- 	name = QUESTS_LABEL,
					-- 	icon = app.asset("Interface_Quest_header")
					-- }),
				}
			}),

		},
	});
	local dynamicGroups = dynamicHeader.g
	local group
	for i = #dynamicGroups, 1, -1 do
		group = dynamicGroups[i]
		if group then
			-- what isn't in this version of the game, by its patch or (outside of Retail) for having nothing to list
			local minBuild = group.minBuild;
			if (minBuild and app.GameBuildVersion < minBuild)
				or (not app.IsRetail and group.__type ~= "DynamicCategory"
					and not HasContentForField(rawget(group, "dynamicID") or rawget(group, "dynamicValueID"))) then
				tremove(dynamicGroups, i);
			end
		end
	end
	-- The windows which are a Dynamic Category but have no place of their own above (Classic, Forever) come after
	-- the ones for patches, by name, while they are lazy
	if app.CreateDynamicCategory then
		local rows = {}
		local function AddRow(suffix, definition)
			if not PlacedWindows[suffix] and definition.IsDynamicCategory and definition.SupportsDynamicCategory
				and not definition.DynamicCategoryHeader and not app.IsDynamicCategoryEnabled(suffix) then
				PlacedWindows[suffix] = true
				rows[#rows + 1] = CreateLazyWindowCategory(suffix, definition.SettingsName or suffix, app.asset("Interface_CreateDynamic"))
			end
		end
		for suffix,definition in pairs(app.WindowDefinitions) do AddRow(suffix, definition) end
		-- (and the ones which have been created already)
		for suffix,window in pairs(app.Windows) do AddRow(suffix, window) end
		table_sort(rows, function(a, b) return a.name < b.name end)
		for _,row in ipairs(rows) do
			local name, index = row.name:lower(), #dynamicGroups + 1
			for i=3,#dynamicGroups do
				group = dynamicGroups[i]
				if group and (rawget(group, "g") or tostring(group.name or ""):lower() > name) then
					index = i
					break
				end
			end
			tinsert(dynamicGroups, index, row)
		end
	end
	local rootData = app:GetDatabaseRoot()
	app.NestObject(rootData, dynamicHeader)
	dynamicHeader.parent = rootData;
	LazyHeader = dynamicHeader
	PlaceWindowCategories(dynamicHeader, rootData)
	if app.CreateDynamicCategory then
		ActivateAllRow, DeactivateAllRow = CreateActivateAllRow(), CreateDeactivateAllRow()
		tinsert(dynamicHeader.g, 1, ActivateAllRow)
		tinsert(dynamicHeader.g, 2, DeactivateAllRow)
	end
	app.AssignChildren(dynamicHeader);
	end)
end

-- Current Season M+ Dynamic Category (Retail only -- Classic has no M+ (yet))
if app.IsRetail then
	-- Search Info
	local SearchInfo = {
		field = "InRetailSeason",
		value = true,
		-- drops = {},
		searchcriteria = {
			SearchValueCriteria = {
				-- only care that the field value is not nil since it's an array of variable data
				function(o,field,value) return o[field] ~= nil end,
			},
			RecursiveFilterCriteria = {
				-- Only certain difficulty headers should be retained in the search results
				function(o)
					-- VisualHeader groups are used for shared hierarchy
					if o.__type == "VisualHeader" or o.InRetailSeason then return true end

					local difficultyID = o.difficultyID
					local inseason = o.parent.InRetailSeason
					if inseason and difficultyID then
						return app.contains(inseason, difficultyID)
					end

					if app.GetRelativeValue(o,"difficultyID") then return true end
				end
			},
		},
	}

	app.AddEventHandler("OnLoad", function()
		-- Find the D&R category
		local rootData = app.GetDatabaseRoot()
		local drcat
		local drheaderID = HeaderID("DUNGEONS_AND_RAIDS")
		local rootg = rootData.g
		for i=1,#rootg do
			drcat = rootg[i]
			if drcat.headerID == drheaderID then
				break
			end
			drcat = nil
		end

		-- TODO: maybe an option to trim headers from the search, i.e. the D&R group here
		local dynamicHeader = app.CreateDynamicHeader(SearchInfo.field, SimpleHeaderGroup(HeaderID("CURRENT_SEASON"), {
			dynamic_value = SearchInfo.value,
			dynamic_withsubgroups = true,
			dynamic_searchcriteria = SearchInfo.searchcriteria,
			OnUpdate = app.AlwaysShowUpdate,
			SortPriority = 1000,
			sourceIgnored = true,
		}))
		app.NestObject(drcat, dynamicHeader)
		dynamicHeader.parent = drcat
		app.AssignChildren(dynamicHeader)
	end)
end
