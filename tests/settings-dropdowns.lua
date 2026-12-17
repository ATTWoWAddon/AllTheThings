-- Run from the repository root with lua5.1 tests/settings-dropdowns.lua
assert(_VERSION == "Lua 5.1")
local root = arg[1] or "."
local function noop() end
local env = setmetatable({}, { __index = _G })
env._G = env
env.GetBuildInfo = function() return "", "", "", 16002 end

-- Simulate the frame methods used during page construction. The menu generators,
-- selection callbacks, settings option renderer and page scripts come from ATT.
local Frame = {}
Frame.__index = Frame
local function frame(name)
	return setmetatable({ name = name, enabled = true }, Frame)
end
for _, method in ipairs({
	"SetPoint", "SetSize", "SetHeight", "SetFontObject", "SetWordWrap", "SetColorTexture", "SetText",
	"Hide", "SetShown", "SetScrollChild", "SetMotionScriptsWhileDisabled", "SetAllPoints", "SetTexture",
	"SetScale", "SetHitRectInsets", "SetJustifyH", "RegisterObject", "SetATTTooltip",
}) do Frame[method] = noop end
function Frame:GetName() return self.name end
function Frame:GetFontString() return self end
function Frame:GetStringWidth() return 20 end
function Frame:GetUnboundedStringWidth() return 20 end
function Frame:SetWidth(width) self.width = width end
function Frame:GetWidth() return self.width or 20 end
function Frame:SetAlpha(alpha) self.alpha = alpha end
function Frame:Enable() self.enabled = true end
function Frame:Disable() self.enabled = false end
function Frame:IsVisible() return true end
function Frame:SetScript(event, callback) self[event] = callback end
function Frame:HookScript(event, callback)
	local original = self[event]
	self[event] = function(self)
		if original then original(self) end
		callback(self)
	end
end
function Frame:CreateTexture() return frame() end
function Frame:CreateHeaderLabel() return frame() end
function Frame:CreateFontString() return frame() end
function Frame:CreateCheckBox()
	local check = frame()
	check.Text, check.SettingsOption = frame(), {}
	return check
end
function Frame:CreateTextLabel()
	self.label = frame()
	return self.label
end
function Frame:CreateScrollFrame()
	local content = frame(self.name .. "Content")
	content.ScrollContainer = frame(self.name .. "Scroll")
	return content
end

