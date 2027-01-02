--------------------------------------------------------------------------------
--                        A L L   T H E   T H I N G S                         --
--------------------------------------------------------------------------------
--				Copyright 2017-2025 Dylan Fortune (Crieve-Sargeras)           --
--------------------------------------------------------------------------------
-- App locals
local appName, app = ...;
local L = app.L;

-- Abbreviations
L.ABBREVIATIONS[L.UNSORTED .. " %> " .. L.UNSORTED] = "|T" .. app.asset("WindowIcon_Unsorted") .. ":0|t " .. L.SHORTTITLE .. " %> " .. L.UNSORTED;

-- Binding Localizations
-- Each group of keybindings is a section of its own, since the game's keybinding list doesn't show headers inside a section.
-- The names of the Window keybindings and of windows which a game version doesn't have are set in Features - Keybindings.lua,
-- the one which uses a quest item on the target in Quest Items.lua.
BINDING_HEADER_ALLTHETHINGS = L.TITLE
BINDING_NAME_ALLTHETHINGS_OPENSETTINGS = L.KEYBIND_OPEN_SETTINGS
BINDING_NAME_ALLTHETHINGS_TOGGLEMAINLIST = L.TOGGLE_MAINLIST
BINDING_NAME_ALLTHETHINGS_TOGGLEMINILIST = L.TOGGLE_MINILIST
BINDING_NAME_ALLTHETHINGS_FINDTARGET = L.KEYBIND_FIND_TARGET
BINDING_NAME_ALLTHETHINGS_TARGETMINILIST = L.KEYBIND_TARGET_MINI_LIST
BINDING_NAME_ALLTHETHINGS_REFRESHCOLLECTIONS = L.KEYBIND_REFRESH_COLLECTIONS
BINDING_NAME_ALLTHETHINGS_ACTIVATENEXTPROFILE = L.ACTIVATE_NEXT_PROFILE
BINDING_NAME_ALLTHETHINGS_ACTIVATEPREVIOUSPROFILE = L.KEYBIND_PREVIOUS_PROFILE

BINDING_HEADER_ALLTHETHINGS_MODES = L.TITLE .. " - " .. L.KEYBIND_HEADER_MODES
BINDING_NAME_ALLTHETHINGS_TOGGLEACCOUNTMODE = L.TOGGLE_ACCOUNT_MODE
BINDING_NAME_ALLTHETHINGS_TOGGLECOMPLETIONISTMODE = L.TOGGLE_COMPLETIONIST_MODE
BINDING_NAME_ALLTHETHINGS_TOGGLEDEBUGMODE = L.TOGGLE_DEBUG_MODE
BINDING_NAME_ALLTHETHINGS_TOGGLEFACTIONMODE = L.TOGGLE_FACTION_MODE
BINDING_NAME_ALLTHETHINGS_TOGGLELOOTMODE = L.TOGGLE_LOOT_MODE
BINDING_NAME_ALLTHETHINGS_TOGGLEMAINONLYMODE = L.MAIN_ONLY
BINDING_NAME_ALLTHETHINGS_TOGGLEFILTERS = L.TOGGLE_FILTERS

BINDING_HEADER_ALLTHETHINGS_PREFERENCES = L.TITLE .. " - " .. L.KEYBIND_HEADER_SHOW
BINDING_NAME_ALLTHETHINGS_TOGGLETOOLTIPS = L.KEYBIND_TOOLTIPS
BINDING_NAME_ALLTHETHINGS_TOGGLECOMPLETEDTHINGS = L.TOGGLE_COMPLETEDTHINGS
BINDING_NAME_ALLTHETHINGS_TOGGLECOMPLETEDGROUPS = L.TOGGLE_COMPLETEDGROUPS
BINDING_NAME_ALLTHETHINGS_TOGGLECOLLECTEDTHINGS = L.TOGGLE_COLLECTEDTHINGS
BINDING_NAME_ALLTHETHINGS_TOGGLEBOEITEMS = L.TOGGLE_BOEITEMS
BINDING_NAME_ALLTHETHINGS_TOGGLESOURCETEXT = L.TOGGLE_SOURCETEXT

BINDING_HEADER_ALLTHETHINGS_MODULES = L.TITLE .. " - " .. L.WINDOWS_PAGE
BINDING_NAME_ALLTHETHINGS_TOGGLE_PROFESSION_LIST = L.TOGGLE_PROFESSION_LIST
BINDING_NAME_ALLTHETHINGS_TOGGLE_RAID_ASSISTANT = L.TOGGLE_RAID_ASSISTANT
BINDING_NAME_ALLTHETHINGS_TOGGLE_WORLD_QUESTS_LIST = L.TOGGLE_WORLD_QUESTS_LIST
BINDING_NAME_ALLTHETHINGS_TOGGLERANDOM = L.TOGGLE_RANDOM
BINDING_NAME_ALLTHETHINGS_REROLL_RANDOM = L.REROLL_RANDOM

-- Performance Cache
--- @type function,function,function,function,function,function,function,function,function,function,function,function,function
local print,rawget,rawset,tostring,ipairs,pairs,tonumber,select,setmetatable,getmetatable,type,math_floor,GetTime
	= print,rawget,rawset,tostring,ipairs,pairs,tonumber,select,setmetatable,getmetatable,type,math.floor,GetTime

-- Global WoW API Cache
--- @type function
local C_Map_GetMapInfo = C_Map.GetMapInfo;

-- App & Module locals
--- @type function,function,function,function,function,function
local SearchForField,SearchForObject,IsRetrieving,TryColorizeName,MergeProperties,GetRelativeValue
	= app.SearchForField, app.SearchForObject,app.Modules.RetrievingData.IsRetrieving,app.TryColorizeName,app.MergeProperties,app.GetRelativeValue
--- @type function,function
local GetGroupItemIDWithModID, GroupMatchesParams
	= app.GetGroupItemIDWithModID, app.GroupMatchesParams
local DESCRIPTION_SEPARATOR = app.DESCRIPTION_SEPARATOR

--- @type function,function,function,function,function
local CreateObject,NestObject,MergeObjects,NestObjects,PriorityNestObjects
=
app.__CreateObject,
app.NestObject,
app.MergeObjects,
app.NestObjects,
app.PriorityNestObjects

do
local ContainsLimit, ContainsExceeded, ContainsChildLimit;
--- @type function,function
local GetProgressTextForRow, GetUnobtainableTexture
app.AddEventHandler("OnLoad", function()
	GetProgressTextForRow = app.GetProgressTextForRow
	GetUnobtainableTexture = app.GetUnobtainableTexture
end)

local MaxLayer = 4
local Indents = {
	"  ",
}
for i=2,MaxLayer do
	Indents[i] = Indents[i-1].."  "
