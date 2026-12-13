local _, app = ...

-- Other Classes reference this, it must exist.
local ActiveVignettes = {};
app.ActiveVignettes = ActiveVignettes;

-- This functionality is only available if the VignetteInfo api is available.
if not C_VignetteInfo then
	-- Fallback for if the Vignette class isn't supported.
	setmetatable(ActiveVignettes, app.MetaTable.AutoTable);
	return
end

-- locals
local L = app.L;

-- Global locals
local rawset, tonumber, ipairs, pairs,wipe
	= rawset, tonumber, ipairs, pairs,wipe

-- Module locals
local FlashClientIcon = FlashClientIcon;
local C_VignetteInfo_GetVignetteInfo = C_VignetteInfo.GetVignetteInfo;
local C_VignetteInfo_GetVignettes = C_VignetteInfo.GetVignettes;
local C_VignetteInfo_GetVignettePosition = C_VignetteInfo.GetVignettePosition;
local Callback, DelayedCallback = app.CallbackHandlers.Callback, app.CallbackHandlers.DelayedCallback
local Runner = app.CreateRunner("vignette")
Runner.SetPerFrameDefault(10)

-- Helper Functions
local SettingsCache = {}
local ActiveWaypointGUID;
local SetTrackedVignette = C_SuperTrack.SetSuperTrackedVignette
local GetTrackedVignette = C_SuperTrack.GetSuperTrackedVignette or function() return ActiveWaypointGUID end
local function PlotUserWaypoint(pos)
	C_SuperTrack.SetSuperTrackedUserWaypoint(false)
	C_Map.ClearUserWaypoint()
	C_Map.SetUserWaypoint(UiMapPoint.CreateFromCoordinates(pos.mapID, pos.x, pos.y, pos.z))
	C_SuperTrack.SetSuperTrackedUserWaypoint(true)
	ActiveWaypointGUID = pos.guid
	-- app.PrintDebug("ActiveWaypointGUID",ActiveWaypointGUID)
end
local function GetWaypointLink(guid, text)
	-- Generates a waypoint link with text (optional) inside the link should the vignette guid have a valid position.
	if guid and C_VignetteInfo_GetVignettePosition then
		local mapID = app.CurrentMapID;
		if mapID and mapID > 0 then
			local pos = C_VignetteInfo_GetVignettePosition(guid, mapID);
			if pos then
				if SettingsCache.PlotWaypoints then
					-- don't user a UserWaypoint if direct Vignette tracking is available
					if SetTrackedVignette then
						-- Vignettes track at level 7, so don't replace higher priority tracking
						if (C_SuperTrack.GetHighestPrioritySuperTrackingType() or 99) > 6 then
							Runner.Run(SetTrackedVignette, guid)
						end
					else
						pos.mapID = mapID
						pos.guid = guid
						Callback(PlotUserWaypoint, pos)
					end
					-- TODO: setting & logic here for incorporating into TomTom waypoints
				end
				return app:WaypointLink(mapID, pos.x, pos.y, text);
			end
		end
	end
end

