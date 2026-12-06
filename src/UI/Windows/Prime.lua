-- App locals
local _, app = ...;
local L = app.L;
local ipairs, pairs
	= ipairs, pairs

-- Implementation
app:CreateWindow("Prime", {
	SettingsGroup = "Main",
	SettingsOrder = 1,
	AllowCompleteSound = true,
	SettingsName = L.MAIN_LIST,
	Preload = true,
	IsTopLevel = true,
	-- The full Update of the whole database is done over many frames
	PausableUpdate = true,
	Defaults = {
		["y"] = 20,
		["x"] = 0,
		["scale"] = 1.2,
		["width"] = 360,
		["height"] = 600,
		["visible"] = false,
		["point"] = "CENTER",
		["relativePoint"] = "CENTER",
	},
	RootCommands = { "main", "mainlist" },
	OnInit = function(self)
		app.ToggleMainList = function()
			self:Toggle();
		end
		self:AddEventHandler("OnDataCached", function(self, categories, rootData)
			self:SetData(rootData);
		end);
	end,
	OnUpdate = function(self, ...)
		self:DefaultUpdate(...);

		-- The totals are incomplete while the Update is still being done
		if self.__pausedUpdate then return true end

		-- Write the current character's progress.
		local rootData = self.data;
		if rootData and rootData.total and rootData.total > 0 then
			app.CurrentCharacter.PrimeData = {
				progress = rootData.progress,
				total = rootData.total,
				modeString = rootData.modeString,
			};
		end
		return true
	end,
	EventHandlers = {
		-- Once the costs are known after logging in, do the first Update while the list is still closed
		OnCostCalcComplete = function(self)
			self:UpdateInBackground()
		end,
		["Settings.OnSet"] = function(self,container,setting,value)
			if container ~= "Tooltips" then return end

			if setting == "MainListScale" then
				self:SetScale(value)
			elseif setting == "InactiveWindowAlpha" then
				self:OnInactiveAlphaChanged(value)
			end
		end,
	}
});