-- Blizzard_Menu passes each choice's data to its predicate and responder.
-- Radios close by default and checkboxes refresh the current menu.
local Menu = {}
Menu.__index = Menu
function Menu:CreateButton(text, callback)
	local item = setmetatable({ text = text, callback = callback }, Menu)
	self[#self + 1] = item
	return item
end
function Menu:CreateRadio(text, selected, callback, value)
	local item = self:CreateButton(text, callback)
	item.selected, item.value = selected, value
	return item
end
function Menu:CreateCheckbox(...)
	local item = self:CreateRadio(...)
	item.checkbox = true
	return item
end
local function selection(menu)
	for _, item in ipairs(menu) do
		if item.selected and item.selected(item.value) then return item.text end
		if #item > 0 then
			local text = selection(item)
			if text then return text end
		end
	end
end
local dropdowns = {}
function env.CreateFrame(kind, name, parent, template)
	local widget = frame(name)
	widget.parent = parent
	if kind == "DropdownButton" then
		assert(template == "WowStyle1DropdownTemplate")
		dropdowns[name] = widget
		function widget:SetTooltip(callback) self.tooltip = callback end
		function widget:SetSelectionText(callback) self.selectionText = callback end
		function widget:GetMenuDescription() return self.menu end
		function widget:Update()
			self.text = self.selectionText and self.selectionText() or selection(self.menu)
		end
		function widget:GenerateMenu()
			self.menu = setmetatable({}, Menu)
			self.generator(self, self.menu)
			self:Update()
		end
		function widget:SetupMenu(generator)
			self.generator = generator
			self:GenerateMenu()
		end
		function widget:IsMenuOpen() return self.open end
		function widget:CloseMenu() self.open = false end
		function widget:OpenMenu()
			if not self.enabled then return end
			self:GenerateMenu()
			self.open = true
			return self.menu
		end
		function widget:ClickItem(item)
			assert(self.open)
			item.callback(item.value)
			self:Update()
			if not item.checkbox then self:CloseMenu() end
		end
		-- Replacing these scripts would break the template's button state.
		function widget:SetScript() error("Replaced a dropdown template script") end
		function widget:SetATTTooltip() error("Dropdown requires its native tooltip callback") end
	end
	return widget
end
function env.GameTooltip_SetTitle(tooltip, text) tooltip.title = text end

local options, pages, values = {}, {}, { ["Dynamic:Style"] = 1 }
local settings = { MakePanel = noop, AddOptionProvider = noop, Refresh = noop }
function settings:CreateOptionsPage(name)
	local page = frame(name)
	page.separator = frame()
	pages[name] = page
	return page
end
function settings:GetName() return "ATT" end
function settings.RegisterOption(option) options[option.text] = option end
function settings:Set(key, value) values[key] = value end
function settings:Get(key) return values[key] end
local L = setmetatable({ AUDIO_SOUNDPACK_COUNT = "%d enabled" }, { __index = function(_, key) return key end })
local app = { L = L, Settings = settings, print = noop, AddEventHandler = noop, Windows = {}, WindowDefinitions = {} }
local function loadModule(path)
	setfenv(assert(loadfile(root .. "/src/" .. path .. ".lua")), env)("AllTheThings", app)
end
loadModule("WoW API Wrappers")
loadModule("Settings/Option Sections")

-- Exercise lazy initialization, numeric values and both sides of the 24-choice boundary.
local choices, ready, usable, value = {}, false, true, 10
for i = 1, 24 do choices[i] = { value = i * 10, text = "Item " .. i } end
local option = {
	type = "dropdown", key = "Count", text = "Count", tooltip = "Count tooltip",
	choices = function() assert(ready, "Read choices before first refresh") return choices end,
	usable = function() return usable end,
	get = function() return value end,
	set = function(nextValue) value = nextValue end,
}
settings.CreateOptionSections(frame("Test"), {{ title = "Example", options = {option} }})
local single = options.Count.frame
assert(single.width == 90 and not single.generator)
ready = true
single:OnRefresh()
assert(single.text == "Item 1" and #single:OpenMenu() == 24)
single:ClickItem(single.menu[24])
assert(value == 240 and single.text == "Item 24" and not single:IsMenuOpen())
for i = 25, 49 do choices[i] = { value = i * 10, text = "Item " .. i } end
local groups = single:OpenMenu()
assert(#groups == 3 and groups[1].text == "Item 1 - Item 24" and #groups[1] == 24)
assert(groups[2].text == "Item 25 - Item 48" and #groups[2] == 24)
assert(groups[3].text == "Item 49 - Item 49" and #groups[3] == 1)
single:ClickItem(groups[3][1])
assert(value == 490 and single.text == "Item 49" and not single:IsMenuOpen())
choices[49].text = "Renamed"
single:OpenMenu()
usable = false
single:OnRefresh()
assert(single.text == "Renamed" and single.alpha == 0.55 and single.parent.label.alpha == 0.55)
assert(not single:IsMenuOpen() and not single:OpenMenu())
local tooltip = { SetOwner = noop, AddLine = noop }
single.tooltip(tooltip)
assert(tooltip.title == "Count tooltip")
usable = true
single:OnRefresh()
assert(single.enabled and single.alpha == 1 and single.parent.label.alpha == 1)

-- Load the real Audio page so its event handler refreshes the open sound-pack list.
local packs, enabled = { { name = "Alpha" }, { name = "Beta" } }, {}
app.Audio = {}
function app.Audio:GetAllSoundPacks() return packs end
function app.Audio:RegisterForSoundPackEvents(callback) self.changed = callback end
function app.Audio:IsSoundPackEnabled(name) return enabled[name] end
function app.Audio:SetSoundPackEnabled(name, active) enabled[name] = active end
function app.Audio:GetEnabledSoundPacks()
	local active = {}
	for _, pack in ipairs(packs) do
		if enabled[pack.name] then active[#active + 1] = pack end
	end
	return active
end
loadModule("Settings/Pages/Features - Audio")
settings.GetTooltipSetting, settings.SetTooltipSetting = settings.Get, settings.Set
local channel = options.AUDIO_CHANNEL.frame
values.Channel = "Music"
channel:OnRefresh()
assert(channel.text == L.CHANNEL_MUSIC)
channel:ClickItem(channel:OpenMenu()[3])
assert(values.Channel == "SFX" and channel.text == L.CHANNEL_SFX and not channel:IsMenuOpen())
local multi = options.SOUNDPACK.frame
multi:OnRefresh()
assert(multi.width == 200 and multi.text == "0 enabled")
multi:ClickItem(multi:OpenMenu()[1])
assert(enabled.Alpha and multi.text == "Alpha" and multi:IsMenuOpen())
packs[3] = { name = "Gamma" }
app.Audio.changed()
assert(multi:IsMenuOpen() and multi.menu[3].text == "Gamma")
assert(multi.menu[1].selected(multi.menu[1].value))
multi:ClickItem(multi.menu[3])
assert(enabled.Alpha and enabled.Gamma and multi.text == "2 enabled")
multi:ClickItem(multi.menu[1])
assert(not enabled.Alpha and enabled.Gamma and multi.text == "Gamma" and multi:IsMenuOpen())

multi:CloseMenu()
for i = 1, 22 do packs[#packs + 1] = { name = "Pack " .. i } end
local packGroups = multi:OpenMenu()
assert(#packGroups == 2 and #packGroups[1] == 24 and #packGroups[2] == 1)
local last = packGroups[2][1]
multi:ClickItem(last)
assert(enabled[last.text] and multi:IsMenuOpen() and multi.text == "2 enabled")

function app.GetDynamicStyle() return settings:Get("Dynamic:Style") end
loadModule("Settings/Pages/Features - Windows")
local windows, style = pages.WINDOWS_PAGE, dropdowns["WINDOWS_PAGE-DynamicStyle"]
assert(style.width == 90 and not style.generator)
windows:OnShow()
assert(style.text == L.DYNAMIC_CATEGORY_SIMPLE)
local refreshed, refresh = false, windows.OnRefresh
function windows:OnRefresh() refreshed = true; refresh(self) end
style:ClickItem(style:OpenMenu()[2])
assert(values["Dynamic:Style"] == 2 and style.text == L.DYNAMIC_CATEGORY_NESTED)
assert(refreshed and not style:IsMenuOpen())
style.tooltip(tooltip)
assert(tooltip.title == L.DYNAMIC_CATEGORY_LABEL)
values["Dynamic:Style"] = 1
windows:OnRefresh()
assert(style.text == L.DYNAMIC_CATEGORY_SIMPLE)

-- The General page owns its button textures and click handler. Use the actual
-- Start presets to check that one click opens one menu and Restore round-trips.
for _, method in ipairs({
	"SetNormalTexture", "SetPushedTexture", "SetDisabledTexture", "SetHighlightTexture",
	"SetCheckedTexture", "SetJustifyV", "SetBackdrop", "SetSpacing", "MarkAsWIP",
}) do Frame[method] = noop end
function Frame:CreateButton() return frame() end
function Menu:SetTooltip(callback) self.tooltip = callback end
function Menu:CreateDivider() self:CreateButton() end
env.UnitFactionGroup = function() return "Alliance" end
env.MenuResponse = { Close = "close" }
local menu, opens, presetButton = nil, 0
env.MenuUtil = {
	CreateContextMenu = function(owner, generate)
		assert(owner == presetButton)
		opens = opens + 1
		menu = setmetatable({}, Menu)
		generate(owner, menu)
	end,
}
local createFrame = env.CreateFrame
function env.CreateFrame(kind, name, parent, template)
	local button = createFrame(kind, name, parent, template)
	if parent == pages.GENERAL_PAGE and kind == "Button" and not name then
		assert(not template, "General menu button must not install another mouse handler")
		function button:SetNormalTexture(texture)
			if texture:find("UI-ChatIcon-ScrollDown-Up", 1, true) then presetButton = self end
		end
	end
	return button
end
app.Colors, app.DefaultColors, app.EquipmentFilters = {}, { Default = "ffffffff" }, {}
app.asset = function(name) return name end
app.Modules = { Color = { Colorize = function(text) return text end } }
settings.ForceAccountWide, settings.RequiredForInsaneMode = {}, {}
-- The General page builds its tracking checkboxes before the preset menu is tested.
settings.ThingParents = {}
settings.GetTrackingMode, settings.GetFilter, settings.UpdateMode = noop, noop, noop
values.PresetRestore, values.Completionist = {}, false
loadModule("Settings/Pages/Start")
loadModule("Settings/Pages/General")
assert(presetButton and not presetButton.OnMouseDown)
presetButton:OnClick()
assert(opens == 1 and menu[#menu].text == L.TITLE_COMPLETIONIST)
assert(menu[#menu].callback() == env.MenuResponse.Close and values.Completionist)
presetButton:OnClick()
assert(opens == 2 and menu[1].text == L.PRESET_RESTORE)
assert(menu[1].callback() == env.MenuResponse.Close and values.Completionist == false)
assert(not settings.HasPresetRestore())
print("Settings dropdown and preset tests passed.")
