-- Run with Lua 5.1 from the repository root: lua5.1 tests/sound-type-migration.lua [repository-root]
-- Verifies the OneTimeFix in lib/Refresh.lua which copies the removed Celebrate, Warn:Removed and PlayDeathSound
-- settings (and the short-lived account-wide MutedSoundTypes) onto each Profile's 'Audio:<TYPE>' settings, without
-- overriding values a Profile already has.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = (arg and arg[1]) or "."
local MIGRATION = "ConvertSoundSettingsToProfiles"
local tests = 0
local function check(name, condition)
	if not condition then error("FAILED: " .. name, 2) end
	tests = tests + 1
end

local function run(savedVariables, profiles, settings)
	_G.AllTheThingsSavedVariables = savedVariables
	_G.AllTheThingsProfiles = profiles
	_G.AllTheThingsSettings = settings
	-- only run this fix: every other fix found in the file is marked as applied
	local applied = {}
	local source = assert(io.open(root .. "/lib/Refresh.lua", "rb")):read("*a")
	for name in source:gmatch("OneTimeFixFunctions%.([%w_]+)%s*=") do
		if name ~= MIGRATION then applied[name] = 1 end
	end
	check("the fix exists", source:find("OneTimeFixFunctions." .. MIGRATION, 1, true) ~= nil)
	local handlers = {}
	local app = {
		IsRetail = false,
		GUID = "Player-1",
		EmptyFunction = function() end,
		print = function() end,
		AddEventHandler = function(event, callback)
			handlers[event] = handlers[event] or {}
			handlers[event][#handlers[event] + 1] = callback
		end,
	}
	assert(loadfile(root .. "/lib/Refresh.lua"))("AllTheThings", app)
	for _,callback in ipairs(handlers.OnSavedVariablesAvailable or {}) do
		callback(nil, { OneTimeFixes = applied }, nil)
	end
end

-- Each Profile keeps its own choices
run({}, {
	Profiles = {
		Loud = { Tooltips = { Celebrate = true, PlayDeathSound = true } },
		Quiet = { Tooltips = { Celebrate = false, ["Warn:Removed"] = false, PlayDeathSound = false } },
		Untouched = { Tooltips = {} },
	},
})
local profiles = _G.AllTheThingsProfiles.Profiles
local quiet, loud = profiles.Quiet.General, profiles.Loud.General
check("Celebrate off turns the collection sounds off in that Profile",
	quiet["Audio:COMPLETE"] == false and quiet["Audio:FANFARE"] == false and quiet["Audio:MOUNTFANFARE"] == false)
check("Warn:Removed off turns the removal sound off in that Profile", quiet["Audio:REMOVE"] == false)
check("PlayDeathSound off keeps Death at its default", quiet["Audio:DEATH"] == nil)
check("PlayDeathSound on turns Death on in that Profile", loud["Audio:DEATH"] == true)
check("defaults save nothing", loud["Audio:COMPLETE"] == nil and loud["Audio:REMOVE"] == nil)
check("a Profile without old values gets no General settings", profiles.Untouched.General == nil)
check("the old settings are removed from every Profile",
	profiles.Quiet.Tooltips.Celebrate == nil and profiles.Quiet.Tooltips["Warn:Removed"] == nil
	and profiles.Quiet.Tooltips.PlayDeathSound == nil and profiles.Loud.Tooltips.PlayDeathSound == nil)

-- Values a Profile already has are kept
run({}, { Profiles = { Default = {
	Tooltips = { Celebrate = false, PlayDeathSound = true },
	General = { ["Audio:COMPLETE"] = true, ["Audio:DEATH"] = false },
} } })
local general = _G.AllTheThingsProfiles.Profiles.Default.General
check("existing Profile values are kept", general["Audio:COMPLETE"] == true and general["Audio:DEATH"] == false)
check("other types still get the old setting", general["Audio:FANFARE"] == false)

-- The short-lived account-wide toggles are copied into every Profile, then removed
run({ MutedSoundTypes = { RAREFIND = true, DEATH = false } }, {
	Profiles = { A = { Tooltips = {} }, B = { Tooltips = { PlayDeathSound = false } } },
})
profiles = _G.AllTheThingsProfiles.Profiles
check("account-wide muted types are copied into each Profile",
	profiles.A.General["Audio:RAREFIND"] == false and profiles.B.General["Audio:RAREFIND"] == false)
check("an account-wide unmuted Death is copied", profiles.A.General["Audio:DEATH"] == true)
check("MutedSoundTypes is removed", _G.AllTheThingsSavedVariables.MutedSoundTypes == nil)

-- Without Profiles, the plain settings are converted
run(nil, nil, { Tooltips = { ["Warn:Removed"] = false } })
check("settings without Profiles are converted", _G.AllTheThingsSettings.General["Audio:REMOVE"] == false)
check("the old setting is removed from the plain settings", _G.AllTheThingsSettings.Tooltips["Warn:Removed"] == nil)

-- A new user has nothing to convert
run(nil, nil, nil)
check("a new user is left alone", _G.AllTheThingsSavedVariables == nil and _G.AllTheThingsSettings == nil)

print("sound-type-migration: " .. tests .. " assertions passed")
