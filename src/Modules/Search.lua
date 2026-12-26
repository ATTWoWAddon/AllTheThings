-- Search Module
local _, app = ...;

-- Concepts:
-- Encapsulates the functionality for performing and handling 'search' type capabilities in ATT
-- Module Dependencies:
-- DataHandling, Item
-- Class Dependencies:
-- Miscellaneous

-- Global locals
local floor, 	  type, tonumber,pairs,wipe,tremove
	= math.floor, type, tonumber,pairs,wipe,tremove

-- App locals
local SearchForObject, GetRelativeRawWithField
	= app.SearchForObject, app.GetRelativeRawWithField

-- Search API Implementation
-- Access via AllTheThings.Modules.Search
local api = {};
app.Modules.Search = api;

-- Module locals
local CleanLink,GetGroupItemIDWithModID,GetItemIDAndModID,NestObject,CreateObject,CreateWrapFilterHeader
app.AddEventHandler("OnLoad", function()
	CleanLink = app.Modules.Item.CleanLink
	if not CleanLink then
		error("Search Module requires Modules.Item.CleanLink definition!")
	end
	GetGroupItemIDWithModID = app.GetGroupItemIDWithModID
	if not GetGroupItemIDWithModID then
		error("Search Module requires app.GetGroupItemIDWithModID definition!")
	end
	GetItemIDAndModID = app.GetItemIDAndModID
	if not GetItemIDAndModID then
		error("Search Module requires app.GetItemIDAndModID definition!")
	end
	NestObject = app.NestObject
	if not NestObject then
		error("Search Module requires app.NestObject definition!")
	end
	-- TODO: convert to CreateClassInstance once it uses proper key priority
	CreateObject = app.__CreateObject
	if not CreateObject then
		error("Search Module requires app.__CreateObject definition!")
	end
	CreateWrapFilterHeader = app.CreateVisualHeaderWithGroups
	if not CreateWrapFilterHeader then
		error("Search Module requires app.CreateWrapFilterHeader definition!")
	end
end)

-- Defines various short-hand or alternate 'kind' values and their accurate cache-based lookups
local KeyMaps = setmetatable({
	a = "achievementID",
	achievement = "achievementID",
	azessence = "azeriteessenceID",
	battlepet = "speciesID",
	c = "currencyID",
	camp = "campsiteID",
	creature = "npcID",
	currency = "currencyID",
	crit = "criteriaID",
	enchant = "spellID",
	fc = "firstcraftID",
	fp = "flightpathID",
	follower = "followerID",
	gameobject = "objectID",
	garrbuilding = "garrisonbuildingID",
	garrfollower = "followerID",
	housingdecor = "decorID",
	-- Both kinds of Adventure Guide link identify journal entries, which
	-- can differ from ATT's own instance and encounter keys.
	journalinstance = "journalInstanceID",
	["journal:0"] = "journalInstanceID",
	journalencounter = "journalEncounterID",
	["journal:1"] = "journalEncounterID",
	i = "modItemID",
	item = "modItemID",
	m = "spellID",
	mount = "spellID",
	mm = "itemID",
	mountmod = "itemID",
	n = "npcID",
	npc = "npcID",
	nonbattlepet = "speciesID",
	o = "objectID",
	object = "objectID",
	pn = "professionnodeID",
	pvprank = "pvprankID",
	r = "spellID",
	recipe = "spellID",
	rfp = "runeforgepowerID",
	s = "sourceID",
	source = "sourceID",
	species = "speciesID",
	spell = "spellID",
	talent = "spellID",
	transmogappearance = "sourceID",
	q = "questID",
	quest = "questID",
}, { __index = function(t,key) return key.."ID" end})
-- For external use of obtaining the proper Search Key field
api.GetSearchKeyField = function(kind)
	return KeyMaps[kind:lower():gsub("id", "")]
end
-- For external use of obtaining the proper Search Key field
api.GetKeyField = function(kind)
	local key = KeyMaps[kind:lower():gsub("id", "")]
	if key == "modItemID" then
		return "itemID"
	end
	return key
