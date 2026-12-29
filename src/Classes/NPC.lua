local _, app = ...
local L = app.L

-- Globals
---@type function,function,function,function,function,function,function
local setmetatable, rawget, select, tostring, ipairs, pairs, tonumber
	= setmetatable, rawget, select, tostring, ipairs, pairs, tonumber

-- WoW API Cache

-- Module
local IsQuestFlaggedCompleted = app.IsQuestFlaggedCompleted
local IsRetrievingData = app.Modules.RetrievingData.IsRetrievingData

-- App

-- NPC Model Harvester (acquires the displayID)
local NPCHarvester = CreateFrame("DressUpModel", nil, UIParent)
NPCHarvester:SetPoint("TOPRIGHT", UIParent, "BOTTOMRIGHT", 0, 0)
NPCHarvester:SetSize(1, 1)
NPCHarvester:Hide()
local NPCDisplayIDFromID = setmetatable({}, { __index = function(t, id)
	id = tonumber(id)
	-- Blizzard tries accessing ToDebugString on every table randomly because no one knows why
	if not id then return end

	if id > 0 then
		NPCHarvester:SetDisplayInfo(0)
		NPCHarvester:SetUnit("none")
		NPCHarvester:SetCreature(id)
		local displayID = NPCHarvester:GetDisplayInfo()
		if displayID and displayID ~= 0 then
			t[id] = displayID
			return displayID
		end
	end
end})
app.NPCDisplayIDFromID = NPCDisplayIDFromID

local NPCNameFromID, NPCTitlesFromID = {},{}

-- Saved NPC Names
-- NPC names and titles read from the creature tooltips are saved in AllTheThingsAD (NPCNames, NPCTitles), so later
-- sessions show them right away without loading a tooltip per NPC or waiting on the server. Inside instances the
-- client hides NPC names (secret values), so a name saved earlier is also the only readable one there.
-- They're kept for one client locale and game version (NPCNamesVersion): a new patch can rename NPCs, so it
-- starts over then. Secret values are never saved. The settings can clear them (app.ClearSavedNPCNames).
-- A saved name or title is read straight from these tables and not copied into NPCNameFromID / NPCTitlesFromID,
-- so it only takes one table entry. NPCNameFromID itself only holds what couldn't be saved (placeholders).
local SavedNPCNames, SavedNPCTitles
local issecretvalue = app.WOWAPI.issecretvalue
local function IsSaveableText(text)
	-- check for a secret first, before the text is compared or stored anywhere
	return not issecretvalue(text) and type(text) == "string" and text ~= ""
end
-- These return true when the text is saved, so the caller doesn't need to keep it as well
local function SaveNPCName(id, name)
	if SavedNPCNames and IsSaveableText(name) then
		SavedNPCNames[id] = name
		return true
	end
end
local function SaveNPCTitle(id, title)
	if SavedNPCTitles and IsSaveableText(title) then
		SavedNPCTitles[id] = title
		return true
	end
end
-- Returns the saved name of the NPC, if there is one
local function GetSavedNPCName(id)
	return SavedNPCNames and SavedNPCNames[id]
end
-- Returns the name of the NPC if it's already known (saved, or kept for this session), without looking it up
local function GetKnownNPCName(id)
	return rawget(NPCNameFromID, id) or GetSavedNPCName(id)
