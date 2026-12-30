do
local app = select(2, ...);
local L = app.L;

-- App locals
local CollectionState = app.CollectionState
local Visibility = app.Visibility
---@type function,function,function,function,function
local AssignChildren, GetRelativeField, GetRelativeValue, SearchForField, GetRelativeByFunc =
	app.AssignChildren, app.GetRelativeField, app.GetRelativeValue, app.SearchForField, app.GetRelativeByFunc;
---@type function
local IsRetrieving = app.Modules.RetrievingData.IsRetrieving;
---@type function
local Search = app.SearchForObject

-- Global locals
---@type function,function,function,function,function,function,function,function,function,function,function,function,function,function
local ipairs, pairs, rawset, rawget, tinsert, math_floor, RETRIEVING_DATA, wipe, select, tonumber,type,unpack,tostring,next
	= ipairs, pairs, rawset, rawget, tinsert, math.floor, RETRIEVING_DATA, wipe, select, tonumber,type,unpack,tostring,next
---@type function
local debugprofilestop = debugprofilestop
---@type function,function
local C_QuestLog_GetAllCompletedQuestIDs, C_QuestLog_GetQuestObjectives = C_QuestLog.GetAllCompletedQuestIDs, C_QuestLog.GetQuestObjectives;
---@diagnostic disable-next-line: undefined-global
---@type function
local GetQuestLogIndexByID = C_QuestLog.GetLogIndexForQuestID or GetQuestLogIndexByID;
---@type function
local C_QuestLog_IsQuestFlaggedCompleted = C_QuestLog.IsQuestFlaggedCompleted;
---@type function
---@diagnostic disable-next-line: undefined-global
local C_QuestLog_ReadyForTurnIn = C_QuestLog.ReadyForTurnIn or IsQuestComplete;
---@type function
local C_QuestLog_IsOnQuest = C_QuestLog.IsOnQuest;
---@type function
local GetQuestLogRewardInfo
	= GetQuestLogRewardInfo;

-- WoW API Cache
---@type function
local GetSpellName = app.WOWAPI.GetSpellName;
---@type function
local GetSpellIcon = app.WOWAPI.GetSpellIcon;
---@type function
local GetQuestRewardCurrencies = app.WOWAPI.GetQuestRewardCurrencies;

-- Class locals
local LastQuestTurnedIn, MostRecentQuestTurnIns;
local DefaultQuestIcon = app.asset("Interface_Quest");
local DefaultWorldQuestIcon = app.asset("Interface_WorldQuest");
local RepeatableQuestIcon = app.asset("Interface_Questd");

-- Once-per-account quests have no entry until identified, then false until
-- ATT records the GUID of the character that completed the quest.
---@type table<integer, string|false>
local OneTimeQuests
--- Saved characters and the optional Warband scan used for quest lookups.
---@class ATTQuestCharacter: ATTAccountCharacter
---@field Quests? table<integer, integer>
---@field isWarbandCache? boolean
---@field ignored? boolean

---@type table<string, ATTQuestCharacter>
local ATTCharacterData
local AccountWideLockedQuestsCache = {}
local Runner = app.CreateRunner("quests")
-- Quest data requests are paced by time: each frame runs them until 1 ms has gone by. A request is a quick call, so a
-- frame fits many, and a list full of quests that aren't loaded yet gets its names in a few frames instead of seconds.
-- There's some limit to quest data checking that causes d/c (not entirely sure what or how much), so a frame still
-- runs at most 100 of them (formerly a fixed 10 a frame).
Runner.SetPerFrameDefault(100)
Runner.SetFrameBudget(1)

-- Quest Name Lib
---@type function,function
local GetTitleForQuestID, GetQuestTimeLeftMinutes;
---@type function
local C_QuestLog_GetTitleForQuestID = C_QuestLog.GetTitleForQuestID or C_QuestLog.GetQuestInfo;
if C_TaskQuest then
	GetQuestTimeLeftMinutes = C_TaskQuest.GetQuestTimeLeftMinutes;
	---@type function
	local C_TaskQuest_GetQuestInfoByQuestID = C_TaskQuest.GetQuestInfoByQuestID;
	if C_TaskQuest_GetQuestInfoByQuestID then
		GetTitleForQuestID = function(questID)
			return C_TaskQuest_GetQuestInfoByQuestID(questID) or C_QuestLog_GetTitleForQuestID(questID);
		end
	end
else
	GetQuestTimeLeftMinutes = function(questID) end;
	GetTitleForQuestID = C_QuestLog_GetTitleForQuestID;
end

-- Saved Quest Names
-- Quest names the server hands out are saved in AllTheThingsAD.QuestNames, so later sessions show them right away
-- instead of waiting on the server again (it only answers a few requests a frame). They're kept for one client
-- locale and game version (QuestNamesVersion): a new patch can rename quests, so it starts over then.
-- The settings can clear them (app.ClearSavedQuestNames).
-- A saved name is read straight from this table and not copied into the session's name tables: with tens of thousands
-- of quests, a second table entry per name adds up.
local SavedQuestNames
local issecretvalue = app.WOWAPI.issecretvalue
-- Returns true when the name is saved, so the caller doesn't need to keep it as well
local function SaveQuestName(questID, name)
	-- never save a secret name: check that first, before the name is compared or stored anywhere
	if not SavedQuestNames or issecretvalue(name) or type(name) ~= "string" or name == "" then return end
	SavedQuestNames[questID] = name
	return true