end

local function SearchByItemLink(link)
	-- Parse the link and get the itemID and bonus ids.
	-- app.PrintDebug("SearchByItemLink",link)
	local linkData = {(":"):split(link)}
	-- app.PrintTable(linkData)
	local itemID = linkData[2]
	if not itemID then return end
	-- ref: https://warcraft.wiki.gg/wiki/ItemLink
	-- indexes are shifted by 1 due to 'item' being the first index
	itemID = tonumber(itemID) or 0;
	local modID = tonumber(linkData[13]) or 0
	local bonusCount = tonumber(linkData[14]) or 0
	local bonusID1 = bonusCount > 0 and linkData[15] or 0
	local itemModifierIndex = 15 + bonusCount
	local itemModifierCount = tonumber(linkData[itemModifierIndex]) or 0
	local artifactID
	if app.GameBuildVersion >= 70000 and itemModifierCount > 0 then
		for i=itemModifierIndex + 1,itemModifierIndex + (2 * itemModifierCount),2 do
			if linkData[i] == "8" then
				artifactID = tonumber(linkData[i + 1])
				break
			end
		end
	end
	local search
	-- Don't use SourceID for artifact searches since they contain many SourceIDs
	local sourceID = not artifactID and app.GetSourceID(link);
	if sourceID then
		-- Search for the Source ID. (an appearance)
		-- app.PrintDebug("SEARCHING FOR ITEM LINK WITH SOURCE", link, itemID, sourceID);
		search = SearchForObject("sourceID", sourceID, nil, true)
		-- app.PrintDebug("SFL.sourceID",sourceID,#search)
		-- if #search > 0 then return search, "sourceID", sourceID end
		return search, "sourceID", sourceID
	end
	-- Search for the Item ID. (an item without an appearance)
	-- app.PrintDebug("SFL-exact",itemID, modID, (tonumber(bonusCount) or 0) > 0 and bonusID1)
	local exactItemID
	local modItemID
	-- Artifacts use a different modItemID
	if artifactID then
		exactItemID = app.GetArtifactModItemID(itemID, artifactID, modID == 0)
		-- fallback to non-offhand... still something about the links that makes some 2H artifacts weird
		modItemID = app.GetArtifactModItemID(itemID, artifactID)
		-- app.PrintDebug("artifact!",exactItemID)
	else
		exactItemID = GetGroupItemIDWithModID(nil, itemID, modID, bonusID1);
		modItemID = GetGroupItemIDWithModID(nil, itemID, modID);
	end
	-- app.PrintDebug("SEARCHING FOR ITEM LINK", link, exactItemID, modItemID, itemID);
	if exactItemID ~= itemID then
		search = SearchForObject("modItemID", exactItemID, nil, true);
		-- app.PrintDebug("SFL.modItemID",exactItemID,#search)
		if #search > 0 then return search, "modItemID", exactItemID end
	end
	if modItemID ~= itemID and modItemID ~= exactItemID then
		search = SearchForObject("modItemID", modItemID, nil, true);
		-- app.PrintDebug("SFL.modItemID",modItemID,#search)
		if #search > 0 then return search, "modItemID", modItemID end
	end
	return SearchForObject("itemID", itemID, nil, true), "itemID", itemID
end

local function SearchByKindLink(link)
	-- app.PrintDebug("SearchByKindLink",link)
	local kind, id, id2, id3 = (":"):split(link)
	kind = kind:lower():gsub("id", "")
	if id then id = tonumber(id) end
	if not id or not kind then
		-- can't search for nothing!
		return;
	end
	-- special case for 'journal' since it can split to instance or encounter
	if kind == "journal" then
		kind = kind..":"..id
		id = id2
		id = tonumber(id)
	end
	--print(link:gsub("|c", "c"):gsub("|h", "h"));
	-- app.PrintDebug("SFL",kind,">",KeyMaps[kind],id,id2,id3)
	kind = KeyMaps[kind]
	if kind == "journalEncounterID" then
		-- All tagged versions count, including NPC and object rows on Classic.
		-- There is no equivalent ATT key to try for a missing journal entry.
		if not id or id <= 0 or id % 1 ~= 0 then return app.EmptyTable, kind, id end
		return SearchForObject(kind, id, "field", true), kind, id
	elseif kind == "modItemID" then
		if not id2 and not id3 then
			id, id2, id3 = GetItemIDAndModID(id)
		end
		id = GetGroupItemIDWithModID(nil, id, id2, id3)
	end
	-- app.PrintDebug("Search",kind,id,#SearchForObject(kind, id, nil, true))
	local results = SearchForObject(kind, id, "key", true)
	-- field search if nothing found
	if #results == 0 then
		results = SearchForObject(kind, id, "field", true)
		-- lenient search if nothing found
		if #results == 0 then
			results = SearchForObject(kind, id, nil, true)
		end
		-- special case for missing criteria
		if #results == 0 and kind == "criteriaID" then
			return results, kind, id..":"..(id2 or "")
		end
	end
	return results, kind, id
end

local function SearchForLink(link)
	if not link then return end
	-- (another addon can ask for a link before ATT has finished loading, see app.GetLinkReference: nothing can be
	-- searched for until then)
	if not CleanLink then return end
	local cleanlink = CleanLink(link)

	-- real item links we should use the search by item link
	if link:match("|Hitem:") then
		return SearchByItemLink(cleanlink)
	end

	-- otherwise use our custom search by kind
	return SearchByKindLink(cleanlink)
end
app.SearchForLink = SearchForLink;

local SourceSearcher
do
	local GetRawField = app.GetRawField
	-- A table which provides a function based on Thing-Key to return the Searches or Sources of that Thing
	SourceSearcher = setmetatable({
		itemID = function(field, id)
			local results = SearchForObject("itemID", id, "field", true)
			if results and #results > 0 then return results end
			local baseItemID = GetItemIDAndModID(id)
			results = SearchForObject("itemID", baseItemID, "field", true)
			if results and #results > 0 then return results end
			results = SearchForObject("qItemID", baseItemID, "none", true)
			return results, true
		end,
		currencyID = function(field, id)
			local results = SearchForObject(field, id, "field", true)
			return results
		end,
		achievementID = function(field, id)
			local results = SearchForObject(field, id, "key", true)
			return results
		end,
		LinkSources = function(link)
			local cleanlink = CleanLink(link)
			local kind, id = cleanlink and (":"):split(cleanlink)
			if id then id = tonumber(id) end
			if not id or not kind then
				-- can't search for nothing!
				return
			end
			kind = KeyMaps[kind]
			local searcher = SourceSearcher[kind]
			return searcher(kind, id)
		end,
	},{
		__index = function(t, field)
			return GetRawField
		end
	})
	-- Some key-based Searches should simply use a different field
	SourceSearcher.mountmodID = SourceSearcher.itemID
	SourceSearcher.heirloomID = SourceSearcher.itemID
	SourceSearcher.modItemID = SourceSearcher.itemID
	-- Key-based searches only
	SourceSearcher.factionID = SourceSearcher.achievementID
	app.SourceSearcher = SourceSearcher
end

-- Search Results
local IncludeUnavailableRecipes, IgnoreBoEFilter;
-- Set some logic which is used during recursion without needing to set it on every recurse
local function SetRescursiveFilters()
	IncludeUnavailableRecipes = not app.BuildSearchResponse_IgnoreUnavailableRecipes;
	IgnoreBoEFilter = app.Modules.Filter.SettingsFilters.IgnoreBoEFilter;
end
api.SearchNil = "zsxdcfawoidsajd"
local MainRoot
local ClonedHierarchyGroups = {};
local ClonedHierarachyMapping = {};
local SearchGroups = {};
local DropFields = {}
-- A set of Criteria functions which must all be valid for each search result to be included in the response
local __SearchCriteria = {
	-- Include unavailable Recipes or any content which is not a Recipe or meets the BoE filter
	function(o) return IncludeUnavailableRecipes or not o.spellID or IgnoreBoEFilter(o) end,
}
local SearchCriteria = {}
-- A set of Criteria functions which must all be valid for each search result to be included in the response
local __SearchValueCriteria = {
	-- Include if the field of the group matches the desired value
	function(o, field, value) return o[field] == value end,
}
local SearchValueCriteria = {}
-- A set of Criteria functions which must all be valid for each search result to be included in the response
local __ParentInclusionCriteria = {
	-- Exclude hierarchical parents which don't exist, or specify '_nosearch' or are 'sourceIgnored'
	function(parent)
		-- check the parent to see if this parent chain will be excluded
		if not parent then
			-- app.PrintDebug("Don't capture non-parented",group.text)
			return
		end
		if GetRelativeRawWithField(parent, "sourceIgnored") then
			-- app.PrintDebug("Don't capture SourceIgnored",parent.text)
			return
		end
		if GetRelativeRawWithField(parent, "_nosearch") then
			-- app.PrintDebug("Don't capture _nosearch",parent.text)
			return
		end
		return true
	end
}
local ParentInclusionCriteria = {}
-- A set of Filter functions which are evaluated against the final result hierarchy to determine any final individual group exclusions
local __RecursiveFilterCriteria = {}
local RecursiveFilterCriteria = {}
local Eval_SearchCriteria,Eval_SearchValueCriteria,Eval_ParentInclusionCriteria,Eval_RecursiveFilterCriteria
local function __Eval_SearchCriteria(o)
	for i=1,#SearchCriteria do
		if not SearchCriteria[i](o) then return end
	end
	return true
end
local function __Eval_SearchValueCriteria(o, field, value)
	for i=1,#SearchValueCriteria do
		if not SearchValueCriteria[i](o, field, value) then return end
	end
	return true
end
local function __Eval_ParentInclusionCriteria(o)
	for i=1,#ParentInclusionCriteria do
		if not ParentInclusionCriteria[i](o) then return end
	end
	return true
end
local function __Eval_RecursiveFilterCriteria(o)
	for i=1,#RecursiveFilterCriteria do
		if not RecursiveFilterCriteria[i](o) then return end
	end
	return true
end
local function ResetCriterias(criteria)
	wipe(SearchCriteria)
	wipe(SearchValueCriteria)
	wipe(ParentInclusionCriteria)
	wipe(RecursiveFilterCriteria)
	local sc = criteria and criteria.SearchCriteria or __SearchCriteria
	for i=1,#sc do
		SearchCriteria[#SearchCriteria + 1] = sc[i]
	end
	local svc = criteria and criteria.SearchValueCriteria or __SearchValueCriteria
	for i=1,#svc do
		SearchValueCriteria[#SearchValueCriteria + 1] = svc[i]
	end
	local pic = criteria and criteria.ParentInclusionCriteria or __ParentInclusionCriteria
	for i=1,#pic do
		ParentInclusionCriteria[#ParentInclusionCriteria + 1] = pic[i]
	end
	local rfc = criteria and criteria.RecursiveFilterCriteria or __RecursiveFilterCriteria
	for i=1,#rfc do
		RecursiveFilterCriteria[#RecursiveFilterCriteria + 1] = rfc[i]
	end
	Eval_SearchCriteria = #SearchCriteria > 0 and __Eval_SearchCriteria or app.ReturnTrue
	Eval_SearchValueCriteria = #SearchValueCriteria > 0 and __Eval_SearchValueCriteria or app.ReturnTrue
	Eval_ParentInclusionCriteria = #ParentInclusionCriteria > 0 and __Eval_ParentInclusionCriteria or app.ReturnTrue
	Eval_RecursiveFilterCriteria = #RecursiveFilterCriteria > 0 and __Eval_RecursiveFilterCriteria or app.ReturnTrue
end
-- Wraps a given object such that it can act as an unfiltered Header of the base group
local function CloneGroupIntoHeirarchy(group)
	local groupCopy = CreateWrapFilterHeader(group);
	ClonedHierarachyMapping[group] = groupCopy;
	return groupCopy;
end
-- Finds existing clone of the parent group, or clones the group into the proper clone hierarchy
local function MatchOrCloneParentInHierarchy(group)
	if group then
		-- already cloned group, return the clone
		local groupCopy = ClonedHierarachyMapping[group];
		if groupCopy then return groupCopy; end

		-- check the parent to see if this parent chain will be excluded
		local parent = group.parent;
		if not Eval_ParentInclusionCriteria(parent) then
			-- app.PrintDebug("PIH-PCrit",app:SearchLink(parent))
			return false
		end

		-- is this a top-level group?
		if parent == MainRoot then
			groupCopy = CloneGroupIntoHeirarchy(group);
			groupCopy.__priorSearchRoot = true
			ClonedHierarchyGroups[#ClonedHierarchyGroups + 1] = groupCopy
			-- app.PrintDebug("Added top cloned parent",groupCopy.text)
			return groupCopy;
		elseif group.__priorSearchRoot then
			groupCopy = CloneGroupIntoHeirarchy(group);
			ClonedHierarchyGroups[#ClonedHierarchyGroups + 1] = groupCopy
			-- app.PrintDebug("Added top cloned parent from __priorSearchRoot",groupCopy.text)
			return groupCopy;
		else
			-- need to clone and attach this group to its cloned parent
			local clonedParent = MatchOrCloneParentInHierarchy(parent);
			if not clonedParent then
				-- app.PrintDebug("PIH-NoParent",app:SearchLink(parent))
				return
			end
			groupCopy = CloneGroupIntoHeirarchy(group);
			NestObject(clonedParent, groupCopy);
			return groupCopy;
		end
	end
end
-- Filter flags which the Parser places on a header for all of its content. Cloned headers drop them,
-- so each cloned Thing takes them from its original parents to stay filtered like in the main list
local InheritedFilterFields = { "pvp", "pb", "sr" }
-- Adds one Sourced group to ClonedHierarchyGroups
local function BuildClonedHierarchySource(source)
	if Eval_SearchCriteria(source) then
		-- find/clone the expected parent group in hierarchy
		local parent = MatchOrCloneParentInHierarchy(source.parent);
		if parent then
			-- clone the Thing into the cloned parent
			local thing = DropFields.g and CreateObject(source, true) or CreateObject(source);
			-- don't copy in any extra data for the thing which can pull things into groups, or reference other groups
			if DropFields.sym then thing.sym = nil; end
			thing.sourceParent = nil;
			for f=1,#InheritedFilterFields do
				local field = InheritedFilterFields[f]
				if thing[field] == nil then
					thing[field] = GetRelativeRawWithField(source.parent, field)
				end
			end
			-- need to map the cloned Thing also since it may end up being a parent of another Thing
			ClonedHierarachyMapping[source] = thing;
			NestObject(parent, thing);
		elseif parent == nil then
			-- app.PrintDebug("CloneHierarchy-Fail",source.parent,app:SearchLink(source))
			app.PrintDebug("Search results are missing expected hierarchy (parent). Ensure searches are performed against hierarchical datasets. ==>",app:SearchLink(source))
		end
	-- else app.PrintDebug("Criteria-Fail:",app:SearchLink(source))
	end
end
-- Builds ClonedHierarchyGroups from an array of Sourced groups
local function BuildClonedHierarchy(sources)
	-- app.PrintDebug("BSR:Sourced",sources and #sources)
	if not sources or #sources == 0 then return end
	-- for each source of each Thing with the value
	for i=1,#sources do
		BuildClonedHierarchySource(sources[i])
	end
end
-- The same for a search which may pause (see BuildTargettedSearchResponse): building the hierarchy is most of the
-- time of a search with many results, so it pauses here as well.
-- Everything a search works with is shared by all searches, and another one can run while this one is paused. So
-- before it pauses it puts what it has away and leaves empty tables in its place, and takes it back afterwards.
-- Returns true once it is complete, and nothing when the search was cancelled while it was paused
local function BuildClonedHierarchyPausable(sources, pause)
	if not sources or #sources == 0 then return true end
	local IsDue = app.IsUpdatePauseDue
	local built = 0
	for i=1,#sources do
		BuildClonedHierarchySource(sources[i])
		built = built + 1
		if built >= 16 then
			built = 0
			if not IsDue or IsDue() then
				local mainRoot, groups, mapping, drop = MainRoot, ClonedHierarchyGroups, ClonedHierarachyMapping, DropFields
				local sc, svc, pic, rfc = SearchCriteria, SearchValueCriteria, ParentInclusionCriteria, RecursiveFilterCriteria
				local esc, esvc, epic, erfc = Eval_SearchCriteria, Eval_SearchValueCriteria, Eval_ParentInclusionCriteria, Eval_RecursiveFilterCriteria
				local recipes, boe = IncludeUnavailableRecipes, IgnoreBoEFilter
				ClonedHierarchyGroups, ClonedHierarachyMapping, DropFields = {}, {}, {}
				SearchCriteria, SearchValueCriteria, ParentInclusionCriteria, RecursiveFilterCriteria = {}, {}, {}, {}
				if pause() then return end
				MainRoot, ClonedHierarchyGroups, ClonedHierarachyMapping, DropFields = mainRoot, groups, mapping, drop
				SearchCriteria, SearchValueCriteria, ParentInclusionCriteria, RecursiveFilterCriteria = sc, svc, pic, rfc
				Eval_SearchCriteria, Eval_SearchValueCriteria, Eval_ParentInclusionCriteria, Eval_RecursiveFilterCriteria = esc, esvc, epic, erfc
				IncludeUnavailableRecipes, IgnoreBoEFilter = recipes, boe
			end
		end
	end
	return true
end
-- Recursively collects all groups which have the specified field existing
local function AddSearchGroupsByField(groups, field)
	if not groups then return end
	local group
	for i=1,#groups do
		group = groups[i]
		if group[field] ~= nil then
			SearchGroups[#SearchGroups + 1] = group
		else
			AddSearchGroupsByField(group.g, field);
		end
	end
end
-- Recursively collects all groups which have the specified field=value
local function AddSearchGroupsByFieldValue(groups, field, value)
	if not groups then return end
	local group
	for i=1,#groups do
		group = groups[i]
		if Eval_SearchValueCriteria(group, field, value) then
			SearchGroups[#SearchGroups + 1] = group
		else
			AddSearchGroupsByFieldValue(group.g, field, value);
		end
	end
end
-- Recursively filter through all groups in the ClonedHierarchyGroups using the current RecursiveFilterCriteria
local function RunRecursiveFilterCriteria(groups)
	if not groups or #groups == 0 then return end
	local group
	for i=#groups,1,-1 do
		group = groups[i]
		-- depth-first
		RunRecursiveFilterCriteria(group.g)
		if not Eval_RecursiveFilterCriteria(group) then
			-- app.PrintDebug("RFC.--",app:SearchLink(group))
			tremove(groups, i)
		end
	end
end
-- Builds ClonedHierarchyGroups from the cached container using groups which match a particular key and value
local function BuildSearchResponseViaCacheContainer(field, value)
	-- app.PrintDebug("BSR:Cached",value)
	if value then
		-- (by the id alone: asking for the whole table of the field would give every id of it a list)
		BuildClonedHierarchy(app.GetRawField(field, value));
	else
		for id,sources in pairs(app.GetRawFieldContainer(field)) do
			-- each Thing's Sources need to be built
			BuildClonedHierarchy(sources);
		end
	end
end
-- Collects what AddSearchGroupsByField / AddSearchGroupsByFieldValue would, for a search which may pause: into a
-- list of its own and with its own copy of the value criteria, since another search can run while it is paused.
-- 'pause' is called every so often and may pause; when it returns true the search was cancelled: nothing is returned
local function CollectSearchGroupsPausable(groups, field, hasValue, value, valueCriteria, pause)
	local found, calls, cancelled = {}, 0, nil
	local criteriaCount = #valueCriteria
	local function Collect(groups)
		local group, match
		for i=1,#groups do
			if cancelled then return end
			group = groups[i]
			-- (groups can change while it is paused)
			if not group then return end
			calls = calls + 1
			if calls >= 64 then
				calls = 0
				if pause() then
					cancelled = true
					return
				end
			end
			if hasValue then
				match = true
				for c=1,criteriaCount do
					if not valueCriteria[c](group, field, value) then
						match = false
						break
					end
				end
			else
				match = group[field] ~= nil
			end
			if match then
				found[#found + 1] = group
			else
				local g = group.g
				if g then Collect(g) end
			end
		end
	end
	Collect(groups)
	if cancelled then return end
	return found
end
-- Collects a cloned hierarchy of groups which have the field and/or value within the given field
-- ('pause': see BuildTargettedSearchResponse)
function app:BuildSearchResponseRetailStyle(field, value, drop, criteria, pause)
	return app:BuildTargettedSearchResponse(app:GetDatabaseRoot(), field, value, drop, criteria, pause)
end
-- Collects a cloned hierarchy of groups within the given target 'groups' which have the field and/or value within the given field
-- 'pause': for a search inside of an Update which is spread over many frames (see app.PauseUpdateIfDue). Going
-- through all of the groups for the ones which match is then paused along with it. Returns nothing when the Update
-- was cancelled while it was paused
function app:BuildTargettedSearchResponse(groups, field, value, drop, criteria, pause)
	if not groups then return end
	MainRoot = app:GetDatabaseRoot()
	if not MainRoot then app.PrintDebug("BuildTargettedSearchResponse.FAIL - No MainRoot available") return end
	local UseCached = groups == MainRoot
	if groups.g then groups = groups.g end
	if #groups == 0 then app.PrintDebug("BuildTargettedSearchResponse.FAIL - No groups available") return end
	-- The part which goes through every group, where it can pause: before anything of this search is in the
	-- variables every search shares
	local collected
	if pause and not (not criteria and UseCached and app.HasCachedField(field)) then
		local valueCriteria = {}
		local svc = criteria and criteria.SearchValueCriteria or __SearchValueCriteria
		for i=1,#svc do valueCriteria[i] = svc[i] end
		local searchValue = value
		if searchValue == api.SearchNil then searchValue = nil end
		collected = CollectSearchGroupsPausable(groups, field, value ~= nil, searchValue, valueCriteria, pause)
		if not collected then return end
		-- (it may have been paused: another search has had its own MainRoot since)
		MainRoot = app:GetDatabaseRoot()
	elseif pause then
		-- (the Sources are known already. As one list, so that building their hierarchy can pause)
		collected = {}
		if value then
			local sources = app.GetRawField(field, value)
			if sources then
				for i=1,#sources do collected[#collected + 1] = sources[i] end
			end
		else
			for _,sources in pairs(app.GetRawFieldContainer(field)) do
				for i=1,#sources do collected[#collected + 1] = sources[i] end
			end
		end
	end
	-- make sure each set of search results goes into a new container
	-- otherwise two searches within the same window will replace the first set
	ClonedHierarchyGroups = {}
	wipe(ClonedHierarachyMapping);
	wipe(SearchGroups);
	wipe(DropFields)
	-- by default always drop 'sym' from results
	DropFields.sym = true
	if drop then
		for k,v in pairs(drop) do
			DropFields[k] = v
		end
	end

	SetRescursiveFilters();
	-- add custom Criteria from external param
	ResetCriterias(criteria)
	-- app.PrintDebug("BSR:",field,value)
	-- app.PrintTable(DropFields)
	-- app.PrintTable(criteria)
	-- app.PrintTable(SearchCriteria)
	-- app.PrintTable(SearchValueCriteria)
	-- can only do cache searches if there isn't custom criteria provided if we are actually searching MainRoot
	local useCache = not criteria and UseCached and app.HasCachedField(field)
	if collected then
		if pause then
			if not BuildClonedHierarchyPausable(collected, pause) then return end
		else
			BuildClonedHierarchy(collected);
		end
	elseif useCache then
		BuildSearchResponseViaCacheContainer(field, value);
	elseif value ~= nil then
		-- allow searching specifically for a nil field
		if value == api.SearchNil then
			value = nil;
		end
		-- app.PrintDebug("BSR:FieldValue",#groups,field,value)
		-- TODO: potentially do a first pass ignore of top-level groups to exclude entire categories
		AddSearchGroupsByFieldValue(groups, field, value);
		BuildClonedHierarchy(SearchGroups);
	else
		-- app.PrintDebug("BSR:Field",#groups,field)
		-- TODO: potentially do a first pass ignore of top-level groups to exclude entire categories
		AddSearchGroupsByField(groups, field);
		BuildClonedHierarchy(SearchGroups);
	end
	-- app.PrintDebug("BSR:PreFilter",#ClonedHierarchyGroups)
	-- Perform a final filtering pass if necessary
	if Eval_RecursiveFilterCriteria ~= app.ReturnTrue then
		RunRecursiveFilterCriteria(ClonedHierarchyGroups)
	end
	return ClonedHierarchyGroups;
end

-- Performs the internal logic of searching ATT for a given command/link and then navigating ATT's UI to show the results
app.SearchAndOpen = function(search)
	local results = SearchForLink(search)
	if not results or #results == 0 then
		results = SourceSearcher.LinkSources(search)
	end
	if not results or #results == 0 then
		app.print("No results found for",search or "<no search provided>")
		return
	end

	-- expand the hierarchy to each search result
	local DGU = app.DirectGroupRefresh
	local GetRelative = app.GetRelativeRawWithField
	local windows = {}
	local window, o
	for i = 1,#results do
		o = results[i]
		-- find the containing window
		window = GetRelative(o, "window")
		if window and not windows[window] then
			windows[window] = true

			-- open the containing Window
			window:SetVisible(true)

			-- collapse all the groups
			app.ExpandGroupsRecursively(window.data, false, true)
		end
		-- force the search results to be visible
		o.forceShow = true
		-- DGU them to chain visibility
		DGU(o)
		o = o.parent
		while o do
			o.expanded = true
			o = o.parent
		end
	end

	-- report results
	local firstResult = results[1]
	app.print("Found",#results,"results for",app:SearchLink(firstResult))

	-- mark the window(s) to scroll to the first result
	for window,_ in pairs(windows) do
		window:ScrollTo(firstResult.key, firstResult[firstResult.key])
	end
end

-- Allows a user to use /att search|? [link]
-- to enable Debug Printing of Event messages
app.ChatCommands.Add({"search","?"}, function(args)
	local search = args[1]
	if not search then
		local guid = UnitGUID("target");
		if guid and not app.WOWAPI.issecretvalue(guid) then
			local npcID = select(6, ("-"):split(guid))
			if npcID then
				search = "n:" .. npcID
			end
		end
	end

	app.SearchAndOpen(search)

	return true
end, {
	Category = "Usability",
	"Usage : /att [search|?] [link]",
	"Allows performing a search against ATT data and navigating to the found result(s)",
})

do
	local FilterBind = app.Modules.Filter.Filters.Bind
	-- 'inherited': whether the group above it expands everything below it (see Expand States in Window Definitions)
	local function SearchForMissingItemsRecursively(group, listing, inherited)
		-- app.PrintDebug("SearchForMissingItemsRecursively",app:SearchLink(group))
		if group.visible then
			if group.itemID and not FilterBind(group) then
				listing[#listing + 1] = group
			end
			local g = group.g
			local state = g and app.GetExpandedState(group, inherited)
			if state then
				inherited = state == app.EXPAND_ALL
				-- Go through the sub groups and determine if any of them have a response.
				for i=1,#g do
					SearchForMissingItemsRecursively(g[i], listing, inherited)
				end
			end
		end
	end
api.SearchForMissingItemsRecursively = SearchForMissingItemsRecursively
end
