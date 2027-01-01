-- Contributor Module
-- Provides additional functionality which may be opted-into by the end user to help in crowd-sourcing
-- or further improvement to ATT data or logic
local _, app = ...;

-- Globals
--- @type function,function,function,function,
local ipairs,pairs,tostring,setmetatable
	= ipairs,pairs,tostring,setmetatable
--- @type function,function,
local GetQuestID,C_QuestLog_IsOnQuest
	= GetQuestID,C_QuestLog.IsOnQuest

-- Modules
--- @type function
local DelayedCallback = app.CallbackHandlers.DelayedCallback
--- @type function
local round = app.round
--- @type function
local SearchForObject = app.SearchForObject
--- @type function|false
local GetPlayerAura = app.WOWAPI.GetPlayerAuraBySpellID
--- @type function
local GetItemInfoInstant = app.WOWAPI.GetItemInfoInstant
local DebugPrinting

local api = {};
app.Modules.Contributor = api;
-- Events - a collection of Game Events which should trigger additional logic
api.Events = {}
do
	local frame = CreateFrame("FRAME", nil, UIParent, BackdropTemplateMixin and "BackdropTemplate");
	local events = api.Events
	local function OnEvent_Debugging(self, e, ...)
		app.PrintDebug(e,...);
		events[e](...);
		app.PrintDebugPrior(e);
	end
	local function OnEvent(self, e, ...) events[e](...) end
	frame:SetPoint("BOTTOMLEFT", UIParent, "TOPLEFT", 0, 0);
	frame:SetSize(1, 1);
	frame:Show();
	local function AssignOnEvent() frame:SetScript("OnEvent", app.DebuggingEvents and OnEvent_Debugging or OnEvent) end
	AssignOnEvent()
	app.AddEventHandler("OnToggle-DebugEvents", AssignOnEvent)
	function api:RegisterFuncEvent(event, func)
		-- app.PrintDebug("Contrib.Event.+",event,func)
		frame:RegisterEvent(event)
		if func then
			self.Events[event] = func
		end
	end
	function api:UnregisterEvent(event)
		-- app.PrintDebug("Contrib.Event.-",event)
		frame:UnregisterEvent(event)
	end
	-- Allows adding an Event handler function for in-game events when Contributor is enabled
	function api:AddEventFunc(event, func)
		self.Events[event] = func
	end
end
local Reports = setmetatable({}, { __index = function(t,key)
	local reportType = setmetatable({}, { __index = function(t,key)
		local typeIDReport = {}
		t[key] = typeIDReport
		return typeIDReport
	end})
	reportType.__type = key
	t[key] = reportType
	return reportType
end})


-- UnitRace gives the client's internal race name, which isn't always spelled like the race players see.
-- Reports show these names instead: [internal name] = race name
local RaceNameCorrections = {
	Harronir = "Haranir",
	Scourge = "Undead",
}

-- since discord just keeps changing how they color code blocks
-- will try to use some common format lines for easier adjustments in the future
local ReportLineFormats = {
	KeyNum = ",%s=%d",
	KeyRaw = ",%s#%s",
	KeyStr = ",%s=\"%s\"",
	KeySec = ",%s#<secret>",
	Info = "%s:%s",
	PlayerLocation = "PlayerLocation: {%s, %s, %s},    -- %s",
	ATT = "ATT: \"%s\"GameBuild\"%d\"Locale\"%s\"UTC\"%s\"",
}
local function GetReportPlayerLocation()
	local mapID, px, py, fake = app.GetPlayerPosition()
	local difficultyID, diffName = select(3, GetInstanceInfo())
	local diffVal = (difficultyID and difficultyID ~= 0 and (" Diff: "..difficultyID) or "")
	if diffName and diffName ~= "" then
		diffVal = diffVal.." ["..diffName.."]"
	end
	if fake then
		return ReportLineFormats.PlayerLocation:format(
			UNKNOWN,
			UNKNOWN,
			tostring(mapID or UNKNOWN),
			(app.GetMapName(mapID) or "??")..diffVal)
	end
	-- floor coords to nearest tenth
	if px then px = ("%.1f"):format(round(px, 1)) end
	if py then py = ("%.1f"):format(round(py, 1)) end
	return ReportLineFormats.PlayerLocation:format(
		tostring(px or UNKNOWN),
		tostring(py or UNKNOWN),
		tostring(mapID or UNKNOWN),
		(app.GetMapName(mapID) or "??")..diffVal)
end

local LorewalkingIgnoredReportTypes = {
	Quest = true,
	["Inaccurate Unflagged Quests"] = true,
}
local function GetMapNameSuffix()
	local mapName = app.GetMapName((app.GetPlayerPosition()))
	return "--("..(mapName or "Unknown Map")..")"
