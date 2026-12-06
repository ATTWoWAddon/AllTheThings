-- App locals
local _, app = ...;
local L = app.L;
local DESCRIPTION_SEPARATOR = app.DESCRIPTION_SEPARATOR;

-- Marks everything in the group as never implemented and assigns the parents
local function AssignNeverImplemented(parent, pause)
	local g = parent.g;
	if g then
		local group;
		for i=1,#g do
			pause();
			group = g[i];
			group.u = 1;
			group.parent = parent;
			AssignNeverImplemented(group, pause);
		end
	end
end

-- Implementation
app:CreateWindow("Never Implemented", {
	Commands = { "attnyi" },
	RootCommands = { "nyi" },
	HideFromSettings = true,
	Preload = true,
	OnInit = function(self)
		self:SetData(app.CreateRawText(L.NEVER_IMPLEMENTED, {
			icon = app.asset("Interface_Tchest"),
			description = L.NEVER_IMPLEMENTED_DESC,
			title = L.NEVER_IMPLEMENTED .. DESCRIPTION_SEPARATOR .. app.Version,
			font = "GameFontNormalLarge",
			_nosearch = true,
			visible = true,
			_nyi = true,
		}));
		self:AddEventHandler("OnHiddenDataCached", function(self, categories)
			local data = self.data;
			data.g = categories.NeverImplemented;
			-- this is a lot of data, so it is cached over as many frames as it needs
			app.Runners.events.RunPausable(function(pause)
				app.CacheFieldsPausable(data, pause, true);
				data.u = 1;
				AssignNeverImplemented(data, pause);
			end, 20);
		end);
	end,
	VisibilityFilter = app.ReturnTrue,
});