end
local ContainsTypesIndicators
app.AddEventHandler("OnStartup", function() ContainsTypesIndicators = app.Modules.Fill.Settings.Icons end)
-- Quest Objectives which the 'Objectives' Information Type already showed in this tooltip (on the quest's own
-- objective lines), keyed by the Objective group. The Contains list skips them (their children still show), and
-- the table is cleared once the Contains list is built so nothing carries over to the next tooltip.
local MergedObjectives = setmetatable({}, { __mode = "k" })
app.TooltipMergedObjectives = MergedObjectives
-- Each visible parent gets a fresh child limit. Flattened headers share the
-- remaining slots of their parent. A nil budget leaves the top level uncapped.
local function BuildContainsInfo(root, entries, indent, layer, remaining)
	local subgroups = root and root.g
	if not subgroups or #subgroups == 0 then return remaining end

	for _,group in ipairs(subgroups) do
		-- If there's progress to display for a non-sourceIgnored group, then let's summarize a bit better.
		if group.visible and not group.sourceIgnored and not group.skipContains then
			-- Special case to ignore 'container' layers where the container is a Header which matches the ItemID of the parent
			-- (and Objectives already shown on the quest's objective lines)
			if (group.headerID and group.headerID == root.itemID) or MergedObjectives[group] then
				remaining = BuildContainsInfo(group, entries, indent, layer, remaining)
			else
				-- Count it, but don't actually add it to entries if it meets the limit
				local hidden = remaining == 0 or #entries >= ContainsLimit
				if hidden then
					ContainsExceeded = ContainsExceeded + 1;
				else
					-- Insert into the display.
					-- app.PrintDebug("INCLUDE",app.Debugging,GetProgressTextForRow(group),group.hash,group.key,group.key and group[group.key])
					local o = { group = group, right = GetProgressTextForRow(group, true) };
					local indicator = ContainsTypesIndicators[group.filledType] or app.GetIndicatorIcon(group);
					o.prefix = indicator and (Indents[indent]:sub(3) .. "|T" .. indicator .. ":0|t ") or Indents[indent]
					entries[#entries + 1] = o
					if remaining then remaining = remaining - 1 end
				end

				-- Count skipped descendants without displaying them under another parent.
				if layer < MaxLayer then
					BuildContainsInfo(group, entries, indent + 1, layer + 1, hidden and 0 or ContainsChildLimit);
				end
			end
			-- else
			-- 	app.PrintDebug("EXCLUDE",app.Debugging,GetProgressTextForRow(group),group.hash,group.key,group.key and group[group.key])
		end
	end
	return remaining
end
-- Fields on groups which can be utilized in tooltips to show additional Source location info for that group (by order of priority)
local TooltipSourceFields = {
	"professionID",
	"instanceID",
	"mapID",
	"maps",
	"npcID",
	"questID"
};
local SourceLocationSettingsKey = setmetatable({
	creatureID = "SourceLocations:Creatures",
	npcID = "SourceLocations:Creatures",
}, {
	__index = function(t, key)
		return "SourceLocations:Things";
	end
});
local UnobtainableTexture = " |T"..L.UNOBTAINABLE_ITEM_TEXTURES[1]..":0|t"
local NotCurrentCharacterTexture = " |T"..L.UNOBTAINABLE_ITEM_TEXTURES[0]..":0|t"
local RETRIEVING_DATA = RETRIEVING_DATA
local function GenerateSourcePath(group, l)
	local parent = group.sourceParent or group.parent;
	if parent then
		if l < 1 then
			return GenerateSourcePath(parent, l + 1);
		else
			local prefix = GenerateSourcePath(parent, l + 1)
			local text = group.sourceText or group.text or RETRIEVING_DATA
			-- secret segments make the whole path secret, which can't be abbreviated later,
			-- so abbreviate the plain prefix before appending one
			local issecretvalue = app.WOWAPI.issecretvalue
			if issecretvalue(text) and not issecretvalue(prefix) then
				prefix = app.AbbreviateString(prefix)
			end
			return prefix .. " > " .. text;
		end
	end
	return group.text or RETRIEVING_DATA;
end
-- Tooltips whose content has more than this many entries are shown without sorting (sorting tens of thousands of
-- entries, e.g. all the Things a currency buys, stalls the game for many seconds)
local MaxSortedContainsEntries = 250
-- Counts the entries within the groups (as deep as the Contains lines go), stopping once the limit is passed
local function CountContainsEntries(g, limit, count, layer)
	if not g then return count end
	for i=1,#g do
		count = count + 1
		if count > limit then return count end
		if layer < MaxLayer then
			count = CountContainsEntries(g[i].g, limit, count, layer + 1)
			if count > limit then return count end
		end
	end
	return count
end
app.CountContainsEntries = function(g) return CountContainsEntries(g, MaxSortedContainsEntries, 0, 1) end
app.MaxSortedContainsEntries = MaxSortedContainsEntries
local function AddContainsData(group, tooltipInfo)
	local key = group.key
	local thingCheck = app.ThingKeys[key]
	-- only show Contains on Things
	if not thingCheck or (app.ActiveRowReference and thingCheck ~= true) then return end

	local working = group.working
	-- Sort by the hierarchy of the group if not the raw group of an ATT list
	-- (a search result which was built in the background has been sorted there)
	-- (a very large one is shown as it is: only the first few entries are shown anyway)
	if not working and not app.ActiveRowReference and not group.sortedForTooltip
		and CountContainsEntries(group.g, MaxSortedContainsEntries, 0, 1) <= MaxSortedContainsEntries then
		app.Sort(group.g, app.SortDefaults.Hierarchy, true);
	end
	-- app.PrintDebug("SummarizeThings",app:SearchLink(group),group.g and #group.g,working)
	local entries = {};
	-- app.Debugging = "CONTAINS-"..group.hash;
	ContainsLimit = app.Settings:GetTooltipSetting("ContainsCount") or 25;
	ContainsChildLimit = app.Settings:GetTooltipSetting("ContainsChildLimit");
	if ContainsChildLimit == 0 then ContainsChildLimit = nil end
	ContainsExceeded = 0;
	BuildContainsInfo(group, entries, 1, 1)
	wipe(MergedObjectives)
	-- app.Debugging = nil;
	-- app.PrintDebug(entries and #entries,"contains entries")
	if #entries > 0 then
		local left, right;
		tooltipInfo[#tooltipInfo+1] = { left = L.CONTAINS }
		local item, entry;
		for i=1,#entries do
			item = entries[i];
			entry = item.group;
			left = entry.text;
			if not left or IsRetrieving(left, true) then
				left = RETRIEVING_DATA

				if not working then
					local AsyncRefreshFunc = entry.AsyncRefreshFunc
					if AsyncRefreshFunc then
						AsyncRefreshFunc(entry)
					else
						-- app.PrintDebug("No Async Refresh Func for TT Type!",entry.__type)
						app.ReshowGametooltip()
					end
				end
				working = true
			end
			left = TryColorizeName(entry, left);
			-- app.PrintDebug("Entry#",i,app:SearchLink(entry),GenerateSourcePath(entry, 1))

			-- If this entry has a specific Class requirement and is not itself a 'Class' header, tack that on as well
			if entry.c and entry.key ~= "classID" and #entry.c == 1 then
				left = left .. " [" .. TryColorizeName(entry, app.ClassInfoByID[entry.c[1]].name) .. "]";
			end
			if entry.icon then item.prefix = item.prefix .. "|T" .. entry.icon .. ":0|t "; end

			-- If this entry has specialization requirements, let's attempt to show the specialization icons.
			right = item.right;
			local specs = entry.specs;
			if specs and #specs > 0 then
				right = app.GetSpecsString(specs, false, false) .. right;
			else
				local c = entry.c;
				if c and #c > 0 then
					right = app.GetClassesString(c, false, false) .. right;
				end
			end

			-- If this entry has customCollect requirements, list them for clarity
			if entry.customCollect then
				for i,c in ipairs(entry.customCollect) do
					local reason = L.CUSTOM_COLLECTS_REASONS[c];
					local icon_color_str = reason.icon.." |c"..reason.color..reason.text;
					if i > 1 then
						right = icon_color_str .. " / " .. right;
					else
						right = icon_color_str .. "  " .. right;
					end
				end
			end

			-- If this entry is an Item, show additional Source information for that Item (since it needs to be acquired in a specific location most-likely)
			if entry.itemID and key ~= "npcID" and key ~= "encounterID" then
				-- Add the Zone name
				local field, id;
				for _,v in ipairs(TooltipSourceFields) do
					id = GetRelativeValue(entry, v, true);
					-- app.PrintDebug("check",v,id)
					if id then
						field = v;
						break;
					end
				end
				if field then
					local locationGroup, locationName;
					-- convert maps
					if field == "maps" then
						-- if only a few maps, list them all
						local count = #id;
						if count == 1 then
							locationName = app.GetMapName(id[1]);
						else
							-- instead of listing individual zone names, just list zone count for brevity
							local names = {__count=0}
							local name
							for j=1,count,1 do
								name = app.GetMapName(id[j]);
								if name and not names[name] then
									names.__count = names.__count + 1
								end
							end
							locationName = "["..names.__count.." "..BRAWL_TOOLTIP_MAPS.."]"
							-- old: list 3 zones/+++
							-- local mapsConcat, names, name = {}, {}, nil;
							-- for j=1,count,1 do
							-- 	name = app.GetMapName(id[j]);
							-- 	if name and not names[name] then
							-- 		names[name] = true;
							-- 		mapsConcat[#mapsConcat + 1] = name
							-- 	end
							-- end
							-- -- 1 unique map name displayed
							-- if #mapsConcat < 2 then
							-- 	locationName = app.TableConcat(mapsConcat, nil, nil, "/");
							-- else
							-- 	mapsConcat[2] = "+"..(count - 1);
							-- 	locationName = app.TableConcat(mapsConcat, nil, nil, "/", 1, 2);
							-- end
						end
					else
						locationGroup = SearchForObject(field, id, "field") or (id and field == "mapID" and C_Map_GetMapInfo(id));
						locationName = locationGroup and TryColorizeName(locationGroup, locationGroup.name);
					end
					-- print("contains info",entry.itemID,field,id,locationGroup,locationName)
					if locationName then
						-- Add the immediate parent group Vendor name
						local rawParent, sParent = rawget(entry, "parent"), entry.sourceParent;
						-- the source entry is different from the raw parent and the search context, then show the source parent text for reference
						if sParent and sParent.text and not GroupMatchesParams(rawParent, sParent.key, sParent[sParent.key]) and not GroupMatchesParams(sParent, key, id) then
							local parentText = sParent.text;
							if IsRetrieving(parentText, true) then
								working = true;
							end
							right = locationName .. " > " .. parentText .. " " .. right;
						else
							right = locationName .. " " .. right;
						end
					-- else
						-- print("No Location name for item",entry.itemID,id,field)
					end
				end
			end

			-- If this entry is an Achievement Criterion (whose raw parent is not the Achievement) then show the Achievement
			if entry.criteriaID and entry.achievementID then
				local rawParent = rawget(entry, "parent");
				if not rawParent or rawParent.achievementID ~= entry.achievementID then
					local critAch = SearchForObject("achievementID", entry.achievementID, "key");
					left = left .. " > " .. (critAch and critAch.text or "???");
				end
			end

			tooltipInfo[#tooltipInfo+1] = { left = item.prefix .. left, right = right }
		end

		if ContainsExceeded > 0 then
			tooltipInfo[#tooltipInfo+1] = { left = (L.AND_MORE):format(ContainsExceeded) }
		end
	end
	return working
end
app.AddEventHandler("OnLoad", function()
	app.Settings.CreateInformationType("SummarizeThings", {
		text = "SummarizeThings",
		priority = 2.9, HideCheckBox = true,
		Process = function(t, reference, tooltipInfo)
			if reference.g then
				if AddContainsData(reference, tooltipInfo) then
					reference.working = true
				end
			end
		end
	})
end)

local SourceSearcher = app.SourceSearcher

do
	local abbrevs = L.ABBREVIATIONS
	local abbrevArray = {}
	for k,v in pairs(abbrevs) do
		abbrevArray[#abbrevArray + 1] = k
	end
	-- do abbreviations from shortest to longest
	app.Sort(abbrevArray, function(a,b) return a:len() > b:len() end)
	-- Performs string replacements from the ABBREVIATIONS table until no more replacements are made
	app.AbbreviateString = function(s, onceOnly)
		local f,r,n,m
		repeat
			-- app.PrintDebug("ABB.!",s)
			m = nil
			for i=1,#abbrevArray do
				f = abbrevArray[i]
				r = abbrevs[f]
				n = s:gsub(f, r)
				if s ~= n then
					-- app.print(s,"(",f,")",r,"=",n)
					m = f
					s = n
				end
			end
			-- app.PrintDebugPrior("ABB.=",s)
		until not m or onceOnly
		return s
	end
	-- quick check that no abbreviation also results in a recursive replacement
	local full
	local rep = app.TableConcat(abbrevArray, nil, nil, " ")
	local count = 0
	repeat
		full = rep
		-- app.PrintDebug("abbrevs",count,full)
		rep = app.AbbreviateString(full, true)
		count = count + 1
		-- app.PrintDebug("abbrevs",count,rep)
	until full == rep or count > 4
	if count > 4 then
		app.report("Recursive Abbreviations detected!",GetLocale())
	end
end

local function AddSourceLinesForTooltip(tooltipInfo, paramA, paramB)
	-- Create a list of sources
	-- app.PrintDebug("SourceLocations",paramA,paramB,SourceLocationSettingsKey[paramA])
	if not app.ThingKeys[paramA] then return end
	local settings = app.Settings
	if not settings:GetTooltipSetting("SourceLocations") or not settings:GetTooltipSetting(SourceLocationSettingsKey[paramA]) then return end

	local text, parent, right
	local character, unavailable, unobtainable = {}, {}, {}
	local showUnsorted = settings:GetTooltipSetting("SourceLocations:Unsorted");
	local showCompleted = settings:GetTooltipSetting("SourceLocations:Completed");
	local issecretvalue = app.WOWAPI.issecretvalue
	local filters = app.Modules.Filter.Filters
	---@type function,function,function,function
	local FilterSettings, FilterInGame, FilterCharacter, FirstParent
		= filters.RecursiveGroupRequirementsFilter, filters.InGame, filters.RecursiveCharacterRequirementsFilter, app.GetRelativeGroup
	local sourcesToShow
	-- paramB is the modItemID for itemID searches, so we may have to fallback to the base itemID if nothing sourced for the modItemID
	-- TODO: Rings from raid showing all difficulties, need fallback matching for items... modItemID, modID, itemID
	-- using a second return, directSources, to indicate the SourceSearcher has returned the Sources rather than the Things
	local allReferences, directSources = SourceSearcher[paramA](paramA,paramB)
	allReferences = allReferences or app.EmptyTable
	-- Groups whose sym is a lone 'select' of this Thing are Sources too, and so are the gathering nodes which give it
	-- (their sym is marked by gather()) unless those are turned off
	local refID = paramA == "itemID" and (app.GetItemIDAndModID(paramB)) or paramB
	local rawRefs = app.GetRawField(paramA .. "Ref", refID)
	if settings:GetTooltipSetting("SourceLocations:Gathering") then
		local gatherRefs = app.GetRawField(paramA .. "GatherRef", refID)
		if gatherRefs and #gatherRefs > 0 then
			if rawRefs and #rawRefs > 0 then
				rawRefs = app.ArrayAppend({}, rawRefs, gatherRefs)
			else
				rawRefs = gatherRefs
			end
		end
	end
	local referenceCount = #allReferences
	local j
	-- app.PrintDebug(directSources and "Source count" or "Search count",#allReferences,paramA,paramB,app.GetItemIDAndModID(paramB))
	for i=1,referenceCount + (rawRefs and #rawRefs or 0) do
		if i > referenceCount then
			j = rawRefs[i - referenceCount]
			parent = j
		else
			j = allReferences[i]
			parent = directSources and j or j.parent
		end
		-- app.PrintDebug("source:",app:SearchLink(j),parent and parent.parent,showCompleted or not app.IsComplete(j))
		if parent and parent.parent and (showCompleted or not app.IsComplete(j))
		then
			text = GenerateSourcePath(parent, parent.objectiveID and 0 or 1);
			-- app.PrintDebug("SourceLocation",text,FilterInGame(j),FilterSettings(parent),FilterCharacter(parent))
			if showUnsorted or issecretvalue(text) or (not text:match(L.UNSORTED) and not text:match(L.HIDDEN_QUEST_TRIGGERS)) then
				-- doesn't meet current unobtainable filters from the Thing itself and its parent chain
				if not FilterInGame(j) or not FilterInGame(parent) then
					unobtainable[#unobtainable + 1] = text..UnobtainableTexture
				else
					-- something user would currently see in a list or not
					sourcesToShow = FilterSettings(parent) and character or unavailable
					-- from obtainable, different character source
					if not FilterCharacter(parent) then
						sourcesToShow[#sourcesToShow + 1] = text..NotCurrentCharacterTexture
					else
						-- check if this needs a status icon even though it's being shown
						right = GetUnobtainableTexture(FirstParent(parent, "e", true) or FirstParent(parent, "u", true) or FirstParent(parent, "phase", true) or parent)
							or (parent.rwp and app.asset("status-prerequisites"))
						if right then
							sourcesToShow[#sourcesToShow + 1] = text.." |T" .. right .. ":0|t"
						else
							sourcesToShow[#sourcesToShow + 1] = text
						end
					end
				end
			end
		end
	end
	-- app.PrintDebug("Sources count",#character,#unobtainable)
	-- if in Debug, add any unobtainable & unavailable sources
	if app.MODE_DEBUG then
		-- app.PrintDebug("+unavailable",#unavailable,"+unobtainable",#unobtainable)
		app.ArrayAppend(character, unavailable, unobtainable)
	elseif #character == 0 and not (paramA == "npcID" or paramA == "creatureID" or paramA == "encounterID") then
		-- no sources available to the character, add any unavailable/unobtainable sources
		if #unavailable > 0 then
			-- app.PrintDebug("+unavailable",#unavailable)
			app.ArrayAppend(character, unavailable)
		elseif #unobtainable > 0 then
			-- app.PrintDebug("+unobtainable",#unobtainable)
			app.ArrayAppend(character, unobtainable)
		end
	end
	if #character > 0 then
		local listing = {}
		local secretListings = {}
		local maximum = settings:GetTooltipSetting("Locations");
		local count = 0;
		app.Sort(character, app.SortDefaults.Strings);
		for _,text in ipairs(character) do
			-- since the strings are sorted, we only need to add ones that are not equal to the previously-added one
			-- instead of checking all existing strings
			if issecretvalue(text) then
				count = count + 1
				if count <= maximum then
					secretListings[#secretListings + 1] = text
				end
			elseif listing[#listing] ~= text then
				count = count + 1;
				if count <= maximum then
					listing[#listing + 1] = text
					-- app.PrintDebug("add source",text)
				end
			-- else app.PrintDebug("exclude source by last match",text)
			end
		end
		if count > maximum then
			listing[#listing + 1] = (L.AND_OTHER_SOURCES):format(count - maximum)
		end
		if #listing > 0 then
			local wrap = settings:GetTooltipSetting("SourceLocations:Wrapping");
			local working
			for _,text in ipairs(listing) do
				text = app.AbbreviateString(text)
				if not working and IsRetrieving(text) then working = true; end
				local left, right = DESCRIPTION_SEPARATOR:split(text);
				tooltipInfo[#tooltipInfo + 1] = { left = left, right = right, wrap = wrap }
			end
			tooltipInfo.hasSourceLocations = true;
			return working
		end
		if #secretListings > 0 then
			local wrap = settings:GetTooltipSetting("SourceLocations:Wrapping");
			for i=1,#secretListings do
				tooltipInfo[#tooltipInfo + 1] = { left = secretListings[i], wrap = wrap }
			end
		end
	end
end
app.AddEventHandler("OnLoad", function()
	local SourceShowKeys = app.CloneDictionary(app.ThingKeys, {
		-- Specific keys which we don't want to list Sources but are considered Things
		npcID = false,
		creatureID = false,
		encounterID = false,
		explorationID = false,
	})
	-- Lists the groups which select a symselector header (e.g. the vendors of a shared vendor armor set) as its Sources
	local function AddSymSelectorSourceLines(tooltipInfo, reference)
		local Symlink = app.Modules.Symlink
		local refs = Symlink and Symlink.GetSymSelectorReferences and Symlink.GetSymSelectorReferences(reference.symselector)
		if not refs or #refs == 0 then return end
		local settings = app.Settings
		if not settings:GetTooltipSetting("SourceLocations") then return end
		local FilterCharacter = app.Modules.Filter.Filters.RecursiveCharacterRequirementsFilter
		local showAll = app.MODE_DEBUG_OR_ACCOUNT
		local texts = {}
		local issecretvalue = app.WOWAPI.issecretvalue
		local ref, text
		for i=1,#refs do
			ref = refs[i]
			if ref.parent then
				text = GenerateSourcePath(ref, 1)
				-- names the game marks secret (e.g. during combat) can't be sorted or abbreviated
				if not text or issecretvalue(text) then
					-- skip it
				elseif not FilterCharacter(ref) then
					-- another race/faction: only listed when showing everything (Account/Debug mode)
					if showAll then texts[#texts + 1] = text..NotCurrentCharacterTexture end
				else
					texts[#texts + 1] = text
				end
			end
		end
		if #texts == 0 then return end
		app.Sort(texts, app.SortDefaults.Strings)
		local maximum = settings:GetTooltipSetting("Locations")
		local wrap = settings:GetTooltipSetting("SourceLocations:Wrapping")
		local count, left, right = 0
		for i=1,#texts do
			text = texts[i]
			if i == 1 or texts[i - 1] ~= text then
				count = count + 1
				if count <= maximum then
					left, right = DESCRIPTION_SEPARATOR:split(app.AbbreviateString(text))
					tooltipInfo[#tooltipInfo + 1] = { left = left, right = right, wrap = wrap }
				end
			end
		end
		if count > maximum then
			tooltipInfo[#tooltipInfo + 1] = { left = (L.AND_OTHER_SOURCES):format(count - maximum), wrap = wrap }
		end
		tooltipInfo.hasSourceLocations = true
	end
	app.Settings.CreateInformationType("SourceLocations", {
		priority = 2.799,
		text = "Source Locations",
		HideCheckBox = true,
		Process = function(t, reference, tooltipInfo)
			if reference.symselector then
				if not tooltipInfo.hasSourceLocations then
					AddSymSelectorSourceLines(tooltipInfo, reference)
				end
				return
			end
			local key = reference.key
			local id = key == "itemID" and reference.modItemID or reference[key]
			if key and id and SourceShowKeys[key] then
				if tooltipInfo.hasSourceLocations then return end
				if AddSourceLinesForTooltip(tooltipInfo, key, id) then
					reference.working = true
				end
			end
		end
	})
end)

local unpack = unpack
-- Some game state changes (quest objectives, accepting/removing quests) only change the Update outcome of a search result
-- (progress, visibility, locks), not which groups it contains. Those bump this generation instead of wiping the search cache,
-- and a cached result is re-updated on its next use rather than searched, cloned and filled again.
local SearchUpdateGeneration = 0
local UpdatedAtGeneration = setmetatable({}, { __mode = "k" })
app.MarkSearchResultsForUpdate = function()
	SearchUpdateGeneration = SearchUpdateGeneration + 1
	app.WipeTooltipInfoCache()
	local WipeSecretTooltipCandidates = app.WipeSecretTooltipCandidates
	if WipeSecretTooltipCandidates then WipeSecretTooltipCandidates() end
end
local function EnsureCurrentUpdate(group, working)
	if group and UpdatedAtGeneration[group] ~= SearchUpdateGeneration then
		local Timing = app.Timing
		local started = Timing and Timing.Enabled and Timing.Begin()
		app.TopLevelUpdateGroup(group, true)
		if started then Timing.End("search: re-update result", started) end
		UpdatedAtGeneration[group] = SearchUpdateGeneration
		working = working or group.working
	end
	return group, working
end
-- An Object which is only listed as a provider (e.g. { "o", id } on a quest objective) has no group of its own,
-- so its search root is built from the groups which use it: their coords and maps, the icon of an Item they provide
-- with it, and their parent as its source. The Items themselves are not listed: the groups using the Object are, and
-- an Item would list them a second time under itself (they use it as a cost)
local function CreateObjectFromProviderReferences(objectID, refs)
	if not refs then return end
	local root, coords, maps, itemID, sourceParent
	local o, providers, p, refCoords, refMaps
	for i=1,#refs do
		o = refs[i]
		providers = o.providers
		if providers then
			for k=1,#providers do
				p = providers[k]
				if p[1] == "o" and p[2] == objectID then
					if not root then
						root = CreateObject({ objectID = objectID })
						coords, maps = {}, {}
						sourceParent = o.sourceParent or o.parent
					elseif sourceParent ~= (o.sourceParent or o.parent) then
						-- used in more than one place: no single source to show
						sourceParent = false
					end
					refCoords = o.coords
					if refCoords then app.AppendCoords(coords, refCoords) end
					refMaps = o.maps
					if refMaps then app.ArrayAppend(maps, refMaps) end
					if not itemID then
						for m=1,#providers do
							p = providers[m]
							if p[1] == "i" then
								itemID = p[2]
								break
							end
						end
					end
					break
				end
			end
		end
	end
	if not root then return end
	if #coords > 0 then root.coords = coords end
	if #maps > 0 then root.maps = maps end
	if itemID and not app.ObjectIcons[objectID] then
		root.icon = app.WOWAPI.GetItemIcon(itemID)
	end
	if sourceParent then root.sourceParent = sourceParent end
	return root
end
app.CreateObjectFromProviderReferences = CreateObjectFromProviderReferences
-- 'background' is only given when this runs inside a coroutine (see the Background Search Results): its functions
-- let the parts which take long yield
local function GetSearchResults(method, paramA, paramB, options, background)
	-- app.PrintDebug("GetSearchResults",method,paramA,paramB)
	if not method then
		print("GetSearchResults: Invalid method: nil");
		return nil, true;
	end
	if not paramA then
		print("GetSearchResults: Invalid paramA: nil");
		return nil, true;
	end

	-- If we are searching for only one parameter, it is a raw link.
	local rawlink;
	if paramB then paramB = tonumber(paramB);
	else rawlink = paramA; end

	local filters = app.Modules.Filter.Filters
	---@type function,function,function
	local RecursiveCharacterRequirementsFilter, RecursiveGroupRequirementsFilter, RecursiveUnobtainableFilter
		= filters.RecursiveCharacterRequirementsFilter, filters.RecursiveGroupRequirementsFilter, filters.RecursiveUnobtainableFilter

	-- Call to the method to search the database.
	local group, a, b
	if options and options.AppendSearchParams then
		group, a, b = method(paramA, paramB, unpack(options.AppendSearchParams))
	else
		group, a, b = method(paramA, paramB)
	end
	-- app.PrintDebug("GetSearchResults:method",group and #group,a,b,paramA,paramB)
	if group then
		if a then paramA = a; end
		if b then paramB = b; end
		if paramA == "modItemID" then paramA = "itemID" end
		-- Move all post processing here?
		if #group > 0 then
			-- For Creatures, Objects and Encounters that are inside of an instance, we only want the data relevant for the instance + difficulty.
			if paramA == "npcID" or paramA == "creatureID" or paramA == "encounterID" or paramA == "objectID" then
				local subgroup = {}
				local o
				for i=1,#group do
					o = group[i]
					if not o.ShouldExcludeFromTooltip then
						subgroup[#subgroup + 1] = o
					end
				end
				group = subgroup
			elseif paramA == "azeriteessenceID" then
				local regroup = {};
				local rank = options and options.Rank
				if app.MODE_ACCOUNT then
					for i,j in ipairs(group) do
						if j.rank == rank and RecursiveUnobtainableFilter(j) then
							if j.mapID or j.parent == nil or j.parent.parent == nil then
								regroup[#regroup+1] = setmetatable({["g"] = {}}, { __index = j })
							else
								regroup[#regroup+1] = j
							end
						end
					end
				else
					for i,j in ipairs(group) do
						if j.rank == rank and RecursiveCharacterRequirementsFilter(j) and RecursiveUnobtainableFilter(j) and RecursiveGroupRequirementsFilter(j) then
							if j.mapID or j.parent == nil or j.parent.parent == nil then
								regroup[#regroup+1] = setmetatable({["g"] = {}}, { __index = j })
							else
								regroup[#regroup+1] = j
							end
						end
					end
				end

				group = regroup;
			elseif paramA == "titleID" or paramA == "followerID" then
				-- Don't do anything
				local regroup = {};
				if app.MODE_ACCOUNT then
					for i,j in ipairs(group) do
						if RecursiveUnobtainableFilter(j) then
							regroup[#regroup+1] = setmetatable({["g"] = {}}, { __index = j })
						end
					end
				else
					for i,j in ipairs(group) do
						if RecursiveCharacterRequirementsFilter(j) and RecursiveUnobtainableFilter(j) and RecursiveGroupRequirementsFilter(j) then
							regroup[#regroup+1] = setmetatable({["g"] = {}}, { __index = j })
						end
					end
				end

				group = regroup;
			end
		end
	else
		group = {};
	end

	-- Determine if this is a cache for an item
	if rawlink and not paramB then
		local itemString = app.Modules.Item.CleanLink(rawlink)
		if itemString:match("item") then
			-- app.PrintDebug("Rawlink SourceID",sourceID,rawlink)
			local _, itemID, enchantId, gemId1, gemId2, gemId3, gemId4, suffixId, uniqueId, linkLevel, specializationID, upgradeId, linkModID, numBonusIds, bonusID1 = (":"):split(itemString);
			if itemID then
				itemID = tonumber(itemID);
				local modID = tonumber(linkModID) or 0;
				if modID == 0 then modID = nil; end
				local bonusID = (tonumber(numBonusIds) or 0) > 0 and tonumber(bonusID1) or 3524;
				if bonusID == 3524 then bonusID = nil; end
				local sourceID = app.GetSourceID(rawlink);
				if sourceID then
					paramA = "sourceID"
					paramB = sourceID
					-- app.PrintDebug("use sourceID params",paramA,paramB)
				else
					paramA = "itemID";
					paramB = GetGroupItemIDWithModID(nil, itemID, modID, bonusID) or itemID;
					-- app.PrintDebug("use itemID params",paramA,paramB)
				end
			end
		else
			local kind, id = (":"):split(rawlink);
			kind = kind:lower();
			if id then id = tonumber(id); end
			if kind == "itemid" then
				paramA = "itemID";
				paramB = id;
			elseif kind == "questid" then
				paramA = "questID";
				paramB = id;
			elseif kind == "creatureid" or kind == "npcid" then
				paramA = "npcID";
				paramB = id;
			elseif kind == "achievementid" then
				paramA = "achievementID";
				paramB = id;
			end
		end
	end

	-- Create clones of the search results
	if not group.g then
		-- Clone all the non-ignored groups so that things don't get modified in the Source
		-- app.PrintDebug("Cloning Roots for",paramA,paramB,"#group",group and #group);
		local cloned = {};
		for _,o in ipairs(group) do
			-- app.PrintDebug("Clone:",app:SearchLink(o),GetRelativeValue(o, "sourceIgnored"),app.GetRelativeRawWithField(o, "sourceIgnored"),GenerateSourcePath(o, 1))
			if not GetRelativeValue(o, "sourceIgnored") then
				cloned[#cloned + 1] = CreateObject(o)
			end
		end
		-- replace the Source references with the cloned references
		group = cloned;
		local clearSourceParent = #group > 1;
		-- Find or Create the root group for the search results, and capture the results which need to be nested instead
		local root, filtered
		local nested = {};
		-- app.PrintDebug("Find Root for",paramA,paramB,"#group",group and #group);
		-- check for Item groups in a special way to account for extra ID's
		if paramA == "itemID" then
			local refinedMatches = app.GroupBestMatchingItems(group, paramB);
			if refinedMatches then
				-- move from depth 3 to depth 1 to find the set of items which best matches for the root
				for depth=3,1,-1 do
					if refinedMatches[depth] then
						-- app.PrintDebug("refined",depth,#refinedMatches[depth])
						if not root then
							for _,o in ipairs(refinedMatches[depth]) do
								-- object meets filter criteria and is exactly what is being searched
								if RecursiveCharacterRequirementsFilter(o) then
									-- app.PrintDebug("filtered root");
									if root then
										if filtered then
											-- app.PrintDebug("merge root",app:SearchLink(o));
											-- app.PrintTable(o)
											MergeProperties(root, o, filtered);
											-- other root content will be nested after
											MergeObjects(nested, o.g);
										else
											local otherRoot = root;
											-- app.PrintDebug("replace root",app:SearchLink(otherRoot));
											root = o;
											MergeProperties(root, otherRoot);
											-- previous root content will be nested after
											MergeObjects(nested, otherRoot.g);
										end
									else
										root = o;
										-- app.PrintDebug("first root",app:SearchLink(o));
									end
									filtered = true
								else
									-- app.PrintDebug("unfiltered root",app:SearchLink(o),o.modItemID,paramB);
									if root then MergeProperties(root, o, true);
									else root = o; end
								end
							end
						else
							for _,o in ipairs(refinedMatches[depth]) do
								-- Not accurate matched enough to be the root, so it will be nested
								-- app.PrintDebug("nested",app:SearchLink(o))
								nested[#nested + 1] = o
							end
						end
					end
				end
			end
		else
			for _,o in ipairs(group) do
				-- If the obj "is" the root obj
				-- app.PrintDebug(o.key,o[o.key],o.modItemID,"=parent>",o.parent and o.parent.key,o.parent and o.parent.key and o.parent[o.parent.key],o.parent and o.parent.text);
				if GroupMatchesParams(o, paramA, paramB) then
					-- object meets filter criteria and is exactly what is being searched
					if RecursiveCharacterRequirementsFilter(o) then
						-- app.PrintDebug("filtered root");
						if root then
							if filtered then
								-- app.PrintDebug("merge root",o.key,o[o.key]);
								-- app.PrintTable(o)
								MergeProperties(root, o, filtered);
								-- other root content will be nested after
								MergeObjects(nested, o.g);
							else
								local otherRoot = root;
								-- app.PrintDebug("replace root",otherRoot.key,otherRoot[otherRoot.key]);
								-- app.PrintTable(o)
								root = o;
								MergeProperties(root, otherRoot);
								-- previous root content will be nested after
								MergeObjects(nested, otherRoot.g);
							end
						else
							-- app.PrintDebug("first root",o.key,o[o.key]);
							-- app.PrintTable(o)
							root = o;
						end
						filtered = true
					else
						-- app.PrintDebug("unfiltered root",o.key,o[o.key],o.modItemID,paramB);
						if root then MergeProperties(root, o, true);
						else root = o; end
					end
				else
					-- Not the root, so it will be nested
					-- app.PrintDebug("nested")
					nested[#nested + 1] = o
				end
			end
		end
		if not root and paramA == "objectID" then
			root = CreateObjectFromProviderReferences(paramB, nested)
		end
		if not root then
			-- app.PrintDebug("Create New Root",paramA,paramB)
			if paramA == "criteriaID" then
				local critID, achID = (":"):split(paramB)
				root = CreateObject({ [paramA] = tonumber(critID), achievementID = tonumber(achID) })
			else
				root = CreateObject({ [paramA] = paramB })
			end
			root.missing = true
		end
		-- If rawLink exists, import it into the root
		if rawlink then app.ImportRawLink(root, rawlink); end
		-- Ensure the param values are consistent with the new root object values (basically only affects creatureID)
		paramA, paramB = root.key, root[root.key];
		-- Special Case for itemID, need to use the modItemID for accuracy in item matching
		if root.itemID then
			if paramA ~= "sourceID" then
				paramA = "itemID"
				paramB = root.modItemID or paramB
			end
			-- if our item root has a bonusID, then we will rely on upgrade module to provide any upgrade
			-- raw groups with 'up' will never be sourced with a bonusID
			local bonusID = root.bonusID
			if bonusID ~= 3524 and bonusID or 0 > 0 then
				root.up = nil
			end
		end
		-- app.PrintDebug("Root",root.key,root[root.key],root.modItemID,root.up,root._up);
		-- app.PrintTable(root)
		-- app.PrintDebug("Root Collect",root.collectible,root.collected,root.collectibleAsCost,root.hasUpgrade);
		-- app.PrintDebug("params",paramA,paramB);
		-- app.PrintDebug(#nested,"Nested total");
		if #nested > 0 then
			-- Nest the objects by matching filter priority if it's not a currency
			if paramA ~= "currencyID" then
				PriorityNestObjects(root, nested, nil, RecursiveCharacterRequirementsFilter, RecursiveGroupRequirementsFilter)
			else
				-- do roughly the same logic for currency, but will not add the skipped objects afterwards
				local added = {};
				for i,o in ipairs(nested) do
					-- If the obj meets the recursive group filter
					if RecursiveCharacterRequirementsFilter(o) then
						-- Merge the obj into the merged results
						-- app.PrintDebug("Merge object",o.key,o[o.key])
						added[#added + 1] = o
					end
				end
				-- Nest the added objects
				NestObjects(root, added)
			end
		end

		-- if not root.key then
		-- 	app.PrintDebug("UNKNOWN ROOT GROUP",paramA,paramB)
		-- 	app.PrintTable(root)
		-- end

		-- Single group which matches the root, then collapse it
		-- This could only happen if a Thing is literally listed underneath itself...
		if root.g and #root.g == 1 then
			local o = root.g[1];
			-- if not o.key then
			-- 	app.PrintDebug("UNKNOWN OBJECT GROUP",paramA,paramB)
			-- 	app.PrintTable(o)
			-- end
			if o.key then
				local okey, rootkey = o.key, root.key
				-- print("Check Single",root.key,root.key and root[root.key],o.key and root[o.key],o.key,o.key and o[o.key],root.key and o[root.key])
				-- Heroic Tusks of Mannoroth triggers this logic
				if (root[okey] == o[okey]) or (root[rootkey] == o[rootkey]) then
					-- print("Single group")
					root.g = nil;
					MergeProperties(root, o, true);
				end
			end
		end

		-- Replace as the group
		group = root;
		-- Ensure some specific relative values are captured in the base group
		-- can make this a loop if there ends up being more needed...
		if options and options.ForceDifficulty then
			group.difficultyID = app.GetCurrentDifficultyID()
		else
			group.difficultyID = GetRelativeValue(group, "difficultyID")
		end
		-- Ensure no weird parent references attached to the base search result if there were multiple search results
		group.parent = nil;
		if clearSourceParent then
			group.sourceParent = nil;
		end

		-- app.PrintDebug(group.g and #group.g,"Merge total");
		-- app.PrintDebug("Final Group",group.key,group[group.key],group.collectible,group.collected,app:SearchLink(group.sourceParent),options and options.SkipFill and "SKIPFILL" or "FILL");
		-- app.PrintDebug("Group Type",group.__type)

		-- Fill the search result but not if the search itself was skipped (Mark of Honor) or indicated to skip
		if not options or not options.SkipFill then
			-- Fill up the group
			if background then
				background.Pause("search")
				background.SetPhase("fill")
				app.FillGroups(group, { Pause = background.Pause })
				background.SetPhase("parents")
			else
				app.FillGroups(group)
			end
		end

		-- Only need to build groups from the top level
		if background then
			background.AssignChildren(group);
		else
			app.AssignChildren(group);
		end
	-- delete sub-groups if there are none
	elseif #group.g == 0 then
		group.g = nil;
	end

	if background then
		background.Pause("parents")
		background.SetPhase("update")
		app.TopLevelUpdateGroupPausable(group, true, background.IsDue);
	else
		app.TopLevelUpdateGroup(group, true);
	end
	UpdatedAtGeneration[group] = SearchUpdateGeneration

	group.isBaseSearchResult = true;

	return group, group.working
end
-- Track the NPC whose merchant window is open, so searches can prefer that vendor's sources (see lib/Sort.lua)
do
	local issecretvalue = app.WOWAPI.issecretvalue
	app.AddEventRegistration("MERCHANT_SHOW", function()
		local guid = UnitGUID("npc")
		local npcID
		if guid and not issecretvalue(guid) then
			local guidType, _, _, _, _, id = ("-"):split(guid)
			if guidType == "Creature" or guidType == "Vehicle" then npcID = tonumber(id) end
		end
		app.CurrentMerchantNPCID = npcID
	end)
	app.AddEventRegistration("MERCHANT_CLOSED", function()
		app.CurrentMerchantNPCID = nil
	end)
end
app.GetCachedSearchResults = function(method, paramA, paramB, options)
	-- app.print("GCSR",paramA,paramB,options and options.IgnoreCache)
	-- Tooltip info is cached per search group, and some tooltips change while a modifier key is held,
	-- so cache results separately per modifier state
	local modifier = IsModifierKeyDown() and "+mod" or ""
	-- Results can differ by open merchant, so cache them per merchant
	local merchantNPCID = app.CurrentMerchantNPCID
	if merchantNPCID then
		local key = (paramB and paramA..":"..paramB or paramA) .. "@" .. merchantNPCID .. modifier
		if options and options.IgnoreCache then
			return GetSearchResults(method, paramA, paramB, options)
		end
		return EnsureCurrentUpdate(app.GetCachedData(key, GetSearchResults, method, paramA, paramB, options));
	end
	if options then
		if options.IgnoreCache then
			return GetSearchResults(method, paramA, paramB, options)
		end
		-- add a 10sec cache window to lookups
		-- probably long enough that any repeated use is smoother, but short enough that user actions would typically result in fresh lookups
		if options.ShortCache then
			local time = math_floor(GetTime() / 10)
			return EnsureCurrentUpdate(app.GetCachedData((paramB and paramA..":"..paramB or paramA)..time..modifier, GetSearchResults, method, paramA, paramB, options));
		end
	end
	return EnsureCurrentUpdate(app.GetCachedData((paramB and paramA..":"..paramB or paramA)..modifier, GetSearchResults, method, paramA, paramB, options));
end

-- Background Search Results
-- The search result of a Currency or Item which buys a huge number of Things (Honor: 1,500+, Mark of Honor: 9,900+)
-- takes hundreds of milliseconds to clone, Fill, Update and sort, for a tooltip which lists 25 of them. The worst of them
-- had their purchases left out of tooltips for that reason (SkipPurchases). For a tooltip, such a result is built inside
-- a coroutine over many frames instead. Until it is done the tooltip gets the result without its purchases
-- ('isLoadingContents'), and since that one is 'working' the tooltip keeps asking until the full one is there.
local BACKGROUND_SEARCH_MIN_PURCHASES, BACKGROUND_SEARCH_BUDGET_MS, BACKGROUND_SEARCH_REBUILDS = 100, 10, 2
local BackgroundSearches, BackgroundSearchRunner = {}, nil
local c_create, c_resume, c_status, c_yield = coroutine.create, coroutine.resume, coroutine.status, coroutine.yield
local debugprofilestop = debugprofilestop
local SliceStarted, LastPauseCheck, Phase = 0, 0, "search"
-- Allows changing how long a background search may run each frame, mainly for testing
-- (with a huge budget the result is built in one go, to compare it with one built over many frames)
app.SetBackgroundSearchBudget = function(ms)
	BACKGROUND_SEARCH_BUDGET_MS = math.max(1, tonumber(ms) or 10)
end
-- While a recording runs: the stretches without a pause which are too long for a frame, by where they ended
local function NoteTimeWithoutPause(now, site)
	local gap = now - LastPauseCheck
	LastPauseCheck = now
	if gap > 4 then
		local Timing = app.Timing
		if Timing and Timing.Enabled then
			Timing.Add("search-background: no pause before " .. Phase .. (site and ("/" .. site) or ""), gap)
		end
	end
end
local function IsBackgroundSearchDue()
	local now = debugprofilestop()
	NoteTimeWithoutPause(now, "update")
	return now - SliceStarted >= BACKGROUND_SEARCH_BUDGET_MS
end
local function PauseBackgroundSearch(site)
	local now = debugprofilestop()
	NoteTimeWithoutPause(now, site)
	if now - SliceStarted >= BACKGROUND_SEARCH_BUDGET_MS then c_yield() end
end
-- (app.AssignChildren, which can pause)
local function AssignChildrenPausable(parent)
	local g = parent.g
	if g then
		local group
		for i=1,#g do
			group = g[i]
			group.parent = parent
			AssignChildrenPausable(group)
		end
		PauseBackgroundSearch("parents")
	end
end
-- A stable sort which can pause (table.sort can't: no yield across a C function)
local function SortPausable(t, compare)
	local n = #t
	if n < 2 then return end
	local src, dst, width = t, {}, 1
	local i, a, b, k, mid, hi
	local steps = 0
	while width < n do
		i = 1
		while i <= n do
			mid = i + width - 1
			if mid > n then mid = n end
			hi = mid + width
			if hi > n then hi = n end
			a, b, k = i, mid + 1, i
			while a <= mid and b <= hi do
				if compare(src[b], src[a]) then
					dst[k] = src[b]
					b = b + 1
				else
					dst[k] = src[a]
					a = a + 1
				end
				k = k + 1
				-- (the last merges are as long as the whole table)
				steps = steps + 1
				if steps >= 50 then
					steps = 0
					PauseBackgroundSearch()
				end
			end
			while a <= mid do dst[k] = src[a]; a = a + 1; k = k + 1 end
			while b <= hi do dst[k] = src[b]; b = b + 1; k = k + 1 end
			i = hi + 1
			PauseBackgroundSearch()
		end
		src, dst, width = dst, src, width * 2
	end
	if src ~= t then
		for j=1,n do t[j] = src[j] end
	end
end
local function SortForTooltipPausable(g, compare)
	if not g then return end
	SortPausable(g, compare)
	for i=1,#g do
		SortForTooltipPausable(g[i].g, compare)
	end
	PauseBackgroundSearch()
end
local BackgroundSearchFunctions = {
	Pause = PauseBackgroundSearch,
	IsDue = IsBackgroundSearchDue,
	AssignChildren = AssignChildrenPausable,
	SetPhase = function(phase) Phase = phase end,
}
local function BuildSearchResultsInBackground(method, paramA, paramB, options)
	Phase = "search"
	local group, working = GetSearchResults(method, paramA, paramB, options, BackgroundSearchFunctions)
	Phase = "sort"
	-- The tooltip sorts the whole result by its hierarchy: do that here already, where it can pause
	if group then
		group.builtInBackground = true
		if group.g then
			-- (a very large result is shown as it is, see AddContainsData)
			if app.CountContainsEntries(group.g) <= app.MaxSortedContainsEntries then
				SortForTooltipPausable(group.g, app.SortDefaults.Hierarchy)
			end
			group.sortedForTooltip = true
		end
	end
	return group, working
end
local function ContinueBackgroundSearch(job)
	-- replaced, or the search cache was wiped: what it has so far is out of date
	if BackgroundSearches[job.key] ~= job then return end
	if job.generation ~= app.GetSearchCacheGeneration() then
		BackgroundSearches[job.key] = nil
		return
	end
	-- nobody has asked for it in a while and it didn't begin yet
	if not job.started and GetTime() - job.asked > 2 then
		BackgroundSearches[job.key] = nil
		return
	end
	job.started = true
	local skipLevel = app.GetSkipLevel()
	app.SetSkipLevel(1)
	SliceStarted = debugprofilestop()
	LastPauseCheck = SliceStarted
	local ok, group, working = c_resume(job.co)
	app.SetSkipLevel(skipLevel)
	if not ok then
		-- the next one who asks gets it built in one go
		job.failed = true
		app.ClearCoroutinePauses()
		app.PrintError(group, "BackgroundSearch", job.co)
	elseif c_status(job.co) ~= "dead" then
		BackgroundSearchRunner.RepeatNextFrame()
	else
		job.co = nil
		job.result = group
		job.working = working
		app.RefreshTooltipsLoadingContents()
	end
end
local function StartBackgroundSearch(job)
	job.started = nil
	job.generation = app.GetSearchCacheGeneration()
	local method, paramA, paramB, options = job.method, job.paramA, job.paramB, job.options
	job.co = c_create(function() return BuildSearchResultsInBackground(method, paramA, paramB, options) end)
	if not BackgroundSearchRunner then BackgroundSearchRunner = app.CreateRunner("search-background") end
	BackgroundSearchRunner.Run(ContinueBackgroundSearch, job)
end
-- The 'method' for GetCachedData: what it returns is only cached once it isn't 'working'
local function GetSearchResultsInBackground(key, method, paramA, paramB, options)
	local job = BackgroundSearches[key]
	if job and (job.failed or job.generation ~= app.GetSearchCacheGeneration()) then
		BackgroundSearches[key] = nil
		if job.failed then return GetSearchResults(method, paramA, paramB, options) end
		job = nil
	end
	if not job then
		-- what is shown meanwhile: the Currency itself and where it comes from
		local placeholderOptions = { SkipFill = true }
		if options then
			for k,v in pairs(options) do placeholderOptions[k] = v end
		end
		local placeholder = GetSearchResults(method, paramA, paramB, placeholderOptions)
		placeholder.isLoadingContents = true
		job = { key = key, method = method, paramA = paramA, paramB = paramB, options = options, placeholder = placeholder, rebuilds = 0 }
		BackgroundSearches[key] = job
		job.asked = GetTime()
		StartBackgroundSearch(job)
		return placeholder, true
	end
	job.asked = GetTime()
	local result = job.result
	if not result then return job.placeholder, true end
	if job.co then
		-- (being built again, see below)
		return result, true
	end
	if job.working and job.rebuilds < BACKGROUND_SEARCH_REBUILDS then
		-- Something in it wasn't loaded by the game yet. A result like that is not cached but built again
		-- the next time: do the same here, a few times at most
		job.rebuilds = job.rebuilds + 1
		StartBackgroundSearch(job)
		return result, true
	end
	BackgroundSearches[key] = nil
	return result
end
-- Like GetCachedSearchResults, for a tooltip which asks again while the result is 'working'
app.GetCachedSearchResultsForTooltip = function(method, paramA, paramB, options)
	-- How many Things does it buy?
	local purchases
	-- (options which change how a result is cached or Filled keep the usual way)
	if not (options and (options.IgnoreCache or options.ShortCache or options.SkipFill)) then
		if paramB then
			if type(paramB) == "number" then
				if paramA == "currencyID" then
					purchases = SearchForField("currencyIDAsCost", paramB)
				elseif paramA == "itemID" then
					purchases = app.GetRawField("itemIDAsCost", paramB)
				end
			end
		elseif type(paramA) == "string" and not app.WOWAPI.issecretvalue(paramA) then
			-- an Item link
			local itemID = tonumber(paramA:match("item:(%d+)"))
			if itemID then purchases = app.GetRawField("itemIDAsCost", itemID) end
		end
	end
	if not purchases or #purchases < BACKGROUND_SEARCH_MIN_PURCHASES then
		return app.GetCachedSearchResults(method, paramA, paramB, options)
	end
	local key = paramB and paramA..":"..paramB or paramA
	local merchantNPCID = app.CurrentMerchantNPCID
	if merchantNPCID then key = key .. "@" .. merchantNPCID end
	key = key .. (IsModifierKeyDown() and "+mod" or "")
	return EnsureCurrentUpdate(app.GetCachedData(key, GetSearchResultsInBackground, key, method, paramA, paramB, options))
end
end	-- Search results Lib

(function()
-- Keys for groups which are in-game 'Things'
app.ThingKeys = {
	-- filterID = true,
	flightpathID = true,
	-- professionID = true,
	-- categoryID = true,
	-- mapID = true,
	conduitID = true,
	currencyID = true,
	itemID = true,
	toyID = true,
	sourceID = true,
	speciesID = true,
	recipeID = true,
	runeforgepowerID = true,
	spellID = true,
	missionID = true,
	mountID = true,
	mountmodID = true,
	illusionID = true,
	questID = true,
	objectID = true,
	artifactID = true,
	azeriteessenceID = true,
	followerID = true,
	factionID = true,
	titleID = true,
	campsiteID = true,
	decorID = true,
	firstcraftID = true,
	garrisonbuildingID = true,
	professionnodeID = true,
	achievementID = true,	-- special handling
	criteriaID = true,	-- special handling
	-- 1 - Specific keys which we don't want to list Contains data on row reference tooltips but are considered Things
	npcID = 1,
	creatureID = 1,
	encounterID = 1,
	explorationID = 1,
	pvprankID = 1,
};
local SpecificSources = {
	headerID = {},
}
if rawget(app.HeaderConstants, "COMMON_BOSS_DROPS") then
	SpecificSources.headerID[app.HeaderConstants.COMMON_BOSS_DROPS] = true
end
if rawget(app.HeaderConstants, "COMMON_VENDOR_ITEMS") then
	SpecificSources.headerID[app.HeaderConstants.COMMON_VENDOR_ITEMS] = true
end
if rawget(app.HeaderConstants, "DROPS") then
	SpecificSources.headerID[app.HeaderConstants.DROPS] = true
end
local KeepSourced = {
	criteriaID = true
}
local SourceSearcher = app.SourceSearcher
local function GetThingSources(field, value)
	if field == "achievementID" then
		return SearchForField(field, value)
	end
	if field == "itemID" then
		-- allow extra return val (indicates directSources)
		return SourceSearcher.itemID(field, value)
	end
	-- ignore extra return vals
	local results = app.SearchForLink(field..":"..value)
	return results
end
-- TODO: probably have parser generate CraftedItemDB for simpler use
local function GetCraftingOutputRecipes(thing)
	local recipeIDs
	local itemID = thing.itemID
	for reagent,recipes in pairs(app.ReagentsDB) do
		for recipeID,info in pairs(recipes) do
			if app.UnpackReagent(info) == itemID then
				if recipeIDs then recipeIDs[#recipeIDs + 1] = recipeID
				else recipeIDs = { recipeID } end
			end
		end
	end
	return recipeIDs
end

-- Whether the group lists the given Object as one of its providers
local function IsObjectProvider(group, objectID)
	local providers = group.providers
	if not providers then return end
	local p
	for i=1,#providers do
		p = providers[i]
		if p[1] == "o" and p[2] == objectID then return true end
	end
end
-- Builds a 'Source' group from the parent of the group (or other listings of this group) and lists it under the group itself for
local function BuildSourceParent(group)
	-- only show sources for Things or specific of other types
	if not group or not group.key then return; end
	local groupKey, thingKeys = group.key, app.ThingKeys;
	local thingCheck = thingKeys[groupKey];
	local specificSource = SpecificSources[groupKey]
	if specificSource then
		specificSource = specificSource[group[groupKey]];
	end
	-- group with some Source-able data can be treated as specific Source
	if not specificSource and (
		group.npcID or group.cr or group.crs or group.providers
	) then
		specificSource = true;
	end
	if not thingCheck and not specificSource then return; end

	-- pull all listings of this 'Thing'
	local keyValue = group[groupKey];
	local isDirectSources
	local things = specificSource and { group }
	if not things then
		things, isDirectSources = GetThingSources(groupKey, keyValue)
	end
	-- app.PrintDebug("BuildSourceParent",group.hash,thingCheck,specificSource,keyValue,#things,isDirectSources)
	-- if app.Debugging then
	-- 	local sourceGroup = app.CreateRawText("DEBUG THINGS", {
	-- 		["OnUpdate"] = app.AlwaysShowUpdate,
	-- 		["skipFill"] = true,
	-- 		["g"] = {},
	-- 	})
	-- 	NestObjects(sourceGroup, things, true)
	-- 	NestObject(group, sourceGroup, nil, 1)
	-- end
	if things then
		local groupHash = group.hash;
		local parents = {};
		local isAchievement = groupKey == "achievementID";
		local parentKey, parent;
		-- collect all possible parent groups for all instances of this Thing
		for _,thing in ipairs(things) do
			if isDirectSources then
				-- a quest objective is shown inside its quest, so both are listed
				local questRef = thing.objectiveID and thing.parent
				while questRef and not questRef.questID do questRef = questRef.parent end
				if questRef then
					local pRef = CreateObject(questRef, true)
					local objectiveRef = CreateObject(thing)
					objectiveRef.OnSetVisibility = app.AlwaysShowUpdate
					pRef._showAsSource = true
					NestObject(pRef, objectiveRef)
					parents[#parents + 1] = pRef
				else
					parents[#parents + 1] = CreateObject(thing)
				end
			elseif groupKey == "objectID" and thing.objectiveID and IsObjectProvider(thing, keyValue) then
				-- an Object which is only a provider on a quest objective is Sourced by that objective's quest
				-- (only the quest: the objective's own providers are this Object and what it gives)
				parent = thing.parent
				while parent do
					parentKey = parent.key
					if parentKey and parent[parentKey] and parent.hash ~= groupHash and thingKeys[parentKey] then
						parents[#parents + 1] = CreateObject(parent, true)
						break
					end
					parent = parent.parent
				end
			elseif isAchievement or GroupMatchesParams(thing, groupKey, keyValue) then
				--- Ancestor object inspected when building a list of sources for a collectible.
				---@class ATTTempParentObject
				---@field key string # Name of the field that identifies the source parent object.
				---@field hash string # Object hash used to exclude the original group from its source list.
				---@field npcID number # NPC ID associated with this source parent.
				---@field creatureID number # Creature ID identifying this source parent.
				---@field _keepSource boolean # Source-retention flag declared for temporary parent objects.
				---@field parent ATTTempParentObject # Next ancestor to inspect when searching for a source parent.
				parent = thing.parent;
				while parent do
					-- app.PrintDebug("parent",parent.text,parent.key)
					parentKey = parent.key;
					if parentKey and parent[parentKey] and parent.hash ~= groupHash then
						-- only show certain types of parents as sources.. typically 'Game World Things'
						-- or if the parent is directly tied to an NPC
						if thingKeys[parentKey] or parent.npcID then
							-- add the parent for display later
							parent = CreateObject(parent, true)
							parents[#parents + 1] = parent
							-- achievement criteria can nest inside their Source for clarity
							if isAchievement and KeepSourced[thing.key] then
								NestObject(parent, thing, true)
							end
							break
						-- or a header which is linked into other places by a symselector (e.g. a shared vendor armor set)
						elseif parent.symselector then
							parents[#parents + 1] = CreateObject(parent, true)
							break
						-- or a map
						elseif parent.mapID then
							parent = app.CreateVisualHeaderWithGroups(CreateObject(parent, true))
							parents[#parents + 1] = parent
							-- achievement criteria can nest inside their Source for clarity
							if isAchievement and KeepSourced[thing.key] then
								NestObject(parent, thing, true)
							end
							break
						-- or a header with tagged NCPs
						elseif parent.headerID and (parent.cr or parent.crs) then
							for _,npcID in app.EachID(parent.cr, parent.crs) do
								parents[#parents + 1] = CreateObject(SearchForObject("npcID", npcID, "field") or {["npcID"] = npcID}, true)
							end
							break
						end
					end
					-- move to the next parent if the current parent is not a valid 'Thing'
					parent = parent.parent;
				end
				-- Things tagged with an npcID should show that NPC as a Source
				if thing.key ~= "npcID" and thing.npcID and thing.hash ~= group.hash then
					local parentNPC = CreateObject(SearchForObject("npcID", thing.npcID, "field") or {["npcID"] = thing.npcID}, true)
					parents[#parents + 1] = parentNPC
					-- achievement criteria can nest inside their Source for clarity
					if isAchievement and KeepSourced[thing.key] then
						NestObject(parentNPC, thing, true)
					end
				end
				-- Things tagged with many npcIDs should show all those NPCs as a Source
				if thing.cr or thing.crs then
					local parentNPC;
					for _,npcID in app.EachID(thing.cr, thing.crs) do
						parentNPC = CreateObject(SearchForObject("npcID", npcID, "field") or {["npcID"] = npcID}, true)
						parents[#parents + 1] = parentNPC
						-- achievement criteria can nest inside their Source for clarity
						if isAchievement and KeepSourced[thing.key] then
							NestObject(parentNPC, thing, true)
						end
					end
				end
				-- Things tagged with providers should show the providers as a Source
				if thing.providers then
					local type, id;
					for _,p in ipairs(thing.providers) do
						type, id = p[1], p[2];
						-- app.PrintDebug("Root Provider",type,id);
						---@type any
						local pRef = (type == "i" and SearchForObject("itemID", id, "field"))
								or   (type == "o" and SearchForObject("objectID", id, "field"))
								or   (type == "n" and SearchForObject("npcID", id, "field"))
								or   (type == "s" and SearchForObject("spellID", id, "field"));
						if pRef then
							pRef = CreateObject(pRef, true);
							parents[#parents + 1] = pRef
						else
							pRef = (type == "i" and app.CreateItem(id))
								or   (type == "o" and app.CreateObject(id))
								or   (type == "n" and app.CreateNPC(id))
								or   (type == "s" and app.CreateSpell(id));
							parents[#parents + 1] = pRef
						end
						-- achievement criteria can nest inside their Source for clarity
						if isAchievement and thing.key == "criteriaID" then
							NestObject(pRef, thing, true)
						end
					end
				end
				-- Things tagged with qg/qgs should show the quest givers as a Source
				if thing.qg or thing.qgs then
					for _,id in app.EachID(thing.qg, thing.qgs) do
						-- app.PrintDebug("Root Provider",type,id);
						local pRef = SearchForObject("npcID", id, "field");
						if pRef then
							pRef = CreateObject(pRef, true);
							parents[#parents + 1] = pRef
						else
							pRef = app.CreateNPC(id);
							parents[#parents + 1] = pRef
						end
					end
				end
				-- Things tagged with qs/qss should show where the quest starters are obtained as a Source
				-- (e.g. the object a book is looted from, with the book nested inside),
				-- or the quest starter itself when it has no known source
				if thing.qs or thing.qss then
					for _,id in app.EachID(thing.qs, thing.qss) do
						local found
						local items = SearchForField("itemID", id)
						if items then
							for _,item in ipairs(items) do
								local itemParent = item.parent
								while itemParent do
									local itemParentKey = itemParent.key
									if itemParentKey and itemParent[itemParentKey] and itemParent.hash ~= groupHash
										and (thingKeys[itemParentKey] or itemParent.npcID) then
										local pRef = CreateObject(itemParent, true)
										local itemRef = CreateObject(item, true)
										-- always show the quest starter and its source, even when the starter isn't collectible
										itemRef.OnSetVisibility = app.AlwaysShowUpdate
										pRef._showAsSource = true
										NestObject(pRef, itemRef, true)
										parents[#parents + 1] = pRef
										found = true
										break
									end
									itemParent = itemParent.parent
								end
							end
						end
						if not found then
							local pRef = SearchForObject("itemID", id, "field");
							if pRef then
								pRef = CreateObject(pRef, true);
								parents[#parents + 1] = pRef
							else
								pRef = app.CreateItem(id);
								parents[#parents + 1] = pRef
							end
						end
					end
				end
				-- Things which are an Item output of one or more Crafting Recipes should show those Recipes as a Source
				if thing.itemID then
					local recipes = GetCraftingOutputRecipes(thing)
					if recipes then
						for _,recipeID in ipairs(recipes) do
							local pRef = SearchForObject("recipeID", recipeID, "field");
							if pRef then
								pRef = CreateObject(pRef, true);
								parents[#parents + 1] = pRef
							else
								pRef = app.CreateRecipe(recipeID);
								parents[#parents + 1] = pRef
							end
							pRef.OnUpdate = app.AlwaysShowUpdate
						end
					end
				end
				-- Things tagged with 'sourceQuests' should show the quests as a Source (if the Thing itself is not a raw Quest)
				-- if thing.sourceQuests and groupKey ~= "questID" then
				-- 	local questRef;
				-- 	for _,sq in ipairs(thing.sourceQuests) do
				-- 		questRef = SearchForObject("questID", sq) or {["questID"] = sq};
				-- 		parents[#parents+1] = questRef
				-- 	end
				-- end
			end
		end
		-- Raw Criteria include their containing Achievement as the Source
		-- re-popping this Achievement will do normal Sources for all the Criteria and be useful
		if groupKey == "criteriaID" then
			local achID = group.achievementID;
			parent = CreateObject(SearchForObject("achievementID", achID, "key") or { achievementID = achID }, true)
			-- app.PrintDebug("add achievement for empty criteria",achID)
			parents[#parents + 1] = parent
		end

		if #parents == 0 then return end

		-- if there are valid parent groups for sources, merge them into a 'Source(s)' group
		-- app.PrintDebug("Found parents",#parents)
		local sourceGroup = app.CreateRawText(L.SOURCES, {
			description = L.SOURCES_DESC,
			icon = 134441,
			OnSetVisibility = app.ReturnTrue,
			sourceIgnored = true,
			skipFull = true,
			SortPriority = -3.0,
			g = {},
			IgnorePopout=true,
		})
		for _,parent in ipairs(parents) do
			-- if there's nothing nested under the parent, then force it to be visible
			-- otherwise the visibility can be driven by the nested thing
			parent.OnSetVisibility = (not parent.g or parent._showAsSource) and app.AlwaysShowUpdate or nil	-- TODO: filter actual unobtainable sources...
		end
		PriorityNestObjects(sourceGroup, parents, nil, app.Modules.Filter.Filters.RecursiveCharacterRequirementsFilter, app.Modules.Filter.Filters.RecursiveGroupRequirementsFilter);
		NestObject(group, sourceGroup, nil, 1);
	end
end
app.AddEventHandler("OnNewPopoutGroup", BuildSourceParent)
end)();

-- Main Data
-- Initial Data Loading Events
-- TODO: with Progressive loading, these cache events might also need to be per-frame spread...
app.AddEventHandler("OnHiddenDataCached", function(categories)
	for key,category in pairs(categories) do
		--print("Found Hidden Category:", key);
		category.RootCategory = key;
		-- hidden data fields are only cached when hooked to a Window
	end
end)
-- Caching the whole database at once freezes the game for a second or more, so it runs inside a coroutine which
-- pauses whenever it has used the time budget of a frame. One step on the Event Runner resumes it each frame.
-- 'OnDataCached' fires once everything is cached.
-- 'instant' (the Instant load style, see /att use-progressive-loading): all of it right here instead, in the frame
-- of PLAYER_LOGIN. That frame is inside of the loading screen, so its length shows as a longer loading screen and
-- not as a frozen game, and ATT is complete by the time the player (and any other addon) can ask it for anything.
local CACHE_FRAME_BUDGET_MS = 20
local function CacheRootCategories(categories, rootData, instant)
	-- the categories are only complete once the 'OnBuildDataCache' handlers have run
	for key,category in pairs(categories) do
		--print("Found Category:", key);
		category.RootCategory = key;
		NestObject(rootData, category)
	end
	if instant then
		app.AssignChildren(rootData)
		app.CacheFields(rootData)
		app.HandleEvent("OnDataCached", categories, rootData)
		return
	end

	local debugprofilestop, yield = debugprofilestop, coroutine.yield
	local frameStarted, groups = 0, 0
	-- called for every group: looks at the clock once per 50 groups
	local function PauseCheck()
		groups = groups + 1
		if groups >= 50 then
			groups = 0
			if debugprofilestop() - frameStarted >= CACHE_FRAME_BUDGET_MS then yield() end
		end
	end
	local function AssignChildren(parent)
		local g = parent.g
		if g then
			local group
			for i=1,#g do
				PauseCheck()
				group = g[i]
				group.parent = parent
				AssignChildren(group)
			end
		end
	end
	local CacheFieldsPausable = app.CacheFieldsPausable
	local caching = coroutine.create(function()
		-- app.PrintMemoryUsage()
		-- app.PrintDebug("Begin Cache Prime")
		-- categories can merge while nesting, so this uses what ended up under the root
		local g = rootData.g
		local category
		for i=1,#g do
			category = g[i]
			category.parent = rootData
			AssignChildren(category)
			CacheFieldsPausable(category, PauseCheck)
		end
		-- app.PrintDebugPrior("Ended Cache Prime")
		-- app.PrintMemoryUsage()
	end)
	local Runner = app.Runners.events
	local function ContinueCaching()
		-- (it is already done if something else had to cache fields meanwhile, which finishes this caching first)
		if coroutine.status(caching) ~= "dead" then
			frameStarted = debugprofilestop()
			local ok, err = coroutine.resume(caching)
			if not ok then
				app.PrintError(err, "CacheRootCategories", caching)
			elseif coroutine.status(caching) ~= "dead" then
				-- not done: this same step continues next frame, ahead of anything queued behind it
				Runner.RepeatNextFrame()
				return
			end
		end
		-- the Event Runner is running, so these handlers are queued behind this step
		app.HandleEvent("OnDataCached", categories, rootData)
	end
	Runner.Run(ContinueCaching)
end

function app:GetDatabaseRoot()
	-- app.PrintMemoryUsage("app:GetDatabaseRoot init")

	-- not really worth moving this into a Class since it's literally allowed to be used once
	local DefaultRootKeys = {
		__type = function(t) return "ROOT" end,
		title = function(t)
			return t.modeString .. DESCRIPTION_SEPARATOR .. t.untilNextPercentage
		end,
		summaryText = function(t)
			if not rawget(t,"TLUG") and app.CurrentCharacter then
				local primeData = app.CurrentCharacter.PrimeData
				if primeData then
					return app.Modules.Color.GetProgressColorText(primeData.progress, primeData.total)
				end
			end
			return app.Modules.Color.GetProgressColorText(t.progress, t.total)
		end,
		modeString = function(t)
			return app.Settings:GetModeString()
		end,
		untilNextPercentage = function(t)
			if not rawget(t,"TLUG") and app.CurrentCharacter then
				local primeData = app.CurrentCharacter.PrimeData
				if primeData then
					return app.Modules.Color.GetProgressTextToNextPercent(primeData.progress, primeData.total)
				end
			end
			return app.Modules.Color.GetProgressTextToNextPercent(t.progress, t.total)
		end,
		visible = app.ReturnTrue,
	}
	app.CloneDictionary(app.BaseClass.__class, DefaultRootKeys)

	-- Update the Row Data by filtering raw data (this function only runs once)
	local rootData = setmetatable({
		key = "ROOT",
		text = L.TITLE,
		icon = app.asset("logo_32x32"),
		preview = app.asset("Discord_2_128"),
		awp = app.IsForever and 16000 or nil,
		description = L.DESCRIPTION,
		font = "GameFontNormalLarge",
		SortType = "Global",
		expanded = true,
		g = {},
	}, {
		__index = function(t, key)
			local defaultKeyFunc = DefaultRootKeys[key]
			if defaultKeyFunc then return defaultKeyFunc(t) end
		end,
		__newindex = function(t, key, val)
			-- app.PrintDebug("Top-Root-Set",rawget(t,"TLUG"),key,val)
			if key == "visible" then
				return;
			end
			-- until the Main list receives a top-level update
			if not rawget(t,"TLUG") then
				-- ignore setting progress/total values
				if key == "progress" or key == "total" then
					return;
				end
			end
			rawset(t, key, val);
		end
	});

	-- app.PrintMemoryUsage("Finished loading data cache")
	app.GetDatabaseRoot = function()
		-- app.PrintDebug("Cached data cache")
		return rootData;
	end
	return rootData;
end

app.AddEventHandler("OnReady", function()
	-- warning about debug logging in case it sneaks in we can realize quicker
	app.PrintDebug("NOTE: ATT debug prints enabled!")
end);

-- Startup Event
app:RegisterFuncEvent("PLAYER_LOGIN", function(addonName)
	-- Old Saved Variables
	local AllTheThingsAD = app.LocalizeGlobalIfAllowed("AllTheThingsAD", true);	-- For account-wide data.

	-- Cache the Localized Category Data
	AllTheThingsAD.LocalizedCategoryNames = setmetatable(AllTheThingsAD.LocalizedCategoryNames or {}, { __index = app.CategoryNames });
	app.CategoryNames = nil;

	-- Clear some keys which got added and shouldn't have been
	AllTheThingsAD.ExplorationDB = nil
	AllTheThingsAD.ExplorationAreaPositionDB = nil

	-- clear harvest data on load in case someone forgets
	AllTheThingsHarvestItems = {};
	-- The Item Finder's harvest is only kept to be read out of the SavedVariables file after a reload or logout,
	-- so it doesn't need to stay in memory for the following sessions.
	AllTheThingsAD.HarvestedItemDatabase = nil;

	-- Character Data Storage
	local characterData = app.LocalizeGlobalIfAllowed("ATTCharacterData", true);
	local currentCharacter = characterData[app.GUID];
	if not currentCharacter then
		currentCharacter = {};
		characterData[app.GUID] = currentCharacter;
	end
	currentCharacter.build = app.GameBuildVersion;
	local name = GetUnitName("player");
	local realm = GetRealmName();
	if name then currentCharacter.name = name; end
	if realm then currentCharacter.realm = realm; end
	if app.Me then currentCharacter.text = app.Me; end
	if app.GUID then currentCharacter.guid = app.GUID; end
	if app.Level then currentCharacter.lvl = app.Level; end
	if app.FactionID then currentCharacter.factionID = app.FactionID; end
	if app.ClassIndex then currentCharacter.classID = app.ClassIndex; end
	if app.RaceIndex then currentCharacter.raceID = app.RaceIndex; end
	if app.Class then currentCharacter.class = app.Class; end
	if app.Race then currentCharacter.race = app.Race; end
	if not currentCharacter.ActiveSkills then currentCharacter.ActiveSkills = {}; end
	if not currentCharacter.CustomCollects then currentCharacter.CustomCollects = {}; end
	if not currentCharacter.Professions then currentCharacter.Professions = {}; end
	app.CurrentCharacter = currentCharacter;
	app.AddEventHandler("OnPlayerLevelUp", function()
		currentCharacter.lvl = app.Level;
	end);

	-- Account Wide Data Storage
	local accountWideData = app.LocalizeGlobalIfAllowed("ATTAccountWideData", true);

	-- Notify Event Handlers that Saved Variable Data is available.
	app.HandleEvent("OnSavedVariablesAvailable", currentCharacter, accountWideData, characterData);

	-- Clean up unused saved variables if they become deprecated after being pushed to Git
	accountWideData.Campsite = nil
	accountWideData.WarbandScene = nil
	accountWideData.TEMP_TWWSources = nil
	currentCharacter.CommonItems = nil
	accountWideData.CommonItems = nil

	-- Clean up other matching Characters with identical Name-Realm but differing GUID
	app.AddEventHandler("OnLoad", function()
		local myGUID = app.GUID;
		local myName, myRealm = currentCharacter.name, currentCharacter.realm;
		local toClean;
		-- Names can repeat across regions. Without a realm only the current GUID is reliable.
		if myName and myName ~= "" and myRealm and myRealm ~= "" then
			local fullName = myName .. "-" .. myRealm;
			for guid,character in pairs(characterData) do
				local matches = character.name == myName and character.realm == myRealm;
				-- A stale label can outlive a transfer. Use it only if both saved fields are missing.
				if not character.name and not character.realm and character.text then
					matches = character.text:match("^|cff%x%x%x%x%x%x(.*)|r$") == fullName;
				end
				if matches and guid ~= myGUID then
					toClean = toClean or {};
					toClean[#toClean+1] = guid;
				end
			end
		end
		if toClean then
			local copyTables = { "Buildings","GarrisonBuildings","FlightPaths" };
			local cleanCharacterFunc = function(guid)
				-- copy the set of IDs from the duplicate character which are not easily refreshed
				local character = characterData[guid];
				for _,tableName in ipairs(copyTables) do
					local copyTable = character[tableName];
					if copyTable then
						-- app.PrintDebug("Copying Dupe",tableName)
						local currentTable = currentCharacter[tableName];
						if not currentTable then
							-- old/restored character missing copied data
							currentTable = {}
							currentCharacter[tableName] = currentTable
						end
						for ID,complete in pairs(copyTable) do
							-- app.PrintDebug("Check",ID,complete,"?",currentTable[ID])
							if complete and not currentTable[ID] then
								-- app.PrintDebug("Copied Completed",ID)
								currentTable[ID] = complete;
							end
						end
					end
				end
				-- Remove the actual dupe data afterwards
				-- move to a backup table temporarily in case anyone reports weird issues, we could potentially resolve them?
				local backups = accountWideData._CharacterBackups;
				if not backups then
					backups = {};
					accountWideData._CharacterBackups = backups;
				end
				backups[guid] = character;
				characterData[guid] = nil;
				local count = 0
				for guid,char in pairs(backups) do
					count = count + 1
				end
				app.print("Removed & Backed up Duplicate Data of Current Character:",character.text,guid,"[You have",count,"total character backups]")
				app.print("Use '/att remove-deleted-character-backups help' for more info")
			end
			for _,guid in ipairs(toClean) do
				app.FunctionRunner.Run(cleanCharacterFunc, guid);
			end
		end

		-- Allows removing the character backups that ATT automatically creates for duplicated characters which are replaced by new ones
		app.ChatCommands.Add("remove-deleted-character-backups", function(args)
			local backups = 0
			for guid,char in pairs(accountWideData._CharacterBackups or app.EmptyTable) do
				backups = backups + 1
			end
			accountWideData._CharacterBackups = nil
			app.print("Cleaned up",backups,"character backups!")
			return true
		end, {
			Category = "Maintenance",
			"Usage : /att remove-deleted-character-backups",
			"Allows permanently removing all deleted character backup data",
			"-- ATT removes and cleans out character-specific cached data which is stored by a character with the same Name-Realm as the logged-in character but a different character GUID. If you find yourself creating and deleting a lot of repeated characters, this will clean up those characters' data backups",
		})
	end)

	-- Initialize Settings
	app.Settings:Initialize();

	-- Event handlers which need Saved Variable data which is added by OnSavedVariablesAvailable handlers into saved variables
	app.HandleEvent("OnAfterSavedVariablesAvailable", currentCharacter, accountWideData, characterData);

	-- Determine the load style for ATT data
	-- Progressive is the default: each handler which builds or caches data runs in its own frame, instead of all
	-- of them freezing the game in the login frame. LoadStyle 0 (Instant) is only used when chosen via the command
	local loadStyle = AllTheThingsSavedVariables.LoadStyle
	if loadStyle ~= 0 then
		app.DesignateRunnerEvent("OnBuildDataCache")
		app.DesignateRunnerEvent("OnBuildHiddenDataCache")
		app.DesignateRunnerEvent("OnDataCached")
		app.DesignateRunnerEvent("OnHiddenDataCached")
	end
	if loadStyle == 1 then
		app.AddEventHandler("OnStartup", function()
			app.print((LFG_LIST_LOADING or "Loading..."),DONE)
		end)
		-- reminder in chat if progressive loading was chosen via the command
		app.print((UNIT_NAMEPLATES_THREAT_DISPLAY_PROGRESSIVE or "Progressive"),(LFG_LIST_LOADING or "Loading..."),"Toggle via /att use-progressive-loading")
	end

	-- OnLoad events can fire once all data is loaded & cached
	app.AddEventHandler("OnLoad", function()
		app.RemoveAllEventHandlers("OnBuildHiddenDataCache")
		app.RemoveAllEventHandlers("OnBuildDataCache")
		app.RemoveAllEventHandlers("OnHiddenDataCached")
		app.RemoveAllEventHandlers("OnDataCached")
	end)
	-- app.DesignateAwaitedEvent("OnLoad", "OnBuildHiddenDataCache", "OnBuildDataCache", "OnHiddenDataCached", "OnDataCached")
	app.LinkEventSequence("OnDataCached", "OnLoad")

	-- Build the Categories and assign them to temporary tables.
	local AllCategories, AllHiddenCategories = {}, {}
	app.HandleEvent("OnBuildHiddenDataCache", AllHiddenCategories)
	app.HandleEvent("OnBuildDataCache", AllCategories)
	-- Cache the data for the first time
	app.HandleEvent("OnHiddenDataCached", AllHiddenCategories)
	if loadStyle == 0 then
		-- Instant: the handlers above have run already, and the caching does so now (see CacheRootCategories)
		CacheRootCategories(AllCategories, app:GetDatabaseRoot(), true)
	else
		app.Runners.events.Run(CacheRootCategories, AllCategories, app:GetDatabaseRoot())
	end
	AllHiddenCategories = nil
	AllCategories = nil

	-- TEMP
	-- Talebound fallback since we skip loading the entire file due to having no way to detect within the file itself
	if not app.CreateDecor then
		app.CreateDecor = app.ExtendClass("Item", "Decor", "decorID", {});
	end
end)
