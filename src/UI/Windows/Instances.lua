-- Instances
-- Every dungeon and raid in one list, whatever expansion it came with, the least complete first: for finding the
-- instance which has the most (or the least) left to do.
-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local rawget, pairs = rawget, pairs;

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

-- Implementation
app:CreateWindow("Instances", {
	SettingsName = NAME,
	SettingsGroup = "Progress",
	AllowCompleteSound = true,
	IsDynamicCategory = true,
	-- (a copy of every instance: it waits to be asked for in every version of the game)
	DynamicCategoryLazy = true,
	Commands = { "attinstances" },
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
