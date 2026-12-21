-- Instances
-- Every dungeon and raid in one list, whatever expansion it came with, the least complete first: for finding the
-- instance which has the most (or the least) left to do.
-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local rawget, pairs, ipairs, sort = rawget, pairs, ipairs, table.sort;
local IsShiftKeyDown, IsControlKeyDown, IsAltKeyDown = IsShiftKeyDown, IsControlKeyDown, IsAltKeyDown;

-- App locals
local CloneClassInstance, PauseUpdateIfDue = app.CloneClassInstance, app.PauseUpdateIfDue;
local next, type, tostring, wipe = next, type, tostring, wipe;
local InstanceOnClick;

-- (rawget: not reported as missing until the strings are in the compiled database)
local NAME = rawget(L, "ALL_INSTANCES") or "All Instances";
local DESCRIPTION = rawget(L, "ALL_INSTANCES_TOOLTIP")
	or "Every dungeon and raid in one list, not split by expansion. The least complete instance is listed first, and the completed ones last.";

local HIDE_HELP = rawget(L, "ALL_INSTANCES_HIDE_HELP") or "Ctrl + Alt + Right Click an instance to hide its expansion";
local SHOW_HELP = rawget(L, "ALL_INSTANCES_SHOW_HELP") or "Ctrl + Alt + Right Click here to show every expansion again";
local HIDDEN_LABEL = rawget(L, "ALL_INSTANCES_HIDDEN") or "Hidden expansions:";

-- Whether the group is a part of the database itself (and not of the Unsorted lists, or a copy in another window)
local function IsInDatabase(group, root)
	local depth = 0;
	while group do
		if group == root then return true; end
		group = rawget(group, "parent");
		-- (nothing is that deep: a loop)
		depth = depth + 1;
		if depth > 64 then return; end
	end
end
-- The expansion the instance is listed under in the database, if any
local function ExpansionOf(group)
	local depth, expansionID = 0, nil;
	while group do
		expansionID = rawget(group, "expansionID");
		if expansionID then return expansionID; end
		group = rawget(group, "parent");
		depth = depth + 1;
		if depth > 64 then return; end
	end
end
-- How complete the instance is: 0 to 1, and 2 for one with nothing to collect in it (those come last)
local function Completion(o)
	local total = o.total;
	if not total or total <= 0 then return 2; end
	return (o.progress or 0) / total;
end
local function SortByCompletion(a, b)
	local ac, bc = Completion(a), Completion(b);
	if ac ~= bc then return ac < bc; end
	return app.SortDefaults.name(a, b);
end
-- The other way around: the most complete first. (The ones with nothing to collect still come last)
local function SortByCompletionDescending(a, b)
	local ac, bc = Completion(a), Completion(b);
	if ac ~= bc then
		if ac == 2 then return false; end
		if bc == 2 then return true; end
		return ac > bc;
	end
	return app.SortDefaults.name(a, b);
end

-- Private Variables
local Descending;
-- The expansions whose instances are left out of the list (expansionID => true).
-- Ctrl + Alt + Right Click on an instance hides its expansion, and on the top row shows them all again
local Hidden = {};

