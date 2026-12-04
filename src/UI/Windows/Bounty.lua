-- App locals
local _, app = ...;

-- Global locals
local ipairs, tinsert
	= ipairs, tinsert;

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
						t.OnUpdate = nil;
						self:AssignChildren();
						self:ExpandData(true);
					end
				end
			end,
		}));
	end,
	OnUpdate = function(self, ...)
		-- Force Debug Mode and show completed/collected content, so every Bounty is always listed
		local rawSettings = app.Settings:GetRawSettings("General");
		local debugMode, completedGroups, collectedThings
			= rawSettings.DebugMode, rawSettings["Show:CompletedGroups"], rawSettings["Show:CollectedThings"];
		local forced = not (app.MODE_DEBUG and completedGroups and collectedThings);
		if forced then
			rawSettings.DebugMode = true;
			rawSettings["Show:CompletedGroups"] = true;
			rawSettings["Show:CollectedThings"] = true;
			app.Settings:UpdateMode();
		end
		self:DefaultUpdate(...);
		if forced then
			rawSettings.DebugMode = debugMode;
			rawSettings["Show:CompletedGroups"] = completedGroups;
			rawSettings["Show:CollectedThings"] = collectedThings;
			app.Settings:UpdateMode();
		end
		return true;
	end
});
