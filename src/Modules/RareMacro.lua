-- Rare Target Macro
-- Keeps an account macro up to date with a /tar line for each Rare that ATT sources in the current zone,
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
local UnitExists, UnitIsPlayer, UnitPlayerControlled, UnitName
	= UnitExists, UnitIsPlayer, UnitPlayerControlled, UnitName;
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
local RARES;

-- The event frame is only created once the option is turned on
local Frame, GetFrame;
local PendingAfterCombat, RetryQueued, UpdateQueued, LastMapID, WarnedFull, WarnedSecond;

-- Collect the npcIDs of every Rare listed under a RARES header of this map,
-- plus every other NPC of the map (others) so shortened names don't target them
local function AddCreatures(o, others)
	if o.cr then others[o.cr] = true; end
	local crs = o.crs;
	if crs then
		for _,id in ipairs(crs) do others[id] = true; end
	end
	if o.qg then others[o.qg] = true; end
end
local function CollectRares(group, mapID, out, seen, others, underRares)
	local g = group.g;
	if not g then return end
	for _,o in ipairs(g) do
		-- don't wander into other maps nested in this one
		if not (o.mapID and o.key == "mapID" and o.mapID ~= mapID) then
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

-- NPC names seen in each zone (nameplates, target, mouseover), so shortened names avoid mobs ATT has no data for
-- (ATTAccountWideData.RareMacroSeenNames, only created once the option is on and a name is seen)
local AccountWideData;
local function GetSeenNames(mapID)
	local seenNames = AccountWideData and AccountWideData.RareMacroSeenNames;
	return seenNames and seenNames[mapID];
end

local function GetRaresForMap(mapID)
	RARES = RARES or app.HeaderConstants.RARES;
	local rares, seen, others = {}, {}, {};
	local results = app.SearchForField("mapID", mapID);
	if not results then return rares, others end
	for _,result in ipairs(results) do
		if result.key == "mapID" and result.mapID == mapID then
			CollectRares(result, mapID, rares, seen, others, false);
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
		local name = rawget(NPCNameFromID, id);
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
	local names, added, missingName = {}, {}, false;
	for _,list in ipairs({ todo, done }) do
		for _,o in ipairs(list) do
			local name = NPCNameFromID[o.npcID];
			if not name or IsRetrievingData(name) then
				missingName = true;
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
		-- lines starting with # (other than #show/#showtooltip) are ignored when the macro runs
		bodies[1] = "#ATT: no Rares in " .. (info and info.name or ("map " .. mapID));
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
	if not AccountWideData or not unit or not UnitExists(unit) or UnitIsPlayer(unit) or UnitPlayerControlled(unit) then return end
	local name = UnitName(unit);
	local issecretvalue = app.WOWAPI.issecretvalue;
	if not name or (issecretvalue and issecretvalue(name)) or name == "" then return end
	local mapID = app.CurrentMapID;
	if not mapID or mapID <= 0 then return end
	local seenNames = AccountWideData.RareMacroSeenNames;
	if not seenNames then
		seenNames = {};
		AccountWideData.RareMacroSeenNames = seenNames;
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
	AccountWideData = accountWideData;
end);

local function OnMapChanged()
	-- nothing to schedule while the option is off
	local settings = app.Settings;
	if not (settings and settings:GetTooltipSetting(SETTING)) then return end
	-- a short delay lets the zone settle and NPC names start loading
	C_Timer_After(1, UpdateMacro);
end
app.AddEventHandler("OnReady", function()
	RefreshEvents();
	OnMapChanged();
end);
app.AddEventHandler("OnCurrentMapIDChanged", OnMapChanged);
-- Rares that become complete move behind the ones still to do
app.AddEventHandler("OnRefreshCollectionsDone", UpdateMacro);

app.UpdateRareMacro = function()
	LastMapID = nil;
	RefreshEvents();
	UpdateMacro();
end
