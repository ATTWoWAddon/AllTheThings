-- Run with Lua 5.1 from the repository root: lua5.1 tests/sound-type-migration.lua [repository-root]
-- Verifies the OneTimeFix in lib/Refresh.lua which copies the removed Celebrate, Warn:Removed and PlayDeathSound
-- settings onto the per-type sound toggles (MutedSoundTypes), without overriding toggles the user already set.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = (arg and arg[1]) or "."
local MIGRATION = "ConvertSoundSettingsToSoundTypes"
local tests = 0
local function check(name, condition)
	if not condition then error("FAILED: " .. name, 2) end
	tests = tests + 1
end

local function run(savedVariables, profiles, settings, guid)
	_G.AllTheThingsSavedVariables = savedVariables
	_G.AllTheThingsProfiles = profiles
	_G.AllTheThingsSettings = settings
	-- only run this fix
	local applied = {}
	local accountWideData = { OneTimeFixes = applied }
	local handlers = {}
	local app = {
		IsRetail = false,
		GUID = guid or "Player-1",
		EmptyFunction = function() end,
		print = function() end,
		AddEventHandler = function(event, callback)
			handlers[event] = handlers[event] or {}
			handlers[event][#handlers[event] + 1] = callback
		end,
	}
	local chunk = assert(loadfile(root .. "/lib/Refresh.lua"))
	-- mark every other fix as applied by reading the fix names from the file
	local source = assert(io.open(root .. "/lib/Refresh.lua", "rb")):read("*a")
	for name in source:gmatch("OneTimeFixFunctions%.([%w_]+)%s*=") do
		if name ~= MIGRATION then applied[name] = 1 end
	end
	chunk("AllTheThings", app)
	for _,callback in ipairs(handlers.OnSavedVariablesAvailable or {}) do
		callback(nil, accountWideData, nil)
	end
	return _G.AllTheThingsSavedVariables
end

-- The character's Profile turned celebrations and removal warnings off, and the death sound on
local saved = run({}, {
	Profiles = {
		Default = { Tooltips = { Celebrate = true, PlayDeathSound = false } },
		Quiet = { Tooltips = { Celebrate = false, ["Warn:Removed"] = false, PlayDeathSound = true } },
	},
	Assignments = { ["Player-1"] = "Quiet" },
})
local muted = saved.MutedSoundTypes
check("Celebrate off mutes the collection sounds", muted.COMPLETE == true and muted.FANFARE == true and muted.MOUNTFANFARE == true)
check("Warn:Removed off mutes the removal sound", muted.REMOVE == true)
check("PlayDeathSound on unmutes Death", muted.DEATH == false)
check("other sound types keep their defaults", muted.RAREFIND == nil and muted.REPORT == nil)
local profiles = _G.AllTheThingsProfiles.Profiles
check("the old settings are removed from every Profile",
	profiles.Quiet.Tooltips.Celebrate == nil and profiles.Quiet.Tooltips["Warn:Removed"] == nil
	and profiles.Quiet.Tooltips.PlayDeathSound == nil and profiles.Default.Tooltips.Celebrate == nil)

-- Sound types the user already set keep their values
saved = run({ MutedSoundTypes = { COMPLETE = false, DEATH = true } }, {
	Profiles = { Default = { Tooltips = { Celebrate = false, PlayDeathSound = true } } },
})
muted = saved.MutedSoundTypes
check("an existing sound type value is kept", muted.COMPLETE == false and muted.DEATH == true)
check("sound types without a value still get the old setting", muted.FANFARE == true and muted.MOUNTFANFARE == true)

-- Default values of the old settings match the defaults of the sound types, so nothing is saved
saved = run({}, { Profiles = { Default = { Tooltips = { Celebrate = true, ["Warn:Removed"] = true, PlayDeathSound = false } } } })
check("default old settings save no sound types", saved.MutedSoundTypes == nil)

-- Without Profiles, the plain settings are used
saved = run(nil, nil, { Tooltips = { ["Warn:Removed"] = false } })
check("settings without Profiles are converted", saved and saved.MutedSoundTypes and saved.MutedSoundTypes.REMOVE == true)
check("the old setting is removed from the plain settings", _G.AllTheThingsSettings.Tooltips["Warn:Removed"] == nil)

-- A new user has nothing to convert
saved = run(nil, nil, nil)
check("a new user is left alone", saved == nil)

print("sound-type-migration: " .. tests .. " assertions passed")
