-- Run from the repository root: lua5.1 tests/preset-filters.lua [root]
-- A preset (e.g. Insane) keeps its item filters when Debug or Account Mode is switched on and off again and when the
-- profile is loaded again, and Restore brings back the filters from before. While the profile uses the class defaults,
-- its own filters stay as they are. Runs the real code of Start.lua, General - Filters.lua and Settings.lua.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."
local function read(path)
	local file = assert(io.open(root .. path, "rb"))
	local source = file:read("*a"):gsub("\r\n", "\n")
	file:close()
	return "\n" .. source
end
-- The part of a source from the line which starts with 'from' up to the line which starts with 'to'
local function section(source, from, to)
	local first = assert(source:find("\n" .. from, 1, true), "missing: " .. from)
	return source:sub(first, assert(source:find("\n" .. to, first + 1, true), "missing: " .. to))
end

-- Fixture: a class whose default is filter 5 (Leather); the player also enabled 7 (Plate)
local CLASS_DEFAULTS = { [5] = true }
local general = {}
local handlers = {}
local settings = {
	Get = function(_, key) return general[key] end,
	Set = function(_, key, value) general[key] = value end,
	UpdateMode = function() end,
}
local app = {
	DesignateImmediateEvent = function() end,
	AddEventHandler = function(event, handler)
		handlers[event] = handlers[event] or {}
		table.insert(handlers[event], handler)
	end,
	HandleEvent = function(event)
		for _, handler in ipairs(handlers[event] or {}) do handler() end
	end,
	GameBuildVersion = 120000,
}
local env = setmetatable({
	app = app, settings = settings, next = next,
	wipe = function(t) for key in pairs(t) do t[key] = nil end return t end,
	RawSettings = { Filters = setmetatable({}, { __index = CLASS_DEFAULTS }) },
	StoredSettings = { "Thing:Mounts", "AccountMode" },
}, { __index = _G })
local settingsSource, filtersSource, startSource = read("/src/Settings/Settings.lua"), read("/src/Settings/Pages/General - Filters.lua"), read("/src/Settings/Pages/Start.lua")
local code = section(settingsSource, "local RawFilters\n", "settings.GetRawSettings = ")
	.. section(settingsSource, "settings.SetAccountMode = ", "settings.ToggleAccountMode = ")
	.. section(filtersSource, "local AllFilters = {}", "app.EquipmentFilters = {")
	.. section(startSource, "local function HasStoredSettings()", "-- Whether everything a preset decides")
	.. "\nreturn ApplyPreset, RestoreSettings\n"
local chunk = assert(loadstring(code, "@presets"))
local ApplyPreset, RestoreSettings = setfenv(chunk, env)()

local checks = 0
local function filters(name, expected)
	for filterID = 1, 113 do
		local enabled = expected == "all" or (type(expected) == "table" and expected[filterID]) or false
		assert((settings:GetFilter(filterID) or false) == enabled, name .. ": filter " .. filterID)
	end
	checks = checks + 1
end
local function setup(useDefaults)
	for key in pairs(general) do general[key] = nil end
	general.PresetRestore = {}
	general["Profile:DefaultFilters"] = useDefaults
	general["Profile:Filters"] = { [7] = true, [5] = false }
	general["Thing:Mounts"] = false
	app.HandleEvent("Settings.OnApplyProfile")
end
-- Switches a mode on and off again
local function toggle(key)
	general[key] = true
	app.HandleEvent("Settings.UpdateFilters")
	general[key] = false
	app.HandleEvent("Settings.UpdateFilters")
end
local insane = { on = { "Thing:Mounts" }, filters = "all" }
local solo = { accountMode = false, filters = "reset" }

setup(false)
filters("own filters", { [7] = true })
ApplyPreset(insane)
filters("preset applied", "all")
toggle("DebugMode")
filters("after Debug Mode", "all")
toggle("AccountMode")
filters("after Account Mode", "all")
app.HandleEvent("Settings.OnApplyProfile")
filters("after a login", "all")
ApplyPreset(solo)
filters("solo preset", CLASS_DEFAULTS)
toggle("DebugMode")
filters("solo preset after Debug Mode", CLASS_DEFAULTS)
RestoreSettings()
filters("restored", { [7] = true })
toggle("DebugMode")
filters("restored after Debug Mode", { [7] = true })
assert(general["Thing:Mounts"] == false and next(general.PresetRestore) == nil, "the other settings are restored too")

-- Stored by an older version, which kept the filters by their ID and didn't change those of the profile
setup(false)
general.PresetRestore = { ["Thing:Mounts"] = false, [7] = true }
RestoreSettings()
filters("restored from an older version", { [7] = true })

-- The class defaults decide: the profile's own filters aren't changed by a preset
setup(true)
ApplyPreset(insane)
general["Profile:DefaultFilters"] = false
app.HandleEvent("Settings.UpdateFilters")
filters("own filters kept", { [7] = true })
print("preset-filters: " .. checks + 1 .. " checks passed")
