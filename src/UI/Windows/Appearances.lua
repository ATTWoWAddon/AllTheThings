-- Appearances Window
-- Every appearance by where it is worn: one group for each slot in the order of the wardrobe, and within the armor
-- slots one for each armor type. Weapons, shields and off-hands are together, by their type.
-- The database gives each appearance its type ('f') and, for armor, its slot ('loc') in every version of the game.
-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local pairs, rawget, tinsert, debugprofilestop
	= pairs, rawget, tinsert, debugprofilestop;

-- There are a lot of them (close to 200,000 in Retail), so the list is built a few milliseconds at a time
local Runner = app.CreateRunner("appearances");
Runner.SetPerFrameDefault(1);
local BUILD_MS_PER_FRAME = 8;

-- Filter IDs (see the FilterDB)
local WEAPONS, OTHER = "weapons", 50;
-- The groups, in the order of the wardrobe
local SlotOrder = {
	40,	-- Head
	41,	-- Shoulder
	3,	-- Back
	42,	-- Chest
	10,	-- Shirt
	9,	-- Tabard
	43,	-- Wrist
	44,	-- Hands
	45,	-- Waist
	46,	-- Legs
	47,	-- Feet
	WEAPONS,
	OTHER,
};
-- The slots of armor ('loc'): what is in them is listed by its armor type
local ArmorSlots = { [40] = true, [41] = true, [42] = true, [43] = true, [44] = true, [45] = true, [46] = true, [47] = true };
-- The types which are a slot by themselves
local TypeSlots = { [3] = true, [9] = true, [10] = true };
-- Cloth, Leather, Mail and Plate come first, then anything else (Cosmetic)
local function SortTypes(a, b)
	local aArmor, bArmor = a >= 4 and a <= 7, b >= 4 and b <= 7;
	if aArmor ~= bArmor then return aArmor; end
	return a < b;
end

-- The appearances of a group are listed in the order they were added to the game (their ID).
-- Not by name: a name has to be asked of the game for every single item, and sorting a group would ask for all of
-- them at once (GetItemInfo for thousands of items, each answered by the server later with a refresh of its own).
local function BySourceID(a, b)
	return (a.sourceID or 0) < (b.sourceID or 0);
end

-- Returns the group and the type within it which the appearance is listed under (no type: in the group itself)
local function Classify(o)
	local f, loc = o.f, o.loc;
	if loc and ArmorSlots[loc] then return loc, f or OTHER; end
	if f then
		if TypeSlots[f] then return f; end
		-- every kind of weapon, Shields and Held In Off-hand
		if (f >= 20 and f <= 37) or f == 8 or f == 1 then return WEAPONS, f; end
	end
	return OTHER;
end