end
local ReportTitleSuffixFuncs = {
	Quest = GetMapNameSuffix,
	NPC = GetMapNameSuffix,
}
local function DoReport(reporttype, id)
	-- ignore certain contrib reports if the player is in Lorewalking
	if LorewalkingIgnoredReportTypes[reporttype] and GetPlayerAura then
		local aura = GetPlayerAura(463943)
		if not app.WOWAPI.issecretvalue(aura) and aura then return end
	end

	local dialogID = reporttype.."-"..id
	-- app.PrintDebug("Contributor.DoReport",reporttype,id)

	local reportData = Reports[reporttype][id]
	-- report-based fields
	local chatlink = reportData.CHATLINK
	reportData.CHATLINK = nil
	local allowRepeat = reportData.ALLOWREPEAT
	reportData.ALLOWREPEAT = nil
	-- ordered report data
	local orderedReportData = {}
	-- id/type are ordered first always if existing
	if reportData.id then
		orderedReportData[#orderedReportData + 1] = ReportLineFormats.KeyNum:format("id",reportData.id)
		reportData.id = nil
	end
	if reportData.type then
		orderedReportData[#orderedReportData + 1] = ReportLineFormats.KeyStr:format("type",reportData.type)
		reportData.type = nil
	end
	-- secret report data
	local issecretvalue = app.WOWAPI.issecretvalue
	local val
	for i=1,#reportData do
		val = reportData[i]
		-- EditBox:SetText cannot accept secret values in the end, so trying to maintain them through the report sequence is pointless
		if not issecretvalue(val) then
			orderedReportData[#orderedReportData + 1] = val
		end
	end
	app.wipearray(reportData)
	-- keyed report data
	local keyedData = {}
	local vtype
	for k,v in pairs(reportData) do
		vtype = type(v)
		if vtype == "number" then
			val = ReportLineFormats.KeyNum:format(tostring(k),tostring(v))
		else
			val = tostring(v)
			-- EditBox:SetText cannot accept secret values in the end, so trying to maintain them through the report sequence is pointless
			if issecretvalue(val) then
				val = ReportLineFormats.KeySec:format(tostring(k))
			elseif type(v) == "boolean" then
				val = ReportLineFormats.KeyRaw:format(k,tostring(v))
			else
				val = ReportLineFormats.KeyStr:format(tostring(k),tostring(v))
			end
		end
		keyedData[#keyedData + 1] = val
	end
	-- common report data
	local headerTitle = "### "..reporttype..":"..id
	local titleSuffix = ReportTitleSuffixFuncs[reporttype]
	if titleSuffix then
		headerTitle = headerTitle..titleSuffix()
	end
	reportData[#reportData + 1] = headerTitle
	reportData[#reportData + 1] = "```lua"	-- discord fancy box start (testing: https://highlightjs.org/demo // https://discord-syntax-highlighting.vercel.app/)
	-- add distinct ordered/keyed data
	app.ArrayAppendDistinct(reportData, orderedReportData, keyedData)
	-- common report data
	reportData[#reportData + 1] = "---- User Info ----"
	reportData[#reportData + 1] = GetReportPlayerLocation()
	local lastQuests = app.TableConcat(app.MostRecentQuestTurnIns, nil, nil, "<") or ""
	if lastQuests ~= "" then
		reportData[#reportData + 1] = "LastQuests:"..lastQuests
	end
	reportData[#reportData + 1] = "Character: L:"..app.Level.." R:"..app.RaceID.." \""..(RaceNameCorrections[app.Race] or app.Race).."\" C:"..app.ClassIndex.." \""..app.Class.."\""
	-- somehow app.CurrentCharacter nil at this point in some situation...
	-- maybe an app.report triggered before PLAYER_LOGIN... ?
	local Professions = app.CurrentCharacter and app.CurrentCharacter.Professions
	local ActiveSkills = app.CurrentCharacter and app.CurrentCharacter.ActiveSkills
	if Professions and next(Professions) then
		local skills = {};
		for profID,known in pairs(Professions) do
			-- professions inherently known by all characters are marked 1 specifically; dynamic ones are true
			if known ~= 1 then
				skills[#skills + 1] = "|"..profID..":"
				skills[#skills + 1] = C_TradeSkillUI.GetTradeSkillDisplayName(profID):sub(1,4)
			end
		end
		reportData[#reportData + 1] = "Profs: "..(app.TableConcat(skills) or "")
	elseif ActiveSkills and next(ActiveSkills) then
		-- Classic uses ActiveSkills instead of Professions
		local skills = {};
		for spellID, skillData in pairs(ActiveSkills) do
			local spellName = app.WOWAPI.GetSpellName(spellID);
			if spellName then
				skills[#skills + 1] = spellID.."@"..(skillData[1] or "?").."|"
			end
		end
		reportData[#reportData + 1] = "Skills: "..(app.TableConcat(skills) or "")
	end

	---- Removing Covenants/Renowns/Unlocks info in Reports for now, hasn't been useful in any recent reports

	-- if C_Covenants then	-- Covenants
	-- 	local covInfo = "";
	-- 	local covID = C_Covenants.GetActiveCovenantID();
	-- 	if covID and covID > 0 then
	-- 		local covData = C_Covenants.GetCovenantData(covID);
	-- 		if covData then
	-- 			covInfo = covInfo .. covID..":"..covData.name;
	-- 			local covRenown = C_CovenantSanctumUI.GetRenownLevel();
	-- 			if covRenown then
	-- 				covInfo = covInfo .. ":"..covRenown;
	-- 			end
	-- 		else
	-- 			covInfo = covInfo .. "N/A";
	-- 		end
	-- 	else
	-- 		covInfo = covInfo .. "N/A";
	-- 	end
	-- 	reportData[#reportData + 1] = ReportLineFormats.Info:format("cov",covInfo)
	-- end
	-- if C_MajorFactions then	-- Renown
	-- 	local data = {}
	-- 	-- DF/TWW/MD
	-- 	for i=9,11 do
	-- 		local exp = {}
	-- 		data[i==9 and "DF" or i==10 and "TWW" or i==11 and "MD" or i] = exp
	-- 		for _,factionID in ipairs(C_MajorFactions.GetMajorFactionIDs(i)) do
	-- 			local renown = C_MajorFactions.GetMajorFactionData(factionID);
	-- 			exp[factionID] = renown and renown.renownLevel or "?"
	-- 		end
	-- 	end
	-- 	reportData[#reportData + 1] = ReportLineFormats.Info:format("renown",app:RenderStylizedRawData(data, "Compact"))
	-- end

	-- if app.GameBuildVersion >= 100000 then	-- Only include this after Dragonflight
	-- 	local acctUnlocks = {
	-- 		app.IsQuestFlaggedCompleted(72366) and "DF_CA:Y" or "DF_CA:N",	-- Dragonflight Campaign Complete
	-- 		app.IsQuestFlaggedCompleted(75658) and "DF_ZC:Y" or "DF_ZC:N",	-- Dragonflight Zaralek Caverns Complete
	-- 		app.IsQuestFlaggedCompleted(79573) and "WW_CA:Y" or "WW_CA:N",	-- The War Within Campaign Complete
	-- 	}
	-- 	reportData[#reportData + 1] = ReportLineFormats.Info:format("unlocks",app.TableConcat(acctUnlocks, nil, nil, "/"))
	-- end
	reportData[#reportData + 1] = ReportLineFormats.ATT:format(app.Version,app.GameBuildVersion,GetLocale(),date("!%Y-%m-%dT%H:%M:%SZ", time()))
	reportData[#reportData + 1] = "```";	-- discord fancy box end

	if app:SetupReportDialog(dialogID, "Contributor Report: " .. dialogID, reportData, allowRepeat) then
		app.print(app:Linkify(chatlink or "Contributor Report: "..dialogID, app.Colors.ChatLinkError, "dialog:" .. dialogID));
		app.Audio:PlayReportSound();
	end

	-- due to complications with multiple reports in one session of one object, we will only support
	-- the first report of a given ID for now
	reportData.REPORTED = true
end
local function DoAllReports()
	local Runner = app.CreateRunner("contributor")
	local type = type
	for reporttype,reporttypereports in pairs(Reports) do
		for id,idreport in pairs(reporttypereports) do
			if id ~= "__type" and type(idreport) == "table" and not idreport.REPORTED then
				Runner.Run(DoReport, reporttype, id)
			end
		end
	end
end

local function BuildGenericReportData(objRef, id)
	return {
		id = id,
		name = (objRef and objRef.name or UNKNOWN),
		type = (objRef and objRef.__type or UNKNOWN),
		[objRef and objRef.key or "RefID"] = (objRef and objRef[objRef.key]) or UNKNOWN,
	}
end
local function AddReportData(reporttype, id, data, chatlink)
	-- app.PrintDebug("Contributor.AddReportData",reporttype,id)
	-- app.PrintTable(data)
	local reportData = Reports[reporttype][id]
	if not data.ALLOWREPEAT and reportData.REPORTED then app.PrintDebug("Duplicate Report Ignored",reporttype,id) return end

	-- If this report has already been reported, then the existing useful lines need to be moved to the new report data
	if reportData.REPORTED then
		reportData.REPORTED = nil
		if type(data) ~= "table" then
			data = {data}
		end
		local line = 3
		local i = 1
		repeat
			tinsert(data,i,reportData[line])
			line = line + 1
			i = i + 1
		until reportData[line] == "---- User Info ----" or line > #reportData
		app.wipearray(reportData)
	end

	if type(data) == "table" then
		-- if the incoming data has an OBJREF then capture that information into a generic table
		local objref = data.OBJREF
		data.OBJREF = nil
		if objref then
			local genericData = BuildGenericReportData(objref, id)
			for k,v in pairs(genericData) do
				reportData[k] = v
			end
		end
		-- secret report data
		local issecretvalue = app.WOWAPI.issecretvalue
		local orderedReportData = {}
		local val
		for i=1,#data do
			val = data[i]
			if not issecretvalue(val) then
				orderedReportData[#orderedReportData + 1] = val
			end
		end
		-- add any distinct ordered data first
		app.ArrayAppendDistinct(reportData, orderedReportData)
		app.wipearray(data)
		-- add/replace keyed data
		for k,v in pairs(data) do
			reportData[k] = v
		end
	else
		reportData[#reportData + 1] = tostring(data)
	end

	reportData.CHATLINK = chatlink
	-- after adding data for a report, we will trigger all reports shortly afterwards in case more data is added elsewhere within
	-- that timeframe or for other report types/ids
	DelayedCallback(DoAllReports, 0.5)
end

api.DoReport = function(id, text)
	AddReportData("test", id, text)
end
api.AddReportData = AddReportData
-- /run ATTC.Modules.Contributor.AddReportData("test", 6, {secretwrap(1,2,3),ALLOWREPEAT=1,SpecialValue=secretwrap("hello")}, "TEST")


-- Used to override the precision of coord accuracy based on irregularly sized maps
-- typically we don't want the report to trigger even when interacting from max range
-- so can adjust here
-- To determine the proper value to put into this table:
-- 1) Go to the map in question with the ability to interact with an object/quest in the zone
-- 2) Stutter-step to the maximum distance which allows valid interaction
-- 3) Interact with the object/quest (this should trigger a contrib report link, if not use /att report-reset and try again)
-- 4) Check the 'coord distance' reported on an accurately-coorded object, double it, then round it up to the next whole 0.X number
-- 5) Then add 0.1 to that number and insert it into this table for the mapID
-- Effectively, this number should represent 2x the Interaction Coord Distance for a given map
local MapPrecisionOverrides = {
	  [24] = 2,	-- Light's Hope Chapel
	  [46] = 3,	-- Karazhan Catacombs
	 [555] = 2,	-- Cavern of Lost Spirits
	 [590] = 2.5,	-- Frostwall
	 [626] = 4,	-- The Hall of Shadows
	 [629] = 3,	-- Aegwynn's Gallery
	 [640] = 9,	-- Vault of Eyir, Stormheim
	 [642] = 2,	-- Darkpens, Val'sharah
	 [643] = 2,	-- Sleeper's Barrow, Val'sharah
	 [647] = 3,	-- Acherus The Ebon Hold, The Heart of Acherus
	 [648] = 3,	-- Acherus The Ebon Hold, Hall of Command
	 [652] = 3,	-- Hall of Chieftains, Thunder Totem
	 [657] = 2,	-- Path of Huln
	 [687] = 2,	-- Kel'balor
	 [689] = 3,	-- Ley Station Moonfall
	 [690] = 3,	-- Ley Station Aethenar
	 [695] = 3,	-- Skyhold
	 [702] = 2,	-- Netherlight Temple
	 [718] = 2,	-- Dreadscar Rift (Scenario Map)
	 [720] = 3,	-- Mardum The Shattered Abyss, Upper Command Center
	 [721] = 3,	-- Mardum The Shattered Abyss, Lower Command Center
	 [734] = 4,	-- Hall of The Guardian
	 [735] = 4,	-- Hall of The Guardian, The Guardian's Library
	 [738] = 7,	-- The Heart of Azeroth, Firelands
	 [747] = 5,	-- The Dreamgrove
	 [831] = 7,	-- The Vindicaar, Krokuun Upper
	 [832] = 7,	-- The Vindicaar, Krokuun Lower
	 [883] = 7,	-- The Vindicaar, Eredath Upper
	 [884] = 7,	-- The Vindicaar, Eredath Lower
	 [886] = 7,	-- The Vindicaar, Antoran Wastes Upper
	 [887] = 7,	-- The Vindicaar, Antoran Wastes Lower
	 [940] = 7,	-- The Vindicaar
	 [942] = 0.30,	-- Stormsong Valley
	[1021] = 1,	-- Chamber of Heart
	[1164] = 6,	-- Dazar'alor Hall of Chroniclers
	[1176] = 3,	-- Breath Of Pa'ku
	[1177] = 3,	-- Breath Of Pa'ku
	[1473] = 3,	-- Chamber of Heart
	[1644] = 3,	-- Ember Court
	[1649] = 3,	-- Etheric Vault
	[1662] = 2,	-- Queen's Conservatory
	[1699] = 3,	-- Sinfall
	[1700] = 3,	-- Sinfall
	[1701] = 2,	-- The Trunk
	[1702] = 2,	-- The Roots
	[1703] = 5,	-- Heart of the Forest
	[1912] = 10,	-- The Runecarver's Oubliette
	[2023] = 0.30,	-- Ohn'ahran Plains
	[2024] = 0.30,	-- The Azure Span
	[2215] = 0.25,	-- Hallowfall
	[2328] = 3,	-- The Proscenium
	[2393] = 0.40,	-- Silvermoon City
	[2395] = 0.20,	-- Eversong Woods
	[2405] = 0.20,	-- Voidstorm
	[2413] = 0.20,	-- Harandar
	[2437] = 0.20,	-- Zul'Aman
	[2438] = 5,	-- Scarlet Halls (Arator's Journey)
	[2505] = 1,	-- The Gulf of Memory
	[2541] = 10,	-- Arcantina
	[2477] = 4,	-- Voidscar Cavern, K'aresh
	[2536] = 0.50,	-- Atal'Aman
	[2565] = 3,	-- Parhelion Plaza, Isle of Quel'Danas (Intro)
	[2579] = 2,	-- Wartha'nan Crypts
	[2583] = 2,	-- Wit'Kalar Crypt
	[2584] = 5,	-- Revantusk Sedge
	[2613] = 3,	-- The Underbelly
	[2636] = 7,	-- Vault of Restless Bones
	[2639] = 7,	-- Crypt of the Denied, The Coiled Isle
	[2640] = 7,	-- Blistering Terrace, The Coiled Isle
	[2641] = 7,	-- Crypt of the Lost Warrior
	[2644] = 7,	-- Crypt of the Disgraced, The Coiled Isle
	[2646] = 2,	-- Vilaldoun
	[2649] = 2,	-- The Lycaneum
}

local function Check_coords(objRef, maxCoordDistance)
	-- check coord distance
	local mapID, px, py, fake = app.GetPlayerPosition()
	-- fake player coords (instances, etc.) cannot be checked
	if fake then return true end

	if not objRef then return end

	local id = objRef.keyval
	local coords = app.GetRelativeValue(objRef, "coords")
	if not coords then return end

	local relCoords = not objRef.coords
	-- app.RealMapID only refreshes after zone events, so right after a map change it can still hold the previous map
	-- check the live map as well, in addition to the real map
	local liveMapID = C_Map.GetBestMapForUnit("player")
	if not app.HasCoordOnMap(coords, mapID) and liveMapID ~= mapID and app.HasCoordOnMap(coords, liveMapID) then
		local pos = C_Map.GetPlayerMapPosition(liveMapID, "player")
		if pos then
			px, py = pos:GetXY()
			px, py = px * 100, py * 100
			mapID = liveMapID
		end
	end
	local dist, sameMap
	local closest = 9999
	maxCoordDistance = maxCoordDistance or MapPrecisionOverrides[mapID] or 1
	for _,x,y,coordMapID in app.EachCoord(coords) do
		if coordMapID == mapID then
			sameMap = mapID
			dist = app.distance(px, py, x, y)
			-- app.PrintDebug("coords @",dist)
			if dist < closest then closest = dist end
		end
	end
	if DebugPrinting then
		local precisionOverride = app.round(closest * 2, 1) + 0.1
		app.print("Contrib.Coords:",objRef.__type,id,relCoords and "relative" or "existing",("%.2f"):format(closest),"Map Precision Est.",precisionOverride)
	end
	if sameMap then
		-- quest has an accurate coord on accurate map
		if closest > maxCoordDistance then
			local reportData = BuildGenericReportData(objRef, id)
			reportData.VerifyOrAddCoords = ("Closest %s Coordinates are off by: %.2f on mapID: %d"):format(relCoords and "relative" or "existing", closest, mapID)
			AddReportData(objRef.__type,id,reportData)
			return 1
		end
	else
		local reportData = BuildGenericReportData(objRef, id)
		reportData.MissingMap = "No Coordinates on current Map!"
		if liveMapID ~= mapID then
			reportData.MissingMap = ("No Coordinates on current Map! (RealMapID: %s, Live mapID: %s)"):format(tostring(mapID), tostring(liveMapID))
		end
		AddReportData(objRef.__type,id,reportData)
		return 1
	end
	return true
end

-- Returns the sourced Object to check, or nil when it isn't sourced itself. An Object can be sourced in several zones, each
-- with only the coords of that zone (e.g. in both Plaguelands), so the one with coords on the current map is preferred.
local function GetObjectForCurrentMap(id)
	local objects = SearchForObject("objectID", id, "field", true)
	if #objects > 1 then
		local mapID = app.GetPlayerPosition()
		for i=1,#objects do
			local coords = objects[i].coords
			if coords and app.HasCoordOnMap(coords, mapID) then return objects[i] end
		end
	end
	return objects[1]
end

-- Returns the sourced NPC to check, or nil when it isn't sourced itself. An NPC can be sourced several times (in several
-- zones, or for an event in another place): the one with coords on the current map closest to the player is preferred,
-- then any with coords of its own.
local function GetNPCForCurrentMap(id)
	local npcs = SearchForObject("npcID", id, "key", true)
	if #npcs < 2 then return npcs[1] end

	local mapID, px, py = app.GetPlayerPosition()
	local best, closest, withCoords, coords, dist
	for i=1,#npcs do
		coords = npcs[i].coords
		if coords then
			withCoords = withCoords or npcs[i]
			for _,x,y,coordMapID in app.EachCoord(coords) do
				if coordMapID == mapID then
					dist = app.distance(px, py, x, y)
					if not closest or dist < closest then
						best, closest = npcs[i], dist
					end
				end
			end
		end
	end
	return best or withCoords or npcs[1]
end

local function Check_ingame(objRef, reportData)
	-- check if the object is considered in-game for the current ATT version
	if not objRef then return end

	if DebugPrinting then
		app.print("Contrib.ingame:",objRef.__type,objRef.keyval,app.Modules.Filter.Filters.InGame(objRef) and "TRUE" or "FALSE")
	end
	if not app.Modules.Filter.Filters.InGame(objRef) then
		local id = objRef.keyval
		-- object does NOT meet the filter
		local reportData = reportData or BuildGenericReportData(objRef, id)
		reportData.NotAvailableInGame = "This is not properly considered available in " .. app.GameBuildVersion
		AddReportData(objRef.__type, id, reportData)
		return 1
	end
	return true
end


-- Temporary implementation until better, global DB(s) provides similar data references
-- These should be NPCs which are mobile in that they can have completely variable coordinates in game
-- either by following the player or having player-based decisions that cause them to have any coordinates
local MobileDB = {}
MobileDB.Creature = {
	   [620] = true,	-- Chicken
	   [715] = true,	-- Hemet Nesingwary Jr.
	   [718] = true,	-- Sir S. J. Erlgadin
	   [951] = true,	-- Brother Paxton
	  [2079] = true,	-- Ilthalaine
	  [2151] = true,	-- Moon Priestess Amara
	  [2155] = true,	-- Sentinel Shayla Nightbreeze
	  [2545] = true,	-- "Pretty Boy" Duncan
	  [2608] = true,	-- Commander Amaren
	  [7777] = true,	-- Rok Orhan
	  [8256] = true,	-- Curator Thorius
	 [10665] = true,	-- Junior Apothecary Holland
	 [10666] = true,	-- Gordo
	 [10881] = true,	-- Bluff Runner Windstrider
	 [14305] = true,	-- Human Orphan
	 [14444] = true,	-- Orcish Orphan
	 [14626] = true,	-- Taskmaster Scrange
	 [15732] = true,	-- Wonderform Operator
	 [15891] = true,	-- Lunar Festival Herald
	 [15892] = true,	-- Lunar Festival Emissary
	 [17923] = true,	-- Fahssn
	 [18416] = true,	-- Huntress Kima
	 [18927] = true,	-- Human Commoner
	 [19148] = true,	-- Dwarf Commoner
	 [19169] = true,	-- Blood Elf Commoner
	 [19171] = true,	-- Draenei Commoner
	 [19172] = true,	-- Gnome Commoner
	 [19173] = true,	-- Night Elf Commoner
	 [19175] = true,	-- Orc Commoner
	 [19176] = true,	-- Tauren Commoner
	 [19177] = true,	-- Troll Commoner
	 [19178] = true,	-- Forsaken Commoner
	 [19644] = true,	-- Image of Archmage Vargoth
	 [19935] = true,	-- Soridormi
	 [19936] = true,	-- Arazmodu
	 [20102] = true,	-- Goblin Commoner
	 [21998] = true,	-- Kor'kron Wind Rider
	 [22024] = true,	-- Parshah
	 [22059] = true,	-- Wildhammer Gryphon Rider
	 [22127] = true,	-- Wildlord Antelarion
	 [22423] = true,	-- Evergrove Druid
	 [22817] = true,	-- Blood Elf Orphan
	 [22818] = true,	-- Draenei Orphan
	 [23870] = true,	-- Ember Clutch Ancient
	 [24130] = true,	-- Winterhoof Brave
	 [25324] = true,	-- Earthen Ring Guide
	 [25962] = true,	-- Flame Eater [A]
	 [25994] = true,	-- Flame Eater [H]
	 [26206] = true,	-- Keristrasza
	 [28216] = true,	-- Zepik the Gorloc Hunter
	 [28217] = true,	-- Injured Rainspeaker Oracle
	 [28357] = true,	-- Instructor Razuvious
	 [28510] = true,	-- Scourge Commander Thalanor
	 [28518] = true,	-- Stefan Vadu	NOTE: NPC has 1 fixed coordinate. Every other coordinate depends on where you use his Horn to summon him.
	 [28647] = true,	-- Orithos the Sky Darkener
	 [28653] = true,	-- Salanar the Horseman
	 [28705] = true,	-- Katherine Lee <Cooking Trainer>
	 [29047] = true,	-- Olrun the Battlecaller
	 [29053] = true,	-- Knight Commander Plaguefist
	 [29795] = true,	-- Kolitra Deathweaver (Orgrim's Hammer)
	 [30137] = true,	-- Shift Vickers
	 [30216] = true,	-- Vile
	 [32638] = true,	-- Hakmud of Argus <Traveling Trader>	NOTE: Rides on the Traveler's Tundra Mammoth.
	 [32971] = true,	-- Ranger Glynda Nal'Shea
	 [33276] = true,	-- Moon Priestess Maestra
	 [33533] = true,	-- Oracle Orphan
	 [33777] = true,	-- Gaivan Shadewalker
	 [34320] = true,	-- Venomhide Hatchling
	 [34359] = true,	-- Captain Goggath
	 [34653] = true,	-- Bountiful Table Hostess [A]
	 [34654] = true,	-- Bountiful Table Hostess [H]
	 [37087] = true,	-- Jona Ironstock
	 [37172] = true,	-- Detective Snap Snagglebolt
	 [38066] = true,	-- Inspector Snip Snagglebolt
	 [38255] = true,	-- Maximillian of Northshire
	 [38274] = true,	-- Garl Stormclaw
	 [38275] = true,	-- Gremix <Treasure Hunter>
	 [38276] = true,	-- Tara
	 [38277] = true,	-- Doreen
	 [39199] = true,	-- Assistant Greely
	 [39381] = true,	-- Stonedark Drogbar
	 [39578] = true,	-- Highmountain Spiritwalker (Spiritwalker Ebonhorn)
	 [41058] = true,	-- Spirit of Tony Two-Tusk
	 [41638] = true,	-- Houndmaster Jonathan
	 [42736] = true,	-- Lashtail Hatchling
	 [43300] = true,	-- Messner
	 [43302] = true,	-- Danforth
	 [43303] = true,	-- Krakauer
	 [43305] = true,	-- Jorgensen
	 [43556] = true,	-- "Dead-Eye" Drederick McGumm
	 [43885] = true,	-- Emerine Junis
	 [43929] = true,	-- Blingtron 4000
	 [44043] = true,	-- Kinnel
	 [44100] = true,	-- Goris
	 [45277] = true,	-- Feralas Sentinel
	 [45278] = true,	-- Freewind Brave
	 [45451] = true,	-- Argus Highbeacon
	 [45574] = true,	-- Vex'tul
	 [45736] = true,	-- Deacon Andaal
	 [45879] = true,	-- Lord Walden
	 [45880] = true,	-- Baron Ashbury
	 [46664] = true,	-- Dr. Hieronymus Blam
	 [47280] = true,	-- Lunk
	 [47332] = true,	-- Lunk
	 [47611] = true,	-- Highbank Lieutenant
	 [48020] = true,	-- Master Apothecary Lydon
	 [48032] = true,	-- Seedling Protector
	 [48042] = true,	-- Sapling Protector
	 [48044] = true,	-- Flourishing Protector
	 [48346] = true,	-- John J. Keeshan
	 [48503] = true,	-- Kingslayer Orkus <Red Like My Rage>
	 [49035] = true,	-- Lilith
	 [52234] = true,	-- Bwemba
	 [52980] = true,	-- Kil'karil
	 [55497] = true,	-- Zin'Jun
	 [62295] = true,	-- Fei Li
	 [62378] = true,	-- Yalia Sagewhisper
	 [64337] = true,	-- Nomi
	 [65558] = true,	-- Huojin Monk
	 [67153] = true,	-- Zin'Jun
	 [67976] = true,	-- Tinkmaster Overspark
	 [68072] = true,	-- Kor'kron Bodyguard
	 [68166] = true,	-- Sully "The Pickle" McLeary
	 [72940] = true,	-- Frostwolf Champion
	 [75968] = true,	-- Iron Shredder Prototype
	 [77167] = true,	-- Dark Iron Golem
	 [77367] = true,	-- Archmage Kem
	 [77377] = true,	-- Kristen Stoneforge
	 [77789] = true,	-- Blingtron 5000
	 [78466] = true,	-- Gazlowe
	 [79813] = true,	-- Albert de Hyde
	 [79815] = true,	-- Grun'lek
	 [79836] = true,	-- Gez'la
	 [79862] = true,	-- Yorn Longhoof <Banker>
	 [79867] = true,	-- Orgek Ironhand <Blacksmith>
	 [82466] = true,	-- Aenir
	 [83482] = true,	-- Yu'rina the Mystic
	 [83491] = true,	-- Eileese Shadowsong
	 [83858] = true,	-- Khadgar's Servant
	 [84247] = true,	-- Lumber Lord Oktron <Work Orders>
	 [84248] = true,	-- Justin Timberlord <Work Orders>
	 [84286] = true,	-- Zee <Master Steamsmith>
	 [84776] = true,	-- Aerun
	 [84857] = true,	-- Kyra Goldhands <Banker>
	 [85369] = true,	-- Vee
	 [85378] = true,	-- Weldon Barov
	 [85413] = true,	-- Weldon Barov
	 [85414] = true,	-- Alexi Barov
	 [85418] = true,	-- Lio the Lioness
	 [85882] = true,	-- Blixthraz Blastcharge
	 [86629] = true,	-- Raza'kul
	 [86677] = true,	-- Kuros
	 [86682] = true,	-- Retired Gorian Centurion (Tormmok)
	 [86803] = true,	-- Fayla Fairfeather
	 [86806] = true,	-- Ancient Trading Mechanism
	 [86927] = true,	-- Stormshield Death Knight (Delvar Ironfist)
	 [86933] = true,	-- Warspear Magus (Vivianne)
	 [86934] = true,	-- Sha'tari Defender (Defender Illona)
	 [86945] = true,	-- Sunsworn Warlock (Aeda Brightdawn)
	 [86946] = true,	-- Outcast Talonpriest (Talonpriest Ishaal)
	 [86964] = true,	-- Bloodmane Earthbinder (Leorajh)
	 [86979] = true,	-- Tormak the Scarred <Stable Master>
	 [87112] = true,	-- Fayla Fairfeather
	 [87113] = true,	-- Fayla Fairfeather
	 [87114] = true,	-- Fayla Fairfeather
	 [87115] = true,	-- Fayla Fairfeather
	 [87116] = true,	-- Fayla Fairfeather
	 [87117] = true,	-- Fayla Fairfeather
	 [87118] = true,	-- Fayla Fairfeather
	 [87119] = true,	-- Fayla Fairfeather
	 [87120] = true,	-- Fayla Fairfeather
	 [87121] = true,	-- Fayla Fairfeather
	 [87206] = true,	-- Ancient Trading Mechanism
	 [87207] = true,	-- Trader Joseph
	 [87208] = true,	-- Trader Joseph
	 [87209] = true,	-- Trader Joseph
	 [87210] = true,	-- Trader Joseph
	 [87211] = true,	-- Trader Joseph
	 [87212] = true,	-- Trader Joseph
	 [87213] = true,	-- Trader Joseph
	 [87214] = true,	-- Trader Joseph
	 [87215] = true,	-- Trader Joseph
	 [87216] = true,	-- Trader Joseph
	 [87217] = true,	-- Trader Joseph
	 [87242] = true,	-- Sage Paluna
	 [87305] = true,	-- Akanja
	 [87991] = true,	-- Cro Threadstrong
	 [87992] = true,	-- Olaf
	 [87994] = true,	-- Moroes <Tower Steward>
	 [87995] = true,	-- Fleet Master Seahorn
	 [87996] = true,	-- Lillian Voss
	 [87997] = true,	-- Leonid Barthalomew the Revered
	 [87998] = true,	-- Sunwalker Dezco
	 [87999] = true,	-- Skylord Omnuron
	 [88000] = true,	-- Pip Quickwit
	 [88001] = true,	-- Maximillian of Northshire
	 [88002] = true,	-- Highlord Darion Mograine
	 [88003] = true,	-- Cowled Ranger
	 [88004] = true,	-- Zen'kiki
	 [88005] = true,	-- Lorewalker Cho
	 [88006] = true,	-- Lonika Stillblade
	 [88007] = true,	-- Gamon
	 [88009] = true,	-- Millhouse Manastorm
	 [88013] = true,	-- Lunk
	 [88017] = true,	-- Budd
	 [88022] = true,	-- Johnny Awesome
	 [88023] = true,	-- Taoshi
	 [88024] = true,	-- Oralius
	 [88025] = true,	-- Mylune
	 [88026] = true,	-- John J. Keeshan
	 [88027] = true,	-- Impsy
	 [88145] = true,	-- Alchemy Follower - Alliance <Alchemist>
	 [88392] = true,	-- Alchemy Follower - Horde <Alchemist>
	 [89763] = true,	-- Muradin Bronzebeard (Garrison)
	 [90259] = true,	-- Lord Maxwell Tyrosus
	 [90474] = true,	-- Kor'vas Bloodthorn
	 [91025] = true,	-- Dorothy "Two"
	 [91034] = true,	-- Calvo Klyne
	 [91065] = true,	-- Cellarman Voodani
	 [91070] = true,	-- Fayla Fairfeather
	 [91071] = true,	-- Trader Joseph
	 [91165] = true,	-- Daglop
	 [91167] = true,	-- Daglop
	 [91558] = true,	-- Commander Lorna Crowley <Gilneas Brigade>
	 [92909] = true,	-- Lord Maxwell Tyrosus
	 [93538] = true,	-- Dariness the Learned
	 [93775] = true,	-- Eitrigg
	 [93826] = true,	-- Mayla Highmountain
	 [96038] = true,	-- Rivermane Shaman
	 [97419] = true,	-- Ashildir <Queen of the Valkyra>
	 [97558] = true,	-- Ashildir <Queen of the Valkyra>
	 [98008] = true,	-- Brightwing
	 [98099] = true,	-- Lilian Voss
	 [98519] = true,	-- Initiate Da-Nel
	 [98648] = true,	-- Allari the Souleater
	 [99343] = true,	-- Kor'vas Bloodthorn
	[100786] = true,	-- Snowfeather
	[101061] = true,	-- Archdruid Hamuul Runetotem
	[101344] = true,	-- Hooded Priestess (Horde)
	[101527] = true,	-- Blingtron 6000
	[102018] = true,	-- Ravenholdt Courier
	[102333] = true,	-- Hooded Priestess (Alliance)
	[102381] = true,	-- Jandvik Warrior (Brandolf)
	[102478] = true,	-- Emmarel Shadewarden
	[102574] = true,	-- Emmarel Shadewarden
	[102639] = true,	-- Nat Pagle
	[102700] = true,	-- Meryl Felstorm
	[102996] = true,	-- Aegira
	[103437] = true,	-- Angus Stormbrew
	[103506] = true,	-- Ritssyn Flamescowl
	[105152] = true,	-- Hiro
	[105637] = true,	-- Scowling Rosa <Texts and Specialty Goods>
	[106001] = true,	-- Muln Earthfury
	[106517] = true,	-- Rehgar Earthfury
	[106656] = true,	-- Seeker of Wisdom <Magisters>
	[107026] = true,	-- Mylune
	[107212] = true,	-- Emerald Dryad
	[107213] = true,	-- Guardian of the Dream
	[107214] = true,	-- Guardian of the Dream
	[107215] = true,	-- Guardian of the Dream
	[107423] = true,	-- Archmage Kalec
	[107482] = true,	-- Archmage Vargoth
	[107840] = true,	-- Stormforged Grapple Launcher
	[108085] = true,	-- Image of Kalec
	[108247] = true,	-- Image of Kalec
	[108961] = true,	-- Sergeant Dalton
	[109049] = true,	-- The Monkey King
	[109221] = true,	-- Thassarian
	[109222] = true,	-- Meryl Felstorm
	[109434] = true,	-- Silver Hand Knight
	[110538] = true,	-- Valewalker Farodin
	[110768] = true,	-- Image of Kalec
	[110969] = true,	-- Sunwalker Brave / Aponi Brightmane
	[111191] = true,	-- Mariella the Heretic
	[112663] = true,	-- Danica the Reclaimer
	[112666] = true,	-- Asha Ravensong
	[112679] = true,	-- Valeera Sanguinar
	[112688] = true,	-- Meryl Felstorm
	[112689] = true,	-- Archdruid Hamuul Runetotem
	[112693] = true,	-- Black Harvest Acolyte
	[112695] = true,	-- Hooded Priest
	[112696] = true,	-- Initiate Da-Nel
	[112701] = true,	-- Justicar Julia Celeste
	[113327] = true,	-- Snowfeather
	[113686] = true,	-- Archmage Khadgar
	[113857] = true,	-- Light's Heart
	[114274] = true,	-- Mackay Firebeard
	[114282] = true,	-- Dread Commander Thalanor
	[115785] = true,	-- Direbeak Hatchling
	[116308] = true,	-- Karam Magespear
	[116737] = true,	-- Minerva Ravensorrow
	[117292] = true,	-- Navarrogg
	[117331] = true,	-- Aethas Sunreaver
	[117475] = true,	-- Lord Darius Crowley
	[118954] = true,	-- Commander Jarod Shadowsong
	[119001] = true,	-- Aethas Sunreaver
	[119982] = true,	-- Druid of the Talon
	[120041] = true,	-- Druid of the Talon
	[120084] = true,	-- Druid of the Talon
	[126576] = true,	-- Razgaji (You can accept quests as he's walking back to his start position)
	[129514] = true,	-- Warguard Rakera
	[129655] = true,	-- Boss Tak
	[129940] = true,	-- Roko <Wandering Merchant>
	[130474] = true,	-- Reckless Vulpera (Nisha)
	[133302] = true,	-- Wardruid Loti
	[137220] = true,	-- Awakened Tidesage (Brother Pike)
	[137871] = true,	-- Taelia
	[140740] = true,	-- Magister Umbric
	[141032] = true,	-- Flynn Fairwind
	[141602] = true,	-- Thomas Zelling
	[145005] = true,	-- Lor'themar Theron
	[145394] = true,	-- Liam
	[145463] = true,	-- Casteless Zandalari
	[145707] = true,	-- Advisor Belgrum
	[145981] = true,	-- Restless Spirit
	[146462] = true,	-- Rexxar
	[146536] = true,	-- Lost Wisp
	[146937] = true,	-- Dark Ranger Lyana
	[149805] = true,	-- Farseer Ori
	[150202] = true,	-- Hunter Akana
	[151137] = true,	-- Synchronous Tailor
	[151300] = true,	-- Neri Sharpfin
	[151309] = true,	-- Vim Brineheart
	[151310] = true,	-- Poen Gillbrack
	[153897] = true,	-- Blingtron 7000
	[154297] = true,	-- Bladesman Inowari
	[155482] = true,	-- Sentinel (Shandris Feathermoon)
	[156179] = true,	-- Gila Crosswires <Tinkmaster's Assistant>
	[157168] = true,	-- Stubborn Animate
	[158544] = true,	-- Lord Herne
	[158635] = true,	-- Xolartios <Eternal Traveler>
	[161261] = true,	-- Kael'thas Sunstrider
	[161427] = true,	-- Kael'thas Sunstrider
	[161431] = true,	-- Kael'thas Sunstrider
	[161436] = true,	-- Kael'thas Sunstrider
	[161439] = true,	-- Kael'thas Sunstrider
	[161474] = true,	-- Maldraxxi Spy
	[161934] = true,	-- Qadarin
	[161938] = true,	-- High Explorer Dellorah
	[162174] = true,	-- Emeni
	[162476] = true,	-- Ta'eran
	[163097] = true,	-- Lindie Springstock
	[164679] = true,	-- Whisperer Vyn
	[164965] = true,	-- Prince Renathal (Ember Court)
	[165110] = true,	-- Pelagos
	[165591] = true,	-- Alexandros Mograine <The Ashbringer>
	[166265] = true,	-- Mask of Bwonsamdi
	[168432] = true,	-- Ve'rayn <Assets and Liabilities>
	[172854] = true,	-- Dredger Butler
	[173398] = true,	-- Rattlebag
	[173422] = true,	-- Balmedar's Oculus
	[177586] = true,	-- Baroness Draka
	[185549] = true,	-- Agrikus <Herbalism Trainer>
	[185749] = true,	-- Gnoll Mon-Ark
	[191494] = true,	-- Khanam Matra Sarest
	[193985] = true,	-- Initiate Zorig
	[196643] = true,	-- Doc Nanners
	[197478] = true,	-- Herald Flaps
	[197631] = true,	-- Rowie
	[197915] = true,	-- Lindormi
	[199261] = true,	-- Holiday Enthusiast
	[201361] = true,	-- Durak
	-- #if BEFORE 10.2.7
	[205127] = true,	-- Newsy
	-- #endif
	[208337] = true,	-- Professor Ash <Herbalism Trainer>
	[208474] = true,	-- Clarelle
	[209681] = true,	-- Squally
	[210813] = true,	-- Dionaessa
	[211444] = true,	-- Flynn Fairwind
	[211962] = true,	-- Melsysra
	[213560] = true,	-- Inspector Snip Snagglebolt
	[214707] = true,	-- Detective Snap Snagglebolt
	[214890] = true,	-- Magni Bronzebeard
	[214892] = true,	-- Dagran Thaurissan II
	[215597] = true,	-- Alleria Winderunner
	[220307] = true,	-- Holiday Enthusiast
	[220859] = true,	-- Amy Lychenstone
	[220870] = true,	-- Holiday Enthusiast
	[221492] = true,	-- Baron Sybaestan Braunpyke
	[221539] = true,	-- Alleria Winderunner
	[221867] = true,	-- Mereldar Child
	[221980] = true,	-- Faerin Lothar
	[222239] = true,	-- Scrit
	[224618] = true,	-- Danagh's Cogwalker
	[226934] = true,	-- Jojo Gobdre
	[229535] = true,	-- Mr. Crane
	[230417] = true,	-- Aysa Cloudsinger
	[232642] = true,	-- Alleria Winderunner
	[232660] = true,	-- Alleria Winderunner
	[234483] = true,	-- Alleria Winderunner
	[235490] = true,	-- Overcharged Titan Console
	[235849] = true,	-- Fleet Master Seahorn
	[237222] = true,	-- Arator
	[240662] = true,	-- Assisting Paladin
	[241593] = true,	-- Skibbles
	[241603] = true,	-- Threadis
	[241604] = true,	-- Destien
	[241605] = true,	-- Kitzy
	[244093] = true,	-- Arator
	[245944] = true,	-- Salandria
	[247425] = true,	-- Chana
	[248567] = true,	-- Valeera
	[249106] = true,	-- Witherbark Scout (Dak'zor)
	[249130] = true,	-- Ren'dorei Ghostblade (Riftblade Astre)
	[250295] = true,	-- Valeera Sanguinar
	[251891] = true,	-- Lingering Shade
	[252807] = true,	-- Vanguard Paladin
	[255270] = true,	-- Orweyna
	[256867] = true,	-- Grieving Amani
	[259125] = true,	-- Enchanted Amani Mask
	[260226] = true,	-- Ofi the Sly
	[260710] = true,	-- Jelvik
	[263327] = true,	-- Ofi the Sly
	[265166] = true,	-- Baraat the Longshot
	[256674] = true,	-- Ja'bonu
	[268185] = true,	-- Blood Knight Trainee (Keeta)
	[269313] = true,	-- Three-Eyed Fish
	[269452] = true,	-- Excitable Slime
	[272109] = true,	-- Hawkeye Socho
	[276724] = true,	-- Amara Nightwalker
}
-- These should be GameObjects which are mobile in that they can have completely variable coordinates in game
-- either by following the player or having player-based decisions that cause them to have any coordinates
-- but also quests objects that are not sourced elsewhere..
-- Legend: q - Quest, dq - Daily Quest, wq - World Quest, [A] - Alliance, [H] - Horde
MobileDB.GameObject = {
		[57] = true,	-- Bloodscalp Lore Tablet (q:26744)
	   [119] = true,	-- Abercrombie's Crate (q:26680)
	   [276] = true,	-- Shimmerweed Basket (q:315)
	   [324] = true,	-- Small Thorium Vein
	   [765] = true,	-- Silverleaf
	   [759] = true,	-- The Holy Spring (q:26817)
	  [1617] = true,	-- Silverleaf
	  [1618] = true,	-- Peacebloom
	  [1619] = true,	-- Earthroot
	  [1620] = true,	-- Mageroyal
	  [1621] = true,	-- Briarthorn
	  [1622] = true,	-- Bruiseweed
	  [1673] = true,	-- Fel Cone (q:489)
	  [1723] = true,	-- Mudsnout Blossom (q:28354)
	  [1731] = true,	-- Copper Vein
	  [1732] = true,	-- Tin Vein
	  [1733] = true,	-- Silver Vein
	  [1734] = true,	-- Gold Vein
	  [2040] = true,	-- Mithril Deposit
	  [2045] = true,	-- Stranglekelp
	  [2068] = true,	-- Pupellyverbos Port (q:26486)
	  [2086] = true,	-- Bloodsail Charts (q:26612)
	  [2087] = true,	-- Bloodsail Orders (q:26612)
	  [2689] = true,	-- Stone of West Binding (q:26041)
	  [2690] = true,	-- Stone of Outer Binding (q:26041)
	  [2691] = true,	-- Stone of East Binding (q:26041)
	  [2712] = true,	-- Calcified Elven Gem (q:26051)
	  [2716] = true,	-- Trelane's Chest (q:26038)
	  [2717] = true,	-- Trelane's Footlocker (q:26038)
	  [2718] = true,	-- Trelane's Lockbox (q:26038)
	  [2843] = true,	-- Battered Chest
	  [2844] = true,	-- Tattered Chest
	  [2845] = true,	-- Tattered Chest
	  [2849] = true,	-- Battered Chest
	  [2850] = true,	-- Solid Chest
	  [2852] = true,	-- Solid Chest
	  [2855] = true,	-- Solid Chest
	  [2857] = true,	-- Solid Chest
	  [2866] = true,	-- Firebloom
	  [3659] = true,	-- Barrel of Melon Juice
	  [3660] = true,	-- Armor Crate
	  [3661] = true,	-- Weapon Crate
	  [3662] = true,	-- Food Crate
	  [3689] = true,	-- Weapon Crate
	  [3695] = true,	-- Food Crate
	  [3702] = true,	-- Armor Crate
	  [3703] = true,	-- Armor Crate
	  [3704] = true,	-- Weapon Crate
	  [3707] = true,	-- Food Crate
	  [3719] = true,	-- Food Crate
	  [4149] = true,	-- Solid Chest
	  [4608] = true,	-- Timberling Sprout (q:919)
	 [10076] = true,	-- Scrying Bowl (q:944, q:949)
	 [16398] = true,	-- Defias Cannon (Deadmines)
	 [17154] = true,	-- Heavy Door (Deadmines)
	 [17155] = true,	-- Large Battered Chest (Deadmines)
	 [17282] = true,	-- Bathran's Hair (q:26473)
	 [17783] = true,	-- Ancient Statuette (q:26465)
	 [19015] = true,	-- Soot-Covered Elune's Tear (q:26475)
	 [19018] = true,	-- Giant Clam (BFD)
	 [19019] = true,	-- Box of Assorted Parts
	 [19020] = true,	-- Box of Assorted Parts
	 [19021] = true,	-- Rusty Chest
	 [22550] = true,	-- Draenethyst Crystals (q:27840)
	 [24776] = true,	-- Yuriv's Tombstone (q:264)
	 [30854] = true,	-- Atal'ai Artifact (q:27694)
	 [30855] = true,	-- Atal'ai Artifact (q:27694)
	 [30856] = true,	-- Atal'ai Artifact (q:27694)
	 [35591] = true,	-- Fishing Bobber
	 [74448] = true,	-- Large Solid Chest
	 [75293] = true,	-- Large Battered Chest
	 [75298] = true,	-- Large Solid Chest
	 [75299] = true,	-- Large Solid Chest
	 [75300] = true,	-- Large Solid Chest
	 [97701] = true,	-- Torch
	[101854] = true,	-- Herod's Door
	[104591] = true,	-- Chapel Door
	[106318] = true,	-- Battered Chest
	[106319] = true,	-- Battered Chest
	[111095] = true,	-- Tattered Chest
	[113768] = true,	-- Brightly Colored Egg
	[113769] = true,	-- Brightly Colored Egg
	[113770] = true,	-- Brightly Colored Egg
	[113771] = true,	-- Brightly Colored Egg
	[124368] = true,	-- Temple Door
	[128308] = true,	-- Shallow Grave
	[128403] = true,	-- Shallow Grave
	[131979] = true,	-- Large Darkwood Chest
	[141869] = true,	-- Temple Door
	[142140] = true,	-- Purple Lotus
	[142142] = true,	-- Sungrass
	[142143] = true,	-- Blindweed
	[142145] = true,	-- Gromsblood
	[143981] = true,	-- Brightly Colored Egg
	[152094] = true,	-- Hyacinth Mushroom (q:3521)
	[152620] = true,	-- Azsharite Formation (q:14370)
	[152621] = true,	-- Azsharite Formation (q:14370)
	[152622] = true,	-- Azsharite Formation (q:14370)
	[152631] = true,	-- Azsharite Formation (q:14370)
	[153451] = true,	-- Solid Chest
	[153453] = true,	-- Solid Chest
	[153454] = true,	-- Solid Chest
	[153464] = true,	-- Large Solid Chest
	[154357] = true,	-- Glinting Mud (q:26508)
	[161460] = true,	-- The Shadowforge Lock
	[161513] = true,	-- Farm Chicken Egg
	[164658] = true,	-- Blue Power Crystal
	[164659] = true,	-- Green Power Crystal
	[164660] = true,	-- Red Power Crystal
	[164661] = true,	-- Yellow Power Crystal
	[164778] = true,	-- Blue Power Crystal
	[164779] = true,	-- Green Power Crystal
	[164780] = true,	-- Red Power Crystal
	[164958] = true,	-- Bloodpetal Sprout
	[165739] = true,	-- Grim Guzzler Boar
	[169243] = true,	-- Chest of The Seven (BRD)
	[170558] = true,	-- The Lyceum
	[170559] = true,	-- Shadowforge Gate
	[170560] = true,	-- Shadowforge Gate
	[170570] = true,	-- East Garrison Door
	[174559] = true,	-- Heart of the Mountain
	[174563] = true,	-- Relic Coffer
	[175356] = true,	-- Gauntlet Gate
	[175404] = true,	-- Rich Thorium Vein
	[176151] = true,	-- Musty Tome (decoys for q:5154, loot Ruined Tome)
	[176208] = true,	-- Horgus' Skull (q:27387)
	[176209] = true,	-- Shattered Sword of Marduk (q:27387)
	[176213] = true,	-- Blood of Heroes (over 250 spawns in the Plaguelands)
	[176224] = true,	-- Supply Crate (Stratholme)
	[176248] = true,	-- Premium Grimm Tobacco (q:27192)
	[176582] = true,	-- Shellfish Trap (q:5421)
	[176588] = true,	-- Icecap
	[176751] = true,	-- Kodo Bones (q:5501)
	[176752] = true,	-- Kodo Bones (q:5501)
	[176793] = true,	-- Bundle of Wood (q:5545)
	[177198] = true,	-- Door
	[177217] = true,	-- Gordok Courtyard Door
	[177219] = true,	-- Gordok Inner Door
	[177221] = true,	-- Door
	[177241] = true,	-- Araj's Phylactery (q:105, q:211)
	[177243] = true,	-- Demon Portal (q:5581)
	[177464] = true,	-- Large Termite Mound
	[177789] = true,	-- Augustus' Receipt Book (q:27534)
	[177928] = true,	-- Onyxia's Gate
	[178144] = true,	-- Troll Chest (q:13874 [A], q:6462 [H])
	[178609] = true,	-- Holiday Snow
	[178784] = true,	-- Coldtooth Supplies (q:6982 [A], q:5893 [H])
	[179513] = true,	-- Door
	[179528] = true,	-- Warpwood Pod
	[179550] = true,	-- Door
	[179828] = true,	-- Dark Iron Pillow (q:28057)
	[179832] = true,	-- Pillamaster's Ornate Pillow (starts q:28058)
	[179910] = true,	-- Lard's Picnic Basket (q:26212)
	[179922] = true,	-- Vessel of Tainted Blood (starts q:26524)
	[180436] = true,	-- Twilight Tablet Fragment (q:8284)
	[180456] = true,	-- Lesser Wind Stone
	[180461] = true,	-- Wind Stone
	[180466] = true,	-- Greater Wind Stone
	[180501] = true,	-- Twilight Tablet Fragment (q:8284)
	[180600] = true,	-- Unstable Mana Crystal Crate (q:8463)
	[180905] = true,	-- Festive Mug (New Year's Eve)
	[180917] = true,	-- Captain Kelisendra's Cargo (q:8886)
	[180921] = true,	-- Tainted Soil Sample (q:8487)
	[181085] = true,	-- Stratholme Supply Crate
	[181098] = true,	-- Volcanic Ash (q:8921)
	[181107] = true,	-- Weapon Container (q:8480)
	[181148] = true,	-- Mummified Troll Remains (q:9193)
	[181151] = true,	-- Glistening Mud (q:9157)
	[181166] = true,	-- Bloodthistle
	[181277] = true,	-- Terocone
	[181665] = true,	-- Burial Chest
	[181687] = true,	-- Warsong Lumber Pile (q:13869)
	[181690] = true,	-- Fertile Dirt Mound (q:26446)
	[181845] = true,	-- Sealed Tome (Karazhan)
	[181846] = true,	-- Sealed Tome (Karazhan)
	[181847] = true,	-- Sealed Tome (Karazhan)
	[181848] = true,	-- Sealed Tome (Karazhan)
	[181871] = true,	-- Steam Pump Part (q:9635, q:9636)
	[181872] = true,	-- Steam Pump Part (q:9635, q:9636)
	[181873] = true,	-- Steam Pump Part (q:9635, q:9636)
	[181874] = true,	-- Steam Pump Part (q:9635, q:9636)
	[181875] = true,	-- Steam Pump Part (q:9635, q:9636)
	[181876] = true,	-- Steam Pump Part (q:9635, q:9636)
	[181916] = true,	-- Satyrnaar Fel Wood (q:26454)
	[182053] = true,	-- Glowcap
	[182496] = true,	-- Warmaul Prison
	[183517] = true,	-- The Shattered Halls
	[183718] = true,	-- Extra Gooey Gorm Gunk
	[183934] = true,	-- Shredder Parts (q:10236)
	[184125] = true,	-- Main Chambers Access Panel
	[184126] = true,	-- Main Chambers Access Panel
	[184320] = true,	-- The Arcatraz
	[184383] = true,	-- Ethereum Transponder Zeta
	[184568] = true,	-- Lady Vashj Bridge Console
	[184793] = true,	-- Primitive Chest
	[184867] = true,	-- Nether Drake Egg (q:10609)
	[184869] = true,	-- Baa'ri Tablet Fragment (q:10568, 10683)
	[184870] = true,	-- Baa'ri Tablet Fragment (q:10568, 10683)
	[184906] = true,	-- Power Converter (q:10584)
	[184912] = true,	-- The Shattered Halls
	[184980] = true,	-- Felhound Poo (q:10629)
	[186430] = true,	-- Zungam's Ball and Chain (Zul'Aman)
	[186591] = true,	-- Spotted Hippogryph Down (q:11269, 11271)
	[186633] = true,	-- Gold Coins (Zul'Aman)
	[186634] = true,	-- Gold Coins (Zul'Aman)
	[186648] = true,	-- Hazlek's Trunk (Zul'Aman)
	[186649] = true,	-- Frostblade Shrine
	[186672] = true,	-- Kasha's Bag (Zul'Aman)
	[186734] = true,	-- Amani Charm Box (Zul'Aman)
	[186736] = true,	-- Money Bag (Zul'Aman)
	[186739] = true,	-- Amani Charm Box (Zul'Aman)
	[186740] = true,	-- Amani Charm Box (Zul'Aman)
	[186741] = true,	-- Amani Charm Box (Zul'Aman)
	[186744] = true,	-- Amani Treasure Box (Zul'Aman)
	[186903] = true,	-- Pirate Booty (q:25054)
	[187021] = true,	-- Bakkalzu's Satchel (Zul'Aman)
	[187333] = true,	-- Bloodberry Bush (q:11546)
	[187373] = true,	-- Cage
	[187655] = true,	-- Nerub'ar Egg Sac
	[187984] = true,	-- West Point Station Valve (q:11788)
	[187985] = true,	-- North Point Station Valve (q:11788)
	[187986] = true,	-- Mid Point Station Valve (q:11788)
	[189292] = true,	-- Scrying Orb
	[189973] = true,	-- Goldclover
	[189978] = true,	-- Cobalt Deposit
	[189979] = true,	-- Rich Cobalt Deposit
	[189980] = true,	-- Saronite Deposit
	[189981] = true,	-- Rich Saronite Deposit
	[189992] = true,	-- Ruby Acorn (q:12417, 12449)
	[190169] = true,	-- Tiger Lily
	[190170] = true,	-- Talandra's Rose
	[190283] = true,	-- Talonshrike's Egg
	[190394] = true,	-- Mug of Dire Brew
	[190541] = true,	-- Dead Thornwood (q:12599)
	[190542] = true,	-- Dead Thornwood (q:12599)
	[190543] = true,	-- Dead Thornwood (q:12599)
	[190584] = true,	-- Battle-worn Sword (q:12619)
	[190586] = true,	-- Tribunal Chest (Tribunal of Ages)
	[190720] = true,	-- Harvested Blight Crystal (q:12677)
	[191303] = true,	-- Firethorn
	[191349] = true,	-- Cache of Eregos (Ley-Guardian Eregos)
	[191609] = true,	-- Eye of Acherus Control Mechanism (q:12641)
	[191814] = true,	-- Granite Boulder (q:12915)
	[191815] = true,	-- Granite Boulder (q:12915)
	[192818] = true,	-- Infused Mushroom (q:13100, 13112)
	[192828] = true,	-- Crystalsong Carrot (q:13114)
	[194088] = true,	-- Highborne Relic (q:13505)
	[194089] = true,	-- Highborne Relic (q:13505)
	[194090] = true,	-- Highborne Relic (q:13505)
	[194100] = true,	-- Bear's Paw (q:13526)
	[194107] = true,	-- Encrusted Clam (q:13520)
	[194150] = true,	-- Jadefire Brazier (q:13572)
	[194200] = true,	-- Rare Cache of Winter [Hodir]
	[194204] = true,	-- Twilight Plans (q:13596)
	[194208] = true,	-- Fuming Toadstool (q:13598)
	[194209] = true,	-- Fuming Toadstool (q:13598)
	[194255] = true,	-- Ancient Gate of the Keepers
	[194264] = true,	-- Lever
	[194307] = true,	-- Cache of Winter [Hodir]
	[194312] = true,	-- Cache of Storms [Thorim]
	[194328] = true,	-- Freya's Gift [Freya]
	[194482] = true,	-- Horde Explosives (q:13698)
	[194519] = true,	-- Harpoon Gun
	[194541] = true,	-- Harpoon Gun
	[194542] = true,	-- Harpoon Gun
	[194543] = true,	-- Harpoon Gun
	[194569] = true,	-- Cache of Toys
	[194612] = true,	-- Ritual Gem (q:13806)
	[194821] = true,	-- Gift of the Observer [Algalon The Observer]
	[194822] = true,	-- Gift of the Observer [Algalon The Observer]
	[194956] = true,	-- Cache of Innovation [Mimiron]
	[194997] = true,	-- Thorned Bloodcup (q:13875)
	[195002] = true,	-- Lava Fissure (q:13880)
	[195007] = true,	-- Slain Wildkin Feather (q:13578)
	[195012] = true,	-- Sunken Scrap Metal (q:13883)
	[195021] = true,	-- Glittering Shell (q:13882)
	[195037] = true,	-- Silithid Egg (q:13904)
	[195042] = true,	-- Greymist Debris (q:13909)
	[195046] = true,	-- Cache of Living Stone [Kologarn]
	[195054] = true,	-- Mud-Crusted Ancient Disc (q:13912)
	[195055] = true,	-- Buried Debris (q:13918)
	[195074] = true,	-- Melithar's Stolen Bags (q:28715)
	[195077] = true,	-- Moon-kissed Clay (q:13942)
	[195080] = true,	-- Floating Greymist Debris (q:13909)
	[195135] = true,	-- Locking Bolt (q:13983)
	[195136] = true,	-- Bronze Cog (q:13983)
	[195138] = true,	-- Copper Plating (q:13983)
	[195188] = true,	-- Goblin Escape Pod (q:14001)
	[195201] = true,	-- Crate of Tools (q:14014)
	[195306] = true,	-- Supply Crate (q:14094)
	[195327] = true,	-- Merchant Square Door
	[195440] = true,	-- Melonfruit (q:14193)
	[195447] = true,	-- Iron Stockpile (q:14197)
	[195448] = true,	-- Iron Ingot (q:14197)
	[195492] = true,	-- Kaja'mite Chunk (q:14124)
	[195519] = true,	-- Weapon Rack (q:14357)
	[195535] = true,	-- Bleached Skullpile (q:14364)
	[195582] = true,	-- Stolen Manual
	[195583] = true,	-- Stolen Manual
	[195587] = true,	-- Living Ire Thyme (q:14263)
	[195601] = true,	-- Element 116 (q:14254)
	[195602] = true,	-- Animate Besalt Chunk (q:14250)
	[195632] = true,	-- Champion's Cache [] 10 Heroic
	[195633] = true,	-- Champion's Cache [] 25 Normal
	[195635] = true,	-- Champion's Cache [] 25 Heroic
	[195656] = true,	-- Ancient Tablet Fragment (q:14268)
	[195657] = true,	-- Ancient Tablet Fragment (q:14268)
	[195658] = true,	-- Ancient Tablet Fragment (q:14268)
	[195659] = true,	-- Ancient Tablet Fragment (q:14268)
	[195674] = true,	-- Aloe Thistle (q:14305)
	[195686] = true,	-- Kawphi Plant (q:14131)
	[195692] = true,	-- Cenarion Supply Crate (q:14316)
	[195709] = true,	-- Champion's Cache [Trial of the Champion]
	[196395] = true,	-- Defiled Relic (q:14333)
	[197172] = true,	-- Smoke Bombs (q:42504)
	[199329] = true,	-- Highborne Tablet (q:14486)
	[199330] = true,	-- Highborne Tablet (q:14486)
	[199331] = true,	-- Highborne Tablet (q:14486)
	[199332] = true,	-- Highborne Tablet (q:14486)
	[201608] = true,	-- Forgotten Dwarven Artifact (q:24477)
	[201615] = true,	-- Ooze Release Valve (Rotface)
	[201616] = true,	-- Gas Release Valve (Festergut)
	[201710] = true,	-- The Captain's Chest (Escape from Arthas)
	[201733] = true,	-- Leaky Stove (q:14125)
	[201734] = true,	-- Flammable Bed (q:14125)
	[201735] = true,	-- Defective Generator (q:14125)
	[201737] = true,	-- Budding Flower (q:25028)
	[201738] = true,	-- Budding Flower (q:25028)
	[201761] = true,	-- The Pit of Saron Portcullis
	[201792] = true,	-- Northwatch Siege Engine (q:24569)
	[201872] = true,	-- Gunship Armory [Gunship Battle] 10 Heroic
	[201874] = true,	-- Gunship Armory [Gunship Battle] 25 Normal
	[201875] = true,	-- Gunship Armory [Gunship Battle] 25 Heroic
	[201904] = true,	-- Mutilated Remains (q:24619)
	[201914] = true,	-- Moonleaf
	[201924] = true,	-- Boar Skull (q:24653)
	[201974] = true,	-- Raptor Egg (q:24741)
	[201975] = true,	-- Tarblossom (q:24700)
	[201979] = true,	-- Un'Goro Coconut (q:24715)
	[202108] = true,	-- Mechashark X-Steam Controller (q:24817)
	[202112] = true,	-- Quilboar Cage (q:24852)
	[202136] = true,	-- Stonetalon Supplies (q:24863)
	[202158] = true,	-- Discarded Supplies (q:24701)
	[202159] = true,	-- Discarded Supplies (q:24701)
	[202160] = true,	-- Discarded Supplies (q:24701)
	[202198] = true,	-- Steamwheedle Crate (q:25048)
	[202239] = true,	-- Deathbringer's Cache [Deathbringer Saurfang] 10 Normal
	[202240] = true,	-- Deathbringer's Cache [Deathbringer Saurfang] 25 Normal
	[202241] = true,	-- Deathbringer's Cache [Deathbringer Saurfang] 25 Heroic
	[202339] = true,	-- Cache of the Dreamwalker [Valithria Dreamwalker] 25 Normal
	[202340] = true,	-- Cache of the Dreamwalker [Valithria Dreamwalker] 25 Heroic
	[202351] = true,	-- Rockin' Powder (q:24946)
	[202405] = true,	-- Northwatch Supply Crate (q:25002)
	[202420] = true,	-- Ancient Hieroglyphs (q:25565)
	[202467] = true,	-- Taurajo Intelligence (q:25059)
	[202470] = true,	-- Bilgewater Footlocker (q:25062)
	[202477] = true,	-- Siege Engine Scrap (q:25075)
	[202478] = true,	-- Siege Engine Scrap (q:25075)
	[202533] = true,	-- Bael Modan Artifact (q:25106)
	[202552] = true,	-- Kaja'Cola Zero-One (q:25110)
	[202553] = true,	-- Kaja'Cola Zero-One (q:25110)
	[202554] = true,	-- Kaja'Cola Zero-One (q:25110)
	[202596] = true,	-- Frazzlecraz Explosives (q:25183)
	[202606] = true,	-- Stonetear (q:25396)
	[202609] = true,	-- Valve #1 (q:25204)
	[202610] = true,	-- Valve #2 (q:25204)
	[202611] = true,	-- Valve #3 (q:25204)
	[202612] = true,	-- Valve #4 (q:25204)
	[202655] = true,	-- Troll Archaeology Find
	[202736] = true,	-- Obsidium Deposit
	[202740] = true,	-- Rich Pyrite Deposit
	[202752] = true,	-- Whiptail
	[202793] = true,	-- Loose Soil (q:25422)
	[202947] = true,	-- Cologne Neutralizer
	[202948] = true,	-- Perfume Neutralizer
	[202956] = true,	-- Rocket Car Parts (q:25515)
	[202957] = true,	-- Rocket Car Parts (q:25515)
	[202958] = true,	-- Rocket Car Parts (q:25515)
	[202959] = true,	-- Rocket Car Parts (q:25515)
	[202960] = true,	-- Rocket Car Parts (q:25515)
	[202961] = true,	-- Rocket Car Parts (q:25515)
	[203071] = true,	-- Night Elf Archaeology Find
	[203078] = true,	-- Nerubian Archaeology Find
	[203090] = true,	-- Sunken Treasure Chest (q:25609)
	[203129] = true,	-- Pilfered Supplies (q:25668)
	[203130] = true,	-- Pilfered Supplies (q:25668)
	[203148] = true,	-- Horde Cage (q:25662)
	[203179] = true,	-- Sediment Deposit (q:25722)
	[203182] = true,	-- Fenberries (q:25725)
	[203183] = true,	-- Ore Heap (q:25677)
	[203199] = true,	-- Throne of Tides Defense System
	[203214] = true,	-- Eldre'thar Relic (q:25767)
	[203228] = true,	-- Needles Iron Pyrite (q:25774)
	[203247] = true,	-- Fitzsimmon's Mead (q:25815)
	[203253] = true,	-- Kalimdor Eagle Nest (q:25837)
	[203264] = true,	-- Wobbling Raptor Egg (q:25854)
	[203279] = true,	-- Alliance Weapon Crate (q:25822)
	[203280] = true,	-- Alliance Weapon Crate (q:25822)
	[203282] = true,	-- Gnoll Cage
	[203283] = true,	-- Swiftgear Gizmo (q:25853)
	[203285] = true,	-- Swiftgear Gizmo (q:25855)
	[203286] = true,	-- Swiftgear Gizmo (q:25855)
	[203287] = true,	-- Swiftgear Gizmo (q:25855)
	[203288] = true,	-- Swiftgear Gizmo (q:25855)
	[203289] = true,	-- Azsh'ir Idol
	[203384] = true,	-- Seldarria's Egg (q:25931)
	[203385] = true,	-- Frozen Artifact (q:25937)
	[203443] = true,	-- Spare Part (q:26045)
	[203751] = true,	-- Stormwind Pumpkin (q:26153)
	[203762] = true,	-- Juicy Apple (q:26183)
	[203964] = true,	-- Spare Part (q:26222)
	[203965] = true,	-- Spare Part (q:26222)
	[203966] = true,	-- Spare Part (q:26222)
	[203967] = true,	-- Spare Part (q:26222)
	[203968] = true,	-- Spare Part (q:26222)
	[203969] = true,	-- Prickly Pear Fruit (q:26227)
	[203972] = true,	-- Fresh Dirt (q:26230)
	[203982] = true,	-- Okra (q:26241)
	[203989] = true,	-- Ooze-coated Supply Crate (q:26492)
	[204019] = true,	-- Makeshift Cage (q:26284)
	[204042] = true,	-- Detonator
	[204087] = true,	-- Mosh'Ogg Bounty (q:26782)
	[204102] = true,	-- Shadraspawn Egg (q:26641)
	[204120] = true,	-- Cache of Shadra (q:26529)
	[204133] = true,	-- Cache of Shadra (q:26528)
	[204282] = true,	-- Dwarf Archaeology Find
	[204336] = true,	-- Naga Icon (q:26820)
	[204352] = true,	-- Redridge Supply Crate (q:26513)
	[204424] = true,	-- Pile of Leaves (q:26636)
	[204425] = true,	-- Fox Poop (q:26636)
	[204432] = true,	-- Lime Crate (q:26634)
	[204433] = true,	-- Bloodsail Cannonball (q:26635)
	[204817] = true,	-- Lightforged Rod (ends q:26725, starts q:26753)
	[204824] = true,	-- Lightforged Arch (ends q:26753, starts q:26722)
	[204826] = true,	-- Kurzen Compound Prison Records (q:26735)
	[204827] = true,	-- Kurzen Compound Officers' Dossier (q:26735)
	[205060] = true,	-- Plague Tangle (q:26934)
	[205089] = true,	-- Stabthistle Seed (q:27025)
	[205092] = true,	-- Nascent Elementium (q:27077)
	[205099] = true,	-- Ferocious Doomweed (q:26992)
	[205137] = true,	-- Northridge Lumber (q:27011)
	[205158] = true,	-- Cultist Cage (q:26955)
	[205216] = true,	-- Neptulon's Cache (Throne of the Tides)
	[205367] = true,	-- Wolfsbane (q:27342)
	[205368] = true,	-- Grimtotem Weapon Rack (q:27310)
	[205423] = true,	-- Banshee's Bells (q:27369)
	[205537] = true,	-- Open Prayer Book (q:27488)
	[205545] = true,	-- Stray Land Mine (q:27536)
	[205558] = true,	-- Flesh Giant Foot (q:27531)
	[205559] = true,	-- Rotberry Bush (q:27531)
	[205560] = true,	-- Disembodied Arm (q:27531)
	[205590] = true,	-- Hidden Explosives (q:27494, 27495)
	[205826] = true,	-- Thousand-Thread-Count Fuse (q:27600)
	[205827] = true,	-- Extra-Pure Blasting Powder (q:27600)
	[205828] = true,	-- Stack of Questionable Publications (q:27600)
	[205890] = true,	-- Highvale Report (q:27626)
	[205891] = true,	-- Highvale Records (q:27626)
	[205892] = true,	-- Highvale Notes (q:27626)
	[206017] = true,	-- Water Portal Controller
	[206018] = true,	-- Earth Portal Controller
	[206019] = true,	-- Air Portal Controller
	[206085] = true,	-- Frozen Herb
	[206111] = true,	-- Hero's Call Board
	[206313] = true,	-- Twilight Rune of Fire (q:27744)
	[206314] = true,	-- Twilight Rune of Water (q:27744)
	[206320] = true,	-- Wild Black Dragon Egg (q:27766)
	[206388] = true,	-- Angor's Coffer (q:27824)
	[206391] = true,	-- Stonard Supplies (q:27851)
	[206498] = true,	-- Dustbelcher Meat (q:27825)
	[206499] = true,	-- Dustbelcher Chest (q:27825)
	[206503] = true,	-- Prayerbloom (q:27875)
	[206570] = true,	-- Forgotten Soldier's Tombstone (q:27949, 28689)
	[206573] = true,	-- Dark Ember (q:27964)
	[206583] = true,	-- Shipyard Lumber (q:27973, 28694)
	[206597] = true,	-- Twilight's Hammer Crate (q:27985)
	[206644] = true,	-- Siege Scrap (q:27992, 28692)
	[206651] = true,	-- Siege Scrap (q:27992, 28692)
	[206652] = true,	-- Siege Scrap (q:27992, 28692)
	[206659] = true,	-- Dark Iron Bullets (q:28030)
	[206706] = true,	-- Crying Violet (q:28116)
	[206764] = true,	-- Emerald Shimmercap (q:28207)
	[206836] = true,	-- Fossil Archaeology Find
	[206852] = true,	-- Infernal Debris (q:28342)
	[206853] = true,	-- Obsidian-Flecked Mud (q:28179)
	[206881] = true,	-- Slumber Sand (q:28181)
	[206882] = true,	-- Fel Slider Cider (q:28181)
	[206947] = true,	-- Tailor's Table (q:28202)
	[206971] = true,	-- War Reaver Parts (q:28226)
	[206972] = true,	-- War Reaver Parts (q:28226)
	[206973] = true,	-- War Reaver Parts (q:28226)
	[206974] = true,	-- War Reaver Parts (q:28226)
	[206977] = true,	-- Blackrock Boots (q:28245)
	[206996] = true,	-- Crate of Cellblock Rations (q:28232, 28670)
	[207079] = true,	-- Ball and Chain
	[207105] = true,	-- Irontree Explosive (q:28340)
	[207125] = true,	-- Crate of Left Over Supplies (q:28322)
	[207126] = true,	-- Deadwood Weapon Pile (q:28366)
	[207187] = true,	-- Orc Archaeology Find
	[207188] = true,	-- Draenei Archaeology Find
	[207189] = true,	-- Vrykul Archaeology Find
	[207190] = true,	-- Tol'vir Archaeology Find
	[207293] = true,	-- Chillwind Eggs (q:28828)
	[207301] = true,	-- Ancient Urn (q:28701)
	[207320] = true,	-- Hero's Call Board
	[207324] = true,	-- Warchief's Command Board
	[207346] = true,	-- Moonpetal Lily (q:28724)
	[207472] = true,	-- Silverbound Treasure Chest
	[207473] = true,	-- Silverbound Treasure Chest
	[207474] = true,	-- Silverbound Treasure Chest
	[207475] = true,	-- Silverbound Treasure Chest
	[207476] = true,	-- Silverbound Treasure Chest
	[207477] = true,	-- Silverbound Treasure Chest
	[207478] = true,	-- Silverbound Treasure Chest
	[207484] = true,	-- Sturdy Treasure Chest
	[207485] = true,	-- Sturdy Treasure Chest
	[207486] = true,	-- Sturdy Treasure Chest
	[207487] = true,	-- Sturdy Treasure Chest
	[207488] = true,	-- Sturdy Treasure Chest
	[207489] = true,	-- Sturdy Treasure Chest
	[207492] = true,	-- Sturdy Treasure Chest
	[207493] = true,	-- Sturdy Treasure Chest
	[207496] = true,	-- Dark Iron Treasure Chest
	[207498] = true,	-- Dark Iron Treasure Chest
	[207512] = true,	-- Silken Treasure Chest
	[207513] = true,	-- Silken Treasure Chest
	[207522] = true,	-- Maplewood Treasure Chest
	[207523] = true,	-- Maplewood Treasure Chest
	[207524] = true,	-- Maplewood Treasure Chest
	[207528] = true,	-- Maplewood Treasure Chest
	[207534] = true,	-- Runestone Treasure Chest
	[208186] = true,	-- Bonfire (Hallow's End)
	[208189] = true,	-- Smoked Meat (q:29037)
	[208545] = true,	-- Ash Pile (q:29139)
	[208816] = true,	-- Sewer Cap (q:29315))
	[208867] = true,	-- Shiny Stones (q:29354)
	[208875] = true,	-- Mulgore Pine Cone (q:29358)
	[208878] = true,	-- "Magic" Mushroom (q:29362)
	[209273] = true,	-- Tonk Scrap (q:29518)
	[209274] = true,	-- Tonk Scrap (q:29518)
	[209275] = true,	-- Tonk Scrap (q:29518)
	[209276] = true,	-- Staked Skin (q:29519)
	[209283] = true,	-- Discarded Weapon (q:29510)
	[209284] = true,	-- Darkblossom (q:29514)
	[209287] = true,	-- Bit of Glass, (q:29516)
	[209318] = true,	-- Fragment of Jaina's Staff (End Time)
	[209311] = true,	-- Ghost Iron Deposit
	[209326] = true,	-- Loose Dogwood Root (q:29418)
	[209327] = true,	-- Loose Dogwood Root (q:29418)
	[209328] = true,	-- Rich Ghost Iron Deposit
	[209366] = true,	-- Portal Energy Focus (Well of Eternity)
	[209447] = true,	-- Portal Energy Focus (Well of Eternity)
	[209448] = true,	-- Portal Energy Focus (Well of Eternity)
	[209506] = true,	-- Stolen Treats, (q:7043 [A], q:6983 [H])
	[209507] = true,	-- Hard Tearwood Reed (q:29662)
	[209547] = true,	-- Murozond's Temporal Cache
	[209665] = true,	-- Abandoned Stone Blocks
	[209671] = true,	-- Kun-Pai Ritual Charm (q:29789)
	[209774] = true,	-- Kun-Pai Ritual Charm (q:29789)
	[210565] = true,	-- Dark Soil
	[210759] = true,	-- Arrow for Commander Hsieh
	[210781] = true,	-- Coffer of Forgotten Souls [Scholomance]
	[210894] = true,	-- Gold Coins
	[211163] = true,	-- Pandaren Archaeology Find
	[211174] = true,	-- Mogu Archaeology Find
	[211259] = true,	-- Iron Gate
	[211277] = true,	-- Coffer of Forgotten Souls
	[211394] = true,	-- Broken Bamboo Stalk (q:29795)
	[211397] = true,	-- Broken Bamboo Stalk (q:29795)
	[211398] = true,	-- Broken Bamboo Stalk (q:29795)
	[211399] = true,	-- Broken Bamboo Stalk (q:29795)
	[211400] = true,	-- Broken Bamboo Stalk (q:29795)
	[211401] = true,	-- Broken Bamboo Stalk (q:29795)
	[211584] = true,	-- Ancient Control Console
	[211627] = true,	-- Broken Control Console
	[211664] = true,	-- Ancient Guo-Lai Door
	[212318] = true,	-- Shan'ze Tablet (q:31043)
	[212319] = true,	-- Shan'ze Tablet (q:31043)
	[213076] = true,	-- Box of Fancy Stuff [] 25N
	[213304] = true,	-- Sra'thik Idol
	[213305] = true,	-- Sra'thik Idol
	[213306] = true,	-- Sra'thik Idol
	[213309] = true,	-- Sra'thik Idol
	[213350] = true,	-- Lushroom
	[213888] = true,	-- Taran Zhu's Personal Stash (Shado-Pan Monastery)
	[214383] = true,	-- Cache of Pure Energy [Elegon] 10N
	[214385] = true,	-- Cache of Pure Energy [Elegon] ?
	[214386] = true,	-- Cache of Pure Energy [Elegon] 25H
	[214519] = true,	-- Snowdrift's Possessions (Shado-Pan Monastery)
	[214520] = true,	-- Legacy of the Clan Leaders (Mogu'shan Palace)
	[214795] = true,	-- Ancient Mogu Treasure (Mogu'shan Palace)
	[215135] = true,	-- Sprinkler
	[215137] = true,	-- Sprinkler
	[215162] = true,	-- Pest Repeller
	[215163] = true,	-- Pest Repeller
	[215356] = true,	-- Cache of Tsulong [Tsulong] ?
	[215357] = true,	-- Cache of Tsulong [Tsulong] 25H
	[216150] = true,	-- Horde Supply Crate (q:32144)
	[216229] = true,	-- Hastily Abandoned Lumber (q:32149)
	[216347] = true,	-- Divine Bell
	[218757] = true,	-- Mogu Treasure Chest
	[218772] = true,	-- Golden Treasure Chest
	[218805] = true,	-- Cache of Ancient Treasures [Magaera] 10N
	[218807] = true,	-- Cache of Ancient Treasures [Magaera] 25N
	[218950] = true,	-- Mantid Archaeology Find
	[220908] = true,	-- Mist-Covered Treasure Chest
	[221689] = true,	-- Ripe Crispfruit
	[221690] = true,	-- Sand-Covered Egg
	[221747] = true,	-- Huge Yak Roast
	[221763] = true,	-- Fire Poppy
	[222684] = true,	-- Glinting Sand
	[222686] = true,	-- Eerie Crystal
	[222685] = true,	-- Crane Nest
	[223508] = true,	-- Star Reading (q:33795)
	[224229] = true,	-- Alliance Sword (q:33263)
	[224620] = true,	-- Firefury Stone
	[225681] = true,	-- Barrel of Frostwolf Oil (q:33546)
	[225918] = true,	-- Ancestor's Totem
	[225924] = true,	-- Shadowmoon Cage
	[226468] = true,	-- Frostwolf Shamanstone
	[226521] = true,	-- Draenor Clans Archaeology Find
	[226888] = true,	-- Aruunem Berry Bush (q:33873))
	[229325] = true,	-- Bleeding Hollow Cage (q:35240, 34421)
	[229350] = true,	-- Bleeding Hollow Cage (q:35240, 34421)
	[230527] = true,	-- Tree Marking (q:34375)
	[230544] = true,	-- Frostwolf Shamanstone
	[230653] = true,	-- Iron Supply Crate (q:34723)
	[230952] = true,	-- Loose Mud
	[230961] = true,	-- Pillar of Earth (q:34891, 35333)
	[230962] = true,	-- Pillar of Wind (q:34891, 35333)
	[230963] = true,	-- Pillar of Flame (q:34891, 35333)
	[230964] = true,	-- Pillar of Water (q:34891, 35333)
	[231012] = true,	-- Garrison Blueprint: Barracks
	[231160] = true,	-- Iron Horde Weapon Rack (q:35019, q:35005)
	[231163] = true,	-- Iron Horde Weapon Rack (q:35019, q:35005)
	[231164] = true,	-- Iron Horde Weapon Rack (q:35019, q:35005)
	[231166] = true,	-- Iron Horde Weapon (q:35019, q:35005)
	[231167] = true,	-- Iron Horde Weapon (q:35019, q:35005)
	[231168] = true,	-- Iron Horde Weapon (q:35019, q:35005)
	[231217] = true,	-- Finalize Garrison Plot
	[231241] = true,	-- Benefactions of the Auchenai (Auchindoun)
	[231815] = true,	-- Iron Horde Weapon Rack (q:35019, q:35005)
	[231816] = true,	-- Iron Horde Weapon Rack (q:35019, q:35005)
	[231817] = true,	-- Iron Horde Weapon Rack (q:35019, q:35005)
	[231818] = true,	-- Iron Horde Weapon (q:35019, q:35005)
	[231819] = true,	-- Iron Horde Weapon (q:35019, q:35005)
	[231820] = true,	-- Iron Horde Weapon (q:35019, q:35005)
	[231892] = true,	-- Void Portal (q:35087)
	[231954] = true,	-- Doomshot (q:35501, q:35233)
	[231964] = true,	-- Finalize Garrison Plot
	[232093] = true,	-- Tears of the Vale [Immerseus] Normal
	[232147] = true,	-- Nether Beacon (q:35085)
	[232163] = true,	-- Vault of Forbidden Treasures [] Normal
	[232165] = true,	-- Unlocked Stockpile of Pandaren Spoils [Spoils of Pandaria] Heroic
	[232166] = true,	-- Unlocked Stockpile of Pandaren Spoils [Spoils of Pandaria] LFR
	[232396] = true,	-- Void Crystal (q:35088)
	[232403] = true,	-- Escape Pod
	[232507] = true,	-- Lunarfall Egg
	[232541] = true,	-- Mine Cart
	[232542] = true,	-- Blackrock Deposit
	[232651] = true,	-- Finalize Garrison Plot
	[232652] = true,	-- Finalize Garrison Plot
	[233028] = true,	-- Tears of the Vale
	[233029] = true,	-- Vault of Forbidden Treasures [] ?
	[233030] = true,	-- Unlocked Stockpile of Pandaren Spoils [Spoils of Pandaria] ?
	[233046] = true,	-- Drained Fungal Heart (q:35656)
	[233248] = true,	-- Finalize Garrison Plot
	[233249] = true,	-- Finalize Garrison Plot
	[233250] = true,	-- Finalize Garrison Plot
	[233251] = true,	-- Finalize Garrison Plot
	[233805] = true,	-- Spiced Barbed Trout
	[233899] = true,	-- XD-57 "Bullseye" Guided Rocket Kit
	[234105] = true,	-- Arakkoa Archaeology Find
	[234106] = true,	-- Ogre Archaeology Find
	[234165] = true,	-- Cache of Arakkoan Treasures [Rukhran]
	[234189] = true,	-- Improved Iron Trap
	[235331] = true,	-- Flask of Blazegrease (q:36758)
	[235338] = true,	-- Gladiator's Shield (q:36765)
	[235390] = true,	-- Nagrand Arrowbloom
	[235916] = true,	-- Keg of Grog (q:36566)
	[235985] = true,	-- Gold Coins
	[235986] = true,	-- Gold Coins
	[235987] = true,	-- Gold Coins
	[236175] = true,	-- Finalize Garrison Plot
	[236176] = true,	-- Finalize Garrison Plot
	[236177] = true,	-- Finalize Garrison Plot
	[236185] = true,	-- Finalize Garrison Plot
	[236186] = true,	-- Finalize Garrison Plot
	[236187] = true,	-- Finalize Garrison Plot
	[236188] = true,	-- Finalize Garrison Plot
	[236190] = true,	-- Finalize Garrison Plot
	[236192] = true,	-- Finalize Garrison Plot
	[236261] = true,	-- Finalize Garrison Plot
	[236262] = true,	-- Finalize Garrison Plot
	[236263] = true,	-- Finalize Garrison Plot
	[236645] = true,	-- Engineering Work Order
	[236684] = true,	-- Leatherworking Work Order
	[237017] = true,	-- Soul Gem (q:37660)
	[237027] = true,	-- Trading Post Work Order
	[237039] = true,	-- Crate of Surplus Materials (q:37087, 37060)
	[237061] = true,	-- War Planning Map
	[237127] = true,	-- Blacksmithing Work Order
	[237453] = true,	-- Unearthed Reliquary
	[237728] = true,	-- Pillar of Creation
	[237729] = true,	-- Pillar of Life
	[237730] = true,	-- Pillar of Rejuvenation
	[238761] = true,	-- Barn Work Order
	[238979] = true,	-- Tidestone Vault Door
	[239066] = true,	-- Dwarven Bunker Work Order
	[239067] = true,	-- War Mill Work Order
	[239143] = true,	-- Glass of Warm Milk [H]
	[239171] = true,	-- Glass of Warm Milk [A]
	[239238] = true,	-- Herb Garden Work Order
	[239452] = true,	-- Demon Ward (q:37658)
	[239692] = true,	-- Arcane-infused Egg (q:37727)
	[239775] = true,	-- Coral Trident Rack
	[239791] = true,	-- Relic Hunting Notes
	[239984] = true,	-- Demon Ward (q:37658)
	[239985] = true,	-- Demon Ward (q:37658)
	[240012] = true,	-- Soul Gem (q:37660)
	[240210] = true,	-- Skyfire Parachute
	[240222] = true,	-- Cache of Infernals
	[240235] = true,	-- Skyfire Propeller
	[240323] = true,	-- Libram of Fel Knowledge (q:36811)
	[240346] = true,	-- Olive Sprig (q:38232)
	[240535] = true,	-- Legion Cage
	[240586] = true,	-- Cursed Bones (q:38324)
	[240650] = true,	-- Ritual Circle (q:38413)
	[240666] = true,	-- Ley Portal
	[240677] = true,	-- Climbing Treads
	[241031] = true,	-- Dread-Captain's Saber (q:38360)
	[241127] = true,	-- Unguarded Thistleleaf Treasure
	[241130] = true,	-- Blackrock Grapple
	[241435] = true,	-- Greenhoof's Anvil
	[241528] = true,	-- Horn of the Helmouth
	[241536] = true,	-- Legion Cage
	[241568] = true,	-- Offering Shrine
	[241669] = true,	-- Siege Equipment Blueprints
	[241682] = true,	-- Dry Harpy Nest
	[241683] = true,	-- Kvaldir Cage
	[241686] = true,	-- Kvaldir Cage
	[241688] = true,	-- Kvaldir Cage
	[241693] = true,	-- Kvaldir Cage
	[241726] = true,	-- Leystone Deposit
	[241729] = true,	-- Kvaldir Cage
	[241743] = true,	-- Felslate Deposit
	[241751] = true,	-- Legion Gateway Activator (q:40378)
	[241756] = true,	-- Legion Gateway Activator (q:40379)
	[241757] = true,	-- Legion Gateway Activator (q:38765)
	[241771] = true,	-- Kvaldir Cage
	[241774] = true,	-- Kvaldir Cage
	[241778] = true,	-- Colborn's Cage (q:39837)
	[241779] = true,	-- Kvaldir Cage
	[241782] = true,	-- Kvaldir Cage
	[241783] = true,	-- Kvaldir Cage
	[241832] = true,	-- Kvaldir Cage
	[241833] = true,	-- Kvaldir Cage
	[241849] = true,	-- Ritual Stone (q:38823)
	[241864] = true,	-- Offering Bowl
	[241866] = true,	-- Soulthorn (q:38810)
	[241868] = true,	-- Offering Bowl
	[241869] = true,	-- Offering Bowl
	[241908] = true,	-- Prince's Plunder (q:37565)
	[242275] = true,	-- Nightmare Totem
	[242669] = true,	-- Small Treasure Chest
	[242994] = true,	-- Eyir's Helm (q:39092, 39155)
	[242995] = true,	-- Eyir's Pauldron (q:39092, 39155)
	[242996] = true,	-- Eyir's Shield (q:39092, 39155)
	[242998] = true,	-- Eyir's Spear (q:39092, 39155)
	[243007] = true,	-- Heathrow Cellar
	[243089] = true,	-- Kur'talos Ravencrest's Sigil
	[243099] = true,	-- Vibrating Arcane Trap
	[243244] = true,	-- Place Volatile Flare (q:39801)
	[243290] = true,	-- Spoils of the Assault [Hellfire Assault] ?
	[243308] = true,	-- Spoils of the Assault [Hellfire Assault] Mythic
	[243309] = true,	-- Spoils of the Assault [Hellfire Assault] ?
	[243321] = true,	-- Feral Stone
	[243323] = true,	-- Balance Stone
	[243455] = true,	-- Plant Explosives (q:39385)
	[243539] = true,	-- Felshard (q:39424)
	[243566] = true,	-- Sargerei Warspoils [Socrethar] Mythic
	[243567] = true,	-- Sargerei Warspoils [Socrethar] ?
	[243571] = true,	-- Shieldmaiden Idol
	[243574] = true,	-- Shieldmaiden Idol
	[243639] = true,	-- Siphoning Crystal (q:39488)
	[243796] = true,	-- Suspiciously Glowing Chest
	[243801] = true,	-- Powered Console (q:39591)
	[243802] = true,	-- Powered Console (q:39591)
	[243808] = true,	-- Unpowered Console (q:39591)
	[243814] = true,	-- Unpowered Console (q:39591)
	[243817] = true,	-- Powered Console (q:39591)
	[243840] = true,	-- Mightstone Banner (q:39595)
	[243841] = true,	-- Bloodtotem Standard (q:39595)
	[243842] = true,	-- Tideskorn Banner (q:39595)
	[243860] = true,	-- Gleaming Draenic Chest
	[243905] = true,	-- Holding Cage (q:39648)
	[243952] = true,	-- Twisted Root (q:38655)
	[243953] = true,	-- Twisted Root (q:38655)
	[243954] = true,	-- Twisted Root (q:38655)
	[243969] = true,	-- Ancient Anvil (q:67044)
	[244335] = true,	-- Ritual Circle (q:38413)
	[244336] = true,	-- Ritual Circle (q:38413)
	[244337] = true,	-- Ritual Circle (q:38413)
	[244419] = true,	-- Eagle Egg (q:39305)
	[244440] = true,	-- Legion Communicator (q:39279)
	[244449] = true,	-- Reflective Mirror
	[244450] = true,	-- Rune of Reformation
	[244457] = true,	-- Spitefeather's Rock (q:39787)
	[244564] = true,	-- Altar (q:39455)
	[244565] = true,	-- Kvaldir Spoils
	[244601] = true,	-- Spire Stabilizer (q:93759)
	[244625] = true,	-- Cup (q:39873)
	[244667] = true,	-- Abandoned Fishing Pole
	[244703] = true,	-- Nether Circle
	[244704] = true,	-- Tideskorn Banner
	[244729] = true,	-- Nether Circle
	[244731] = true,	-- Nether Circle
	[244733] = true,	-- Nether Circle
	[244774] = true,	-- Aethril
	[244775] = true,	-- Dreamleaf
	[244777] = true,	-- Fjarnskaggl
	[244778] = true,	-- Starlight Rose
	[244867] = true,	-- Fish Barrel
	[244935] = true,	-- Dry Timber
	[244994] = true,	-- Weapon Rack
	[245190] = true,	-- Fishing Bobber
	[245212] = true,	-- Magic Harpoon
	[245221] = true,	-- Crate of Mail Armor (q:40194)
	[245234] = true,	-- Barrier Control (q:40729)
	[245321] = true,	-- Katarine's Cage
	[245324] = true,	-- Rich Leystone Deposit
	[245325] = true,	-- Rich Felslate Deposit
	[245327] = true,	-- Kel'danath's Notes (q:40326)
	[245340] = true,	-- Throne of Ordering Around
	[245350] = true,	-- Shipwrecked Supplies (q:40050)
	[245358] = true,	-- Light in the Darkness
	[245361] = true,	-- Valarjar Spoils (Halls of Valor)
	[245483] = true,	-- Tidestone Shard (q:37469)
	[245484] = true,	-- Tidestone Shard (q:37469)
	[245485] = true,	-- Tidestone Shard (q:37469)
	[245486] = true,	-- Tidestone Shard (q:37469)
	[245524] = true,	-- Treasure Chest
	[245621] = true,	-- Bottle of Airspark
	[245667] = true,	-- Whelp Cage
	[245669] = true,	-- Whelp Cage
	[245670] = true,	-- Whelp Cage
	[245671] = true,	-- Whelp Cage
	[245672] = true,	-- Whelp Cage
	[245676] = true,	-- Satyr Cage (q:40573)
	[245788] = true,	-- Fur Blanket (q:40606)
	[245847] = true,	-- Spoils of the Worthy
	[245849] = true,	-- The Svalnguard (q:40613)
	[245925] = true,	-- Garden (q:40747)
	[245926] = true,	-- Library (q:40747)
	[245927] = true,	-- Warp Lab (q:40747)
	[245928] = true,	-- Workshop (q:40747)
	[245935] = true,	-- Adamantium Casing Scrap (q:40672)
	[245936] = true,	-- Adamantium Casing Scrap (q:40672)
	[245937] = true,	-- Adamantium Casing Scrap (q:40672)
	[245938] = true,	-- Adamantium Casing Scrap (q:40672)
	[245947] = true,	-- Telemetry Lab (q:40747)
	[245950] = true,	-- Fountain (q:40747)
	[245954] = true,	-- Fountain (q:40747)
	[245994] = true,	-- Ulthalesh, the Deadwind Harvester (q:40623)
	[246020] = true,	-- Guardian's Arcanum
	[246036] = true,	-- Waterlogged Cache of Ancient Relics [Helya]
	[246148] = true,	-- Heart of the Overlord (q:40731)
	[246237] = true,	-- Test Chamber
	[246297] = true,	-- Arcane Coil
	[246328] = true,	-- Arcane Coil
	[246351] = true,	-- Legion Prison
	[246430] = true,	-- Millificent's Discarded Lockbox [Assault on Violet Hold]
	[246436] = true,	-- Scythe of Elune
	[246473] = true,	-- ?? (q:40849)
	[246583] = true,	-- Deepsteel Trident (q:42150)
	[246664] = true,	-- Test Kitchen Results
	[246685] = true,	-- Grain Sack (q:40978)
	[246698] = true,	-- Apocalypse
	[246699] = true,	-- Apocalypse (q:40986)
	[246757] = true,	-- High Potency Coil
	[246758] = true,	-- Low Potency Coil
	[246759] = true,	-- High Switch
	[246761] = true,	-- High Switch
	[246762] = true,	-- Low Switch
	[246804] = true,	-- Highmountain Tauren Archaeology Find
	[246811] = true,	-- Highborne Archaeology Find
	[246812] = true,	-- Demonic Archaeology Find
	[246816] = true,	-- Hippogryph Vial
	[246833] = true,	-- Low Switch
	[246886] = true,	-- Moon Seal
	[246913] = true,	-- Star Seal
	[246914] = true,	-- Beast Seal
	[246916] = true,	-- Elven Seal
	[246923] = true,	-- Toryl's Cage
	[246953] = true,	-- Odyn's Cauldron (q:41059)
	[246975] = true,	-- Razik's Weapon Rack (q:41076, 41077, 41078)
	[246984] = true,	-- Odyn's Cauldron
	[247018] = true,	-- Tip Bucket (q:41112)
	[247037] = true,	-- Amaranthine Hops (q:41087)
	[247038] = true,	-- Blackwort (q:41087)
	[247052] = true,	-- Pillow
	[247072] = true,	-- Wax Ingot (q:41127)
	[247073] = true,	-- Wax Ingot (q:41127)
	[247074] = true,	-- Wax Ingot (q:41127)
	[247105] = true,	-- Drogbar Netting
	[247291] = true,	-- Opened Cage (q:41140)
	[247292] = true,	-- Locked Cage (q:41140)
	[247348] = true,	-- Neltharion's Treasure
	[247389] = true,	-- Human Skull
	[247390] = true,	-- Brambley's Dagger
	[247392] = true,	-- Right Arm
	[247393] = true,	-- Left Arm
	[247394] = true,	-- Tibia
	[247395] = true,	-- Femur
	[247415] = true,	-- Condensed Energy
	[247491] = true,	-- Forsaken Catapult (q:39698)
	[247875] = true,	-- Boom Bait (q:41278)
	[248005] = true,	-- Felwort
	[248401] = true,	-- Shipwrecked Supplies (q:41692)
	[248422] = true,	-- Stack of Bandages
	[248476] = true,	-- Communication Device Switch (q:41627, 42007)
	[248513] = true,	-- Felbound Chest (The Nighthold)
	[248572] = true,	-- Light's Wrath (q:41631)
	[248881] = true,	-- Challenge Horn (q:41936)
	[249002] = true,	-- Ghostship (q:42004)
	[249044] = true,	-- Gravestone (q:42005)
	[249045] = true,	-- Gravestone (q:42005)
	[249341] = true,	-- Haunted Vines
	[249356] = true,	-- Altar of Malorne
	[249401] = true,	-- Knocker
	[249416] = true,	-- Jailer's Cage
	[249423] = true,	-- Knocker
	[249459] = true,	-- Jailer's Cage (q:41767)
	[249461] = true,	-- Jailer's Cage (q:41767)
	[249462] = true,	-- Crate of Dragur Dust (q:39350)
	[249464] = true,	-- Stolen Nar'thalas Relic (q:42019)
	[249466] = true,	-- Stolen Nar'thalas Relic (q:42019)
	[249467] = true,	-- Stolen Nar'thalas Relic (q:42019)
	[249693] = true,	-- Legion Cage
	[249734] = true,	-- Storm Dragon Egg (wq:42242)
	[249749] = true,	-- DO NOT PUSH THIS BUTTON!
	[249765] = true,	-- Control Panel
	[249766] = true,	-- Stabilization Matrix Node
	[249767] = true,	-- Stabilization Matrix Node
	[249768] = true,	-- Stabilization Matrix Node
	[249769] = true,	-- Stabilization Matrix Node
	[249771] = true,	-- Heavy Stone (wq:42172)
	[249773] = true,	-- Control Panel
	[249814] = true,	-- Aluneth (q:42011)
	[249908] = true,	-- Knocker
	[250086] = true,	-- Cask of Arcwine (q:40730, 42725)
	[250227] = true,	-- Inert Leystone Charm (q:40349)
	[250231] = true,	-- Trailhead Drum (q:250231)
	[250232] = true,	-- Moosebone Fish-Hook (q:40355)
	[250233] = true,	-- Drogbar Gem-Roller (q:40357)
	[250238] = true,	-- Gondola (q:40730)
	[250239] = true,	-- Bottle of Arcwine (q:40730, 42725)
	[250240] = true,	-- Bottle of Arcwine (q:40730, 42725)
	[250264] = true,	-- Academy Door
	[250265] = true,	-- Legion Cage
	[250266] = true,	-- Legion Cage
	[250361] = true,	-- Sabotaged Portal Stabilizer (q:42369)
	[250378] = true,	-- Seal of the Tides (q:42225)
	[250379] = true,	-- High Potency Coil
	[250380] = true,	-- Low Potency Coil
	[250381] = true,	-- High Switch
	[250382] = true,	-- Low Switch
	[250424] = true,	-- Loose Rock (q:42431)
	[250429] = true,	-- Hunk of Foul Smelling Meat
	[250433] = true,	-- Felforge
	[250552] = true,	-- Locked Cage
	[250560] = true,	-- Legion Banner (q:40077)
	[250603] = true,	-- Curiously Charged Ring
	[250666] = true,	-- Seal of the Earth
	[250667] = true,	-- Seal of the Sky
	[250867] = true,	-- Keg of Spicy Grog
	[250903] = true,	-- Large Ceremonial Drum (q:42622, 44823)
	[250904] = true,	-- Medium Ceremonial Drum (q:42622, 44823)
	[250905] = true,	-- Small Ceremonial Drum (q:42622, 44823)
	[250916] = true,	-- Highmountain Brazier (q:40219)
	[250978] = true,	-- Highmountain Brazier (q:40219)
	[250979] = true,	-- Highmountain Brazier (q:40219)
	[250994] = true,	-- Highmountain Brazier (q:40219)
	[251016] = true,	-- Smoke Bombs
	[251021] = true,	-- Medical Supply Crate (q:42782)
	[251022] = true,	-- Medical Supply Crate (q:42782)
	[251023] = true,	-- Medical Supply Crate (q:42782)
	[251031] = true,	-- Highmountain Brazier (q:39577)
	[251047] = true,	-- Fal'adora Beacon
	[251125] = true,	-- Highmountain Brazier
	[251168] = true,	-- Ephemeral Crystal
	[251176] = true,	-- Legion Portal
	[251179] = true,	-- Legion Portal
	[251195] = true,	-- Keg of Armor Polish (q:42782)
	[251216] = true,	-- Prison Cage
	[251234] = true,	-- Light-Infused Crystals (q:42782)
	[251250] = true,	-- Baked Fish (q:44281, q:42782)
	[251251] = true,	-- Baked Fowl (q:44281, q:42782)
	[251252] = true,	-- Dumplings (q:44281, q:42782)
	[251253] = true,	-- Fried Rice (q:44281, q:42782)
	[251254] = true,	-- Grilled Fish (q:44281, q:42782)
	[251255] = true,	-- Ribs (q:44281, q:42782)
	[251257] = true,	-- Tideskorn Harpoon Launcher (q:38410, 38615)
	[251271] = true,	-- Shriektalon Totem
	[251272] = true,	-- Fearfeather Totem
	[251273] = true,	-- Reaverbeak Totem
	[251287] = true,	-- Massive Azsunian Pearl (q:42755)
	[251288] = true,	-- Gravestone (q:42005)
	[251324] = true,	-- Conspicuous Sand Pile (q:42728)
	[251329] = true,	-- Conspicuous Sand Pile (q:42728)
	[251334] = true,	-- Conspicuous Sand Pile (q:42728)
	[251412] = true,	-- Ritual Stone (q:38823)
	[251413] = true,	-- Ritual Stone (q:38823)
	[251431] = true,	-- Empowered Runestones
	[251434] = true,	-- Snarled Bramble
	[251482] = true,	-- Remains of the Fallen (Neltharion's Lair)
	[251490] = true,	-- Campfire (q:42868)
	[251492] = true,	-- Purified Water (q:42835)
	[251493] = true,	-- Shadefruit
	[251494] = true,	-- Purified Water (q:42835)
	[251496] = true,	-- Naga Weaponry
	[251556] = true,	-- Energy Vessel
	[251565] = true,	-- Unfortified Arcwine (q:42834)
	[251573] = true,	-- Legion Orb
	[251574] = true,	-- Legion Orb
	[251575] = true,	-- Legion Orb
	[251605] = true,	-- Fu Zan, the Wanderer's Companion (q:42765)
	[251626] = true,	-- Thousand-Year Arcwine (q:42841)
	[251763] = true,	-- Legion Portal
	[251954] = true,	-- Small Treasure Chest
	[251959] = true,	-- Ancient Elven Chest (q:43251)
	[251960] = true,	-- The Raven's Eye Tablet (q:43253)
	[252010] = true,	-- Crystallized Bough (q:43361)
	[252017] = true,	-- The Raven's Eye (q:42680)
	[252074] = true,	-- Basket of Root Vegetables (q:38331)
	[252076] = true,	-- Barrel of Crabs
	[252080] = true,	-- Hearty Vrykul Grains
	[252111] = true,	-- Noggenfogger Boom Bombs #1 (q:43485)
	[252113] = true,	-- Noggenfogger Boom Bombs #2 (q:43485)
	[252114] = true,	-- Noggenfogger Boom Bombs #3 (q:43485)
	[252115] = true,	-- Noggenfogger Boom Bombs #4 (q:43485)
	[252239] = true,	-- Shipwreck Debris (q:40046)
	[252243] = true,	-- Cage
	[252244] = true,	-- Cage
	[252276] = true,	-- Legion Intelligence
	[252286] = true,	-- Star Map
	[252329] = true,	-- Cage
	[252340] = true,	-- Murkwater Standard (q:42150)
	[252408] = true,	-- Ancient Mana Shard
	[252410] = true,	-- Scrolls, Sigils, and the Nightborne Way (q:43524)
	[252443] = true,	-- Containment Crystal (q:43525)
	[252541] = true,	-- Powder Keg
	[252568] = true,	-- Legion Cage (q:43394)
	[252571] = true,	-- Cage
	[252572] = true,	-- Cage
	[252665] = true,	-- Challenger's Cache (Eye of Aszhara)
	[252674] = true,	-- Challenger's Cache (Vault of the Wardens)
	[252680] = true,	-- Challenger's Cache (Maw of Souls)
	[252683] = true,	-- Challenger's Cache (The Arcway)
	[252690] = true,	-- Raven Nest (q:43786)
	[252691] = true,	-- Sewer Exit (q:37666)
	[252772] = true,	-- Ancient Mana Chunk
	[252774] = true,	-- Ancient Mana Crystal
	[252776] = true,	-- Arcway Outlet
	[252779] = true,	-- Arcway Outlet (q:43564)
	[252783] = true,	-- Arcway Outlet (q:43564)
	[252826] = true,	-- Plague Cistern
	[253071] = true,	-- Leyline Feed Primer (q:43588)
	[253078] = true,	-- Fertilized Dirt Mound
	[253085] = true,	-- Northern Surveying Pylon (q:44002)
	[253086] = true,	-- Eastern Surveying Pylon (q:44002)
	[253087] = true,	-- Western Surveying Pylon (q:44002)
	[253088] = true,	-- Southern Surveying Pylon (q:44002)
	[253095] = true,	-- Ancient Monument
	[253177] = true,	-- Dreamgrove Blossoms
	[253259] = true,	-- Crystal Oscillator (q:38558)
	[253280] = true,	-- Leystone Seam
	[253974] = true,	-- Ravencrest's Cache (Black Rook Hold)
	[253981] = true,	-- Extravagant Chest (Court of Stars)
	[253982] = true,	-- Spoils of Nightmare (Darkheart Thicket)
	[253992] = true,	-- Box of Trinkets (Eye of Azshara)
	[253993] = true,	-- Crusty Kvaldir Chest (Maw of Souls)
	[253999] = true,	-- Stolen Skyhorn Goods (Neltharion's Lair)
	[254001] = true,	-- Misplaced Chest (The Arcway)
	[254003] = true,	-- Legion Cache (Vault of the Wardens)
	[254024] = true,	-- Small Treasure Chest
	[254168] = true,	-- Spoils of the Nightmare (Cenarius)
	[254446] = true,	-- Bottle of Arcwine (q:40730, 42725)
	[254491] = true,	-- Nightborne Arms Cache (q:44769)
	[254504] = true,	-- The Magistrix Will Fall! (wq:44811)
	[254643] = true,	-- Bottle of Arcwine (q:40730, 42725)
	[254645] = true,	-- Bottle of Arcwine (q:40730, 42725)
	[254648] = true,	-- Bottle of Arcwine (q:40730, 42725)
	[254650] = true,	-- Bottle of Arcwine (q:40730, 42725)
	[254654] = true,	-- Bottle of Arcwine (q:40730, 42725)
	[255344] = true,	-- Felslate Seam
	[255930] = true,	-- Sun Sphere
	[255963] = true,	-- Vrykul Ancestral Chest
	[256789] = true,	-- Elven Treasure Chest
	[256790] = true,	-- Elven Treasure Chest
	[257289] = true,	-- Elven Treasure Chest
	[257290] = true,	-- Highmountain Clan Chest
	[257291] = true,	-- Nightborne Treasure Chest
	[257860] = true,	-- Mark of the Moonspirit
	[257870] = true,	-- Mark of the Moonspirit
	[257871] = true,	-- Mark of the Moonspirit
	[258305] = true,	-- Fried Rice
	[258307] = true,	-- Fried Rice
	[258308] = true,	-- Fried Rice
	[258309] = true,	-- Baked Fish
	[258310] = true,	-- Fried Rice
	[258312] = true,	-- Baked Fowl
	[258968] = true,	-- Hymdall's Cache (Halls of Valor)
	[258970] = true,	-- Tideskorn Harpoon Launcher
	[258976] = true,	-- Telemancy Beacon
	[259335] = true,	-- Coffee Press (q:42128)
	[259764] = true,	-- Love Potion No. 13
	[260249] = true,	-- Ancient Mana Shard
	[260492] = true,	-- Glowing Tome
	[260493] = true,	-- Mana-Infused Gem
	[260494] = true,	-- Twice-Fortified Arcwine
	[260498] = true,	-- Leypetal Blossom
	[260526] = true,	-- Spoils (Trial of Valor)
	[265509] = true,	-- Broken Telemancy Beacon
	[265521] = true,	-- Felsoul Cage (q:44727)
	[265572] = true,	-- Prison Cage (q:44751)
	[265598] = true,	-- Sealed Tome
	[266009] = true,	-- Telemancy Beacon (q:44740)
	[266029] = true,	-- Felsoul Cage (q:44727)
	[266032] = true,	-- Nightborne Arms Cache (q:44769)
	[266056] = true,	-- Nightborne Teleporter
	[266081] = true,	-- Thorim's Beacon (q:44787)
	[266092] = true,	-- Nightborne Scroll (q:44770)
	[266101] = true,	-- Nightborne Teleporter
	[266126] = true,	-- "Your Ancestors"
	[266127] = true,	-- "Just wanted you to feel at home, mon."
	[266128] = true,	-- "We found your mounts..."
	[266130] = true,	-- "Didn't want you to get the shakes."
	[266131] = true,	-- Replacement Sunwell
	[266150] = true,	-- Ley Line Tap (q:44874)
	[266166] = true,	-- Offering to Aviana
	[266184] = true,	-- Ley Line Tap (q:44874)
	[266285] = true,	-- The Magistrix Will Fall! (wq:44811)
	[266298] = true,	-- Magically Purified Water
	[266301] = true,	-- Shal'dorei Foodstuff
	[266307] = true,	-- Depleted Fel Crystal (q:45028)
	[266405] = true,	-- Discarded Orb
	[266406] = true,	-- Telemancy Notes
	[266407] = true,	-- Energy Disruptor (q:44964)
	[266483] = true,	-- Gift of the Nightborne (Gul'Dan)
	[266592] = true,	-- Medivh's Footlocker (Mana Devourer)
	[266655] = true,	-- Large Ceremonial Drum (q:42622, 44823)
	[266663] = true,	-- Duskwatch Scrying Orb
	[266670] = true,	-- Disabled Sentry Pylon (q:45203)
	[266689] = true,	-- Medium Ceremonial Drum (q:42622, 44823)
	[266703] = true,	-- Energy Disruptor (q:44964)
	[266704] = true,	-- Energy Disruptor (q:44964)
	[266736] = true,	-- Levia's Research Journal (q:47057)
	[266847] = true,	-- Control Room
	[266849] = true,	-- Forge Room
	[266867] = true,	-- Control Console
	[266951] = true,	-- Barrel of Storm Brew (q:45404)
	[267041] = true,	-- Fel-Infused Gunpowder Cache (q:46308, 45628, 45629)
	[267176] = true,	-- Felsworn Cage
	[267177] = true,	-- Felsworn Cage
	[267221] = true,	-- Control Console
	[267279] = true,	-- Sweetgrass
	[267575] = true,	-- Sunken Cache (q:45473)
	[267580] = true,	-- Cache of Holy Water (q:45770)
	[267600] = true,	-- Saltwater Crane Egg (wq:45934)
	[267729] = true,	-- Argunite Crystal (q:46213)
	[267768] = true,	-- Unearthed Antiquities (q:46075)
	[267769] = true,	-- Unearthed Antiquities (q:46075)
	[267770] = true,	-- Unearthed Antiquities (q:46075)
	[267778] = true,	-- Harpy Nest (q:46126)
	[267920] = true,	-- Legion Cage
	[267952] = true,	-- Stolen Crate (q:44850)
	[268380] = true,	-- Legion Cage (q:46262)
	[268436] = true,	-- Unearthed Relic (Broken Shore)
	[268437] = true,	-- Smoldering Infernal Core
	[268440] = true,	-- Highborne Archaeology Find
	[268442] = true,	-- Xorothian Calling Stone (q:46243)
	[268450] = true,	-- Highmountain Tauren Archaeology Find
	[268451] = true,	-- Demonic Archaeology Find
	[268453] = true,	-- Highborne Archaeology Find
	[268454] = true,	-- Brew Still (q:45442)
	[268455] = true,	-- Highborne Mass Grave
	[268457] = true,	-- Lost Highborne Journal
	[268466] = true,	-- Demonic Archaeology Find
	[268617] = true,	-- Control Console
	[268643] = true,	-- Codex Draconomicus Rubicus (q:46812)
	[268715] = true,	-- Abjurist's Satchel (wq:45973)
	[268734] = true,	-- Crystallized Fel
	[268745] = true,	-- Ancient Pylon (q:46818)
	[268760] = true,	-- Argunite Matrix
	[268765] = true,	-- Disturbed Mud (q:46825)
	[268800] = true,	-- Legion Cage
	[268805] = true,	-- Pawprint
	[268806] = true,	-- Pawprint
	[268807] = true,	-- Pawprint
	[268808] = true,	-- Pawprint
	[269026] = true,	-- Ancient Gong
	[269075] = true,	-- Small Treasure Chest (Stormheim)
	[269080] = true,	-- Small Treasure Chest (Stormheim)
	[269278] = true,	-- Fel-Encrusted Herb
	[269843] = true,	-- Challenger's Cache (Cathedral of Eternal Night)
	[269852] = true,	-- Challenger's Cache (Return to Karazhan: Upper)
	[269871] = true,	-- Challenger's Cache (Return to Karazhan: Upper)
	[269940] = true,	-- Legion Cache (Return to Karazhan: Upper)
	[270040] = true,	-- Nearly-hatching Pterrordax Egg
	[270902] = true,	-- Weathered Shrine
	[270918] = true,	-- Soothing Lilybud (q:47259)
	[271014] = true,	-- Tarkaj's Warblade (q:47317)
	[271097] = true,	-- Abandoned Altar
	[271098] = true,	-- Discarded Naaru Figurine
	[271099] = true,	-- Spoils of the Legion's Fall (Tomb of Sargeras)
	[271100] = true,	-- Frantic Wall Scrawling
	[271114] = true,	-- Eredar Bones (wq:47624)
	[271227] = true,	-- Hidden Wyrmtongue Cache
	[271554] = true,	-- Veiled Wyrmtongue Chest
	[271558] = true,	-- Nesingwary's Favorite Rifle (q:47586)
	[271559] = true,	-- Nesingwary's Campfire (q:47586)
	[271561] = true,	-- Dwarf Trap
	[271648] = true,	-- Stolen Idol of Krag'wa
	[271667] = true,	-- Naga Cage
	[271809] = true,	-- Gate (q:47310)
	[271839] = true,	-- Sethrak Cage (q:47317)
	[271840] = true,	-- Sethrak Cage (q:47317)
	[271938] = true,	-- Cell Block Lever (q:47098)
	[272009] = true,	-- Preserved Crystal Collection (wq:47828)
	[272010] = true,	-- Crystallized Memory (wq:47828)
	[272313] = true,	-- Leaking Fel Spreader (q:47707)
	[272387] = true,	-- Time Chest
	[272409] = true,	-- Message Rocket (q:47245)
	[272619] = true,	-- Spire Stabilizer
	[272622] = true,	-- Cursed Treasure
	[272689] = true,	-- Challenger's Cache (Seat of the Triumvirate)
	[272692] = true,	-- Sigil of Awakening
	[272768] = true,	-- Empyrium Deposit
	[272770] = true,	-- Eredar War Supplies
	[272778] = true,	-- Rich Empyrium Deposit
	[272780] = true,	-- Empyrium Seam
	[272782] = true,	-- Astral Glory
	[272918] = true,	-- Gilded Triumvirate Chest (Seat of the Triumvirate)
	[273052] = true,	-- Fel-Encrusted Herb
	[273245] = true,	-- Vindicaar Matrix Core
	[273270] = true,	-- Harbor Seaweed (q:48352)
	[273274] = true,	-- Congealed Void Crystal (wq:48094)
	[273292] = true,	-- Vindicaar Matrix Core (q:47287)
	[273443] = true,	-- Void-Seeped Cache
	[273537] = true,	-- Gravebloom (q:51787)
	[273658] = true,	-- Light's Judgment (q:47526)
	[273660] = true,	-- Mysterious Trashpile
	[273679] = true,	-- Sethrak Cage
	[273716] = true,	-- Crest of Knowledge
	[273775] = true,	-- Well-Preserved Tome (q:47685)
	[273787] = true,	-- Teleportation Crystal (q:47652)
	[273836] = true,	-- Backpack (q:48585)
	[273837] = true,	-- Supply Pouch (q:48585)
	[273914] = true,	-- Ancient Warding Crystal
	[273915] = true,	-- Ancient Mending Crystal
	[273991] = true,	-- Spire Stabilizer (wq:48614)
	[275099] = true,	-- Saurolisk Egg
	[276199] = true,	-- Vindicaar Beacon (q:48668)
	[276233] = true,	-- Door
	[276234] = true,	-- Riverbud
	[276236] = true,	-- Star Moss
	[276237] = true,	-- Akunda's Bite
	[276238] = true,	-- Winter's Kiss
	[276239] = true,	-- Siren's Sting
	[276240] = true,	-- Sea Stalks
	[276262] = true,	-- Trogg Cage (q:48196)
	[276270] = true,	-- Soup Stone (q:48778)
	[276496] = true,	-- Durable Seashell (q:48899)
	[276503] = true,	-- Boon of Life (Antorus, Mythic)
	[276616] = true,	-- Monelite Deposit
	[276617] = true,	-- Storm Silver Deposit
	[276618] = true,	-- Platinum Deposit
	[276619] = true,	-- Monelite Seam
	[276620] = true,	-- Storm Silver Seam
	[276621] = true,	-- Rich Monelite Deposit
	[276622] = true,	-- Rich Stormsilver Deposit
	[276623] = true,	-- Rich Platinum Deposit
	[277181] = true,	-- Crown of the Triumvirate
	[277336] = true,	-- Treasure Chest
	[277355] = true,	-- The Pantheon's Bounty (Antorus, Mythic)
	[277427] = true,	-- Packaged Relics (q:49232)
	[277526] = true,	-- Freshly Dug Sand (q:49138)
	[277859] = true,	-- Jailer Cage (q:49286)
	[277876] = true,	-- Sethrak Cage (q:49334)
	[277899] = true,	-- Sethrak War Banner (q:49327)
	[277910] = true,	-- Sethrak Cage (q:50656)
	[278150] = true,	-- Pile of Wood (Warfronts)
	[278189] = true,	-- Nazeshi Cage
	[278217] = true,	-- Alor'idal Crystal (q:49077)
	[278336] = true,	-- Tortollan Traveling Pack (q:49284)
	[278349] = true,	-- Tortollan Scroll Case (q:49284)
	[278456] = true,	-- Treasure Chest (Zuldazar)
	[278459] = true,	-- Treasure Chest (Zuldazar)
	[278462] = true,	-- Treasure Chest (Zuldazar)
	[278476] = true,	-- Zandalari Archaeology Find
	[278477] = true,	-- Drust Archaeology Find
	[278685] = true,	-- Sethrak Skull (q:49676)
	[278694] = true,	-- Treasure Chest (Zuldazar)
	[278716] = true,	-- Treasure Chest (Zuldazar)
	[278795] = true,	-- Treasure Chest (Zuldazar)
	[279044] = true,	-- Zandalari Rushes
	[279293] = true,	-- Sweetleaf Bush
	[279346] = true,	-- Urn of Voices
	[279649] = true,	-- Cache of the Leviathan
	[279654] = true,	-- Freya's Heroic Gift [Freya]
	[279655] = true,	-- Cache of Heroic Innovation [Mimiron]
	[279656] = true,	-- Cache of Heroic Storms [Thorim]
	[280335] = true,	-- Essence Collector
	[280348] = true,	-- The Word of Zul II (q:49424)
	[280349] = true,	-- The Word of Zul II (q:49424)
	[280350] = true,	-- The Word of Zul III (q:49424)
	[280571] = true,	-- Essence Collector
	[280572] = true,	-- Essence Collector
	[280603] = true,	-- Ritual Effigy (q:51657)
	[280611] = true,	-- Ancient Gong (q:50076)
	[281024] = true,	-- Idol of Rezan (q:47738)
	[281079] = true,	-- Star Moss
	[281173] = true,	-- Mysterious Trashpile
	[281217] = true,	-- Nazeshi Cage (q:49287)
	[281218] = true,	-- Nazeshi Cage (q:49287)
	[281219] = true,	-- Nazeshi Cage (q:49287)
	[281256] = true,	-- Mysterious Trashpile
	[281303] = true,	-- Pterrordax Nest
	[281363] = true,	-- Mysterious Trashpile
	[281365] = true,	-- Jani's Stash
	[281367] = true,	-- Cache of Toys
	[281368] = true,	-- Rare Cache of Storms
	[281369] = true,	-- Cache of Storms
	[281370] = true,	-- Cache of Innovation
	[281371] = true,	-- Cache of Heroic Innovation
	[281372] = true,	-- Cache of Living Stone
	[281373] = true,	-- Rare Cache of Winter
	[281374] = true,	-- Cache of Winter
	[281376] = true,	-- Freya's Gift
	[281377] = true,	-- Freya's Heroic Gift
	[281380] = true,	-- Mysterious Trashpile
	[281385] = true,	-- Mysterious Trashpile
	[281389] = true,	-- Mysterious Trashpile
	[281422] = true,	-- Telemancy Beacon (q:48400)
	[281469] = true,	-- Raptor's Eggs (q:50497)
	[281608] = true,	-- Relic of the Keepers (q:48871)
	[281722] = true,	-- Grimy Scroll (q:50961, 50634)
	[281867] = true,	-- Star Moss
	[281868] = true,	-- Star Moss
	[281869] = true,	-- Siren's Sting
	[281870] = true,	-- Riverbud
	[281872] = true,	-- Sea Stalks
	[281903] = true,	-- Treasure Chest (Zuldazar)
	[281905] = true,	-- Treasure Chest (Zuldazar)
	[282481] = true,	-- Ransacked Supplies (wq:50962 [A], wq:50813 [H])
	[282626] = true,	-- Fish Pile
	[282660] = true,	-- Urn of Agussu
	[282740] = true,	-- Mysterious Trashpile
	[284468] = true,	-- 7th Legion Supply Crate (q:50966)
	[284473] = true,	-- Plundered Supplies
	[287006] = true,	-- Faithless Weapon Rack (q:49665)
	[287066] = true,	-- Morgrum's Device (q:49282)
	[287068] = true,	-- Morgrum's Device
	[287161] = true,	-- Ancient Texts
	[287238] = true,	-- Ancient Altar
	[287314] = true,	-- Disturbed Sand
	[287490] = true,	-- Cursed Treasure
	[287493] = true,	-- Cursed Treasure
	[287495] = true,	-- Pirate Hat
	[288189] = true,	-- Bonebeak Scavenger Meat (q:51228)
	[288190] = true,	-- Bonebeak Scavenger Meat (q:51228)
	[288191] = true,	-- Brineclaw Meat (q:51228)
	[288192] = true,	-- Brineclaw Meat (q:51228)
	[288601] = true,	-- Inconspicuous Seaforium Bomb
	[288604] = true,	-- Treasure Chest (Zuldazar)
	[288636] = true,	-- Council's Tribute [Council of Captains]
	[288637] = true,	-- The Council's Cache [The Council of Tribes]
	[288638] = true,	-- Boon of the First King [Dazar, The First King]
	[288639] = true,	-- Treasure Rich Flotsam [Viq'Goth]
	[288640] = true,	-- Sethraliss Treasure [Avatar of Sethraliss]
	[289522] = true,	-- Titan Translocator
	[290527] = true,	-- Urn of Vol'Jin (q:51516)
	[290678] = true,	-- Altar of Gonk
	[290708] = true,	-- Anchor Chains (q:51592)
	[290709] = true,	-- Crate of Canvas (q:51592)
	[290710] = true,	-- Canvas Bolt (q:51592)
	[290711] = true,	-- Anchor Chain (q:51592)
	[290712] = true,	-- Sandworn Blade (q:51602)
	[290718] = true,	-- Place Trap (q:51619 & q:51767)
	[290747] = true,	-- Jambani Stockpile
	[290748] = true,	-- Jambani Stockpile
	[290749] = true,	-- Jambani Stockpile
	[290750] = true,	-- Jambani Stockpile
	[290773] = true,	-- Altar of Akunda
	[290776] = true,	-- Gunpowder Crate (q:51596)
	[290803] = true,	-- Gunpowder Crate (q:51599)
	[290822] = true,	-- Dark Fissure
	[290827] = true,	-- Equipment Locker (q:47098)
	[290842] = true,	-- Odoriferous Stew (q:51677)
	[290903] = true,	-- Horde Banner (q:51438)
	[290975] = true,	-- Silver Nugget (q:51707 & q:51743)
	[290996] = true,	-- Temple of Rezan Map (q:51679)
	[291079] = true,	-- MOTHER's Cache [MOTHER] LFR/Normal
	[291234] = true,	-- Steaming Fresh Carrion (q:47272)
	[291235] = true,	-- Steaming Fresh Carrion (q:47272)
	[291236] = true,	-- Steaming Fresh Carrion (q:47272)
	[291261] = true,	-- Woven Idol
	[292390] = true,	-- Horde Banner (q:52127)
	[292535] = true,	-- Altar of Kimbul (q:47578)
	[292764] = true,	-- Metal Scraps (q:52142 & q:52160)
	[292765] = true,	-- Discarded Toolbox (q:52142 & q:52160)
	[292835] = true,	-- Titan Console (Uldir)
	[292868] = true,	-- Horde Banner (q:52222)
	[292917] = true,	-- Sparkling Tidescale (q:52258)
	[293121] = true,	-- Horde Banner (q:52276)
	[293134] = true,	-- Large Azerite Grenade (q:52252)
	[293211] = true,	-- Stolen Idol of Krag'wa
	[293297] = true,	-- Horde Banner (q:52314)
	[293314] = true,	-- Horde Banner (q:52320)
	[293351] = true,	-- Truffle
	[293445] = true,	-- Truffle
	[293446] = true,	-- Truffle
	[293449] = true,	-- Truffle
	[293550] = true,	-- Horde Banner (q:52479)
	[293711] = true,	-- Sack of Booty
	[293734] = true,	-- Horde Banner (q:52777)
	[293883] = true,	-- Battlechest of the Horde (q:52490)
	[294017] = true,	-- Treated Shipwood (q:52879)
	[294018] = true,	-- Treated Shipwood (q:52879)
	[294019] = true,	-- Treated Shipwood (q:52879)
	[294022] = true,	-- Treated Shipwood (q:52879)
	[294170] = true,	-- Sealed Tideblood (q:52968)
	[296252] = true,	-- Box of Large Azerite Grenades (q:52252)
	[296855] = true,	-- Truffle
	[297832] = true,	-- Obsidian Cache [Sartharion] 10 Normal
	[297836] = true,	-- Obsidian Cache [Sartharion] 25 Normal
	[297844] = true,	-- Cache of the Leviathan
	[297850] = true,	-- Iron Cache []
	[297851] = true,	-- Iron Cache [Assembly of Iron]
	[297852] = true,	-- Iron Cache []
	[297860] = true,	-- General's Cache [General Vezax]
	[297869] = true,	-- Titan's Cache [Yogg'Saron] TW / Heroic?
	[297871] = true,	-- Titan's Cache [Yogg'Saron] N 2 keepers?
	[297872] = true,	-- Titan's Cache [Yogg'Saron] N
	[297873] = true,	-- Titan's Cache [Yogg'Saron]
	[297899] = true,	-- Cache of Toys [XT-002 Deconstuctor]
	[302954] = true,	-- Blacktooth Brawler Stash
	[303148] = true,	-- Spoils of the Nexus-King
	[305839] = true,	-- Shortfuse Special
	[305840] = true,	-- Bag of Bombs
	[307028] = true,	-- Azerite Grenades (q:53950)
	[308100] = true,	-- Engine Gearing (q:53885)
	[308103] = true,	-- Azerite Cannon Balls (q:53885)
	[308381] = true,	-- Alliance Cage (q:53883)
	[309886] = true,	-- Engine Gearing (q:53712)
	[309925] = true,	-- Fuel Barrel
	[310693] = true,	-- The Glaive of Vol'jin
	[311174] = true,	-- Volatile Azerite Weapons (q:54177)
	[311182] = true,	-- Crawler Mine Parts (q:54189)
	[311183] = true,	-- Remote Mine Controls (q:54189)
	[311206] = true,	-- Spider Ichor (q:54104)
	[311563] = true,	-- Proudmoore Strongbox [Lady Jaina Proudmoore]
	[311564] = true,	-- Abandoned Tidepriest Cache [Stormwall Blockade]
	[312293] = true,	-- Mana Crystal
	[312348] = true,	-- Crate of Supplies
	[315945] = true,	-- Prisoner Cage (q:54008)
	[315946] = true,	-- Prisoner Cage (q:54008)
	[315947] = true,	-- Prisoner Cage (q:54008)
	[316270] = true,	-- Ball & Chain (q:54559)
	[316399] = true,	-- Azerite Chest (q:54644)
	[316434] = true,	-- Azerite Chest (q:54664)
	[316440] = true,	-- Azerite Chest (q:54681)
	[316707] = true,	-- Expedition Strongbox [Grong]
	[316871] = true,	-- Treasure of the Zandalari [King Rastakhan]
	[322020] = true,	-- Pile of Coins (Armored Vaultbot)
	[322065] = true,	-- Reinforced Cage (q:54959)
	[322358] = true,	-- Waterlogged Alliance Crate (q:57331)
	[322413] = true,	-- Glimmering Chest
	[322651] = true,	-- Storage Crate (q:54733)
	[322787] = true,	-- Shrine of Torcali (q:55252)
	[322791] = true,	-- Kelpberry (q:56146 & q:55638)
	[322803] = true,	-- Kelpberry (q:56146 & q:55638)
	[322805] = true,	-- Calling Conch
	[324413] = true,	-- Amathet Cache (BFA Uldum Assault)
	[325425] = true,	-- Wanderer's Wayshrine
	[325426] = true,	-- Wanderer's Wayshrine
	[325427] = true,	-- Wanderer's Wayshrine
	[325476] = true,	-- Direbloom (q:55504)
	[325478] = true,	-- Direbloom (q:55504)
	[325618] = true,	-- Titan Artifact (BFA Uldum Assault)
	[325620] = true,	-- Titan Artifact (BFA Uldum Assault)
	[325632] = true,	-- Burial Mound
	[325722] = true,	-- Titan Translocator
	[325799] = true,	-- Pile of Flotsam
	[325874] = true,	-- Osmenite Seam
	[325875] = true,	-- Osmenite Deposit
	[325881] = true,	-- Sand Pile (q:55681)
	[325883] = true,	-- Highborne Relic (q: 55659)
	[325974] = true,	-- Amathet Cache (BFA Uldum Assault)
	[325981] = true,	-- Amathet Cache (BFA Uldum Assault)
	[325996] = true,	-- Blessed Sunstone (BFA Uldum Assault)
	[326066] = true,	-- Shiny Seashell (q:55766)
	[326070] = true,	-- Shiny Seashell (q:55766)
	[326071] = true,	-- Shiny Seashell (q:55766)
	[326139] = true,	-- Alcohol-Free Brewfest Sampler
	[326214] = true,	-- Fetid Limb
	[326239] = true,	-- Fathom Egg (q:55883)
	[326594] = true,	-- Arcane Tome
	[326598] = true,	-- Zin'anthid
	[326651] = true,	-- Catapult (q:55989)
	[326727] = true,	-- Shipwrecked Keg (q: 56001 & q: 56265)
	[327146] = true,	-- Harpy Totem (q: 55881)
	[327158] = true,	-- Neptulian Clam (q: 56153 & 56035)
	[327230] = true,	-- Jelly Deposit
	[327520] = true,	-- Tonk Treasures [Operation: Mechagon)]
	[327576] = true,	-- Glimmering Chest
	[327577] = true,	-- Glimmering Chest
	[327578] = true,	-- Glimmering Chest
	[327614] = true,	-- Forge Defense Console (q:56209)
	[327678] = true,	-- Forge Defense Console (q:56209)
	[327679] = true,	-- Forge Defense Console (q:56209)
	[327680] = true,	-- Forge Defense Console (q:56209)
	[327682] = true,	-- Azshara Chest [Aszhara] LFR/Normal
	[328315] = true,	-- Mysterious Trashpile
	[328397] = true,	-- Power Terminal (q:56209)
	[328439] = true,	-- Catacombs Entrance (q:56189)
	[329639] = true,	-- Sharas'dal, Scepter of Tides (q:56429)
	[329643] = true,	-- The Ways of the Old Gods (q:56189)
	[329644] = true,	-- Bolt of Embroidered Cloth (q:56189)
	[329896] = true,	-- Shipwrecked Keg (q:56001, 56265)
	[329926] = true,	-- Sharas'dal, Scepter of Tides (q:56644)
	[330194] = true,	-- Prismatic Crystal
	[332278] = true,	-- Flower of Fortitude (q:56903)
	[332279] = true,	-- Flower of Sincerity (q:56903)
	[332280] = true,	-- Flower of Vigor (q:56903)
	[332281] = true,	-- Flower of Vigor (q:56904)
	[332282] = true,	-- Flower of Peace (q:56904)
	[332283] = true,	-- Flower of Felicity (q:56904)
	[332287] = true,	-- Flower of Compassion (q:56905)
	[332288] = true,	-- Flower of Reflection (q:56905)
	[332289] = true,	-- Flower of Solemnity (q:56905)
	[332292] = true,	-- Flower of Thoughtfulness (q:56906)
	[332293] = true,	-- Flower of Luck (q:56906)
	[332294] = true,	-- Flower of Generosity (q:56906)
	[332549] = true,	-- The Serpent Masters (q:56538)
	[332550] = true,	-- Power through Blood (q:56538)
	[332551] = true,	-- Will of Stone (q:56538)
	[332552] = true,	-- The Origins of the Mogu (q:56538)
	[334115] = true,	-- Explosive Crate (q:57148)
	[334122] = true,	-- Bomb Location (Vision of Stormwind)
	[334587] = true,	-- Forgotten Weapon (q:57284)
	[334732] = true,	-- Glimmering Chest
	[334733] = true,	-- Glimmering Chest
	[334734] = true,	-- Glimmering Chest
	[334735] = true,	-- Glimmering Chest
	[334736] = true,	-- Glimmering Chest
	[334751] = true,	-- Zanj'ir Weapon Rack (q:57333)
	[334758] = true,	-- Corrupted Chest
	[334785] = true,	-- Danielle's Lucky Fishing Rod
	[334791] = true,	-- Lift Controls (q:57362)
	[334839] = true,	-- Suspicious Crate (q:57090)
	[334943] = true,	-- Filthy Rubble
	[336906] = true,	-- Animacone (q:62774)
	[337238] = true,	-- Crumbled Sinstones
	[337241] = true,	-- Stashed Equipment
	[338224] = true,	-- Cache of the Fire Lord
	[339287] = true,	-- Iron Chains
	[340023] = true,	-- Diagnostic Console: Uldir (q:58506)
	[340025] = true,	-- Diagnostic Console: Uldaman (q:58506)
	[340026] = true,	-- Diagnostic Console: Ulduar (q:58506)
	[340027] = true,	-- Diagnostic Console: Uldum (q:58506)
	[340458] = true,	-- Fragment of Void (q:58615)
	[340625] = true,	-- Alver's Annals of Strategy (q:58622)
	[340634] = true,	-- How Not To Lose (q:58622)
	[340648] = true,	-- How Not To Lose (q:58622)
	[340649] = true,	-- Krexus's Guide To War (q:58622)
	[340839] = true,	-- Skewering Needle (q:58680)
	[340843] = true,	-- Razorthread Spool (q:58680)
	[341808] = true,	-- Gersahl Shrub
	[341820] = true,	-- Vault of the Black Empire
	[342366] = true,	-- Veil Blossom (q:59002)
	[342375] = true,	-- Sands of Shifting Visions (q:56472)
	[343668] = true,	-- Concentrated Royal Jelly (q:58825)
	[344738] = true,	-- Titan Console (q:56541)
	[344755] = true,	-- Overflowing Chalice (q:62784)
	[345458] = true,	-- Prize Bag
	[348639] = true,	-- Anima Stores (q:59581)
	[348740] = true,	-- Anima Container (q:59599)
	[348741] = true,	-- Anima Container (q:59599)
	[348830] = true,	-- Depleted Anima Canister (q:59601)
	[348942] = true,	-- Necrotic Bulwark (q:59650)
	[349136] = true,	-- Forgotten Memorandum (q:59717)
	[349274] = true,	-- Forgotten Memorandum (q:59717)
	[349382] = true,	-- Basket of Enchanted Wings (q:60337)
	[349383] = true,	-- Basket of Enchanted Wings (q:60337)
	[349393] = true,	-- Battered Chest (q:59740)
	[349518] = true,	-- Used Cage (q:59822)
	[349520] = true,	-- Used Cage (q:59822)
	[349543] = true,	-- Animacone
	[349593] = true,	-- Banner of Remembrance
	[349607] = true,	-- Soul Cage
	[349613] = true,	-- Banner of Remembrance (q:61342)
	[349614] = true,	-- Banner of Remembrance (q:61342)
	[349885] = true,	-- Guide To Marching (q:58622)
	[350064] = true,	-- Battered Scrollcase (q:58771)
	[350065] = true,	-- Creased Scroll (q:58771)
	[350066] = true,	-- Dusty Scroll Bundle (q:58771)
	[350067] = true,	-- Tattered Scroll (q:58771)
	[350084] = true,	-- Rich Sinvyr Deposit
	[350803] = true,	-- Harpy Totem (q:55881 [A], 59946 [H])
	[350978] = true,	-- Queen's Conservatory Cache
	[351473] = true,	-- Droplets of Anima (q:60176)
	[351477] = true,	-- Catapult (q:55989 [A], 59980 [H])
	[352047] = true,	-- Ardenmoth Cocoon (q:60337)
	[352048] = true,	-- Edible Redcap
	[352089] = true,	-- Supply Baskets (q:60475)
	[352095] = true,	-- Soulbreaker Trap
	[352180] = true,	-- Rubble Pile
	[352239] = true,	-- Ripe Purian
	[352433] = true,	-- Cache of Eyes
	[352452] = true,	-- Dredger Chisel (q:60487)
	[352453] = true,	-- Mailbox
	[352593] = true,	-- Place Shard (q:59751)
	[352594] = true,	-- Place Shard (q:59751)
	[352595] = true,	-- Place Shard (q:59751)
	[352719] = true,	-- Harvest Key
	[352985] = true,	-- Mawsworn Armaments
	[353017] = true,	-- Servant's Basic Kit (q:60602)
	[353170] = true,	-- Place Blade (q:60644)
	[353195] = true,	-- Locked Door @ 61.2 60.3 REVENDRETH (q:58391)
	[353237] = true,	-- Broken Mirror
	[353362] = true,	-- Flickering Portrait
	[353410] = true,	-- Lid
	[353411] = true,	-- Lid
	[353652] = true,	-- Catalyst of Power (q:60656)
	[353653] = true,	-- Catalyst of Power (q:60656)
	[353655] = true,	-- Sinstone Fragment (q:60656)
	[353947] = true,	-- Discarded Vial
	[354077] = true,	-- Pretend To Win (q:58622)
	[354132] = true,	-- Stage Light (Ember Court)
	[354134] = true,	-- Stage Prop (Ember Court)
	[354649] = true,	-- Relic Hoard
	[355197] = true,	-- Rune of Constructs
	[355198] = true,	-- Rune of Constructs
	[355295] = true,	-- Dusty Cache of Ancient Treasure [Mueh'zala]
	[355346] = true,	-- Kaal's Armaments [General Kaal]
	[355436] = true,	-- Crate of Gnomish Machinations [The Manastorms]
	[355836] = true,	-- Cage (q:60190)
	[355915] = true,	-- Razorthread Spool (q:58680)
	[355924] = true,	-- Brazier of Challenge (q:61477)
	[355925] = true,	-- Brazier of Challenge (q:61477)
	[355927] = true,	-- Brazier of Challenge (q:61477)
	[355937] = true,	-- Hazardous Animacache (q:60531)
	[355938] = true,	-- Potion of Fortification (q:60531)
	[355939] = true,	-- Blazing Boneplate (q:60531)
	[355941] = true,	-- Book of Rituals (q:60531)
	[355971] = true,	-- Stoneborn Glaive (q:61402)
	[356547] = true,	-- Cage (q:61548)
	[356560] = true,	-- Explosive Animastore (q:60532)
	[356561] = true,	-- Everburn Lantern (q:60532)
	[356562] = true,	-- Emberlight Lantern (q:60532)
	[356563] = true,	-- Sanguine Rose (q:60532)
	[356596] = true,	-- Feather Cap (q:61406)
	[356597] = true,	-- Lacy Bell Morel (q:61406)
	[356608] = true,	-- Runic Keyhole
	[356673] = true,	-- Madalav's Hammer
	[356696] = true,	-- Alexandros Mograine's Substantial Tribute (Ember Court)
	[356763] = true,	-- Rune of the Chosen
	[356764] = true,	-- Rune of the Chosen
	[356765] = true,	-- Rune of the Chosen
	[356766] = true,	-- Burden of Penitences
	[356885] = true,	-- Stolen Memento (Ember Court)
	[357329] = true,	-- Chest
	[357330] = true,	-- Chest
	[357331] = true,	-- Chest
	[357417] = true,	-- Gorm Giblet (q:58449)
	[357751] = true,	-- Spoils of Sin (Artificer Xy'mox) [M]
	[357752] = true,	-- Cache of the Sun King (Sun King's Salvation) [M]
	[358297] = true,	-- Purified Nectar (q:62276)
	[358326] = true,	-- Amethystine Powder (q:62320)
	[358389] = true,	-- Essence of Bastion
	[358390] = true,	-- Essence of Ardenweald
	[358391] = true,	-- Essence of Revendreth
	[358392] = true,	-- Essence of Maldraxxus
	[358568] = true,	-- Remains (q:62630)
	[358572] = true,	-- Extra Gooey Gorm Gunk
	[361260] = true,	-- Forsworn Axiom
	[363824] = true,	-- Cage (q:62720)
	[364337] = true,	-- Hopebreaker Snare
	[364345] = true,	-- A Faintly Glowing Seed
	[364940] = true,	-- Banner of Remembrance
	[364950] = true,	-- Scroll of Dark Empowerment (q:63056, 63063)
	[364975] = true,	-- Prime Scroll (q:63054)
	[364976] = true,	-- Prime Scroll (q:63055)
	[364979] = true,	-- Prime Scroll (q:63057)
	[364980] = true,	-- Prime Scroll (q:63058, 63061)
	[364983] = true,	-- Scroll of Dark Empowerment (q:63064)
	[364996] = true,	-- Teleportation Pad (Tomb of Sargeras)
	[364997] = true,	-- Teleportation Pad (Tomb of Sargeras)
	[367940] = true,	-- Theotar's Egg (Ember Court)
	[367942] = true,	-- Temel's Egg (Ember Court)
	[367943] = true,	-- Prince Renathal's Egg (Ember Court)
	[367944] = true,	-- Lord Garridan's Egg (Ember Court)
	[368236] = true,	-- Mawsworn Cage (q:63705)
	[368290] = true,	-- Vengeful Soul Prison
	[368304] = true,	-- Damaged Binding
	[368332] = true,	-- Focusing Prism
	[368333] = true,	-- Focusing Prism
	[368602] = true,	-- Seeping Cone (q:63935)
	[368604] = true,	-- Mawsworn Cage
	[368605] = true,	-- Cage (SoD)
	[368606] = true,	-- Cage (SoD)
	[368617] = true,	-- Memorial to Archivist Roh-Gema
	[368623] = true,	-- Drop Box (q:63954)
	[368625] = true,	-- Observation Device (q:63958)
	[368626] = true,	-- Observation Device (q:63960)
	[368627] = true,	-- Observation Device (q:63959)
	[368628] = true,	-- Observation Device (q:63962)
	[368630] = true,	-- Drop Box (q:63955)
	[368631] = true,	-- Observation Device (q:63961)
	[368638] = true,	-- Shipping Documents (q:63979)
	[368677] = true,	-- Memorial to Archivist Roh-Kiel
	[369137] = true,	-- Pet Supplies (q:64203)
	[369306] = true,	-- Bundle of Writings (q:64224)
	[369308] = true,	-- Undelivered Mail (q:64224)
	[369309] = true,	-- Unattended Books (q:64224)
	[369375] = true,	-- Triggered Trap (q:64226)
	[369435] = true,	-- Uncorrupted Razorwing Egg
	[370492] = true,	-- Overloaded Protector (q:64840)
	[373497] = true,	-- Mawsteel Shard
	[373517] = true,	-- Place Shard (q:64813)
	[373525] = true,	-- Place Shard (q:64813)
	[373526] = true,	-- Place Shard (q:64813)
	[373527] = true,	-- Place Shard (q:64813)
	[373534] = true,	-- Mawsteel Shard
	[375106] = true,	-- Instructional Bit (q:65325)
	[375234] = true,	-- Hardened Draconium Deposit
	[375235] = true,	-- Molten Draconium Deposit
	[375240] = true,	-- Infurious Draconium Deposit
	[375241] = true,	-- Bubble Poppy
	[375282] = true,	-- Mawsteel Shard
	[375285] = true,	-- Mawsteel Shard
	[375290] = true,	-- Cypher Bound Chest
	[375362] = true,	-- Avian Nest
	[375363] = true,	-- Mawsworn Supply Chest
	[375530] = true,	-- Forgotten Treasure Vault
	[375536] = true,	-- Xy'rath's Booby-Trapped Cache
	[375886] = true,	-- Treasures of the First Ones [Halondrus] LFR
	[375901] = true,	-- Treasures of the First Ones [Anduin Wrynn] LFR
	[376036] = true,	-- Nomad Cache
	[376210] = true,	-- Crystal Focus
	[376211] = true,	-- Crystal Key
	[376386] = true,	-- Disturbed Dirt
	[376426] = true,	-- Magic-Bound Chest
	[376519] = true,	-- Vine Wrapped Chest
	[376530] = true,	-- Report: Infestation (q:66324)
	[376570] = true,	-- Crystal Pylon (q:65689)
	[376584] = true,	-- Dracthyr Supply Chest
	[376585] = true,	-- Icemaw Storage Cache
	[376587] = true,	-- Expedition Scout's Pack
	[376692] = true,	-- Crystal Key (q:66324)
	[376694] = true,	-- Crystal Lock (q:66324)
	[376817] = true,	-- Storm Shorn Stump
	[376818] = true,	-- Lightning Blasted Pine
	[376827] = true,	-- Storm Totem
	[376828] = true,	-- Wind Felled Tree
	[376983] = true,	-- Gift of the Incarnates (q:65046)
	[376984] = true,	-- The Primal Path (q:65046)
	[377161] = true,	-- Cindershard Coal
	[377223] = true,	-- Mangled Bush
	[377460] = true,	-- Lost Treasure Chest [Uldaman: Legacy of Tyr]
	[377461] = true,	-- Time-Warped Treasure [Uldaman: Legacy of Tyr]
	[377587] = true,	-- Molten Chest
	[377937] = true,	-- Suspicious Bush
	[377960] = true,	-- Fowl Feather
	[377977] = true,	-- Bone Pile
	[378046] = true,	-- Stormforged Treasure Trove [Razageth]
	[378437] = true,	-- Alexstrasza's Welcome
	[378802] = true,	-- Corrupted Dragon Egg
	[378819] = true,	-- Rock Wall
	[379148] = true,	-- Mysterious Glyph (q:70134)
	[379159] = true,	-- Shovel
	[379195] = true,	-- Anvil
	[379248] = true,	-- Draconium Deposit
	[379252] = true,	-- Draconium Deposit
	[379263] = true,	-- Rich Draconium Deposit
	[379267] = true,	-- Rich Draconium Deposit
	[380834] = true,	-- Decay Tainted Chest
	[381102] = true,	-- Serevite Deposit
	[381104] = true,	-- Rich Serevite Deposit
	[381105] = true,	-- Rich Serevite Deposit
	[381106] = true,	-- Serevite Seam
	[381154] = true,	-- Writhebark
	[381199] = true,	-- Windswept Writhebark
	[381207] = true,	-- Saxifrage
	[381209] = true,	-- Hochenblume
	[381213] = true,	-- Windswept Hochenblume
	[381214] = true,	-- Frigid Hochenblume
	[381256] = true,	-- Great Horn of Imbu
	[381259] = true,	-- Perfect Throwing Rock
	[381365] = true,	-- Dragonscale Expedition Flag
	[381367] = true,	-- Dragonscale Expedition Flag
	[381369] = true,	-- Dragonscale Expedition Flag
	[381370] = true,	-- Dragonscale Expedition Flag
	[381373] = true,	-- Dragonscale Expedition Flag
	[381375] = true,	-- Dragonscale Expedition Flag
	[381377] = true,	-- Dragonscale Expedition Flag
	[381399] = true,	-- Fragrant Plant
	[381515] = true,	-- Hardened Serevite Deposit
	[381516] = true,	-- Molten Serevite Deposit
	[381517] = true,	-- Titan-Touched Serevite Deposit
	[381519] = true,	-- Infurious Serevite Deposit
	[381673] = true,	-- Gorloc Crystals
	[381674] = true,	-- Mature White Bell [Dragon Isle Resources]
	[381957] = true,	-- Lush Bubble Poppy
	[381958] = true,	-- Lush Writhebark
	[381959] = true,	-- Lush Saxifrage
	[381960] = true,	-- Lush Hochenblume
	[381969] = true,	-- Challenger's Cache (Halls of Valor)
	[382029] = true,	-- Disturbed Dirt
	[382030] = true,	-- Nectar Filled Panthis [Dragon Isle Resources]
	[382031] = true,	-- Oily Dropcap [Dragon Isle Resources]
	[382032] = true,	-- Flowering Inferno Pod [Dragon Isle Resources]
	[382033] = true,	-- Djaradin Supply Jar [Dragon Isle Resources]
	[382068] = true,	-- Barbed Tulip
	[382069] = true,	-- Overripe Lifebinder's Gift
	[382071] = true,	-- Full Fishing Net
	[382079] = true,	-- Dragonscale Expedition Flag
	[382086] = true,	-- Dragonscale Expedition Flag
	[382092] = true,	-- Dragonscale Expedition Flag
	[382094] = true,	-- Dragonscale Expedition Flag
	[382101] = true,	-- Dragonscale Expedition Flag
	[382103] = true,	-- Dragonscale Expedition Flag
	[382105] = true,	-- Dragonscale Expedition Flag
	[382107] = true,	-- Dragonscale Expedition Flag
	[382110] = true,	-- Dragonscale Expedition Flag
	[382112] = true,	-- Dragonscale Expedition Flag
	[382116] = true,	-- Dragonscale Expedition Flag
	[382118] = true,	-- Dragonscale Expedition Flag
	[382120] = true,	-- Dragonscale Expedition Flag
	[382283] = true,	-- Oozing Claw Thistle [Dragon Isle Resources]
	[382284] = true,	-- Mature Gift of the Grove [Dragon Isle Resources]
	[382285] = true,	-- Mature Terata [Dragon Isle Resources]
	[382286] = true,	-- Singing River Bell [Dragon Isle Resources]
	[382287] = true,	-- Blooming Fangtooth [Dragon Isle Resources]
	[382288] = true,	-- Ripe Winter Berries [Dragon Isle Resources]
	[382289] = true,	-- Pulsing Blightshroom [Dragon Isle Resources]
	[382291] = true,	-- Mature Highland Milkweed [Dragon Isle Resources]
	[382292] = true,	-- Ripe Cuppressa [Dragon Isle Resources]
	[382293] = true,	-- Ripe Cuppressa [Dragon Isle Resources]
	[382294] = true,	-- Blooming Titian Orchid [Dragon Isle Resources]
	[382295] = true,	-- Blooming Magenta Titian Orchid [Dragon Isle Resources]
	[382296] = true,	-- Mature Vine Flower [Dragon Isle Resources]
	[382297] = true,	-- Ripe Gratona [Dragon Isle Resources]
	[382299] = true,	-- Sundered Flame Supply Crate [Dragon Isle Resources]
	[382300] = true,	-- Maruukai Supplies
	[382594] = true,	-- 'Good Students' Reward Chest [Vexamus]
	[383574] = true,	-- Everglow Trumpets [Dragon Isle Resources]
	[383575] = true,	-- Rebel Supply Crate
	[383682] = true,	-- Alliance Bounty
	[383683] = true,	-- Horde Bounty
	[383684] = true,	-- Ohuna Egg Basket (The Nohkud Offensive)
	[383686] = true,	-- Ohuna Nest (The Nohkud Offensive)
	[383732] = true,	-- Tuskarr Tacklebox
	[383733] = true,	-- Disturbed Dirt
	[383734] = true,	-- Disturbed Dirt
	[383735] = true,	-- Disturbed Dirt
	[383820] = true,	-- Brackenhide Supply Crate
	[384279] = true,	-- Abandoned Tuskarr Supplies
	[384315] = true,	-- Key Fragment
	[384837] = true,	-- Waking Frost
	[384839] = true,	-- Waking Earth
	[384842] = true,	-- Best-root Bush (q:72552)
	[385357] = true,	-- Ancestors' Treasure Trove [Terra and Maruuk]
	[385968] = true,	-- Honeyfreeze Honeycomb (q:73550)
	[385989] = true,	-- Honeyfreeze Honeycomb (q:73550)
	[385999] = true,	-- Stolen Booty (q:73178)
	[386054] = true,	-- Mysterious Writings
	[386082] = true,	-- Dracthyr Runestone
	[386106] = true,	-- Dragonscale Expedition Flag
	[386108] = true,	-- Dragonscale Expedition Flag
	[386165] = true,	-- Obsidian Coffer
	[386166] = true,	-- Bone Pile
	[386168] = true,	-- Farscale Cache (forbidden reach repeatable)
	[386172] = true,	-- Morqut Provisions
	[386174] = true,	-- Avian Trove
	[386179] = true,	-- Spellsworn Reserves
	[386383] = true,	-- Discarded Toy
	[386521] = true,	-- Toxin Antidote
	[386524] = true,	-- Toxin Antidote
	[387516] = true,	-- Infused Spear
	[387725] = true,	-- Glowing Crystal (q:74518)
	[387727] = true,	-- Sulfuric Crystal (q:74518)
	[387729] = true,	-- Magma Crystal (q:74518)
	[388904] = true,	-- Ancient Ebon Spear (q:74991)
	[389047] = true,	-- Prison Door
	[390073] = true,	-- Infuser Shard (q:75024)
	[390139] = true,	-- Lambent Hochenblume
	[390140] = true,	-- Lambent Saxifrage
	[390142] = true,	-- Lambent Bubble Poppy
	[390557] = true,	-- Drakeforged Arming Rack (q:75151)
	[392033] = true,	-- Drakeforged Shield (q:75151)
	[396020] = true,	-- Stolen Stash
	[398017] = true,	-- Underlight Moth Cocoon
	[398131] = true,	-- Drakeforged Sword (q:75151)
	[398134] = true,	-- Drakeforged Helm (q:75151)
	[398136] = true,	-- Drakeforged Breastplate (q:75151)
	[398137] = true,	-- Drakeforged Vambrace (q:75151)
	[398139] = true,	-- Drakeforged Gauntlets (q:75151)
	[398751] = true,	-- Lush Bubble Poppy
	[398753] = true,	-- Lush Hochenblume
	[398754] = true,	-- Lush Saxifrage
	[398755] = true,	-- Bubble Poppy
	[398756] = true,	-- Writhebark
	[398758] = true,	-- Saxifrage
	[398761] = true,	-- Titan-Touched Hochenblume
	[398818] = true,	-- Challenger's Cache (Neltharion's Lair)
	[398829] = true,	-- Infused Proclamation (q:75573)
	[401814] = true,	-- Void-Touched Chest [Sarkareth]
	[401844] = true,	-- Smelly Trash Pile
	[402602] = true,	-- Inconspicuous Crystal
	[403458] = true,	-- Dauntless Draught
	[403740] = true,	-- Cleanbrass Bolts
	[403975] = true,	-- Dream Seed Dirt Pile
	[404923] = true,	-- Lost Chest (Hallowfall)
	[405084] = true,	-- Primal Relics of the Past
	[405303] = true,	-- Dreamseed Cache
	[405320] = true,	-- Dreamseed Cache
	[405321] = true,	-- Dreamseed Cache
	[405487] = true,	-- Dreamseed Cache
	[405488] = true,	-- Dreamseed Cache
	[405593] = true,	-- Azerothian Archives!
	[405929] = true,	-- Dreamseed Cache
	[405930] = true,	-- Dreamseed Cache
	[405931] = true,	-- Dreamseed Cache
	[405932] = true,	-- Dreamseed Cache
	[406106] = true,	-- Dreamseed Cache
	[406107] = true,	-- Dreamseed Cache
	[406116] = true,	-- Dreamseed Cache
	[406117] = true,	-- Dreamseed Cache
	[406118] = true,	-- Dreamseed Cache
	[406119] = true,	-- Dreamseed Cache
	[406120] = true,	-- Dreamseed Cache
	[406121] = true,	-- Dreamseed Cache
	[406123] = true,	-- Dreamseed Cache
	[406124] = true,	-- Dreamseed Cache
	[406128] = true,	-- Dreamseed Cache
	[406129] = true,	-- Dreamseed Cache
	[406130] = true,	-- Dreamseed Cache
	[406134] = true,	-- Dreamseed Cache
	[406135] = true,	-- Dreamseed Cache
	[406138] = true,	-- Dreamseed Cache
	[406139] = true,	-- Dreamseed Cache
	[406142] = true,	-- Dreamseed Cache
	[406143] = true,	-- Dreamseed Cache
	[406147] = true,	-- Dreamseed Cache
	[406148] = true,	-- Dreamseed Cache
	[406354] = true,	-- Dreamseed Cache
	[406355] = true,	-- Dreamseed Cache
	[406356] = true,	-- Dreamseed Cache
	[406371] = true,	-- Dream Seed Dirt Pile
	[406385] = true,	-- Dreaming Growth
	[406804] = true,	-- Armory Door
	[406805] = true,	-- Cathedral Door
	[406895] = true,	-- Violet Forget-Me-Not (q:77312)
	[406954] = true,	-- Dreamseed Cache
	[406955] = true,	-- Dreamseed Cache
	[406956] = true,	-- Dreamseed Cache
	[406977] = true,	-- Dreamseed Cache
	[406998] = true,	-- Dreamseed Cache
	[407001] = true,	-- Dreamseed Cache
	[407006] = true,	-- Dreamseed Cache
	[407487] = true,	-- Challenger's Cache (Darkheart Thicket)
	[407488] = true,	-- Challenger's Cache (Black Rook Hold)
	[407678] = true,	-- Rich Serevite Deposit
	[407702] = true,	-- Writhebark
	[407703] = true,	-- Hochenblume
	[407725] = true,	-- Missing Fruit
	[408054] = true,	-- Shiversnap Blossom
	[408069] = true,	-- Hasty Tracks (q:77673)
	[408070] = true,	-- Sandsparkle Clam (q:77892)
	[408072] = true,	-- Heavy Tracks (q:77673)
	[408084] = true,	-- Shandris's Mission Journal (q:77673)
	[408134] = true,	-- Enchanted Thicket
	[408327] = true,	-- Wild Greens
	[408328] = true,	-- Rubyscale Melon
	[408329] = true,	-- Orangeroot
	[408720] = true,	-- Laden Somnut
	[408956] = true,	-- Auchenai Translocator (q:78073)
	[408957] = true,	-- Auchenai Translocator (q:78073)
	[408958] = true,	-- Auchenai Translocator (q:78073)
	[408959] = true,	-- Auchenai Translocator (q:78073)
	[408964] = true,	-- Satyr Totem (q:78078)
	[409220] = true,	-- Dreamseed Cache
	[409221] = true,	-- Dreamseed Cache
	[409223] = true,	-- Dreamseed Cache
	[409224] = true,	-- Dreamseed Cache
	[409225] = true,	-- Dreamseed Cache
	[409226] = true,	-- Dreamseed Cache
	[409227] = true,	-- Dreamseed Cache
	[409228] = true,	-- Dreamseed Cache
	[409722] = true,	-- Tilled Earth (q:77314)
	[409728] = true,	-- Tilled Earth (q:77314)
	[409730] = true,	-- Tilled Earth (q:77314)
	[409732] = true,	-- Tilled Earth (q:77314)
	[409733] = true,	-- Tilled Earth (q:77314)
	[409844] = true,	-- Dreamseed Cache
	[409847] = true,	-- Dreamseed Cache
	[409848] = true,	-- Dreamseed Cache
	[410045] = true,	-- Ageless Blossom (q:78171)
	[410046] = true,	-- Ageless Blossom (q:78171)
	[410048] = true,	-- Ageless Blossom (q:78171)
	[410185] = true,	-- Spawning Pool
	[410244] = true,	-- Burning Ashphodel (q:78045)
	[410344] = true,	-- Draught of Fyrakk
	[410353] = true,	-- Prickly Plum
	[410994] = true,	-- Map of Shadowfang Keep Security (q:78332 [A], q:78982 [H])
	[410998] = true,	-- Formula: Intoxicating Toxic Perfume (q:78332 [A], q:78982 [H])
	[410999] = true,	-- Memo from Apothecary Hummel (q:78332 [A], q:78982 [H])
	[411013] = true,	-- Confusing Tracks (q:77673)
	[411107] = true,	-- Draenite Crate (q:78071)
	[411292] = true,	-- Crown Chemical Co. Supplies (q:78332)
	[411376] = true,	-- Discarded Perfume Bottle (q:78332)
	[411524] = true,	-- Arkonite Pillar (q:78069)
	[411560] = true,	-- Lavenbloom (q:78565 & q:78986)
	[411561] = true,	-- Sugar Orchid (q:78565 & q:78986)
	[411562] = true,	-- Orange Illicium (q:78565 & q:78986)
	[411628] = true,	-- Wax-Encrusted Chest [Darkflame Cleft]
	[411656] = true,	-- Hallowfall Scythe
	[411755] = true,	-- Flickerflame Candles (q:78635, q:82519)
	[411793] = true,	-- Arkonite Pillar (q:78069)
	[411794] = true,	-- Arkonite Pillar (q:78069)
	[411795] = true,	-- Arkonite Pillar (q:78069)
	[411878] = true,	-- Intriguing Scrap (q:79205)
	[411930] = true,	-- Blackpowder Barrel
	[412931] = true,	-- On the Nature of the Dream
	[412967] = true,	-- Helm of Memories
	[413046] = true,	-- Bismuth
	[413126] = true,	-- Box of Artisanal Goods (q:78369 [A], q:78984 [H])
	[413246] = true,	-- Elemental Silt Mound
	[413563] = true,	-- Heavy Trunk (archival assault)
	[413590] = true,	-- Bountiful Coffer
	[413874] = true,	-- Rich Bismuth
	[413875] = true,	-- Rich Aqirite
	[414080] = true,	-- Molten Treatise Vol. 2
	[414082] = true,	-- Molten Treatise Vol. 4
	[414315] = true,	-- Mycobloom
	[414318] = true,	-- Blessing Blossom
	[414322] = true,	-- Lush Orbinid
	[414335] = true,	-- Irradiated Mycobloom
	[414699] = true,	-- Darkroot Persimmon
	[414701] = true,	-- Cold Coffee
	[414869] = true,	-- Weapons Crate
	[414927] = true,	-- Rittsyn's Soulstone (q:78531)
	[414957] = true,	-- Hastily-Prepared Antidote
	[415296] = true,	-- Repair Kit
	[415727] = true,	-- Draenite Crate (q:78071)
	[415728] = true,	-- Draenite Crate (q:78071)
	[415766] = true,	-- Draenite Fragments (q:78071)
	[416265] = true,	-- Pilfered Trunk
	[416392] = true,	-- Weapons Crate
	[416400] = true,	-- Weapons Crate
	[416411] = true,	-- Weapons Crate
	[416418] = true,	-- Harvest Seed Supply
	[416448] = true,	-- Lush Lavenbloom (q:78565 & q:78986)
	[416449] = true,	-- Lush Sugar Orchid (q:78565 & q:78986)
	[416450] = true,	-- Lush Orange Illicium (q:78565 & q:78986)
	[416950] = true,	-- Ore Fragment (q:78463)
	[417136] = true,	-- Intriguing Scrap (q:79205)
	[417137] = true,	-- Intriguing Scrap (q:79205)
	[417138] = true,	-- Intriguing Scrap (q:79205)
	[417280] = true,	-- Tomothy's Lamp (q:79109)
	[417311] = true,	-- Climbing Rope (q:82699)
	[419657] = true,	-- Abandoned Tools
	[419696] = true,	-- Waxy Lump
	[420040] = true,	-- Artificing Tools (q:78069)
	[420090] = true,	-- Massive Remnant
	[421070] = true,	-- Remnent Satchel
	[421903] = true,	-- Earthen Console (q:78761)
	[422154] = true,	-- Brann's Cozy Campfire
	[422537] = true,	-- Rope Ladder (q:78630)
	[423714] = true,	-- Duskstem Stalk
	[425875] = true,	-- Nerubian Explosive Cache (q:78555)
	[426994] = true,	-- Whispering Explosives (delve objective)
	[428434] = true,	-- Treasure Chest [The Spiral Weave]
	[428699] = true,	-- Sizzling Barrel (q:79205)
	[432948] = true,	-- Archival Repository (q:82771)
	[433369] = true,	-- War Supply Chest
	[433370] = true,	-- War Supply Chest
	[433563] = true,	-- Key Scroll
	[434001] = true,	-- Pilfered Supplies (q:80513)
	[434861] = true,	-- Ever-Blossoming Fungi
	[437195] = true,	-- Titan Artifact @ 79.3, 29, 2248 (q:81465)
	[437758] = true,	-- Alliance Weapon Rack (q:82153)
	[437761] = true,	-- Supplies (q:82153)
	[438038] = true,	-- Venomancy Flask (q:81505)
	[439314] = true,	-- Camp Supplies
	[439342] = true,	-- Arathi Crate (q:81620)
	[441181] = true,	-- Research Cache (q:81908)
	[441225] = true,	-- Deepwalker Crate (q:81908)
	[441966] = true,	-- Moldy Chest
	[443309] = true,	-- Storage Rack (q:80564)
	[443311] = true,	-- Functional Extractor (q:80564)
	[443754] = true,	-- Earthen Coffer
	[444105] = true,	-- Escape Rope (q:81691)
	[444798] = true,	-- Arathi Treasure Hoard
	[444799] = true,	-- Potent Concentrated Shadow
	[444800] = true,	-- Sureki Strongbox
	[444801] = true,	-- Brimming Arathi Treasure Hoard
	[444802] = true,	-- Kobyss Ritual Cache
	[444804] = true,	-- Concentrated Shadow
	[444866] = true,	-- Overflowing Kobyss Ritual Cache
	[445609] = true,	-- Portal to the Surface
	[446146] = true,	-- Recovered Nightfall Relics [Rasha'nan]
	[446347] = true,	-- Loose Crystal Shard
	[446351] = true,	-- Loose Crystal Shard
	[446357] = true,	-- Chest of Dynamite (q:82615)
	[446366] = true,	-- The Great Vault
	[446495] = true,	-- Pile of Refuse
	[446496] = true,	-- Enormous Pile of Refuse
	[449528] = true,	-- Opal-Mining Tools
	[451579] = true,	-- Used Fuel Drum (Ringing Deeps)
	[451830] = true,	-- Heavy Trunk
	[451831] = true,	-- Pilfered Trunk
	[452690] = true,	-- Alhainr's Skull (q:83162)
	[452696] = true,	-- Machine Speaker's Reliquary
	[452697] = true,	-- Etched Machine Speaker's Reliquary
	[452706] = true,	-- Deep-Lost Satchel
	[452710] = true,	-- Brimming Deep-Lost Satchel
	[452893] = true,	-- Kaja'mite Stockpile
	[452923] = true,	-- Chillburst Canister (q:83148)
	[452948] = true,	-- Hallowfall Farm Supplies
	[452972] = true,	-- Fallow Corn
	[453968] = true,	-- Torch (q:82583)
	[454010] = true,	-- Luredrop
	[454188] = true,	-- Spoils of K'aresh [Nexus-Princess Ky'veza]
	[454311] = true,	-- Redberry
	[454312] = true,	-- Redberry
	[454415] = true,	-- Transpositional Signal Recombobulatron (q:83495)
	[455204] = true,	-- Salvage Crate (q:83715)
	[455759] = true,	-- Hulking Raptorial Claw
	[456100] = true,	-- Blacksteel Cannonballs (q:83753)
	[456208] = true,	-- The Catalyst
	[456665] = true,	-- Ore Sample
	[456781] = true,	-- Darkfuse Safe
	[457143] = true,	-- Kaja'Cola Can
	[457144] = true,	-- Abandoned Pickaxe
	[457145] = true,	-- Abandoned Sledgehammer
	[457154] = true,	-- Kaja'Cola Can
	[457181] = true,	-- Interesting Notes @ 39, 51.3, 2369 / 67.3, 61.1, 2369 (q:83932)
	[457287] = true,	-- Essence of Death (q:83641)
	[457291] = true,	-- Skull (q:83641)
	[457292] = true,	-- Essence of Death (q:83641)
	[461478] = true,	-- For Rent Sign
	[461482] = true,	-- Hidden Trove
	[461540] = true,	-- Leftover Costume
	[462533] = true,	-- Spare Excavation Rocket
	[464146] = true,	-- Blue Floristar (q:84465)
	[464729] = true,	-- Bountiful Heavy Trunk
	[464761] = true,	-- Bountiful Heavy Trunk
	[465064] = true,	-- Old Scroll
	[465067] = true,	-- Faded Pages
	[465208] = true,	-- Crystal Chunk (q:84430)
	[466115] = true,	-- Arcane Device
	[466576] = true,	-- Super Carrots (q:84454)
	[466704] = true,	-- Crate of Produce (q:84454)
	[466810] = true,	-- Void Cleft (q:84834)
	[467435] = true,	-- Zaranit Bud (q:84883)
	[467447] = true,	-- G.E.T.A. Needs You! (q: 84885)
	[469475] = true,	-- Stolen Barrier Projector (q:84959)
	[469857] = true,	-- Overflowing Dumpster
	[469858] = true,	-- Shiny Trash Can
	[469860] = true,	-- Blue Floristars (q:84465)
	[469867] = true,	-- Blue Floristars (q:84465)
	[469901] = true,	-- Void Glass Node (q:84972)
	[473920] = true,	-- Void-infused Shard (q:84974)
	[473943] = true,	-- Salvageable Scrap (q:85051)
	[474030] = true,	-- Salvageable Scrap (q:85051)
	[474033] = true,	-- Salvageable Scrap (q:85051)
	[474043] = true,	-- Gorgoa Reed (q:84944)
	[474084] = true,	-- Salvageable Scrap (q:85051)
	[474086] = true,	-- Salvageable Scrap (q:85051)
	[474147] = true,	-- Portal to K'aresh (q:85082)
	[474242] = true,	-- Portal to Stormsong Valley
	[474355] = true,	-- Springy Rolls (q:84467)
	[474359] = true,	-- Sauced Crab (q:84467)
	[474813] = true,	-- Camp Ledger (q:85151)
	[474815] = true,	-- Weapon Rack (q:85151)
	[474817] = true,	-- Storage Battery (q:85151)
	[474822] = true,	-- Runed Storm Cache (Treasure)
	[475190] = true,	-- Supply Crate (q:84704)
	[475252] = true,	-- Survey Device (q:84252)
	[475290] = true,	-- Survey Device (q:84252)
	[475292] = true,	-- Survey Device (q:84252)
	[475314] = true,	-- Pricklebloom (q:85256, 87291, 89221)
	[475317] = true,	-- K'aresh Bellflower (q:85256, 87291, 89221)
	[475321] = true,	-- Crystalbloom (q:85256, 87291, 89221)
	[475324] = true,	-- Firebud (q:85256, 87291, 89221)
	[475990] = true,	-- Junk Pile
	[477249] = true,	-- Stolen Supplies (q:84761)
	[478435] = true,	-- Waiting Garbage Can (q:85514)
	[478436] = true,	-- Waiting Garbage Can (q:85514)
	[478437] = true,	-- Waiting Garbage Can (q:85514)
	[478438] = true,	-- Waiting Garbage Can (q:85514)
	[478443] = true,	-- Mislaid Curiosity (delve object)
	[478679] = true,	-- Salvage Part
	[478744] = true,	-- Mislaid Curiosity (delve object)
	[479594] = true,	-- Depleted Hotrod Battery
	[483713] = true,	-- Watering Jug  (wq:85460)
	[487825] = true,	-- Ruffled Pages (q:85589)
	[494499] = true,	-- Seafarer's Cache
	[494648] = true,	-- Chest of the Seven [The Seven]
	[495091] = true,	-- Improvised Explosive
	[495148] = true,	-- Glyph of Jab
	[495583] = true,	-- Missing Shipment (wq:85812)
	[495603] = true,	-- Loose Sand (wq:85822)
	[495605] = true,	-- Sealed Coffer (wq:85822)
	[499054] = true,	-- Alleria's Void Portal (q:85151)
	[499099] = true,	-- Entropic Egg (wq:84962)
	[499258] = true,	-- Ancestral K'areshi Relic (q:85184)
	[499259] = true,	-- Ancestral K'areshi Relic (q:85184)
	[499260] = true,	-- Ancestral K'areshi Relic (q:85184)
	[499261] = true,	-- Ancestral K'areshi Relic (q:85184)
	[499620] = true,	-- Runed Storm Cache @ 68.4, 73.8, 2369 (q:84726)
	[499863] = true,	-- Runed Storm Cache @ 39.4, 20.1, 2369 (q:84726)
	[499928] = true,	-- Darkfuse Research Notes
	[499949] = true,	-- Stolen Research Crate (q:85730)
	[500095] = true,	-- Powdered De-Pollutant
	[500096] = true,	-- Unseemly Growth
	[500098] = true,	-- Black Empire Cache
	[500203] = true,	-- Resold Goods
	[500407] = true,	-- Runed Storm Cache (Treasure)
	[500581] = true,	-- Container of Highly Profitable Sludge
	[500582] = true,	-- Crate of Somewhat Profitable Sludge
	[500583] = true,	-- Box of Lightly Profitable Sludge
	[500591] = true,	-- Firebud (q:86196)
	[500640] = true,	-- Metal Scrap (q:86274)
	[500682] = true,	-- Seafarer's Cache
	[500683] = true,	-- Seafarer's Cache
	[500684] = true,	-- Seafarer's Cache
	[500685] = true,	-- Seafarer's Cache
	[500686] = true,	-- Seafarer's Cache
	[500705] = true,	-- Portal to Mmarl (q:86186)
	[500714] = true,	-- S.C.R.A.P. Heap
	[500715] = true,	-- S.C.R.A.P. Heap
	[500716] = true,	-- S.C.R.A.P. Heap
	[500717] = true,	-- S.C.R.A.P. Heap
	[500718] = true,	-- S.C.R.A.P. Heap
	[500719] = true,	-- S.C.R.A.P. Heap
	[500720] = true,	-- S.C.R.A.P. Heap
	[500744] = true,	-- Rak-ush Mushroom (q:86188)
	[500844] = true,	-- Portal to K'aresh (q:86191)
	[502532] = true,	-- Charged Battery
	[503044] = true,	-- Ultra-Pasteurized Flesh Substitute
	[503050] = true,	-- Complainer Container 9000
	[503056] = true,	-- Customer Retrival Harpoons
	[503220] = true,	-- Weapon Rack (wq:86395)
	[503329] = true,	-- Corroded Plaque
	[503440] = true,	-- Discarded Goods
	[503450] = true,	-- Chunk of Charged Glass
	[503465] = true,	-- Barrels of Tar
	[503868] = true,	-- Nemesis Strongbox
	[503869] = true,	-- Nemesis Strongbox
	[503870] = true,	-- Nemesis Strongbox
	[503871] = true,	-- Nemesis Strongbox
	[504093] = true,	-- Web Bomb
	[504179] = true,	-- Stolen Goods
	[504181] = true,	-- Fallen Log (q:86356)
	[504195] = true,	-- Web Bomb
	[504225] = true,	-- Portal to K'aresh (q:86359)
	[504311] = true,	-- Lifeblood Crystal
	[505191] = true,	-- Portal to Maldraxxus (q:86587)
	[505258] = true,	-- Pestilential Necroray (q:86589)
	[506498] = true,	-- Gilded Stash
	[506525] = true,	-- Plundered Artifacts
	[506640] = true,	-- Faded Journal Page @ 39.3, 54.2, 2369 (q:85571)
	[506696] = true,	-- Buried Treasure
	[507026] = true,	-- Portal to K'aresh (q:86593)
	[507470] = true,	-- Tool Rack (wq:86800)
	[507768] = true,	-- Jettisoned Pile of Goblin-Bucks
	[507867] = true,	-- Soggy Journal Page @ 51.4, 75.8, 2369 (q:85571)
	[507868] = true,	-- Stained Journal Page @ 55.8, 14.7, 2369 (q:85571)
	[507869] = true,	-- Torn Journal Page @ 46.1, 47.1, 2369 (q:85571)
	[507870] = true,	-- Weathered Journal Page @ 71, 59.2, 2369 (q:85571)
	[507947] = true,	-- Sun-Blessed Ballista (q:86780)
	[508366] = true,	-- Pile of Unsorted Trash (q:85888)
	[508727] = true,	-- Partially-Drained Battery
	[509426] = true,	-- Bloodeye Cage (wq:86959)
	[509461] = true,	-- Sealed Chest (q:84762)
	[509463] = true,	-- Stolen Coffer (q:84762)
	[509464] = true,	-- Sealed Chest (q:84762)
	[510772] = true,	-- Weighty Variable Rod (q:87010)
	[516163] = true,	-- Half-Empty Bag
	[516293] = true,	-- Bloodweed Shrub (q:87256)
	[516296] = true,	-- Sureki Cage (Nightfall)
	[516302] = true,	-- Pricklebloom
	[516304] = true,	-- Lustrous Conker (q:87291, 89221)
	[516357] = true,	-- Arcane Translocator @ 39.0, 19.4, 2395 (Ground)
	[516358] = true,	-- Arcane Translocator @ 38.1, 18.1, 2395 (Tower)
	[516363] = true,	-- Sedated Spellbook (q:86997)
	[516444] = true,	-- Ethereal Pocket-Storage
	[516462] = true,	-- Odd Flower (q:87400)
	[516465] = true,	-- Weighty Variable Rod (q:87010)
	[516571] = true,	-- Broker Exchequer
	[516626] = true,	-- Phase-Lost Pocket-Storage
	[516649] = true,	-- Research Log (q:87400)
	[516700] = true,	-- Oasis Animal Leavings (q:87337)
	[516757] = true,	-- Voidbane Stash
	[516836] = true,	-- Voidbane Gem
	[516932] = true,	-- Tranquility Bloom
	[516935] = true,	-- Azeroot
	[516966] = true,	-- Lightfused Sanguithorn
	[516967] = true,	-- Lightforged Tranquility Bloom
	[516968] = true,	-- Wild Tranquility Bloom
	[516969] = true,	-- Wild Sanguithorn
	[516979] = true,	-- Voidbound Tranquility Bloom
	[516994] = true,	-- Tazavesh Trash (q:87376)
	[516995] = true,	-- Tazavesh Trash (q:87376)
	[517000] = true,	-- Tazavesh Trash (q:87376)
	[517225] = true,	-- Timewarped Starlight Rose
	[517227] = true,	-- Legion Cage (wq:42274)
	[517389] = true,	-- Zo'kita Fruit (q:87420)
	[517405] = true,	-- Tazavesh Trash (q:87426)
	[517407] = true,	-- Tazavesh Trash (q:87426)
	[517410] = true,	-- Tazavesh Trash (q:87426)
	[517672] = true,	-- Emergency Exit (qs: 75874, 83121, 83123, 84121)
	[518640] = true,	-- Lightspire Spear
	[519447] = true,	-- Sun-Blessed Ballista (q:86780)
	[519448] = true,	-- Sun-Blessed Ballista (q:86780)
	[519856] = true,	-- Stolen Veilshard (q:87548)
	[520354] = true,	-- Submerged Cargo (q:87395)
	[522157] = true,	-- Bomb Pile (Nightfall)
	[523281] = true,	-- Refulgent Copper
	[523282] = true,	-- Rich Refulgent Copper
	[523283] = true,	-- Refulgent Copper Seam
	[523284] = true,	-- Lightfused Refulgent Copper
	[523285] = true,	-- Primal Refulgent Copper
	[523286] = true,	-- Wild Refulgent Copper
	[523287] = true,	-- Voidbound Refulgent Copper
	[523288] = true,	-- Umbral Tin
	[523289] = true,	-- Rich Umbral Tin
	[523290] = true,	-- Umbral Tin Seam
	[523291] = true,	-- Primal Umbral Tin
	[523293] = true,	-- Voidbound Umbral Tin
	[523294] = true,	-- Lightfused Umbral Tin
	[523295] = true,	-- Brilliant Silver
	[523297] = true,	-- Rich Brilliant Silver
	[523298] = true,	-- Brilliant Silver Seam
	[523299] = true,	-- Primal Brilliant Silver
	[523300] = true,	-- Wild Brilliant Silver
	[523378] = true,	-- Portal to Nagrand
	[523409] = true,	-- Shiny Trash Can
	[523414] = true,	-- Snake Nest (q:88658)
	[523415] = true,	-- Fragrant Dreaming Glory (q:88658)
	[523491] = true,	-- Desolate Deposit
	[523494] = true,	-- Marsh Moss (q:88657)
	[523499] = true,	-- Marsh Moss (q:88657)
	[523512] = true,	-- Rich Desolate Deposit
	[523516] = true,	-- Portal to the Atrium
	[523535] = true,	-- Torch (Nightfall)
	[523589] = true,	-- Slain Beast (q:86516)
	[523601] = true,	-- Terminas' Vault
	[523615] = true,	-- Fragrant Dreaming Glory (q:88658)
	[523689] = true,	-- Mossy Snake Bed (q:88666)
	[523752] = true,	-- Medical Supplies
	[523828] = true,	-- Extra Cushiony Moss (q:88669, 88981)
	[523829] = true,	-- Cozy Heat Lamp (q:88669, 88981)
	[524223] = true,	-- K'arroc Egg (q:88671)
	[524348] = true,	-- Snake Egg (q:88672)
	[524562] = true,	-- Ethereal Turret (q:88769)
	[525100] = true,	-- Fragrant Dreaming Glory q(88669, 88981)
	[525110] = true,	-- Stove
	[525189] = true,	-- Portal to the Oasis
	[525823] = true,	-- Sureki Shadecaster
	[526951] = true,	-- Challenger's Cache (Operation: Floodgate)
	[526959] = true,	-- Challenger's Cache (Priory of the Sacred Flame)
	[526962] = true,	-- Challenger's Cache (The Dawnbreaker)
	[526963] = true,	-- Challenger's Cache (Ara'kara, City of Echoes)
	[526972] = true,	-- Challenger's Cache (Tazavesh, the Veiled Market - Streets)
	[526977] = true,	-- Challenger's Cache (Tazavesh, the Veiled Market - Gambit)
	[526979] = true,	-- Challenger's Cache (Halls of Atonement)
	[526980] = true,	-- Challenger's Cache (Eco-Dome Al'dani)
	[527488] = true,	-- Phantom Bloom
	[527489] = true,	-- Lush Phantom Bloom
	[527827] = true,	-- Trampled Bush (q:86740)
	[527829] = true,	-- Hasty Nest (q:86740)
	[527831] = true,	-- Territorial Dispute (q:86740)
	[527903] = true,	-- Spectral Battle Chest
	[528004] = true,	-- Weeping Caps (q:89503)
	[528074] = true,	-- Missing Voidband (q:89505)
	[528080] = true,	-- Missing Token Box (q:89505)
	[528082] = true,	-- Missing Luggage (q:89505)
	[528084] = true,	-- Missing Scrolls (q:89505)
	[528283] = true,	-- Vesto's Stolen Goods (q:89505)
	[528303] = true,	-- Arcane Recorder (q:87394)
	[528308] = true,	-- Arcane Recorder (q:87394)
	[528309] = true,	-- Arcane Recorder (q:87394)
	[528358] = true,	-- Uncharged Crystal
	[529289] = true,	-- Spore Sample (q:88711)
	[531388] = true,	-- Weapon Rack
	[531477] = true,	-- Coalesced Light
	[531478] = true,	-- Misplaced Tome
	[531479] = true,	-- Ranger's Cache
	[531480] = true,	-- Dead Drop
	[531495] = true,	-- Slain Beast (q:86516)
	[531507] = true,	-- Depleted Wardbreaker (q:89205)
	[531891] = true,	-- Vanguard Scout (q:88701)
	[531961] = true,	-- Untethered Xy'bucha
	[532495] = true,	-- Healing Salve
	[532620] = true,	-- Technical Schematic (q:88698)
	[532626] = true,	-- Technical Schematic (q:88698)
	[536065] = true,	-- Nuts and Bolts
	[536207] = true,	-- Kafa'kota Berries
	[536867] = true,	-- Swoopwing Eggs (q:90773)
	[536899] = true,	-- Dropped Tome (q:86739)
	[536903] = true,	-- Dropped Tome (q:86740)
	[537177] = true,	-- Strange Lightbloom Plant (q:86740)
	[537178] = true,	-- Strange Lightbloom Plant (q:86740)
	[537179] = true,	-- Strange Lightbloom Plant (q:86740)
	[537690] = true,	-- Prosperity Pebble (q:90770)
	[540500] = true,	-- Brewfest Resources
	[540505] = true,	-- Patient Treasure
	[543115] = true,	-- Funny Candle
	[543116] = true,	-- Funny Candle
	[543723] = true,	-- Dornic Fir Lumber
	[544167] = true,	-- Grappling Hook Rope (q:87398)
	[544781] = true,	-- Dornic Fir Lumber
	[546728] = true,	-- Legacy Stone of True Calling (q:90960)
	[546729] = true,	-- Treasure Chest (Crown of the Cosmos)
	[546737] = true,	-- Dornic Fir Lumber
	[546738] = true,	-- Dornic Fir Lumber
	[546928] = true,	-- Dornic Fir Lumber
	[546955] = true,	-- Dragonpine Lumber
	[547258] = true,	-- Dragonpine Lumber
	[547286] = true,	-- Snow Patch
	[547288] = true,	-- Snow Mound
	[547473] = true,	-- Orb of Translocation @ 43.1, 13.9, 2395 (Ground)
	[547474] = true,	-- Orb of Translocation @ 43.1, 13.9, 2395 (Tower)
	[547487] = true,	-- Dragonpine Lumber
	[547520] = true,	-- Runestone
	[547532] = true,	-- Ky'veza's Etheric Cache
	[547740] = true,	-- Dragonpine Lumber
	[547829] = true,	-- Golden Sunleaf (q:89386)
	[548615] = true,	-- Amethryl Flower (q:90889)
	[549325] = true,	-- Dragonpine Lumber
	[549326] = true,	-- Phase-Lost Exchequer
	[549348] = true,	-- Stove
	[549986] = true,	-- Energy Barrel
	[549999] = true,	-- Energy Urn
	[550001] = true,	-- Energy Pyramid
	[551833] = true,	-- Dragonpine Lumber
	[553616] = true,	-- Arden Lumber
	[553646] = true,	-- Arden Lumber
	[553804] = true,	-- Arden Lumber
	[553947] = true,	-- Weapon Rack (Arcantina)
	[554498] = true,	-- Dropped Shield (q:90549)
	[554501] = true,	-- Dropped Shield (q:90549)
	[554505] = true,	-- Dropped Weapon (q:90549)
	[554508] = true,	-- Dropped Weapon (q:90549)
	[554509] = true,	-- Dropped Weapon (q:90549)
	[554661] = true,	-- Arden Lumber
	[554679] = true,	-- Legacy Stone of True Self (q:90960)
	[554772] = true,	-- Void-Tainted Remains
	[554848] = true,	-- Legacy Stone of the Goddess Guidance (q:90960)
	[554966] = true,	-- Legacy Stone (q:90960)
	[555181] = true,	-- Etched Scroll
	[555364] = true,	-- Dragonpine Lumber
	[555381] = true,	-- Sinara Vine (q:91328)
	[555383] = true,	-- Belanise Cluster (q:91328)
	[555431] = true,	-- Scroll of Replenishment
	[555462] = true,	-- Forgotten Amani Cache
	[555545] = true,	-- Darkpine Lumber
	[555609] = true,	-- Cartel Ba Dead Drop
	[555631] = true,	-- Remnant of Anguish
	[555773] = true,	-- Umbric's Harmonial (q:90876)
	[555781] = true,	-- Umbric's Old Lab Bench (q:90876)
	[555786] = true,	-- Deed to the Umbral Atrium (q:90876)
	[555879] = true,	-- Orb of Translocation
	[555910] = true,	-- Flame of the Covenant (q:90871)
	[555912] = true,	-- Flame of the Sunreavers (q:90871)
	[556076] = true,	-- Darkpine Lumber
	[556387] = true,	-- Darkpine Lumber
	[556425] = true,	-- Darkpine Lumber
	[556449] = true,	-- The Silversun Compact (q:90871)
	[556498] = true,	-- Echo of a Wounded Retreat (q:91544)
	[556704] = true,	-- Darkpine Lumber
	[557572] = true,	-- Nutrient-Rich Dirt (q:91586)
	[557988] = true,	-- Darkpine Lumber
	[558184] = true,	-- Decaying Fighter
	[558338] = true,	-- Darkpine Lumber
	[558361] = true,	-- Fel-Touched Lumber
	[558389] = true,	-- Fel-Touched Lumber
	[558394] = true,	-- The Echoless Flame
	[559409] = true,	-- Fel-Touched Lumber
	[559436] = true,	-- Void Portal
	[560358] = true,	-- Fel-Touched Lumber
	[560822] = true,	-- Fel-Touched Lumber
	[560826] = true,	-- Fel-Touched Lumber
	[562086] = true,	-- Resonance Stone (q:91492)
	[562159] = true,	-- Fel-Touched Lumber
	[562348] = true,	-- Spoils of the Nexus-King
	[562439] = true,	-- Fel-Touched Lumber
	[562440] = true,	-- Bamboo Lumber
	[563491] = true,	-- Moldy Chunks
	[563492] = true,	-- Containment Ward (q:91506)
	[564925] = true,	-- Surplus Elementium (wq:91778)
	[565735] = true,	-- Dying Root (q:91508)
	[565883] = true,	-- Root of the World
	[566083] = true,	-- Stormarion Supplies
	[566093] = true,	-- Locked Strongbox (q:91826)
	[566768] = true,	-- Cache of the Deathless
	[567396] = true,	-- Echo of Burning Revenge (q:91544)
	[567397] = true,	-- Echo of Stolen Magic (q:91544)
	[567398] = true,	-- Echo of the Invading Rift (q:91544)
	[567726] = true,	-- Bamboo Lumber
	[567732] = true,	-- Kaja'6-Pack
	[567738] = true,	-- Echo of a Last Stand (q:91544)
	[567840] = true,	-- Bamboo Lumber
	[567867] = true,	-- Bamboo Lumber
	[567976] = true,	-- Eagle Feather (q:89231)
	[568132] = true,	-- Bamboo Lumber
	[568137] = true,	-- Bamboo Lumber
	[568199] = true,	-- Bamboo Lumber
	[568254] = true,	-- Scattered Supplies (q:91384)
	[568256] = true,	-- Iridescent Mana Silk (q:91996)
	[568241] = true,	-- Bright Feather (q:91983)
	[568305] = true,	-- Bamboo Lumber
	[568333] = true,	-- Fragrant Bloodthistle
	[568405] = true,	-- Bamboo Lumber
	[568428] = true,	-- Sky's Hope (q:91509)
	[568477] = true,	-- Ghostland Pepper (q:91989)
	[568528] = true,	-- Coldwind Lumber
	[569209] = true,	-- Candy Cane Dispenser
	[569408] = true,	-- Coldwind Lumber
	[569722] = true,	-- Coldwind Lumber
	[569785] = true,	-- Coldwind Lumber
	[570233] = true,	-- Coldwind Lumber
	[570347] = true,	-- Coldwind Lumber
	[570896] = true,	-- Coldwind Lumber
	[570942] = true,	-- Coldwind Lumber
	[571034] = true,	-- Coldwind Lumber
	[571070] = true,	-- Olemba Lumber
	[571071] = true,	-- Olemba Lumber
	[571213] = true,	-- Olemba Lumber
	[571345] = true,	-- Olemba Lumber
	[571604] = true,	-- Weapon Rack (Arcantina)
	[572030] = true,	-- Ebon Banner (q:92321)
	[572034] = true,	-- Pylon Fragment (q:92324)
	[572094] = true,	-- Olemba Lumber
	[572129] = true,	-- Olemba Lumber
	[572133] = true,	-- Supply Crate
	[572254] = true,	-- Ironwood Lumber
	[572465] = true,	-- Evergreen Vine [Arcantina, post quest object]
	[572474] = true,	-- Arcane Mana Crystal (q:92397)
	[572475] = true,	-- Weapons Rack (q:92397)
	[572477] = true,	-- Weapons Rack (q:92397)
	[572561] = true,	-- Crystal (q:92402)
	[572766] = true,	-- Trash Heap (Delves)
	[572785] = true,	-- Olemba Lumber
	[572869] = true,	-- Olemba Lumber
	[572995] = true,	-- Olemba Lumber
	[573057] = true,	-- Ironwood Lumber
	[573368] = true,	-- Ironwood Lumber
	[573459] = true,	-- Ironwood Lumber
	[573522] = true,	-- Suspicious Keyring
	[573547] = true,	-- Ashwood Lumber
	[573695] = true,	-- Ironwood Lumber
	[573838] = true,	-- Ley Line Coil (q:88930)
	[573841] = true,	-- Fungalcap Crock [Harandar]
	[573991] = true,	-- Budding Barrel [Harandar]
	[574126] = true,	-- Leaf-wrapped Package [Harandar]
	[574407] = true,	-- Challenger's Cache [Magister's Terrace]
	[574408] = true,	-- Challenger's Cache [Windrunner Spire]
	[574409] = true,	-- Challenger's Cache [Nexus Point Xenas]
	[574410] = true,	-- Challenger's Cache [Maisara Caverns]
	[574411] = true,	-- Challenger's Cache [Pit of Saron]
	[574412] = true,	-- Challenger's Cache [Skyreach]
	[574413] = true,	-- Challenger's Cache [Seat of the Triumvirate]
	[574414] = true,	-- Challenger's Cache [Algeth'ar Academy]
	[574416] = true,	-- Ironwood Lumber
	[574460] = true,	-- Replica Twin Blades of Azzinoth
	[574596] = true,	-- Ironwood Lumber
	[574599] = true,	-- Ironwood Lumber
	[574611] = true,	-- Ashwood Lumber
	[574619] = true,	-- Rich Loamy Soil (wq:92086)
	[574731] = true,	-- Ironwood Lumber
	[574830] = true,	-- Heartwisp Shrub (wq:91805)
	[574913] = true,	-- Ironwood Lumber
	[574925] = true,	-- Mislaid Curiosity
	[574938] = true,	-- Ironwood Lumber
	[574966] = true,	-- Ironwood Lumber
	[575031] = true,	-- Ironwood Lumber
	[575032] = true,	-- Ironwood Lumber
	[576113] = true,	-- Ironwood Lumber
	[576199] = true,	-- Ironwood Lumber
	[576212] = true,	-- Bee Hive (q:92537)
	[576282] = true,	-- Ironwood Lumber
	[576400] = true,	-- Ironwood Lumber
	[576402] = true,	-- Ironwood Lumber
	[576448] = true,	-- Ironwood Lumber
	[576622] = true,	-- Ironwood Lumber
	[576692] = true,	-- Ironwood Lumber
	[576717] = true,	-- Ironwood Lumber
	[577702] = true,	-- Barricade (q:92397)
	[577703] = true,	-- Ironwood Lumber
	[577787] = true,	-- Ironwood Lumber
	[577792] = true,	-- Ironwood Lumber
	[577999] = true,	-- Ironwood Lumber
	[578023] = true,	-- Ironwood Lumber
	[578160] = true,	-- Ashwood Lumber
	[578273] = true,	-- Delivery Crate (q:92396)
	[578925] = true,	-- Ironwood Lumber
	[578955] = true,	-- Flickering Spoils
	[578956] = true,	-- Shadowed Flickering Spoils
	[579193] = true,	-- Rusty Axe (q:92319)
	[580106] = true,	-- Void Zeal
	[581830] = true,	-- Ironwood Lumber
	[581876] = true,	-- Ironwood Lumber
	[581922] = true,	-- Hidden Trove
	[582143] = true,	-- Ironwood Lumber
	[582149] = true,	-- Ironwood Lumber
	[582157] = true,	-- Spiritpaw Satchel
	[582179] = true,	-- Twilight Ordnance
	[583971] = true,	-- Stonewash Supplies
	[584268] = true,	-- Dropped Tome (q:86739)
	[584445] = true,	-- Ironwood Lumber
	[584475] = true,	-- Ironwood Lumber
	[584503] = true,	-- Sanctified Spoils
	[584504] = true,	-- Sanctified Spoils
	[584507] = true,	-- Gilded Stash
	[584508] = true,	-- Nemesis Strongbox (Epic)
	[584509] = true,	-- Nemesis Strongbox (Rare)
	[584511] = true,	-- Nemesis Strongbox (Uncommon)
	[584512] = true,	-- Nemesis Strongbox (Poor)
	[584514] = true,	-- Bountiful Coffer
	[584515] = true,	-- Bountiful Heavy Trunk
	[584517] = true,	-- Heavy Trunk
	[584518] = true,	-- Bountiful Heavy Trunk
	[584519] = true,	-- Heavy Trunk
	[584540] = true,	-- Chest of Proven Valor [Den of Nalorakk]
	[584615] = true,	-- Ironwood Lumber
	[584694] = true,	-- Ironwood Lumber
	[584750] = true,	-- Lost Page from Nostro's Compendium (q:92324)
	[584752] = true,	-- Mislaid Curiosity
	[584772] = true,	-- Portal to the Isle of Thunder (q:92322)
	[586651] = true,	-- Ashwood Lumber
	[587195] = true,	-- Mysterious Domanaar Vessel
	[587238] = true,	-- Stashed Singularity Supplies
	[587281] = true,	-- Sun-Blessed Ballista
	[587443] = true,	-- Ripe Grapes
	[587913] = true,	-- Shabby Stockpile
	[588950] = true,	-- Tusk Taker's Taken Tusk Trophy (q:93095)
	[602746] = true,	-- Lady Selen'vjar Ritual Chest [Daggerspine Landing, Ritual Site]
	[605174] = true,	-- Haunted Weapon Rack
	[605196] = true,	-- Mature Blood Petal (q:91560)
	[609857] = true,	-- The Classic
	[609858] = true,	-- Budget Friendly (q:93453)
	[609867] = true,	-- Delver's Delight
	[610259] = true,	-- Ripe Grapes (q:92417)
	[611269] = true,	-- Feathered Trinket (q:93339)
	[612079] = true,	-- Foul Carcass (q:93397)
	[612081] = true,	-- Foul Carcass (q:93397)
	[612102] = true,	-- Transplanted Tranquility Bloom
	[612154] = true,	-- Bee Hive (q:93401)
	[612274] = true,	-- Portal to K'aresh (q:85002)
	[612282] = true,	-- Stolen Meat (wq:91806)
	[612370] = true,	-- Burning Amani Pinecone
	[613268] = true,	-- Burning Torch
	[613789] = true,	-- Paint Globule (q:92695)
	[613852] = true,	-- Potion of Unquestionable Strength (q:93569)
	[613945] = true,	-- Orb of Translocation
	[614044] = true,	-- Dropped Trinket
	[614762] = true,	-- UNKNOWN
	[614787] = true,	-- Summons to Broken Shorw (q:92320)
	[614788] = true,	-- Summons to Broken Shorw (q:92320)
	[614804] = true,	-- Corrupted Lantern
	[614893] = true,	-- Paint Bowl (q:90535)
	[615902] = true,	-- Gnarldin Supplies (wq:93648)
	[616052] = true,	-- Flame-Hardened Sap of Teldrassil
	[616055] = true,	-- Forgotten Cache [Windrunner Spire]
	[616622] = true,	-- Woodworking Tool (q:92907)
	[616628] = true,	-- Woodworking Supplies (q:92907)
	[616804] = true,	-- Ancient Amani Tablet (q:92957)
	[616916] = true,	-- Eye of the Void
	[616917] = true,	-- Cosmic Void
	[616918] = true,	-- Void Rift
	[617077] = true,	-- Vilebranch Scroll (q:92951)
	[617089] = true,	-- Grand Line Treasure
	[617397] = true,	-- Dark Chest of Forbidden Evils (q:92320)
	[617497] = true,	-- Out of Place Knapsack (q:92166)
	[617500] = true,	-- Scattered Papers (q:92166)
	[618495] = true,	-- Nullaeus Cache
	[618517] = true,	-- Thalassian Lumber
	[618518] = true,	-- Thalassian Lumber
	[618519] = true,	-- Thalassian Lumber
	[618520] = true,	-- Thalassian Lumber
	[618844] = true,	-- Mislaid Curiosity
	[619092] = true,	-- Flyer Crate (q:92138)
	[619677] = true,	-- Sweetsaw Bloom (q:93842)
	[619683] = true,	-- Guarded Seabird Nest (wq:94574)
	[619736] = true,	-- Netherstorm Structural Cage
	[619776] = true,	-- Mushroom
	[619777] = true,	-- Tuber
	[619778] = true,	-- Flower Petal
	[620105] = true,	-- Rookery Cache Key
	[621526] = true,	-- Cache of L'ura [Seat of Triumvirate]
	[623367] = true,	-- Ley Line Conduit
	[624260] = true,	-- Ley Line Conduit
	[624264] = true,	-- Ley Line Conduit
	[624285] = true,	-- Ley Line Conduit
	[625404] = true,	-- Ley Line Conduit
	[625408] = true,	-- Ley Line Conduit
	[625416] = true,	-- Ley Line Conduit
	[625443] = true,	-- Ley Line Conduit
	[625445] = true,	-- Ley Line Conduit
	[625449] = true,	-- Ley Line Conduit
	[626980] = true,	-- Belanise Cluster (q:91328)
	[626983] = true,	-- Ripe Grapes
	[626987] = true,	-- Ripe Grapes
	[627049] = true,	-- Hearthlight Armillary
	[627599] = true,	-- Silver Hand Squire's Libram
	[628381] = true,	-- Weapon Rack (Arcantina)
	[628446] = true,	-- Jan'alai's Cinder (q:93019)
	[628447] = true,	-- Jan'alai's Breath (q:93019)
	[628886] = true,	-- Ladder
	[628949] = true,	-- Shadowmoon Lumber (Frostfire Ridge)
	[628950] = true,	-- Shadowmoon Lumber (Gorgrond)
	[628951] = true,	-- Shadowmoon Lumber (Tanaan Jungle)
	[628952] = true,	-- Shadowmoon Lumber (Ashran/Stormshield/Warspear)
	[628953] = true,	-- Shadowmoon Lumber (Nagrand)
	[628954] = true,	-- Shadowmoon Lumber (Talador)
	[628955] = true,	-- Shadowmoon Lumber (Spires of Arak)
	[628956] = true,	-- Shadowmoon Lumber (Shadowmoon Valley)
	[630870] = true,	-- Portal to Astalor's Sanctum
	[638873] = true,	-- Orb of Translocation
	[639875] = true,	-- Feather of Jan'alai (q:94870)
	[639625] = true,	-- Tortollan Scroll Case (q:95453)
	[641533] = true,	-- Corrupted Lantern (q:92320)
	[641546] = true,	-- Pup Treat
	[642076] = true,	-- Challenger's Cache [Alter of Fangs]
	[642080] = true,	-- Challenger's Cache [Ruby Life Pools]
	[642083] = true,	-- Challenger's Cache [King's Rest]
	[642087] = true,	-- Challenger's Cache [Temple of Sethraliss]
	[642090] = true,	-- Challenger's Cache [The Blinding Vale]
	[642094] = true,	-- Challenger's Cache [Voidscar Arena]
	[642113] = true,	-- Challenger's Cache [Den of Nalorakk]
	[642115] = true,	-- Challenger's Cache [Murder Row]
	[642203] = true,	-- Repair Supplies
	[642704] = true,	-- Seagull Feather (q:95673)
	[644613] = true,	-- Sugar Beet (q:95825)
	[645579] = true,	-- Congealed Bile (q:95953)
	[649016] = true,	-- Venom-Etched Sword (q:95906)
	[649094] = true,	-- Rock Pile (loots Bad Rock 271893)
	[649481] = true,	-- Wood Debris (q:96111)
	[649640] = true,	-- Soulcoiler's Cache
	[649687] = true,	-- Soulcoiler's Cache
	[650051] = true,	-- Faithbreaker Ger'lok's Ritual Chest [Broken Throne, Ritual Site]
	[651045] = true,	-- Reliquary Stash (q:96267)
	[651047] = true,	-- Reliquary Stash (q:96267)
	[651085] = true,	-- Ritual Gem (q:96267)
	[651112] = true,	-- Omnial Anomaly
	[651341] = true,	-- Omnial Anomaly
	[651342] = true,	-- Omnial Anomaly
	[651783] = true,	-- Pulsing Void Magicule (q:96229) [Ritual Site: Naigtal]
	[652051] = true,	-- Belo'vir's Arcane Vault (q:96231)
	[652482] = true,	-- Ossified Relic
	[653064] = true,	-- Ossified Relic
	[653416] = true,	-- Cynosure of Twilight (q:96051)
	[653456] = true,	-- Venom Ward
	[653485] = true,	-- Cynosure of Twilight (q:96052)
	[653593] = true,	-- Deepskar Loot [The Mantle Vault]
	[654148] = true,	-- Waxy Lump
	[654250] = true,	-- Mound of Dirt (q:96543)
	[654422] = true,	-- Energized Crystal Conductor (q:96569)
	[654991] = true,	-- Cracked Canopic Jar
	[655022] = true,	-- Arden Lumber
	[655270] = true,	-- Domanaar Storage Vessel [Ritual Site: Val]
	[655271] = true,	-- Hal'hadar Pocket-Storage [Ritual Site: Naigtal]
	[656001] = true,	-- Cursed Refulgent Copper
	[656039] = true,	-- Venom-Clotted Bauble [The Coiled Isle]
	[656044] = true,	-- Singing Shell [The Coiled Isle]
	[656046] = true,	-- Unfortunate Scout's Satchel [The Coiled Isle]
	[656135] = true,	-- Slumbering Starfish [The Coiled Isle]
	[657959] = true,	-- Crate of Pilfered Tributes
	[658087] = true,	-- Abundantly Bountiful Heavy Trunk
	[658088] = true,	-- Abundantly Bountiful Heavy Trunk
	[658802] = true,	-- Ancient Crypt Reliquary
	[658855] = true,	-- Abundant Spoils
	[659301] = true,	-- Highland Redcap [Ritual Site: Naigtal]
	[659898] = true,	-- Spongy Sporebat Nest [Ritual Site: Naigtal]
	[660374] = true,	-- Cursed Brilliant Silver
	[660376] = true,	-- Cursed Umbral Tin
	[660381] = true,	-- Cursed Azeroot
	[660387] = true,	-- Cursed Sanguithorn
	[660388] = true,	-- Cursed Tranquility Bloom
	[660393] = true,	-- Fragment of Ulantu's Log
	[660768] = true,	-- Zul'jan's Strongbox [Altar of Fangs]
	[661548] = true,	-- Shimmering Vase (q:94802)
	[667734] = true,	-- Venom Fountain
	[668269] = true,	-- Amani Skeleton
	[672536] = true,	-- Thalassian Lumber
	[673112] = true,	-- Small Trunk [The Labyrinth of Kindo'jan]
	[673863] = true,	-- Ossified Relic
	[676747] = true,	-- Mislaid Treasure [The Labyrinth of Kindo'jan]
	[677411] = true,	-- Mislaid Treasure [The Labyrinth of Kindo'jan]
	[706918] = true,	-- A Wintery Fresh Gift
}

-- Represents content which will trigger the 'not in game' contrib check, but only because it is available from a 'not in game' source (i.e. an NPC spawned from a removed Item used by a Player; an Object which spawns during a Quest which is removed but accessible if a Player still has it, etc.) Or perhaps an object/npc which is actually in the game but whose entire use has been made obsolete and is thus marked in ATT
local NotInGameDB = {
	Creature = {

	},
	GameObject = {

	},
}

local ReturnEmptyFunctionMeta = { __index = function() return app.ReturnFalse end}
local EmptyFunctionTable = setmetatable({}, ReturnEmptyFunctionMeta)
local ReturnEmptyTableMeta = { __index = function() return EmptyFunctionTable end}
local IgnoredChecksByType = setmetatable({
	Item = setmetatable({
		coord = app.ReturnTrue,
		provider = app.ReturnTrue,
		ingame = app.ReturnTrue,
	}, ReturnEmptyFunctionMeta),
	Player = setmetatable({
		coord = app.ReturnTrue,
		provider = app.ReturnTrue,
		ingame = app.ReturnTrue,
	}, ReturnEmptyFunctionMeta),
	Creature = setmetatable({
		coord = function(id) return MobileDB.Creature[id] end,
		ingame = function(id) return NotInGameDB.Creature[id] end,
	}, ReturnEmptyFunctionMeta),
	GameObject = setmetatable({
		coord = function(id) return MobileDB.GameObject[id] end,
		ingame = function(id) return NotInGameDB.GameObject[id] end,
	}, ReturnEmptyFunctionMeta),
	Vehicle = setmetatable({
		coord = app.ReturnTrue,
	}, ReturnEmptyFunctionMeta),
}, ReturnEmptyTableMeta)

local GuidTypeProviders = {
	Item = "i",
	GameObject = "o",
	Creature = "n",
}

local ProviderTypeChecks = {
	n = function(objID, objRef, providers, providerID, reportData)
		-- app.PrintDebug("Check.n",objID,providerID,app:SearchLink(objRef))
		-- app.PrintTable(providers)
		-- app.PrintTable(objRef.qgs)
		local found
		-- n providers are turned into qg/qgs on quest objects
		for _,qg in app.EachID(objRef.qg, objRef.qgs) do
			if qg == providerID then found = 1 break end
		end
		if not found and providers then
			for _,provider in ipairs(providers) do
				if provider[1] == "n" and provider[2] == providerID then found = 1 break end
			end
		end
		if not found then
			local questParent = objRef.parent
			-- this quest is listed directly under an NPC then compare that NPCID
			-- e.g. Garrison NPCs Bronzebeard/Saurfang
			if questParent and questParent.__type == "NPC" and questParent.npcID == providerID then
				found = 1
			end
		end
		if not found then
			reportData.MissingProvider = "Missing Quest Giver!"
			AddReportData(objRef.__type,objID,reportData)
		end
	end,
	o = function(objID, objRef, providers, providerID, reportData)
		if not providers then
			reportData.MissingProvider = "Missing Object Provider!"
			AddReportData(objRef.__type,objID,reportData)
			return
		end
		local found
		for _,provider in ipairs(providers) do
			if provider[1] == "o" and provider[2] == providerID then found = 1 break end
		end
		if not found then
			reportData.MissingProvider = "Missing Object Provider!"
			AddReportData(objRef.__type,objID,reportData)
		end
	end,
	-- TODO: Items are weird, maybe handle eventually
	-- i = function(objID, objRef, providers, providerID)
	-- end,
}

local function Check_providers(objID, objRef, providerType, id, reportData)
	local providerTypeCheck = ProviderTypeChecks[providerType]
	if providerTypeCheck then
		providerTypeCheck(objID, objRef, objRef.providers, id, reportData)
	end
end

-- Add a check when interacting with a Quest Giver NPC to verify coordinates of the related Quest
local function OnQUEST_DETAIL(...)
	-- local questStartItemID = ...;
	local questID = GetQuestID();
	-- app.PrintDebug("Contributor.OnQUEST_DETAIL",questID,...)
	if questID == 0 then return end

	-- only check logic when the player is not actually on this quest
	if C_QuestLog_IsOnQuest(questID) then return end

	-- also skip the check if somehow this quest was just turned in but also fired a relevant event afterwards
	if app.MostRecentQuestTurnIns and app.MostRecentQuestTurnIns[1] == questID then
		app.PrintDebug(app.Modules.Color.Colorize("Contrib Check attempted on Turned In Quest!",app.Colors.LockedWarning),questID)
		return
	end

	-- don't check the same quest back to back (had cases where QUEST_DETAIL fires twice within 1ms for some reason?)
	if api.LastQUEST_DETAIL == questID then
		app.PrintDebug(app.Modules.Color.Colorize("Contrib Check attempted twice on Quest!",app.Colors.LockedWarning),questID)
		return
	end
	api.LastQUEST_DETAIL = questID

	local objRef = SearchForObject("questID", questID, "field") or app.CreateQuest(questID)
	-- app.PrintDebug("Contributor.OnQUEST_DETAIL.ref",objRef and objRef.hash)
	app.CheckInaccurateQuestInfo(objRef, "viewed")

	local guid = UnitGUID("questnpc") or UnitGUID("npc")
	local providerid, guidtype, _
	if not guid or app.WOWAPI.issecretvalue(guid) then
		app.print("No Quest check performed for Quest #", questID,"[GUID]")
		return
	end
	-- TODO: would need to be fixed for Item type
	guidtype, _, _, _, _, providerid = ("-"):split(guid)
	providerid = tonumber(providerid)
	if not providerid or not guidtype then
		-- app.print("Unknown Quest Provider",guidtype,providerid,"during Contribute check!")
		if not IgnoredChecksByType[guidtype].provider() then
			app.print("No Quest check performed for Quest #", questID,"[ProviderID]")
		end
		return
	end
	local providerType = GuidTypeProviders[guidtype]
	app.PrintDebug(guidtype,providerid,app.GetNameFromProvider(providerType, providerid)," => Quest #", questID)

	local questData = BuildGenericReportData(objRef, questID)
	questData.provider = providerid..",\t-- "..(app.GetNameFromProvider(providerType, providerid)
		or (GameTooltipTextLeft1 and GameTooltipTextLeft1:GetText()) or UNKNOWN)
	questData.providerType = providerType

	-- check coords
	if not IgnoredChecksByType[guidtype].coord(providerid) then
		local checkCoords = Check_coords(objRef)
		if not checkCoords then
			-- is this quest listed directly under an NPC which has coords instead? check that NPC for coords
			-- e.g. Garrison NPCs Bronzebeard/Saurfang
			local questParent = objRef.parent
			if questParent and questParent.__type == "NPC" then
				checkCoords = Check_coords(questParent)
				if not checkCoords then
					questData.MissingCoordsUnderNPC = "No Coordinates for this quest under NPC!"
					AddReportData(objRef.__type,questID,questData)
				elseif checkCoords == 1 then
					-- Check_coords did a report, so add more info for the quest parent
					AddReportData(questParent.__type,questParent.keyval,questData)
				end
			else
				questData.MissingCoords = "No Coordinates for this quest!"
				AddReportData(objRef.__type,questID,questData)
			end
		elseif checkCoords == 1 then
			-- Check_coords did a report, so add more info
			AddReportData(objRef.__type,questID,questData)
		end
	end

	-- check provider
	if not IgnoredChecksByType[guidtype].provider(providerid) then
		Check_providers(questID, objRef, GuidTypeProviders[guidtype], providerid, questData)
	end
	-- app.PrintDebug("Contributor.OnQUEST_DETAIL.Done")
end
api:AddEventFunc("QUEST_DETAIL", OnQUEST_DETAIL)
api:AddEventFunc("QUEST_PROGRESS", OnQUEST_DETAIL)
api:AddEventFunc("QUEST_COMPLETE", OnQUEST_DETAIL)

-- MERCHANT_SHOW
-- Verifies the coordinates of a vendor when the player opens its shop. Only vendors which are sourced themselves are
-- checked (most vendors sell nothing ATT lists), and only with coords of their own: those of the zone or header around
-- them say nothing about where they stand.
local function OnMERCHANT_SHOW()
	local guid = UnitGUID("npc")
	if not guid or app.WOWAPI.issecretvalue(guid) then return end

	local guidtype, _, _, _, _, id = ("-"):split(guid)
	id = tonumber(id)
	if DebugPrinting then app.print("Contrib.Merchant:",guidtype,id) end
	-- (Vehicles, Objects and the player's own Items can sell things as well)
	if not id or guidtype ~= "Creature" or IgnoredChecksByType.Creature.coord(id) then return end

	local objRef = GetNPCForCurrentMap(id)
	if not objRef then return end

	if objRef.coords then
		-- (this does the report)
		Check_coords(objRef)
		return
	end

	-- coords are optional inside of instances, and a vendor which only has 'maps' moves around or has many spots
	if objRef.maps or select(4, app.GetPlayerPosition()) or IsInInstance() then return end

	local reportData = BuildGenericReportData(objRef, id)
	reportData.MissingCoords = "No Coordinates for this NPC!"
	AddReportData(objRef.__type, id, reportData)
end
api:AddEventFunc("MERCHANT_SHOW", OnMERCHANT_SHOW)

-- PLAYER_SOFT_INTERACT_CHANGED
-- Whenever we can't find a ObjectID in ATT data, create a cached version of it so we can keep resolved data
-- instead of always generating new
local UnknownObjectsCache = setmetatable({}, { __index = function(t, objectID)
	local o = app.CreateObject(objectID)
	t[objectID] = o
	return o
end})
local FilledObjectsCache = setmetatable({}, { __index = function(t, objRef)
	local o = app.__CreateObject(objRef)
	o.__FillImmediate = true
	app.SetSkipLevel(2)
	app.FillGroups(o)
	app.SetSkipLevel(0)
	t[objRef] = o
	return o
end})
local LastSoftInteract = {}
local RegisterUNIT_SPELLCAST_SENT, UnregisterUNIT_SPELLCAST_SENT
-- Allows automatically tracking nearby ObjectID's and running check functions on them for data verification
local function OnPLAYER_SOFT_INTERACT_CHANGED(previousGuid, newGuid)
	-- app.PrintDebug("PLAYER_SOFT_INTERACT_CHANGED",previousGuid,newGuid)

	-- close enough to an object to open, track potential looting via mouseclick/interact for a few seconds
	RegisterUNIT_SPELLCAST_SENT(10)

	-- are these secrets because blizzard is annoying?
	if app.WOWAPI.issecretvalue(previousGuid) or app.WOWAPI.issecretvalue(newGuid) then
		LastSoftInteract.GuidType = nil
		LastSoftInteract.ID = nil
		-- UnregisterUNIT_SPELLCAST_SENT()
		return
	end

	-- previousGuid == newGuid when the player distance becomes close enough to interact
	if not newGuid or previousGuid ~= newGuid then
		LastSoftInteract.GuidType = nil
		LastSoftInteract.ID = nil
		-- UnregisterUNIT_SPELLCAST_SENT()
		return
	end

	local id, guidtype, _
	guidtype, _, _, _, _, id = ("-"):split(newGuid)
	id = tonumber(id)
	LastSoftInteract.GuidType = guidtype
	LastSoftInteract.ID = id
	if DebugPrinting then app.print("Contrib.Interact:",guidtype,id) end

	-- only check object soft-interact (for now)
	if guidtype ~= "GameObject" then return end

	-- commenting out the fallback search for now
	-- don't really see a reason this logic should run on 'items' or anything else marked with an object provider
	local objRef = GetObjectForCurrentMap(id)
	-- an Object only listed as a provider on quest objectives is checked by the coords of those objectives
	if not objRef then
		local refs, objectives = app.SearchForField("objectID", id)
		if refs then
			for i=1,#refs do
				if refs[i].objectiveID then
					objectives = objectives or {}
					objectives[#objectives + 1] = refs[i]
				end
			end
		end
		objRef = objectives and app.CreateObjectFromProviderReferences(id, objectives)
	end
	-- only check sourced objects
	if not objRef then return end
	-- app.PrintDebug("GameObject",app:SearchLink(objRef))

	-- if an object only has 'maps' then ignore coord check
	local mapsNoCoords = objRef.maps and not objRef.coords
	-- check sourced object coords
	if not mapsNoCoords and not IgnoredChecksByType[guidtype].coord(id) then
		-- if this is a quest object, i.e. directly within a Quest object, we will be a bit more lenient on the distance
		-- as long as the coords are relatively nearby
		local objParent = objRef.parent or objRef.sourceParent
		local checkDistanceOverride
		if objParent and objParent.__type and objParent.__type == "Quest" then
			checkDistanceOverride = 3
		end
		local checkCoords = Check_coords(objRef, checkDistanceOverride)
		if not checkCoords then
			local reportData = {
				id = id,
				type = "Object",
			}
			reportData.MissingCoords = ("No Coordinates for this %s!"):format(objRef.__type)
			AddReportData(objRef.__type,objRef.keyval,reportData)
		elseif checkCoords == 1 then
			-- no extra data to add for object detection
		end
	end

	-- check in-game
	if not IgnoredChecksByType[guidtype].ingame(id) then
		Check_ingame(objRef)
	end
end
api:AddEventFunc("PLAYER_SOFT_INTERACT_CHANGED", OnPLAYER_SOFT_INTERACT_CHANGED)

-- UNIT_SPELLCAST_SENT
local RegisterOnLOOT_READY
-- Allows handling some special logic in special cases for special spell casts
local SpellIDHandlers = setmetatable({
	-- Opening (on Objects)
	[6478] = function(source, dest)
		if source ~= "player" then return end

		-- Wait for the LOOT_READY event
		RegisterOnLOOT_READY()
	end
}, { __index = function(t, key)
	if DebugPrinting then
		return function(source, dest)
			if dest then
				app.print(app.Modules.Color.Colorize("Object Interact SpellID", app.Colors.LockedWarning),key,source,dest)
			end
		end
	end
end})
-- Other 'Opening' spells
SpellIDHandlers[3365] = SpellIDHandlers[6478]
SpellIDHandlers[6247] = SpellIDHandlers[6478]
SpellIDHandlers[6477] = SpellIDHandlers[6478]
SpellIDHandlers[1275624] = SpellIDHandlers[6478]	-- Collecting

local RegisteredUNIT_SPELLCAST_SENT
local function OnUNIT_SPELLCAST_SENT(...)
	-- app.PrintDebug("UNIT_SPELLCAST_SENT",...)
	local source, dest, _, id = ...
	local spellHandler = SpellIDHandlers[id]
	if not spellHandler then return end

	spellHandler(source, dest)
	UnregisterUNIT_SPELLCAST_SENT()
end
UnregisterUNIT_SPELLCAST_SENT = function()
	if not RegisteredUNIT_SPELLCAST_SENT then return end
	-- app.PrintDebug("Unregister.UNIT_SPELLCAST_SENT")
	api:UnregisterEvent("UNIT_SPELLCAST_SENT")
	RegisteredUNIT_SPELLCAST_SENT = nil
end
RegisterUNIT_SPELLCAST_SENT = function(secTilRemove)
	if RegisteredUNIT_SPELLCAST_SENT then return end
	RegisteredUNIT_SPELLCAST_SENT = true
	-- app.PrintDebug("Register.UNIT_SPELLCAST_SENT",secTilRemove)
	api:RegisterFuncEvent("UNIT_SPELLCAST_SENT",OnUNIT_SPELLCAST_SENT)
	app.CallbackHandlers.DelayedCallback(UnregisterUNIT_SPELLCAST_SENT, secTilRemove or 0.5)
end

-- PLAYER_SOFT_TARGET_INTERACTION
-- Allows handling when the player succeeds in interacting with a soft-interact
-- This happens when the player presses the keybind while a soft-interact is active, but not necessarily when it's within range
local function OnPLAYER_SOFT_TARGET_INTERACTION()
	-- app.PrintDebug("PLAYER_SOFT_TARGET_INTERACTION",LastSoftInteract.GuidType,LastSoftInteract.ID)

	-- currently only track interacts on objects
	if LastSoftInteract.GuidType ~= "GameObject" then return end
	-- if ignore check on coords, then also ignore for unsourced
	if IgnoredChecksByType.GameObject.coord(LastSoftInteract.ID) then return end

	-- If the player attempts to interact, hook for spell cast start event
	RegisterUNIT_SPELLCAST_SENT()
end
api:AddEventFunc("PLAYER_SOFT_TARGET_INTERACTION", OnPLAYER_SOFT_TARGET_INTERACTION)

local OnLOOT_CLOSED
local function PartitionLoots(loots)
	local g, lootid, lootslot, loot
	local item, currency = {}, {}
	for i=1,#loots do
		lootslot = loots[i]
		g = lootslot.g
		for j=1,#g do
			loot = g[j]
			lootid = loot.itemID
			if lootid then
				item[lootid] = ":"
			end
			lootid = loot.currencyID
			if lootid then
				currency[lootid] = ":"
			end
		end
	end
	loots.item = item
	loots.currency = currency
end
local VerifyLootTypeChecker = setmetatable({
	table = function(verifyLootTbl, itemID)
		-- string-array is to check only the ItemType
		local _, itemType = GetItemInfoInstant(itemID)
		-- app.PrintDebug("Checking loot type",itemType,"against",app.StringifyTable(verifyLootTbl))
		return app.contains(verifyLootTbl, itemType:lower())
	end,
}, { __index = function(t, key)
	return app.ReturnTrue
end})
local function OnLOOT_READY()
	api:RegisterFuncEvent("LOOT_CLOSED",OnLOOT_CLOSED)

	local loots = api.ParseLoot(DebugPrinting)
	if #loots > 0 then
		api:UnregisterEvent("LOOT_READY")
	end
	local id, objectName, lootslot

	for i=1,#loots do
		lootslot = loots[i]
		-- get the first (only) objectID in the loot info
		if lootslot.objectID then
			id = lootslot.objectID
			objectName = lootslot.basename
			break
		end
	end

	if DebugPrinting then app.print("Contrib.Loot.Object:",id) end
	-- Verify 'Opened Object', report ObjectID if not Sourced
	if not id then return end

	local reportData
	local objRef = SearchForObject("objectID", id, "field") or SearchForObject("objectID", id)

	-- Check for VerifyLoot
	if objRef and (objRef.VerifyLoot or app.Debugging) then
		objRef = FilledObjectsCache[objRef]

		-- determine what sort of VerifyLoot we will perform for this Object
		local verifyLoot = objRef.VerifyLoot or true
		local verifyLootChecker = VerifyLootTypeChecker[verifyLoot and type(verifyLoot) or 1]

		local searchGroups = {objRef}
		local drop = {g=true}
		local missingLootItems = {}
		PartitionLoots(loots)
		for itemID in pairs(loots.item) do
			if verifyLootChecker(verifyLoot, itemID) then
				if #app:BuildTargettedSearchResponse(searchGroups, "itemID", itemID, drop) == 0 then
					-- app.PrintDebug("Missing Loot Item",itemID,"from Object",id)
					missingLootItems[itemID] = ":"
				else
					-- app.PrintDebug("Existing Loot Item",itemID,"from Object",id)
				end
			-- else app.PrintDebug("Skipped loot type for",itemID)
			end
		end

		-- make sure all the missing & collectible loot is actually Sourced somewhere before reporting it
		if next(missingLootItems) then
			local o
			for itemID in pairs(missingLootItems) do
				o = SearchForObject("itemID", itemID)
				-- don't report missing items when verifying loot, we probably don't care about sourcing them
				if not o or not o.collectible or o._missing then
					missingLootItems[itemID] = nil
					app.PrintDebug("removed missing scanned loot",o and app:SearchLink(o) or itemID)
				end
			end
		end

		-- report loot not linked to this object
		if next(missingLootItems) then
			reportData = reportData or BuildGenericReportData(objRef, id)
			reportData.MissingLoot = "Lootable Object missing confirmed Sourced Loot!"
			reportData.objectID = id
			reportData.MissingLootItems = app.StringifyTable(missingLootItems)
			reportData.LootCurrencies = app.StringifyTable(loots.currency)
			reportData.ALLOWREPEAT = true
			AddReportData(objRef.__type,objRef.keyval,reportData)
		end
	end

	if not objRef and not IgnoredChecksByType.GameObject.coord(id) then
		-- Object should be sourced
		objRef = UnknownObjectsCache[id]

		PartitionLoots(loots)
		-- report unsourced openable object
		reportData = reportData or BuildGenericReportData(objRef, id)
		reportData.NotSourced = "Lootable Object not Sourced!"
		reportData.TooltipName = objectName or "(No Tooltip Text Available)"
		reportData.objectID = id
		reportData.LootItems = app.StringifyTable(loots.item)
		reportData.LootCurrencies = app.StringifyTable(loots.currency)
		AddReportData(objRef.__type,objRef.keyval,reportData)
	end
end
OnLOOT_CLOSED = function()
	api:UnregisterEvent("LOOT_CLOSED")
	api:UnregisterEvent("LOOT_READY")
end
RegisterOnLOOT_READY = function()
	api:RegisterFuncEvent("LOOT_READY",OnLOOT_READY)
end
api:AddEventFunc("LOOT_READY", OnLOOT_READY)

-- The name shown by the tooltip, but only when it shows an Object: the tooltip can still show something else when the
-- loot opens (e.g. the spell button that was clicked just before looting), and its name would end up in the report
local function GetLootObjectTooltipName()
	local text = GameTooltipTextLeft1 and GameTooltipTextLeft1:GetText()
	if not text or app.WOWAPI.issecretvalue(text) then return end
	local data = GameTooltip.GetPrimaryTooltipData and GameTooltip:GetPrimaryTooltipData()
	if data and Enum.TooltipDataType and data.type ~= Enum.TooltipDataType.Object then return end
	return text
end
-- Should be called when a LOOT_READY event is fired to pick up and translate the raw loot into usable simple tables
api.ParseLoot = function(doDebugPrints)
	local loot, source, kind, lootID, info, dropLink
	local ot, zero, server_id, instance_id, zone_uid, id, spawn_uid;
	local CleanLink = app.Modules.Item.CleanLink
	local GetKeyField = app.Modules.Search.GetKeyField
	local GetItemLinkByGUID = app.WOWAPI.GetItemLinkByGUID
	local tonumber,select,GetLootSlotLink,GetLootSourceInfo
		= tonumber,select,GetLootSlotLink,GetLootSourceInfo
	local slots = GetNumLootItems();
	local tooltipName = GetLootObjectTooltipName() or UNKNOWN
	-- technically this can be wrong in aoe-loot situations if you loot a rare and it includes loot from
	-- regular mobs, etc.
	local classification = UnitClassification("target") or ""
	local returnedLoot = {}
	for i=1,slots do
		loot = GetLootSlotLink(i);
		if loot then
			-- app.PrintDebug("Loot @",i,":",loot)
			loot = CleanLink(loot)
			kind, lootID = (":"):split(loot);
			kind = GetKeyField(kind)
			if lootID then lootID = tonumber(select(1, ("|["):split(lootID)) or lootID); end
			-- app.PrintDebug("Loot @",i,kind,lootID)
			if lootID and kind then
				source = { GetLootSourceInfo(i) };
				for j=1,#source,2 do
					info = { key = kind, [kind] = lootID, rawlink = loot };
					dropLink = CleanLink(source[j])
					-- app.PrintDebug("droplink",dropLink)
					ot, zero, server_id, instance_id, zone_uid, id, spawn_uid = ("-"):split(dropLink);
					-- get Item container link
					if not id then
						dropLink = CleanLink(GetItemLinkByGUID(dropLink))
						-- app.PrintDebug("item:droplink",dropLink)
						ot, zero, server_id, instance_id, zone_uid, id, spawn_uid = ("-"):split(dropLink);
					end
					ot = GetKeyField(ot)
					-- if doDebugPrints then app.print("Add",kind,"Loot",lootID,"from",ot,id) end
					if ot == "objectID" then
						info = { key = ot, [ot] = tonumber(id), g = { info }, __headerID = app.HeaderConstants.TREASURES};
						info.basename = tooltipName
						returnedLoot[#returnedLoot + 1] = info
						if doDebugPrints then app.print("Loot: Object:",info.objectID,"|| Name:",info.basename,"||",kind,lootID) end
					else
						info = { key = ot, [ot] = tonumber(id), g = { info }};
						if classification == "rare" or classification == "rareelite" then
							info.__headerID = app.HeaderConstants.RARES
						elseif classification == "worldboss" then
							info.__headerID = app.HeaderConstants.WORLD_BOSSES
						else
							info.__headerID = app.HeaderConstants.DROPS
						end
						if doDebugPrints then app.print("Loot: NPC:",info.npcID,"|| Name:",app.NPCNameFromID[info.npcID],"||",kind,lootID) end
						returnedLoot[#returnedLoot + 1] = info
					end
				end
			end
		end
	end
	return returnedLoot
end

app.AddEventHandler("OnReportReset", function()
	wipe(Reports)
	api.LastQUEST_DETAIL = nil
end)

-- Contribution setup
api.IgnoreFirstReport = true
local function Contribute(contrib)
	app.Contributor = contrib == 1 and true or nil
	AllTheThingsSavedVariables.Contributor = app.Contributor and 1 or 0
	local contribModule = app.Modules.Contributor or app.EmptyTable
	if app.Contributor then
		app.print("Thanks for helping to contribute to ATT! There may be additional chat and report sounds to help with finding additional discrepancies in ATT data.")
		if contribModule.Events then
			for event,func in pairs(contribModule.Events) do
				-- app.PrintDebug("Contribute.RegisterFuncEvent",event)
				api:RegisterFuncEvent(event,func)
			end
		end
	elseif not api.IgnoreFirstReport then
		app.print("Not showing ATT contribution information.")
		if contribModule.Events then
			for event,func in pairs(contribModule.Events) do
				-- app.PrintDebug("Contribute.UnregisterEventClean",event)
				api:UnregisterEvent(event)
			end
		end
	end
	api.IgnoreFirstReport = nil
end
-- Allows a user to use /att contribute
-- to opt-in/out of seeing additional reporting/chat/sound functionality to help with refining ATT data
app.ChatCommands.Add("contribute", function(args)
	Contribute(not app.Contributor and 1)
	return true
end, {
	-- Usability, so every player sees it: these reports help the most
	Category = "Usability",
	"Usage : /att contribute",
	"Turns on extra, lightweight reports which help improve ATT's data: quests, quest givers, vendors and lootable objects with missing or wrong coordinates, maps or sources. Copy a report and paste it in ATT's Discord. Use it again to turn them off.",
})
-- Allows a user to use /att debug-contrib to see more prints for contribute situations
app.ChatCommands.Add("contribute-debug", function(args)
	DebugPrinting = not DebugPrinting
	AllTheThingsSavedVariables.Contributor_DebugPrinting = DebugPrinting
	app.print("Showing",DebugPrinting and "debug" or "basic","ATT contribution information.")
	return true
end, {
	Category = "Debugging",
	"Usage : /att contribute-debug"
})
app.AddEventHandler("OnStartup", function()
	Contribute(AllTheThingsSavedVariables.Contributor)
	DebugPrinting = AllTheThingsSavedVariables.Contributor_DebugPrinting
end)

do	-- Data Serialization

local IgnoredKeys = {
	parent = true,
	sourceParent = true,
	__merge = true,
	window = true,
}
local TableRefs = {}
local function Serialize(v)
	local t = type(v)
	if t == "string" then
		return (string.format("%q", v):gsub("\\\n", "\\n"))
	elseif t == "number" or t == "boolean" then
		return tostring(v)
	elseif t == "table" then
		if TableRefs[v] then
			return "<REF>"
		else
			TableRefs[v] = true
			local out, n = {}, #v
			for i = 1, n do out[#out + 1] = Serialize(v[i]) end
			local keys = {}
			for k in pairs(v) do
				if not IgnoredKeys[k] and not (type(k) == "number" and k % 1 == 0 and k >= 1 and k <= n) then
					keys[#keys + 1] = k
				end
			end
			table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
			for _, k in ipairs(keys) do
				local ks = (type(k) == "string" and k:match("^[%a_][%w_]*$")) and k or ("[" .. Serialize(k) .. "]")
				out[#out + 1] = ks .. "=" .. Serialize(v[k])
			end
			return "{" .. table.concat(out, ",") .. "}"
		end
	elseif t == "function" then
		return "<func>"
	end
	return "nil"
end

app:RegisterDataStyleExporter("Compact", {
	main = function(data, depth) wipe(TableRefs) return Serialize(data) end,
	getSub = function() return "" end,	-- Serialize handles the nesting so don't follow default Sub data
})

end
