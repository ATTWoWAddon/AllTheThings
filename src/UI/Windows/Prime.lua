-- App locals
local _, app = ...;
local L = app.L;
local ipairs, pairs, tostring
	= ipairs, pairs, tostring

-- Early Rows
-- The list has no rows to show until its first full Update is done, which takes a while when it is opened right
-- after logging in. Until then it shows its categories as they were the last time (see Early Rows in Window
-- Definitions): by character, since each has totals of its own, and only for the mode they were counted in.
local SavedCategories
local function GetCategoryKey(o)
	local key = o.hash or o.text
	return key and tostring(key) or nil
end
local function GetSavedCategories(data)
	local saved = SavedCategories and app.GUID and SavedCategories[app.GUID]
	if saved and saved.mode == data.modeString then return saved.rows end
end
local function SaveCategories(data)
	local g = data.g
	if not g or not app.GUID then return end
	local rows = {}
	local o, key
	for i=1,#g do
		o = g[i]
		key = GetCategoryKey(o)
		-- (the totals of one which is shown, 'false' for one which isn't)
		if key then rows[key] = o.visible and { o.progress or 0, o.total or 0 } or false end
	end
	if not SavedCategories then SavedCategories = {} end
	SavedCategories[app.GUID] = { mode = data.modeString, rows = rows }
end
local function IgnoreClick() return true end
local function GetEarlyRow(self, o)
	local rows = GetSavedCategories(self.data)
	local key = GetCategoryKey(o)
	local saved = rows and key and rows[key]
	-- (hidden the last time: it would only show up to go away again)
	if saved == false then return false end
	local summary = "..."
	if saved then
		-- as it would say them, without the color: these have yet to be counted again
		summary = app.Modules.Color.GetProgressColorText(saved[1], saved[2])
		summary = summary and ("|cff999999" .. summary:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") .. "|r") or ""
	end
	return app.CreateRawText(o.text or "", {
		icon = o.icon,
		summaryText = summary,
		parent = self.data,
		visible = true,
		OnClick = IgnoreClick,
		OnUpdate = app.AlwaysShowUpdate,
	})
end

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
	GetEarlyRow = GetEarlyRow,
	OnLoad = function(self, settings)
		SavedCategories = settings.Categories
	end,
	OnSave = function(self, settings)
		settings.Categories = SavedCategories
	end,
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
			-- (and each category's, for the next time the list has yet to count them: see Early Rows)
			SaveCategories(rootData)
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