-- A copy of the most accessible of the sources of an appearance, for the list. Nothing for one without an item, or
-- for one which is only in Unsorted, Never Implemented or another hidden list (the cache holds those as well)
local function CloneMostAccessibleSource(cached)
	local sources = {};
	for i=1,#cached do
		if app.IsInDatabase(cached[i]) then sources[#sources + 1] = cached[i]; end
	end
	if #sources < 1 then return; end
	local things;
	if #sources > 1 then
		-- The Things themselves, where there are any among what is cached for the ID
		-- (a copy either way: the lists of the cache aren't ours to sort)
		things = {};
		for i=1,#sources do
			if sources[i].key == "sourceID" then things[#things + 1] = sources[i]; end
		end
		if #things < 1 then
			for i=1,#sources do things[i] = sources[i]; end
		end
		if #things > 1 then
			-- (one with a known item before one without, see below)
			local withItem = {};
			for i=1,#things do
				if rawget(things[i], "itemID") ~= nil then withItem[#withItem + 1] = things[i]; end
			end
			if #withItem > 0 then things = withItem; end
		end
		if #things > 1 then app.Sort(things, app.SortDefaults.Accessibility); end
	end
	local __o = things and things[1] or sources[1];
	-- An appearance whose item isn't known (the ones of Never Implemented with an itemID of 0) isn't listed: such a
	-- Thing works out its item from the appearance the first time anything asks for its itemID, which takes the
	-- game a long time for every one of them (a copy would do that again, the costs ask for it right away)
	if rawget(__o, "itemID") == nil then return; end
	local o = app.CloneClassInstance(__o);
	o.sourceParent = __o.parent;
	o.__o = __o;	-- the original source object, for popouts
	return o;
end

local function CreateSlotGroup(slot)
	if slot == WEAPONS then
		return app.CreateRawText(AUCTION_CATEGORY_WEAPONS or WEAPON or "Weapons", {
			icon = L.FILTER_ID_ICONS[26],
			SortType = "name",
			g = {},
		});
	end
	return app.CreateFilter(slot, { SortType = BySourceID, g = {} });
end

-- One step of building the list: as many appearances as there is time for in a frame
local Finish;
local function BuildStep(self, build)
	-- (the window was asked to list them again in the meantime)
	if self.AppearanceBuild ~= build then return; end
	local ids, container, slots, types = build.ids, build.container, build.slots, build.types;
	local index, count = build.index, #ids;
	local start = debugprofilestop();
	local sources, o, slot, f, group, slotTypes;
	while index <= count do
		sources = container[ids[index]];
		index = index + 1;
		if sources and #sources > 0 then
			o = CloneMostAccessibleSource(sources);
		end
		if o then
			slot, f = Classify(o);
			group = slots[slot];
			if not group then
				group = CreateSlotGroup(slot);
				slots[slot] = group;
			end
			if f then
				slotTypes = types[slot];
				if not slotTypes then
					slotTypes = {};
					types[slot] = slotTypes;
				end
				group = slotTypes[f];
				if not group then
					group = app.CreateFilter(f, { SortType = BySourceID, g = {} });
					slotTypes[f] = group;
				end
			end
			group.g[#group.g + 1] = o;
			-- (here, so that the last step doesn't have to go through all of them for it)
			o.parent = group;
			o = nil;
		end
		if debugprofilestop() - start > BUILD_MS_PER_FRAME then break; end
	end
	build.index = index;
	if index <= count then
		Runner.Run(BuildStep, self, build);
	else
		Runner.Run(Finish, self, build);
	end
end
local function RefreshCategories(self, build)
	if self.AppearanceBuild ~= build then return; end
	if app.RefreshDynamicCategories then app.RefreshDynamicCategories(self.Suffix); end
end
-- Puts the groups into the list, and has whoever shows it (the window, its Dynamic Categories) see them
Finish = function(self, build)
	if self.AppearanceBuild ~= build then return; end
	local data = self.data;
	local g = {};
	local slot, group, slotTypes, order;
	for i=1,#SlotOrder do
		slot = SlotOrder[i];
		group = build.slots[slot];
		if group then
			slotTypes = build.types[slot];
			if slotTypes then
				order = {};
				for f in pairs(slotTypes) do order[#order + 1] = f; end
				if slot == WEAPONS then
					-- (the types by name: those are known without asking)
					group.SortType = "name";
				else
					table.sort(order, SortTypes);
					group.SortType = nil;
				end
				for j=1,#order do
					group.g[#group.g + 1] = slotTypes[order[j]];
					slotTypes[order[j]].parent = group;
				end
			end
			g[#g + 1] = group;
			group.parent = data;
		end
	end
	if #g < 1 then
		g[1] = app.CreateRawText(rawget(L, "APPEARANCES_NO_RESULTS") or "No appearances found.", {
			OnUpdate = app.AlwaysShowUpdate,
			IgnorePopouts = true,
		});
		g[1].parent = data;
	end
	data.g = g;
	-- The first Update of all of them, over many frames ('PausableUpdate'), and then the Dynamic Categories of the
	-- window take what it has
	self.HasPendingUpdate = true;
	if self:IsShown() then self:Update(true); else self:UpdateInBackground(); end
	app.RunAfterPausedUpdates(self, RefreshCategories, self, build);
end

app:CreateWindow("Appearances", {
	SettingsName = L.APPEARANCES,
	SettingsGroup = "Collections",
	AllowCompleteSound = true,
	IsDynamicCategory = true,
	-- The full Update of the list is spread over many frames
	PausableUpdate = true,
	-- (a long list to build: it waits to be asked for in every version of the game)
	DynamicCategoryLazy = true,
	Commands = { "attappearances" },
	OnInit = function(self, handlers)
		self:SetData(app.CreateRawText(L.APPEARANCES, {
			icon = 135276,
			description = rawget(L, "APPEARANCES_TOOLTIP") or "Every appearance, by the slot it is worn in and its armor or weapon type.",
			visible = true,
			back = 1,
			g = {},
			OnUpdate = function(data)
				if #data.g > 0 then return; end
				local container = app.GetRawFieldContainer("sourceID") or app.EmptyTable;
				local ids = {};
				for id in pairs(container) do ids[#ids + 1] = id; end
				local build = { ids = ids, container = container, index = 1, slots = {}, types = {} };
				self.AppearanceBuild = build;
				-- (shown until the list is there, and keeps this from starting over)
				tinsert(data.g, app.CreateRawText(SEARCH_LOADING_TEXT or "Loading...", {
					OnUpdate = app.AlwaysShowUpdate,
					IgnorePopouts = true,
				}));
				app.AssignChildren(data);
				Runner.Run(BuildStep, self, build);
			end,
		}));
	end,
});
