-- Rare Target Macro
-- Keeps an account macro up to date with a /tar line for each Rare that ATT sources in the current zone
-- (and each world boss from before Mists of Pandaria, see IsRareWorldBoss),
-- plus a second one for the rest when they don't all fit in one.
local _, app = ...;
local L = app.L;
-- app.Settings is created after the Modules load, so read it when needed

-- Note: rawget avoids the Localization table's MISSING LOCALE fallback until the strings are exported
local function Text(key, fallback)
	return rawget(L, key) or fallback;
end

-- Global locals
local ipairs, pairs, rawget, tinsert, table_concat, table_remove, InCombatLockdown, C_Timer_After
	= ipairs, pairs, rawget, tinsert, table.concat, table.remove, InCombatLockdown, C_Timer.After;
local UnitExists, UnitIsPlayer, UnitPlayerControlled, UnitName, IsInInstance
	= UnitExists, UnitIsPlayer, UnitPlayerControlled, UnitName, IsInInstance;
local GetMacroIndexByName, CreateMacro, EditMacro, GetMacroBody, GetNumMacros
	= GetMacroIndexByName, CreateMacro, EditMacro, GetMacroBody, GetNumMacros;

local SETTING = "Feature:RareMacro";
local MACRO_NAMES = { "ATT Rares", "ATT Rares 2" };
-- Hunter's Mark crosshair: it exists in every flavour's client, Classic included
local MACRO_ICON = "Ability_Hunter_SniperShot";
-- WoW truncates macro bodies past 255 characters
local MAX_LENGTH = 255;
local MAX_ACCOUNT_MACROS = MAX_ACCOUNT_MACROS or 120;
-- /tar matches the start of a name, so when the full names don't fit, names are cut to the shortest prefix
-- no other known NPC in the zone shares, but never below this many characters
local MIN_PREFIX = 4;
local RARES, WORLD_BOSSES;

-- The event frame is only created once the option is turned on
local Frame, GetFrame;
local PendingAfterCombat, RetryQueued, UpdateQueued, LastMapID, WarnedFull, WarnedSecond;

-- Collect the npcIDs of every Rare listed under a RARES header of this map,
-- plus every other NPC of the map (others) so shortened names don't target them
local function AddCreatures(o, others)
	for _,id in app.EachID(o.cr, o.crs) do others[id] = true; end
	if o.qg then others[o.qg] = true; end
end
local function CollectRares(group, mapID, out, seen, others, underRares)
	local g = group.g;
	if not g then return end
	for _,o in ipairs(g) do
		-- don't wander into other maps nested in this one
		if not (o.UiMapID and o.key == "UiMapID" and o.UiMapID ~= mapID) then
			local npcID = o.npcID;
			if underRares and npcID and npcID > 0 then
				if not seen[npcID] then
					seen[npcID] = true;
					tinsert(out, o);
				end
				-- e.g. the mob a Rare spawns from
				AddCreatures(o, others);
			else
				if npcID and npcID > 0 then others[npcID] = true; end
				AddCreatures(o, others);
				CollectRares(o, mapID, out, seen, others, underRares or o.headerID == RARES);
			end
		end
	end
end

