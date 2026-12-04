-- Rare Target Macro
-- Keeps a single account macro up to date with a /tar line for each Rare that ATT sources in the current zone.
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
local GetMacroIndexByName, CreateMacro, EditMacro, GetMacroBody, GetNumMacros
	= GetMacroIndexByName, CreateMacro, EditMacro, GetMacroBody, GetNumMacros;

local SETTING = "Feature:RareMacro";
local MACRO_NAME = "ATT Rares";
-- Hunter's Mark crosshair: it exists in every flavour's client, Classic included
local MACRO_ICON = "Ability_Hunter_SniperShot";
-- WoW truncates macro bodies past 255 characters
local MAX_LENGTH = 255;
local MAX_ACCOUNT_MACROS = MAX_ACCOUNT_MACROS or 120;
-- /tar matches the start of a name, so names are cut to the shortest prefix no other NPC in the zone shares,
-- but never below this many characters (shorter prefixes catch too many other mobs)
local MIN_PREFIX = 4;
local RARES;

local Frame = CreateFrame("Frame");
local PendingAfterCombat, RetryQueued, LastMapID, WarnedFull;

-- Collect the npcIDs of every Rare listed under a RARES header of this map,
-- plus every other NPC of the map (others) so shortened names don't target them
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
			else
				if npcID and npcID > 0 then others[npcID] = true; end
				local crs = o.crs;
				if crs then
					for _,id in ipairs(crs) do others[id] = true; end
				end
				if o.qg then others[o.qg] = true; end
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
app.Modules.RareMacro = { ShortestUniquePrefix = ShortestUniquePrefix };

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
	-- Names a shortened rare name must not also match: every rare, and the other NPCs of the zone whose
	-- names are already cached (looking up every NPC would be too slow)
	local knownNames = {};
	for id in pairs(others) do
		local name = rawget(NPCNameFromID, id);
		if name and not IsRetrievingData(name) then tinsert(knownNames, name); end
	end
	-- Rares still worth killing go first, so they keep their place when the macro runs out of room
	local todo, done = {}, {};
	for _,o in ipairs(rares) do
		local name = NPCNameFromID[o.npcID];
		if name and not IsRetrievingData(name) then
			tinsert(knownNames, name);
		end
		tinsert(IsDone(o) and done or todo, o);
	end
	local lines, names, length, skipped, missingName = {}, {}, 0, 0, false;
	for _,list in ipairs({ todo, done }) do
		for _,o in ipairs(list) do
			local name = NPCNameFromID[o.npcID];
			if not name or IsRetrievingData(name) then
				missingName = true;
			elseif not names[name] then
				names[name] = true;
				local line = "/tar " .. ShortestUniquePrefix(name, knownNames);
				-- +1 for the line break before every line after the first
				local added = #line + (#lines > 0 and 1 or 0);
				if length + added <= MAX_LENGTH then
					tinsert(lines, line);
					length = length + added;
				else
					skipped = skipped + 1;
				end
			end
		end
	end
	if #lines == 0 then
		local info = C_Map.GetMapInfo(mapID);
		-- lines starting with # (other than #show/#showtooltip) are ignored when the macro runs
		return "#ATT: no Rares in " .. (info and info.name or ("map " .. mapID)), 0, skipped, missingName;
	end
	return table_concat(lines, "\n"), #lines, skipped, missingName;
end

local function UpdateMacro()
	local settings = app.Settings;
	if not (settings and settings:GetTooltipSetting(SETTING)) then return end
	local mapID = app.CurrentMapID;
	if not mapID or mapID <= 0 then return end
	if InCombatLockdown() then
		if not PendingAfterCombat then
			PendingAfterCombat = true;
			Frame:RegisterEvent("PLAYER_REGEN_ENABLED");
		end
		return;
	end

	local body, count, skipped, missingName = BuildMacroBody(mapID);
	local index = GetMacroIndexByName(MACRO_NAME);
	if index and index > 0 then
		if GetMacroBody(index) ~= body then
			EditMacro(index, MACRO_NAME, nil, body);
		end
	else
		local numAccount = GetNumMacros();
		if numAccount >= MAX_ACCOUNT_MACROS then
			if not WarnedFull then
				WarnedFull = true;
				app.print(MACRO_NAME .. ": " .. Text("RARE_MACRO_NO_SLOT", "No free account macro slot."));
			end
			return;
		end
		CreateMacro(MACRO_NAME, MACRO_ICON, body, nil);
	end

	if LastMapID ~= mapID then
		LastMapID = mapID;
		if skipped > 0 then
			app.print(MACRO_NAME .. ": " .. Text("RARE_MACRO_OVERFLOW", "%d Rares fit in the macro, %d did not (255 characters)."):format(count, skipped));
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

Frame:SetScript("OnEvent", function(self, event)
	if event == "PLAYER_REGEN_ENABLED" then
		PendingAfterCombat = nil;
		self:UnregisterEvent("PLAYER_REGEN_ENABLED");
		UpdateMacro();
	end
end);

local function OnMapChanged()
	-- a short delay lets the zone settle and NPC names start loading
	C_Timer_After(1, UpdateMacro);
end
app.AddEventHandler("OnReady", OnMapChanged);
app.AddEventHandler("OnCurrentMapIDChanged", OnMapChanged);
-- Rares that become complete move behind the ones still to do
app.AddEventHandler("OnRefreshCollectionsDone", UpdateMacro);

app.UpdateRareMacro = function()
	LastMapID = nil;
	UpdateMacro();
end
