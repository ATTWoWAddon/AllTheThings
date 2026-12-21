-- Warband Cache
-- Quests the game reports as completed on the account (Warband) that no character known to ATT has completed.
-- They are kept in a pseudo-character entry in ATTCharacterData, so they can be compared with what ATT's own
-- characters have completed (and exported, e.g. for Data for Azeroth), without counting toward progress
-- unless the player turns that on.
-- Repeatable quests (daily, weekly, world quests, ...) are skipped: they unflag for every character anyway.
local _, app = ...;
local L = app.L;

-- Only Retail clients can ask the game about account completion
local IsQuestFlaggedCompletedOnAccount = C_QuestLog and C_QuestLog.IsQuestFlaggedCompletedOnAccount;
if not app.IsRetail or not IsQuestFlaggedCompletedOnAccount then return end

-- Global locals
local pairs, ipairs, next, rawget, time, wipe, tsort, coroutine_yield
	= pairs, ipairs, next, rawget, time, wipe, table.sort, coroutine.yield;

-- Note: rawget avoids the Localization table's MISSING LOCALE fallback until the strings are exported
local function Text(key, fallback)
	return rawget(L, key) or fallback;
end

-- The key is not a real GUID and the realm is not a real realm, so other tools can tell this entry apart from characters
local GUID = "Warband-AccountCache";
local NAME, REALM = "Warband", "AccountCache";
local SCAN_SETTING, COUNT_SETTING = "WarbandCache:Scan", "WarbandCache:Count";
-- how many quests to check before yielding a frame
local PER_FRAME = 500;

local api = {};
app.Modules.WarbandCache = api;
api.GUID = GUID;

local CharacterData;
app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData, characterData)
	CharacterData = characterData;
end);

local function IsCounted()
	return app.Settings:GetTooltipSetting(COUNT_SETTING) and true or false;
end
api.IsCounted = IsCounted;

-- Returns the cache entry (creating it if requested), with its identity fields kept current
local function GetEntry(create)
	if not CharacterData then return end
	local entry = CharacterData[GUID];
	if not entry then
		if not create then return end
		entry = { Quests = {} };
		CharacterData[GUID] = entry;
	end
	entry.guid = GUID;
	entry.name = NAME;
	entry.realm = REALM;
	entry.isWarbandCache = true;
	entry.text = "|cff00ccff" .. Text("WARBAND_CACHE_NAME", "Warband (game only)") .. "|r";
	-- a battleTag stops the Sync window from asking Battle.net about this fake GUID
	entry.battleTag = entry.battleTag or NAME;
	-- when not counted, it is ignored like any other ignored character
	entry.ignored = not IsCounted() or nil;
	return entry;
end
api.GetEntry = GetEntry;

-- Refresh everything that reads character quest data
local function ApplyChanges()
	if app.WipeOtherCharacterCompletedQuests then app.WipeOtherCharacterCompletedQuests(); end
	app.RefreshCollections();
end

-- Quests completed by any real character ATT knows about
local function GetCharacterQuests()
	local known = {};
	for guid,character in pairs(CharacterData) do
		if not character.isWarbandCache then
			local quests = character.Quests;
			if quests then
				for questID in pairs(quests) do known[questID] = true; end
			end
			quests = character.PriorQuests;
			if quests then
				for questID in pairs(quests) do known[questID] = true; end
			end
		end
	end
	return known;
end

-- Whether ATT knows this quest as one that can be done again (from any of its sources)
local function IsRepeatable(questID)
	local sources = app.SearchForField("questID", questID);
	for i=1,#sources do
		if sources[i].repeatable then return true; end
	end
end