-- Splits a UTF-8 string into characters so a prefix never cuts one in half
local function SplitChars(text)
	local chars = {};
	for c in text:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
		chars[#chars + 1] = c;
	end
	return chars;
end

-- Returns the shortest prefix of name (at least MIN_PREFIX characters) that starts no other name in names
local function ShortestUniquePrefix(name, names)
	local chars = SplitChars(name);
	local lowerName = name:lower();
	local prefix = "";
	for i,c in ipairs(chars) do
		prefix = prefix .. c;
		-- a prefix ending in a space would be trimmed by the macro
		if i >= MIN_PREFIX and c ~= " " then
			local lower, unique = prefix:lower(), true;
			for _,other in ipairs(names) do
				local otherLower = other:lower();
				if otherLower ~= lowerName and otherLower:sub(1, #lower) == lower then
					unique = false;
					break;
				end
			end
			if unique then return prefix; end
		end
	end
	return name;
end

-- Packs the /tar lines in order into up to macroCount macros of MAX_LENGTH characters.
-- A line that doesn't fit moves on to the next macro; past the last one it's left out.
local function Pack(entries, macroCount)
	local macros, lengths, m, skipped = { {} }, { 0 }, 1, 0;
	for _,entry in ipairs(entries) do
		local line = "/tar " .. entry.text;
		local placed;
		while not placed do
			local lines = macros[m];
			-- +1 for the line break before every line after the first
			local added = #line + (#lines > 0 and 1 or 0);
			if lengths[m] + added <= MAX_LENGTH then
				tinsert(lines, line);
				lengths[m] = lengths[m] + added;
				placed = true;
			elseif m < macroCount then
				m = m + 1;
				macros[m], lengths[m] = {}, 0;
			else
				skipped = skipped + 1;
				placed = true;
			end
		end
	end
	return macros, skipped;
end

-- Builds the /tar lines for names (in priority order) across up to macroCount macros. Full names are kept while
-- everything fits; otherwise the names that save the most room are shortened first, until it fits.
-- Whatever still doesn't fit is left out, starting from the end of the list.
local function FitLines(names, knownNames, macroCount)
	macroCount = macroCount or 1;
	local entries, order = {}, {};
	for i,name in ipairs(names) do
		local short = ShortestUniquePrefix(name, knownNames);
		local entry = { text = name, short = short, saving = #name - #short };
		entries[i] = entry;
		if entry.saving > 0 then tinsert(order, entry); end
	end
	table.sort(order, function(a, b) return a.saving > b.saving; end);
	local macros, skipped = Pack(entries, macroCount);
	for _,entry in ipairs(order) do
		if skipped == 0 then break; end
		entry.text = entry.short;
		macros, skipped = Pack(entries, macroCount);
	end
	return macros, skipped;
end
app.Modules.RareMacro = { ShortestUniquePrefix = ShortestUniquePrefix, FitLines = FitLines };

-- The names below are saved in AllTheThingsAD, with ATT's other name caches, not with the account's collection data.
-- Both tables are only created once the option is on, and the settings can clear them (ClearNameCache).
local NameCache;
local CacheKeys = { "RareMacroSeenNames", "RareMacroNames" };

-- NPC names seen in each zone (nameplates, target, mouseover), so shortened names avoid mobs ATT has no data for
-- (AllTheThingsAD.RareMacroSeenNames)
local function GetSeenNames(mapID)
	local seenNames = NameCache and NameCache.RareMacroSeenNames;
	return seenNames and seenNames[mapID];
end

-- Inside instances the client only hands out secret NPC names, which can't go into a macro.
-- So every Rare name read while it's readable is kept (AllTheThingsAD.RareMacroNames) and used there instead.
local function GetRareName(npcID, NPCNameFromID, IsRetrievingData)
	local name = NPCNameFromID[npcID];
	local issecretvalue = app.WOWAPI.issecretvalue;
	local secret = name and issecretvalue and issecretvalue(name);
	local savedNames = NameCache and NameCache.RareMacroNames;
	-- (the placeholder ATT shows for a name that never loaded is no name either)
	if name and not secret and not IsRetrievingData(name) and name ~= AUCTION_MAIL_ITEM_STACK:format("NPC", npcID) then
		if NameCache and not (savedNames and savedNames[npcID] == name) then
			if not savedNames then
				savedNames = {};
				NameCache.RareMacroNames = savedNames;
			end
			savedNames[npcID] = name;
		end
		return name;
	end
	-- returns the saved name, or nil plus whether the name is hidden (rather than still loading)
	local saved = savedNames and savedNames[npcID];
	if saved then return saved; end
	return nil, secret;
end

-- A zone header for this map, or an instance/zone that also covers it through maps
-- (e.g. Uldaman's outdoor caves, which belong to the instance)
local function CoversMap(result, mapID)
	local key = result.key;
	if key ~= "UiMapID" and key ~= "instanceID" then return false end
	if result.UiMapID == mapID then return true end
	local maps = result.maps;
	if maps then
		for _,id in ipairs(maps) do
			if id == mapID then return true end
		end
	end
	return false;
end

-- Outside instances, reads and keeps the names of the Rares that ATT lists inside instances,
-- a few per frame, so the macro has their names once the player is in there
local Prefetching;
local function PrefetchInstanceRareNames()
	if Prefetching or not NameCache or IsInInstance() then return end
	RARES = RARES or app.HeaderConstants.RARES;
	local headers = app.SearchForField("headerID", RARES);
	if not headers then return end
	local savedNames, queue, queued = NameCache.RareMacroNames, {}, {};
	for _,header in ipairs(headers) do
		if header.g and app.GetRelativeValue(header, "instanceID") then
			for _,o in ipairs(header.g) do
				local npcID = o.npcID;
				if npcID and npcID > 0 and not queued[npcID] and not (savedNames and savedNames[npcID]) then
					queued[npcID] = true;
					tinsert(queue, npcID);
				end
			end
		end
	end
	if #queue == 0 then return end
	Prefetching = true;
	local NPCNameFromID, IsRetrievingData = app.NPCNameFromID, app.Modules.RetrievingData.IsRetrievingData;
	local i = 0;
	local function Step()
		-- names that haven't loaded yet are picked up on a later pass
		if IsInInstance() then Prefetching = nil; return end
		for _=1,10 do
			i = i + 1;
			local npcID = queue[i];
			if not npcID then Prefetching = nil; return end
			GetRareName(npcID, NPCNameFromID, IsRetrievingData);
		end
		C_Timer_After(0.2, Step);
	end
	Step();
end

-- Whether the NPC is listed under a RARES header (of whichever zone it belongs to)
local function IsListedAsRare(o)
	local parent = o.parent;
	while parent do
		if parent.headerID == RARES then return true end
		parent = parent.parent;
	end
	return false;
end

-- Whether the NPC is a world boss from before Mists of Pandaria. Those respawn as rarely as Rares do;
-- since Mists they respawn much faster, so the later ones are left out.
-- They are listed under a WORLD_BOSSES header, usually of their expansion. One without an expansion
-- (e.g. listed in its zone) only counts in the versions of the game which have no later ones.
local MISTS_EXPANSION, MISTS_BUILD = 5, 50000;
local function IsRareWorldBoss(o)
	local parent = o.parent;
	if not (WORLD_BOSSES and parent and parent.headerID == WORLD_BOSSES) then return false end
	if app.GameBuildVersion < MISTS_BUILD then return true end
	while parent do
		local expansionID = parent.expansionID;
		if expansionID then return expansionID < MISTS_EXPANSION end
		parent = parent.parent;
	end
	return false;
end

local function GetRaresForMap(mapID)
	RARES = RARES or app.HeaderConstants.RARES;
	WORLD_BOSSES = WORLD_BOSSES or app.HeaderConstants.WORLD_BOSSES;
	local rares, seen, others = {}, {}, {};
	local results = app.SearchForField("UiMapID", mapID);
	if not results then return rares, others end
	for _,result in ipairs(results) do
		if CoversMap(result, mapID) then
			CollectRares(result, mapID, rares, seen, others, false);
		end
	end
	-- Rares sourced in another zone which also appear here (their maps or coords list this map),
	-- e.g. Ghost Howl, a Mulgore Rare which can also spawn in Thunder Bluff.
	-- World bosses are listed by expansion instead of by zone, so they are found the same way (e.g. Garr in Mount Hyjal)
	for _,result in ipairs(results) do
		local npcID = result.key == "npcID" and result.npcID;
		if npcID and npcID > 0 and not seen[npcID] and (IsListedAsRare(result) or IsRareWorldBoss(result)) then
			seen[npcID] = true;
			tinsert(rares, result);
			AddCreatures(result, others);
		end
	end
	-- skip Rares hidden by the Unobtainable / Phase / Event filters
	local UnobtainableFilter = app.Modules.Filter.Filters.RecursiveUnobtainableFilter;
	if UnobtainableFilter then
		for i=#rares,1,-1 do
			if not UnobtainableFilter(rares[i]) then
				table_remove(rares, i);
			end
		end
	end
	return rares, others;
end

local function IsDone(o)
	if o.saved then return true end
	local total = o.total;
	return total and total > 0 and (o.progress or 0) >= total;
end

local function BuildMacroBody(mapID)
	local rares, others = GetRaresForMap(mapID);
	local NPCNameFromID, IsRetrievingData = app.NPCNameFromID, app.Modules.RetrievingData.IsRetrievingData;
	-- Names a shortened rare name must not also match: every rare, the zone's NPCs seen by the player, and
	-- the other NPCs ATT lists in the zone whose names are already cached (looking up every NPC would be too slow)
	local knownNames = {};
	for id in pairs(others) do
		local name = app.GetKnownNPCName(id);
		if name and not IsRetrievingData(name) then tinsert(knownNames, name); end
	end
	local seenNames = GetSeenNames(mapID);
	if seenNames then
		for name in pairs(seenNames) do tinsert(knownNames, name); end
	end
	-- Rares still worth killing go first, so they keep their place when the macro runs out of room
	local todo, done = {}, {};
	for _,o in ipairs(rares) do
		tinsert(IsDone(o) and done or todo, o);
	end
	local names, added, missingName, hidden = {}, {}, false, 0;
	for _,list in ipairs({ todo, done }) do
		for _,o in ipairs(list) do
			local name, secret = GetRareName(o.npcID, NPCNameFromID, IsRetrievingData);
			if not name then
				-- a hidden name won't load by waiting, so only retry the ones still loading
				if secret then
					hidden = hidden + 1;
				else
					missingName = true;
				end
			elseif not added[name] then
				added[name] = true;
				tinsert(names, name);
				tinsert(knownNames, name);
			end
		end
	end
	-- one macro if they all fit in it, otherwise a second macro takes the rest
	local macros, skipped = FitLines(names, knownNames, 1);
	if skipped > 0 then
		macros, skipped = FitLines(names, knownNames, 2);
	end
	local bodies, count = {}, 0;
	for i,lines in ipairs(macros) do
		bodies[i] = table_concat(lines, "\n");
		count = count + #lines;
	end
	if count == 0 then
		local info = C_Map.GetMapInfo(mapID);
		local mapName = info and info.name or ("map " .. mapID);
		-- lines starting with # (other than #show/#showtooltip) are ignored when the macro runs
		if hidden > 0 then
			bodies[1] = "#ATT: " .. hidden .. " Rares in " .. mapName .. ", names hidden here";
		else
			bodies[1] = "#ATT: no Rares in " .. mapName;
		end
	end
	return bodies, count, skipped, missingName;
end

-- Writes body into the named macro; creates it if allowed. Returns false if it couldn't be created.
local function SetMacro(name, body, create)
	local index = GetMacroIndexByName(name);
	if index and index > 0 then
		if GetMacroBody(index) ~= body then
			EditMacro(index, name, nil, body);
		end
		return true;
	end
	if not create then return true; end
	if GetNumMacros() >= MAX_ACCOUNT_MACROS then
		if not WarnedFull then
			WarnedFull = true;
			app.print(Text("RARE_MACRO_CHECKBOX", "Rare Target Macro") .. ": " .. Text("RARE_MACRO_NO_SLOT", "No free account macro slot."));
		end
		return false;
	end
	CreateMacro(name, MACRO_ICON, body, nil);
	return true;
end

local function UpdateMacro()
	local settings = app.Settings;
	if not (settings and settings:GetTooltipSetting(SETTING)) then return end
	local mapID = app.CurrentMapID;
	if not mapID or mapID <= 0 then return end
	if InCombatLockdown() then
		if not PendingAfterCombat then
			PendingAfterCombat = true;
			GetFrame():RegisterEvent("PLAYER_REGEN_ENABLED");
		end
		return;
	end

	local bodies, count, skipped, missingName = BuildMacroBody(mapID);
	if not SetMacro(MACRO_NAMES[1], bodies[1], true) then return end
	if bodies[2] then
		local index = GetMacroIndexByName(MACRO_NAMES[2]);
		local existed = index and index > 0;
		-- say so once, when the second macro is first created
		if SetMacro(MACRO_NAMES[2], bodies[2], true) and not existed and not WarnedSecond then
			WarnedSecond = true;
			app.print(Text("RARE_MACRO_CHECKBOX", "Rare Target Macro") .. ": " .. Text("RARE_MACRO_SECOND", "Not every Rare fits in one macro, so the rest are in the 'ATT Rares 2' macro."));
		end
	else
		-- keep an existing second macro (and its action bar spot), just empty it
		SetMacro(MACRO_NAMES[2], "#ATT: every Rare fits in " .. MACRO_NAMES[1], false);
	end

	if LastMapID ~= mapID then
		LastMapID = mapID;
		if skipped > 0 then
			app.print(Text("RARE_MACRO_CHECKBOX", "Rare Target Macro") .. ": " .. Text("RARE_MACRO_OVERFLOW", "%d Rares fit in the two macros, %d did not (255 characters each)."):format(count, skipped));
		end
	end
	-- Some NPC names load from the server; try again shortly so they make it in
	if missingName and not RetryQueued then
		RetryQueued = true;
		C_Timer_After(3, function()
			RetryQueued = nil;
			UpdateMacro();
		end);
	end
end

-- Remembers the name of an NPC the player sees, per zone
local function LearnUnitName(unit)
	if not NameCache or not unit or not UnitExists(unit) or UnitIsPlayer(unit) or UnitPlayerControlled(unit) then return end
	local name = UnitName(unit);
	local issecretvalue = app.WOWAPI.issecretvalue;
	if not name or (issecretvalue and issecretvalue(name)) or name == "" then return end
	local mapID = app.CurrentMapID;
	if not mapID or mapID <= 0 then return end
	local seenNames = NameCache.RareMacroSeenNames;
	if not seenNames then
		seenNames = {};
		NameCache.RareMacroSeenNames = seenNames;
	end
	local names = seenNames[mapID];
	if not names then
		names = {};
		seenNames[mapID] = names;
	end
	if names[name] then return end
	names[name] = true;
	-- a new name may clash with a shortened one, so rebuild shortly (once for a burst of new nameplates)
	if not UpdateQueued then
		UpdateQueued = true;
		C_Timer_After(2, function()
			UpdateQueued = nil;
			UpdateMacro();
		end);
	end
end

local function OnEvent(self, event, unit)
	if event == "PLAYER_REGEN_ENABLED" then
		PendingAfterCombat = nil;
		self:UnregisterEvent("PLAYER_REGEN_ENABLED");
		UpdateMacro();
	elseif event == "NAME_PLATE_UNIT_ADDED" then
		LearnUnitName(unit);
	elseif event == "PLAYER_TARGET_CHANGED" then
		LearnUnitName("target");
	elseif event == "UPDATE_MOUSEOVER_UNIT" then
		LearnUnitName("mouseover");
	end
end
GetFrame = function()
	if not Frame then
		Frame = CreateFrame("Frame");
		Frame:SetScript("OnEvent", OnEvent);
	end
	return Frame;
end

local LearnEvents = { "NAME_PLATE_UNIT_ADDED", "PLAYER_TARGET_CHANGED", "UPDATE_MOUSEOVER_UNIT" };
local function RefreshEvents()
	local settings = app.Settings;
	if settings and settings:GetTooltipSetting(SETTING) then
		local frame = GetFrame();
		for _,event in ipairs(LearnEvents) do
			frame:RegisterEvent(event);
		end
	elseif Frame then
		-- turned off: stop listening, but keep the frame for if it's turned on again
		Frame:UnregisterAllEvents();
		PendingAfterCombat = nil;
	end
end

app.AddEventHandler("OnSavedVariablesAvailable", function(currentCharacter, accountWideData)
	NameCache = app.LocalizeGlobalIfAllowed("AllTheThingsAD", true);
	-- 5.5.1 saved these with the account's collection data: move them over once
	for _,key in ipairs(CacheKeys) do
		local old = accountWideData[key];
		if old then
			if not NameCache[key] then NameCache[key] = old; end
			accountWideData[key] = nil;
		end
	end
end);

-- How many names are saved (zones with seen names, seen names, Rare names) and roughly how many kB they take
local function GetNameCacheSize()
	local zones, seen, rares, bytes = 0, 0, 0, 0;
	-- a rough guess per table entry on top of the string itself
	local ENTRY = 40;
	local seenNames = NameCache and NameCache.RareMacroSeenNames;
	if seenNames then
		for _,names in pairs(seenNames) do
			zones = zones + 1;
			bytes = bytes + ENTRY;
			for name in pairs(names) do
				seen = seen + 1;
				bytes = bytes + ENTRY + #name;
			end
		end
	end
	local rareNames = NameCache and NameCache.RareMacroNames;
	if rareNames then
		for _,name in pairs(rareNames) do
			rares = rares + 1;
			bytes = bytes + ENTRY + #name;
		end
	end
	return zones, seen, rares, bytes / 1024;
end

-- Forgets every saved name; the current zone's are learned again as the player sees them
local function ClearNameCache()
	if not NameCache then return end
	for _,key in ipairs(CacheKeys) do
		NameCache[key] = nil;
	end
	UpdateMacro();
end
app.Modules.RareMacro.GetNameCacheSize = GetNameCacheSize;
app.Modules.RareMacro.ClearNameCache = ClearNameCache;

local function OnMapChanged()
	-- nothing to schedule while the option is off
	local settings = app.Settings;
	if not (settings and settings:GetTooltipSetting(SETTING)) then return end
	-- a short delay lets the zone settle and NPC names start loading
	C_Timer_After(1, UpdateMacro);
	C_Timer_After(5, PrefetchInstanceRareNames);
end
app.AddEventHandler("OnReady", function()
	RefreshEvents();
	OnMapChanged();
end);
app.AddEventHandler("OnCurrentMapIDChanged", OnMapChanged);
-- Rares that become complete move behind the ones still to do
app.AddEventHandler("OnRefreshComplete", UpdateMacro);

app.UpdateRareMacro = function()
	LastMapID = nil;
	RefreshEvents();
	UpdateMacro();
end
