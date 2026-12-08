-- Instances
-- Every dungeon and raid in one list, whatever expansion it came with, the least complete first: for finding the
-- instance which has the most (or the least) left to do.
-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local rawget, pairs = rawget, pairs;
local IsShiftKeyDown, IsControlKeyDown = IsShiftKeyDown, IsControlKeyDown;

-- App locals
local CloneClassInstance, PauseUpdateIfDue = app.CloneClassInstance, app.PauseUpdateIfDue;

-- (rawget: not reported as missing until the strings are in the compiled database)
local NAME = rawget(L, "ALL_INSTANCES") or "All Instances";
local DESCRIPTION = rawget(L, "ALL_INSTANCES_TOOLTIP")
	or "Every dungeon and raid in one list, not split by expansion. The least complete instance is listed first, and the completed ones last.";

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

-- Implementation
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
	OnLoad = function(self, settings)
		self:SetDescending(settings.Descending);
	end,
	OnSave = function(self, settings)
		settings.Descending = Descending;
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
					self:ToggleSortOrder();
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
			end,
			-- Inside of an Update which is spread over many frames this pauses along with it (see
			-- app.PauseUpdateIfDue). Nothing is listed before all of it is there: one which is cancelled while it is
			-- paused starts over the next time
			OnUpdate = function(data)
				if #data.g > 0 then return; end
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
					g[i] = instance;
					if PauseUpdateIfDue() then return; end
				end
				data.g = g;
				data.OnUpdate = nil;
				self:AssignChildren();
			end,
		}));
	end,
});
