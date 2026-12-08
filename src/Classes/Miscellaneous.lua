-- Miscellaneous Classes
-- Defines various Class types which provide ATT Window Row functionality without necessarily representing a collectible
local _, app = ...;

-- Global locals
local pairs, ipairs, rawget = pairs, ipairs, rawget;

-- App locals
local AssignChildren, GetRelativeValue = app.AssignChildren, app.GetRelativeValue
local NestObjects, CreateObject, NestObject, SearchForObject

local DynamicDataCache = app.CreateDataCache("dynamic");
DynamicDataCache.skipMapCaching = true;
local Runner = app.CreateRunner("dynamic");
Runner.SetPerFrameDefault(1)

-- Miscellaneous API Implementation
-- Access via AllTheThings.Modules.Miscellaneous
local api = {};
app.Modules.Miscellaneous = api;
app.AddEventHandler("OnLoad", function()
	NestObject = app.NestObject
	NestObjects = app.NestObjects
	CreateObject = app.__CreateObject
	SearchForObject = app.SearchForObject;
end)

local RecursiveParentMapping = {};
-- Recurses upwards in the group hierarchy until finding the group with the specified value in the specified field. The
-- set of groups crossed while searching will all have their mapping value set to the found group.
-- While recursing, the mapping will be checked first if the current group has already been mapped, and return that mapping instead
local function RecursiveParentMapper(group, field, value)
	if not group then return; end
	-- is this group already mapped?
	local mapped = RecursiveParentMapping[group];
	if mapped then return mapped; end
	-- is this group the one for the mapping, or recurse to the parent
	mapped = (group[field] == value and group) or RecursiveParentMapper(group.parent, field, value);
	if mapped then
		RecursiveParentMapping[group] = mapped;
		return mapped;
	end
	-- this happens when we find unsorted cached content
end


-- Common function set as the OnClick for a group which will build itself a 'nested' version of the
-- content which matches the specified .dynamic 'field' and .dynamic_value of the group
-- ('skipUpdate': for a group which is being Updated right now, e.g. the data of a window)
-- AssignChildren(self) for a group which is being filled inside of an Update that is spread over many frames:
-- pauses between the groups two levels down (a long list is mostly inside of a few groups at the top).
-- Returns true when the Update was cancelled while it was paused
local function AssignChildrenPausing(self, pause)
	local g = self.g
	if not g then return end
	local group, gg, sub
	for i=1,#g do
		group = g[i]
		-- (groups can change while it is paused)
		if not group then return end
		group.parent = self
		gg = group.g
		if gg then
			for j=1,#gg do
				sub = gg[j]
				if not sub then break end
				sub.parent = group
				AssignChildren(sub)
				if pause() then return true end
			end
		end
	end
end
local DynamicCategory_Nested = function(self, skipUpdate)
	-- app.PrintDebug("DC:N",self.dynamic,self.dynamic_value,self.dynamic_withsubgroups,self.dynamic_searchcriteria)
	-- pull out all Things which should go into this category based on field & value
	-- (filling the data of a window during its Update, which may be spread over many frames: then the search
	-- pauses along with it, and gives nothing when the Update is cancelled meanwhile. The next one asks again)
	local pause = skipUpdate and app.PauseUpdateIfDue or nil;
	local groups = app:BuildSearchResponseRetailStyle(self.dynamic, self.dynamic_value, {g=not self.dynamic_withsubgroups}, self.dynamic_searchcriteria, pause);
	if pause and not groups then return; end
	-- (each of these takes a while for a long list: not in the same frame as each other, or as the search)
	if pause and pause() then return; end
	NestObjects(self, groups);
	if pause and pause() then
		-- (cancelled: what is listed so far is dropped, the next Update asks again)
		self.g = {};
		return;
	end
	-- reset indents and such
	if pause then
		if AssignChildrenPausing(self, pause) then
			self.g = {};
			return;
		end
	else
		AssignChildren(self);
	end
	-- delay-sort the top level groups
	self.SortType = "Global";
	-- sort children of top level groups
	local g = self.g
	if g then
		for i = 1, #g do
			local child = g[i]
			if child.g then
				child.SortType = "expansion"
			end
		end
	end
	-- don't fill into dynamic groups if they are popped out
	self.skipFull = true
	-- make sure these things are cached so they can be updated when collected, but run the caching after other dynamic groups are filled
	Runner.Run(DynamicDataCache.CacheFields, self);
	-- run a direct update on itself after being populated
	if not skipUpdate then app.DirectGroupUpdate(self); end