local Scanning, PrintResult;
local function Scan()
	if not app.HasCachedField("questID") or not CharacterData then Scanning = nil; return end

	-- copy the IDs first: the container can gain keys while this yields
	local questIDs, count = {}, 0;
	for questID in app.CachedFieldIDs("questID") do
		count = count + 1;
		questIDs[count] = questID;
	end
	coroutine_yield();

	local known = GetCharacterQuests();
	local accountWide = app.AccountWideQuestsDB or {};
	local found, total = {}, 0;
	for i=1,count do
		local questID = questIDs[i];
		-- Warband quests in AccountWideQuestsDB are already tracked as Account-Wide
		-- Repeatable quests are checked last, only for the few quests that would be listed
		if not known[questID] and not accountWide[questID] and IsQuestFlaggedCompletedOnAccount(questID)
			and not IsRepeatable(questID)
		then
			found[questID] = 1;
			total = total + 1;
		end
		if i % PER_FRAME == 0 then coroutine_yield(); end
	end

	local entry = GetEntry(true);
	local old = entry.Quests or {};
	local changed = false;
	for questID in pairs(found) do
		if not old[questID] then changed = true; break; end
	end
	if not changed then
		for questID in pairs(old) do
			if not found[questID] then changed = true; break; end
		end
	end
	-- rebuilt on every scan: quests the game stops reporting drop out
	entry.Quests = found;
	entry.WarbandQuestCount = total;
	entry.lastScanned = time();
	entry.lastPlayed = entry.lastScanned;
	Scanning = nil;

	if PrintResult then
		PrintResult = nil;
		app.print((Text("WARBAND_CACHE_SCAN_DONE", "Warband Cache: %d quests are completed on your Warband but not on any character ATT knows about.")):format(total));
	end
	if changed and IsCounted() then ApplyChanges(); end
end

-- Starts a scan unless one is running
function api.Scan(doPrint)
	if doPrint then PrintResult = true; end
	if Scanning then return end
	Scanning = true;
	app.StartCoroutine("WarbandCacheScan", Scan);
end

-- Removes the cache entry and its data
function api.Clear()
	if not CharacterData or not CharacterData[GUID] then return end
	CharacterData[GUID] = nil;
	ApplyChanges();
end

-- Called when the Count setting changes
function api.OnCountChanged()
	if GetEntry() then ApplyChanges(); end
end

-- Opens a list of the cached quests, so they can be compared with what ATT shows for the account
function api.ShowList()
	local entry = GetEntry();
	if not entry or not entry.Quests or not next(entry.Quests) then
		app.print(Text("WARBAND_CACHE_EMPTY", "Warband Cache: nothing cached. Run /att warband to scan."));
		return;
	end
	local questIDs = {};
	for questID in pairs(entry.Quests) do questIDs[#questIDs + 1] = questID; end
	tsort(questIDs);
	local group = {
		text = entry.text,
		icon = app.asset("Interface_Quest_header"),
		description = Text("WARBAND_CACHE_LIST_DESC", "Permanent (not repeatable) quests the game reports as completed on your Warband, but that none of the characters ATT knows about has completed. Some were done on deleted characters, some may be missing from ATT's Account-Wide quest list, and some may never have been completed at all."),
		visible = true,
		-- already sorted by questID: sorting thousands of quests by name lags the game
		skipPopoutSort = true,
		g = {},
	};
	for _,questID in ipairs(questIDs) do
		app.NestObject(group, app.CreateQuest(questID));
	end
	app:CreateMiniListForGroup(group, true);
end

-- Scan once per session, after the first full refresh
local ScannedThisSession;
app.AddEventHandler("OnRefreshCollectionsDone", function()
	if ScannedThisSession or not app.Settings:GetTooltipSetting(SCAN_SETTING) then return end
	ScannedThisSession = true;
	api.Scan();
end);

app.ChatCommands.Add("warband", function(args)
	local option = args[1] and args[1]:lower();
	if option == "list" then
		api.ShowList();
	elseif option == "clear" then
		api.Clear();
		app.print(Text("WARBAND_CACHE_CLEARED", "Warband Cache cleared."));
	else
		api.Scan(true);
	end
	return true;
end, {
	Category = "Usability",
	"Usage : /att warband [list|clear]",
	"Scans which permanent quests are completed on your Warband but not on any character ATT knows about.",
	"list : shows the cached quests",
	"clear : removes the Warband Cache",
});
