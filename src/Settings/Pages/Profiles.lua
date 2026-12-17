local appName, app = ...;
local L, settings = app.L, app.Settings;
local Callback = app.CallbackHandlers.Callback;

-- Global locals
local ipairs, pairs
	= ipairs, pairs;

-- Settings: Profiles Page
-- The list of profiles, and what can be done with the selected one.
local child = settings:CreateOptionsPage(L.PROFILES_PAGE, appName)

local LIST_WIDTH, ROW_HEIGHT = 340, 22;
local SelectedProfile;
local RefreshProfiles;

-- Current profile
local textCurrentProfile = child:CreateHeaderLabel("")
textCurrentProfile:SetPoint("TOPLEFT", child.separator, "BOTTOMLEFT", 8, -10)

local function GetProfileName(profile)
	return profile == "Default" and DEFAULT or profile;
end
local function IsActiveProfile(profile)
	return settings:GetProfile(true) == GetProfileName(profile);
end
local function IsDefaultProfile(profile)
	return profile == "Default" or profile == DEFAULT;
end
-- common function for setting the current profile
local function UseProfile(profile)
	SelectedProfile = nil
	settings:SetProfile(profile)
	settings:ApplyProfile()
	-- (a profile switch changes every setting at once, so it always recalculates, whatever the Skip:AutoRefresh of the new profile)
	settings:UpdateMode("FORCE")
	RefreshProfiles()
end

-- Initialize Profiles Button
local function InitProfilesButton_Disable(self)
	self:Disable()
end
local buttonInitializeProfiles = child:CreateButton(
{ text = L.PROFILE_INITIALIZE, tooltip = L.PROFILE_INITIALIZE_TOOLTIP, },
{
	OnClick = function(self)
		app:ShowPopupDialog(L.PROFILE_INITIALIZE_CONFIRM,
		function()
			settings.SetupProfiles()
			Callback(InitProfilesButton_Disable, self)
		end)
	end,
})
buttonInitializeProfiles:SetPoint("TOPRIGHT", child.separator, "BOTTOMRIGHT", -8, -8)

-- New Profile Textbox + Create Button
local textboxNewProfile = child:CreateTextbox({
	title = NEW_COMPACT_UNIT_FRAME_PROFILE,
	width = 220,
}, {
	OnRefresh = function(self)
		self:SetText("")
	end,
})
textboxNewProfile:SetPoint("TOPLEFT", textCurrentProfile, "BOTTOMLEFT", 6, -26)
textboxNewProfile:SetATTTooltip(L.PROFILE_NEW_TOOLTIP)
local function CreateProfile()
	local newProfile = textboxNewProfile:GetText()
	if newProfile and newProfile ~= "" and settings:NewProfile(newProfile) then
		UseProfile(newProfile)
	end
end
textboxNewProfile:SetScript("OnEnterPressed", CreateProfile)
local buttonCreateProfile = child:CreateButton(
{ text = CREATE_COMPACT_UNIT_FRAME_PROFILE, tooltip = CREATE_NEW_COMPACT_UNIT_FRAME_PROFILE, },
{ OnClick = CreateProfile })
buttonCreateProfile:SetPoint("LEFT", textboxNewProfile, "RIGHT", 6, 0)
-- Import creates a profile from a text which was exported, named like the New Profile box or else as it was exported
local buttonImportProfile = child:CreateButton(
{ text = L.PROFILE_IMPORT, tooltip = L.PROFILE_IMPORT_TOOLTIP, },
{ OnClick = function()
	app:ShowPopupDialogWithMultiLineEditBox("", function(text)
		local name = settings:ImportProfile(text, textboxNewProfile:GetText())
		if name then
			SelectedProfile = name
			textboxNewProfile:SetText("")
			RefreshProfiles()
			app.print(L.PROFILE_IMPORT_DONE:format(name))
		else
			app.print(L.PROFILE_IMPORT_FAILED)
		end
	end, L.PROFILE_IMPORT_LABEL)
end })
buttonImportProfile:SetPoint("LEFT", buttonCreateProfile, "RIGHT", 6, 0)