end
app.GetKnownNPCName = GetKnownNPCName
-- Titles which aren't kept for this session come from the saved ones
setmetatable(NPCTitlesFromID, { __index = function(t, id)
	return SavedNPCTitles and SavedNPCTitles[id]
end })
app.AddEventHandler("OnSavedVariablesAvailable", function()
	local savedData = app.LocalizeGlobalIfAllowed("AllTheThingsAD", true)
	local version = GetLocale() .. " " .. (GetBuildInfo())
	if savedData.NPCNamesVersion ~= version then
		savedData.NPCNames = nil
		savedData.NPCTitles = nil
		savedData.NPCNamesVersion = version
	end
	SavedNPCNames = savedData.NPCNames
	if not SavedNPCNames then
		SavedNPCNames = {}
		savedData.NPCNames = SavedNPCNames
	end
	SavedNPCTitles = savedData.NPCTitles
	if not SavedNPCTitles then
		SavedNPCTitles = {}
		savedData.NPCTitles = SavedNPCTitles
	end
end)
-- How many NPC names and titles are saved and roughly how many kB they take
app.GetSavedNPCNamesSize = function()
	local names, titles, bytes = 0, 0, 0
	-- (a rough guess for the table entry and the string's header, on top of its text)
	local ENTRY = 80
	if SavedNPCNames then
		for _,name in pairs(SavedNPCNames) do
			names = names + 1
			bytes = bytes + ENTRY + #name
		end
	end
	if SavedNPCTitles then
		for _,title in pairs(SavedNPCTitles) do
			titles = titles + 1
			bytes = bytes + ENTRY + #title
		end
	end
	return names, titles, bytes / 1024
end
local C_TooltipInfo_GetHyperlink = C_TooltipInfo and C_TooltipInfo.GetHyperlink
local blacklisted = {
	[TOOLTIP_UNIT_LEVEL:format("??")] = true,
	[TOOLTIP_UNIT_LEVEL_TYPE:format("??", ELITE)] = true,
}
local MAX_RETRY = 500
local RetryNames = setmetatable({}, { __index = function() return 0 end})
-- When a name lookup fails (the creature isn't cached by the client yet), don't look it up again for a while.
-- Every redraw of a list asks for the names of its NPCs, so a header full of unseen rares would otherwise
-- run a tooltip lookup for each of them on every refresh. The first lookup usually makes the server send
-- the name within a moment, so the wait starts short and doubles with each failure (1, 2, 4, 8... seconds).
local MAX_RETRY_DELAY = 60
local GetTime, math_min = GetTime, math.min
local RetryNameAt = {}
local function IsWaitingToRetry(id)
	local retryAt = RetryNameAt[id]
	if retryAt then
		if GetTime() < retryAt then return true end
		RetryNameAt[id] = nil
	end
end
-- A name which still hasn't loaded this long after its first failed lookup is given up on, and the NPC is shown
-- with a placeholder name instead of 'Retrieving data' (the NPC most likely doesn't exist for this client)
local GIVE_UP_AFTER = 3
local FirstNameFailAt = {}
-- Names which failed for the first time are checked again shortly after, since the server usually sends them
-- within a moment. Once any of them arrive (or are given up on), the windows are redrawn so the rows update.
-- The checks run until past GIVE_UP_AFTER, so the placeholder shows up even if nothing else redraws.
local PENDING_CHECK_INTERVAL, PENDING_CHECKS = 0.5, 8
local PendingNames, CheckingPendingNames = {}, false
local CheckPendingNames
CheckPendingNames = function()
	local resolved
	for id,checks in pairs(PendingNames) do
		RetryNameAt[id] = nil
		local _ = NPCNameFromID[id]
		if GetKnownNPCName(id) then
			resolved = true
			PendingNames[id] = nil
		elseif checks >= PENDING_CHECKS then
			PendingNames[id] = nil
		else
			PendingNames[id] = checks + 1
		end
	end
	if resolved then app.CallbackEvent("OnRedrawWindows") end
	if next(PendingNames) then
		C_Timer.After(PENDING_CHECK_INTERVAL, CheckPendingNames)
	else
		CheckingPendingNames = false
	end
end
local function MarkNameFailed(id, attempts)
	attempts = attempts or 1
	RetryNameAt[id] = GetTime() + math_min(2 ^ (attempts - 1), MAX_RETRY_DELAY)
	if attempts == 1 and not PendingNames[id] then
		PendingNames[id] = 1
		if not CheckingPendingNames then
			CheckingPendingNames = true
			C_Timer.After(PENDING_CHECK_INTERVAL, CheckPendingNames)
		end
	end
end
if C_TooltipInfo_GetHyperlink then
	local issecretvalue = app.WOWAPI.issecretvalue
	setmetatable(NPCNameFromID, { __index = function(t, id)
		id = tonumber(id)
		-- Blizzard tries accessing ToDebugString on every table randomly because no one knows why
		if not id then return end

		if id > 0 then
			local saved = GetSavedNPCName(id)
			if saved then return saved end
			if IsWaitingToRetry(id) then return end
			local tooltipData = C_TooltipInfo_GetHyperlink(("unit:Creature-0-0-0-0-%d-0000000000"):format(id))
			if tooltipData then
				local title = tooltipData.lines[1].leftText
				if title and #tooltipData.lines > 2 then
					-- 12.0.5 began returning secrets for this text
					local leftText = tooltipData.lines[2].leftText
					if leftText
						and not issecretvalue(leftText)
						and not blacklisted[leftText]
					then
						if not SaveNPCTitle(id, leftText) then NPCTitlesFromID[id] = leftText end
					end
				end
				-- return a secret name but don't cache it for re-use
				if issecretvalue(title) then
					-- app.PrintDebug("returning secret name", title)
					return title
				end
				if not IsRetrievingData(title) then
					if not SaveNPCName(id, title) then t[id] = title end
					RetryNames[id] = nil
					FirstNameFailAt[id] = nil
					return title
				end
			end
			RetryNames[id] = RetryNames[id] + 1
			local firstFailAt = FirstNameFailAt[id]
			if not firstFailAt then
				firstFailAt = GetTime()
				FirstNameFailAt[id] = firstFailAt
			end
			if RetryNames[id] > MAX_RETRY or GetTime() - firstFailAt >= GIVE_UP_AFTER then
				t[id] = AUCTION_MAIL_ITEM_STACK:format("NPC", id)
				RetryNames[id] = 0
				FirstNameFailAt[id] = nil
				RetryNameAt[id] = nil
			else
				MarkNameFailed(id, RetryNames[id])
			end
		else
			return L.HEADER_NAMES[id]
		end
	end})
	app.AddEventHandler("OnCurrentMapIDChanged", function()
		-- Wipe failed name retrievals from cache if the player changes maps
		for id,count in pairs(RetryNames) do
			if count == 0 then
				NPCNameFromID[id] = nil
				RetryNames[id] = nil
			end
		end
	end)
else
	--- Hidden Retail tooltip used to retrieve and cache NPC names and titles.
	---@class ATTNPCHarvesterForRetail: GameTooltip
	local ATTCNPCHarvester = CreateFrame("GameTooltip", "ATTCNPCHarvester", UIParent, "GameTooltipTemplate")
	ATTCNPCHarvester.AllTheThingsIgnored = true;
	setmetatable(NPCNameFromID, { __index = function(t, id)
		id = id and tonumber(id)
		if not id then return end
		if id > 0 then
			local saved = GetSavedNPCName(id)
			if saved then return saved end
			if IsWaitingToRetry(id) then return end
			ATTCNPCHarvester:SetOwner(UIParent,"ANCHOR_NONE")
			ATTCNPCHarvester:SetHyperlink(("unit:Creature-0-0-0-0-%d-0000000000"):format(id))
			local title = ATTCNPCHarvesterTextLeft1:GetText()
			if title and ATTCNPCHarvester:NumLines() > 2 then
				local leftText = ATTCNPCHarvesterTextLeft2:GetText()
				if leftText and not blacklisted[leftText] then
					if not SaveNPCTitle(id, leftText) then NPCTitlesFromID[id] = leftText end
				end
			end
			ATTCNPCHarvester:Hide()
			if not IsRetrievingData(title) then
				if not SaveNPCName(id, title) then t[id] = title end
				return title
			end
			RetryNames[id] = RetryNames[id] + 1
			MarkNameFailed(id, RetryNames[id])
		else
			return L.HEADER_NAMES[id]
		end
	end})
end
-- Names which haven't loaded yet can be looked up again right away in a new zone
app.AddEventHandler("OnCurrentMapIDChanged", function()
	wipe(RetryNameAt)
	wipe(FirstNameFailAt)
end)
app.NPCNameFromID = NPCNameFromID
app.NPCTitlesFromID = NPCTitlesFromID
-- Forgets every saved NPC name and title, and the ones read this session, so they're looked up again
app.ClearSavedNPCNames = function()
	if SavedNPCNames then wipe(SavedNPCNames) end
	if SavedNPCTitles then wipe(SavedNPCTitles) end
	wipe(NPCNameFromID)
	wipe(NPCTitlesFromID)
end

-- NPC Lib
local CreateNPC
do
	local KEY = "npcID"
	local cache = app.CreateCache(KEY, "NPC")
	cache.DefaultFunctions.name = function(t)
		local _t, id = cache.GetCached(t)
		local name = NPCNameFromID[id]
		_t.name = name
		return name
	end
	CreateNPC = app.CreateClass("NPC", KEY, {
		name = function(t)
			return cache.GetCachedField(t, "name")
		end,
		title = function(t)
			return NPCTitlesFromID[t[KEY]]
		end,
		icon = function(t)
			return (t.parent and t.parent.headerID and t.parent.headerID == app.HeaderConstants.VENDORS and 133784) or app.GetRelativeDifficultyIcon(t)
		end,
		indicatorIcon = function(t)
			if app.ActiveVignettes.npc[t.npcID] then
				return app.asset("Interface_Ping")
			end
		end,
	},
	"WithQuest", {
		CACHE = function() return "Quests" end,
		-- A hidden quest can use up its account completion on another character.
		ImportFrom = "Quest",
		ImportFields = { "repeatable", "altcollected", "trackable", "saved", "isOneTimeQuestUnavailable", "OnSetVisibility" },
		CollectibleType = function() return "QuestsHidden" end,
		collectible = app.GlobalVariants.AndLockCriteria.collectible or app.CollectibleAsQuest,
		locked = app.GlobalVariants.AndLockCriteria.locked,
		collected = function(t)
			return app.TypicalCharacterCollected("Quests", t.questID)
		end,
	}, function(t) return t.questID end,
	"WithDualQuest", {
		ImportFrom = "NPCWithQuest",
		ImportFields = app.EmptyTable, -- this will soft-copy all fields from the ImportFrom class
		-- questID is sometimes a faction-based questID for a single NPC (i.e. BFA Warfront Rares), thanks Blizzard
		questID = function(t)
			local qa = t.questIDA
			local qh = t.questIDH
			if qa then
				if app.FactionID == Enum.FlightPathFaction.Horde then
					t.questID = qh
					t.otherFactionQuestID = qa
					return qh
				else
					t.questID = qa
					t.otherFactionQuestID = qh
					return qa
				end
			end
		end,
		otherFactionQuestID = function(t)
			local qa = t.questIDA
			local qh = t.questIDH
			if qa then
				if app.FactionID == Enum.FlightPathFaction.Horde then
					t.questID = qh
					t.otherFactionQuestID = qa
					return qa
				else
					t.questID = qa
					t.otherFactionQuestID = qh
					return qh
				end
			end
		end,
		-- use custom to track opposite faction questID collection in account/debug if the NPC is considered collectible
		customTotal = function(t)
			if app.MODE_DEBUG_OR_ACCOUNT and t.collectible then
				return 1
			end
		end,
		customProgress = function(t)
			return IsQuestFlaggedCompleted(t.otherFactionQuestID) and 1 or 0
		end,
	}, function(t) return t.questIDA or t.questIDH end)
end

-- Header Lib
local CreateCustomHeader
do
	local HeaderEventIDs = L.HEADER_EVENTS
	local KEY = "headerID"
	CreateCustomHeader = app.CreateClass("Header", KEY, {
		IsClassIsolated = true,
		name = function(t)
			return L.HEADER_NAMES[t[KEY]]
		end,
		icon = function(t)
			return L.HEADER_ICONS[t[KEY]] or app.asset("Category_Zones")
		end,
		description = function(t)
			return L.HEADER_DESCRIPTIONS[t[KEY]]
		end,
		lore = function(t)
			return L.HEADER_LORE[t[KEY]]
		end,
		-- the header's OnTooltip from createHeader (e.g. the Decor Storage of the Decor header)
		OnTooltip = function(t)
			return L.HEADER_TOOLTIPS[t[KEY]]
		end,
	},
	"WithQuest", {
		trackable = function(t)
			-- raw repeatable quests can't really be tracked since they immediately unflag
			return not rawget(t, "repeatable") and t.repeatable
		end,
		saved = function(t)
			return IsQuestFlaggedCompleted(t.questID)
		end,
		repeatable = function(t)
			return t.isDaily or t.isWeekly or t.isMonthly or t.isYearly
		end,
	}, (function(t) return t.questID end),
	"WithEvent", app.CloneDictionary(app.Modules.Events.Fields, {}), (function(t) return HeaderEventIDs[t[KEY]] end))
	app.CreateCustomHeader = CreateCustomHeader
end

app.CreateNPC = function(id, t)
	if id < 1 then
		print("HEY! USE app.CreateCustomHeader(", id, ") instead!");
		return CreateCustomHeader(id, t)
	else
		return CreateNPC(id, t)
	end
end

-- returns the input key unless it's blocked by being set to 0
local BlockedDisplayID = {
	[11686] = 0,	-- empty blue thing
	[16925] = 0,	-- nothing
	[16946] = 0,	-- nothing
	[21072] = 0,	-- empty blue thing
	[23767] = 0,	-- empty blue thing
	[24719] = 0,	-- nothing
	[27823] = 0,	-- empty blue thing
	[28016] = 0,	-- empty blue thing
	[52318] = 0,	-- generic bunny
	[54893] = 0,	-- nothing
	[56187] = 0,	-- generic bunny
	[64062] = 0,	-- generic bunny
	[110046] = 0,	-- nothing
	[111386] = 0,	-- nothing
	[112684] = 0,	-- nothing
	[129163] = 0,	-- nothing
	[143866] = 0,	-- nothing
}
local AllowedDisplayID = setmetatable({}, {
	__index = function(t, key)
		if BlockedDisplayID[key] then
			return false
		end
		-- app.PrintDebug("DisplayID",key)
		return key;
	end
});

local function GetDisplayID(data)
	-- don't create a displayID for groups with a sourceID/itemID/difficultyID/mapID
	if data.sourceID or data.difficultyID or data.mapID or data.itemID then return false end

	local npcID = data.npcID
	if npcID then return NPCDisplayIDFromID[npcID] end

	local qg = app.FirstID(data.qg, data.qgs)
	if qg then return NPCDisplayIDFromID[qg] end

	local providers = data.providers
	if providers and #providers > 0 then
		for _,v in ipairs(providers) do
			-- if one of the providers is an NPC, we should show its texture regardless of other providers
			if v[1] == "n" then
				return NPCDisplayIDFromID[v[2]]
			end
		end
	end
	return false
end

-- Determines an allowed DisplayID for the provided data group based on NPC data
-- or returns an existing displayID of the group
app.GetDisplayID = function(data)
	local id = data.displayID
	-- app.PrintDebug("old.displayID",id)
	if id ~= nil then return id end
	id = AllowedDisplayID[GetDisplayID(data)]
	-- app.PrintDebug("new.displayID",id)
	-- A temporary NPC fallback would mask the encounter's dynamic displayID
	-- when the guide model becomes available. Legacy NPCs still cache theirs.
	if not (data.journalEncounterID and data.key == "encounterID") then
		data.displayID = id
	end
	return id
end