-- The instances which are listed: all of them but those of the hidden expansions
local function ListedInstances(all)
	if not next(Hidden) then return all; end
	local g = {};
	for i=1,#all do
		local instance = all[i];
		local expansionID = rawget(instance, "hiddenByExpansion");
		if not (expansionID and Hidden[expansionID]) then g[#g + 1] = instance; end
	end
	return g;
end

-- Implementation
-- Ctrl + Alt + Right Click on an instance hides the instances of its expansion
function InstanceOnClick(row, button)
	if button == "RightButton" and IsControlKeyDown() and IsAltKeyDown() and not IsShiftKeyDown() then
		local expansionID = rawget(row.ref, "hiddenByExpansion");
		local window = expansionID and app:GetWindow("Instances");
		if window then
			window:SetExpansionHidden(expansionID, true);
			return true;
		end
	end
end
app:CreateWindow("Instances", {
	SettingsName = NAME,
	SettingsGroup = "Progress",
	AllowCompleteSound = true,
	IsDynamicCategory = true,
	-- (a copy of every instance: it waits to be asked for in every version of the game)
	DynamicCategoryLazy = true,
	Commands = { "attinstances" },
	Defaults = {
		Descending = false,
		HiddenExpansions = {},
	},
	-- Which end of the list comes first: the least complete instance, or ('descending') the most complete one.
	-- Ctrl + Right Click on the top row of the window, or on its Dynamic Category, switches between the two
	GetDescending = function(self)
		return Descending;
	end,
	SetDescending = function(self, descending)
		descending = descending and true or false;
		if Descending ~= descending then
			Descending = descending;
			self.data.SortType = descending and SortByCompletionDescending or SortByCompletion;
			-- (the rows are sorted as they are listed anew: here, and in the list its Dynamic Category is in)
			if self:IsShown() then self:Update(); end
			local prime = app.Windows and app.Windows.Prime;
			if prime and prime:IsShown() then prime:Update(); end
		end
	end,
	ToggleSortOrder = function(self)
		self:SetDescending(not Descending);
		if self.Settings and self.OnSave then self:OnSave(self.Settings); end
	end,
	-- Hides (or shows again) the instances of an expansion
	SetExpansionHidden = function(self, expansionID, hidden)
		if not expansionID then return; end
		hidden = hidden and true or nil;
		if Hidden[expansionID] == hidden then return; end
		Hidden[expansionID] = hidden;
		self:RefreshHidden();
	end,
	ShowAllExpansions = function(self)
		if not next(Hidden) then return; end
		wipe(Hidden);
		self:RefreshHidden();
	end,
	RefreshHidden = function(self)
		local data = self.data;
		local all = data and rawget(data, "all");
		if all then
			data.g = ListedInstances(all);
			self:AssignChildren();
		end
		if self.Settings and self.OnSave then self:OnSave(self.Settings); end
		if self:IsShown() then self:Update(true); end
		local prime = app.Windows and app.Windows.Prime;
		if prime and prime:IsShown() then prime:Update(true); end
	end,
	OnLoad = function(self, settings)
		self:SetDescending(settings.Descending);
		wipe(Hidden);
		local hidden = settings.HiddenExpansions;
		if type(hidden) == "table" then
			for _,expansionID in ipairs(hidden) do Hidden[expansionID] = true; end
		end
	end,
	OnSave = function(self, settings)
		settings.Descending = Descending;
		local hidden = {};
		for expansionID in pairs(Hidden) do hidden[#hidden + 1] = expansionID; end
		sort(hidden);
		settings.HiddenExpansions = hidden;
	end,
	OnInit = function(self, handlers)
		self:SetData(app.CreateRawText(NAME, {
			icon = app.asset("Category_D&R"),
			description = DESCRIPTION,
			visible = true,
			expanded = true,
			back = 1,
			g = {},
			-- (sorted anew whenever its rows are: the order follows what has been collected since)
			SortType = SortByCompletion,
			PersistSortType = true,
			OnClick = function(row, button)
				if button == "RightButton" and IsControlKeyDown() and not IsShiftKeyDown() then
					if IsAltKeyDown() then
						self:ShowAllExpansions();
					else
						self:ToggleSortOrder();
					end
					return true;
				end
			end,
			OnTooltip = function(t, tooltipInfo)
				if not app.Settings:GetTooltipSetting("Show:TooltipHelp") then return; end
				tooltipInfo[#tooltipInfo + 1] = {
					left = Descending
						and (rawget(L, "ALL_INSTANCES_SORT_LEAST_HELP") or "Ctrl + Right Click to list the least complete first")
						or (rawget(L, "ALL_INSTANCES_SORT_MOST_HELP") or "Ctrl + Right Click to list the most complete first"),
				};
				if next(Hidden) then
					local names = {};
					for expansionID in pairs(Hidden) do names[#names + 1] = expansionID; end
					sort(names);
					for i=1,#names do names[i] = app.CreateExpansion(names[i]).text or tostring(names[i]); end
					tooltipInfo[#tooltipInfo + 1] = { left = HIDDEN_LABEL, right = table.concat(names, ", "), wrap = true };
					tooltipInfo[#tooltipInfo + 1] = { left = SHOW_HELP };
				else
					tooltipInfo[#tooltipInfo + 1] = { left = HIDE_HELP };
				end
			end,
			-- Inside of an Update which is spread over many frames this pauses along with it (see
			-- app.PauseUpdateIfDue). Nothing is listed before all of it is there: one which is cancelled while it is
			-- paused starts over the next time
			OnUpdate = function(data)
				if rawget(data, "all") then return; end
				local container = app.GetRawFieldContainer("instanceID");
				if not container then return; end
				-- (a list of its own: the container may be given more while this is paused)
				local root = app:GetDatabaseRoot();
				local sources, count = {}, 0;
				local source;
				for _,instances in pairs(container) do
					for i=1,#instances do
						source = instances[i];
						if IsInDatabase(source, root) then
							count = count + 1;
							sources[count] = source;
						end
					end
				end
				if count < 1 then return; end
				local g = {};
				local instance;
				for i=1,count do
					source = sources[i];
					instance = CloneClassInstance(source);
					-- (where it is in the database, for its tooltip: two instances can share a name)
					instance.sourceParent = rawget(source, "parent");
					instance.parent = data;
					instance.expanded = nil;
					-- (Ctrl + Alt + Right Click hides every instance of its expansion)
					instance.hiddenByExpansion = ExpansionOf(source);
					instance.OnClick = InstanceOnClick;
					g[i] = instance;
					if PauseUpdateIfDue() then return; end
				end
				data.all = g;
				data.g = ListedInstances(g);
				data.OnUpdate = nil;
				self:AssignChildren();
			end,
		}));
	end,
});
