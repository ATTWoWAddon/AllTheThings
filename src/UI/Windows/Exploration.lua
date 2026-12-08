-- App locals
local _, app = ...;
local L = app.L;

-- Global locals
local rawget, tinsert = rawget, tinsert;

-- Private Variables
local Flat;

-- The row which harvests the Exploration data, at the top of the list
local function CreateHarvestButton()
	return app.CreateRawText(L.EXPLORATION_HARVEST, {	-- Harvest Exploration
		icon = 132331,
		description = L.EXPLORATION_HARVEST_DESC,
		-- (not listed by the Dynamic Category of this window in the Main list)
		windowOnly = true,
		OnClick = function(row, button)
			app.HarvestExploration();
			return true;
		end,
		OnUpdate = function(data)
			data.visible = true;
			return true;
		end,
	});
end

-- Implementation
app:CreateWindow("Exploration", {
	SettingsGroup = "Collections",
	AllowCompleteSound = true,
	IsDynamicCategory = true,
	Commands = { "attexploration" },
	Defaults = {
		Flat = false,
	},
	-- (the same Flat option as the other collection windows have, see Mounts)
	GetFlat = function(self)
		return Flat;
	end,
	SetFlat = function(self, flat)
		flat = flat and true or false;
		if Flat ~= flat then
			Flat = flat;
			self.data.OnUpdate = flat and self.OnUpdateFlat or self.OnUpdateCategorized;
			self.data.g = {};
			self:Rebuild();
			if self.IsDynamicCategory and self:IsShown() then
				app:GetWindow("Prime"):Update();
			end
		end
	end,
	ToggleFlat = function(self)
		self:SetFlat(not self:GetFlat());
	end,
	OnLoad = function(self, settings)
		self:SetFlat(settings.Flat);
	end,
	OnSave = function(self, settings)
		settings.Flat = Flat;
	end,
	OnInit = function(self, handlers)
		-- Every area under the zone it is in
		self.OnUpdateCategorized = function(t)
			local g = app:BuildSearchResponseForField(app:GetDatabaseRoot().g, "explorationID");
			if g and #g > 0 then
				tinsert(g, 1, CreateHarvestButton());
				t.g = g;
				t.OnUpdate = nil;
				self:AssignChildren();
				self:ExpandData(true);
			end
		end
		-- Every area by name, without the zones
		local flatSearch = self.SearchAPI.BuildFlatSearchFunctionForClassTypes("explorationID",
			rawget(L, "EXPLORATION_NO_RESULTS") or "No exploration found.", "Exploration");
		self.OnUpdateFlat = function(t)
			if #t.g < 1 then
				flatSearch(t);
				-- (sorted here, so that the Harvest row stays on top)
				app.Sort(t.g, app.SortDefaults.name);
				t.SortType = nil;
				tinsert(t.g, 1, CreateHarvestButton());
				self:AssignChildren();
			end
		end
		self:SetData(app.CreateCustomHeader(app.HeaderConstants.EXPLORATION, {
			description = L.EXPLORATION_TOOLTIP,
			visible = true,
			expanded = true,
			back = 1,
			g = {},
			OnUpdate = self.OnUpdateCategorized,
		}));
	end,
});
