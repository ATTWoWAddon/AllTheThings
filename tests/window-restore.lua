-- Window restore: loading the saved settings of the windows at login, and recording them.
-- Runs the settings code of src/UI/Window Definitions.lua with stub frames.
-- Expected: Prime is available while the other windows load (one which is open already Updates it), a window saved as
-- not movable by mistake gets its position back, and a window whose settings weren't applied yet isn't recorded.
-- Usage: lua5.1 tests/window-restore.lua <repository root>
local root = arg and arg[1] or "."
local file = assert(io.open(root .. "/src/UI/Window Definitions.lua", "rb"))
local source = file:read("*a"):gsub("\r\n", "\n")
file:close()

-- Returns the source from the first text up to (not including) the second one after it
local function Section(from, to)
	local first = assert(source:find(from, 1, true), from .. " not found")
	return source:sub(first, assert(source:find(to, first, true), to .. " not found") - 1)
end

UIParent = { GetName = function() return "UIParent" end }
unpack = unpack or table.unpack
local onInit
local app = {
	Windows = {}, WindowDefinitions = {},
	EmptyFunction = function() end,
	PrintDebug = function() end,
	Settings = { GetWindowSettingsFromProfile = function() end, SetWindowSettingsToProfile = function() end },
	AddEventHandler = function(event, handler) if event == "OnInit" then onInit = handler end end,
}
function app:GetWindow(suffix) return app.Windows[suffix] end
local code = "local app, Backdrops, UpdateWindowStyle, ApplyWindowStyle = ...\n"
	.. Section("local AllWindowSettings, AllSettingsApplied;", "\n-- Automatic Opening Opt-In Methods")
	.. "\nreturn {\n" .. Section("	RecordSettings = function(self)", "	SetVisible = function(self, show)") .. "}"
local none = function() end
local methods = assert(loadstring(code))(app, {}, none, none)

-- A frame as the game creates it: hidden, not movable, without a position
local function CreateWindow(suffix, defaults, onLoad)
	local window = { Suffix = suffix, Defaults = defaults, OnLoad = onLoad, shown = false, isMovable = false, isResizable = false }
	for name, method in pairs(methods) do window[name] = method end
	function window:SetMovable(value) self.isMovable = value end
	function window:IsMovable() return self.isMovable end
	function window:SetResizable(value) self.isResizable = value end
	function window:IsResizable() return self.isResizable end
	function window:ClearAllPoints() self.point = nil end
	function window:SetPoint(...) self.point = { ... } end
	function window:GetPoint() if self.point then return unpack(self.point) end end
	function window:SetSize(width, height) self.width, self.height = width, height end
	function window:GetWidth() return self.width end
	function window:GetHeight() return self.height end
	function window:GetScale() return 1 end
	function window:GetAlpha() return 1 end
	function window:IsVisible() return self.shown end
	function window:IsShown() return self.shown end
	function window:Show() self.shown = true end
	function window:GetBackdrop() end
	function window:GetBackdropColor() end
	function window:GetBackdropBorderColor() end
	for _, name in ipairs({ "SetScale", "SetAlpha", "SetBackdrop", "SetBackdropColor", "SetBackdropBorderColor", "SetBackgroundColor" }) do
		window[name] = none
	end
	app.Windows[suffix] = window
	return window
end

-- What a failed load left behind, with the position from before
local saved = { movable = false, resizable = false, visible = false, point = "LEFT", relativePoint = "LEFT", x = 0, y = -148 }
AllTheThingsSavedVariables = { Windows = { ["Battle Pets"] = saved } }
local primeUpdates, primeLoads = 0, 0
local prime = CreateWindow("Prime", nil, function() primeLoads = primeLoads + 1 end)
function prime:Update() primeUpdates = primeUpdates + 1 end
-- The pets window is open before its settings are loaded, and Updates Prime from its OnLoad (see SetFlat)
local pets = CreateWindow("Battle Pets", nil, function(self)
	assert(primeLoads == 0, "Prime must be loaded after the other windows")
	-- (nothing of the bare frame may be saved, even when something records it by now)
	self:RecordSettings()
	if self:IsShown() then app:GetWindow("Prime"):Update() end
end)
pets.shown = true
-- A docked window (Tradeskills), which can't be moved on purpose
AllTheThingsSavedVariables.Windows.Docked = { movable = false, resizable = false }
local docked = CreateWindow("Docked", { movable = false })

-- Recording before anything was loaded does nothing
pets:Save()
assert(saved.x == 0 and saved.visible == false, "a window without settings must not be recorded")

onInit()
assert(app.Windows.Prime == prime, "Prime must still be there")
assert(primeUpdates == 1, "an open window must be able to Update Prime while loading")
assert(primeLoads == 1, "Prime must be loaded once")
assert(pets:IsMovable() and pets:IsResizable(), "a window saved as not movable by mistake must be movable again")
assert(pets.point and pets.point[1] == "LEFT" and pets.point[5] == -148, "it must be back at its saved position")
assert(not docked:IsMovable() and not docked.point, "a docked window must stay as it is")

-- Recorded normally from then on
pets:Save()
assert(saved.movable == true and saved.visible == true and saved.y == -148, "a loaded window must be recorded")
print("window-restore: ok")