end
app.AddEventHandler("OnSavedVariablesAvailable", function()
	local savedData = app.LocalizeGlobalIfAllowed("AllTheThingsAD", true)
	local version = GetLocale() .. " " .. (GetBuildInfo())
	if savedData.QuestNamesVersion ~= version then
		savedData.QuestNames = nil
		savedData.QuestNamesVersion = version
	end
	SavedQuestNames = savedData.QuestNames
	if not SavedQuestNames then
		SavedQuestNames = {}
		savedData.QuestNames = SavedQuestNames
	end
end)
-- How many quest names are saved and roughly how many kB they take
app.GetSavedQuestNamesSize = function()
	local count, bytes = 0, 0
	if SavedQuestNames then
		for _,name in pairs(SavedQuestNames) do
			count = count + 1
			-- (a rough guess for the table entry and the string's header, on top of its text)
			bytes = bytes + 80 + #name
		end
	end
	return count, bytes / 1024
end

-- Load Quest Lib
---@type function,function,table
local RequestLoadQuestByID, ResetQuestName, QuestNameFromID;
-- Forgets the names read this session, so they're asked for again (see ClearSavedQuestNames)
local ForgetSessionQuestNames
-- Returns the name kept for this session, if there is one (see app.GetKnownQuestName)
local GetSessionQuestName
local RefreshQuestIDs = {}
local function QuestAsyncRefreshFunc(t)
	RefreshQuestIDs[t.questID] = t
	return true
end
---@type function
local C_QuestLog_RequestLoadQuestByID = C_QuestLog.RequestLoadQuestByID;
if C_QuestLog_RequestLoadQuestByID and pcall(app.RegisterEvent, app, "QUEST_DATA_LOAD_RESULT") then
	local QuestsRequested = {};
	local QuestsToPopulate = {};
	local QuestsWithCallbacks = {};
	local QuestsCallbackParams = {};

	local QuestNameFromServer = setmetatable({}, { __index = function(t, id)
		id = tonumber(id)
		if not id then return end
		-- if type(id) ~= "number" then
			-- as of 12.0.5 this is being triggered by internal Blizzard debugging method: debuglocals
			-- which is now directly attempting to access a 'ToDebugString' value on any local tables being printed...
			-- local msg = "QuestNameFromServer got non-number id: " .. tostring(id)
			-- app.PrintError(msg, "QuestNameFromServer")
			-- return
		-- end

		local name = GetTitleForQuestID(id);
		if not IsRetrieving(name) then
			if not SaveQuestName(id, name) then t[id] = name end
			return name
		end

		-- a name saved in an earlier session needs no request
		name = SavedQuestNames and SavedQuestNames[id]
		if name then return name end

		RequestLoadQuestByID(id)
	end});
	local QuestNameDefault = setmetatable({}, { __index = function(t, id)
		if not id or rawget(QuestNameFromServer, id) == nil then return end

		local name = "Quest #"..id.."*";
		t[id] = name;
		return name;
	end});
	QuestNameFromID = setmetatable(L.QUEST_NAMES, { __index = function(t, id)
		-- saved names come first: they aren't kept in QuestNameFromServer, which would ask the game each time
		local name = SavedQuestNames and SavedQuestNames[id]
		if name then return name end
		return QuestNameFromServer[id] or QuestNameDefault[id]
	end});
	ResetQuestName = function(questID)
		if SavedQuestNames then SavedQuestNames[questID] = nil end
		QuestNameFromServer[questID] = nil
		QuestNameDefault[questID] = nil
	end
	ForgetSessionQuestNames = function()
		wipe(QuestNameFromServer)
		wipe(QuestNameDefault)
	end
	GetSessionQuestName = function(questID)
		-- (false marks a quest the server has no name for)
		return rawget(QuestNameFromID, questID) or rawget(QuestNameFromServer, questID) or nil
	end

	-- ATT is hooked into the QUEST_DATA_LOAD_RESULT event, and some addons LOVE to request the existing quest data a bazillion times
	-- we can try our best to ignore IDs which have already successfully acquired a valid server name
	local ValidQuestDataLoads = {}

	-- Checks if we need to request Quest data from the Server, and returns whether the request is pending
	-- Passing in the data(table) will cause the data to have quest rewards populated once the data is retrieved
	-- Passing in a Callback Function for when the questID is returned from Server
	-- will be called with the QuestID and Success of the data lookup event. Additional params will be provided as a
	-- 3rd parameter table to the callback
	-- Quests waiting for their request to be sent: the newest go first, so what was just shown on screen loads before a
	-- long queue of older requests (which may no longer be shown). A quest that's asked for again while it waits goes
	-- back on top (it's pushed again; the older copy further down is skipped since it was sent by then).
	local PendingLoads, PendingLoadCount, QuestLoadPending, PendingQuestCount = {}, 0, {}, 0
	-- Each pending quest queues one Runner step, and each step sends the newest one still waiting
	local function SendNewestQuestLoad()
		while PendingLoadCount > 0 do
			local questID = PendingLoads[PendingLoadCount]
			PendingLoads[PendingLoadCount] = nil
			PendingLoadCount = PendingLoadCount - 1
			if QuestLoadPending[questID] then
				QuestLoadPending[questID] = nil
				PendingQuestCount = PendingQuestCount - 1
				-- nothing else waits: the rest of the stack is copies of quests sent already
				if PendingQuestCount == 0 then
					wipe(PendingLoads)
					PendingLoadCount = 0
				end
				-- one request per Runner step, so the Runner's frame budget paces them
				C_QuestLog_RequestLoadQuestByID(questID)
				return
			end
		end
	end
	local function QueueQuestLoad(questID)
		PendingLoadCount = PendingLoadCount + 1
		PendingLoads[PendingLoadCount] = questID
		if not QuestLoadPending[questID] then
			QuestLoadPending[questID] = true
			PendingQuestCount = PendingQuestCount + 1
			Runner.Run(SendNewestQuestLoad)
		end
	end

	RequestLoadQuestByID = function(questID, questObjectRef, ...)
		-- only allow requests once per questID until received
		if QuestsRequested[questID] then
			-- still waiting to be sent: move it to the front
			if QuestLoadPending[questID] then QueueQuestLoad(questID) end
			return
		end

		QuestsRequested[questID] = true;
		-- app.PrintDebug("RequestLoadQuestByID",questID,"Data/CB:",type(questObjectRef) == "table" and "Data" or "CB",...)
		if questObjectRef then
			if type(questObjectRef) == "table" then
				QuestsToPopulate[questID] = questObjectRef
			else
				QuestsWithCallbacks[questID] = questObjectRef
				if select("#", ...) > 0 then
					QuestsCallbackParams[questID] = {...}
				end
			end
		end

		-- since ATT is specifically requesting a questID, we will make sure not to ignore it in the event handler
		ValidQuestDataLoads[questID] = nil
		QueueQuestLoad(questID)
	end
	if app.Debugging then
		app.RequestLoadQuestByID = RequestLoadQuestByID
	end

	-- This event seems to fire synchronously from C_QuestLog.RequestLoadQuestByID if we already have the data
	app:RegisterFuncEvent("QUEST_DATA_LOAD_RESULT", function(questID, success)
		if ValidQuestDataLoads[questID] then return end
		-- app.PrintDebug("QUEST_DATA_LOAD_RESULT",questID,success)
		QuestsRequested[questID] = nil;

		-- Store the Quest title if successful, regardless of already being cached
		if success then
			-- Trigger a window refresh if any Quest becomes successful after already being cached as un-successful
			if rawget(QuestNameFromServer, questID) == false then
				QuestNameFromServer[questID] = nil
				app.PrintDebug("Fresh Quest Name!",questID,QuestNameFromServer[questID])
				app.UpdateRawID("questID", questID, app.DirectGroupRedraw)
			end
			ValidQuestDataLoads[questID] = true
		else
			-- this quest name cannot be populated by the server
			-- app.PrintDebug("No Server QuestData",questID)
			QuestNameFromServer[questID] = false;
		end
		app.ReshowGametooltip()

		-- see if this Quest is awaiting Reward population & Updates
		local questObject = QuestsToPopulate[questID];
		if questObject then
			QuestsToPopulate[questID] = nil;
			app.TryPopulateQuestRewards(questObject);
		end

		-- see if this quest has an object to refresh
		questObject = RefreshQuestIDs[questID]
		if questObject then
			RefreshQuestIDs[questID] = nil
			app.DirectGroupRedraw(questObject, true)
		end

		-- see if this Quest is awaiting a callback, call it with the questID and success from the server
		local questCallback = QuestsWithCallbacks[questID]
		if questCallback then
			QuestsWithCallbacks[questID] = nil
			local params = QuestsCallbackParams[questID]
			-- app.PrintDebug("Run:Callback",questID,success,params)
			if params then
				QuestsCallbackParams[questID] = nil
				Runner.Run(questCallback, questID, success, params)
			else
				Runner.Run(questCallback, questID, success)
			end
		end
	end)
else
	local QuestRetries = setmetatable({}, { __index = function(t, questID)
		RequestLoadQuestByID(questID);
		rawset(t, questID, 0);
		return 0;
	end });
	QuestNameFromID = setmetatable(L.QUEST_NAMES, { __index = function(t, questID)
		-- a saved name needs no request or retries
		local title = SavedQuestNames and SavedQuestNames[questID]
		if title then return title end
		title = GetTitleForQuestID(questID);
		if IsRetrieving(title) then
			local retries = QuestRetries[questID];
			if retries > 120 then
				title = "Quest #" .. questID .. "*";
				rawset(QuestRetries, questID, nil);
				rawset(t, questID, title);
				return title;
			else
				rawset(QuestRetries, questID, retries + 1);
			end
		else
			rawset(QuestRetries, questID, nil);
			if not SaveQuestName(questID, title) then rawset(t, questID, title); end
			return title;
		end
	end });
	ResetQuestName = function(questID)
		if SavedQuestNames then SavedQuestNames[questID] = nil end
		rawset(QuestNameFromID, questID, nil);
	end
	GetSessionQuestName = function(questID)
		local name = rawget(QuestNameFromID, questID)
		-- (the placeholder of a quest whose name never loaded is no name)
		if name and not issecretvalue(name) and name ~= "Quest #" .. questID .. "*" then return name end
	end
	-- (QuestNameFromID is the locale's QUEST_NAMES table here, so only the saved names get cleared)
	RequestLoadQuestByID = function(questID, questObjectRef, ...)
		-- Function not available in this environment. :(
		-- need to support callback attempts anyway by just immediately calling on the Runner
		if questObjectRef and type(questObjectRef) == "function" then
			if select("#", ...) > 0 then
				Runner.Run(questObjectRef, questID, nil, {...})
			else
				Runner.Run(questObjectRef, questID)
			end
		end
	end
end

-- Forgets every saved quest name; they're saved again as the server hands them out
app.ClearSavedQuestNames = function()
	if SavedQuestNames then wipe(SavedQuestNames) end
	if ForgetSessionQuestNames then ForgetSessionQuestNames() end
end

-- Returns the name of the quest if ATT already has it (from its own data, saved, or kept for this session). It never
-- asks the game, so nothing is requested from the server however many quests are checked: for code and other addons
-- which go through many quests that aren't on screen. Reading a quest's name or text does ask, see QuestNameFromID.
app.GetKnownQuestName = function(questID)
	questID = tonumber(questID)
	if not questID then return end
	local name = (SavedQuestNames and SavedQuestNames[questID]) or GetSessionQuestName(questID)
	if name and not issecretvalue(name) then return name end
end

-- Quest Log Info
local C_QuestLog_GetInfo, GetQuestFrequency = C_QuestLog.GetInfo, nil;
if C_QuestLog_GetInfo then
	GetQuestFrequency = function(questID)
		local questLogIndex = GetQuestLogIndexByID(questID);
		if questLogIndex and questLogIndex > 0 then
			local info = C_QuestLog_GetInfo(questLogIndex);
			if info then return (info.frequency == 1 and "(D)") or (info.frequency == 2 and "(W)"); end
		end
	end
else
	---@diagnostic disable-next-line: undefined-global
	local GetQuestLogTitle = GetQuestLogTitle;
	GetQuestFrequency = function(questID)
		local questLogIndex = GetQuestLogIndexByID(questID);
		if questLogIndex and questLogIndex > 0 then
			local frequency = select(7, GetQuestLogTitle(questLogIndex))
			if frequency then return (frequency == 2 and "(D)") or (frequency == 3 and "(W)") or ""; end
		end
		return "";
	end
end
local C_QuestLog_IsComplete = C_QuestLog.IsComplete;
if not C_QuestLog_IsComplete then
	---@diagnostic disable-next-line: undefined-global
	local GetQuestLogTitle = GetQuestLogTitle;
	C_QuestLog_IsComplete = function(questID)
		local questLogIndex = GetQuestLogIndexByID(questID);
		if questLogIndex and questLogIndex > 0 then
			return select(6, GetQuestLogTitle(questLogIndex));
		end
		return false;
	end
end

local GetQuestLogQuestText = GetQuestLogQuestText;
local GetQuestLogSelection, SelectQuestLogEntry = GetQuestLogSelection, SelectQuestLogEntry;
local function GetQuestLogText(questID)
	if not GetQuestLogQuestText then return end
	local questLogIndex = GetQuestLogIndexByID(questID);
	if not questLogIndex or questLogIndex < 1 then return end
	-- Modern clients and Forever use indexed text even if compatibility globals exist.
	if not app.IsClassic or not GetQuestLogSelection or not SelectQuestLogEntry then
		return GetQuestLogQuestText(questLogIndex);
	end

	local previousSelection = GetQuestLogSelection() or 0;
	if previousSelection == questLogIndex then
		return GetQuestLogQuestText();
	end
	local success, lore, objective = pcall(function()
		SelectQuestLogEntry(questLogIndex);
		return GetQuestLogQuestText();
	end);
	local restored, restoreError = pcall(SelectQuestLogEntry, previousSelection);
	if not success then error(lore, 0) end
	if not restored then error(restoreError, 0) end
	return lore, objective;
end

-- Quest Links
local GetQuestLink = GetQuestLink;
local PlainQuestLinkFormat = "[[%d] %s (%d)]"
local function GetQuestLinkForObject(t)
	local questID = t.questID;
	if questID then
		if app.IsForever then
			return ("|cffffff00|Hquest:%d:0|h[%s]|h|r"):format(questID, t.name or t.hash)
		else
			return GetQuestLink(questID) or PlainQuestLinkFormat:format(app.Level, t.name or t.hash, questID)
		end
	end
end

-- Quest Completion Lib
local PrintQuestInfo
local DoQuestPrints
local IgnoreErrorQuests = {}
do
	app.AddEventHandler("Settings.OnSet", function(container, key, value)
		if container == "Tooltips" and key == "Report:CompletedQuests" then
			DoQuestPrints = value or nil
		end
	end)
	app.AddEventHandler("OnReady", function()
		DoQuestPrints = app.Settings:GetTooltipSetting("Report:CompletedQuests")
	end)
end
local function PrintQuestInfoCallback(questID, success, params)
	-- app.PrintDebug("PrintQuestInfoCallback",questID,success,params and unpack(params))
	-- this quest has no server name, but maybe it's linked to something else with a name, so let's check that instead
	if not success then
		local ref = Search("questID", questID, "field")
		if ref then
			if IsRetrieving(ref.name, true) and ref.CanRetry then
				-- app.PrintDebug("Retry for quest name from ref",app:SearchLink(ref),questID)
				Runner.Run(PrintQuestInfoCallback, questID, success, params)
				return
			end
		end
	end
	if params then
		PrintQuestInfo(questID, unpack(params))
	else
		PrintQuestInfo(questID)
	end
end
local function PrintQuestInfoViaCallback(questID, new)
	if not DoQuestPrints then return end
	-- Users can manually set certain QuestIDs to be ignored because Blizzard decides to toggle them on and off constantly forever
	if IgnoreErrorQuests[questID] then return end
	-- app.PrintDebug("PrintQuestInfoViaCallback",questID,new)
	RequestLoadQuestByID(questID, PrintQuestInfoCallback, new)
end
local DirtyQuests = {}
local CACHE = "Quests"
app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData, characterData)
	if not currentCharacter[CACHE] then currentCharacter[CACHE] = {} end
	if not accountWideData[CACHE] then accountWideData[CACHE] = {} end
	if not currentCharacter.PriorQuests then currentCharacter.PriorQuests = {} end
	if not accountWideData.OneTimeQuests then accountWideData.OneTimeQuests = {} end

	-- Shared credit belongs only in the account cache.
	local currentQuestsCache = currentCharacter[CACHE]
	for questID,completion in pairs(currentQuestsCache) do
		if completion == CollectionState.CollectedByAnyCharacter then currentQuestsCache[questID] = nil end
	end

	ATTCharacterData = characterData;
	OneTimeQuests = accountWideData.OneTimeQuests
	local userignored = accountWideData.IGNORE_QUEST_PRINT
	-- add user ignored to the list if any, don't save our hardcoded quests for everyone...
	if userignored then
		for i,questID in pairs(userignored) do
			if questID == 1 then
				IgnoreErrorQuests[i] = 1;
			else
				IgnoreErrorQuests[questID] = 1;
			end
		end
		-- a bunch of bad data got contaminated into literally everyones saved vars... so let's clean it
		if IgnoreErrorQuests[7171] or IgnoreErrorQuests[8706] or IgnoreErrorQuests[10759]
		or userignored[7171] or userignored[8706] or userignored[10759] then
			accountWideData.IGNORE_QUEST_PRINT = {}
			app.CallbackHandlers.DelayedCallback(app.print, 10, "Wiped 'ATTAccountWideData.IGNORE_QUEST_PRINT' Saved Variable table due to bad data!")
		end
	end
	-- Allows a user to use /att ignore-quest-print ### ### ### ### ...
	-- to manually add to IGNORE_QUEST_PRINT without needing to run scripts or modify saved variables
	app.ChatCommands.Add("ignore-quest-print", function(args)
		if not userignored then
			userignored = {}
			accountWideData.IGNORE_QUEST_PRINT = userignored
		end
		local questID
		for i=1,#args do
			questID = tonumber(args[i])
			if not questID then
				app.print("Unable to add a questID to ignore",args[i])
			else
				if not app.contains(userignored, questID) then
					userignored[#userignored + 1] = questID
				end
				IgnoreErrorQuests[questID] = 1
				app.print("Ignoring Quest Chat output for",questID,app:SearchLink(Search("questID",questID,"field")))
			end
		end
		return true
	end, {
		Category = "Maintenance",
		"Usage : /att ignore-quest-print questID1 [questID2] [questID3] ...",
		"Example : /att ignore-quest-print 12345",
		"          Will ignore Quest 12345 flagging from being reported in chat"
	})
	app.ChatCommands.Add("allow-quest-print", function(args)
		if not userignored then
			userignored = {}
			accountWideData.IGNORE_QUEST_PRINT = userignored
		end
		local questID
		for i=1,#args do
			questID = tonumber(args[i])
			if not questID then
				app.print("Unable to add a questID to allow",args[i])
			else
				tremove(userignored, app.indexOf(userignored, questID))
				IgnoreErrorQuests[questID] = nil
				app.print("Allowing Quest Chat output for",questID,app:SearchLink(Search("questID",questID,"field")))
			end
		end
		return true
	end, {
		Category = "Maintenance",
		"Usage : /att allow-quest-print questID1 [questID2] [questID3] ...",
		"Example : /att allow-quest-print 12345",
		"          Will allow Quest 12345 flagging to be reported in chat"
	})
end)
local CacheQuestsByScope, CacheQuestByScope
local FirstRefresh = true
if app.AccountWideQuestsDB and next(app.AccountWideQuestsDB) ~= nil then
	local AccountWide = app.AccountWideQuestsDB
	local acctQuests = {}
	local charQuests = {}
	CacheQuestsByScope = function(quests, flag, manyQuests)
		wipe(acctQuests)
		wipe(charQuests)
		flag = flag and 1 or nil
		-- incoming quests variable is actually meant to be preserved for character state
		-- so build 2 tables instead of clearing keys
		for questID in pairs(quests) do
			if AccountWide[questID] then
				acctQuests[questID] = true
			else
				charQuests[questID] = true
			end
		end
		if not FirstRefresh and not manyQuests then
			-- app.PrintDebug("CacheQuestsByScope:Repeat")
			---@type function
			local SetThingCollected = app.SetThingCollected
			for questID in pairs(acctQuests) do
				SetThingCollected("questID", questID, true, flag)
			end
			for questID in pairs(charQuests) do
				SetThingCollected("questID", questID, false, flag)
			end
		end
		-- app.PrintTable(acctQuests)
		-- app.PrintDebug("CHAR")
		-- app.PrintTable(charQuests)
		app.SetBatchAccountCached(CACHE, acctQuests, flag)
		-- account quests are wiped from character cache
		-- TODO: repeatable account-wide quests are not currently handled if they are now unflagged
		-- determine what to do with those to maintain best history and accuracy, perhaps in sync
		app.SetBatchCached(CACHE, acctQuests)
		app.SetBatchCached(CACHE, charQuests, flag)
	end
	CacheQuestByScope = function(questID, flag)
		flag = flag and 1 or nil
		if AccountWide[questID] then
			app.SetThingCollected("questID",questID,true,flag)
			-- account quests are wiped from character cache
			app.SetCached(CACHE, questID)
		else
			app.SetThingCollected("questID",questID,false,flag)
		end
	end
else
	CacheQuestsByScope = function(quests, flag, manyQuests)
		flag = flag and 1 or nil
		-- first refresh or many Quests is simply caching
		if not FirstRefresh and not manyQuests then
			---@type function
			local SetThingCollected = app.SetThingCollected
			-- repeat refresh assumes direct collection
			for questID in pairs(quests) do
				SetThingCollected("questID", questID, false, flag)
			end
		end
		app.SetBatchCached(CACHE, quests, flag)
	end
	CacheQuestByScope = function(questID, flag)
		flag = flag and 1 or nil
		app.SetThingCollected("questID",questID,false,flag)
	end
end
local function SyncDirtyQuests()
	-- app.PrintDebug("SyncDirtyQuests",#DirtyQuests)
	if #DirtyQuests > 0 then
		app.UpdateRawIDs("questID", DirtyQuests)
		app.wipearray(DirtyQuests)
	end
end
local BatchRefresh
-- We can't track unflagged quests with a single meta-table unless we double-assign keys... that's a bit silly
-- when we can have the original method of using 'CompletedQuests' as a pass-thru to the Raw data
local RawQuests = {};
local CompletedQuests = setmetatable({}, {
	__index = function(t, questID)
		if RawQuests[questID] then return true end
		if C_QuestLog_IsQuestFlaggedCompleted(questID) then
			t[questID] = true;
			return true;
		end
		return false;
	end,
	__newindex = function(t, questID, state)
		if not questID then return end
		if state then
			if RawQuests[questID] then return end

			RawQuests[questID] = state
			PrintQuestInfoViaCallback(questID)
		else
			RawQuests[questID] = nil
			PrintQuestInfoViaCallback(questID, false)
		end
		DirtyQuests[#DirtyQuests + 1] = questID
		-- Way too much overhead to assume this should be done every time a key is changed
		if not BatchRefresh then
			CacheQuestByScope(questID, state)
			app.CallbackHandlers.DelayedCallback(SyncDirtyQuests, 0.5)
		end
	end
});
local function IsQuestFlaggedCompleted(questID)
	return questID and CompletedQuests[questID];
end
local OtherCharacterCompletedQuests = setmetatable({}, {
	__index = function(t,key)
		local charquests
		for _,character in next,ATTCharacterData do
			-- the Warband Cache only counts when the player chose to count it
			charquests = not (character.isWarbandCache and character.ignored) and character.Quests
			if charquests and charquests[key] then
				t[key] = true
				return true
			end
		end
		t[key] = false
		-- app.PrintDebug("AnyCharacterCompletedQuests=false",key)
	end
})
-- the Warband Cache can change which quests other 'characters' have completed
app.WipeOtherCharacterCompletedQuests = function() wipe(OtherCharacterCompletedQuests) end
local IsPartySyncActive = false;
local CollectibleAsQuest = function(t)
	-- consolidated representation of whether a Thing can be collectible via QuestID
	local questID = t.questID
	-- must have a questID associated
	if not questID then return end
	-- Quest collectible type is being collected
	-- TODO: will probably need to split this method into separate types
	-- and use in separate Quest types...
	-- but really need a revision of the Variant/Subclass logic to make this
	-- viable and not chaos like it is becoming
	local Settings = app.Settings
	if not Settings.Collectibles[t.CollectibleType or "Quests"] then return end
	-- must not be repeatable
	if not t.repeatable then
		-- collectible by any character
		if Settings.AccountWide.Quests then return true end
		-- or not OTQ or is OTQ not yet known to be completed by any character, or is OTQ completed by this character
		local otq = OneTimeQuests[questID]
		if not otq or otq == app.GUID then return true end
	end
	-- If it is an active quest with an associated item/cost
	-- TODO: add t.requiredForQuestID
	return (t.cost or t.itemID) and C_QuestLog_IsOnQuest(questID)	-- sometimes this causes repeatable quests with a cost to show as 'collected' in chat
end

-- Returns whether a locked quest is actually in a state where it should be considered collectible given possible completion
local function QuestRemainsCollectibleAsLocked(questID, DisablePartySync)
	local onetime = OneTimeQuests[questID]
	local awlocked = AccountWideLockedQuestsCache[questID]
	-- not one-time quest so it remains collectible if not locked account-wide and not disable party sync or has valid collection state
	if onetime == nil then
		return
			(not awlocked and not DisablePartySync)
			or
			(
				-- this character specifically completed it
				CompletedQuests[questID]
				or
				(
					-- collectible by any character
					app.Settings.AccountWide.Quests
					and
					-- another character completed it
					OtherCharacterCompletedQuests[questID]
				)
			)
	end

	-- incomplete/uncached one-time quest, remains collectible if not locked account-wide and not disable party sync
	if not onetime then return not awlocked and not DisablePartySync end

	-- onetime collected on a character
	return
		-- collectible by any character
		app.Settings.AccountWide.Quests
		or
		-- one-time quest collected as this character
		onetime == app.GUID
end
local function CollectibleAsLocked(t, locked)
	local questID = t.questID
	return
	-- Collecting Locked Quests
	app.Settings.Collectibles.QuestsLocked
	-- not able to access quest on current character
	and (locked or t.locked)
	-- not a repeatable quest
	and not t.repeatable
	and QuestRemainsCollectibleAsLocked(questID, t.DisablePartySync)
end
local function CollectibleAsQuestOrAsLocked(t)
	local locked = t.locked
	return (not locked and CollectibleAsQuest(t)) or CollectibleAsLocked(t, locked);
end
local function CollectibleAsReputationQuest(t)
	if app.Settings.Collectibles.Quests then
		return app.Settings.Collectibles.Reputations or CollectibleAsQuest(t);
	end
end
-- Returns whether the provided Quest group is expected to be available to the current character or another character when in debug/account mode
app.IsQuestAvailable = function(t)
	local questID = t.questID
	return
	-- must have a questID associated
	questID
	and
	(
		-- Non-Locked Repeatable quests cannot ever 'really' be completed, though sometimes their saved state persists
		-- until manually started via an Item
		(
			rawget(t, "repeatable")
			and
			not t.locked
		)
		or
		(
			-- not already completed by current character
			not CompletedQuests[questID]
			and
			-- and not OTQ or is OTQ not yet known to be completed by any character
			not OneTimeQuests[questID]
			and
			(
				-- able to access quest on current character
				not t.locked
				or
				(
					-- debug/account mode
					app.MODE_DEBUG_OR_ACCOUNT
					and
					-- Not Locked by a OPA/AW Quest (to access via another Character)
					not AccountWideLockedQuestsCache[questID]
				)
			)
		)
	)
end

-- NOTE: If Party Sync is supported, this will be replaced!
local IsQuestSaved = IsQuestFlaggedCompleted
local function GetQuestIndicator(t)
	local questID = t.questID;
	if questID then
		if C_QuestLog_IsOnQuest(questID) then
			return app.asset((C_QuestLog_ReadyForTurnIn(questID) and "Interface_Questin") or "Interface_Questin_grey");
		-- This is not how I want this handled. (Use a subclass!)
		-- One Time Quests aren't really a good sub-class candidate.
		-- they're any other type of Quest sub-class, but with an additional constraint
		-- I really don't want to duplicate every Quest class with a OTQ indicator variant.
		-- I don't see anyway to utilize the current base Class functionality to handle this requirement
		elseif OneTimeQuests[questID] ~= nil then
			return app.asset("Interface_Quest_Arrow");
		end
		local timeRemaining = t.timeRemaining
		if timeRemaining then
			return app.asset("Interface_Questin_grey")
		end
	end
end

-- Quest Debugging and Reporting
local function GenerateSourceQuestString(quest)
	-- Generate a simple sourcequest completion string for a questRef
	if quest then
		if type(quest) == "string" or type(quest) == "number" then
			quest = Search("questID",tonumber(quest),"field");
		end
	end
	if quest then
		if quest.missingReqs or quest.prereqs then
			local info = {};
			for sq,c in pairs(quest.prereqs) do
				info[#info+1] = sq
				info[#info+1] = c
			end
			return app.TableConcat(info, nil, nil, ":");
		elseif quest.sourceQuest or quest.sourceQuests then
			local info = {};
			for _,sq in app.EachID(quest.sourceQuest, quest.sourceQuests) do
				info[#info+1] = sq
				info[#info+1] = IsQuestFlaggedCompleted(sq) and "1" or "0"
			end
			return app.TableConcat(info, nil, nil, ":");
		end
	end
	return "?";
end
-- Remembers who offered the quest in the most recent quest dialog, so that quest reports can name the quest giver
local LastQuestDialog = {}
local QuestGiverTypePrefixes = { Creature = "n", Vehicle = "n", GameObject = "o", Player = "player" }
app.AddEventRegistration("QUEST_DETAIL", function(questStartItemID)
	local questID = GetQuestID()
	if not questID or questID == 0 then return end
	local giver
	if type(questStartItemID) == "number" and questStartItemID > 0 then
		giver = "i:"..questStartItemID
	else
		local issecretvalue = app.WOWAPI.issecretvalue
		local unit = UnitExists("questnpc") and "questnpc" or "npc"
		local guid = UnitGUID(unit)
		if guid and not issecretvalue(guid) then
			local guidtype, _, _, _, _, id = ("-"):split(guid)
			local prefix = QuestGiverTypePrefixes[guidtype]
			if prefix == "player" then
				giver = "shared by a player"
			elseif prefix and tonumber(id) then
				giver = prefix..":"..id
				local name = UnitName(unit)
				if name and not issecretvalue(name) then
					giver = giver.." "..name
				end
			end
		end
	end
	LastQuestDialog.questID = questID
	LastQuestDialog.giver = giver
end)
local function BuildDiscordQuestInfoTable(id, infoText, questChange, questRef, checks)
	-- Builds a table to be used in the SetupReportDialog to display text which is copied into Discord for player reports
	local info = {
		reason=infoText,
		questChange=questChange,
		OBJREF=questRef,
	};
	if checks then
		for k,v in pairs(checks) do
			info["Check-"..k]=v
		end
	end
	info.sq = GenerateSourceQuestString(questRef or id)
	-- include the quest giver when the quest was just viewed or accepted through a quest dialog
	if questChange ~= "completed" and LastQuestDialog.giver and LastQuestDialog.questID == id then
		info.giver = LastQuestDialog.giver
	end
	return info;
end
local function SearchForQuestData(questID)
	-- Retail: This is too fine grained and ignores altQuests, which are perfectly valid.
	local questRef = Search("questID", questID, "field");
	if not questRef then
		-- This should find altQuests.
		local searchResults = SearchForField("questID", questID);
		if searchResults and #searchResults > 0 then
			return searchResults[1];
		end
	end
	return questRef;
end
PrintQuestInfo = function(questID, new)
	if not DoQuestPrints then return end
	-- Users can manually set certain QuestIDs to be ignored because Blizzard decides to toggle them on and off constantly forever
	if IgnoreErrorQuests[questID] then return end

	local text
	local questChange = (new == true and "accepted") or (new == false and "unflagged") or "completed";
	local questRef = SearchForQuestData(questID)
	if questRef then

		local nyi = GetRelativeField(questRef, "u", 1)
		local unsorted = GetRelativeValue(questRef, "_unsorted") or nyi

		-- if user is allowing reporting of Sourced quests (true = don't report Sourced)
		if not unsorted and app.Settings:GetTooltipSetting("Report:UnsortedQuests") then
			return true;
		end

		local nmr = questRef.nmr
		local nmc = questRef.nmc
		local hqt = GetRelativeValue(questRef, "_hqt")

		-- Quest can be linked to all sorts of things...
		text = questRef.name or hqt and UNKNOWN or QuestNameFromID[questID]
		if IsRetrieving(text, true) then
			text = UNKNOWN
		end
		text = text .. " (" .. questID .. ")"
		if nmc then text = text .. "[C]"; end
		if nmr then text = text .. "[R]"; end
		-- only check to report when accepting a quest, quests flag complete all the time without being filtered
		-- contributor quest info is checked when viewed so no need to check after accepting as well
		if new == true and (not app.Contributor or app.Modules.Contributor.LastQUEST_DETAIL ~= questID) then
			app.CheckInaccurateQuestInfo(questRef, questChange);
		end

		-- give a chat output if the user has just interacted with a quest flagged as NYI
		if nyi then
			-- Report the output
			app.Modules.Contributor.AddReportData(
				"Quest",
				questID,
				BuildDiscordQuestInfoTable(questID, "nyi-quest", questChange, questRef),
				"Quest "..questChange.." "..text.." [NYI] ATT "..app.Version)
			return
		end

		-- give a chat output if the user has just interacted with a quest flagged as Unsorted
		if unsorted then
			-- Report the output
			app.Modules.Contributor.AddReportData(
				"Quest",
				questID,
				BuildDiscordQuestInfoTable(questID, "unsorted-quest", questChange, questRef),
				"Quest "..questChange.." "..text.." [UNS] ATT "..app.Version)
			return
		end

		-- tack on an 'HQT' tag if ATT thinks this QuestID is a Hidden Quest Trigger
		-- (sometimes 'real' quests are triggered complete when other 'real' quests are turned in and contribs may consider them HQT if not yet sourced
		-- so when a quest flagged as HQT is accepted/completed directly, it will be more noticeable when it is incorrectly sourced
		if hqt then
			text = app:Linkify(text .. " [HQT]", app.Colors.ChatLinkHQT, "search:questID:" .. questID);
		else
			text = app:Linkify(text, app.Colors.ChatLink, "search:questID:" .. questID);
		end
		app.print("Quest", questChange, text, GetQuestFrequency(questID) or "");
	else
		text = (QuestNameFromID[questID] or UNKNOWN) .. " (" .. questID .. ")";

		-- Report the output
		app.Modules.Contributor.AddReportData(
			"Quest",
			questID,
			BuildDiscordQuestInfoTable(questID, "missing-quest", questChange),
			"Quest "..questChange.." "..text.." (Not in ATT "..app.Version..")"..(GetQuestFrequency(questID) or ""))
	end
end
local function NotInGame(ref)
	return not app.Modules.Filter.Filters.InGame(ref)
end
app.CheckInaccurateQuestInfo = function(questRef, questChange, forceShow)
	-- Checks a given quest reference against the current character info to see if something is inaccurate
	-- accepted quests from old removed items shouldn't trigger a notification to report as inaccurate, non-removed items should still validate
	if questRef and questRef.questID and (not questRef.itemID or not questRef.u) then
		local id = questRef.questID;
		local completed = app.CurrentCharacter.Quests[id];
		-- expectations for accurate quest data
		-- meets current character filters
		local filter = app.CurrentCharacterFilters(questRef);
		-- is marked as in the game
		-- This now checks recursively outwards to ensure that an in-game quest isn't buried inside a removed header
		local inGame = not GetRelativeByFunc(questRef, NotInGame)
		-- repeatable or not previously completed or the accepted quest was immediately completed prior to the check, or character in party sync
		local incomplete = (questRef.repeatable or not completed or LastQuestTurnedIn == completed or IsPartySyncActive) or app.IsClassic;
		-- not missing pre-requisites
		local metPrereq = not questRef.missingReqs;
		-- a real quest type
		local questType = questRef.__type
		local realQuest = questType:sub(1,5) == "Quest" or questType == "EncounterWithQuest"
		-- Profession skill check: verify current character's profession skills meet requirements
		local metSkill = true;
		local requireSkill = questRef.requireSkill;
		if requireSkill then
			if app.IsRetail or app.IsForever then
				-- Retail uses Professions table (professionID -> boolean known)
				metSkill = app.CurrentCharacter.Professions and app.CurrentCharacter.Professions[requireSkill];
			else
				-- Classic uses ActiveSkills table (spellID -> {skillRank, skillMaxRank})
				local skills = app.CurrentCharacter.ActiveSkills and app.CurrentCharacter.ActiveSkills[requireSkill];
				if skills then
					local learnedAt = questRef.learnedAt;
					if learnedAt then
						metSkill = skills[1] >= learnedAt;
					else
						metSkill = true;
					end
				else
					metSkill = false;
				end
			end
		end
		-- app.PrintDebug("CheckInaccurateQuestInfo",questRef.questID,questChange,filter,inGame,incomplete,metPrereq,questType:sub(1,5),realQuest)
		if forceShow or not (
			filter
			and inGame
			and incomplete
			and metPrereq
			and metSkill
			and realQuest
			-- debugging, show link for any accepted quest
			-- and false
			)
		then
			local checks = {
				Filter = filter and true or false,
				InGame = inGame and true or false,
				Incomplete = incomplete and true or false,
				PreReq = metPrereq and true or false,
				Skill = metSkill and true or false,
				RealQuest = realQuest and true or false,
			};
			app.Modules.Contributor.AddReportData(
				"Quest",
				id,
				BuildDiscordQuestInfoTable(id, "inaccurate-quest", questChange, questRef, checks),
				L.REPORT_INACCURATE_QUEST)
		end
	end
end
if app.Debugging then
	-- testing
	-- missing quest /run ATTC.PrintQuestInfo(99999)
	-- NYI quest /run ATTC.PrintQuestInfo(28902)
	-- UNS quest /run ATTC.PrintQuestInfo(24444)
	-- HQT quest /run ATTC.PrintQuestInfo(49813)
	-- REG quest /run ATTC.PrintQuestInfo(83083)
	app.PrintQuestInfo = PrintQuestInfoViaCallback
	-- /run ATTC.CheckQuestInfo(12345,1)
	app.CheckQuestInfo = function(questID, isTest)
		app.CheckInaccurateQuestInfo(Search("questID",questID), "test-show", isTest)
	end
end

-- This functions differently depending on C_QuestLog_GetAllCompletedQuestIDs existence,
-- but in both cases it makes updates to CompletedQuests and should handle ATT cache updates
-- DirtyQuests may be modified after execution wherein further updates can be performed on the changed questID's
local QueryCompletedQuests
local Register_CRITERIA_UPDATE = app.EmptyFunction
app.AddEventHandler("OnReady", function()
	Register_CRITERIA_UPDATE = function()
		app:RegisterEvent("CRITERIA_UPDATE");
	end
end)
local function RefreshQuestCompletionState(questID)
	-- app.PrintDebug("RefreshQuestCompletionState",questID)
	if questID then
		questID = tonumber(questID) or questID;
		CompletedQuests[questID] = true;
	else
		-- Batch processing will ignore all the per-instance collection etc. built into CompletedQuests
		-- because that is a huge overhead. Instead capture the values and assign them all at once
		-- Debug: '/run AllTheThings.QuestSweepTiming = true' prints how long each sweep takes
		local started = app.QuestSweepTiming and debugprofilestop()
		QueryCompletedQuests();
		if started then
			app.print(("Quest sweep: %.2f ms"):format(debugprofilestop() - started))
		end
	end

	Register_CRITERIA_UPDATE()
	-- app.PrintDebugPrior("RefreshedQuestCompletionState")
end
-- A sweep is one C_QuestLog.GetAllCompletedQuestIDs call, a fixed cost (about 2.6 ms measured on a fast machine,
-- with 1,200 or 9,700 completed quests alike) which is nearly the whole sweep. Looting triggers one, and Retail's
-- CRITERIA_UPDATE (distance travelled, ...) asks for one about every second. Sweeps are kept this many seconds apart:
-- triggers inside the cooldown fold into one sweep at its end, so every change is still found, a little later
-- (see CallbackThrottled: the first sweep comes 1 second after a trigger, or when combat ends).
local SWEEP_COOLDOWN = 3
local CallbackThrottled = app.CallbackHandlers.CallbackThrottled
local RefreshAllQuestInfo = function()
	app:UnregisterEvent("CRITERIA_UPDATE");
	CallbackThrottled(RefreshQuestCompletionState, 1, SWEEP_COOLDOWN)
end
local RefreshQuestInfo = function(questID)
	app:UnregisterEvent("CRITERIA_UPDATE");
	-- app.PrintDebug("RefreshQuestInfo",questID)
	if questID then
		RefreshQuestCompletionState(questID);
	else
		RefreshAllQuestInfo();
	end
end
if C_QuestLog_GetAllCompletedQuestIDs then
	local MAX = math.huge;
	local UnflaggedQuests = {}
	local FlaggedQuests = {}
	local CompleteQuestSequence = {};
	local IgnoredUnflagTypes = {
		ItemWithQuest = true,
	}
	QueryCompletedQuests = function()
		BatchRefresh = true
		local freshCompletes = C_QuestLog_GetAllCompletedQuestIDs();
		-- sometimes Blizz pretends that 0 Quests are completed. How silly of them!
		if not freshCompletes or #freshCompletes == 0 then
			return;
		end
		-- app.PrintDebug("QCQ",#freshCompletes,#CompleteQuestSequence,FirstRefresh)
		local oldReportSetting = DoQuestPrints
		-- check if Blizzard is being dumb / should we print a summary instead of individual lines
		local questDiff = #freshCompletes - #CompleteQuestSequence;
		local manyQuests = FirstRefresh
		if oldReportSetting and not manyQuests then
			if questDiff > 50 then
				manyQuests = true;
				app.print(questDiff,"Quests Completed");
			elseif questDiff < -50 then
				manyQuests = true;
				app.print(-1 * questDiff,"Quests Unflagged");
			end
		end
		-- don't report quest completions if there's too many or we have yet to get initial quest completion
		if manyQuests then
			DoQuestPrints = nil
		end
		wipe(UnflaggedQuests)
		wipe(FlaggedQuests)

		-- Dual Step tracking method
		-- app.PrintDebug("DualStep")
		local Ci, Ni = 1, 1
		local completeCount, freshCount = #CompleteQuestSequence, #freshCompletes

		while Ci <= completeCount and Ni <= freshCount do
			local c = CompleteQuestSequence[Ci]
			local n = freshCompletes[Ni]

			if c == n then
				Ci = Ci + 1
				Ni = Ni + 1
			elseif c < n then
				CompletedQuests[c] = nil
				UnflaggedQuests[c] = true
				Ci = Ci + 1
			else
				CompletedQuests[n] = true
				FlaggedQuests[n] = true
				Ni = Ni + 1
			end
		end

		while Ci <= completeCount do
			local c = CompleteQuestSequence[Ci]
			CompletedQuests[c] = nil
			UnflaggedQuests[c] = true
			Ci = Ci + 1
		end

		while Ni <= freshCount do
			local n = freshCompletes[Ni]
			CompletedQuests[n] = true
			FlaggedQuests[n] = true
			Ni = Ni + 1
		end
		CompleteQuestSequence = freshCompletes
		-- app.PrintDebugPrior("---")
		-- app.__CQS = CompleteQuestSequence

		if FirstRefresh then
			CacheQuestsByScope(RawQuests,1)
			app.wipearray(DirtyQuests)
		end
		if next(FlaggedQuests) then
			CacheQuestsByScope(FlaggedQuests,1,manyQuests)
		end
		if next(UnflaggedQuests) then
			CacheQuestsByScope(UnflaggedQuests,false,manyQuests)
		end

		if manyQuests then
			FirstRefresh = nil
			DoQuestPrints = oldReportSetting
		end

		-- add a contrib dialog if any UnflaggedQuests are found to be NOT repeatable, thus indicating an ATT data issue or Blizzard unflagging unexpected quests
		if app.Contributor and next(UnflaggedQuests) then
			local inaccurateQuests = {}
			local ref
			for questID in pairs(UnflaggedQuests) do
				ref = Search("questID", questID, "field")
				-- quest which has become unflagged but was not marked as such in ATT (ignoring HQTs)
				if ref
					and not ref.repeatable
					and not ref.achievementID	-- don't report quests linked to achievements/criteria
					and not IgnoredUnflagTypes[ref.__type]	-- don't report types of quests we don't care about
					and (not app.AccountWideQuestsDB
						or not app.AccountWideQuestsDB[questID]
						or not app.IsAccountCached(CACHE, questID))	-- don't report complete Account wide Quests which leave the character cache
					and not GetRelativeValue(ref, "_hqt") then
					inaccurateQuests[questID] = true
				end
			end
			if next(inaccurateQuests) then
				-- do this on a 10sec callback to help it be more visible on login in case there is lots of addon startup spam
				app.CallbackHandlers.DelayedCallback(function()
					app.Modules.Contributor.AddReportData(
						"Inaccurate Unflagged Quests",
						app.UniqueCounter.UnflaggedQuests,
						inaccurateQuests)
				end, 10)
			end
		end

		BatchRefresh = nil
		app.CallbackHandlers.DelayedCallback(SyncDirtyQuests, 0.5)
	end

	-- Setup Retail PriorQuests
	app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData, characterData)
		-- convert cached quests into the current CompleteQuestSequence so unflagged quests can be properly tracked and reported at startup
		local priorQuests = currentCharacter.PriorQuests
		for questID in pairs(currentCharacter.Quests) do
			CompleteQuestSequence[#CompleteQuestSequence + 1] = questID
			RawQuests[questID] = 1
			priorQuests[questID] = 1
		end
		app.Sort(CompleteQuestSequence)
	end)
	app.AddEventRegistration("LOOT_READY", RefreshAllQuestInfo)
	app.AddEventHandler("OnPlayerLevelUp", RefreshAllQuestInfo);
else	-- no C_QuestLog_GetAllCompletedQuestIDs
	local UpdateQuestIDs = {}
	---@diagnostic disable-next-line: undefined-global
	local GetQuestsCompleted = GetQuestsCompleted;
	QueryCompletedQuests = function()
		-- Mark all previously completed quests.
		BatchRefresh = true
		wipe(UpdateQuestIDs)
		GetQuestsCompleted(CompletedQuests);
		if #DirtyQuests > 0 then
			-- convert DirtyQuests into a table for caching
			for i=1,#DirtyQuests do
				UpdateQuestIDs[DirtyQuests[i]] = true
			end
			CacheQuestsByScope(UpdateQuestIDs, 1, #DirtyQuests < 50);
		end
		BatchRefresh = nil
		if FirstRefresh then
			FirstRefresh = nil
			app.wipearray(DirtyQuests)
		else
			app.CallbackHandlers.DelayedCallback(SyncDirtyQuests, 0.5)
		end
	end
	-- Setup Classic PriorQuests
	app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData, characterData)
		-- convert cached quests into the current RawQuests so they don't all appear 'dirty' on first refresh
		local priorQuests = currentCharacter.PriorQuests
		for questID in pairs(currentCharacter.Quests) do
			RawQuests[questID] = 1
			priorQuests[questID] = 1
		end
	end)
end

-- We don't want any reporting/updating of completed quests when ATT starts... simply capture all completed quests
app.AddEventHandler("OnStartup", QueryCompletedQuests);
-- (afterwards on every refresh of the collections: what the game says is completed does not change with the settings)
app.AddEventHandler("OnRefreshCollections", QueryCompletedQuests);
app.AddEventHandler("OnStartup", function()
	-- clean any completed quests from PriorQuests. This should only represent unflagged quests which at one point were completed
	local priorQuests = app.CurrentCharacter.PriorQuests
	for questID in pairs(RawQuests) do
		priorQuests[questID] = nil
	end
end)

-- World Quest Support Lib
local C_QuestLog_GetQuestTagInfo, GetWorldQuestIcon = C_QuestLog.GetQuestTagInfo, nil
if C_QuestLog_GetQuestTagInfo then
	local TagType = Enum.QuestTagType;
	local WorldQuestTypeIcons = setmetatable({
		[TagType.Profession] = app.asset("Category_Crafting"),
		[TagType.PvP] = app.asset("Category_PvP"),
		[TagType.PetBattle] = app.asset("Category_PetBattles"),
		[TagType.Bounty] = 2125377,	-- Inv_bountyhunting
		[TagType.Dungeon] = app.asset("Category_GroupFinder"),
		[TagType.Invasion] = app.asset("Interface_Linvas"),
		[TagType.Raid] = app.asset("Category_D&R"),
		[TagType.Contribution] = app.asset("Interface_Vendor"),
		[TagType.InvasionWrapper] = app.asset("Interface_Linvas"),
		[TagType.FactionAssault] = 1044536,	-- Achievement_garrison_invasion_gold
		[TagType.Islands] = app.asset("Category_Zones"),
		[TagType.Threat] = app.asset("Interface_World_boss"),
		[TagType.CovenantCalling] = app.asset("Interface_Emissary_Callings"),
	}, {
		__index = function(t, tagType)
			return DefaultWorldQuestIcon;
		end,
	});
	GetWorldQuestIcon = function(t)
		local info = C_QuestLog_GetQuestTagInfo(t.questID);
		if info then
			t.title = info.tagName;
			local worldQuestType = info.worldQuestType;
			if worldQuestType then return WorldQuestTypeIcons[worldQuestType]; end
			if info.isElite then return app.asset("Interface_Rare"); end
		end
		return DefaultWorldQuestIcon;
	end
else
	GetWorldQuestIcon = function(t)
		return DefaultWorldQuestIcon;
	end
end

-- Abandon Quest
-- Opens the game's own abandon confirmation popup for a quest in the player's quest log
-- (the same flow as the quest log's Abandon button), so nothing is abandoned without confirmation.
local function ShowAbandonQuestPopup(questID)
	if not questID or not StaticPopup_Show then return end
	local questLogIndex = GetQuestLogIndexByID(questID)
	if not questLogIndex or questLogIndex < 1 then return end

	---@diagnostic disable-next-line: undefined-global
	local C_QuestLog_SetAbandonQuest, C_QuestLog_SetSelectedQuest, C_QuestLog_GetSelectedQuest = C_QuestLog.SetAbandonQuest, C_QuestLog.SetSelectedQuest, C_QuestLog.GetSelectedQuest
	local title
	if C_QuestLog_SetAbandonQuest and C_QuestLog_SetSelectedQuest then
		-- Modern quest log API
		local previousSelection = C_QuestLog_GetSelectedQuest and C_QuestLog_GetSelectedQuest()
		C_QuestLog_SetSelectedQuest(questID)
		C_QuestLog_SetAbandonQuest()
		title = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(questID)
		if previousSelection then C_QuestLog_SetSelectedQuest(previousSelection) end
	else
		-- Index-based quest log API
		---@diagnostic disable-next-line: undefined-global
		local SetAbandonQuest, GetAbandonQuestName = SetAbandonQuest, GetAbandonQuestName
		if not SetAbandonQuest or not SelectQuestLogEntry then return end
		local previousSelection = GetQuestLogSelection and GetQuestLogSelection() or 0
		SelectQuestLogEntry(questLogIndex)
		SetAbandonQuest()
		title = GetAbandonQuestName and GetAbandonQuestName()
		SelectQuestLogEntry(previousSelection)
	end

	if StaticPopup_Hide then StaticPopup_Hide("ABANDON_QUEST_WITH_ITEMS") end
	StaticPopup_Show("ABANDON_QUEST", title or tostring(questID))
end
app.ShowAbandonQuestPopup = ShowAbandonQuestPopup

-- Breadcrumb Checking
-- Will print a warning message and play a warning sound if the given QuestID being completed will prevent being able to complete a breadcrumb
-- (as far as ATT is capable of knowing)
local function PrintBreadcrumbWarning(accepted, bc)
	local acceptText, bcText = accepted.text, bc.text
	if IsRetrieving(acceptText) or IsRetrieving(bcText) then
		Runner.Run(PrintBreadcrumbWarning, accepted, bc)
		return
	end

	local acceptQuestID, bcQuestID = accepted.questID, bc.questID
	local message = L.QUEST_PREVENTS_BREADCRUMB_COLLECTION_FORMAT:format(
		acceptText,
		app:Linkify(acceptQuestID, app.Colors.ChatLink, "search:questID:"..acceptQuestID),
		bcText,
		app:Linkify(bcQuestID, app.Colors.ChatLink, "search:questID:"..bcQuestID))
	-- Offer a one-click way to abandon the accepted quest while it's in the quest log
	local questLogIndex = GetQuestLogIndexByID(acceptQuestID)
	if questLogIndex and questLogIndex > 0 then
		message = message.." "..app:Linkify(ABANDON_QUEST or "Abandon Quest", app.Colors.ChatLinkError, "abandon:"..acceptQuestID)
	end
	app.print(message)
	app.Audio:PlayRemoveSound()
end

-- Will print a notice and play the report sound when the given QuestID was just accepted and another quest is only
-- offered while it is in progress (offeredDuring), e.g. a quest an escort NPC offers partway through the escort
local function PrintOfferedDuringNotice(accepted, offered)
	local acceptText, offeredText = accepted.text, offered.text
	if IsRetrieving(acceptText) or IsRetrieving(offeredText) then
		Runner.Run(PrintOfferedDuringNotice, accepted, offered)
		return
	end

	local acceptQuestID, offeredQuestID = accepted.questID, offered.questID
	local format = L.QUEST_OFFERED_DURING_FORMAT or "Quest '%s' %s is only offered during '%s' %s. Accept it when it is offered."
	app.print(format:format(
		offeredText,
		app:Linkify(offeredQuestID, app.Colors.ChatLink, "search:questID:"..offeredQuestID),
		acceptText,
		app:Linkify(acceptQuestID, app.Colors.ChatLink, "search:questID:"..acceptQuestID)))
	app.Audio:PlayReportSound()
end

local function CheckFollowupQuests(questID)
	if questID then
		local nextQuests = SearchForField("nextQuests", questID);
		local offeredQuests = SearchForField("offeredDuring", questID);
		if #nextQuests > 0 or #offeredQuests > 0 then
			local filters = app.Modules.Filter.Filters
			---@type function,function,function
			local RecursiveCharacterRequirementsFilter, RecursiveUnobtainableFilter
				= filters.RecursiveCharacterRequirementsFilter, filters.RecursiveUnobtainableFilter
			local function IsStillAvailable(o)
				return o.collectible and not o.collected and not o.locked
					and RecursiveCharacterRequirementsFilter(o) and RecursiveUnobtainableFilter(o)
			end
			-- should never use CreateQuest since it would mean we have sourceQuests linked to a QuestID which isn't cached
			local accepted = Search("questID", questID) or app.CreateQuest(questID)
			-- Quests offered only while the accepted quest is in progress get a notice instead of a breadcrumb warning
			local noticed = {}
			for _,offered in pairs(offeredQuests) do
				local offeredQuestID = offered.questID
				if offeredQuestID and not noticed[offeredQuestID] and IsStillAvailable(offered) then
					noticed[offeredQuestID] = true
					Runner.Run(PrintOfferedDuringNotice, accepted, offered)
				end
			end
			for _,bc in pairs(nextQuests) do
				if bc.offeredDuring ~= questID and IsStillAvailable(bc) then
					Runner.Run(PrintBreadcrumbWarning, accepted, bc)
				end
			end
		end
	end
end

-- Set of questIDs which have a lock status cached. This is cleared during 'softRefresh' (i.e. any potential quest state change)
local LockedQuestCache, LockedBreadcrumbCache = {}, {}
-- Lock Criteria for Complex Quest Locking
local criteriaFuncs = {
	lvl = function(lvl)
		return app.Level >= lvl;
	end,
	label_lvl = L.LOCK_CRITERIA_LEVEL_LABEL,
	text_lvl = function(lvl)
		return lvl;
	end,

	questID = function(questID)
		-- saved on this character to this quest
		if IsQuestSaved(questID) then return true end
		-- questID is saved in OneTimeQuests to another character
		-- local otq = OneTimeQuests[questID]
		if OneTimeQuests[questID] then return true end
		-- hmmm not really sure we want to worry about chained locking...
		-- could just add the chained requirements as possible locks for the base quest
		-- known OTQ is unsaved, then leave
		-- if otq == false then app.PrintDebug("otq:false",questID) return end
		-- questID is itself Locked for this character
		-- local q = Search(questID)
		-- if q and q.locked then app.PrintDebug("locked",questID) return true end
	end,
	label_questID = L.LOCK_CRITERIA_QUEST_LABEL,
	text_questID = function(questID)
		-- sometimes we can get nice names from non-server quests... so use their actual implementation
		local questObject = Search("questID", questID, "field")
		local questName
		if questObject then questName = app.TryColorizeName(questObject) end
		return ("[%d] %s"):format(questID, questName or RETRIEVING_DATA);
	end,

	-- spellID = app.IsSpellKnownHelper,	-- defined in OnLoad event
	label_spellID = L.LOCK_CRITERIA_SPELL_LABEL,
	text_spellID = GetSpellName,

	factionID = function(v)
		-- v = factionID.standingRequiredToLock
		local factionID = math_floor(v + 0.00001);
		local lockStanding = math_floor((v - factionID) * 10 + 0.00001);
		local standing = app.CreateFaction(factionID).standing;
		-- app.PrintDebug(("Check Faction %s Standing (%d) is locked @ (%d)"):format(factionID, standing, lockStanding))
		return standing >= lockStanding;
	end,
	label_factionID = L.LOCK_CRITERIA_FACTION_LABEL,
	text_factionID = function(v)
		-- v = factionID.standingRequiredToLock
		local factionID = math_floor(v + 0.00001);
		local faction = app.CreateFaction(factionID);
		faction.rank = math_floor((v - factionID) * 10 + 0.00001);
		return L.LOCK_CRITERIA_FACTION_FORMAT:format(faction.rankText, faction.name, faction.standingText);
	end,

	renownID = function(v)
		-- v = factionID.levelRequiredToLock
		local factionID = math_floor(v + 0.00001);
		local lockStanding = math_floor((v - factionID) * 100 + 0.00001);
		local standing = app.CreateFaction(factionID).standing;
		-- app.PrintDebug(("Check Renown %s Standing (%d) is locked @ (%d)"):format(factionID, standing, lockStanding))
		return standing >= lockStanding;
	end,
	label_renownID = L.LOCK_CRITERIA_FACTION_LABEL,
	text_renownID = function(v)
		-- v = factionID.standingRequiredToLock
		local factionID = math_floor(v + 0.00001);
		local faction = app.CreateFaction(factionID);
		faction.rank = math_floor((v - factionID) * 100 + 0.00001);
		return L.LOCK_CRITERIA_FACTION_FORMAT:format(faction.rankText, faction.name, faction.standingText);
	end,

	sourceID = function(sourceID)
		return app.IsAccountCached("Sources", sourceID)
	end,
	label_sourceID = L.LOCK_CRITERIA_SOURCE_LABEL or "Known Appearance",
	text_sourceID = function(sourceID)
		local group = Search("sourceID", sourceID, "field") or app.CreateItemSource(sourceID)
		return group.link or group.text or RETRIEVING_DATA;
	end,

	toyID = function(toyID)
		return app.IsAccountCached("Toys", toyID)
	end,
	label_toyID = L.LOCK_CRITERIA_TOY_LABEL or "Known Toy",
	text_toyID = function(toyID)
		local group = Search("toyID", toyID, "field") or app.CreateToy(toyID)
		return group.link or group.text or RETRIEVING_DATA;
	end,

	decorID = function(decorID)
		return app.IsAccountCached("Decor", decorID)
	end,
	label_decorID = L.LOCK_CRITERIA_DECOR_LABEL or "Known Decor",
	text_decorID = function(decorID)
		local group = Search("decorID", decorID, "field") or app.CreateDecor(decorID)
		return group.link or group.text or RETRIEVING_DATA;
	end,
};
-- Allows adding a lockCriteria for a specific 'lockID' (i.e. "toyID") if it doesn't already exist
app.AddQuestLockCriteriaFuncs = function(lockIDName, lockIDfunc, label, textFunc)
	local fail
	if type(lockIDName) ~= "string" then fail = true app.report("AddQuestLockCriteriaFuncs failed","lockIDName must be a string") end
	if type(lockIDfunc) ~= "function" then fail = true app.report("AddQuestLockCriteriaFuncs failed","lockIDfunc must be a function") end
	if type(label) ~= "string" then fail = true app.report("AddQuestLockCriteriaFuncs failed","label must be a string") end
	if type(textFunc) ~= "function" then fail = true app.report("AddQuestLockCriteriaFuncs failed","textFunc must be a function") end
	if criteriaFuncs[lockIDName] then
		fail = true
		app.report("AddQuestLockCriteriaFuncs failed",lockIDName,"already exists as a defined Lock Criteria")
	end

	if fail then return end

	criteriaFuncs[lockIDName] = lockIDfunc
	criteriaFuncs["label_"..lockIDName] = label
	criteriaFuncs["text_"..lockIDName] = textFunc
end
app.AddEventHandler("OnLoad", function()
	criteriaFuncs.spellID = app.IsSpellKnownHelper
end)
local AWQuestLockers = setmetatable({
	-- sourceID is account-wide, so any lock via that will lock account-wide
	sourceID = app.ReturnTrue,
	-- toyID is account-wide, so any lock via that will lock account-wide
	toyID = app.ReturnTrue,
	-- decorID is account-wide, so any lock via that will lock account-wide
	decorID = app.ReturnTrue,
	-- achID is possibly account-wide, so lock could also mean quest is locked account-wide
	achID = function(id)
		local ach = Search("achievementID", id, "field")
		-- app.PrintDebug("Locked due to AW Ach?",ach.accountWide,app:SearchLink(ach))
		if ach and ach.accountWide then return true end
	end,
	-- spellID is always account-wide when it's a mount, so any mount lock will lock account-wide
	spellID = function(spellID)
		local o = Search("mountID", spellID)
		return o and true or nil
	end,
	questID = function(id)
		-- quest itself is AccountWide, or Once per Account, so anything it locks will be locked account-wide
		return app.AccountWideQuestsDB[id] or OneTimeQuests[id]
	end,
}, { __index = function(t,key) return app.ReturnFalse end})
local function IsGroupLocked(t)
	local lockCriteria = t.lc;
	if lockCriteria then
		local criteriaRequired = lockCriteria[1];
		local critKey, critFunc, critVal, nonQuestLock;
		for i=2,#lockCriteria,2 do
			critKey = lockCriteria[i];
			critFunc = criteriaFuncs[critKey];
			if critFunc then
				critVal = lockCriteria[i + 1]
				if critFunc(critVal) then
					if AWQuestLockers[critKey](critVal) then
						AccountWideLockedQuestsCache[t.questID] = true
					end
					if critKey ~= "questID" then
						nonQuestLock = true;
					end
					criteriaRequired = criteriaRequired - 1;
					if criteriaRequired <= 0 then
						-- app.PrintDebug("Locked:",app:Linkify(t.questID, app.Colors.ChatLink, "search:questID:" .. t.questID),"=>",critKey,lockCriteria[i + 1])
						-- if this was locked due to something other than a Quest specifically, indicate it cannot be done in Party Sync
						if nonQuestLock then
							-- app.PrintDebug("Automatic DisablePartySync")
							t.DisablePartySync = true;
						end
						return true;
					end
				end
			else
				app.print("Unknown 'lockCriteria' key:", critKey, lockCriteria[i + 1]);
			end
		end
	end
end
local function LockedAsQuest(t)
	local questID = t.questID;
	-- already cached a locked status
	local cached = LockedQuestCache[questID]
	if cached ~= nil then return cached end
	if not IsQuestFlaggedCompleted(questID) then
		-- generic locked functionality based on lockCriteria
		if IsGroupLocked(t) then
			LockedQuestCache[questID] = true
			return true;
		end
		-- if an alt-quest is completed, then this quest is locked
		if t.altcollected then
			LockedQuestCache[questID] = true
			return true;
		end
		-- app.PrintDebug("Locked:false",app:Linkify(questID, app.Colors.ChatLink, "search:questID:" .. questID))
		LockedQuestCache[questID] = false
		return false
	else
		-- completed quests can be permanently ignored for locked logic handling
		t.locked = false
	end
end
local function LockedAsBreadcrumb(t)
	local questID = t.questID;
	-- already cached a locked status
	local cached = LockedBreadcrumbCache[questID]
	if cached ~= nil then return cached end
	if not IsQuestFlaggedCompleted(questID) then
		local nextQuests = t.nextQuests;
		if nextQuests then
			local nq
			for _,nqID in ipairs(nextQuests) do
				if IsQuestFlaggedCompleted(nqID) then
					-- app.PrintDebug("Locked Breadcrumb from",nqID,app:Linkify(questID, app.Colors.ChatLink, "search:questID:" .. questID))
					LockedBreadcrumbCache[questID] = true
					if AWQuestLockers.questID(nqID) then
						-- app.PrintDebug("...Also locked Account-Wide")
						-- this quest is locked by a completed AWQ, so we know it can't be completed on another character either
						AccountWideLockedQuestsCache[questID] = true
					end
					return true;
				else
					-- this questID may not even be available to pick up, so try to find a Thing with this questID to determine if the object is complete
					nq = Search("questID", nqID, "field");
					if nq and (nq.altcollected or nq.locked) then
						-- app.PrintDebug("Locked Breadcrumb from locked",nqID,app:Linkify(questID, app.Colors.ChatLink, "search:questID:" .. questID))
						LockedBreadcrumbCache[questID] = true
						if AWQuestLockers.questID(nqID) then
							-- app.PrintDebug("...Also locked Account-Wide")
							-- this quest is locked by a completed AWQ, so we know it can't be completed on another character either
							AccountWideLockedQuestsCache[questID] = true
						end
						return true;
					end
				end
			end
		end
		-- app.PrintDebug("Available Breadcrumb",app:Linkify(questID, app.Colors.ChatLink, "search:questID:" .. questID))
		LockedBreadcrumbCache[questID] = false
		return false
	else
		-- completed quests can be permanently ignored for locked logic handling
		t.locked = false
	end
end
app.LockedAsQuest = LockedAsQuest;
local function QuestWithReputationDescription(t)
	-- (objects built from this one, e.g. for another addon's tooltip, can lack the maxReputation the variant was chosen for)
	local maxReputation = t.maxReputation
	if maxReputation and app.Settings.Collectibles.Reputations then
		local faction = app.LookupFactionData(maxReputation[1])
		if faction and faction.name then
			return L.ITEM_GIVES_REP .. faction.name.."'"
		end
	end
end
-- Basically anything in ATT which has QuestID needs to also support being Locked...
-- Guess it's easiest for now to make a global variant and just 'remember' to
-- add it in every possible Class which could have a questID...
local AndLockCriteria = {
	__name = "AndLockCriteria",
	collectible = CollectibleAsQuestOrAsLocked,
	locked = LockedAsQuest,
	__condition = function(t)
		return t.lc or t.altQuests
	end,
}
app.GlobalVariants.AndLockCriteria = AndLockCriteria
-- bleh... ideally I'd prefer if the variant could be setup to refer to the original base class fields as well
-- then appending a variant could append the additional logic, and still rely on the base logic if the additional
-- logic fell through. i.e. for breadcrumbs... check variant of 'locked' and then fallback to the base breadcrumb.locked
-- for now I guess this is an explicit variant which covers both
local AndBreadcrumbWithLockCriteria = {
	__name = "AndBreadcrumbWithLockCriteria",
	locked = function(t)
		return LockedAsQuest(t) or LockedAsBreadcrumb(t)
	end,
	__condition = function(t)
		return t.lc or t.altQuests
	end,
}
app.GlobalVariants.WithAutoName = {
	__name = "WithAutoName",
	name = function(t)
		local type, id = (":"):split(t.an)
		local data = app.GetAutomaticHeaderData(id,type)
		app.CloneDictionary(data, t)
		return data.name
	end,
	icon = function(t)
		local type, id = (":"):split(t.an)
		local data = app.GetAutomaticHeaderData(id,type)
		app.CloneDictionary(data, t)
		return data.icon
	end,
	__condition = function(t)
		return t.an
	end,
}

-- Party Sync Support
local IsQuestReplayable = C_QuestLog.IsQuestReplayable
if IsQuestReplayable then
	-- Provide support for Party Sync'd Quests here
	local IsQuestReplayedRecently = C_QuestLog.IsQuestReplayedRecently
	IsQuestSaved = function(questID)
		if IsPartySyncActive then
			return IsQuestReplayedRecently(questID)
				or (not IsQuestReplayable(questID) and IsQuestFlaggedCompleted(questID));
		end
		return IsQuestFlaggedCompleted(questID);
	end;

	-- Detect state changes
	local function LeavePartySync()
		if IsPartySyncActive then
			-- app.PrintDebug("LeavePartySync")
			IsPartySyncActive = false;
			app.HandleEvent("OnUpdateWindows", true)
		end
	end
	app.AddEventRegistration("QUEST_SESSION_JOINED", function()
		if IsPartySyncActive then return; end
		-- app.PrintDebug("QUEST_SESSION_JOINED")
		IsPartySyncActive = true;
		app.HandleEvent("OnUpdateWindows", true)
	end)
	app.AddEventRegistration("QUEST_SESSION_LEFT", LeavePartySync)
	app.AddEventRegistration("QUEST_SESSION_DESTROYED", LeavePartySync)
	app:RegisterEvent("QUEST_SESSION_JOINED");
	app:RegisterEvent("QUEST_SESSION_LEFT");
	app:RegisterEvent("QUEST_SESSION_DESTROYED");
	app.AddEventHandler("OnStartup", function()
		-- check if we are in a Party Sync session when loading in
		IsPartySyncActive = C_QuestSession.Exists();
	end);
end

-- Quest Lib
--- A quest, hidden quest or quest-backed unlock evaluated for the current view.
---@class ATTOneTimeQuest
---@field questID integer
---@field __type string
---@field CollectibleType? string
---@field characterUnlock? boolean
---@field repeatable? boolean
---@field saved? boolean
---@field isOneTimeQuestUnavailable? boolean

--- The selected row can be a quest, an item or another source with prerequisites.
---@class ATTQuestRow
---@field __type? string
---@field window? {isQuestChain?: boolean}
---@field isOneTimeQuestUnavailable? boolean
---@field progress? integer
---@field total? integer

--- Only the root owns the chain window. Wrapped steps can be queried before
--- they have a parent. Ordinary rewards keep their cached link tooltips.
---@param row ATTQuestRow
---@return boolean?
local function IsQuestChainRow(row)
	if row.__type == "QuestNested" then return true end
	local window = row.window
	return window and window.isQuestChain
end
app.IsQuestChainRow = IsQuestChainRow

--- Hover and navigation run after the chain restores account settings.
--- Related steps are character-specific even with +HQT off. The root
--- still respects its separate tracking option.
---@param quest ATTOneTimeQuest
---@param row? ATTQuestRow # The row that requested the related quest.
---@return boolean?
local function TracksQuestPerCharacter(quest, row)
	if row and IsQuestChainRow(row) then return true end
	if quest.__type == "QuestNested" then return true end
	local settings = app.Settings
	if quest.characterUnlock then
		return settings.Collectibles.CharacterUnlocks and not settings.AccountWide.CharacterUnlocks
	end
	local window = app.GetRelativeRawWithField(row or quest, "window")
	if window and window.isQuestChain then
		return quest.CollectibleType == CACHE or settings.Collectibles[quest.CollectibleType]
	end
	return settings.Collectibles[quest.CollectibleType] and not settings.AccountWide.Quests
end

--- Only a known character can use up the account's one completion.
--- A Warband scan cannot identify who completed the quest.
---@param quest ATTOneTimeQuest
---@param row? ATTQuestRow # Search and waypoint sources can lie outside the selected chain.
---@return boolean?
local function IsOneTimeQuestUnavailable(quest, row)
	local questID = quest.questID
	local ownerGUID = OneTimeQuests and OneTimeQuests[questID]
	if not ownerGUID or ownerGUID == app.GUID then return end
	local owner = ATTCharacterData[ownerGUID]
	if not owner or owner.isWarbandCache or quest.repeatable then return end
	if not TracksQuestPerCharacter(quest, row) then return end
	if C_QuestLog_IsOnQuest(questID) or quest.saved then return end
	return app.TypicalCharacterCollected(CACHE, questID) ~= CollectionState.Direct
end
app.IsOneTimeQuestUnavailable = IsOneTimeQuestUnavailable

--- With +Locked, keep the row and its path visible without adding a collectible.
--- Search results and independently visible rewards have their own visibility rules.
---@param quest ATTOneTimeQuest
---@return ATTVisibility?
local function ShowUnavailableQuest(quest)
	if quest.isOneTimeQuestUnavailable then return Visibility.ShowWithParents end
end

-- Skip the extra check during normal updates unless the player tracks locked quests.
local function GetQuestVisibilityHandler()
	if app.Settings.Collectibles.QuestsLocked then return ShowUnavailableQuest end
end

-- (both by the quest itself, with weak keys: a quest which is a copy inside a list, e.g. a Mini List, must not be
-- kept by these once its list is gone. Through its parents one such quest held the whole list of a map in memory.
-- What is kept for a quest doesn't refer to it, so the keys can go)
local QuestsWhichDeterminedCost = setmetatable({}, { __mode = "k" })
-- jank af refactor this to use GetCache
local QuestWithReputationCostCollectibles = setmetatable({}, {
	__mode = "k",
	__index = function(t, quest)
		QuestsWhichDeterminedCost[quest] = true
		local costCollectibles = quest.__costCollectibles
		if costCollectibles ~= nil then return costCollectibles end

		if NotInGame(quest) or not app.IsQuestAvailable(quest) then
			-- app.PrintDebug("ignore costcollectibles for unavailable quest", quest.questID,NotInGame(quest),app.IsQuestAvailable(quest))
			costCollectibles = false
		else
			-- TODO: adjust when givesReputation exists
			local maxReputation = quest.maxReputation
			if maxReputation then
				local faction = Search("factionID", maxReputation[1], "key") or app.CreateFaction(maxReputation[1])
				-- only case to treat as 'possible' cost collectible is when character does NOT exceed the maxReputation
				if not faction:CompareReputation(maxReputation[2]) then
					-- app.PrintDebug("QuestWithReputation.costCollectibles",app:SearchLink(quest),"=>",app:SearchLink(faction))
					costCollectibles = { faction }
				end
			else
				costCollectibles = false;
			end
		end
		t[quest] = costCollectibles
		quest.__costCollectibles = costCollectibles
		return costCollectibles
	end,
});
local QuestBonusReputationFormat = LFG_BONUS_REPUTATION.." %s [%s]"
app.AddEventHandler("OnSettingsNeedsRefresh", function()
	-- since the quest costCollectibles depends on Filtering, it needs to be reset when Settings are changed which can change filtering
	wipe(QuestWithReputationCostCollectibles)
end)
-- (at the end of a refresh of the collections and of every change of settings, which can change the filtering it
-- depends on. Not OnRecalculateDone: a later handler of it starts a full cost update (OnRecalculate_NewSettings ->
-- UpdateCosts) which resets the Costs runner and would drop the checks queued here)
app.AddEventHandler("OnRefreshComplete", function()
	-- after refreshing full collection, make sure to do a Cost Update pass on any QuestWithReputation objects
	-- which have checked their CostCollectibles
	-- otherwise these only get updated based on chained Item costs onto the Quest
	local next = next
	---@type function
	local RGRF = app.Modules.Filter.Filters.RecursiveGroupRequirementsFilter
	local CostRunner = app.Modules.Costs.Runner
	local _
	local function UpdateVisibleQuestsCollectibleAsCost(quest)
		-- when checking collectibleAsCost directly, skip anything which is filtered out
		if not RGRF(quest) then
			quest.isCost = nil
			-- app.PrintDebug("clearing cost on filtered quest!",app:SearchLink(quest))
			app.DirectGroupUpdate(quest)
			return
		else
			_ = quest.collectibleAsCost
			-- app.PrintDebug("checked collectibleAsCost on visible quest!",_,app:SearchLink(quest))
		end
	end
	for quest in next,QuestsWhichDeterminedCost do
		CostRunner.Run(UpdateVisibleQuestsCollectibleAsCost, quest)
	end
end)
app.GlobalVariants.AndMaxReputation = {
	__name = "AndMaxReputation",
	__condition = function(t)
		return t.maxReputation
	end,
	description = QuestWithReputationDescription,
	collectibleAsCost = app.CollectibleAsCost,
	costCollectibles = function(t)
		return QuestWithReputationCostCollectibles[t]
	end,
}

local questVariants = app.GlobalVariants.DoAllCombinations(
	app.GlobalVariants.AndLockCriteria,
	app.GlobalVariants.WithAutoName,
	app.GlobalVariants.AndMaxReputation
)

local createQuest = app.CreateClass("Quest", "questID", {
	CACHE = function() return CACHE end,
	AsyncRefreshFunc = function()
		return QuestAsyncRefreshFunc
	end,
	CollectibleType = function() return "Quests" end,
	isOneTimeQuestUnavailable = IsOneTimeQuestUnavailable,
	OnSetVisibility = GetQuestVisibilityHandler,
	name = function(t)
		-- TODO: need app.GetAutomaticHeaderData to provide name if not returned from server prior to using QuestNameDefault
		return QuestNameFromID[t.questID] or RETRIEVING_DATA
	end,
	lore = function(t)
		local lore = GetQuestLogText(t.questID);
		if lore and lore ~= "" then return lore end
	end,
	icon = function(t)
		-- TODO: need app.GetAutomaticHeaderData to provide icon
		return app.GetIconFromProviders(t)
			or (t.repeatable and RepeatableQuestIcon)
			or DefaultQuestIcon;
	end,
	repeatable = function(t)
		return t.isDaily or t.isWeekly or t.isMonthly or t.isYearly
	end,
	model = function(t)
		if t.providers then
			for k,v in ipairs(t.providers) do
				if v[2] > 0 then
					if v[1] == "o" then
						return app.ObjectModels[v[2]];
					end
				end
			end
		end
	end,
	silentLink = function(t)
		return GetQuestLinkForObject(t);
	end,
	tooltipLink = function(t)
		-- linktests[#linktests + 1] = "|cffffff00|Hquest:"..t.questID..":"..(app._subid or 0).."|h["..(t.name or "").."]|h|r" -- works when _subid is correct for questid
		-- linktests[#linktests + 1] = "|cffffff00|Hquest:"..t.questID..":"..(app._subid or 0).."|h["..(t.name or "").." "..t.questID.."]|h|r" -- de-links
		-- linktests[#linktests + 1] = "|cffffff00|Hquest:"..t.questID..":"..(app._subid or 0).."|h["..t.questID.."]|h|r" -- cannot send message
		return "quest:"..t.questID
	end,
	collectible = CollectibleAsQuest,
	collected = function(t)
		return app.TypicalCharacterCollected(CACHE, t.questID)
	end,
	altcollected = function(t)
		local altQuests = t.altQuests;
		if altQuests then
			for _,questID in ipairs(altQuests) do
				if IsQuestFlaggedCompleted(questID) then
					t.altcollected = questID;
					return questID;
				end
			end
		end
	end,
	trackable = function(t)
		-- raw repeatable quests can't really be tracked since they immediately unflag
		return not rawget(t, "repeatable") and t.repeatable
	end,
	saved = function(t)
		return IsQuestSaved(t.questID);
	end,
	missingSourceQuests = function(t)
		local one, many = t.sourceQuest, t.sourceQuests;
		if one or many then
			local includeBreadcrumbs = app.Settings:Get("Thing:QuestsLocked");
			local sq;
			for _,sourceQuestID in app.EachID(one, many) do
				if not IsQuestFlaggedCompleted(sourceQuestID) then
					-- consider the breadcrumb as an actual sq since the user is tracking them
					if includeBreadcrumbs then
						return true;
					-- otherwise incomplete breadcrumbs will not prevent picking up a quest if they are ignored
					else
						sq = Search("questID", sourceQuestID, "field");
						if sq and not sq.isBreadcrumb and not (sq.locked or sq.altcollected) then
							return true;
						end
					end
				end
			end
		end
	end,
	missingReqs = function(t)
		local one, many = t.sourceQuest, t.sourceQuests;
		local count = app.CountIDs(one, many);
		if count > 0 then
			local sq, O, B, L, A, F;
			local prereqs = t.prereqs or {};
			local sqreq = t.sqreq or count;
			local missing = 0;
			t.prereqs = prereqs;
			wipe(prereqs);
			for _,sourceQuestID in app.EachID(one, many) do
				if not IsQuestFlaggedCompleted(sourceQuestID) then
					sq = Search("questID", sourceQuestID, "field");
					if sq then
						F = app.CurrentCharacterFilters(sq);
						O = C_QuestLog_IsOnQuest(sourceQuestID);
						B = sq.isBreadcrumb
						L = sq.locked
						A = sq.altcollected
						prereqs[sourceQuestID] = "N"
							..(O and "O" or "")
							..(B and "B" or "")
							..(L and "L" or "")
							..(A and "A" or "")
							..(not F and "F" or "");
						-- missing: meets current character filters, non-breadcrumb, non-locked, not currently on the quest
						if F and not O and not B and not (L or A) then
							missing = missing + 1;
						end
					end
				else
					prereqs[sourceQuestID] = "C";
				end
			end
			return (count - missing) < sqreq;
		end
	end,
	indicatorIcon = GetQuestIndicator,
	variants = questVariants
},
"AsBonusReputation", {
	RootConstructor = "CreateHQTBonusRep",
	CollectibleType = function() return "QuestsHidden" end,
	isHQT = app.ReturnTrue,
	name = function(t)
		local parent = rawget(t, "sourceParent") or t.parent
		local parentName = parent.name
		if IsRetrieving(parentName) then return end

		local factionID = t.maxReputation[1]
		local faction = Search("factionID", factionID, "key") or app.CreateFaction(factionID)
		-- "Bonus Reputation: Faction [SourceName]"
		local name = QuestBonusReputationFormat:format(faction.name, parentName)
		t.name = name
		return name
	end,
}, (function(t) return t.type == "hqtbr"; end),
"AsHQT", {
	RootConstructor = "CreateHQT",
	CollectibleType = function() return "QuestsHidden" end,
	isHQT = app.ReturnTrue,
}, (function(t) return t.type == "hqt" end),
-- Both: Breadcrumbs
"AsBreadcrumb", {
	collectible = CollectibleAsQuestOrAsLocked,
	locked = LockedAsBreadcrumb,
	variants = {
		AndBreadcrumbWithLockCriteria,
	},
}, (function(t) return t.isBreadcrumb; end),
"AsWorldQuest", {
	collectible = app.ReturnFalse,
	repeatable = app.ReturnTrue,
	timeRemaining = function(t)
		local timeLeft = GetQuestTimeLeftMinutes(t.questID)
		if timeLeft then
			return timeLeft * 60
		end
	end,
	trackable = function(t)
		return C_QuestLog_IsOnQuest(t.questID) or t.timeRemaining
	end,
	icon = GetWorldQuestIcon,
}, function(t) return t.isWorldQuest end
);

app.CreateQuest = createQuest;
-- Icon for creature objectives: Questie's slay icon when Questie is loaded, otherwise a sword (INV_Sword_04)
local function GetCreatureObjectiveIcon()
	local questie = _G.Questie
	local icons = questie and questie.icons
	return (icons and icons.slay) or 135274
end
-- Whether an objective is tied to a creature (an NPC provider or a cr/crs list)
local function ObjectiveHasCreature(t)
	if t.cr or t.crs then return true end
	local providers = t.providers
	if providers then
		for i=1,#providers do
			if providers[i][1] == "n" then return true end
		end
	end
end
-- Objectives are shown, never counted: an Objective is not a collectible Thing, so accepting or abandoning a quest
-- and finishing an Objective change no totals anywhere above it. What a row shows of it comes from what the list
-- never counts with (the same way the copies of a Battle Pet are shown, see BattlePet): its name carries the
-- progress ("3/8 ..."), 'saved' is its checkmark, and this keeps it (and what it is inside of) in the list while its
-- quest is in the quest log. A finished one is listed as other completed Things are.
-- A pre-collectible Objective is one with a 'cost' and no providers: what it asks for can be gathered before its
-- quest is accepted. (With providers, the cost is what is used up to get those while on the quest.)
-- With "Show Pre-collectible Objectives" it is listed inside its quest while the quest is not done, without keeping
-- the quest in the list by itself as an Objective of a quest in the quest log does.
local ShowPreCollectibleObjectives
local function CachePreCollectibleSetting()
	ShowPreCollectibleObjectives = app.Settings:Get("Show:PreCollectibleObjectives")
end
app.AddEventHandler("OnStartup", function()
	CachePreCollectibleSetting()
	app.AddEventHandler("OnSettingsRefreshed", CachePreCollectibleSetting)
end)
local function OnSetVisibilityForObjective(t)
	local Collectibles = app.Settings.Collectibles;
	if not (Collectibles.Quests and Collectibles.QuestObjectives) then return; end
	local questID = t.questID;
	if not questID then return; end
	if C_QuestLog_IsOnQuest(questID) then
		if not t.saved or app.CollectedItemVisibilityFilter(t) then
			return Visibility.ShowWithParents
		end
	elseif ShowPreCollectibleObjectives and t.cost and not t.providers and not t.saved then
		-- (in a popout the Objectives are inside of their own header, which only shows for an Objective which keeps it)
		local parent = t.parent;
		return (parent and parent.questID) and Visibility.Show or Visibility.ShowWithParents
	end
end
-- The first Item or Currency of the cost of a pre-collectible Objective, which names it outside of the quest log
local GetItemInfo, GetItemIcon = app.WOWAPI.GetItemInfo, app.WOWAPI.GetItemIcon;
local function GetObjectiveCostInfo(t)
	local cost = t.cost;
	if type(cost) ~= "table" then return; end
	local c, id, name, icon, _
	for i=1,#cost do
		c = cost[i];
		id = c[2];
		if c[1] == "i" then
			name, _, _, _, _, _, _, _, _, icon = GetItemInfo(id);
			if not icon then icon = GetItemIcon(id); end
		elseif c[1] == "c" then
			local info = C_CurrencyInfo and C_CurrencyInfo.GetCurrencyInfo and C_CurrencyInfo.GetCurrencyInfo(id);
			if info then name, icon = info.name, info.iconFileID; end
		end
		if name or icon then return name, icon, c[3]; end
	end
end
app.CreateQuestObjective = app.CreateClass("Objective", "objectiveID", {
	name = function(t)
		local questID = t.questID;
		if questID then
			local objectives = C_QuestLog_GetQuestObjectives(questID);
			if objectives then
				local objective = objectives[t.objectiveID];
				if objective and not IsRetrieving(objective.text) then return objective.text; end
			end
			local name = app.GetNameFromProviders(t)
				or (t.spellID and GetSpellName(t.spellID));
			if name then return name; end
			local _, count;
			name, _, count = GetObjectiveCostInfo(t);
			if name then
				return (count and count > 1) and (name .. " x" .. count) or name;
			end
			return RETRIEVING_DATA;
		end
		return "INVALID: Must be relative to a Quest Object.";
	end,
	icon = function(t)
		return app.GetIconFromProviders(t)
			or (t.spellID and GetSpellIcon(t.spellID))
			or select(2, GetObjectiveCostInfo(t))
			or (ObjectiveHasCreature(t) and GetCreatureObjectiveIcon())
			or (t.parent and t.parent.icon) or 311226;
	end,
	model = function(t)
		if t.providers then
			for k,v in ipairs(t.providers) do
				if v[2] > 0 then
					if v[1] == "o" then
						return app.ObjectModels[v[2]];
					end
				end
			end
		end
	end,
	hash = function(t)
		return "ob:" .. t.objectiveID .. ":" .. (t.questID or 0);
	end,
	objectiveID = function(t)
		return 1;
	end,
	questID = function(t)
		local idealParent = t.sourceParent or t.parent
		if not idealParent then
			t.questID = app.UniqueCounter.OrphanedQuestObjective
			app.PrintDebug(t.__type,app:SearchLink(t),"lost its parent")
			app.PrintTable(t)
			return
		end
		return idealParent.questID
	end,
	RefreshCollectionOnly = true,
	OnSetVisibility = function(t)
		return OnSetVisibilityForObjective;
	end,
	-- An Objective isn't collectible, but the items it uses (its providers) are still costs while its quest is in the
	-- quest log and the Objective isn't finished, as they were before Objectives stopped being collectible
	-- (e.g. Troll Temper in Zul'Farrak)
	-- The cost of a pre-collectible Objective is handed in with the quest, so it is needed until the quest is done,
	-- whether or not the quest is in the quest log and the Objective is finished
	collectibleAsCost = function(t)
		local parent = t.parent;
		if parent and parent.collectible and not parent.collected then
			if t.cost and not t.providers then return true; end
			local questID = t.questID;
			return questID and C_QuestLog_IsOnQuest(questID) and not t.collected;
		end
	end,
	trackable = function(t)
		if not t.questID then
			return false;
		end
		return C_QuestLog_IsOnQuest(t.questID);
	end,
	collected = function(t)
		-- If the parent is collected, return immediately.
		local parent = t.parent;
		local collected = parent and parent.collected;
		if collected then return collected; end

		-- Check to see if the objective was completed.
		local questID = t.questID;
		if questID then
			-- If the player isn't on that quest or has completed it, return.
			if C_QuestLog_IsComplete(questID) then return 1; end
			local objectives = C_QuestLog_GetQuestObjectives(questID);
			if objectives then
				local objective = objectives[t.objectiveID];
				if objective then
					return objective.finished and 1;
				end
			end
		end
	end,
	saved = function(t)
		-- If the parent is saved, return immediately.
		local parent = t.parent;
		local saved = parent and parent.saved;
		if saved then return saved; end

		-- Check to see if the objective was completed.
		local questID = t.questID;
		if questID then
			-- A quest which is ready to turn in has every objective done, even when the game still reports one as
			-- unfinished (e.g. the event objective of Grim Message (2932): finished = false, numFulfilled = 0)
			-- (GetQuestLogTitle gives -1 for a failed quest)
			local complete = C_QuestLog_IsComplete(questID);
			if complete and complete ~= -1 then return 1; end
			local objectives = C_QuestLog_GetQuestObjectives(questID);
			if objectives then
				local objective = objectives[t.objectiveID];
				if objective then
					return objective.finished and 1;
				end
			end
		end
	end,
	objectiveCost = function(t)
		-- This is only used to calculate how many things are required for an objective when it's using a provider.
		local questID = t.questID;
		if questID then
			-- If the player isn't on that quest or has completed it, return.
			if C_QuestLog_IsComplete(questID) then return 1; end
			local objectives = C_QuestLog_GetQuestObjectives(questID);
			if objectives then
				local objective = objectives[t.objectiveID];
				if objective then
					if objective.finished then
						return 0;
					end
					return objective.numRequired or 1;
				end
			end
		end
		return 0;
	end
});
app.AddEventHandler("OnLoad", function()
	app.Settings.CreateInformationType("Objectives", {
		-- (just before SummarizeThings at 2.9, which leaves out the Objectives shown here)
		priority = 2.89,
		text = L.OBJECTIVES,
		Process = function(t, reference, tooltipInfo)
			if reference.questID and not reference.objectiveID then
				local merged = app.TooltipMergedObjectives
				if merged then wipe(merged) end
				local objectified = false;
				local _, objective = GetQuestLogText(reference.questID);
				if objective then
					tooltipInfo[#tooltipInfo+1] = {
						left = REQUIREMENTS,
						r = 1, g = 1, b = 1,
					}
					tooltipInfo[#tooltipInfo+1] = {
						left = objective,
						r = 0.4, g = 0.8, b = 1,
						wrap = true,
					}
					objectified = true;
				end
				if not reference.saved then
					local objectives = C_QuestLog_GetQuestObjectives(reference.questID);
					if objectives and #objectives > 0 then
						-- (a quest ready to turn in can still report an objective as unfinished, see the Objective's 'saved')
						local questComplete = C_QuestLog_IsComplete(reference.questID);
						questComplete = questComplete and questComplete ~= -1;
						if not objectified then
							tooltipInfo[#tooltipInfo+1] = {
								left = REQUIREMENTS,
								r = 1, g = 1, b = 1,
							}
						end
						-- ATT's own Objective groups under this quest, by objectiveID: a quest objective line with a
						-- matching Objective takes that Objective's look (icon and progress), keeps
						-- its own text and color, and the Objective is then left out of the Contains list
						local merged = app.TooltipMergedObjectives
						local attObjectives
						-- (a popout moves the Objectives into their own header, so look one header deep too)
						local function FindObjectives(g)
							for _,o in ipairs(g) do
								-- (hidden ones too: a finished Objective is hidden, but the game still shows its line)
								if o.objectiveID then
									if not o.sourceIgnored and not o.skipContains then
										attObjectives = attObjectives or {}
										attObjectives[o.objectiveID] = o
									end
								elseif o.g and o.__type == "RawText" then
									FindObjectives(o.g)
								end
							end
						end
						if reference.g and merged then FindObjectives(reference.g) end
						for i,objective in ipairs(objectives) do
							local text = objective.text;
							if text then
								if text:sub(1,2) == " :" then
									text = RETRIEVING_DATA .. text:sub(2);
									reference.working = true;
								else
									local a, b = (" "):split(text);
									if b == "" then
										text = a .. " " .. RETRIEVING_DATA;
										reference.working = true;
									end
								end
							else
								text = RETRIEVING_DATA;
								reference.working = true;
							end

							local attObjective = attObjectives and attObjectives[i]
							if attObjective then
								merged[attObjective] = true
								-- (no row indicator: the completion already shows on the right)
								local prefix = ""
								local icon = attObjective.icon
								if icon then prefix = "|T" .. icon .. ":0|t " end
								tooltipInfo[#tooltipInfo+1] = {
									left = "  " .. prefix .. text,
									right = app.GetProgressTextForRow(attObjective, true),
									r = 1, g = 1, b = 1,
									wrap = true,
								}
							else
								-- (lines without an ATT Objective still get the icon an Objective falls back to,
								-- so they line up with the merged lines of the same quest)
								if attObjectives then
									text = "|T" .. (reference.icon or 311226) .. ":0|t " .. text
								end
								tooltipInfo[#tooltipInfo+1] = {
									left = "  " .. text,
									right = app.GetCompletionIcon(objective.finished or questComplete),
									r = 1, g = 1, b = 1,
									wrap = true,
								}
							end
						end
					end
				end
			end
		end,
	});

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
			-- A hyperlink's search result has no chain window. The hovered row
			-- supplies the character context for prerequisites and follow-ups.
			local icon = IsOneTimeQuestUnavailable(q, app.ActiveRowReference or reference)
				and app.UI.UnavailableOnCharacterIcon or app.GetCompletionIcon(q.saved)
			text = icon .. " [" .. q.questID .. "] " .. text
			mapID = app.GetBestMapForGroup(q, currentMapID);
			if mapID and mapID ~= currentMapID then text = text .. " (" .. app.GetMapName(mapID) .. ")"; end
			info[#info + 1] = { left = text }
		end
	end

	--- Show the account limit and, if known, the character who used it.
	---@param _ ATTInformationType
	---@param reference {questID?: integer, isOneTimeQuestUnavailable?: boolean}
	---@param tooltipInfo ATTTooltipLine[]
	local function AddOneTimeQuestInfo(_, reference, tooltipInfo)
		if not reference.questID then return end
		local ownerGUID = OneTimeQuests[reference.questID]
		if ownerGUID == nil then return end

		---@type ATTTooltipLine
		local line = { left = L.QUEST_ONCE_PER_ACCOUNT }
		if ownerGUID then
			local owner = ATTCharacterData[ownerGUID]
			line.right = L.COMPLETED_BY:format(owner and owner.text or UNKNOWN)
		else
			line.color = "ffcf271b"
		end
		tooltipInfo[#tooltipInfo + 1] = line
		if reference.isOneTimeQuestUnavailable then
			-- Avoid caching UNKNOWN when loading a checkout before its next Parser export.
			local reason = rawget(L, "QUEST_UNAVAILABLE_ON_CHARACTER_TOOLTIP")
				or "Another character has already completed this once-per-account quest."
			tooltipInfo[#tooltipInfo + 1] = { left = reason, wrap = true }
		end
	end

	app.Settings.CreateInformationType("OneTimeQuest", {
		text = "OneTimeQuest",
		priority = 11001, HideCheckBox = true, ForceActive = true,
		Process = AddOneTimeQuestInfo,
	})
	app.Settings.CreateInformationType("QuestPreReqs", {
		text = "QuestPreReqs",
		priority = 11002, HideCheckBox = true, ForceActive = true,
		Process = function(t, reference, tooltipInfo)
			-- Show Quest Prereqs. When only some of them are needed (sqreq), the list
			-- disappears once enough are completed. Debug Mode always lists everything.
			local isDebugMode = app.MODE_DEBUG;
			local one, many = reference.sourceQuest, reference.sourceQuests;
			if (one or many) and (isDebugMode or not reference.saved) then
				local prereqs, bc, bestMatch, sqs = {}, {}, nil, nil;
				local sq
				-- How many more quests are needed; nil when all of them are
				local needed = reference.sqreq
				if needed then
					for _,sourceQuestID in app.EachID(one, many) do
						if IsQuestFlaggedCompleted(sourceQuestID) then
							needed = needed - 1
						end
					end
				end
				for _,sourceQuestID in app.EachID(one, many) do
					if sourceQuestID > 0 and (isDebugMode or not IsQuestFlaggedCompleted(sourceQuestID)) then
						sqs = SearchForField("questID", sourceQuestID);
						if #sqs > 0 then
							for j=1,#sqs do
								sq = sqs[j]
								if sq.questID == sourceQuestID and not sq.objectiveID then
									if isDebugMode or (not IsQuestFlaggedCompleted(sourceQuestID) and app.GroupFilter(sq)) then
										if sq.sourceQuest or sq.sourceQuests then
											-- Always prefer the source quest with additional source quest data.
											bestMatch = sq;
										elseif not sq.itemID and (not bestMatch or not (bestMatch.sourceQuest or bestMatch.sourceQuests)) then
											-- Otherwise try to find the version of the quest that isn't an item.
											bestMatch = sq;
										end
									end
								end
							end
							if bestMatch then
								if bestMatch.isBreadcrumb then
									bc[#bc + 1] = bestMatch;
								else
									prereqs[#prereqs + 1] = bestMatch;
								end
								bestMatch = nil;
							end
						else
							prereqs[#prereqs + 1] = createQuest(sourceQuestID);
						end
					end
				end
				if #prereqs > 0 and (isDebugMode or not needed or needed > 0) then
					tooltipInfo[#tooltipInfo + 1] = {
						left = L.PREREQUISITE_QUESTS,
						wrap = true,
					};
					if needed and needed > 0 and needed < #prereqs then
						tooltipInfo[#tooltipInfo + 1] = {
							left = L.PREREQUISITE_QUESTS_ANY:format(needed),
							wrap = true,
						};
					end
					AddQuestInfoToTooltip(tooltipInfo, prereqs, reference);
				end
				if bc and #bc > 0 then
					tooltipInfo[#tooltipInfo + 1] = {
						left = L.BREADCRUMBS_WARNING,
						wrap = true,
					};
					AddQuestInfoToTooltip(tooltipInfo, bc, reference);
				end
			end
		end,
	})
	app.Settings.CreateInformationType("QuestLock", {
		text = "QuestLock",
		priority = 11003, HideCheckBox = true, ForceActive = true,
		Process = function(t, reference, tooltipInfo)
			-- Party Sync cannot restore a spent account completion. Keep the
			-- follow-ups and lock criteria useful without suggesting a replay.
			local unavailable = reference.isOneTimeQuestUnavailable
			local lockedWarning;
			if reference.isBreadcrumb then
				tooltipInfo[#tooltipInfo + 1] = {
					left = L.THIS_IS_BREADCRUMB,
					color = app.Colors.Breadcrumb,
				}
				local nextQuests = reference.nextQuests
				if nextQuests then
					local isBreadcrumbAvailable = true;
					local nextq, nq = {}, nil;
					local nextQuestID
					for i=1,#nextQuests do
						nextQuestID = nextQuests[i]
						if nextQuestID > 0 then
							nq = Search("questID", nextQuestID, "field");
							-- existing quest group
							if nq then
								nextq[#nextq + 1] = nq
							else
								nextq[#nextq + 1] = createQuest(nextQuestID)
							end
							if IsQuestFlaggedCompleted(nextQuestID) then
								isBreadcrumbAvailable = false;
							end
						end
					end
					if unavailable then
						tooltipInfo[#tooltipInfo + 1] = { left = L.UPON_COMPLETION }
						AddQuestInfoToTooltip(tooltipInfo, nextq, reference)
					elseif isBreadcrumbAvailable then
						-- The character is able to accept the breadcrumb quest without Party Sync
						tooltipInfo[#tooltipInfo + 1] = {
							left = L.BREADCRUMB_PARTYSYNC,
						}
						AddQuestInfoToTooltip(tooltipInfo, nextq, reference);
					elseif reference.DisablePartySync == false then
						-- unknown if party sync will function for this Thing
						tooltipInfo[#tooltipInfo + 1] = {
							left = L.BREADCRUMB_PARTYSYNC_4,
							color = app.Colors.LockedWarning,
						}
						AddQuestInfoToTooltip(tooltipInfo, nextq, reference);
					elseif not reference.DisablePartySync then
						-- The character won't be able to accept this quest without the help of a lower level character using Party Sync
						tooltipInfo[#tooltipInfo + 1] = {
							left = L.BREADCRUMB_PARTYSYNC_2,
							color = app.Colors.LockedWarning,
						}
						AddQuestInfoToTooltip(tooltipInfo, nextq, reference);
					else
						-- known to not be possible in party sync
						tooltipInfo[#tooltipInfo + 1] = {
							left = L.DISABLE_PARTYSYNC,
						}
					end
					lockedWarning = true;
				end
			end

			-- Show information about it becoming locked due to some criteria
			local lockCriteria = reference.lc;
			if lockCriteria then
				-- list the reasons this may become locked due to lock criteria
				local critKey, critValue;
				local critFunc;
				tooltipInfo[#tooltipInfo + 1] = {
					left = L.UNAVAILABLE_WARNING_FORMAT:format(lockCriteria[1]),
					color = app.Colors.LockedWarning,
				}
				for i=2,#lockCriteria,2 do
					critKey = lockCriteria[i];
					critValue = lockCriteria[i + 1];
					critFunc = criteriaFuncs[critKey];
					if critFunc then
						local label = criteriaFuncs["label_"..critKey];
						local text = tostring(criteriaFuncs["text_"..critKey](critValue))
						-- TODO: probably a more general way to check this on lines that can be retrieving
						if not reference.working and IsRetrieving(text) then
							reference.working = true
						end
						tooltipInfo[#tooltipInfo + 1] = {
							left = app.GetCompletionIcon(critFunc(critValue)).." "..label..": "..text,
						}
					end
				end
			end
			local altQuests = reference.altQuests;
			if altQuests then
				-- list the reasons this may become locked due to altQuests specifically
				local critValue;
				local critFunc = criteriaFuncs.questID;
				local label = criteriaFuncs.label_questID;
				local text;
				tooltipInfo[#tooltipInfo + 1] = {
					left = L.UNAVAILABLE_WARNING_FORMAT:format(1),
					color = app.Colors.LockedWarning,
				}
				for i=1,#altQuests,1 do
					critValue = altQuests[i];
					if critFunc then
						text = criteriaFuncs.text_questID(critValue);
						tooltipInfo[#tooltipInfo + 1] = {
							left = app.GetCompletionIcon(critFunc(critValue)).." "..label..": "..text,
						}
					end
				end
			end

			-- it is locked and no warning has been added to the tooltip
			if not unavailable and not lockedWarning and reference.locked then
				if reference.DisablePartySync == false then
					-- unknown if party sync will function for this Thing
					tooltipInfo[#tooltipInfo + 1] = {
						left = L.BREADCRUMB_PARTYSYNC_4,
						color = app.Colors.LockedWarning,
					}
				elseif not reference.DisablePartySync then
					-- should be possible in party sync
					tooltipInfo[#tooltipInfo + 1] = {
						left = L.BREADCRUMB_PARTYSYNC_3,
						color = app.Colors.LockedWarning,
					}
				else
					-- known to not be possible in party sync
					tooltipInfo[#tooltipInfo + 1] = {
						left = L.DISABLE_PARTYSYNC,
					}
				end
			end
		end,
	})
	app.Settings.CreateInformationType("timeRemaining", {
		text = "Time Remaining",
		priority = 2.2,
		HideCheckBox = true,
		ForceActive = true,
		Process = function(t, reference, tooltipInfo)
			local timeRemaining = reference.timeRemaining
			if timeRemaining then
				tooltipInfo[#tooltipInfo + 1] = {
					left = app.GetColoredTimeRemaining(timeRemaining),
				}
			end
		end,
	})
end);

-- Game Events that trigger visual updates, but no computation updates.
-- Quest log changes only change the Update outcome of cached search results (progress, locks), so those are re-updated
-- on their next use instead of being rebuilt. That mark is cheap, so it doesn't wait for combat to end
local softRefresh = function()
	wipe(LockedQuestCache)
	wipe(LockedBreadcrumbCache)
	app.CallbackHandlers.DelayedCallback(app.MarkSearchResultsForUpdate, 0.25)
end;
-- New bag items are the same: item counts (Cost progress, quest items) are read during the Update and when the
-- tooltip text is built. Which Costs count as owned is only recalculated with the Costs themselves, never from a bag
-- event, so what a result is filled with doesn't change here.
app.AddEventRegistration("CRITERIA_UPDATE", RefreshAllQuestInfo)
app.AddEventRegistration("BAG_NEW_ITEMS_UPDATED", softRefresh)
-- QUEST_WATCH_UPDATE can arrive before the client has the new objective counts, and a result re-updated in between would
-- keep the old count, so its mark waits a second. (a callback of its own: one which softRefresh already has waiting
-- would otherwise take the place of the later one)
local function MarkAfterQuestProgress()
	app.MarkSearchResultsForUpdate()
end
app.AddEventRegistration("QUEST_WATCH_UPDATE", function()
	wipe(LockedQuestCache)
	wipe(LockedBreadcrumbCache)
	app.CallbackHandlers.DelayedCallback(MarkAfterQuestProgress, 1)
end)
-- An Objective which is finished may leave the list (see OnSetVisibilityForObjective), and the game doesn't say
-- which quest a quest log update is about. So this keeps how many Objectives of each quest in the quest log are
-- finished, and only the quests where that changed have their groups Updated: the windows themselves only draw their
-- rows anew for a quest log update (see Window Definitions).
-- It also keeps the progress of each quest, and marks the cached search results only when some of it changed: most
-- quest log updates change nothing (opening or closing the world map sends one), and marking for each of them would
-- leave the cached results and tooltips of little use.
if app.SupportsObjectives then
	local GetNumQuestLogEntries = C_QuestLog.GetNumQuestLogEntries or GetNumQuestLogEntries;
	local C_QuestLog_GetInfo = C_QuestLog.GetInfo;
	local GetQuestLogTitle = GetQuestLogTitle;
	-- The number of finished Objectives of the quest (-1 when all of it is done), and the counts of them all together
	local function GetObjectiveState(questID)
		if C_QuestLog_IsComplete(questID) then return -1, -1; end
		local objectives = C_QuestLog_GetQuestObjectives(questID);
		local finished, progress = 0, 0;
		if objectives then
			local objective;
			for i=1,#objectives do
				objective = objectives[i];
				if objective.finished then finished = finished + 1; end
				progress = progress + (objective.numFulfilled or 0);
			end
		end
		return finished, progress;
	end
	local ObjectiveStates, ObjectiveProgress, InLog = {}, {}, {};
	-- The items an Objective uses are costs while its quest is in the quest log and it isn't finished (see
	-- collectibleAsCost), and the cost update of a quest only walks up from it, so its Objectives are sent through it
	local function UpdateObjectiveCosts(questID)
		local quests = app.SearchForField("questID", questID);
		if not quests then return; end
		local g, o;
		for j=1,#quests do
			g = quests[j].g;
			if g then
				for k=1,#g do
					o = g[k];
					if o.objectiveID and (o.providers or o.cost) then
						app.HandleEvent("OnSearchResultUpdate", o);
					end
				end
			end
		end
	end
	-- The first check after loading Updates every quest in the quest log: windows built before the quest log was
	-- ready (e.g. popouts restored by a reload) hid their Objectives, and nothing else would show them again
	local FirstCheck = true;
	local function CheckObjectiveStates()
		local count = GetNumQuestLogEntries and GetNumQuestLogEntries() or 0;
		local questID, state, progress, isHeader, info, _;
		local changed, costs, progressed;
		wipe(InLog);
		for i=1,count do
			questID = nil;
			if C_QuestLog_GetInfo then
				info = C_QuestLog_GetInfo(i);
				if info and not info.isHeader then questID = info.questID; end
			elseif GetQuestLogTitle then
				_, _, _, isHeader, _, _, _, questID = GetQuestLogTitle(i);
				if isHeader then questID = nil; end
			end
			if questID and questID > 0 then
				InLog[questID] = true;
				state, progress = GetObjectiveState(questID);
				if ObjectiveProgress[questID] ~= progress then
					ObjectiveProgress[questID] = progress;
					progressed = true;
				end
				if ObjectiveStates[questID] ~= state then
					-- (one which is new to the quest log is Updated for that already, see QUEST_ACCEPTED)
					if ObjectiveStates[questID] ~= nil or FirstCheck then
						if not changed then changed = {}; end
						changed[#changed + 1] = questID;
					end
					if not costs then costs = {}; end
					costs[#costs + 1] = questID;
					ObjectiveStates[questID] = state;
				end
			end
		end
		if count > 0 then FirstCheck = nil; end
		for id in pairs(ObjectiveStates) do
			if not InLog[id] then
				ObjectiveStates[id] = nil;
				ObjectiveProgress[id] = nil;
				-- a quest which left the quest log (turned in or abandoned) no longer needs its Objectives' items
				if not costs then costs = {}; end
				costs[#costs + 1] = id;
			end
		end
		if progressed then app.MarkSearchResultsForUpdate(); end
		if changed then
			for i=1,#changed do
				app.UpdateRawID("questID", changed[i], app.DirectGroupUpdate, true);
			end
		end
		if costs then
			for i=1,#costs do
				UpdateObjectiveCosts(costs[i]);
			end
		end
	end
	-- QUEST_LOG_UPDATE is sent very often, so the checks are kept this many seconds apart (as the quest sweeps are, see
	-- SWEEP_COOLDOWN), in combat as well: updates meanwhile are merged into one further check
	local OBJECTIVE_CHECK_COOLDOWN = 3
	app.AddEventRegistration("QUEST_LOG_UPDATE", function()
		CallbackThrottled(CheckObjectiveStates, 1, OBJECTIVE_CHECK_COOLDOWN, true)
	end)
end
-- Objectives need to be updated, whereas without them the Quest group itself can just be redrawn
local QuestEventUpdateFunction = app.SupportsObjectives and app.DirectGroupUpdate or app.DirectGroupRedraw
app.AddEventRegistration("QUEST_ACCEPTED", function(questLogIndex, questID)
	if not questID then questID = questLogIndex; end	-- NOTE: In Classic there's an extra parameter.
	softRefresh();
	if not questID then return end
	-- app.PrintDebug("QUEST_ACCEPTED",questID)
	ResetQuestName(questID)
	PrintQuestInfoViaCallback(questID, true);
	CheckFollowupQuests(questID);
	app.UpdateRawID("questID", questID, QuestEventUpdateFunction, true)
end)
app.AddEventRegistration("QUEST_REMOVED", function(questID)
	if not questID then return end
	softRefresh();
	-- app.PrintDebug("QUEST_REMOVED",questID)
	app.UpdateRawID("questID", questID, QuestEventUpdateFunction, true)
end)
app.AddEventRegistration("QUEST_TURNED_IN", function(questID)
	if not questID then return end
	LastQuestTurnedIn = questID;
	if not MostRecentQuestTurnIns then
		MostRecentQuestTurnIns = {questID}
		app.MostRecentQuestTurnIns = MostRecentQuestTurnIns
	else
		tinsert(MostRecentQuestTurnIns, 1, questID);
		if #MostRecentQuestTurnIns > 5 then
			MostRecentQuestTurnIns[6] = nil;
		end
	end
	RefreshQuestInfo(questID);
	wipe(QuestWithReputationCostCollectibles);
end)

-- popout handler for Quest Items group
local function AddQuestItems(group)
	local g, added = {}, {}
	local function AddQuestItem(itemID)
		if not itemID or added[itemID] then return end
		added[itemID] = true
		g[#g + 1] = app.CreateItem(itemID, {OnSetVisibility=app.AlwaysShowUpdate})
	end

	for _,itemID in app.EachID(group.qi, group.qis) do
		AddQuestItem(itemID)
	end
	-- items used by a quest are often listed as providers on the quest or on its objectives
	local function AddProviderItems(providers)
		if not providers then return end
		for _,provider in ipairs(providers) do
			if provider[1] == "i" then
				AddQuestItem(provider[2])
			end
		end
	end
	if group.questID then
		AddProviderItems(group.providers)
		local children = group.g
		if children then
			for _,child in ipairs(children) do
				if child.objectiveID then
					AddProviderItems(child.providers)
				end
			end
		end
	end
	if #g == 0 then return end

	-- Show Quest Items
	local questItems = app.CreateRawText(L.QUEST_ITEMS, {
		icon = 133736,
		OnUpdate = app.AlwaysShowUpdate,
		OnClick = app.UI.OnClick.IgnoreRightClick,
		skipFull = true,
		skipContains = true,
		SortPriority = -2.95,
		g = g,
	})
	app.NestObject(group, questItems);
end
app.AddEventHandler("OnNewPopoutGroup", AddQuestItems)

-- popout handler for Quest Mobs group: creatures (cr/crs) and NPC providers on a quest or its objectives
local function AddQuestMobs(group)
	if not group.questID then return end

	local g, added = {}, {}
	local function AddQuestMob(npcID)
		if not npcID or npcID < 1 or added[npcID] then return end
		added[npcID] = true
		g[#g + 1] = app.CreateNPC(npcID, {OnSetVisibility=app.AlwaysShowUpdate})
	end
	local function AddMobsFrom(ref)
		for _,npcID in app.EachID(ref.cr, ref.crs) do
			AddQuestMob(npcID)
		end
		local providers = ref.providers
		if providers then
			for _,provider in ipairs(providers) do
				if provider[1] == "n" then
					AddQuestMob(provider[2])
				end
			end
		end
	end

	AddMobsFrom(group)
	local children = group.g
	if children then
		for _,child in ipairs(children) do
			if child.objectiveID then
				AddMobsFrom(child)
			end
		end
	end
	if #g == 0 then return end

	-- Show Quest Mobs
	local questMobs = app.CreateRawText(L.QUEST_MOBS or "Quest Mobs", {
		icon = app.asset("Interface_Zone_drop"),
		collapsedByDefault = true,
		-- shown only while Quest Objectives are enabled
		OnUpdate = function(data)
			data.visible = app.Settings.Collectibles.QuestObjectives and true or false
			return true
		end,
		OnClick = app.UI.OnClick.IgnoreRightClick,
		skipFull = true,
		skipContains = true,
		SortPriority = -2.94,
		g = g,
	})
	app.NestObject(group, questMobs);
end
app.AddEventHandler("OnNewPopoutGroup", AddQuestMobs)

-- popout handler for Objectives group: keeps a quest's objectives off the root of the popout
-- (registered after Quest Items/Mobs, which read the objectives from the root first)
local function GroupQuestObjectives(group)
	if not group.questID then return end
	local children = group.g
	if not children then return end

	local objectives, others = {}, {}
	for _,child in ipairs(children) do
		if child.objectiveID then
			objectives[#objectives + 1] = child
		else
			others[#others + 1] = child
		end
	end
	if #objectives == 0 then return end
	group.g = others

	-- Show Objectives
	-- no AlwaysShowUpdate: the header only shows while at least one of its objectives is visible
	local questObjectives = app.CreateRawText(L.OBJECTIVES, {
		icon = DefaultQuestIcon,
		OnClick = app.UI.OnClick.IgnoreRightClick,
		skipFull = true,
		skipContains = true,
		SortPriority = -2.96,
		g = objectives,
	})
	app.NestObject(group, questObjectives);
end
app.AddEventHandler("OnNewPopoutGroup", GroupQuestObjectives)


-- Quest Nesting Behaviours
--- A quest in a chain tracks this character's progress, including Party Sync replays.
---@class ATTQuestChainEntry: ATTOneTimeQuest
---@field locked? boolean
---@field trackable? boolean
---@field nestedSkipped? boolean
---@field parent? {questID?: integer, saved?: boolean, nestedSkipped?: boolean}

--- Count required steps, including repeatables, and propagate skipped breadcrumbs.
---@param quest ATTQuestChainEntry
---@return boolean?
local function IsNestedQuestCollectible(quest)
	if quest.locked and not app.Settings:Get("Thing:QuestsLocked") then return end
	if quest.saved then return true end
	local parent = quest.parent
	if parent and (parent.nestedSkipped or parent.questID and parent.saved) then
		quest.nestedSkipped = true
		return
	end
	-- A step completed by another character explains the path but cannot be earned again.
	if quest.isOneTimeQuestUnavailable then return end
	if quest.trackable and rawget(quest, "collectible") then return end
	return true
end

--- Only a step saved by this character contributes to chain progress.
---@param quest ATTQuestChainEntry
---@return ATTCollectionState|false|nil
local function GetNestedQuestCredit(quest)
	return quest.saved and CollectionState.Direct
end

--- Keep unsaved or replayable steps visible even when they have no progress.
---@param quest ATTQuestChainEntry
---@return boolean|ATTVisibility
local function OnSetVisibilityForNestedQuest(quest)
	if quest.isOneTimeQuestUnavailable then return Visibility.ShowWithParents end
	return not IsQuestSaved(quest.questID)
end

-- Class fields are getters. The update pass invokes the returned callback.
local function GetNestedQuestVisibilityHandler()
	return OnSetVisibilityForNestedQuest
end

local Wrap = app.WrapObject
local CreateNestedQuest = app.ExtendClass("Quest", "QuestNested", "questID", {
	RefreshCollectionOnly = true,
	IsClassIsolated = true,
	collectible = IsNestedQuestCollectible,
	collected = GetNestedQuestCredit,
	OnSetVisibility = GetNestedQuestVisibilityHandler,
})
-- Preserve the source quest's details while applying the chain rules above.
local function WrapNestedQuest(base)
	return Wrap(CreateNestedQuest(), base)
end

local _reportedBadQuestSequence;
local BackTraceChecks = {};
local function BackTraceForSelf(parents, questID, checkQuestID)
	-- Traces backwards in the sequence for 'questID' via parent relationships within 'parents' to see if 'checkQuestID' is reached and returns true if so
	-- app.PrintDebug("Backtrace",questID)
	wipe(BackTraceChecks);
	local next = parents[questID];
	while next and not BackTraceChecks[next] do
		-- app.PrintDebug("->",next)
		if next == checkQuestID then return true; end
		BackTraceChecks[next] = 1;
		next = parents[next];
	end

	-- looping quest sequence exists
	if next and BackTraceChecks[next] then
		app.report("Looping Quest Chain encountered!",next)
		return true;
	end
end
-- QUEST CHAIN STARTERS --
-- The Items which start a quest, as an array: its 'qs' or 'qss' and any Item in its providers. Returns nil when it has none, or
-- isn't a quest.
local function GetStarterItemIDs(quest)
	if quest.key ~= "questID" then return end
	local itemIDs = app.ListIDs(quest.qs, quest.qss)
	local providers = quest.providers
	if providers then
		for _,p in ipairs(providers) do
			if p[1] == "i" and not (itemIDs and app.contains(itemIDs, p[2])) then
				itemIDs = itemIDs or {}
				itemIDs[#itemIDs + 1] = p[2]
			end
		end
	end
	return itemIDs
end
-- The quests which have to be done to obtain the given Source of an Item, as an array: the quest which rewards it,
-- otherwise the source quests closest to it. Returns nil when that Source doesn't need any quest.
local function GetQuestsForItemSource(source)
	while source do
		if source.key == "questID" then return { source.questID } end
		local sqs = app.ListIDs(source.sourceQuest, source.sourceQuests)
		if sqs then return sqs end
		source = source.parent
	end
end
-- Adds the quests which have to be done to obtain an Item that starts 'questID' into the array 'sourceQuests'.
-- Nothing is added when the Item can be obtained without them: it has a Source which doesn't need a quest, or it can be
-- traded (i.e. bought from another player).
local function AddStarterSourceQuests(sourceQuests, questID, itemID)
	local sources = Search("itemID", itemID, "field", true)
	if not sources then return end
	local required = {}
	for i=1,#sources do
		local source = sources[i]
		local b = source.b
		if not b or b == 0 or b == 2 then return end
		local quests = GetQuestsForItemSource(source)
		if not quests then return end
		for j=1,#quests do required[#required + 1] = quests[j] end
	end
	for i=1,#required do
		local sq = required[i]
		-- (an Item listed under the quest which it starts says nothing about where it comes from)
		if sq ~= questID and not app.contains(sourceQuests, sq) then
			sourceQuests[#sourceQuests + 1] = sq
		end
	end
end
-- Everything which comes before a quest in its chain, as a new array: its source quests and the quests which have to
-- be done to obtain the Item that starts it. Returns nil when there is nothing before it.
local function GetChainSourceQuests(quest)
	local sourceQuests = app.ListIDs(quest.sourceQuest, quest.sourceQuests) or {}
	local itemIDs = GetStarterItemIDs(quest)
	if itemIDs then
		for i=1,#itemIDs do
			AddStarterSourceQuests(sourceQuests, quest.questID, itemIDs[i])
		end
	end
	if #sourceQuests > 0 then return sourceQuests end
end
-- Shows the Items which start a quest directly under the quest, so that their tooltip and Source are at hand
local function NestStarterItems(questRef)
	local itemIDs = GetStarterItemIDs(questRef)
	if not itemIDs then return end
	for i=1,#itemIDs do
		local item = Search("itemID", itemIDs[i], "field")
		item = item and app.CloneClassInstance(item, true) or app.CreateItem(itemIDs[i])
		-- Make sure to always show the Quest starting item
		item.OnSetVisibility = app.ReturnTrue;
		app.NestObject(questRef, item, nil, 1);
	end
end
-- Calls 'add' with each quest that is started by an Item within 'group', without looking into other quests in there
local function ForEachQuestStartedWithin(group, add)
	local itemID = group.itemID
	if itemID then
		local results = SearchForField("qItemID", itemID)
		for i=1,#results do
			local o = results[i]
			-- (the objectives which an Item provides are in there as well)
			if o.key == "questID" then add(o) end
		end
	end
	local g = group.g
	if g then
		for i=1,#g do
			if g[i].key ~= "questID" then ForEachQuestStartedWithin(g[i], add) end
		end
	end
end
-- Calls 'add' with each quest that 'questID' directly leads to: those which list it as a source quest, and those
-- started by an Item which can only be obtained by doing it
local function ForEachFollowupQuest(questID, add)
	local function addStarted(o)
		local sqs = GetChainSourceQuests(o)
		if sqs and app.contains(sqs, questID) then add(o) end
	end
	local results = SearchForField("sourceQuestID", questID)
	for i=1,#results do
		local o = results[i]
		if o.key == "questID" then add(o) else ForEachQuestStartedWithin(o, addStarted) end
	end
	results = SearchForField("questID", questID)
	for i=1,#results do
		local o = results[i]
		if o.key == "questID" and o.questID == questID then ForEachQuestStartedWithin(o, addStarted) end
	end
end
-- END QUEST CHAIN STARTERS --
-- Whether the quests mapped by MapSourceQuestsRecursive keep their content (rewards and such): the Flat layout lists
-- each quest on its own, while the other layouts nest the quests inside of each other instead
local MapSourceQuestsWithContent
local function MapSourceQuestsRecursive(parentQuestID, questID, currentDepth, depths, parents, refs, inFilters)
	if not questID then return; end

	-- Compare current depth to existing depth in 'depths' if the current parent of the questID is already in filters
	local prevDepth = depths[questID];
	local currentParent = parents[questID];
	-- app.PrintDebug("MSQR",questID,currentParent,prevDepth,"=>",parentQuestID,currentDepth)
	-- Ignore repeating MSQR logic for the same parent/quest if the filterability of the two possible parents is not different
	if prevDepth and prevDepth >= currentDepth and (inFilters[currentParent] == inFilters[parentQuestID]) then
		-- app.PrintDebug("Ignore Depth Quest",questID,"@",currentDepth,"Previous",prevDepth)
		return;
	end

	-- Find the quest being added (either existing clone or new search)
	local questRef = refs[questID];
	if questRef then
		-- Verify this quest isn't in the current parent chain
		if BackTraceForSelf(parents, parentQuestID, questID) then
			-- app.PrintDebug("Ignore Backtrace Quest",questID)
			return;
		else
			-- maybe a better fix at some point? still possible to write really strange quest sequences that can trigger this
			if currentDepth > 1000 then
				if not _reportedBadQuestSequence then
					_reportedBadQuestSequence = true;
					app.report("Likely bad Quest chain sequence encountered @ 1000 depth for",questID);
				end
				return;
			end
			-- app.PrintDebug("Not in Backtrace",questID)
		end
	else
		questRef = Search("questID",questID,"key") or Search("questID",questID,"field");
		if not questRef then
			app.report("Failed to find Source Quest",questID)
			return;
		end

		-- Save this questRef (depth doesn't change the ref so only clone it once)
		questRef = WrapNestedQuest(app.CloneClassInstance(questRef, not MapSourceQuestsWithContent))

		-- The quests needed to obtain the Item which starts it are part of the chain
		questRef.sourceQuests = GetChainSourceQuests(questRef)
		questRef.sourceQuest = nil
		NestStarterItems(questRef)

		questRef.SortType = "Total"
		refs[questID] = questRef;
	end

	-- Save the new depth that this questID will be placed if it has a parent
	depths[questID] = currentDepth;
	-- Save the parentQuestID for this questID, but only if this quest has no parent yet, or specifically meets character filters for a different parent
	if not currentParent then
		-- app.PrintDebug("New Current Parent",questID,"=>",parentQuestID)
		parents[questID] = parentQuestID;
	-- Quest is re-assigned to another in-filter parent because the current parent does not meet the character filters
	elseif currentParent ~= parentQuestID and not inFilters[currentParent] and inFilters[parentQuestID] then
		-- app.PrintDebug("New Filtered Parent",questID,"=>",parentQuestID,"--",currentParent)
		parents[questID] = parentQuestID;
	end

	-- Traverse recursive quests via 'sourceQuests'
	local sqs = questRef.sourceQuests;
	if not sqs then return; end

	-- Mark the new depth
	local nextDepth = currentDepth + 1;
	for _,sq in ipairs(sqs) do
		-- Recurse against sourceQuests of sq
		MapSourceQuestsRecursive(questID, sq, nextDepth, depths, parents, refs, inFilters);
	end
end

local function NestSourceQuests(questChainRoot, group)
	-- Create a copy of the root group
	-- (every quest of this layout is a QuestNested as in the other layouts, so that it shows what this character has done
	-- whichever way its row gets updated or drawn, and not what the Account-Wide Quests setting makes of it)
	local root = app.__CreateObject(group);
	if root.questID then root = WrapNestedQuest(root) end
	-- without the headers which a popout adds to its root (Source(s), Cost...): the chain is built before those on a new
	-- popout, but they are there when the chain of an open popout is built again (see app.RebuildQuestChains)
	local rootGroups = root.g
	if rootGroups then
		for i=#rootGroups,1,-1 do
			if rootGroups[i].sourceIgnored then tremove(rootGroups, i) end
		end
	end
	local g = { root };

	local sourceQuests, sourceQuest, subSourceQuests, prereqs = questChainRoot.sourceQuests, nil, nil, nil;
	local addedQuests = {};
	-- (the Item which starts a quest can come from later in its own chain)
	if root.questID then addedQuests[root.questID] = true end
	while sourceQuests and #sourceQuests > 0 do
		subSourceQuests = {}; prereqs = {};
		for i,sourceQuestID in ipairs(sourceQuests) do
			if not addedQuests[sourceQuestID] then
				addedQuests[sourceQuestID] = true;
				local qs = sourceQuestID < 1 and SearchForField("npcID", math.abs(sourceQuestID)) or SearchForField("questID", sourceQuestID);
				if qs and #qs > 0 then
					local i, sq = #qs,nil;
					while not sq and i > 0 do
						if qs[i].questID == sourceQuestID then sq = qs[i]; end
						i = i - 1;
					end
					-- just throw every sourceQuest into groups since it's specific questID?
					-- continue to force collectible though even without quest tracking since it's a temp window
					-- only reason to include altQuests in search was because of A/H questID usage, which is now cleaned up for quest objects
					local found = nil;
					if sq and sq.questID then
						if sq.parent and sq.parent.questID == sq.questID then
							sq = sq.parent;
						end
						found = sq;
					end
					if found
						-- ensure the character meets the custom collect for the quest
						and app.CheckCustomCollects(found)
						-- ensure the current settings do not filter the quest
						and app.RecursiveGroupRequirementsFilter(found) then
						sourceQuest = WrapNestedQuest(app.__CreateObject(found));
						sourceQuest.visible = true;
						NestStarterItems(sourceQuest)
						local foundSourceQuests = GetChainSourceQuests(found)
						if foundSourceQuests and
							(not found.saved or app.CollectedItemVisibilityFilter(sourceQuest)) then
							-- Mark the sub source quest IDs as marked (as the same sub quest might point to 1 source quest ID)
							for j, subsourceQuests in ipairs(foundSourceQuests) do
								subSourceQuests[subsourceQuests] = true;
							end
						end
					else
						sourceQuest = nil;
					end
				elseif sourceQuestID > 0 then
					-- Create a Quest Object.
					sourceQuest = WrapNestedQuest(createQuest(sourceQuestID, { ['visible'] = true, ['collectible'] = true }));
				else
					-- Create an NPC Object.
					sourceQuest = app.CreateNPC(math.abs(sourceQuestID), { ['visible'] = true });
				end

				-- If the quest was valid, attach it.
				if sourceQuest then prereqs[#prereqs+1] = sourceQuest end
			end
		end

		-- Convert the subSourceQuests table into an array
		sourceQuests = {};
		if #prereqs > 0 then
			for sourceQuestID,i in pairs(subSourceQuests) do
				sourceQuests[#sourceQuests+1] = tonumber(sourceQuestID)
			end
			-- print("Shifted pre-reqs down & next sq layer",#prereqs)
			-- app.PrintTable(sourceQuests)
			-- print("---")
			prereqs[#prereqs+1] = {
				text = L.UPON_COMPLETION,
				description = L.UPON_COMPLETION_DESC,
				icon = 135932,
				visible = true,
				expanded = true,
				g = g,
			}
			g = prereqs;
		end
	end

	-- Clean up the recursive hierarchy. (this removed duplicates)
	sourceQuests = {};
	prereqs = g;
	while prereqs and #prereqs > 0 do
		for i=#prereqs,1,-1 do
			local o = prereqs[i];
			if o.key then
				sourceQuest = o.key .. o[o.key];
				if sourceQuests[sourceQuest] then
					-- Already exists in the hierarchy. Uh oh.
					tremove(prereqs, i);
				else
					sourceQuests[sourceQuest] = true;
				end
			end
		end

		if #prereqs > 1 then
			prereqs = prereqs[#prereqs];
			if prereqs then prereqs = prereqs.g; end
		else
			prereqs = prereqs[#prereqs];
			if prereqs then prereqs = prereqs.g; end
		end
	end

	-- Clean up standalone "Upon Completion" headers.
	prereqs = g;
	repeat
		local n = #prereqs;
		local lastprereq = prereqs[n];
		if lastprereq.text == "Upon Completion" and n > 1 then
			tremove(prereqs, n);
			local g = prereqs[n-1].g;
			if not g then
				g = {};
				prereqs[n-1].g = g;
			end
			if lastprereq.g then
				for i,data in ipairs(lastprereq.g) do
					g[#g+1] = data
				end
			end
			prereqs = g;
		else
			prereqs = lastprereq.g;
		end
	until not prereqs or #prereqs < 1;

	app.NestObjects(questChainRoot, g);
end

-- Will find, clone, and nest into 'root' all known source quests starting from the provided 'root', listing each quest once at the maximum depth that it has been encountered
local function NestSourceQuestsNested(questChainRoot, questID)
	if not questID then
		if not questChainRoot.sourceQuests then return; end
		questID = 0;
	end

	-- Treat the starting questID as an extremely high depth so that it will not be replaced if it is encountered again due to a looping quest chain
	local depths = {[questID] = 9999};
	local parents = {};
	local refs = {[questID] = questChainRoot};
	-- represents quests that had to be confirmed for current character filters
	local inFilters = setmetatable({}, { __index = function(t, key)
		local keyRef = refs[key]
		if not keyRef then
			-- app.PrintDebug("inFilters check for",key,"which had no ref?")
			return false
		end
		local filtered = app.CurrentCharacterFilters(refs[key]) or false
		-- app.PrintDebug("inFilters__index",key,filtered)
		t[key] = filtered
		return filtered
	end})

	-- Map out the relative positions of the entire quest sequence based on depth from the root quest
	-- Find the quest being added
	local questRef = questID > 0 and Search("questID",questID) or app.EmptyTable;
	-- Traverse recursive quests via 'sourceQuests'
	local sqs = GetChainSourceQuests(questRef) or questChainRoot.sourceQuests;
	if not sqs then return; end

	_reportedBadQuestSequence = nil;
	for _,sq in ipairs(sqs) do
		-- Recurse against sourceQuests of sq
		MapSourceQuestsRecursive(questID, sq, 1, depths, parents, refs, inFilters);
	end

	-- app.PrintDebug("depths")
	-- app.PrintTable(depths)
	-- app.PrintDebug("parents")
	-- app.PrintTable(parents)

	-- Perform a pass along the parents table to move clone references into the appropriate parent quest references
	for qID,pID in pairs(parents) do
		app.NestObject(refs[pID], refs[qID]);
	end
end

-- Most quests which the Flat layout lists after the quest itself (a quest early in a zone can lead to most of it)
local MAX_FOLLOWUP_QUESTS = 50
local function SortByChainStep(a, b)
	if a.__chainDepth ~= b.__chainDepth then return a.__chainDepth > b.__chainDepth end
	return a.questID < b.questID
end
-- Lists the whole chain of 'questID' in the order it is played, without nesting: every quest it requires (the
-- earliest first), then what completing it leads to under an 'Upon Completion' header
local function NestSourceQuestsFlat(questChainRoot, questID)
	questID = questID or 0
	local depths = {[questID] = 9999};
	local parents = {};
	local refs = {[questID] = questChainRoot};
	local inFilters = setmetatable({}, { __index = function(t, key)
		local keyRef = refs[key]
		if not keyRef then return false end
		local filtered = app.CurrentCharacterFilters(keyRef) or false
		t[key] = filtered
		return filtered
	end})

	-- The quests it requires, each at the longest distance it has from the quest
	local questRef = questID > 0 and (Search("questID",questID,"key") or Search("questID",questID)) or app.EmptyTable;
	local sqs = GetChainSourceQuests(questRef) or questChainRoot.sourceQuests;
	if sqs then
		_reportedBadQuestSequence = nil;
		MapSourceQuestsWithContent = true
		for _,sq in ipairs(sqs) do
			MapSourceQuestsRecursive(questID, sq, 1, depths, parents, refs, inFilters);
		end
		MapSourceQuestsWithContent = nil
	end
	-- Quests of other classes, races or factions are only there to find the rest of the chain, unless the quest
	-- itself is one of them (e.g. looking at another class's chain)
	local onlyInFilters = questRef ~= app.EmptyTable and app.CurrentCharacterFilters(questRef)
	local steps = {}
	for qID,ref in pairs(refs) do
		if qID ~= questID and (not onlyInFilters or inFilters[qID]) then
			ref.__chainDepth = depths[qID]
			steps[#steps + 1] = ref
		end
	end
	table.sort(steps, SortByChainStep)
	for i=1,#steps do
		local ref = steps[i]
		ref.__chainDepth = nil
		app.NestObject(questChainRoot, ref)
	end

	-- The quests it leads to, and then the ones which those lead to
	if questID < 1 then return end
	local followups = {}
	local listed = {[questID] = true}
	local level, count = { questID }, 0
	local depth = 0
	while #level > 0 and count < MAX_FOLLOWUP_QUESTS do
		depth = depth - 1
		local nextLevel = {}
		for i=1,#level do
			ForEachFollowupQuest(level[i], function(o)
				local nextID = o.questID
				if not nextID or listed[nextID] or refs[nextID] or count >= MAX_FOLLOWUP_QUESTS then return end
				listed[nextID] = true
				nextLevel[#nextLevel + 1] = nextID
				if not onlyInFilters or app.CurrentCharacterFilters(o) then
					count = count + 1
					local ref = WrapNestedQuest(app.CloneClassInstance(o))
					ref.sourceQuests = GetChainSourceQuests(ref)
					ref.sourceQuest = nil
					NestStarterItems(ref)
					ref.SortType = "Total"
					ref.__chainDepth = depth
					followups[#followups + 1] = ref
				end
			end)
		end
		level = nextLevel
	end
	if #followups == 0 then return end
	-- A quest which also requires another of these quests comes after it: order them by their longest path
	-- from the quest (as negative depths, so that the same sort applies)
	local followupDepths = {[questID] = 0}
	for i=1,#followups do followupDepths[followups[i].questID] = followups[i].__chainDepth end
	for _=1,#followups do
		local changed
		for i=1,#followups do
			local ref = followups[i]
			local sqs = ref.sourceQuests
			if sqs then
				for _,sq in ipairs(sqs) do
					local sqDepth = followupDepths[sq]
					if sqDepth and sqDepth - 1 < ref.__chainDepth then
						ref.__chainDepth = sqDepth - 1
						followupDepths[ref.questID] = ref.__chainDepth
						changed = true
					end
				end
			end
		end
		if not changed then break end
	end
	table.sort(followups, SortByChainStep)
	local leadsTo = app.CreateRawText(L.UPON_COMPLETION, {
		description = L.UPON_COMPLETION_DESC,
		icon = 135932,
		OnSetVisibility = app.ReturnTrue,
		OnClick = app.UI.OnClick.IgnoreRightClick,
		skipFull = true,
		skipContains = true,
		SortPriority = 2.0,
	})
	for i=1,#followups do
		local ref = followups[i]
		ref.__chainDepth = nil
		app.NestObject(leadsTo, ref)
	end
	app.NestObject(questChainRoot, leadsTo)
end

local function BuildSourceQuestChain(group)
	if not ((group.key == "questID" and group.questID) or group.sourceQuest or group.sourceQuests) then return end

	GetRelativeValue(group, "window").isQuestChain = true

	-- if the group was created from a popout and thus contains its own pre-req quests already, then clean out direct quest entries from the group
	if group.g then
		local noQuests = {}
		for _,o in pairs(group.g) do
			if o.key ~= "questID" then
				noQuests[#noQuests + 1] = o
			end
		end
		group.g = noQuests
	end

	-- Check to see if Source Quests are listed elsewhere.
	if group.questID and not group.sourceQuest and not group.sourceQuests then
		local questID = group.questID;
		local qs = SearchForField("questID", group.questID);
		if #qs > 1 then
			local sq
			local i = #qs
			while not sq and i > 0 do
				-- found another group with this questID that has sourceQuests listed
				if qs[i].questID == questID and (qs[i].sourceQuest or qs[i].sourceQuests) then sq = qs[i]; end
				i = i - 1;
			end
			-- copy the found sq sourceQuests into the group
			if sq then
				group.sourceQuests = app.ListIDs(sq.sourceQuest, sq.sourceQuests)
			end
		end
	end

	-- (the quests which the Item that starts it comes from are only for the chain, and don't become requirements of the group)
	local sourceQuests = GetChainSourceQuests(group)
	local layout = app.Settings:GetTooltipSetting("QuestChain:Layout")
	-- Show the whole Quest Chain in the order it is played
	if layout == "flat" then
		local questChainHeader = app.CreateRawText(rawget(L, "QUEST_CHAIN") or "Quest Chain", {
			description = rawget(L, "QUEST_CHAIN_DESC") or "The quests this quest requires, in the order they are played, and the quests which completing it leads to.",
			icon = 135932,
			OnSetVisibility = app.ReturnTrue,
			OnClick = app.UI.OnClick.IgnoreRightClick,
			skipFull = true,
			skipContains = true,
			SortPriority = 1.0,	-- follow any raw content in group
			sourceQuests = sourceQuests,
			isQuestChainHeader = true,
			-- (shows the progress of the chain without adding it to the popout's)
			skipParentTotal = true,
		});
		NestSourceQuestsFlat(questChainHeader, group.questID)
		questChainHeader.sourceQuests = nil;
		if questChainHeader.g and #questChainHeader.g > 0 then
			app.NestObject(group, questChainHeader);
		end
		return
	end

	-- Show Quest Prereqs
	if sourceQuests then
		local useNested = layout == "nested";
		local questChainHeader = app.CreateRawText(useNested and L.NESTED_QUEST_REQUIREMENTS or L.QUEST_CHAIN_REQ, {
			description = L.QUEST_CHAIN_REQ_DESC,
			icon = 135932,
			OnSetVisibility = app.ReturnTrue,
			OnClick = app.UI.OnClick.IgnoreRightClick,
			-- sourceIgnored = true,
			skipFull = true,
			skipContains = true,
			SortPriority = 1.0,	-- follow any raw content in group
			SortType = "Total",
			-- copy any sourceQuests into the header in case the root is not actually a quest
			sourceQuests = sourceQuests,
			isQuestChainHeader = true,
			-- (shows the progress of the chain without adding it to the popout's)
			skipParentTotal = true,
		});
		if useNested then
			NestSourceQuestsNested(questChainHeader, group.questID)
		else
			NestSourceQuests(questChainHeader, group)
		end
		app.NestObject(group, questChainHeader);
		questChainHeader.sourceQuests = nil;
	end
end
app.AddEventHandler("OnNewPopoutGroup", BuildSourceQuestChain)
local function ExpandQuestChain(group)
	group.expanded = true
	local g = group.g
	if g then
		for i=1,#g do ExpandQuestChain(g[i]) end
	end
end
-- Rebuilds the quest chain in each open popout, i.e. after the Quest Chains layout was changed
app.RebuildQuestChains = function()
	for _,window in pairs(app.Windows) do
		local data = window.dynamic and window.isQuestChain and window.data
		local g = data and data.g
		if g then
			for i=#g,1,-1 do
				if g[i].isQuestChainHeader then tremove(g, i) end
			end
			BuildSourceQuestChain(data)
			app.AssignChildren(data)
			-- (like the rest of the popout when it was opened)
			for i=1,#g do
				if g[i].isQuestChainHeader then ExpandQuestChain(g[i]) end
			end
			if window:IsVisible() then window:Update(true) end
		end
	end
end

-- These are Items/Currencies rewarded by WQs which are treated as currency but have a 'huge' amount of purchases
-- and are often readily available
local SuperSpammyWorldQuestDrops = {
	-- Items
	-- LEG
	[151568] = true,	-- Primal Sargerite
	-- SL
	[190189] = true,	-- Sandworn Relic

	-- Currencies
	-- LEG
	[1220] = true,	-- Order Resources
	[1508] = true,	-- Veiled Argunite
	[1533] = true,	-- Wakening Essence
	-- BFA
	[1560] = true,	-- War Resources
	-- SL
	[1885] = true,	-- Grateful Offering
	-- DF
	[2003] = true,	-- Dragon Isles Supplies
	-- TWW
	[2815] = true,	-- Resonance Crystals
	-- MID
	[3316] = true,	-- Voidlight Marl
};

-- Quest Harvesting Lib (http://www.wowinterface.com/forums/showthread.php?t=46934)
local QuestHarvester = CreateFrame("GameTooltip", "AllTheThingsQuestHarvester", UIParent, "GameTooltipTemplate");
QuestHarvester.AllTheThingsIgnored = true;

local GetNumQuestLogRewards, HaveQuestRewardData
	= GetNumQuestLogRewards, HaveQuestRewardData;
local function TryPopulateQuestRewards(questObject)
	-- Will attempt to populate the rewards of the quest object into itself or request itself to be loaded
	if not questObject then return end
	local questID = questObject.questID;
	if not questID then
		-- Update the group directly immediately since there's no quest to retrieve
		-- app.PrintDebug("TPQR:No Quest")
		app.DirectGroupUpdate(questObject);
		return;
	end
	-- filling on this will happen immediately prior to filling with API quest rewards so that merging works properly
	questObject.skipFull = true
	-- if we've already requested data for this quest a certain number of times, then ignore making another request
	if not HaveQuestRewardData(questID) and questObject.CanRetry then
		RequestLoadQuestByID(questID, questObject);
		return;
	end

	-- before adding the API items, fill the quest immediately
	questObject.__FillImmediate = true
	questObject.skipFull = nil
	app.FillGroups(questObject)
	-- prevent the group from getting filled again at a later point
	questObject.skipFull = true

	-- local debug = questID == 91093

	-- if debug then app.PrintDebug("TPQR:QuestID",questID) app.PrintTable(questObject) app.PrintTable(questObject.g) app.PrintDebug("--------STARTPOPULATE----------") end

	-- extract base set of quest groups and clean the object
	local baseQuestGroups = questObject.g
	questObject.g = nil
	-- get API set of quest groups
	-- merge ATT Item data into API Items
	-- merge API set into quest groups conditionally

	-- if not HaveQuestRewardData(questID) then
	-- 	app.PrintDebug("TPQR",questID,"Data",HaveQuestData(questID),"RewardData",HaveQuestRewardData(questID),GetNumQuestLogRewards(questID),GetNumQuestLogRewardCurrencies(questID))
	-- end
	---@diagnostic disable-next-line: redundant-parameter
	local numQuestRewards = GetNumQuestLogRewards(questID);
	local skipCollectibleCurrencies = not app.Settings:GetTooltipSetting("WorldQuestsList:Currencies");
	for j=1,numQuestRewards,1 do
		local itemID = select(6, GetQuestLogRewardInfo(j, questID));
		-- if debug then app.PrintDebug("TPQR:REWARDINFO",questID,j,HaveQuestRewardData(questID),GetQuestLogRewardInfo(j, questID),"=>",itemID) end
		if itemID then
			---@diagnostic disable-next-line: inject-field
			QuestHarvester.AllTheThingsProcessing = true;
			---@diagnostic disable-next-line: param-type-mismatch
			QuestHarvester:SetOwner(UIParent, "ANCHOR_NONE");
			---@diagnostic disable-next-line: param-type-mismatch, redundant-parameter
			QuestHarvester:SetQuestLogItem("reward", j, questID);
			---@diagnostic disable-next-line: param-type-mismatch
			local link = select(2, QuestHarvester:GetItem());
			---@diagnostic disable-next-line: inject-field
			QuestHarvester.AllTheThingsProcessing = false;
			QuestHarvester:Hide();
			if link then
				local item = {};
				app.ImportRawLink(item, link);
				if item.itemID then
					-- search will either match through bonusID, modID, or itemID in that priority
					local search = app.SearchForLink(link);
					if search then
						-- find the specific item which the link represents (not sure all of this is necessary with improved search)
						local exactItemID = app.GetGroupItemIDWithModID(item);
						local subItems = {};
						local refinedMatches = app.GroupBestMatchingItems(search, exactItemID);
						-- if debug then app.PrintDebug("Merge with DB Item",exactItemID) app.PrintTable(refinedMatches) end
						if refinedMatches then
							-- move from depth 3 to depth 1 to find the set of items which best matches for the root
							for depth=3,1,-1 do
								if refinedMatches[depth] then
									for _,o in ipairs(refinedMatches[depth]) do
										-- if debug then app.PrintDebug("Merge",app:SearchLink(item)) end
										app.MergeProperties(item, o, true);
										app.NestObjects(item, o.g);	-- no clone since item is cloned later
									end
								end
							end
							-- any matches with depth 0 will be nested
							if refinedMatches[0] then
								-- if debug then app.PrintDebug("SubItems",#refinedMatches[0]) end
								app.ArrayAppend(subItems, refinedMatches[0]);	-- no clone since item is cloned later
							end
						end
						-- then pull in any other sub-items which were not the item itself
						app.NestObjects(item, subItems);	-- no clone since item is cloned later
					end

					-- don't let cached groups pollute potentially inaccurate raw Data
					item.link = nil;
					-- block the group from being filling if the option is not enabled and for various 'currency' items
					if skipCollectibleCurrencies or SuperSpammyWorldQuestDrops[itemID] then
						item.skipFull = true
					end
					app.EnsureObject(item)
					-- if debug then app.PrintDebug("Merged Item",item.itemID,app:SearchLink(item)) end
					app.NestObject(questObject, item, true);
				end
			end
		end
	end

	-- if debug then app.PrintTable(questObject) app.PrintTable(questObject.g) app.PrintDebug("---------POSTITEMS---------") end

	-- Add info for currency rewards as containers for their respective collectibles
	---@diagnostic disable-next-line: redundant-parameter
	local questCurrencies = GetQuestRewardCurrencies(questID) or app.EmptyTable
	local currencyID, cachedCurrency;
	for _,currencyInfo in ipairs(questCurrencies) do
		currencyID = currencyInfo.currencyID
		if currencyID then
			-- app.PrintDebug("TryPopulateQuestRewards_currencies:found",questID,currencyID,questObject.missingCurr)

			currencyID = tonumber(currencyID);
			local item = app.CreateCurrencyClass(currencyID);
			cachedCurrency = Search("currencyID", currencyID, "key");
			app.MergeProperties(item, cachedCurrency, true);
			-- block the group from being filling if the option is not enabled and for various currencies
			if skipCollectibleCurrencies or SuperSpammyWorldQuestDrops[currencyID] then
				item.skipFull = true
			end
			app.NestObject(questObject, item, true);
		end
	end

	-- Troublesome scenarios to test when changing this logic:
	-- BFA emissaries
	-- BFA Azerite armor caches
	-- Argus Rare WQ's + Rare Alt quest
	-- WQ with raw items nested

	-- local debug
	-- if questID == 78663 then
	-- 	debug = true
	-- 	app.Debugging = true
	-- 	app.PrintDebug("CachedCheck",questID)
	-- end

	-- Finally ensure that any cached entries for the quest are copied into this version of the object
	-- Needs to be SearchForField as non-quests can be pulled too
	local cachedQuests = SearchForField("questID", questID);
	if #cachedQuests > 0 then
		-- special care for API provided items
		local apiItems = {};
		if questObject.g then
			for _,item in ipairs(questObject.g) do
				if item.itemID then
					-- if debug then app.PrintDebug("apiItem",app:SearchLink(item)) end
					apiItems[item.itemID] = item;
				end
			end
		end
		local nonItemNested = {};
		local datag
		-- merge in any DB data without replacing existing data
		for _,data in ipairs(cachedQuests) do
			-- if debug then app.PrintDebug("Q=>WQ",data.g and #data.g,app:SearchLink(data)) end
			-- only merge into the quest object properties from an object in cache with this questID
			if data.questID == questID then
				app.MergeProperties(questObject, data, true);
				-- need to exclusively copy cached values for certain fields since normal merge logic will not copy them
				-- ref: quest 49675/58703
				if data.e then questObject.e = data.e; end
				if data.u then questObject.u = data.u; end
				if data.phase then questObject.phase = data.phase; end
				datag = data.g
				if datag and #datag > 0 then
					-- append sourced things under this quest object
					if not baseQuestGroups then baseQuestGroups = {} end
					app.ArrayAppend(baseQuestGroups, datag)
				end
			-- otherwise if this is a non-quest object flagged with this questID so it should be added under the quest
			elseif data.key ~= "questID" then
				nonItemNested[#nonItemNested + 1] = data
			end
		end
		-- Merge in all the ATT data for groups of this quest
		local o
		if baseQuestGroups then
			for i=1,#baseQuestGroups do
				o = baseQuestGroups[i]
				-- nest cached non-items
				if not o.itemID then
					-- if debug then app.PrintDebug("nested-nonItem",app:SearchLink(o)) end
					nonItemNested[#nonItemNested + 1] = o
				-- cached items need to merge with corresponding API item based on simple itemID
				elseif apiItems[o.itemID] then
					-- if debug then app.PrintDebug("nested-merged",app:SearchLink(o)) end
					app.MergeProperties(apiItems[o.itemID], o, true);
				--  if it is not a WQ or is a 'raid' (world boss)
				elseif questObject.isRaid or not questObject.isWorldQuest then
					-- otherwise just get nested
					-- if debug then app.PrintDebug("nested-item",app:SearchLink(o)) end
					nonItemNested[#nonItemNested + 1] = o
				else
					-- if debug then app.PrintDebug("basic-nested",app:SearchLink(o)) end
					nonItemNested[#nonItemNested + 1] = o
				end
			end
		end

		-- Everything retrieved from API should not be related to another sourceParent
		-- i.e. Threads of Fate Quest rewards which show up later under regular World Quests
		for _,item in pairs(apiItems) do
			item.sourceParent = nil;
		end
		app.EnsureObject(nonItemNested)
		app.NestObjects(questObject, nonItemNested, true);
	end

	-- if debug then app.PrintTable(questObject) app.PrintDebug("---------POSTMERGE---------") end

	-- Special logic for Torn Invitation... maybe can clean up sometime
	if questObject.g and #questObject.g > 0 then
		for _,item in ipairs(questObject.g) do
			if item.g then
				for k,o in ipairs(item.g) do
					if o.itemID == 140495 then	-- Torn Invitation
						local searchResults = SearchForField("questID", 44058);	-- Volpin the Elusive
						app.NestObjects(o, searchResults, true);
					end
				end
			end
		end
	end

	AssignChildren(questObject);
	-- Update the group directly, and mark it for Filling if we allow filling in dynamic
	questObject.DGU_Fill = true
	app.DirectGroupUpdate(questObject);

	-- if debug then
	-- 	app.Debugging = nil
	-- end
	-- if debug then app.PrintTable(questObject) app.PrintDebug("--------FINAL----------") end
end
app.TryPopulateQuestRewards = TryPopulateQuestRewards;

app.CheckFollowupQuests = CheckFollowupQuests;
app.CollectibleAsQuest = CollectibleAsQuest;
app.CollectibleAsQuestOrAsLocked = CollectibleAsQuestOrAsLocked;
app.IsGroupLocked = IsGroupLocked;
app.GetQuestIndicator = GetQuestIndicator;
app.GetQuestName = function(questID)
	return QuestNameFromID[questID];
end;
app.IsQuestFlaggedCompleted = IsQuestFlaggedCompleted;
app.IsQuestFlaggedCompletedForObject = function() app.print("IsQuestFlaggedCompletedForObject is no longer implemented") end
app.IsQuestReadyForTurnIn = C_QuestLog_ReadyForTurnIn;
app.IsQuestSaved = IsQuestSaved;
end
