-- Run from the repository root with lua5.1 tests/wow-api-spells.lua
assert(_VERSION == "Lua 5.1")
local root = arg[1] or "."
local function loadModule(path, env, app)
	setfenv(assert(loadfile(root .. "/" .. path)), env)("AllTheThings", app)
end
local function noop() end
local function rejectLegacy() error("Unexpected legacy spell call") end
local function initialize(build, env)
	setmetatable(env, { __index = _G })
	env._G = env
	env.GetBuildInfo = function() return nil, nil, nil, build end
	-- The spell class binds these display APIs even for knowledge-only tests.
	env.GetSpellLink, env.GetSpellTexture = noop, noop
	env.C_Spell = env.C_Spell or {}
	env.C_Spell.GetSpellName = env.C_Spell.GetSpellName or noop
	local app = { print = noop }
	loadModule("src/WoW API Wrappers.lua", env, app)
	return app
end

-- Distinct test banks expose code which assumes a fixed numeric enum.
local banks = { Player = 8, Pet = 9 }
do
	local modern = initialize(16002, {
		Enum = {SpellBookSpellBank = banks},
		C_SpellBook = {IsSpellKnown = function(id, bank) return id == bank end},
		IsSpellKnown = rejectLegacy,
	}).WOWAPI
	assert(modern.IsSpellKnown(8) and modern.IsSpellKnown(8, false))
	assert(modern.IsSpellKnown(9, true) and modern.IsSpellKnown(9, banks.Pet))
	assert(not modern.IsSpellKnown(9))
	local legacy = initialize(11509, {
		IsSpellKnown = function(id, pet)
			assert(type(pet) == "boolean")
			return pet == (id == 9)
		end,
	}).WOWAPI
	assert(legacy.IsSpellKnown(8) and legacy.IsSpellKnown(8, 0))
	assert(legacy.IsSpellKnown(9, true) and legacy.IsSpellKnown(9, 1))
	assert(not legacy.IsSpellKnown(9, 0))
end
do
	local modern = initialize(16001, {
		Enum = {SpellBookSpellBank = banks},
		C_SpellBook = {IsSpellInSpellBook = function(id, bank, overrides)
			assert(overrides == true)
			return id == bank
		end},
		IsSpellKnownOrOverridesKnown = rejectLegacy,
	}).WOWAPI
	assert(modern.IsSpellKnownOrOverridesKnown(8))
	assert(modern.IsSpellKnownOrOverridesKnown(9, true))
	assert(not modern.IsSpellKnownOrOverridesKnown(9, banks.Player))
	local legacy = initialize(11509, {
		IsSpellKnownOrOverridesKnown = function(_, pet) return pet end,
	}).WOWAPI
	assert(legacy.IsSpellKnownOrOverridesKnown(1, 0) == false)
	assert(legacy.IsSpellKnownOrOverridesKnown(1, true) == true)
end
print("PASS spell knowledge, bank conversion and overrides")