end

local function CreateTopHeaderCache()
	local topheaders
	topheaders = setmetatable({}, { __index = function(t,group)
		local text = group and group.text
		if not text then
			-- this happens when we find unsorted cached content
			return
		end

		local top = topheaders[text]
		if not top then
			top = app.CreateVisualHeaderWithGroups(group)
			topheaders[text] = top
			topheaders[group] = top
		end

		return top
	end})
	return topheaders
end
-- Common function set as the OnClick for a group which will build itself a 'simple' version of the
-- content which matches the specified .dynamic 'field' of the group
-- NOTE: Content must be cached using the dynamic 'field'
local DynamicCategory_Simple = function(self, skipUpdate)
	local dynamicCache = app.GetRawFieldContainer(self.dynamic);
	if dynamicCache then
		local rootATT = app:GetDatabaseRoot();
		local top, thing;
		local topHeaders, dynamicValue, clearSubgroups, searchcriteria = CreateTopHeaderCache(), self.dynamic_value, not self.dynamic_withsubgroups, self.dynamic_searchcriteria
		-- not going to bother making this complex
		if searchcriteria and searchcriteria.SearchCriteria then
			searchcriteria = searchcriteria.SearchCriteria[1]
		else
			searchcriteria = nil
		end
		-- The lists of sources to go through (their own table: this can take more than one frame, see below)
		local sourceLists = {};
		if dynamicValue then
			local dynamicValueCache = dynamicCache[dynamicValue];
			if dynamicValueCache then
				-- app.PrintDebug("DC:S",self.dynamic,self.dynamic_value,self.dynamic_withsubgroups)
				sourceLists[1] = dynamicValueCache;
				-- dynamic groups for Things within a specific Value of a Type are expected to be collected under a Header of the Type itself
			else
				-- instead of trying to do Simple if the cache doesn't exist, just put a Nested Dynamic group
				return DynamicCategory_Nested(self, skipUpdate);
			end
		else
			for id,sources in pairs(dynamicCache) do
				sourceLists[#sourceLists + 1] = sources;
			end
		end
		-- Filling the data of a window during its Update, which may be one that is spread over many frames: then
		-- this pauses along with it. Nothing is put into the group before the end, so one which is cancelled
		-- while it is paused leaves the group as it was
		local PauseIfDue = skipUpdate and app.PauseUpdateIfDue or nil;
		local thingKeys = app.ThingKeys;
		local sources, source;
		local sincePause = 0;
		for i=1,#sourceLists do
			sources = sourceLists[i];
			-- (by index: the cache may be given more sources while this is paused)
			for j=1,#sources do
				source = sources[j];
				-- only pull in actual 'Things' to the simple dynamic group
				if thingKeys[source.key] and (not searchcriteria or searchcriteria(source)) then
					-- find the top-level parent of the Thing
					top = topHeaders[RecursiveParentMapper(source, "parent", rootATT)]
					if top then
						-- put a copy of the Thing into the matching top category (no uniques since only 1 per cached Thing)
						-- remove it from being considered a cost within the dynamic category
						thing = CreateObject(source, clearSubgroups);
						thing.collectibleAsCost = false;
						NestObject(top, thing);
					end
				end
				if PauseIfDue then
					sincePause = sincePause + 1;
					if sincePause >= 16 then
						sincePause = 0;
						if PauseIfDue() then return; end
					end
				end
			end
		end
		-- (what follows takes a while for a long list: not in the same frame as the last of the above)
		if PauseIfDue and PauseIfDue() then return; end
		-- sort all of the Things by name in each top header and put it under the dynamic group
		-- (each header once: it is in there by its name and by each of the groups with that name, and nesting it
		-- again merges all of its content into itself)
		local nested = {};
		for _,header in pairs(topHeaders) do
			if not nested[header] then
				nested[header] = true;
				-- delay-sort the groups in each categorized header
				header.SortType = "Global";
				NestObject(self, header);
			end
		end
		-- reset indents and such
		if PauseIfDue then
			if AssignChildrenPausing(self, PauseIfDue) then
				-- (cancelled: what is listed so far is dropped, the next Update asks again)
				self.g = {};
				return;
			end
		else
			AssignChildren(self);
		end
		-- delay-sort the top level groups
		self.SortType = "Global";
		-- don't fill into dynamic groups if they are popped out
		self.skipFull = true
		-- make sure these things are cached so they can be updated when collected, but run the caching after other dynamic groups are filled
		Runner.Run(DynamicDataCache.CacheFields, self);
		-- run a direct update on itself after being populated
		if not skipUpdate then app.DirectGroupUpdate(self); end
	else
		-- instead of trying to do Simple if the cache doesn't exist, just put a Nested Dynamic group
		return DynamicCategory_Nested(self, skipUpdate);
	end
end

local Filler
-- The 'Dynamic:Style' setting: 1 = Simple, 2 = Nested. (A 3, 'Window', saved before that choice was removed counts
-- as Simple: how a window lists its content is chosen for each window, see Settings > Features > Windows)
app.GetDynamicStyle = function()
	return app.Settings:Get("Dynamic:Style") == 2 and 2 or 1;
end
local function RecalculateFiller()
	local dynamicSetting = app.GetDynamicStyle();
	Filler = (dynamicSetting == 2 and DynamicCategory_Nested) or DynamicCategory_Simple;
	-- app.PrintDebug("RecalculateFiller",dynamicSetting)
	return Filler
end

-- Adds a Dynamic Category Filler function to the Function Runner which will fill the provided group using the existing dynamic/dynamic_value fields
-- ('filler': the style to fill it in, where it isn't the one of the setting)
local function FillDynamicCategory(group, field, value, filler)
	group.OnClick = false
	-- mark the top group as dynamic for the field which it used (so popouts under the dynamic header are considered unique from other dynamic popouts)
	group.dynamic = group.dynamicID or field;
	group.dynamic_value = group.dynamic_value or value;
	-- app.PrintDebug("FDC:",group.dynamic,group.dynamic_value)
	Runner.Run(filler or Filler, group);
	return group
end

-- Nests Dynamic categories created based on the field used to cache groups.
-- Can indicate to keep sub-group Things if desired.
local function NestDynamicValueCategories(group, filler)
	group.OnClick = false
	local cat, search
	local field = group.dynamicValueID
	local dynamicvalue_field = group.dynamic_valueField
	local cache = app.SearchForFieldContainer(field);
	-- app.PrintDebug("FDVC:",field,dynamicvalue_field)
	for id,_ in pairs(cache) do
		search = SearchForObject(field, id, "key", true)
		-- find the search header group which is not _nosearch if possible
		cat = nil
		for i=1,#search do
			if not GetRelativeValue(search[i], "_nosearch") then
				cat = search[i]
				break
			end
		end
		if cat then
			-- create a cloned version of the cached object, or create a new object from the Creator
			cat = CreateObject(cat or { [field] = id }, true);
			cat.dynamic_withsubgroups = group.dynamic_withsubgroups;
			-- don't copy maps into dynamic headers, since when the dynamic content is cached it can be weird
			cat.maps = nil;
			cat.sourceParent = nil;
			cat.symlink = nil;
			-- if the Dynamic Value category itself is not collectible, then make sure it isn't filtered
			if not cat.collectible then
				cat = app.CreateVisualHeaderWithGroups(cat)
			end
			cat.parent = group
			NestObject(group, FillDynamicCategory(cat, dynamicvalue_field or field, id, filler));
		-- else app.PrintDebug("Skipped _nosearch Field Root",app:RawSearchLink(field,id))
		end
	end
	-- Make sure the Dynamic Category group is sorted when opened since order isn't guaranteed by the table
	group.SortType = "Global";
	return group
end

-- Fills the group (which has no content yet) the way the dynamic header 'template' would be when it is clicked,
-- in the Simple (style 1) or Nested (style 2) style. For the data of a window which is to show what that header used to
app.FillGroupLikeDynamicHeader = function(group, template, style)
	local filler = style == 2 and DynamicCategory_Nested or DynamicCategory_Simple
	local valueField = rawget(template, "dynamicValueID")
	if valueField then
		-- one group for each value, which fill themselves afterwards
		local onClick = rawget(group, "OnClick")
		group.dynamicValueID = valueField
		group.dynamic_valueField = rawget(template, "dynamic_valueField")
		group.dynamic_withsubgroups = rawget(template, "dynamic_withsubgroups")
		NestDynamicValueCategories(group, filler)
		group.OnClick = onClick
		AssignChildren(group)
		-- Those fill themselves one after the other from here on. Whoever shows this group or copies of it
		-- (its window, the Dynamic Categories of that window) has only seen them empty: tell them once they are done
		Runner.Run(function()
			local window = rawget(group, "window")
			if not window then return end
			window.HasPendingUpdate = true
			if window:IsShown() then window:Update(true) end
			if app.RefreshDynamicCategories then app.RefreshDynamicCategories(window.Suffix) end
		end)
	else
		group.dynamic = rawget(template, "dynamicID")
		group.dynamic_value = rawget(template, "dynamic_value")
		group.dynamic_withsubgroups = rawget(template, "dynamic_withsubgroups")
		group.dynamic_searchcriteria = rawget(template, "dynamic_searchcriteria")
		filler(group, true)
	end
end

local function dynamic_title(t)
	if t.__filled then return end
	return app.L.CLICK_TO_CREATE_FORMAT:format((t.name or UNKNOWN).." "..app.L.DYNAMIC_CATEGORY_LABEL)
end
local function dynamic_back()
	return 0.3
end
local function dynamic_onclick(row, button)
	if not RecalculateFiller() then return true end
	-- fill the dynamic category group
	FillDynamicCategory(row.ref)
	row.ref.expanded = true
	-- don't handle further onclick logic (i.e. expanding)
	row.ref.__filled = true
	return true
end
local function dynamicvalues_onclick(row, button)
	if not RecalculateFiller() then return true end
	-- fill the dynamic category group
	NestDynamicValueCategories(row.ref)
	row.ref.expanded = true
	-- allow further onclick logic (i.e. expanding)
	row.ref.__filled = true
	return true
end

-- Allows creating an ATT object which can be toggled true/false, and when clicked captures the toggleID state into the parent and passes it into an optional handler
-- ex. CreateToggle(toggleID, t)
-- Expected t-data:
-- OnClickHandler = function(toggleState)
app.CreateToggle = app.CreateClass("Toggle", "toggleID", {
	["trackable"] = app.ReturnTrue,
	["OnClick"] = function(t)
		local onclick = t._OnClick
		if not onclick then
			onclick = function(row, button)
				local saved = not t.saved
				t.saved = saved
				local parent = t.parent
				if parent then
					parent[t.toggleID] = saved
				end
				local handler = t.OnClickHandler
				return handler and handler(row, button, t.toggleID, saved) or nil
			end
			t._OnClick = onclick
		end
		return onclick
	end,
});

-- Allows creating an ATT object which can be expanded to trigger an async population of the dynamic data it should contain, based on provided data in 't'
-- Expected t-data:
-- dynamic = The field which should be used for finding the data in this group
-- dynamic_value = Whether a specific value of the 'dynamic' field should be additionally used to select the data
-- dynamic_withsubgroups = Whether each found group should include sub-group content when copied into the dynamic category
app.CreateDynamicHeader = app.CreateClass("Dynamic", "dynamicID", {
	["OnClick"] = function(t)
		return dynamic_onclick
	end,
	-- Until clicked, show a description that click/expand will cause populating
	["title"] = dynamic_title,
	["visible"] = app.ReturnTrue,
	-- Tint the row backgrounds for separation from other data
	["back"] = dynamic_back,
	-- Always ignore dynamic categories for progress propagation
	["sourceIgnored"] = app.ReturnTrue,
});

-- Allows creating an ATT object which can be expanded to trigger an async population of the dynamic data it should contain, based on provided data in 't'
-- Expected t-data:
-- dynamic = The field which should be used for finding the data values for this group
-- dynamic_withsubgroups = Whether each found group should include sub-group content when copied into the dynamic category
app.CreateDynamicHeaderByValue = app.CreateClass("DynamicValues", "dynamicValueID", {
	["OnClick"] = function(t)
		return dynamicvalues_onclick
	end,
	-- Until clicked, show a description that click/expand will cause populating
	["title"] = dynamic_title,
	["visible"] = app.ReturnTrue,
	-- Tint the row backgrounds for separation from other data
	["back"] = dynamic_back,
	-- Always ignore dynamic categories for progress propagation
	["sourceIgnored"] = app.ReturnTrue,
});

local BaseClass__class = app.BaseClass.__class
local VisualHeaderFields = {
	-- back = function(t)
	-- 	return 0.3	-- visibility of which rows are cloned
	-- end,
	__type = function() return "VisualHeader" end,
	hash = BaseClass__class.hash,
	text = BaseClass__class.text,
	total = BaseClass__class.total,
	progress = BaseClass__class.progress,
	isContainer = BaseClass__class.isContainer,
	costTotal = BaseClass__class.costTotal,
	upgradeTotal = BaseClass__class.upgradeTotal,
}
local CreateVisualHeader, CreateVisualHeader__class = app.CreateClass("VisualHeader", "noKey-VisualHeader", VisualHeaderFields);
app.CreateVisualHeader = CreateVisualHeader
local Wrap = app.WrapObject;
app.CreateVisualHeaderWithGroups = function(base, groups)
	return Wrap(CreateVisualHeader(nil, {g=groups}), base)
end

-- modify some things of this class... the returned Class is actually the metatable for a Class object, so __class contains the actual field functions
CreateVisualHeader__class = CreateVisualHeader__class.__class
-- We don't want the BaseClass fields to be part of the VisualHeader __class (due to them being copied from DefaultFields)
-- since that prevents those fields from falling through to the BaseObject as expected
for k, v in pairs(BaseClass__class) do
	if not VisualHeaderFields[k] then
		CreateVisualHeader__class[k] = nil
	end
end
-- manually remove the 'key' field since it isn't in BaseClass
CreateVisualHeader__class.key = nil
local Empty = app.EmptyFunction
-- Fields which should not pass-through a value in a visual header
for _,field in ipairs({
	"collectible",
	"sourceParent",
	"customCollect",
	"minReputation",
	"maxReputation",
	"OnUpdate",
	"OnTooltip",
	"_SettingsRefresh",
	"_up",
	"up",
	"races",
	"r",
	"c",
	"nmc",
	"nmr",
	"expanded",
	"indent",
	"g",
	"visible",
	"rawlink",
	"sourceIgnored",
	"iconPath",
	"tooltipInfo",
	"working",
	"TLUG",
	"e",
	"u",
	"phase",
	"pb",
	"pvp",
	"sr",
	"races",
	"isDaily",
	"isWeekly",
	"isMonthly",
	"isYearly",
	"repeatable",
	"requireSkill",
	"SortPriority",
	"sym",
}) do
	CreateVisualHeader__class[field] = Empty
end

local CreateNonCollectible, CreateNonCollectible__class = app.CreateClass("NonCollectible", "noKey-nonCollectible", {
	-- back = function(t)
	-- 	return 0.3;	-- visibility of which rows are cloned
	-- end,
	collectible = Empty,
});
-- manually remove the 'key' field since it isn't in BaseClass
CreateNonCollectible__class.__class.key = nil
app.CreateNonCollectibleWithGroups = function(base, groups)
	if groups and #groups > 0 then
		return Wrap(CreateNonCollectible(nil, {g=groups}), base)
	else
		return Wrap(CreateNonCollectible(), base)
	end
end
