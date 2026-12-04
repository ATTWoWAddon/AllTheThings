-- App locals
local _, app = ...;

-- Global locals
local ipairs, tinsert
	= ipairs, tinsert;

-- Marks every Bounty within the given groups to be shown regardless of the current filters
local function ForceShowBounties(g)
	for _,o in ipairs(g) do
		if o.isBounty then
			o.forceShow = true;
		end
		if o.g then
			ForceShowBounties(o.g);
		end
	end
end

-- Implementation
app:CreateWindow("Bounty", {
	SettingsGroup = "Progress",
	AllowCompleteSound = true,
	Commands = { "attbounty" },
	RootCommands = { "bounty" },
	OnInit = function(self, handlers)
		self:SetData(app.CreateCustomHeader(app.HeaderConstants.UI_BOUNTY_WINDOW, {
			visible = true,
			expanded = true,
			back = 1,
			indent = 0,
			g = { },
			OnUpdate = function(t)
				local g = t.g;
				if #g < 1 then
					local results = app:BuildSearchResponseForField(app:GetDatabaseRoot().g, "isBounty");
					if results and #results > 0 then
						for i,result in ipairs(results) do
							g[#g+1] = result
						end
						ForceShowBounties(g);
						t.OnUpdate = nil;
						self:AssignChildren();
						self:ExpandData(true);
					end
				end
			end,
		}));
	end,
	OnUpdate = function(self, ...)
		-- Every Bounty is always shown, even when it has nothing left to collect.
		-- forceShow is consumed by each visibility pass, so it is reapplied before every update.
		if self.data and self.data.g then
			ForceShowBounties(self.data.g);
		end
		-- Force Debug Mode
		local rawSettings = app.Settings:GetRawSettings("General");
		local debugMode = app.MODE_DEBUG;
		if not debugMode then
			rawSettings.DebugMode = true;
			app.Settings:UpdateMode();
		end
		self:DefaultUpdate(...);
		if not debugMode then
			rawSettings.DebugMode = debugMode;
			app.Settings:UpdateMode();
		end
		return true;
	end
});