-- List of profiles
local content = settings.CreatePageColumn(child, 4, 4 + LIST_WIDTH, 92)
local Rows = {}
local function GetRow(index)
	local row = Rows[index]
	if row then return row end
	row = CreateFrame("Button", nil, content)
	row:SetSize(LIST_WIDTH - 32, ROW_HEIGHT)
	row:SetPoint("TOPLEFT", content, "TOPLEFT", 4, -(index - 1) * ROW_HEIGHT - 4)
	row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	row.Selected = row:CreateTexture(nil, "BACKGROUND")
	row.Selected:SetAllPoints()
	row.Selected:SetColorTexture(1, 0.82, 0, 0.15)
	row.Active = row:CreateFontString(nil, "ARTWORK", "GameFontGreenSmall")
	row.Active:SetPoint("RIGHT", row, "RIGHT", -6, 0)
	row.Active:SetText(L.SETTINGS_PRESET_ACTIVE)
	row.Text = row:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
	row.Text:SetPoint("LEFT", row, "LEFT", 6, 0)
	row.Text:SetPoint("RIGHT", row.Active, "LEFT", -6, 0)
	row.Text:SetJustifyH("LEFT")
	row.Text:SetWordWrap(false)
	-- holding shift or double clicking will switch profiles instead of selecting one
	row:SetScript("OnClick", function(self)
		local profile = self.profile
		if IsShiftKeyDown() and not IsActiveProfile(profile) then
			UseProfile(profile)
			return
		end
		SelectedProfile = SelectedProfile ~= profile and profile or nil
		RefreshProfiles()
	end)
	row:SetScript("OnDoubleClick", function(self)
		if not IsActiveProfile(self.profile) then UseProfile(self.profile) end
	end)
	row.OnTooltip = function(self, tooltipInfo)
		tooltipInfo[#tooltipInfo + 1] = { left = GetProfileName(self.profile) }
		tooltipInfo[#tooltipInfo + 1] = { left = L.PROFILE_SWITCH_TOOLTIP, wrap = true, r = 1, g = 1, b = 1 }
		if settings:IsProfileSkipped(self.profile) then
			tooltipInfo[#tooltipInfo + 1] = { left = L.PROFILE_SKIP_NEXT_CHECKBOX, r = 0.6, g = 0.6, b = 0.6 }
		end
	end
	row:SetATTTooltip()
	Rows[index] = row
	return row
end

-- Actions for the selected profile
local lastAction
local function CreateAction(text, tooltip, IsEnabled, OnClick, width)
	local button = child:CreateButton({ text = text, tooltip = tooltip, width = width or 200 }, {
		OnClick = function()
			if SelectedProfile then OnClick(SelectedProfile) end
		end,
	})
	button.UpdateAction = function(self)
		self:SetEnabled(SelectedProfile ~= nil and IsEnabled(SelectedProfile) and true or false)
	end
	if lastAction then
		button:SetPoint("TOPLEFT", lastAction, "BOTTOMLEFT", 0, -6)
	else
		button:SetPoint("TOPLEFT", child.separator, "BOTTOMLEFT", LIST_WIDTH + 24, -100)
	end
	lastAction = button
	return button
end
local function IsNotActive(profile) return not IsActiveProfile(profile) end
-- Renaming uses the name in the New Profile box
local function GetNewName()
	local name = textboxNewProfile:GetText()
	name = name and name:match("^%s*(.-)%s*$")
	return name ~= "" and name or nil
end
local function CanRename(profile)
	local name = GetNewName()
	return not IsDefaultProfile(profile) and name and not IsDefaultProfile(name)
		and not (AllTheThingsProfiles and AllTheThingsProfiles.Profiles[name])
end
local function CanMove(profile, offset)
	local keys = settings:GetProfileOrder()
	local index = app.indexOf(keys, profile)
	return index and keys[index + offset] ~= nil
end
local function MoveSelected(profile, offset)
	if settings:MoveProfile(profile, offset) then RefreshProfiles() end
end
local Actions = {
	CreateAction(SWITCH, L.PROFILE_SWITCH_TOOLTIP, IsNotActive, UseProfile),
	CreateAction(CALENDAR_COPY_EVENT, L.PROFILE_COPY_TOOLTIP, IsNotActive, function(profile)
		-- This replaces everything in the current profile
		app:ShowPopupDialog(L.PROFILE_COPY_CONFIRM:format(GetProfileName(profile), settings:GetProfile(true)), function()
			settings:CopyProfile(nil, profile)
			settings:ApplyProfile()
			-- (copying a profile changes every setting at once, so it always recalculates, whatever its Skip:AutoRefresh)
			settings:UpdateMode("FORCE")
			RefreshProfiles()
		end)
	end),
	CreateAction(L.PROFILE_EXPORT, L.PROFILE_EXPORT_TOOLTIP, function() return true end, function(profile)
		local text = settings:ExportProfile(profile)
		if text then
			app:ShowPopupDialogWithMultiLineEditBox(text, nil, L.PROFILE_EXPORT_LABEL:format(GetProfileName(profile)))
		end
	end),
	CreateAction(L.PROFILE_RENAME, L.PROFILE_RENAME_TOOLTIP, CanRename, function(profile)
		if settings:RenameProfile(profile, GetNewName()) then
			SelectedProfile = GetNewName()
			textboxNewProfile:SetText("")
			RefreshProfiles()
		end
	end),
	CreateAction(DELETE, L.PROFILE_DELETE_TOOLTIP, function(profile) return not IsDefaultProfile(profile) end, function(profile)
		app:ShowPopupDialog(L.PROFILE_DELETE_CONFIRM:format(GetProfileName(profile)), function()
			if settings:DeleteProfile(profile) then
				SelectedProfile = nil
				settings:UpdateMode(1)
				RefreshProfiles()
			end
		end)
	end),
}
-- Move Up and Move Down share a row below the other actions
local buttonMoveUp = CreateAction(L.PROFILE_MOVE_UP, L.PROFILE_MOVE_TOOLTIP, function(profile) return CanMove(profile, -1) end,
	function(profile) MoveSelected(profile, -1) end, 97)
local buttonMoveDown = CreateAction(L.PROFILE_MOVE_DOWN, L.PROFILE_MOVE_TOOLTIP, function(profile) return CanMove(profile, 1) end,
	function(profile) MoveSelected(profile, 1) end, 97)
buttonMoveDown:ClearAllPoints()
buttonMoveDown:SetPoint("LEFT", buttonMoveUp, "RIGHT", 6, 0)
Actions[#Actions + 1] = buttonMoveUp
Actions[#Actions + 1] = buttonMoveDown
-- The textbox decides whether Rename can be used
textboxNewProfile:HookScript("OnTextChanged", function()
	for _,button in ipairs(Actions) do button:UpdateAction() end
end)

-- Whether the Next Profile keybind skips the selected profile
local checkboxSkipNext = child:CreateCheckBox(L.PROFILE_SKIP_NEXT_CHECKBOX,
function(self)
	self:SetChecked(SelectedProfile and settings:IsProfileSkipped(SelectedProfile) and true or false)
	self:SetEnabled(SelectedProfile ~= nil)
	self:SetAlpha(SelectedProfile and 1 or 0.4)
end,
function(self)
	if SelectedProfile then
		settings:SetProfileSkipped(SelectedProfile, self:GetChecked())
	end
	RefreshProfiles()
end)
settings.StyleCheckBox(checkboxSkipNext, 200)
checkboxSkipNext:SetATTTooltip(L.PROFILE_SKIP_NEXT_TOOLTIP)
checkboxSkipNext:SetPoint("TOPLEFT", buttonMoveUp, "BOTTOMLEFT", -4, -8)

-- Profiles which are used automatically in instances, and for each specialization of this character
local AutomaticSituations = {
	{ "dungeon", L.PROFILE_AUTO_DUNGEON },
	{ "raid", L.PROFILE_AUTO_RAID },
	{ "pvp", L.PROFILE_AUTO_PVP },
}
local GetNumSpecializationsForClassID = app.WOWAPI.GetNumSpecializationsForClassID
if app.WOWAPI.GetSpecialization and GetNumSpecializationsForClassID and GetSpecializationInfoForClassID then
	local classID = select(3, UnitClass("player"))
	for i=1,(classID and GetNumSpecializationsForClassID(classID) or 0) do
		local name = select(2, GetSpecializationInfoForClassID(classID, i))
		if name then AutomaticSituations[#AutomaticSituations + 1] = { "spec" .. i, name } end
	end
end
local function GetAutomaticChoices()
	local choices = { { value = "", text = NONE } }
	for _,profile in ipairs(settings:GetProfileOrder()) do
		choices[#choices + 1] = { value = profile, text = GetProfileName(profile) }
	end
	return choices
end
local automaticOptions = {}
for _,situation in ipairs(AutomaticSituations) do
	local key = situation[1]
	automaticOptions[#automaticOptions + 1] = { type = "dropdown", key = "AutoProfile:" .. key, text = situation[2], tooltip = L.PROFILE_AUTO_TOOLTIP,
		width = 130, labelWidth = 80, choices = GetAutomaticChoices,
		get = function() return settings:GetAutomaticProfile(key) or "" end,
		set = function(value)
			settings:SetAutomaticProfile(key, value ~= "" and value or nil)
			RefreshProfiles()
		end,
		isChanged = function() return settings:GetAutomaticProfile(key) ~= nil end,
		reset = function() settings:SetAutomaticProfile(key, nil) end,
	}
end
settings.CreateOptionSections(child, {
	{ title = L.PROFILE_AUTO_SECTION, options = automaticOptions },
}, nil, { left = LIST_WIDTH + 16, right = 656, top = 318, bottom = 34 })

-- Checkbox to show profile loaded message
local checkboxShowProfileLoaded = child:CreateCheckBox(L.SHOW_PROFILE_LOADED,
function(self)
	self:SetChecked(settings:Get("Profile:ShowProfileLoadedMessage"))
end,
function(self)
	settings:Set("Profile:ShowProfileLoadedMessage", not settings:Get("Profile:ShowProfileLoadedMessage"))
	self:SetChecked(settings:Get("Profile:ShowProfileLoadedMessage"))
end)
settings.StyleCheckBox(checkboxShowProfileLoaded, 600)
checkboxShowProfileLoaded.SettingsOption.IsChanged = function() return settings.IsSettingChanged("Profile:ShowProfileLoadedMessage") end
checkboxShowProfileLoaded:SetPoint("BOTTOMLEFT", child, "BOTTOMLEFT", 4, 4)
-- Leave room for it below the list
content.ScrollContainer:SetPoint("BOTTOMRIGHT", child, "BOTTOMLEFT", 4 + LIST_WIDTH, 34)
local back = content.ScrollContainer:CreateTexture(nil, "BACKGROUND")
back:SetColorTexture(1, 1, 1, 0.04)
back:SetAllPoints(content.ScrollContainer)

RefreshProfiles = function()
	-- update the current profile label
	textCurrentProfile:SetText(REFORGE_CURRENT .. ": |cffFFFFFF" .. (settings:GetProfile(true) or NOT_APPLICABLE) .. "|r")

	-- in the order which the Next Profile keybind follows
	local profiles = settings:GetProfileOrder()
	if SelectedProfile and not app.indexOf(profiles, SelectedProfile) then SelectedProfile = nil end
	buttonInitializeProfiles:SetShown(not AllTheThingsProfiles)
	textboxNewProfile:SetShown(AllTheThingsProfiles and true or false)
	buttonCreateProfile:SetShown(AllTheThingsProfiles and true or false)
	buttonImportProfile:SetShown(AllTheThingsProfiles and true or false)

	for i,profile in ipairs(profiles) do
		local row = GetRow(i)
		row.profile = profile
		row.Text:SetText(GetProfileName(profile))
		-- profiles which the Next Profile keybind skips are grayed out
		if settings:IsProfileSkipped(profile) then
			row.Text:SetTextColor(0.5, 0.5, 0.5)
		else
			row.Text:SetTextColor(1, 1, 1)
		end
		row.Active:SetShown(IsActiveProfile(profile))
		row.Selected:SetShown(SelectedProfile == profile)
		row:Show()
	end
	-- hide extra rows if profiles have been deleted during this game session
	for i=#profiles+1,#Rows do Rows[i]:Hide() end
	content:SetHeight(#profiles * ROW_HEIGHT + 8)

	for _,button in ipairs(Actions) do button:UpdateAction() end
	checkboxSkipNext:OnRefresh()
end
child.OnRefresh = RefreshProfiles
