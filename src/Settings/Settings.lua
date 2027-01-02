local appName, app = ...
local L = app.L;

-- Global Locals
--- @type function,
local pairs
	= pairs

-- Module locals
local filterSet = app.Modules.Filter.Set;

-- Create the settings container.
-- TODO: Investigate if this needs to be a frame or if it can be something else.
local settings = CreateFrame("FRAME", appName .. "-Settings", InterfaceOptionsFramePanelContainer)
app.Settings = settings;
settings:SetAllPoints();
settings:Hide();

-- Define some Common UI Templates
settings.UITemplates = {
	Checkbox = "UICheckButtonTemplate",
	Slider = "MinimalSliderTemplate",
}

-- Common Settings
settings.AccountWide = setmetatable({
	Achievements = true,
	BattlePets = true,
	Campsites = true,
	Decor = true,
	Exploration = true,
	FlightPaths = app.GameBuildVersion >= 110000,
	Heirlooms = true,
	Illusions = true,
	Mounts = true,
	Quests = true,
	Recipes = true,
	Reputations = true,
	Titles = true,
	Toys = true,
	Transmog = true,
}, { __index = function(t, key)
	-- hopefully temporary...
	-- GarrisonBuildings is captured in the cache, but tracked via Recipes...
	-- would prefer they eventually become moved to CharacterUnlocks with special handling
	if key == "GarrisonBuildings" then
		return t.Recipes
	end
end});
settings.Collectibles = {
	Achievements = true,
	BattlePets = true,
	Exploration = true,
	FirstCrafts = app.GameBuildVersion >= 100000,
	FlightPaths = true,
	Heirlooms = true,
	Illusions = true,
	Loot = true,
	Mounts = true,
	ProfessionNodes = app.GameBuildVersion >= 100000,
	Quests = true,
	QuestObjectives = true,
	Recipes = true,
	Reputations = true,
	Titles = true,
	Toys = true,
	Transmog = true,
};
settings.ForceAccountWide = {
	BattlePets = true,
	Campsites = true,
	Decor = app.GameBuildVersion >= 110207,
	FlightPaths = app.GameBuildVersion >= 110000,
	Heirlooms = true,
	Illusions = true,
	MountMods = true,
	Mounts = true,
	RuneforgeLegendaries = true,
	Toys = true,
	Transmog = true,
}

-- Things which are only tracked while the Thing they belong to is tracked too (their checkbox is disabled without it).
-- They keep their own setting, so that tracking the parent again brings them back as they were.
settings.ThingParents = {
	HeirloomUpgrades = "Heirlooms",
	QuestObjectives = "Quests",
}
-- Whether the Thing is enabled in the settings, along with the Thing it belongs to (if any)
local function IsThingEnabled(thing)
	local parent = settings.ThingParents[thing];
	return settings:Get("Thing:"..thing) and (not parent or settings:Get("Thing:"..parent));
end

-- INSANE MODE
settings.RequiredForInsaneMode = {
	Achievements = true,
	AzeriteEssences = app.GameBuildVersion >= 80200,
	BattlePets = true,
	Campsites = app.GameBuildVersion >= 110100,
	CharacterUnlocks = true,
	Conduits = app.GameBuildVersion >= 100000,
	Decor = app.GameBuildVersion >= 110207,
	MountMods = app.GameBuildVersion >= 100000,
	Exploration = app.GameBuildVersion < 100000 and not app.IsForever,	-- CRIEVE NOTE: For now, until Blizzard adds an exploration API that doesn't suck
	FirstCrafts = app.GameBuildVersion >= 100000,
	FlightPaths = true,
	Followers = app.GameBuildVersion >= 60000,
	Heirlooms = app.GameBuildVersion >= 30000,
	HeirloomUpgrades = app.GameBuildVersion >= 60000,
	Illusions = app.GameBuildVersion >= 70000,
	Mounts = true,
	Quests = true,
	ProfessionNodes = app.GameBuildVersion >= 100000,
	Recipes = true,
	Reputations = true,
	RuneforgeLegendaries = app.GameBuildVersion >= 90000,
	Titles = true,
	Toys = true,
	Transmog = app.GameBuildVersion >= 40000 or app.IsForever,
	-- Expansion Filters
	Classic = true,
	TBC = app.GameBuildVersion >= 20000,
	Wrath = app.GameBuildVersion >= 30000,
	Cata = app.GameBuildVersion >= 40000,
	MoP = app.GameBuildVersion >= 50000,
	WoD = app.GameBuildVersion >= 60000,
	Legion = app.GameBuildVersion >= 70000,
	BfA = app.GameBuildVersion >= 80000,
	SL = app.GameBuildVersion >= 90000,
	DF = app.GameBuildVersion >= 100000,
	TWW = app.GameBuildVersion >= 110000,
	MID = app.GameBuildVersion >= 120000,
}

-- RANKED MODE
settings.RequiredForRankedMode = {
	Achievements = true,
	BattlePets = true,
	Decor = app.GameBuildVersion >= 110207,
	Heirlooms = app.GameBuildVersion >= 30000,
	Illusions = app.GameBuildVersion >= 70000,
	Mounts = true,
	Quests = true,
	Recipes = true,
	Reputations = true,
	Titles = true,
	Toys = true,
	Transmog = app.GameBuildVersion >= 40000 or app.IsForever,
	-- Expansion Filters
	Classic = true,
	TBC = app.GameBuildVersion >= 20000,
	Wrath = app.GameBuildVersion >= 30000,
	Cata = app.GameBuildVersion >= 40000,
	MoP = app.GameBuildVersion >= 50000,
	WoD = app.GameBuildVersion >= 60000,
	Legion = app.GameBuildVersion >= 70000,
	BfA = app.GameBuildVersion >= 80000,
	SL = app.GameBuildVersion >= 90000,
	DF = app.GameBuildVersion >= 100000,
	TWW = app.GameBuildVersion >= 110000,
	MID = app.GameBuildVersion >= 120000,
}

-- CORE MODE
settings.RequiredForCoreMode = {
	BattlePets = true,
	Campsites = app.GameBuildVersion >= 110100,
	Decor = app.GameBuildVersion >= 110207,
	Heirlooms = app.GameBuildVersion >= 30000,
	Illusions = app.GameBuildVersion >= 70000,
	Mounts = true,
	Toys = true,
	Transmog = app.GameBuildVersion >= 40000 or app.IsForever,
	-- Expansion Filters
	Classic = true,
	TBC = app.GameBuildVersion >= 20000,
	Wrath = app.GameBuildVersion >= 30000,
	Cata = app.GameBuildVersion >= 40000,
	MoP = app.GameBuildVersion >= 50000,
	WoD = app.GameBuildVersion >= 60000,
	Legion = app.GameBuildVersion >= 70000,
	BfA = app.GameBuildVersion >= 80000,
	SL = app.GameBuildVersion >= 90000,
	DF = app.GameBuildVersion >= 100000,
	TWW = app.GameBuildVersion >= 110000,
	MID = app.GameBuildVersion >= 120000,
}

if app.GameBuildVersion >= 90000 then
	-- In this version, also include Convenants
	-- Returns true if something is being hidden/filtered and removing any Mode status
	settings.NonMode = function(self)
		-- Non-Account Mode with Covenants filtered
		if not self:Get("AccountMode") then
			local currentCharacter = app.CurrentCharacter;
			if currentCharacter then
				local customCollects = currentCharacter.CustomCollects;
				if customCollects then
					-- TODO: maybe track custom collect filters through a different Get method for easier logic
					if not (customCollects.SL_COV_KYR or self:Get("CC:SL_COV_KYR"))
						or not (customCollects.SL_COV_NEC or self:Get("CC:SL_COV_NEC"))
						or not (customCollects.SL_COV_NFA or self:Get("CC:SL_COV_NFA"))
						or not (customCollects.SL_COV_VEN or self:Get("CC:SL_COV_VEN")) then
						return true;
					end
				end
			end
		end

		return
		-- Hiding BoE's
		self:Get("Hide:BoEs")
		-- Hiding PvP
		or self:Get("Hide:PvP")
		-- Hiding Higher Level Content
		or self:Get("Filter:ByLevel")
		-- Hiding Pet Battles
		or not self:Get("Show:PetBattles")
		-- Hiding Skyriding
		or not self:Get("Show:Skyriding")
		-- Hiding any Seasonal content
		or self:Get("Show:OnlyActiveEvents")
		-- Hiding quest rewards that aren't available to your current character
		or not self:Get("Show:UnavailablePersonalLoot")
	end
else
	-- Returns true if something is being hidden/filtered and removing Insane status
	settings.NonMode = function(self)
		return
		-- Hiding BoE's
		self:Get("Hide:BoEs")
		-- Hiding PvP
		or self:Get("Hide:PvP")
		-- Hiding Higher Level Content
		or self:Get("Filter:ByLevel")
		-- Hiding Pet Battles
		or not self:Get("Show:PetBattles")
		-- Hiding Skyriding
		or not self:Get("Show:Skyriding")
		-- Hiding any Seasonal content
		or self:Get("Show:OnlyActiveEvents")
		-- Hiding quest rewards that aren't available to your current character
		or not self:Get("Show:UnavailablePersonalLoot")
	end
end