-- Vignettes which appear or disappear only need the rows of their Thing drawn again. Looking those rows up walks every
-- visible window, so the changes of one frame are collected and looked up together: flying through an area packed
-- with vignettes otherwise walks the windows once per vignette.
local PendingRedraws = {};
local function FlushRedraws()
	for field,pending in pairs(PendingRedraws) do
		local ids = {};
		for id,_ in pairs(pending) do
			ids[#ids + 1] = id;
		end
		wipe(pending);
		if #ids > 0 then
			app.UpdateRawIDs(field, ids, app.DirectGroupRedraw);
		end
	end
end
local function QueueRedraw(field, id)
	local pending = PendingRedraws[field];
	if not pending then
		pending = {};
		PendingRedraws[field] = pending;
	end
	pending[id] = true;
	Callback(FlushRedraws);
end

local GetProgressColorText = app.Modules.Color.GetProgressColorText;
local ReportedVignettes = {};
local Ignored = setmetatable({
	npc = {
		[123853] = true,    -- Alliance Sorcerer [Warfront]
		[124489] = true,    -- Highlands Lumberjack [Warfront]
		[126291] = true,    -- Alliance Footman [Warfront]
		[126292] = true,    -- Horde Grunt [Warfront]
		[126295] = true,    -- Horde Grunt [Warfront]
		[126432] = true,    -- Rumbling Goliath [Warfront]
		[126471] = true,    -- Horde Peon [Warfront]
		[126514] = true,    -- Horde Peon [Warfront]
		[126528] = true,    -- The Motherlode [Warfront]
		[126531] = true,    -- Horde Peon [Warfront]
		[126532] = true,    -- Horde Peon [Warfront]
		[126806] = true,    -- Horde Raider [Warfront]
		[126924] = true,    -- Horde Shaman [Warfront]
		[127048] = true,    -- Drywhisker Digger [Warfront]
		[127049] = true,    -- Drywhisker Surveyor [Warfront]
		[128648] = true,	-- Horde Axe Thrower [Warfront]
		[129119] = true,    -- Alliance Knight [Warfront]
		[129423] = true,    -- Ar'gorok Axe Thrower [Warfront]
		[129711] = true,    -- Horde Axe Thrower [Warfront]
		[129975] = true,    -- Alliance Rifleman [Warfront]
		[130550] = true,    -- Horde Raider [Warfront]
		[131577] = true,    -- Spirit of Fire [Warfront]
		[131578] = true,    -- Burning Exile [Warfront]
		[132037] = true,    -- Thunder Bluff Tauren [Warfront]
		[132299] = true,    -- Angry Treant [Warfront]
		[132644] = true,    -- Wolf Pup [Warfront]
		[132754] = true,    -- Highland Strider [Warfront]
		[132758] = true,    -- Young Mesa Buzzard [Warfront]
		[132760] = true,    -- Plains Creeper [Warfront]
		[132767] = true,    -- Boulderfist Ogre [Warfront]
		[132773] = true,    -- Boulderfist Enforcer [Warfront]
		[132783] = true,    -- Witherbark Witch Doctor [Warfront]
		[132789] = true,    -- Witherbark Shadowcaster [Warfront]
		[132799] = true,    -- Mesa Buzzard [Warfront]
		[132961] = true,    -- Witherbark Troll [Warfront]
		[133079] = true,    -- Newstead Farmhand [Warfront]
		[133403] = true,    -- Workshop Engineer [Warfront]
		[133439] = true,    -- Stromgarde Gryphon Rider [Warfront]
		[133461] = true,    -- Alliance Priest [Warfront]
		[133491] = true,    -- Horde Shaman [Warfront]
		[133493] = true,	-- Horde Witch Doctor [Warfront]
		[133510] = true,    -- Alliance Paladin [Warfront]
		[133511] = true,    -- Alliance Paladin [Warfront]
		[133512] = true,    -- Thunder Bluff Tauren [Warfront]
		[133823] = true,    -- Cleansed Spirit of Fire [Warfront]
		[133830] = true,    -- Empowered Water Elemental [Warfront]
		[133957] = true,    -- Lodestone Excavator [Warfront]
		[134167] = true,    -- Highland Thrasher [Warfront]
		[134168] = true,    -- Kodo War Beast [Warfront]
		[134210] = true,    -- Kodo War Beast [Warfront]
		[134247] = true,    -- Northfold Miner [Warfront]
		[134362] = true,    -- Horde Peon [Warfront]
		[134471] = true,    -- Witherbark Berserker [Warfront]
		[134790] = true,    -- Horde Peon [Warfront]
		[135031] = true,    -- Injured Wind Rider [Warfront]
		[135034] = true,    -- Injured Wyvern [Warfront]
		[135130] = true,    -- Siege Tower [Warfront]
		[135160] = true,    -- Ironforge Footman [Warfront]
		[135161] = true,    -- Ironforge Mountaineer [Warfront]
		[135164] = true,    -- Wildhammer Raider [Warfront]
		[135165] = true,    -- Ironforge Shadowcaster [Warfront]
		[135327] = true,    -- Dwarven Mortar [Warfront]
		[135368] = true,    -- Ironforge Artillerist [Warfront]
		[135378] = true,    -- Ironforge Artillerist [Warfront]
		[135730] = true,	-- Horde Grunt [Warfront]
		[135760] = true,    -- 7th Legion Marine [Warfront]
		[136080] = true,    -- Injured Grunt [Warfront]
		[136207] = true,	-- Stromgarde Defender [Warfront]
		[136208] = true,    -- Stromgarde Arbalest [Warfront]
		[136224] = true,    -- Stromgarde Spellweaver [Warfront]
		[136241] = true,    -- Tempest Cannoneer [Warfront]
		[136244] = true,    -- Tempest Reaver [Warfront]
		[136245] = true,    -- Tempest Artillery Loader [Warfront]
		[136246] = true,    -- Stromgarde Faithful [Warfront]
		[136254] = true,    -- Stromgarde Knight [Warfront]
		[136276] = true,    -- Dark Iron Forge-Guard [Warfront]
		[136283] = true,    -- Dark Iron Doom-Singer [Warfront]
		[136431] = true,    -- Lazy Peon [Warfront]
		[136684] = true,    -- Wildhammer Flame-Binder [Warfront]
		[136713] = true,    -- Highlands Laborer [Warfront]
		[136714] = true,    -- Hulking Laborer [Warfront]
		[136721] = true,    -- Circle Spellweaver [Warfront]
		[136793] = true,    -- Circle Apprentice [Warfront]
		[136905] = true,    -- Forward Lookout [Warfront]
		[136964] = true,    -- High Perch Arbalest [Warfront]
		[136989] = true,    -- Newstead Militia [Warfront]
		[137007] = true,    -- High Perch Defender [Warfront]
		[137012] = true,    -- Newstead Huntsman [Warfront]
		[137026] = true,    -- Newstead Hound [Warfront]
		[137064] = true,    -- Valorcall Marksman [Warfront]
		[137067] = true,    -- Valorcall Defender [Warfront]
		[137068] = true,    -- Valorcall Cavalry [Warfront]
		[137091] = true,    -- High Perch Initiate [Warfront]
		[137092] = true,    -- Valorcall Faithful [Warfront]
		[137096] = true,    -- Ar'gorok Grunt [Warfront]
		[137097] = true,    -- Valorcall Spellweaver [Warfront]
		[137160] = true,    -- Valorcall Engineer [Warfront]
		[137238] = true,    -- Alliance Arbalest [Warfront]
		[137244] = true,    -- Champion Priest [Warfront]
		[137246] = true,    -- Alliance Siege Engine [Warfront]
		[137288] = true,    -- Champion of Ironforge [Warfront]
		[137320] = true,    -- Champion Defender [Warfront]
		[137321] = true,    -- Knight of Arathor [Warfront]
		[137324] = true,    -- Infernal [Warfront]
		[137326] = true,    -- Silvermoon Blood Knight [Warfront]
		[137328] = true,    -- Lightforged Champion [Warfront]
		[137330] = true,    -- Darkspear Shadow Hunter [Warfront]
		[137375] = true,    -- Lightforged Warframe [Warfront]
		[137377] = true,    -- Lightforged Pilot [Warfront]
		[137395] = true,    -- Veteran Footman [Warfront]
		[137399] = true,    -- Ar'gorok Grunt [Warfront]
		[137745] = true,    -- Witherbark Bonebreaker [Warfront]
		[137764] = true,    -- Veteran Sorcerer [Warfront]
		[137765] = true,    -- Veteran Priest [Warfront]
		[137784] = true,    -- Arathor Defender [Warfront]
		[137785] = true,    -- Arathor Faithful [Warfront]
		[137786] = true,    -- Arathor Arbalest [Warfront]
		[137817] = true,    -- Cresting Exile [Warfront]
		[137819] = true,    -- Thundering Exile [Warfront]
		[137820] = true,    -- Rumbling Exile [Warfront]
		[137835] = true,    -- Vicious Black Bear [Warfront]
		[137838] = true,    -- Rampaging Owlbeast [Warfront]
		[137880] = true,    -- Northfold Defender [Warfront]
		[137881] = true,    -- Northfold Knight [Warfront]
		[137882] = true,    -- Northfold Arbalest [Warfront]
		[137966] = true,    -- Ar'gorok Grunt [Warfront]
		[138085] = true,    -- Ironforge Priest [Warfront]
		[138098] = true,    -- Veteran of Ironforge [Warfront]
		[138100] = true,    -- Stromgarde Footman [Warfront]
		[138101] = true,    -- Stromgarde Sorcerer [Warfront]
		[138102] = true,    -- Stromgarde Priest [Warfront]
		[138103] = true,    -- Stromgarde Arbalest [Warfront]
		[138105] = true,    -- Veteran of Stromgarde [Warfront]
		[138142] = true,    -- Darkspear Shadow Hunter [Warfront]
		[138143] = true,    -- Silvermoon Blood Knight [Warfront]
		[138192] = true,    -- Champion Mountaineer [Warfront]
		[138194] = true,    -- Champion Priest of Ironforge [Warfront]
		[138196] = true,    -- Champion Shadowcaster [Warfront]
		[138201] = true,    -- Wildhammer Champion [Warfront]
		[138224] = true,    -- Crusading Lightbringer [Warfront]
		[138276] = true,    -- Ironforge Siegebreaker [Warfront]
		[138349] = true,	-- Vengeful Ghost [Warfront]
		[138571] = true,    -- Crusading Lightbringer [Warfront]
		[142418] = true,    -- Cresting Goliath [Warfront]
		[142419] = true,    -- Thundering Goliath [Warfront]
		[142850] = true,    -- Horde Shaman [Warfront]
		[142968] = true,    -- Horde Shaman [Warfront]
		[155586] = true,    -- Arathor Ancestor [Warfront]
		[174998] = true,	-- Generic Bunny [Gateway to Hero's Rest]
		[175196] = true,	-- Generic Bunny [Gateway to Hero's Rest]
		[198464] = true,	-- Rostrum of Transformation
		[213145] = true,	-- Auralia Steelstrike [Renown Quartermaster - Hallowfall Arathi]
		[220867] = true,	-- Y'tekhi [Renown Quartermaster - The Severed Threads]
		[221390] = true,	-- Waxmonger Squick [Renown Quartermaster - The Assembly of the Deeps]
		[223728] = true,	-- Auditor Balwurz [Renown Quartermaster - Council of Dornogal]
		[231409] = true,	-- Smaks Topskimmer [Renown Quartermaster - The Cartels of Undermine]
		[235252] = true,	-- Om'sirik [Renown Quartermaster - The K'aresh Trust]
		[240279] = true,	-- Magovu [Renown Quartermaster - Amani Tribe]
		[240407] = true,	-- Naynar [Haranir Renown Quartermaster]
		[240465] = true,	-- Lonomia [Decor Specialist]
		[240838] = true,	-- Caeris Fairdawn [Renown Quartermaster]
		[243220] = true,	-- Irissa Bloodstar [Conquest Quartermaster]
		[243286] = true,	-- Lyrendal [Artisan's Consortium Quartermaster]
		[245344] = true,	-- Zo'turu [Renown Quartermaster - Manaforge Vandals]
		[248328] = true,	-- Void Researcher Anomander [Renown Quartermaster - The Singularity]
		[250243] = true,	-- Timewarped Essence of Wyrmtongue
		[250982] = true,	-- Dethelin [Decor Specialist]
		[252873] = true,	-- Morta Gage [Decor Specialist]
		[252910] = true,	-- Garnett [Decor Specialist]
		[254603] = true,	-- Riica [Decor Specialist]
		[254944] = true,	-- Tajaka Sawtusk [Decor Specialist]
		[255114] = true,	-- Maku [Decor Specialist]
		[255203] = true,	-- Xiao Dan [Decor Specialist]
		[255213] = true,	-- Faarden the Builder [Decor Specialist]
		[255216] = true,	-- Balen the Starfinder [Decor Specialist]
		[255218] = true,	-- Argan Hammerfist [Decor Specialist]
		[255221] = true,	-- Trevor Grenner [Decor Specialist]
		[255222] = true,	-- "High Tides" Ren [Decor Specialist]
		[255228] = true,	-- "Len" Splinthoof [Decor Specialist]
		[255230] = true,	-- "Yen" Malone [Decor Specialist]
		[255278] = true,	-- Gronthul [Decor Specialist]
		[255297] = true,	-- Shon'ja [Decor Specialist]
		[255298] = true,	-- Jehzar Starfall [Decor Specialist]
		[255299] = true,	-- Lefton Farrer [Decor Specialist]
		[255301] = true,	-- Botanist Boh'an [Decor Specialist]
		[255319] = true,	-- "Yen" Malone [Decor Specialist]
		[255325] = true,	-- "High Tides" Ren [Decor Specialist]
		[256750] = true,	-- Klasa [Decor Specialist]
		[256828] = true,	-- Dennia Silvertongue [Decor Specialist]
		[257042] = true,	-- Research Console
		[257257] = true,	-- Merki [Decor Specialist]
		[257321] = true,	-- Fel'orei Moonstrider [Decor Specialist]
		[257332] = true,	-- Devin Slatesmith [Decor Specialist]
		[258181] = true,	-- Construct Ali'a [Decor Specialist]
		[259864] = true,	-- Sathren Azuredawn [Decor Specialist]
		[259922] = true,	-- Void Researcher Aemely [Decor Specialist]
		[261697] = true,	-- Supply Wagon
		[261751] = true,	-- Spirit Pyre
		[263509] = true,	-- Western Chamber Entrance
		[263508] = true,	-- Center Chamber Entrance
		[263510] = true,	-- Eastern Chamber Entrance
		[267794] = true,	-- Agratha [Decor Specialist]
		[267795] = true,	-- Perry Winkles [Decor Specialist]
		[267870] = true,	-- Unquestionably Griftah [Decor Specialist]
		[268228] = true,	-- Jan'sari the Watchful [Renown Quartermaster - Zul'jarra's Forces]
		[269485] = true,	-- Altar of Corrosion
		[269806] = true,	-- Spiritwing Gust
		[270399] = true,	-- Firetender Zab'ni [Decor Specialist]
		[272175] = true,	-- <DNT> Players are active in this area.
		[274668] = true,	-- Curator Ilaros [Decor Specialist]
	},
	object = {
		[503267] = true,	-- Phase Conduit [K'aresh Teleport Node]
		[516991] = true,	-- Phase Conduit [K'aresh Teleport Node]
		[527623] = true,	-- Phase Conduit [K'aresh Teleport Node]
		[648564] = true,	-- Vul'zahn's Smuggled Treasure
	},
},{ __index = function() return app.EmptyTable end })
local function AlertForVignetteInfo(info)
	local type = info.SearchType
	local id = info.ID
	-- if we want to Ignore reporting this vignette, then pretend we alerted it
	if Ignored[type][id] then return true end

	local link = type .. ":" .. id;
	app.SetSkipLevel(1)
	local group = app.GetCachedSearchResults(app.SearchForLink, link);
	app.SetSkipLevel(0)
	if group.total == 0 then
		if SettingsCache.IncludeUnknown and group._missing then
			link = app:Linkify(info.name or id, app.Colors.SourceIgnored, "search:" .. link)
		else
			return true
		end
	elseif not SettingsCache.IncludeCompleted and (not group.visible or app.IsComplete(group)) then
		return false
	else
		local summaryText = group.summaryText
			or GetProgressColorText(group.progress or 0, group.total or 0)
			or (group.collectible and app.GetCollectionIcon(group.collected))
			or (group.trackable and app.GetCompletionIcon(group.saved))
		link = app:Linkify(info.name or id, app.Colors.ChatLink, "search:" .. link) .. " " .. summaryText
	end
	-- app.PrintDebug("Vignette.Alert",link)

	local waypointLink = GetWaypointLink(info.vignetteGUID);
	if waypointLink then link = waypointLink .. " " .. link; end
	app.print(L.NEARBY, link);
	app.Audio:PlayRareFindSound();
	if FlashClientIcon and SettingsCache.FlashTheTaskbar then FlashClientIcon(); end
	return true;
end
local AlertMeta = {
	__newindex = function(t, key, info)
		if info then
			if not SettingsCache.ReportContent then return end

			local guid = info.objectGUID;
			-- app.PrintDebug("Vignette.AlertMeta",guid,not ReportedVignettes[guid])
			rawset(t, key, info);
			QueueRedraw(info.SearchKey, info.ID)
			if not guid or ReportedVignettes[guid] then return end

			-- if we encounter situations where a ton of vignettes all attempt to load in a single frame
			-- each one processing fresh search results, we may want to easily split that reporting into
			-- multiple frames to remove the lag spike potential
			if AlertForVignetteInfo(info) then
				-- If someone has completed turned off
				ReportedVignettes[guid] = true;
			end
		else
			rawset(t, key, info);
		end
	end
};
setmetatable(ActiveVignettes, {
	__index = function(t, key)
		local data = setmetatable({}, AlertMeta);
		t[key] = data;
		return data;
	end
});

-- Event Handling
local VignetteSearchTypes = setmetatable({
	Creature = "npc",
	GameObject = "object",
	Vehicle = "npc",
}, {
	__index = function(t, vignetteType)
		app.PrintDebug("Unhandled Vignette Type", vignetteType);
		return "npc";
	end
});
local CachedVignetteInfo = setmetatable({}, {
	__index = function(t, guid)
		local vignetteInfo = C_VignetteInfo_GetVignetteInfo(guid)
		if vignetteInfo and not vignetteInfo.isDead and vignetteInfo.objectGUID then
			local type, _, _, _, _, id, _ = ("-"):split(vignetteInfo.objectGUID)
			id = id and tonumber(id)
			if id then
				local searchType = VignetteSearchTypes[type]
				if SettingsCache[searchType] then
					vignetteInfo.SearchType = searchType
					vignetteInfo.SearchKey = searchType.."ID"
					vignetteInfo.ID = id
					-- app.PrintDebug("CachedVignetteInfo",searchType,id,guid)
					rawset(t, guid, vignetteInfo)
					return vignetteInfo
				end
			end
		end
	end,
})
local function ClearVignette(guid)
	if not guid then return end

	local vignetteInfo = CachedVignetteInfo[guid]
	if not vignetteInfo then return end

	local type, id = vignetteInfo.SearchType, vignetteInfo.ID
	-- app.PrintDebug("Vignette.Clear",type,id,guid);
	ActiveVignettes[type][id] = nil
	CachedVignetteInfo[guid] = nil
	if SettingsCache.ClearWaypoints and GetTrackedVignette() == guid then
		C_SuperTrack.ClearAllSuperTracked()
		ActiveWaypointGUID = nil
	end
	QueueRedraw(vignetteInfo.SearchKey, id)
end
local vignettesByGUID = {}
local function UpdateVignette(guid)
	if not guid then return end

	vignettesByGUID[guid] = true
	local vignetteInfo = CachedVignetteInfo[guid]
	if vignetteInfo then
		-- app.PrintDebug("Vignette.Update",vignetteInfo.SearchType,vignetteInfo.ID,guid);
		ActiveVignettes[vignetteInfo.SearchType][vignetteInfo.ID] = vignetteInfo
	end
end
app.AddEventRegistration("VIGNETTE_MINIMAP_UPDATED", UpdateVignette);
local function Event_VIGNETTES_UPDATED()
	local vignettes = C_VignetteInfo_GetVignettes();
	-- app.PrintDebug("Current Vignettes:",vignettes and #vignettes)
	wipe(vignettesByGUID)
	if vignettes then
		for v=1,#vignettes do
			UpdateVignette(vignettes[v])
		end
	end
	for guid,_ in pairs(CachedVignetteInfo) do
		if not vignettesByGUID[guid] then
			ClearVignette(guid);
		end
	end
end
app.AddEventRegistration("VIGNETTES_UPDATED", Event_VIGNETTES_UPDATED);
local function CacheVignetteSettings()
	local settings = app.Settings
	SettingsCache.IncludeCompleted = settings:GetTooltipSetting("Nearby:IncludeCompleted")
	SettingsCache.IncludeUnknown = settings:GetTooltipSetting("Nearby:IncludeUnknown")
	SettingsCache.FlashTheTaskbar = settings:GetTooltipSetting("Nearby:FlashTheTaskbar")
	SettingsCache.ReportContent = settings:GetTooltipSetting("Nearby:ReportContent")
	SettingsCache.PlotWaypoints = settings:GetTooltipSetting("Nearby:PlotWaypoints")
	SettingsCache.ClearWaypoints = settings:GetTooltipSetting("Nearby:ClearWaypoints")
	for searchType,search in pairs(VignetteSearchTypes) do
		SettingsCache[search] = settings:GetTooltipSetting("Nearby:Type:" .. search)
	end
end
local function InitialVignetteScan()
	CacheVignetteSettings()
	DelayedCallback(Event_VIGNETTES_UPDATED, 0.1)
end
app.AddEventHandlerOnce("OnRefreshCollectionsDone", InitialVignetteScan)
app.AddEventHandler("Settings.OnSet", function(containerKey, key, value)
	if containerKey ~= "Tooltips" then return end

	local type, _ = (":"):split(key)
	if type ~= "Nearby" then return end

	CacheVignetteSettings()
	DelayedCallback(Event_VIGNETTES_UPDATED, 0.1)
end)

-- Allows a user to use /att reset-vignettes
-- to enable Debug Printing of any PrintDebug messages
app.ChatCommands.Add("reset-vignettes", function(args)
	wipe(ReportedVignettes)
	for guid,_ in pairs(CachedVignetteInfo) do
		ClearVignette(guid)
	end
	DelayedCallback(Event_VIGNETTES_UPDATED, 0.1)
	app.print("Vignette Caches reset!")
	return true
end, {
	Category = "Maintenance",
	"Usage : /att reset-vignettes",
	"Allows resetting the Vignette cache such that Vignettes can be reported again in chat",
})
