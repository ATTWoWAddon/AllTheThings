-- Run with Lua 5.1 from the repository root: lua5.1 tests/soundpack-migration.lua [repository-root]
-- Verifies the OneTimeFix in lib/Refresh.lua which moves the account-wide enabled Sound Packs (EnabledSoundPacks, or
-- the older CurrentSoundPack) into each Profile's 'Audio:EnabledSoundPacks' setting.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = (arg and arg[1]) or "."
local MIGRATION = "MoveSoundPacksToProfiles"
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
local function same(list, expected)
	if type(list) ~= "table" or #list ~= #expected then return false end
	for i=1,#expected do if list[i] ~= expected[i] then return false end end
	return true
end

-- Several enabled Sound Packs are copied into every Profile, each with its own list
run({ EnabledSoundPacks = { Default = true, Classic = true }, CurrentSoundPack = "Classic" }, {
	Profiles = { A = {}, B = { General = { ["Audio:EnabledSoundPacks"] = { "Retail" } } } },
})
local profiles = _G.AllTheThingsProfiles.Profiles
local a = profiles.A.General["Audio:EnabledSoundPacks"]
check("enabled Sound Packs are copied, sorted", same(a, { "Classic", "Default" }))
check("a Profile which already has Sound Packs keeps them", same(profiles.B.General["Audio:EnabledSoundPacks"], { "Retail" }))
check("the account-wide values are removed",
	_G.AllTheThingsSavedVariables.EnabledSoundPacks == nil and _G.AllTheThingsSavedVariables.CurrentSoundPack == nil)

-- Profiles don't share one list
run({ EnabledSoundPacks = { Classic = true } }, { Profiles = { A = {}, B = {} } })
profiles = _G.AllTheThingsProfiles.Profiles
check("each Profile gets its own list", profiles.A.General["Audio:EnabledSoundPacks"] ~= profiles.B.General["Audio:EnabledSoundPacks"])

-- The older single Sound Pack is used when there's no list
run({ CurrentSoundPack = "Classic" }, nil, {})
check("CurrentSoundPack is copied without Profiles", same(_G.AllTheThingsSettings.General["Audio:EnabledSoundPacks"], { "Classic" }))

-- Only the Default Sound Pack is the default, so nothing is saved
run({ EnabledSoundPacks = { Default = true } }, { Profiles = { A = {} } })
check("the default saves nothing", _G.AllTheThingsProfiles.Profiles.A.General == nil)
check("the default account-wide value is still removed", _G.AllTheThingsSavedVariables.EnabledSoundPacks == nil)

-- A new user has nothing to move
run(nil, nil, nil)
check("a new user is left alone", _G.AllTheThingsSavedVariables == nil)

print("soundpack-migration: " .. tests .. " assertions passed")