-- Settings Class
local Things = {
	"Achievements",
	"AzeriteEssences",
	"BattlePets",
	"Campsites",
	"CharacterUnlocks",
	"Conduits",
	"Decor",
	"MountMods",
	"Exploration",
	"FirstCrafts",
	"FlightPaths",
	"Followers",
	"Heirlooms",
	"HeirloomUpgrades",
	"Illusions",
	"Mounts",
	"ProfessionNodes",
	"Quests",
	"QuestsLocked",
	"QuestsHidden",
	"QuestObjectives",
	"Recipes",
	"Reputations",
	"RuneforgeLegendaries",
	"Titles",
	"Toys",
	"Transmog",
}
local GeneralSettingsBase = {
	__index = {
		["AccountMode"] = false,
		-- Sound Packs and types of sounds which play (Features > Audio)
		["Audio:EnabledSoundPacks"] = { "Default" },
		["Audio:COMPLETE"] = true,
		["Audio:DEATH"] = false,
		["Audio:FANFARE"] = true,
		["Audio:MOUNTFANFARE"] = true,
		["Audio:RAREFIND"] = true,
		["Audio:REMOVE"] = true,
		["Audio:REPORT"] = true,
		["Completionist"] = true,
		["LootMode"] = false,
		["MainOnly"] = false,
		["DebugMode"] = false,
		["FactionMode"] = false,
		["AccountWide:Achievements"] = app.GameBuildVersion >= 40000,
		["AccountWide:AzeriteEssences"] = true,
		["AccountWide:BattlePets"] = true,
		["AccountWide:CharacterUnlocks"] = true,
		["AccountWide:Conduits"] = true,
		["AccountWide:Exploration"] = false,
		["AccountWide:FlightPaths"] = false,
		["AccountWide:Followers"] = true,
		["AccountWide:Heirlooms"] = true,
		["AccountWide:Illusions"] = true,
		["AccountWide:Mounts"] = true,
		["AccountWide:Quests"] = false,
		["AccountWide:Recipes"] = true,
		["AccountWide:Reputations"] = app.GameBuildVersion >= 40000,
		["AccountWide:Titles"] = true,
		["AccountWide:Toys"] = true,
		["AccountWide:Transmog"] = true,
		["Thing:Achievements"] = true,
		["Thing:AzeriteEssences"] = app.GameBuildVersion >= 80200,
		["Thing:BattlePets"] = true,
		["Thing:Campsites"] = app.GameBuildVersion >= 110100,
		["Thing:CharacterUnlocks"] = true,
		["Thing:Conduits"] = app.GameBuildVersion >= 100000,
		["Thing:Decor"] = app.GameBuildVersion >= 110207,
		["Thing:MountMods"] = app.GameBuildVersion >= 100000,
		["Thing:Exploration"] = app.GameBuildVersion < 100000 and not app.IsForever,	-- CRIEVE NOTE: For now, until Blizzard adds an exploration API that doesn't suck
		["Thing:FirstCrafts"] = app.GameBuildVersion >= 100000,
		["Thing:FlightPaths"] = true,
		["Thing:Followers"] = app.GameBuildVersion >= 60000,
		["Thing:Heirlooms"] = true,
		["Thing:HeirloomUpgrades"] = app.GameBuildVersion >= 60000,
		["Thing:Illusions"] = true,
		["Thing:Mounts"] = true,
		["Thing:ProfessionNodes"] = app.GameBuildVersion >= 100000,
		["Thing:Quests"] = true,
		["Thing:QuestsLocked"] = false,
		["Thing:QuestObjectives"] = app.SupportsObjectives,
		["Thing:QuestsHidden"] = false,
		["Thing:Recipes"] = true,
		["Thing:Reputations"] = true,
		["Thing:RuneforgeLegendaries"] = app.GameBuildVersion >= 90000,
		["Thing:Titles"] = true,
		["Thing:Toys"] = true,
		["Thing:Transmog"] = app.GameBuildVersion >= 40000 or app.IsForever,
		-- Battle Pets are only 'saved' once the most copies the game allows are owned (doesn't change what counts as collected)
		["Track:BattlePetMaxCopies"] = false,
		-- Battle Pets which can battle are only 'saved' once a copy (or with Max Copies, every copy) is level 25 and Rare
		["Track:BattlePetMaxProgression"] = false,
		["Skip:AutoRefresh"] = false,
		["Show:CompletedGroups"] = false,
		["Show:CollectedThings"] = false,
		["Show:Bounties"] = true,
		["Show:OnlyActiveEvents"] = true,
		["Show:PetBattles"] = true,
		["Show:PreCollectibleObjectives"] = true,
		["Show:Skyriding"] = true,
		["Show:UnavailablePersonalLoot"] = true,
		["Hide:PvP"] = false,
		["Hide:ChallengeMaster"] = app.GameBuildVersion < 50000 or app.GameBuildVersion > 70000,
		-- 1 = Simple, 2 = Nested, 3 = Window: what Retail knows from its dynamic headers, and what the windows which
		-- are Dynamic Categories elsewhere have always listed
		["Dynamic:Style"] = 1,
		["CC:SL_COV_KYR"] = false,
		["CC:SL_COV_VEN"] = false,
		["CC:SL_COV_NFA"] = false,
		["CC:SL_COV_NEC"] = false,
		["Profile:ShowProfileLoadedMessage"] = true,
		["Window:BackgroundColor"] = { r = 0, g = 0, b = 0, a = 1 },
		["Window:BorderColor"] = { r = 1, g = 1, b = 1, a = 1 },
		["Window:UseClassForBorder"] = false,
		["Window:TitleColor"] = { r = 0, g = 0, b = 0, a = 0 },
		["Window:HighlightColor"] = { r = 1, g = 1, b = 1, a = 1 },
		["PresetRestore"] = {},
		["AppearanceRestore"] = {},
		["Progress:LowColor"] = { r = 1, g = 0, b = 0 },
		["Progress:HighColor"] = { r = 0, g = 1, b = 0 },
		-- Expansion Filters (disabled by default)
		["ExpansionFilter:Enabled"] = false,
		["ExpansionFilter:Classic"] = true,
		["ExpansionFilter:TBC"] = app.GameBuildVersion >= 20000,
		["ExpansionFilter:Wrath"] = app.GameBuildVersion >= 30000,
		["ExpansionFilter:Cata"] = app.GameBuildVersion >= 40000,
		["ExpansionFilter:MoP"] = app.GameBuildVersion >= 50000,
		["ExpansionFilter:WoD"] = app.GameBuildVersion >= 60000,
		["ExpansionFilter:Legion"] = app.GameBuildVersion >= 70000,
		["ExpansionFilter:BfA"] = app.GameBuildVersion >= 80000,
		["ExpansionFilter:SL"] = app.GameBuildVersion >= 90000,
		["ExpansionFilter:DF"] = app.GameBuildVersion >= 100000,
		["ExpansionFilter:TWW"] = app.GameBuildVersion >= 110000,
		["ExpansionFilter:MID"] = app.GameBuildVersion >= 120000,
		["ExpansionFilter:TLT"] = app.GameBuildVersion >= 130000,
	},
};
local FilterSettingsBase = {
	__index = app.Presets[app.Class] or app.Presets.ALL,
};
local TooltipSettingsBase = {
	__index = {
		["Settings:Advanced"] = true,
		["Adjust:RowIndents"] = true,
		["Auto:AuctionList"] = true,
		["Auto:ProfessionList"] = true,
		["Show:AuctionTab"] = true,
		["Show:ProfessionTab"] = true,
		["Waypoints:AutoRemove"] = true,
		["Channel"] = "Master",
		["Cost"] = true,
		["Screenshot"] = false,
		["DateFormat"] = "%Y-%m-%d %H:%M:%S",
		["DisplayInCombat"] = true,
		["Enabled"] = true,
		["Enabled:Mod"] = "None",
		["EnablePetCageTooltips"] = true,
		["Expand:Difficulty"] = true,
		["Expand:MiniList"] = true,
		["Expand:Achievements"] = true,
		["Expand:BattlePets"] = true,
		["Expand:CommonBossDrops"] = false,
		["Expand:Exploration"] = true,
		["Expand:Factions"] = true,
		["Expand:Holidays"] = false,
		["Expand:Professions"] = true,
		["Expand:Quests"] = true,
		["Expand:Rares"] = true,
		["Expand:Vendors"] = true,
		["Expand:ZoneDrops"] = false,
		["Fill:SimpleZoneDrops"] = false,
		-- "key:value" Things which Fillers never fill in tooltips, e.g. "item:12345, currency:1166"
		["Fill:TooltipIgnore"] = "",
		["CompletedBy"] = true,
		["KnownBy"] = true,
		["Show:CharacterRegion"] = app.IsForever,
		-- Forever hides saved realm suffixes by default, independently of region and ruleset labels.
		["ShowRealmNames"] = not app.IsForever,
		["GroupByRealm"] = false,
		["GroupByFaction"] = false,
		["UsefulFor"] = true,
		["Locations"] = 5,
		["InactiveWindowAlpha"] = 1,
		["Window:BorderStyle"] = "rounded",
		["Window:BorderSize"] = 1,
		["Window:ShowScrollBar"] = true,
		["Row:Font"] = "",
		["Row:FontOutline"] = "",
		["Row:FontScale"] = 1,
		["Row:Spacing"] = 4,
		["MainListScale"] = 1,
		["MiniListScale"] = 1,
		["MiniList:MergeRemoteZones"] = false,
		["MiniList:MergeInstances"] = false,
		["IncludeOriginalSource"] = true,
		["LootSpecializations"] = true,
		["WorldMapButton"] = true,
		["MinimapButton"] = true,
		["MinimapSize"] = 36,
		["IconPortraits"] = true,
		["IconPortraitsForQuests"] = true,
		["Models"] = true,
		["Objectives"] = app.GameBuildVersion < 80000,
		["Owned Pets"] = true,
		["Precision"] = 2,
		["Progress"] = true,
		["Repeatables"] = true,
		["ShowIconOnly"] = false,
		["SharedAppearances"] = true,
		["Show:CraftedItems"] = false,
		["Show:Recipes"] = false,
		["Show:Remaining"] = false,
		["Show:OnlyShowNonTrivialRecipes"] = true,
		["Show:Percentage"] = true,
		["Show:TooltipHelp"] = true,
		["UseMoreColors"] = true,
		["Feature:RareMacro"] = false,
		["WarbandCache:Scan"] = true,
		["WarbandCache:Count"] = false,
		["Skip:Cutscenes"] = false,
		["Skip:Cutscenes:SeenOnly"] = false,
		["SourceLocations"] = true,
		["SourceLocations:Completed"] = true,
		["SourceLocations:Creatures"] = true,
		["SourceLocations:Gathering"] = true,
		["SourceLocations:Things"] = true,
		["SourceLocations:Unsorted"] = false,
		["SpecializationRequirements"] = true,
		["SummarizeThings"] = true,
		["Currencies"] = true,
		["QuestChain:Layout"] = "flat",
		["Popout:AvailableFrom"] = true,
		["Popout:Totals"] = true,
		["WorldQuestsList:Currencies"] = true,
		["SocialProgress"] = true,

		-- Features: Reporting
		["Report:Collected"] = true,
		["Report:CompletedCategories"] = true,
		["Report:CompletedQuests"] = true,
		["Report:UnsortedQuests"] = true,
		["Report:DeathTracker"] = true,

		-- Nearby Content
		["Nearby:ReportContent"] = false,
		["Nearby:Type:npc"] = true,
		["Nearby:Type:object"] = true,
		["Nearby:PlotWaypoints"] = false,
		["Nearby:ClearWaypoints"] = true,
		["Nearby:IncludeCompleted"] = true,
		["Nearby:IncludeUnknown"] = true,
		["Nearby:FlashTheTaskbar"] = true,
		["RareFind"] = true,

		-- Information Type Behaviours
		["ContainsCount"] = 25,
		["MaxTooltipTopLineLength"] = 999,

		-- Information Types
		["description"] = true,
		["playerCoord"] = true,
		["requireEvent"] = true,
		["requireSkill"] = true,
		["petBattleLvl"] = true,
		["providers"] = true,
		["attunement"] = true,
		["nextEvent"] = true,
		["spellName"] = true,
		["coords"] = true,
		["parent"] = true,
		["locks"] = true,
		["lore"] = true,
		["maps"] = true,
		["awp"] = true,
		["crs"] = true,
		["qgs"] = true,
		["lvl"] = true,
		["rwp"] = true,
		["pvp"] = true,
		["pb"] = true,
		["sr"] = true,
		["c"] = true,
		["r"] = true,
		["u"] = true,
		["phase"] = true,
		["AuctionPrice"] = true,

		-- TEMPORARY
		["achID"] = true,
		["creatureID"] = true,
		["itemID"] = true,
	},
};
local UnobtainableSettingsBase = {
	__index = {
		[1] = false,	-- Never Implemented
		[2] = false,	-- Removed From Game
		[3] = false,	-- Real Money
		[7] = true,		-- Trading Post
	},
};
settings.__UnobtainableSettingsBase = UnobtainableSettingsBase;

-- Check for Season of Discovery
local season = C_Seasons and C_Seasons.GetActiveSeason() or 0;
if season > 0 then
	if season == 1 then	-- SOM
		UnobtainableSettingsBase.__index[1604] = true;
	end
	if season == 2 then	-- SOD
		-- SkillLevel
		local maximumSkillLevel = 300;
		if app.GameBuildVersion == 11501 then maximumSkillLevel = 225;
		elseif app.GameBuildVersion <= 11500 then maximumSkillLevel = 150; end
		if maximumSkillLevel < 300 then
			-- Tell the General Page that we need a max skill level checkbox.
			app.MaximumSkillLevel = maximumSkillLevel;
			app.Modules.Filter.DefineToggleFilter("SkillLevel", false,
			function(group)
				return maximumSkillLevel >= (group.learnedAt or 0);
			end);

			app.AddEventHandler("OnUpdateModeFilters", function(settings)
				if settings:Get("Filter:BySkillLevel") and not settings:Get("DebugMode") then
					filterSet.SkillLevel(true)
				else
					filterSet.SkillLevel()
				end
			end)
		end
	end
end

local RawSettings = setmetatable({}, { __index = function(t,key)
	app.report("Performed Settings lookup prior to load",key)
end})
local function SetupRawSettings()
	if not RawSettings.General then RawSettings.General = {} end
	if not RawSettings.Tooltips then RawSettings.Tooltips = {} end
	if not RawSettings.Unobtainable then RawSettings.Unobtainable = {} end
	if not RawSettings.Filters then RawSettings.Filters = {} end
	setmetatable(RawSettings.General, GeneralSettingsBase)
	setmetatable(RawSettings.Tooltips, TooltipSettingsBase)
	setmetatable(RawSettings.Filters, FilterSettingsBase)
	setmetatable(RawSettings.Unobtainable, UnobtainableSettingsBase)
end
local AllTheThingsSettingsPerCharacter = {};
settings.Initialize = function(self)
	-- app.PrintDebug("settings.Initialize")

	-- Assign the default settings
	if not settings:ApplyProfile() then
		if not AllTheThingsSettings then AllTheThingsSettings = {} end
		RawSettings = AllTheThingsSettings
		SetupRawSettings()
	end

	-- Initialise custom colors, iterate so if app.Colors gets new colors they aren't lost
	local colors = settings:Get("Window:CustomColors") or {}
	-- make sure the table reference is actually assigned back to be saved
	settings:Set("Window:CustomColors",colors)
	-- replace the direct table with a metatable of the user's colors & Default fallbacks
	app.SetCustomColors(colors)

	-- Assign the preset filters for your character class as the default states
	local PerCharacter = app.LocalizeGlobal("AllTheThingsSettingsPerCharacter", true)
	if PerCharacter then AllTheThingsSettingsPerCharacter = PerCharacter; end
	if not PerCharacter.Filters then PerCharacter.Filters = {}; end
	setmetatable(PerCharacter.Filters, FilterSettingsBase);

	-- force re-enable of optional filters which become not optional
	-- (any filterID's here must be 'true' in all class presets)
	local reEnableFilters = { }
	for _,filterID in ipairs(reEnableFilters) do
		if not PerCharacter.Filters[filterID] then
			PerCharacter.Filters[filterID] = nil
		end
	end

	self:UpdateMode()

	if settings.RefreshActiveInformationTypes then
		settings.RefreshActiveInformationTypes()
		settings.RefreshActiveInformationTypes = nil
	end

	-- Somehow some forced Account-Wide Things were set to false in user Profiles, so using app.IsAccountTracked ALWAYS returned false
	-- so let's erase that data, and assign those Things in the Base General class
	for thing,setting in pairs(settings.ForceAccountWide) do
		if setting then
			local accountWideThing = "AccountWide:"..thing;
			settings:Set(accountWideThing, nil)
			GeneralSettingsBase.__index[accountWideThing] = true
			settings.AccountWide[thing] = true
		end
	end

	-- Remove obsolete Settings keys
	settings:Set("ExpansionFilter:Enabled", nil)

	-- Update Filters when initializing
	app.HandleEvent("Settings.UpdateFilters")

	app._SettingsRefresh = GetTimePreciseSec()
	settings._Initialize = true
	-- app.PrintDebug("settings.Initialize:Done")
end
local function rawcopy(source, copy)
	if source and copy then
		for k,v in pairs(source) do
			copy[k] = v
		end
	end
end
-- Creates, assigns, and returns a RawSettings object for a given Profile Key
settings.NewProfile = function(self, key)
	if AllTheThingsProfiles and key then
		-- cannot create existing profile name
		if AllTheThingsProfiles.Profiles[key] then return end

		local raw = {
			General = {},
			Tooltips = {},
			Seasonal = {},
			Unobtainable = {},
			Filters = {},
		}
		AllTheThingsProfiles.Profiles[key] = raw
		return raw
	end
end
-- Creates, assigns, copies existing, and returns a RawSettings object for a given Profile Key
settings.CopyProfile = function(self, key, copyKey)
	if AllTheThingsProfiles then
		key = key or settings:GetProfile()
		-- don't try to copy the same profile
		if key == copyKey then return end
		-- delete the existing profile manually
		AllTheThingsProfiles.Profiles[key] = nil
		-- re-create the profile
		local raw = settings:NewProfile(key)
		if raw then
			local copy = AllTheThingsProfiles.Profiles[copyKey]
			if copy then
				rawcopy(copy.General, raw.General)
				rawcopy(copy.Tooltips, raw.Tooltips)
				rawcopy(copy.Unobtainable, raw.Unobtainable)
				rawcopy(copy.Filters, raw.Filters)
			end
		end
		return raw
	end
end
-- Removes a Profile
settings.DeleteProfile = function(self, key)
	if AllTheThingsProfiles and key and key ~= "Default" then
		AllTheThingsProfiles.Profiles[key] = nil
		-- deleting the current character's profile, reassign to Default
		if key == AllTheThingsProfiles.Assignments[app.GUID] then
			AllTheThingsProfiles.Assignments[app.GUID] = nil
			settings.ApplyProfile()
			-- (a profile switch changes every setting at once: the UpdateMode which follows the deletion always
			-- recalculates, whatever the Skip:AutoRefresh of the Default profile)
			settings:ForceRefreshFromToggle()
		end
		-- deleting a profile used by other characters, they too will reset to default
		for char,profKey in pairs(AllTheThingsProfiles.Assignments) do
			if profKey == key then
				AllTheThingsProfiles.Assignments[char] = nil
			end
		end
		if AllTheThingsProfiles.SkipNext then AllTheThingsProfiles.SkipNext[key] = nil end
		settings.RenameAutomaticProfile(key, nil)
		return true
	end
end
local function IsDefaultProfile(key)
	return key == "Default" or key == DEFAULT
end
-- Returns the keys of all Profiles in the order chosen by the player, followed by any others alphabetically
settings.GetProfileOrder = function(self)
	local keys = {}
	if not AllTheThingsProfiles then return keys end
	local profiles, added = AllTheThingsProfiles.Profiles, {}
	if AllTheThingsProfiles.Order then
		for _,key in ipairs(AllTheThingsProfiles.Order) do
			if profiles[key] and not added[key] then
				keys[#keys + 1] = key
				added[key] = true
			end
		end
	end
	local others = {}
	for key in pairs(profiles) do
		if not added[key] then others[#others + 1] = key end
	end
	app.Sort(others, app.SortDefaults.Strings)
	for _,key in ipairs(others) do keys[#keys + 1] = key end
	return keys
end
-- Moves a Profile up (-1) or down (1) in the order
settings.MoveProfile = function(self, key, offset)
	local keys = settings:GetProfileOrder()
	local index = app.indexOf(keys, key)
	local target = index and index + offset
	if not target or target < 1 or target > #keys then return end
	keys[index], keys[target] = keys[target], keys[index]
	AllTheThingsProfiles.Order = keys
	return true
end
-- Gives a Profile a new name, keeping its settings, the characters which use it and its place in the order
settings.RenameProfile = function(self, key, newKey)
	if not AllTheThingsProfiles or not key or IsDefaultProfile(key) then return end
	newKey = newKey and newKey:match("^%s*(.-)%s*$")
	if not newKey or newKey == "" or IsDefaultProfile(newKey) or AllTheThingsProfiles.Profiles[newKey] then return end
	local profiles = AllTheThingsProfiles.Profiles
	if not profiles[key] then return end
	local keys = settings:GetProfileOrder()
	profiles[newKey] = profiles[key]
	profiles[key] = nil
	for char,profKey in pairs(AllTheThingsProfiles.Assignments) do
		if profKey == key then
			AllTheThingsProfiles.Assignments[char] = newKey
		end
	end
	keys[app.indexOf(keys, key)] = newKey
	AllTheThingsProfiles.Order = keys
	local skipped = AllTheThingsProfiles.SkipNext
	if skipped and skipped[key] then
		skipped[key] = nil
		skipped[newKey] = true
	end
	settings.RenameAutomaticProfile(key, newKey)
	return true
end
-- Automatic Profiles: a Profile which is used while the character is in a situation, which is a kind of instance
-- (for the account: dungeon, raid, pvp) or a specialization (for each character: spec1, spec2, ...).
-- Leaving the situation brings back the Profile from before, unless the player switched Profiles in the meantime.
local function GetInstanceSituation()
	local inInstance, instanceType = IsInInstance()
	if not inInstance then return end
	if instanceType == "party" then return "dungeon" end
	if instanceType == "raid" then return "raid" end
	if instanceType == "pvp" or instanceType == "arena" then return "pvp" end
end
local function GetAutomaticRules(situation, create)
	if not AllTheThingsProfiles then return end
	if situation:sub(1, 4) == "spec" then
		local bySpec = AllTheThingsProfiles.AutoSpec
		if not bySpec then
			if not create then return end
			bySpec = {}
			AllTheThingsProfiles.AutoSpec = bySpec
		end
		local rules = bySpec[app.GUID]
		if not rules and create then
			rules = {}
			bySpec[app.GUID] = rules
		end
		return rules
	end
	if not AllTheThingsProfiles.Auto and create then AllTheThingsProfiles.Auto = {} end
	return AllTheThingsProfiles.Auto
end
settings.GetAutomaticProfile = function(self, situation)
	local rules = GetAutomaticRules(situation)
	local key = rules and rules[situation]
	return key and AllTheThingsProfiles.Profiles[key] and key or nil
end
settings.SetAutomaticProfile = function(self, situation, key)
	local rules = GetAutomaticRules(situation, true)
	if rules then rules[situation] = key end
	settings:UpdateAutomaticProfile()
end
-- Keeps the automatic Profiles when a Profile is renamed, or forgets them when it's deleted (newKey nil)
settings.RenameAutomaticProfile = function(key, newKey)
	if not AllTheThingsProfiles then return end
	local function Rename(rules)
		for situation,profile in pairs(rules) do
			if profile == key then rules[situation] = newKey end
		end
	end
	if AllTheThingsProfiles.Auto then Rename(AllTheThingsProfiles.Auto) end
	for _,rules in pairs(AllTheThingsProfiles.AutoSpec or app.EmptyTable) do Rename(rules) end
	for _,state in pairs(AllTheThingsProfiles.AutoReturn or app.EmptyTable) do
		if state.base == key then state.base = newKey or "Default" end
		if state.auto == key then state.auto = newKey end
	end
end
settings.UpdateAutomaticProfile = function(self)
	if not AllTheThingsProfiles or not app.GUID then return end
	-- an instance comes before the specialization
	local wanted = GetInstanceSituation()
	wanted = wanted and self:GetAutomaticProfile(wanted)
	if not wanted and GetSpecialization then
		local spec = GetSpecialization()
		wanted = spec and self:GetAutomaticProfile("spec" .. spec)
	end
	local returns = AllTheThingsProfiles.AutoReturn
	local state = returns and returns[app.GUID]
	local current, target = self:GetProfile(), nil
	if wanted then
		if not state then
			returns = returns or {}
			AllTheThingsProfiles.AutoReturn = returns
			state = { base = current }
			returns[app.GUID] = state
		end
		-- only when the situation asks for another profile, so switching by hand in between sticks
		if state.auto ~= wanted then
			state.auto = wanted
			target = wanted
		end
	elseif state then
		returns[app.GUID] = nil
		-- a profile which the player chose by hand in the meantime stays
		if current == state.auto then
			target = AllTheThingsProfiles.Profiles[state.base] and state.base or "Default"
		end
	end
	if target and target ~= current then
		local announceProfile = settings:Get("Profile:ShowProfileLoadedMessage")
		settings:Set("Profile:ShowProfileLoadedMessage", true)
		settings:SetProfile(target)
		settings:ApplyProfile()
		-- (a profile switch changes every setting at once, so it always recalculates, whatever the Skip:AutoRefresh of the new profile)
		settings:UpdateMode("FORCE")
		settings:Set("Profile:ShowProfileLoadedMessage", announceProfile)
	end
end
do
	local frame = CreateFrame("Frame")
	frame:SetScript("OnEvent", function() settings:UpdateAutomaticProfile() end)
	app.AddEventHandler("OnReady", function()
		for _,event in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA", "PLAYER_SPECIALIZATION_CHANGED" }) do
			-- not every version of the game has every event
			pcall(frame.RegisterEvent, frame, event)
		end
		settings:UpdateAutomaticProfile()
	end)
end
-- Sharing Profiles as text. The format is read by a parser of its own, so a pasted text can never run code.
-- Values: t / f (booleans), n<number>, s<text>, {<key>=<value>;...} with keys n<number> or s<text>.
-- Backslashes escape the characters \ { } = ; inside texts.
local PROFILE_TEXT_PREFIX, PROFILE_TEXT_DEPTH = "!ATT1!", 4
local ProfileSections = { General = true, Tooltips = true, Seasonal = true, Unobtainable = true, Filters = true, Fillers = true }
local function EscapeProfileText(text)
	return (text:gsub("[\\{}=;]", "\\%0"))
end
local function SerializeProfileValue(value, depth)
	local valueType = type(value)
	if valueType == "boolean" then
		return value and "t" or "f"
	elseif valueType == "number" then
		return "n" .. ("%.17g"):format(value)
	elseif valueType == "string" then
		return "s" .. EscapeProfileText(value)
	elseif valueType == "table" and depth < PROFILE_TEXT_DEPTH then
		local parts = {}
		for key,inner in pairs(value) do
			local keyText = type(key) == "string" and ("s" .. EscapeProfileText(key))
				or type(key) == "number" and ("n" .. ("%.17g"):format(key))
			local valueText = keyText and SerializeProfileValue(inner, depth + 1)
			if valueText then parts[#parts + 1] = keyText .. "=" .. valueText end
		end
		-- the same settings always give the same text
		table.sort(parts)
		return "{" .. table.concat(parts, ";") .. "}"
	end
end
local function ParseProfileText(text)
	local position, length = 1, #text
	local function ReadText()
		local characters = {}
		while position <= length do
			local character = text:sub(position, position)
			if character == "\\" then
				characters[#characters + 1] = text:sub(position + 1, position + 1)
				position = position + 2
			elseif character == "=" or character == ";" or character == "{" or character == "}" then
				break
			else
				characters[#characters + 1] = character
				position = position + 1
			end
		end
		return table.concat(characters)
	end
	local function ReadValue(depth)
		local kind = text:sub(position, position)
		position = position + 1
		if kind == "t" then return true
		elseif kind == "f" then return false
		elseif kind == "n" then return tonumber(ReadText())
		elseif kind == "s" then return ReadText()
		elseif kind == "{" and depth < PROFILE_TEXT_DEPTH then
			local result = {}
			if text:sub(position, position) == "}" then
				position = position + 1
				return result
			end
			while true do
				-- keys are texts or numbers
				local keyKind = text:sub(position, position)
				if keyKind ~= "s" and keyKind ~= "n" then return end
				local key = ReadValue(depth + 1)
				if key == nil or text:sub(position, position) ~= "=" then return end
				position = position + 1
				local value = ReadValue(depth + 1)
				if value == nil then return end
				result[key] = value
				local separator = text:sub(position, position)
				position = position + 1
				if separator == "}" then return result end
				if separator ~= ";" then return end
			end
		end
	end
	local value = ReadValue(0)
	if position <= length then return end
	return value
end
-- Returns a text which holds all the settings of a Profile
settings.ExportProfile = function(self, key)
	local profile = AllTheThingsProfiles and AllTheThingsProfiles.Profiles[key]
	if not profile then return end
	local sections = {}
	for section in pairs(ProfileSections) do
		if type(profile[section]) == "table" then sections[section] = profile[section] end
	end
	return PROFILE_TEXT_PREFIX .. SerializeProfileValue({ name = key, settings = sections }, 0)
end
-- Creates a new Profile from an exported text, named 'name' or else as it was exported, and returns its name
settings.ImportProfile = function(self, text, name)
	if not AllTheThingsProfiles or type(text) ~= "string" then return end
	text = text:gsub("[\r\n]", ""):match("^%s*(.-)%s*$")
	if text:sub(1, #PROFILE_TEXT_PREFIX) ~= PROFILE_TEXT_PREFIX then return end
	local data = ParseProfileText(text:sub(#PROFILE_TEXT_PREFIX + 1))
	if type(data) ~= "table" or type(data.settings) ~= "table" then return end
	name = name and name:match("^%s*(.-)%s*$") or ""
	if name == "" then name = type(data.name) == "string" and data.name:match("^%s*(.-)%s*$") or "" end
	if name == "" or IsDefaultProfile(name) then name = L.PROFILE_IMPORTED_NAME end
	-- don't replace an existing profile
	local profiles, newName, number = AllTheThingsProfiles.Profiles, name, 1
	while profiles[newName] do
		number = number + 1
		newName = name .. " (" .. number .. ")"
	end
	local raw = settings:NewProfile(newName)
	if not raw then return end
	for section,values in pairs(data.settings) do
		if ProfileSections[section] and type(values) == "table" then raw[section] = values end
	end
	return newName
end
-- Whether the Next Profile keybind passes over a Profile
settings.IsProfileSkipped = function(self, key)
	return AllTheThingsProfiles and AllTheThingsProfiles.SkipNext and AllTheThingsProfiles.SkipNext[key] or false
end
settings.SetProfileSkipped = function(self, key, skipped)
	if not AllTheThingsProfiles or not key then return end
	if skipped then
		AllTheThingsProfiles.SkipNext = AllTheThingsProfiles.SkipNext or {}
		AllTheThingsProfiles.SkipNext[key] = true
	elseif AllTheThingsProfiles.SkipNext then
		AllTheThingsProfiles.SkipNext[key] = nil
	end
end
-- Gets the Profile for the current character
settings.GetProfile = function(self, localized)
	if AllTheThingsProfiles then
		return AllTheThingsProfiles.Assignments[app.GUID] or (localized and DEFAULT or "Default")
	end
end
-- Sets a Profile for the current character
settings.SetProfile = function(self, key)
	if AllTheThingsProfiles and key then
		-- don't assign Default... it's Default...
		if key == "Default" then key = nil end
		AllTheThingsProfiles.Assignments[app.GUID] = key
	end
end
-- Creates the data structures and initial 'Default' profiles for ATT
settings.SetupProfiles = function()
	-- base profiles containers
	local ATTProfiles = {
		Profiles = {},
		Assignments = {},
	};
	AllTheThingsProfiles = ATTProfiles;
	local default = app.Settings:NewProfile(DEFAULT);
	-- copy various existing settings that are now Profiled
	if AllTheThingsSettings then
		-- General Settings
		if AllTheThingsSettings.General then
			for k,v in pairs(AllTheThingsSettings.General) do
				default.General[k] = v;
			end
		end
		-- Tooltip Settings
		if AllTheThingsSettings.Tooltips then
			for k,v in pairs(AllTheThingsSettings.Tooltips) do
				default.Tooltips[k] = v;
			end
		end
		-- Seasonal Filters
		if AllTheThingsSettings.Seasonal then
			for k,v in pairs(AllTheThingsSettings.Seasonal) do
				default.Seasonal[k] = v;
			end
		end
		-- Unobtainable Filters
		if AllTheThingsSettings.Unobtainable then
			for k,v in pairs(AllTheThingsSettings.Unobtainable) do
				default.Unobtainable[k] = v and true or nil;
			end
		end
	end

	-- pull in window data for the default profile
	for _,window in pairs(app.Windows) do
		window:RecordSettings();
	end

	app.print("Initialized ATT Profiles!");

	-- delete old variables
	AllTheThingsSettings = nil;
end
-- Applies the profile for the current character as the base settings table
settings.ApplyProfile = function(self)
	-- Setup the use of profiles after a short delay to ensure that the layout window positions are collected
	if not AllTheThingsProfiles then settings.SetupProfiles(); end

	local key = settings:GetProfile()
	RawSettings = AllTheThingsProfiles.Profiles[key] or settings:NewProfile(key)
	if RawSettings then
		SetupRawSettings()

		-- when applying a profile, clean out any 'false' Unobtainable keys for cleaner settings storage
		-- for non-defaulted fields
		local unobCopy = app.CloneDictionary(RawSettings.Unobtainable)
		-- this key is no longer used
		unobCopy.DoFiltering = false
		for unobID,set in pairs(unobCopy) do
			if not set and not UnobtainableSettingsBase.__index[unobID] then
				RawSettings.Unobtainable[unobID] = nil
			end
		end

		-- 'Seasonal' set of filters is no longer used
		RawSettings.Seasonal = nil
	end

	-- Ensure the window settings of this Profile are loaded
	-- TODO: use Settings.OnApplyProfile event
	if app.LoadSettingsForAllWindows then
		app.LoadSettingsForAllWindows()
	end
	app.HandleEvent("Settings.OnApplyProfile", key)
	return RawSettings and true or nil
end
local OldSuffixConversion = {
	MiniList = "CurrentInstance"
}
-- TEMP function to ensure profile is referenced for any custom window layouts which already exist in a Profile
-- Eventually moving to a Layout system
settings.GetWindowSettingsFromProfile = function(suffix, windowSettings)
	-- should be a Global setting but can deal with the conversion when Layouts become a thing
	windowSettings.scale = settings:GetTooltipSetting(suffix == "Prime" and "MainListScale" or "MiniListScale") or 1
	local rBg, gBg, bBg, aBg, rBd, gBd, bBd, aBd = settings.GetWindowColors()
	windowSettings.backdropColor = { rBg, gBg, bBg, aBg }
	windowSettings.borderColor = { rBd, gBd, bBd, aBd }
	-- app.PrintDebug("GetWindowSettingsFromProfile",suffix,OldSuffixConversion[suffix])

	local profileWindows = RawSettings and RawSettings.Windows
	if not profileWindows then return end

	-- need to allow some suffixes from old Retail to new common ones
	local points = profileWindows[suffix] or profileWindows[OldSuffixConversion[suffix]]
	if points then
		-- TODO: this is only 1 point
		for _,point in ipairs(points) do
			windowSettings.point = point.Point
			windowSettings.relativeTo = nil
			windowSettings.relativePoint = point.PointRef
			windowSettings.x = point.X
			windowSettings.y = point.Y
		end
		windowSettings.width = points.Width
		windowSettings.height = points.Height
		windowSettings.visible = points.visible
		windowSettings.isLocked = points.Locked
	end
end
-- TEMP function to ensure profile is updated with any changed window layouts which already exist in a Profile
-- Eventually moving to a Layout system
settings.SetWindowSettingsToProfile = function(suffix, windowSettings)
	local profileWindows = RawSettings and RawSettings.Windows
	if not profileWindows then return end

	local points = profileWindows[suffix]
	if not points then
		-- is the profile saved with old window suffix?
		-- if so, then swap it to the new suffix
		points = profileWindows[OldSuffixConversion[suffix]]
		if points then
			profileWindows[suffix] = points
			profileWindows[OldSuffixConversion[suffix]] = nil
		end
	end

	local point = points and points[1]

	-- don't add/update Profile settings if there currently are none
	if not point then
		-- clear out if there's any unused data leftover
		profileWindows[suffix] = nil
		return
	end

	point.Point       = windowSettings.point
	point.PointRef    = windowSettings.relativePoint
	point.X           = windowSettings.x
	point.Y           = windowSettings.y
	points.Width      = windowSettings.width
	points.Height     = windowSettings.height
	points.Locked     = windowSettings.isLocked
	points.visible    = windowSettings.visible
end
settings.Get = function(self, setting)
	return RawSettings.General[setting];
end
settings.GetValue = function(self, container, setting)
	local settingscontainer = RawSettings[container]
	if not settingscontainer then
		return
	end
	return settingscontainer[setting]
end
settings.GetDefaultFilter = function(self, filterID)
	return FilterSettingsBase.__index[filterID]
end
local RawFilters
local function SetRawFilters()
	RawFilters = RawSettings.Filters
end
-- TODO: maybe later we can use OnSettingChanged to trigger UpdateMode when needed by the setting
-- instead of having UpdateMode tacked into a thousand individual checkboxes and buttons
-- app.AddEventHandler("OnSettingChanged", SetRawFilters);
-- app.AddEventHandler("OnSettingsNeedsRefresh", SetRawFilters);
app.AddEventHandler("Settings.OnApplyProfile", SetRawFilters)
settings.ResetFilters = function(self, expected)
	wipe(RawFilters)
	if expected and type(expected) == "table" then
		for k,v in next,expected do
			RawFilters[k] = v
		end
	end
end
settings.GetFilter = function(self, filterID)
	return RawFilters[filterID];
end
-- skipUpdate: for callers changing many filters at once, which call UpdateMode themselves once they're done
settings.SetFilter = function(self, filterID, value, skipUpdate)
	RawFilters[filterID] = value;
	if not skipUpdate then
		settings:UpdateMode(1);
	end
end
settings.GetRawSettings = function(self, name)
	return RawSettings[name];
end
-- Applies a metatable (to provide Defaults) for a given settings Container if one is not already defined
settings.ApplySettingsMetatable = function(self, container, meta)
	local settingscontainer = RawSettings[container]
	if not settingscontainer then
		settingscontainer = setmetatable({}, meta)
		RawSettings[container] = settingscontainer
	elseif not getmetatable(settingscontainer) then
		setmetatable(settingscontainer, meta)
		RawSettings[container] = settingscontainer
	end
end
-- The parts of a mode are arranged by the format of the locale, since their order differs between languages
local function Trim(text)
	return text and text:match("^%s*(.-)%s*$") or "";
end
local function FormatMode(who, kind, extra)
	local parts = { WHO = Trim(who), TYPE = Trim(kind), EXTRA = Trim(table.concat(extra, " ")), MODE = Trim(L.MODE) };
	local text = L.MODE_FORMAT:gsub("{(%u+)}", function(key) return parts[key] or ""; end);
	-- Colored parts (e.g. "Insane |r") end in a space inside the color code, which would double up with the separator
	text = text:gsub("%s+(|r)", "%1");
	return Trim((text:gsub("%s+", " ")));
end
-- What is tracked, as the mode's name and the Start page's cards see it:
-- tracking is "none", "only" (one or two Things), "insane", "ranked", "core", "some" (no appearances) or nil
local function GetTrackingInfo(self)
	local solo = not app.MODE_DEBUG_OR_ACCOUNT
	local keyPrefix, thingName, thingActive
	local insaneTotalCount, insaneCount = 0, 0;
	local rankedTotalCount, rankedCount = 0, 0;
	local coreTotalCount, coreCount = 0, 0;
	local totalThingCount, thingCount, things = 0, 0, {};
	for key,_ in pairs(GeneralSettingsBase.__index) do
		keyPrefix, thingName = (":"):split(key)
		if keyPrefix == "Thing" or keyPrefix == "ExpansionFilter" then
			totalThingCount = totalThingCount + 1
			thingActive = settings:Get(key);
			if thingActive then
				-- Only 'Things' in General settings count towards the mode string, and those which belong to
				-- another Thing (Heirloom Upgrades, Quest Objectives) only while that one is enabled
				if keyPrefix == "Thing" and IsThingEnabled(thingName) then
					thingCount = thingCount + 1
					things[#things + 1] = thingName
				end
				if self.RequiredForInsaneMode[thingName] then
					insaneTotalCount = insaneTotalCount + 1;
					insaneCount = insaneCount + 1;
				end
				if self.RequiredForRankedMode[thingName] then
					rankedTotalCount = rankedTotalCount + 1;
					rankedCount = rankedCount + 1;
				end
				if self.RequiredForCoreMode[thingName] then
					coreTotalCount = coreTotalCount + 1;
					coreCount = coreCount + 1;
				end
			else
				if self.RequiredForInsaneMode[thingName] then
					insaneTotalCount = insaneTotalCount + 1;
				end
				if self.RequiredForRankedMode[thingName] then
					rankedTotalCount = rankedTotalCount + 1;
				end
				if self.RequiredForCoreMode[thingName] then
					coreTotalCount = coreTotalCount + 1;
				end
			end
		elseif solo and keyPrefix == "AccountWide"
			and not settings.ForceAccountWide[thingName]
			and settings:Get(key)
			and settings:Get("Thing:"..thingName) then
			solo = false
		end
	end
	local hasAllInsaneFilters = true
	if not settings:Get("Profile:DefaultFilters") then
		if settings:Get("AccountMode") then
			for filterID, v in pairs(app.EquipmentFilters) do
				if not settings:GetFilter(filterID) then
					hasAllInsaneFilters = false
					break
				end
			end
		else
			for filterID in pairs(app.Presets[app.Class]) do
				if not settings:GetFilter(filterID) then
					hasAllInsaneFilters = false
					break
				end
			end
		end
	end
	local tracking
	if thingCount == 0 then
		tracking = "none"
	elseif thingCount <= 2 then
		tracking = "only"
	elseif insaneCount == insaneTotalCount and hasAllInsaneFilters then
		-- only Insane if not hiding anything!
		if not settings:NonMode() then tracking = "insane" end
	elseif rankedCount == rankedTotalCount then
		-- only Ranked if not hiding anything!
		if not settings:NonMode() then tracking = "ranked" end
	elseif coreCount == coreTotalCount then
		-- only Core if not hiding anything!
		if not settings:NonMode() then tracking = "core" end
	elseif not settings:Get("Thing:Transmog") and self.RequiredForInsaneMode.Transmog then
		tracking = "some"
	end
	return tracking, things, solo
end
-- The kind of tracking whose card is active on the Start page (none, core, ranked or insane), or nil for Custom
settings.GetTrackingMode = function(self)
	if app.MODE_DEBUG then return end
	local tracking = GetTrackingInfo(self)
	if tracking == "none" or tracking == "core" or tracking == "ranked" or tracking == "insane" then return tracking end
end
settings.GetModeString = function(self)
	-- who: the character, the account or debug; kind: how appearances are collected; extra: what is tracked
	local who, kind, extra, suffix = "", "", {}, "";
	if settings:Get("Thing:Transmog") or app.MODE_DEBUG then
		if self:Get("Completionist") then
			kind = L.TITLE_COMPLETIONIST;
		else
			kind = L.TITLE_UNIQUE_APPEARANCE;
		end
	end
	if app.MODE_DEBUG then
		who = L.TITLE_DEBUG;
	else
		if app.MODE_ACCOUNT then
			if self:Get("FactionMode") then
				local englishFaction = UnitFactionGroup("player")
				if englishFaction == "Alliance" then
					who = L.TITLE_ALLIANCE;
				elseif englishFaction == "Horde" then
					who = L.TITLE_HORDE;
				else
					who = L.TITLE_NEUTRAL;
				end
			else
				who = L.TITLE_ACCOUNT;
			end
		elseif self:Get("MainOnly") and not self:Get("Completionist") then
			who = app.ClassName;
			suffix = L.TITLE_MAIN_ONLY;
		else
			who = app.ClassName;
		end

		local tracking, things, solo = GetTrackingInfo(self)
		if tracking == "none" then
			extra[#extra + 1] = L.TITLE_NONE_THINGS;
		elseif tracking == "only" then
			extra[#extra + 1] = (things[2] and (things[1] .. " + " .. things[2]) or things[1]) .. L.TITLE_ONLY;
		elseif tracking == "insane" then
			extra[#extra + 1] = L.TITLE_INSANE;
		elseif tracking == "ranked" then
			extra[#extra + 1] = L.TITLE_RANKED;
		elseif tracking == "core" then
			extra[#extra + 1] = L.TITLE_CORE;
		elseif tracking == "some" then
			extra[#extra + 1] = L.TITLE_SOME_THINGS;
		end
		if solo then
			table.insert(extra, 1, L.TITLE_SOLO);
		end
	end
	local mode = FormatMode(who, kind, extra) .. suffix;
	if self:Get("Filter:ByLevel") then
		mode = L.TITLE_LEVEL .. app.Level .. " " .. mode;
	end
	-- Waiting on Refresh to properly show values
	if self.NeedsRefresh then
		mode = L.AFTER_REFRESH .. mode
	end
	return mode;
end
-- The progress and short mode for sharing, e.g. as a Discord server profile: "30.49% SIC" (with the infinity emoji in Forever).
-- Discord only turns ":infinity:" into the emoji in the message box, so the character itself (U+267E + U+FE0F) is used.
local INFINITY_EMOJI = "\226\153\190\239\184\143";
settings.GetProfileString = function(self)
	-- The main list only knows its totals once it has been updated, which doesn't happen while it was never shown
	local prime = app:GetWindow("Prime");
	local data = prime and prime.data;
	-- (or are incomplete while its Update is being done over many frames)
	if data and prime.FinishUpdate then prime:FinishUpdate(); end
	if data and (not data.TLUG or not data.total) and prime.ForceUpdate then
		prime:ForceUpdate(true);
		data = prime.data;
	end
	local total = data and data.total;
	local text = self:GetShortModeString();
	if total and total > 0 then
		text = ("%.2f%% %s"):format((data.progress or 0) / total * 100, text);
	end
	if app.IsForever then text = text .. " " .. INFINITY_EMOJI; end
	return text;
end
settings.GetShortModeString = function(self)
	if app.MODE_DEBUG then
		return "D";
	else
		local things = {}
		local thingCount = 0
		local totalThingCount = 0
		local keyPrefix, thingName, thingActive
		local insaneTotalCount, insaneCount = 0, 0;
		local rankedTotalCount, rankedCount = 0, 0;
		local coreTotalCount, coreCount = 0, 0;
		local solo = not app.MODE_DEBUG_OR_ACCOUNT
		for key,_ in pairs(GeneralSettingsBase.__index) do
			keyPrefix, thingName = (":"):split(key)
			if keyPrefix == "Thing" or keyPrefix == "ExpansionFilter" then
				totalThingCount = totalThingCount + 1
				thingActive = settings:Get(key);
				if thingActive then
					-- Things which belong to another Thing (Heirloom Upgrades, Quest Objectives) only count while that one is enabled
					if keyPrefix ~= "Thing" or IsThingEnabled(thingName) then
						thingCount = thingCount + 1
						things[#things + 1] = thingName
					end
					if self.RequiredForInsaneMode[thingName] then
						insaneTotalCount = insaneTotalCount + 1;
						insaneCount = insaneCount + 1;
					end
					if self.RequiredForRankedMode[thingName] then
						rankedTotalCount = rankedTotalCount + 1;
						rankedCount = rankedCount + 1;
					end
					if self.RequiredForCoreMode[thingName] then
						coreTotalCount = coreTotalCount + 1;
						coreCount = coreCount + 1;
					end
				else
					if self.RequiredForInsaneMode[thingName] then
						insaneTotalCount = insaneTotalCount + 1;
					end
					if self.RequiredForRankedMode[thingName] then
						rankedTotalCount = rankedTotalCount + 1;
					end
					if self.RequiredForCoreMode[thingName] then
						coreTotalCount = coreTotalCount + 1;
					end
				end
			elseif solo and keyPrefix == "AccountWide"
				and not settings.ForceAccountWide[thingName]
				and settings:Get(key)
				and settings:Get("Thing:"..thingName) then
				solo = false
			end
		end
		local hasAllInsaneFilters = true
		if not settings:Get("Profile:DefaultFilters") then
			if settings:Get("AccountMode") then
				for filterID, v in pairs(app.EquipmentFilters) do
					if not settings:GetFilter(filterID) then
						hasAllInsaneFilters = false
						break
					end
				end
			else
				for filterID in pairs(app.Presets[app.Class]) do
					if not settings:GetFilter(filterID) then
						hasAllInsaneFilters = false
						break
					end
				end
			end
		end
		local style = ""
		if thingCount == 0 then
			style = "N"
		elseif insaneCount == insaneTotalCount and hasAllInsaneFilters then
			-- only Insane if not hiding anything!
			if settings:NonMode() then
				-- don't add Insane :)
			else
				style = "I"
			end
		elseif rankedCount == rankedTotalCount then
			-- only Ranked if not hiding anything!
			if settings:NonMode() then
				-- don't add Ranked :)
			else
				style = "R"
			end
		elseif coreCount == coreTotalCount then
			-- only Core if not hiding anything!
			if settings:NonMode() then
				-- don't add Core :)
			else
				style = "C"
			end
		else
			style = ""
		end
		if solo then
			style = "S"..style
		end
		-- Waiting on Refresh to properly show values
		if self.NeedsRefresh then
			style = "R: " .. style
		end
		if self:Get("Completionist") then
			if app.MODE_ACCOUNT then
				return style .. "AC"
			else
				return style .. "C"
			end
		else
			if app.MODE_ACCOUNT then
				return style .. "AU"
			elseif self:Get("MainOnly") then
				return style .. "UM"
			else
				return style .. "U"
			end
		end
	end
end
settings.GetTooltipSetting = function(self, setting)
	return RawSettings.Tooltips[setting];
end
-- Whether a setting differs from ATT's default. Unset and disabled are the same.
settings.IsTooltipSettingChanged = function(setting)
	return (RawSettings.Tooltips[setting] or false) ~= (TooltipSettingsBase.__index[setting] or false);
end
settings.GetTooltipSettingDefault = function(setting)
	return TooltipSettingsBase.__index[setting];
end
settings.GetSettingDefault = function(setting)
	return GeneralSettingsBase.__index[setting];
end
settings.IsSettingChanged = function(setting)
	return (RawSettings.General[setting] or false) ~= (GeneralSettingsBase.__index[setting] or false);
end
local ModifierFuncs = {
	["Shift"] = IsShiftKeyDown,
	["Ctrl"] = IsControlKeyDown,
	["Alt"] = IsAltKeyDown,
	["Cmd"] = IsMetaKeyDown,
}
settings.GetTooltipSettingWithMod = function(self, setting)
-- only returns 'true' for the requested TooltipSetting if the Setting's associated Modifier key is currently being pressed
	local v = RawSettings.Tooltips[setting]
	if not v then return v end
	local k = RawSettings.Tooltips[setting..":Mod"]
	if k == "None" then
		return v
	end
	local func = ModifierFuncs[k]
	if func and func() then
		return v
	end
end
-- TODO: I think these settings events should just concat their full qualifier with only the value as the parameter
settings.Set = function(self, setting, value)
	RawSettings.General[setting] = value;
	app.HandleEvent("Settings.OnSet","General",setting,value)
	-- app.HandleEvent("Settings.OnSet.General."..setting,value)
	self:Refresh();
end
settings.SetValue = function(self, container, setting, value)
	local settingscontainer = RawSettings[container]
	if not settingscontainer then
		settingscontainer = {}
		RawSettings[container] = settingscontainer
	end
	settingscontainer[setting] = value
	app.HandleEvent("Settings.OnSet",container,setting,value)
	-- app.HandleEvent("Settings.OnSet."..container.."."..setting,value)
	self:Refresh()
end
settings.SetTooltipSetting = function(self, setting, value)
	RawSettings.Tooltips[setting] = value;
	-- Clearing a setting (nil) makes its default apply again
	app.HandleEvent("Settings.OnSet","Tooltips",setting,RawSettings.Tooltips[setting])
	-- app.HandleEvent("Settings.OnSet.Tooltips."..setting,value)
	app.WipeSearchCache();
	self:Refresh();
end
settings.GetUnobtainableFilter = function(self, u)
	return not u or RawSettings.Unobtainable[u];
end
settings.SetUnobtainableFilter = function(self, u, value)
	self:SetValue("Unobtainable", u, value)
	self:UpdateMode(1);
end

settings.Objects = {};
local function Refresh()
	local objects = settings.Objects
	-- app.PrintDebug("Settings.Refresh",objects and #objects)
	if objects then
		for _,object in ipairs(objects) do
			if object.OnRefresh then object:OnRefresh() end
			if object.RefreshChildren then object:RefreshChildren() end
		end
	end
	-- app.PrintDebug("Settings.Refresh:Done")
end
app.AddEventHandler("OnRefreshSettings", Refresh)
settings.Refresh = app.EmptyFunction	-- Refresh triggers when Initializing Settings, which we don't want to do anything yet
-- setup settings refresh functionality once Startup is done
-- there's some tooltip settings updates during quest refresh triggered during Onstartup
-- that inadvertently trigger an unexpected settings refresh which delays the loading sequence
-- by a micro-amount. Let's just avoid refreshing the settings until OnStartupDone
app.AddEventHandler("OnStartupDone", function()
	settings.Refresh = function(self, source)
		-- app.PrintDebug("settings.Refresh",source)
		app.CallbackEvent("OnRefreshSettings");
	end
	-- do an immediate Refresh as well
	Refresh()
end)

local function Mixin(o, mixin)
	for k,v in pairs(mixin) do
		o[k] = v;
	end
	return o;
end
local ATTSettingsObjectMixin, ATTSettingsPanelMixin;
-- Mixins
ATTSettingsObjectMixin = {
	-- Performs SetPoint anchoring against the 'other' frame to align this Checkbox below it. Allows an 'indent' which defines how many steps of indentation to
	-- apply either positive (right) or negative (left), or specifying another frame against which to LEFT-align
	AlignBelow = function(self, other, indent, add)
		if type(indent) == "number" then
			self:SetPoint("TOPLEFT", other, "BOTTOMLEFT", indent * 8, add or 4)
		elseif type(indent) == "table" then
			self:SetPoint("TOP", other, "BOTTOM", 0, add or 4)
			self:SetPoint("LEFT", indent, "LEFT")
		else
			self:SetPoint("TOPLEFT", other, "BOTTOMLEFT", 0, add or 4)
		end
		return self
	end,
	-- Performs SetPoint anchoring against the 'other' frame to align this Checkbox after it (right)
	AlignAfter = function(self, other, add)
		local text = other.Text
		add = add or 0;
		if text and text:GetText() then
			self:SetPoint("TOP", other, "TOP")
			self:SetPoint("LEFT", other.Text, "RIGHT", 4 + add, 0)
		else
			self:SetPoint("LEFT", other, "RIGHT", -4 + add, 0)
		end
		return self
	end,
	-- Disables, checks, fades the checkbox
	OnRefreshCheckedDisabled = function(self)
		if self.SetChecked then
			self:SetChecked(true)
		end
		if self.Disable then
			self:Disable()
		end
		if self.SetAlpha then
			self:SetAlpha(0.4)
		end
	end,
	-- Creates a font string attached to the top of the provided frame with the given text
	AddLabel = function(self, text)
		local label = self:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
		Mixin(label, ATTSettingsObjectMixin);
		self:RegisterObject(label);
		label:SetPoint("BOTTOMLEFT", self, "TOPLEFT", 0, -2)
		label:SetJustifyH("LEFT")
		label:SetHeight(18)
		label:SetText(text)
		return label
	end,
	MarkAsWIP = function(self)
		local wip = self:CreateTexture(nil, "OVERLAY");
		wip:SetPoint("LEFT", self.Text or self, "RIGHT", 2, 0);
		wip:SetTexture(app.asset("WIP"));
		wip:SetScale(0.5);
		--wip:SetRotation(-270);
		wip:Show();
	end,
	-- Registers an Object within itself
	RegisterObject = function(self, o)
		local objects = self.Objects
		if not objects then
			objects = {}
			self.Objects = objects;
		end
		objects[#objects+1] = o
	end,
	-- Allows an Object to Refresh all Objects
	RefreshChildren = function(self)
		local objects = self.Objects
		if objects then
			for _,object in ipairs(objects) do
				if object.OnRefresh then object:OnRefresh() end
				if object.RefreshChildren then object:RefreshChildren() end
			end
		end
	end
};
ATTSettingsPanelMixin = {
	-- Create a header label
	CreateHeaderLabel = function(self, text)
		-- Create the header label
		local headerLabel = self:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
		Mixin(headerLabel, ATTSettingsObjectMixin);
		self:RegisterObject(headerLabel);
		headerLabel:SetJustifyH("LEFT")
		headerLabel:SetText(text)
		headerLabel:SetWordWrap(false)
		headerLabel:Show()

		-- Return the header label
		return headerLabel
	end,
	-- Create a text label, which defaults to the entire width of the options frame
	CreateTextLabel = function(self, text)
		-- Create the text label
		local textLabel = self:CreateFontString(nil, "ARTWORK", "GameFontNormal")
		Mixin(textLabel, ATTSettingsObjectMixin);
		self:RegisterObject(textLabel);
		textLabel:SetJustifyH("LEFT")
		textLabel:SetText(text)
		textLabel:SetWidth(640)	-- This can be manually adjusted afterwards to 320 for half-columns
		textLabel:Show()

		-- Return the text label
		return textLabel
	end,
	CreateCheckBox = function(self, text, OnRefresh, OnClick)
		if not text then
			app.print("Invalid Checkbox Info")
			text = "INVALID CHECKBOX"
		end
		--- Settings checkbox with an ATT text label and refresh/click handlers.
		---@class ATTSettingsCheckButton: CheckButton
		---@field Text FontString # Text label displayed beside the settings checkbox.
		---@field OnRefreshCheckedDisabled any # Default refresh handler that checks, disables, and fades the checkbox.
		local cb = CreateFrame("CheckButton", self:GetName() .. "-" .. text, self, settings.UITemplates.Checkbox)
		Mixin(cb, ATTSettingsObjectMixin);
		self:RegisterObject(cb);
		if OnClick then cb:SetScript("OnClick", OnClick) end
		cb.OnRefresh = OnRefresh or cb.OnRefreshCheckedDisabled
		if text ~= "" then
			cb.Text:SetText(" "..text)
		end
		cb.Text:SetScale(1.3)
		cb.Text:SetWordWrap(false)
		cb:SetHitRectInsets(0,0 - cb.Text:GetUnboundedStringWidth(),0,0);
		cb:SetScale(0.8);
		-- Pages can add more to this, e.g. IsChanged
		cb.SettingsOption = { frame = cb, text = text };
		settings.RegisterOption(cb.SettingsOption);
		return cb
	end,
	CreateTextbox = function(self, opts, functions)

		local name = self:GetName().."TB"..(opts.name or app.UniqueCounter.CreateTextbox)
		local title = opts.title
		local text = opts.text
		local width = opts.width or 150
		local template = opts.template or "InputBoxTemplate"

		--- Settings text input with optional labels and configurable handlers.
		---@class ATTOptionsEditBox: EditBox
		---@field AddLabel fun(self:any, label: string) # Creates and registers a text label above the edit box.
		local editbox = CreateFrame("EditBox", name, self, template)
		Mixin(editbox, ATTSettingsObjectMixin);
		self:RegisterObject(editbox);
		editbox:SetAutoFocus(false)
		editbox:SetTextInsets(0, 0, 3, 3)
		editbox:SetMaxLetters(256)
		editbox:SetHeight(19)
		editbox:SetWidth(width)

		if text then
			editbox:SetText(text)
		end

		if title then
			editbox:AddLabel(title)
		end

		-- setup textbox functions
		if functions then
			for k,f in pairs(functions) do
				editbox[k] = f
			end
		end
		-- print("created custom EditBox using",template)

		return editbox
		--[[ https://www.townlong-yak.com/framexml/live/go/BoxTemplate
		Virtual EditBox AuctionHouseLevelRangeEditBoxTemplate
		Virtual EditBox AuctionHouseQuantityInputEditBoxTemplate
		Virtual EditBox AuctionHouseSearchBoxTemplate
		Virtual EditBox AuthChallengeEditBoxTemplate
		Virtual EditBox AutoCompleteEditBoxTemplate
		Virtual EditBox BagSearchBoxTemplate
		Virtual EditBox ChatFrameEditBoxTemplate
		Virtual EditBox CommunitiesChatEditBoxTemplate
		Virtual EditBox CreateChannelPopupEditBoxTemplate
		Virtual EditBox InputBoxTemplate
		Virtual EditBox LargeInputBoxTemplate
		Virtual EditBox LargeMoneyInputBoxTemplate
		Virtual EditBox LFGListEditBoxTemplate
		Virtual EditBox NameChangeEditBoxTemplate
		Virtual EditBox SearchBoxTemplate
		Virtual EditBox SharedEditBoxTemplate
		Virtual EditBox StoreEditBoxTemplate
		]]
	end,
	CreateButton = function(self, opts, functions)

		local name = self:GetName().."B"..(opts.name or app.UniqueCounter.CreateButton)
		local text = opts.text
		local width = opts.width
		local tooltip = opts.tooltip
		local refs = opts.refs
		local template = opts.template or "UIPanelButtonTemplate"

		--- Configurable settings action button registered with its options panel.
		---@class ATTSettingsButton: ATTButtonClass
		local f = CreateFrame("Button", name, self, template)
		Mixin(f, ATTSettingsObjectMixin)
		self:RegisterObject(f)
		f:SetText(text)
		if width then
			f:SetWidth(width)
		else
			f:SetWidth(f:GetFontString():GetUnboundedStringWidth() + 20)
		end
		f:SetHeight(22)
		f:RegisterForClicks("AnyUp")

		if functions then
			for k,func in pairs(functions) do
				f:SetScript(k, func)
			end
		end

		if refs then
			for k,ref in pairs(refs) do
				f[k] = ref
			end
		end

		if tooltip then
			f:SetATTTooltip(tooltip)
		end
		f:Show()

		return f
	end,
	-- Returns the frame which will be offset by the associated scrollbar
	-- .ScrollContainer - the frame which acts as the scrollable area within which the scrollframe will be visible
	-- :SetMaxScroll(max) - change how much the scrollbar is able to scroll the scrollframe
	-- :CreateCheckBox(text, OnRefresh, OnClick) - create a checkbox attached to the scrollable area
	CreateScrollFrame = function(self)
		-- Create the ScrollFrame
		--- Scrollable viewport for the settings panel's child controls.
		---@class ATTOptionsScrollFrame: ScrollFrame
		-- Classic clients give ScrollFrameTemplate a boxy scrollbar, so they use the classic panel scrollbar instead
		local scrollFrameName = settings:GetName().."SF"..app.UniqueCounter.AddScrollframe
		local scrollFrame = CreateFrame("ScrollFrame", scrollFrameName, self, app.IsClassic and "UIPanelScrollFrameTemplate" or "ScrollFrameTemplate")
		--- Settings control container inside an options scroll frame.
		---@class ATTOptionsScrollFrameChild: Frame
		local child = CreateFrame("Frame", settings:GetName().."SCF"..app.UniqueCounter.AddScrollableframe)
		Mixin(child, ATTSettingsPanelMixin);
		self:RegisterObject(child);
		scrollFrame:SetScrollChild(child)
		child:SetWidth(1)	-- This is automatically defined, so long as the attribute exists at all
		child:SetHeight(1)	-- This is automatically defined, so long as the attribute exists at all
		child.ScrollContainer = scrollFrame
		-- Move the Scrollbar inside of the frame which it scrolls
		---@diagnostic disable-next-line: undefined-field
		local scrollBar = scrollFrame.ScrollBar or _G[scrollFrameName.."ScrollBar"]
		if app.IsClassic then
			-- keep the bar and its arrow buttons inside the frame's right edge
			scrollBar:ClearAllPoints()
			scrollBar:SetPoint("TOPRIGHT", scrollFrame, "TOPRIGHT", -4, -18)
			scrollBar:SetPoint("BOTTOMRIGHT", scrollFrame, "BOTTOMRIGHT", -4, 18)
		else
			scrollBar:SetPoint("RIGHT", -36, 0)
		end
		return child
	end,
	CreateCheckBoxWithCount = function(self, text, OnRefresh, OnClick)
		local box = self:CreateCheckBox(text, OnRefresh, OnClick)
		Mixin(box, ATTSettingsObjectMixin)
		box:SetParent(self)
		self:RegisterObject(box)
		box.OnRefresh = OnRefresh or box.OnRefreshCheckedDisabled
		if not self.ATT then self.ATT = { CB = { }, CB_Count = 0 } end
		if not self.ATT.CB then self.ATT.CB = {} self.ATT.CB_Count = 0 end
		local count = self.ATT.CB_Count + 1
		self.ATT.CB[count] = box
		self.ATT.CB_Count = count
		return box
	end,
	CreateSlider = function(self, name, setup)
		if not name or not setup then
			app.print("Invalid Slider Info")
			name = "INVALID SLIDER"
			setup = {}
		end
		local slider = CreateFrame("Slider", self:GetName() .. "-SL-" .. name, self, settings.UITemplates.Slider)
		Mixin(slider, ATTSettingsObjectMixin)
		slider:SetParent(self)
		self:RegisterObject(slider)
		slider:SetOrientation("HORIZONTAL")
		slider:SetValueStep(setup.STEP or 1)
		local min = setup.MIN or 1
		local max = setup.MAX or 100
		slider:SetMinMaxValues(min, max)
		slider:SetObeyStepOnDrag(true)
		slider.LabelLow = slider:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
		slider.LabelLow:SetPoint("TOPLEFT", slider, "BOTTOMLEFT", 0, 2)
		slider.LabelLow:SetText(tostring(min))
		slider.LabelHigh = slider:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
		slider.LabelHigh:SetPoint("TOPRIGHT", slider, "BOTTOMRIGHT", 0, 2)
		slider.LabelHigh:SetText(tostring(max))
		slider.Label = slider:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
		slider.Label:SetPoint("TOP", slider, "BOTTOM", 0, 2)
		slider.Label:SetText(slider:GetValue())

		if setup.TEXT then
			slider.Text = slider:CreateFontString(nil, "ARTWORK", "GameFontNormal")
			slider.Text:SetPoint("BOTTOMLEFT", slider, "TOPLEFT", 0, 0)
			slider.Text:SetText(setup.TEXT)
			slider.Text:SetTextColor(1, 1, 1)
		end
		if setup.TOOLTIP then
			slider:SetATTTooltip(setup.TOOLTIP)
		end

		slider.__KEY = setup.SETTING
		slider.__FORMAT = setup.FORMAT
		slider.__OnRefresh = setup.OnRefresh
		slider.__OnValueChanged = setup.OnValueChanged
		settings.Helpers.Slider.SetScript_OnValueChanged(slider)
		slider.OnRefresh = settings.Helpers.Slider.OnRefresh
		slider.SettingsOption = {
			frame = slider,
			text = setup.TEXT or setup.SEARCH,
			tooltip = setup.TOOLTIP,
			IsChanged = function() return settings.IsTooltipSettingChanged(setup.SETTING) end,
		};
		settings.RegisterOption(slider.SettingsOption);
		return slider
	end,
};
-- All Object mixins apply to the Panels as well
Mixin(ATTSettingsPanelMixin, ATTSettingsObjectMixin);
Mixin(settings, ATTSettingsPanelMixin);
-- Lets a frame which isn't a page have settings objects
settings.MakePanel = function(frame, parent)
	Mixin(frame, ATTSettingsPanelMixin);
	(parent or settings):RegisterObject(frame);
end

-- Some common helpers for instantiation of Settings objects
settings.Helpers = {
	Slider = {
		SetScript_OnValueChanged = function(self)
			self:SetScript("OnValueChanged", function(self, newValue)
				if self.oldValue ~= newValue then
					local shortVal = self.__FORMAT:format(newValue)
					local value = tonumber(shortVal)
					-- only trigger the settings update if a value had already been set, and it differs from the setting:
					-- OnRefresh sets the slider to the stored value, which must not count as a change of the setting
					if self.oldValue and value ~= settings:GetTooltipSetting(self.__KEY) then
						settings:SetTooltipSetting(self.__KEY, value)
					end
					self.oldValue = newValue
					self.Label:SetText(shortVal)
					if self.__OnValueChanged then
						self:__OnValueChanged()
					end
				end
			end)
		end,
		OnRefresh = function(self)
			if self.__OnRefresh then
				self:__OnRefresh()
			end
			local val = settings:GetTooltipSetting(self.__KEY)
			self:SetValue(val)
			self.Label:SetText((self.__FORMAT):format(val))
		end,
	},
}

settings.CreateOptionsPage = function(self, text, parentCategory, isRootCategory)
	--- Settings page frame shown in the ATT settings window.
	---@class ATTSubCategoryFrame: Frame
	---@field CreateCheckBox fun(self: any, locale: string, OnRefresh: function, OnClick: function) # Creates a labeled settings checkbox with refresh and click handlers.
	---@field CreateHeaderLabel fun(self: any, locale: string) # Creates and registers a left-aligned settings section heading.
	local subcategory = CreateFrame("Frame", settings:GetName() .. "-" .. text, settings.PageHost);
	Mixin(subcategory, ATTSettingsPanelMixin);
	self:RegisterObject(subcategory);
	subcategory:SetAllPoints();

	settings.RegisterPage(subcategory, text, parentCategory, isRootCategory);

	-- Common Header
	local logo = subcategory:CreateTexture(nil, "ARTWORK");
	logo:SetPoint("TOPLEFT", subcategory, "TOPLEFT", 8, -2);
	logo:SetTexture(app.asset("Discord_2_64"));
	logo:SetSize(36, 36);
	logo:Show();

	local title = subcategory:CreateHeaderLabel(text == appName and L.SETTINGS_ABOUT or text);
	title:SetPoint("TOPLEFT", logo, "TOPRIGHT", 4, -4);
	title:SetScale(1.5);

	local separator = subcategory:CreateTexture(nil, "ARTWORK");
	separator:SetPoint("LEFT", subcategory, "LEFT", 4, 0);
	separator:SetPoint("RIGHT", subcategory, "RIGHT", -4, 0);
	separator:SetPoint("TOP", logo, "BOTTOM", 0, -2);
	separator:SetColorTexture(1, 1, 1, 0.4);
	separator:SetHeight(2);
	subcategory.separator = separator;

	return subcategory;
end

settings.SetAccountMode = function(self, accountMode)
	self:Set("AccountMode", accountMode);
	app.HandleEvent("Settings.UpdateFilters")
	self:UpdateMode(1);
end
settings.ToggleAccountMode = function(self)
	self:ForceRefreshFromToggle()
	self:SetAccountMode(not self:Get("AccountMode"));
	if self:Get("AccountMode") == true then
		app.print(L.TITLE_ACCOUNT..L.MODE.."|R "..L.ENABLED..".")
	else
		app.print(L.TITLE_ACCOUNT..L.MODE.."|R "..L.DISABLED..".")
	end
end
settings.ToggleFilters = function(self)
	self:ForceRefreshFromToggle()
	if settings:Get("Profile:DefaultFilters") then
		settings:Set("Profile:DefaultFilters", false)
		app.print(L.FILTERS_DEFAULT .. " " .. L.FILTERS_PAGE .. " " .. L.DISABLED)
	else
		settings:Set("Profile:DefaultFilters", true)
		app.print(L.FILTERS_DEFAULT .. " " .. L.FILTERS_PAGE .. " " .. L.ENABLED)
	end
end
-- Switches to the next (1) or previous (-1) Profile
local function ActivateProfileInDirection(self, direction)
	if AllTheThingsProfiles and AllTheThingsProfiles.Profiles then
		-- The profiles follow the order of the Profiles page, without the ones which are skipped
		local profileKeys = self:GetProfileOrder()
		local ActiveProfile = self:GetProfile()
		local currentProfile = ActiveProfile and app.indexOf(profileKeys, ActiveProfile)
		if not currentProfile and IsDefaultProfile(ActiveProfile) then
			currentProfile = app.indexOf(profileKeys, "Default") or app.indexOf(profileKeys, DEFAULT)
		end
		local nextKey
		for i=1,#profileKeys - 1 do
			local key = profileKeys[((currentProfile or (direction > 0 and 0 or 1)) + i * direction - 1) % #profileKeys + 1]
			if not self:IsProfileSkipped(key) then
				nextKey = key
				break
			end
		end
		if nextKey then
			local announceProfile = settings:Get("Profile:ShowProfileLoadedMessage")
			settings:Set("Profile:ShowProfileLoadedMessage", true)
			settings:SetProfile(nextKey)
			settings:ApplyProfile()
			-- (a profile switch changes every setting at once, so it always recalculates, whatever the Skip:AutoRefresh of the new profile)
			settings:UpdateMode("FORCE")
			settings:Set("Profile:ShowProfileLoadedMessage", announceProfile)
		else
			app.print(L.SWITCH_NO_NEXT_PROFILE)
		end
	else
		app.print(L.SWITCH_NO_NEXT_PROFILE)
	end
end
settings.ActivateNextProfile = function(self)
	ActivateProfileInDirection(self, 1)
end
settings.ActivatePreviousProfile = function(self)
	ActivateProfileInDirection(self, -1)
end
settings.SetCompletionistMode = function(self, completionistMode)
	self:Set("Completionist", completionistMode)
	self:UpdateMode(1)
end
settings.ToggleCompletionistMode = function(self)
	self:ForceRefreshFromToggle()
	self:SetCompletionistMode(not self:Get("Completionist"))
	if self:Get("Completionist") == true then
		app.print(L.TITLE_COMPLETIONIST..L.MODE.."|R "..L.ENABLED..".")
	else
		app.print(L.TITLE_COMPLETIONIST..L.MODE.."|R "..L.DISABLED..".")
	end
end
settings.SetDebugMode = function(self, debugMode)
	self:Set("DebugMode", debugMode);
	app.HandleEvent("Settings.UpdateFilters")
	if debugMode then
		-- cache the current settings to re-apply after
		settings:Set("Cache:CompletedGroups", settings:Get("Show:CompletedGroups"))
		settings:Set("Cache:CollectedThings", settings:Get("Show:CollectedThings"))
		settings:SetCompletedGroups(true, true)
		settings:SetCollectedThings(true, true)
	else
		settings:SetCompletedGroups(settings:Get("Cache:CompletedGroups"), true)
		settings:SetCollectedThings(settings:Get("Cache:CollectedThings"), true)
	end
	self:UpdateMode(1);
end
settings.ToggleDebugMode = function(self)
	self:ForceRefreshFromToggle()
	self:SetDebugMode(not self:Get("DebugMode"));
	if self:Get("DebugMode") == true then
		app.print(L.TITLE_DEBUG..L.MODE.."|R "..L.ENABLED..".")
	else
		app.print(L.TITLE_DEBUG..L.MODE.."|R "..L.DISABLED..".")
	end
end
settings.SetFactionMode = function(self, factionMode)
	self:Set("FactionMode", factionMode);
	self:UpdateMode(1);
end
settings.ToggleFactionMode = function(self)
	self:ForceRefreshFromToggle()
	self:SetFactionMode(not self:Get("FactionMode"));
end
settings.SetMainOnlyMode = function(self, mainOnly)
	self:Set("MainOnly", mainOnly);
	self:SetCompletionistMode(self:Get("Completionist"));
end
settings.ToggleMainOnlyMode = function(self)
	self:ForceRefreshFromToggle();
	self:SetMainOnlyMode(not self:Get("MainOnly"));
end
settings.SetCompletedThings = function(self, checked)
	self:Set("Show:CompletedGroups", checked);
	self:Set("Show:CollectedThings", checked);
	settings:Set("Cache:CompletedGroups", checked);
	settings:Set("Cache:CollectedThings", checked);
	self:UpdateMode(1);
end
settings.ToggleCompletedThings = function(self)
	self:ForceRefreshFromToggle()
	self:SetCompletedThings(not self:Get("Show:CompletedGroups"));
end
settings.SetCompletedGroups = function(self, checked, skipRefresh)
	self:Set("Show:CompletedGroups", checked);
	self:UpdateMode(not skipRefresh);
end
settings.ToggleCompletedGroups = function(self)
	self:ForceRefreshFromToggle()
	self:SetCompletedGroups(not self:Get("Show:CompletedGroups"));
	settings:Set("Cache:CompletedGroups", self:Get("Show:CompletedGroups"));
end
settings.SetCollectedThings = function(self, checked, skipRefresh)
	self:Set("Show:CollectedThings", checked);
	self:UpdateMode(not skipRefresh);
end
settings.ToggleCollectedThings = function(self)
	self:ForceRefreshFromToggle()
	settings:SetCollectedThings(not self:Get("Show:CollectedThings"));
	settings:Set("Cache:CollectedThings", self:Get("Show:CollectedThings"));
end
settings.SetHideBOEItems = function(self, checked)
	self:Set("Hide:BoEs", checked);
	self:UpdateMode(1);
end
settings.ToggleBOEItems = function(self)
	self:ForceRefreshFromToggle()
	self:SetHideBOEItems(not self:Get("Hide:BoEs"));
end
settings.SetLootMode = function(self, checked)
	self:Set("LootMode", checked);
	self:UpdateMode(1);
end
settings.ToggleLootMode = function(self)
	self:ForceRefreshFromToggle()
	self:SetLootMode(not self:Get("LootMode"));
end
-- When we toggle a setting directly (keybind etc.) the refresh should always take place immediately,
-- so force it always
settings.ForceRefreshFromToggle = function(self)
	self.ToggleRefresh = true;
end
-- Setup tracking for all Things based on the Settings value, or whether it is forcibly tracked or forced AccountWide
settings.SetThingTracking = function(self, force)
	if force == "Debug" then
		for _,thing in ipairs(Things) do
			self.AccountWide[thing] = true
			self.Collectibles[thing] = true
		end
	elseif force == "Account" then
		for _,thing in ipairs(Things) do
			self.AccountWide[thing] = true
			self.Collectibles[thing] = IsThingEnabled(thing)
		end
	else
		for _,thing in ipairs(Things) do
			self.AccountWide[thing] = self:Get("AccountWide:"..thing)
			self.Collectibles[thing] = IsThingEnabled(thing)
		end
	end
end
-- Updates various application settings and values based on toggled Settings, as well as the Mode name and Refreshes the Settings
settings.UpdateMode = function(self, doRefresh)
	if self:Get("Completionist") then
		filterSet.ItemSource()
	else
		if self:Get("MainOnly") and not self:Get("AccountMode") and not self:Get("DebugMode") then
			filterSet.ItemSource(true, true)
		else
			filterSet.ItemSource(true)
		end
	end
	if self:Get("DebugMode") then
		app.MODE_ACCOUNT = nil;
		app.MODE_DEBUG = true;
		filterSet.Group()
		filterSet.Unobtainable()
		filterSet.Phase()
		filterSet.Visible(true)
		filterSet.FilterID()
		filterSet.Class()
		filterSet.Race()
		filterSet.RequireSkill()
		filterSet.Event()
		filterSet.MinReputation()
		filterSet.CustomCollect()
		-- Default filter fallback in Debug mode is based on Show Completed toggles so that uncollectible/completed content can still be hidden in Debug if desired
		filterSet.DefaultGroup(not self:Get("Show:CompletedGroups"))
		filterSet.DefaultThing(not self:Get("Show:CollectedThings"))
		filterSet.Trackable()

		settings:SetThingTracking("Debug");
	else
		app.MODE_DEBUG = nil;
		filterSet.Visible(true)
		filterSet.Group(true)
		filterSet.DefaultGroup(true)
		filterSet.DefaultThing(true)

		-- Check for any inactive unobtainable or phase filters.
		-- Release Phases have build version information, Unobtainable Filters do not.
		local anyUnobtainableFiltered, anyPhaseFiltered = false, false
		for id,phase in pairs(L.PHASES) do
			if not settings:GetUnobtainableFilter(id) then
				if phase.minimumBuildVersion or phase.buildVersion then
					anyPhaseFiltered = true;
				else
					anyUnobtainableFiltered = true;
				end
				if anyUnobtainableFiltered and anyPhaseFiltered then break; end
			end
		end
		if anyUnobtainableFiltered then
			filterSet.Unobtainable(true)
		else
			filterSet.Unobtainable()
		end
		if anyPhaseFiltered then
			filterSet.Phase(true)
		else
			filterSet.Phase()
		end
		if self:Get("Show:TrackableThings") then
			filterSet.Trackable(true)
		else
			filterSet.Trackable()
		end

		if self:Get("AccountMode") then
			app.MODE_ACCOUNT = true;
			filterSet.FilterID(true)
			filterSet.Class()
			filterSet.RequireSkill()
			filterSet.MinReputation()
			filterSet.CustomCollect()
			if self:Get("FactionMode") then
				filterSet.Race(true, true)
			else
				filterSet.Race()
			end

			-- Force Account-Wide with Account Mode otherwise you get really dumb situations
			settings:SetThingTracking("Account")
		else
			app.MODE_ACCOUNT = nil;
			filterSet.FilterID(true)
			filterSet.Class(true)
			filterSet.Race(true)
			filterSet.RequireSkill(true)
			filterSet.MinReputation(true)
			filterSet.CustomCollect(true)

			settings:SetThingTracking()
		end
		if self:Get("Show:OnlyActiveEvents") then
			filterSet.Event(true)
		else
			filterSet.Event()
		end
	end
	app.MODE_DEBUG_OR_ACCOUNT = app.MODE_DEBUG or app.MODE_ACCOUNT;
	app.HandleEvent("OnUpdateModeFilters", self)

	if self:Get("Show:CompletedGroups") then
		filterSet.CompletedGroups()
	else
		filterSet.CompletedGroups(true)
	end
	if self:Get("Show:CollectedThings") then
		filterSet.CompletedThings()
	else
		filterSet.CompletedThings(true)
	end

	if self:Get("Hide:BoEs") then
		filterSet.ItemUnbound()
		filterSet.Bound(true)
	else
		if self:Get("Filter:BoEs") then
			filterSet.ItemUnbound(true)
		else
			filterSet.ItemUnbound()
		end
		filterSet.Bound()
	end
	if self:Get("Hide:PvP") then
		filterSet.PvP(true)
	else
		filterSet.PvP()
	end
	if app.IsClassic then
		if self:Get("Hide:ChallengeMaster") then
			filterSet.ChallengeMaster(true)
		else
			filterSet.ChallengeMaster()
		end
	end
	if self:Get("Show:PetBattles") then
		filterSet.PetBattles()
	else
		filterSet.PetBattles(true)
	end
	if self:Get("Show:Skyriding") then
		filterSet.Skyriding()
	else
		filterSet.Skyriding(true)
	end

	if self:Get("Show:UnavailablePersonalLoot") then
		filterSet.UnavailablePersonalLoot()
	else
		filterSet.UnavailablePersonalLoot(true)
	end
	if self:Get("Filter:ByLevel") and not self:Get("DebugMode") then
		filterSet.Level(true)
	else
		filterSet.Level()
	end

	self.Collectibles.Loot = self:Get("LootMode");

	-- refresh forced from toggle
	if self.ToggleRefresh then
		doRefresh = "FORCE"
		self.ToggleRefresh = nil
	end
	-- if auto-refresh
	if doRefresh then
		app._SettingsRefresh = GetTimePreciseSec()
		self.NeedsRefresh = true
	end
	-- app.PrintDebug("UpdateMode",doRefresh)
	-- FORCE = Force Update
	-- 1 = Force Update IF NOT Skip
	-- not = Soft Update
	doRefresh = doRefresh == "FORCE" or (doRefresh and not settings:Get("Skip:AutoRefresh"))
	if doRefresh then
		app.HandleEvent("OnSettingsNeedsRefresh")
		app.CallbackEvent("OnRecalculate")
		self.NeedsRefresh = nil
	end

	-- ensure the settings pane itself is refreshed
	self:Refresh()
end
app.AddEventHandler("OnBeforeRecalculate", function()
	if settings.NeedsRefresh then
		-- Settings need to refresh before recalculate
		app.HandleEvent("OnSettingsNeedsRefresh")
	end
end)
-- A change of settings applies its filters right away (UpdateMode), whether or not it refreshes. Only with
-- Skip:AutoRefresh does one wait for a refresh: until then, NeedsRefresh shows the 'after refresh' mode text. Once a
-- refresh has been done, that text goes: refresh the settings for it. Nothing else needs to be done again (another
-- UpdateMode here would apply every filter and refresh the settings once more after every refresh)
app.AddEventHandler("OnRefreshComplete", function()
	if not settings.NeedsRefresh then return end
	settings.NeedsRefresh = nil
	settings:Refresh()
end)
local LastSettingsChangeUpdate
app.AddEventHandler("OnRecalculateDone", function()
	if LastSettingsChangeUpdate ~= app._SettingsRefresh then
		LastSettingsChangeUpdate = app._SettingsRefresh
		app.HandleEvent("OnRecalculate_NewSettings")
	end
end)
app.AddEventHandler("OnReady", function()
	app.AddEventHandler("Settings.OnApplyProfile", function()
		if settings:Get("Profile:ShowProfileLoadedMessage") then
			app.print(L.PROFILE..":",settings:GetProfile(true))
		end
	end)
end)

-- One-time conversion of old auto-open settings into ShouldAutomaticallyOpen keys on respective windows
local function ConvertAutoOpenSettings()
	if settings:GetTooltipSetting("Auto:MainList") then
		app:GetWindow("Prime"):SetShouldAutomaticallyOpen(true)
		settings:SetTooltipSetting("Auto:MainList", nil)
	end
	if settings:GetTooltipSetting("Auto:MiniList") then
		app:GetWindow("MiniList"):SetShouldAutomaticallyOpen(true)
		settings:SetTooltipSetting("Auto:MiniList", nil)
	end
	if settings:GetTooltipSetting("Auto:RaidAssistant") then
		app:GetWindow("RaidAssistant"):SetShouldAutomaticallyOpen(true)
		settings:SetTooltipSetting("Auto:RaidAssistant", nil)
	end
	if settings:GetTooltipSetting("Auto:WorldQuestsList") then
		app:GetWindow("WorldQuests"):SetShouldAutomaticallyOpen(true)
		settings:SetTooltipSetting("Auto:WorldQuestsList", nil)
	end
end
app.AddEventHandlerOnce("OnLoad", ConvertAutoOpenSettings)
