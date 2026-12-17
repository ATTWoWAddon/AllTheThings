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
	-- The spell class binds these APIs even for knowledge-only tests.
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
-- Register the real spell class without the UI or ATT's class registry.
local function loadSpells(app, env)
	app.L = { SPELL_NAME_TO_SPELL_ID = {} }
	app.MetaTable = { AutoTable = { __index = function(t, k) t[k] = {} return t[k] end } }
	app.Modules = { RetrievingData = { IsRetrieving = function(s) return not s or s == "" end } }
	app.CreateCache, app.CreateClass, app.ExtendClass = noop, noop, noop
	app.AddEventHandler, app.AddEventRegistration = noop, noop
	-- Run the registered slice callbacks synchronously to inspect the resulting cache.
	app.CreateSlicedHandler = function(start, each, finish)
		app.refresh = function()
			for id, groups in pairs(start()) do each(id, groups) end
			finish()
		end
	end
	app.IsQuestFlaggedCompleted = function(id) return id == 66444 end
	loadModule("src/Classes/Spell.lua", env, app)
end

do
	local known, calls = nil, 0
	local env = {
		Enum = { SpellBookSpellBank = banks },
		IsPlayerSpell = rejectLegacy, IsSpellKnown = rejectLegacy, IsSpellKnownOrOverridesKnown = rejectLegacy,
		C_SpellBook = {
			IsSpellKnown = function(id, bank)
				calls = calls + 1
				return id == known and bank == banks.Player or id == 12 and bank == banks.Pet
			end,
			IsSpellInSpellBook = function(id, bank, overrides)
				assert(overrides == true)
				return id == 13 and bank == banks.Player or id == 14 and bank == banks.Pet
			end,
		},
	}
	local app = initialize(16002, env)
	loadSpells(app, env)
	known = 11
	assert(app.WOWAPI.IsPlayerSpell(11) and not app.WOWAPI.IsPlayerSpell(12))
	calls = 0
	assert(app.IsSpellKnownHelper(11) and calls == 1, "do not query player knowledge twice")
	assert(app.IsSpellKnownHelper(12))
	assert(app.IsSpellKnownHelper(13) and app.IsSpellKnownHelper(14))
	assert(app.IsSpellKnownHelper(390631) and app.IsSpellKnownHelper(99) == nil)

	-- The Parser expands this one callback for four mutually exclusive mounts.
	local file = assert(io.open(root .. "/.contrib/.db/standard/02 - Outdoor Zones/06 Pandaria/Vale of Eternal Blossoms.lua"))
	local source = assert(file:read("*a"):match("local PHOENIX_MOUNT_ONUPDATE = %[%[(.-)%]%]"))
	file:close()
	env._ = app
	local update = setfenv(assert(loadstring("return " .. source)), env)()
	local item = { collectible = true, itemID = 90710 }
	calls, known = 0, nil
	update(item)
	assert(calls == 4 and item.collectible)
	for spellID, itemID in pairs({ [132117] = 90710, [128552] = 89154, [132118] = 90711, [132119] = 90712 }) do
		known, item = spellID, { collectible = true, itemID = itemID }
		update(item)
		assert(item.collectible)
		item.itemID = 0
		update(item)
		assert(not item.collectible)
	end
end

-- Diplomacy affects both turn-in counts and quest tooltips on clients where Humans know it.
do
	local function checkReputation(build, env, race, expected)
		local app = initialize(build, env)
		app.RaceIndex, app.RaceDB, app.Modules = race, { ID = {} }, {}
		app.GetCollectionIcon = function() return "" end
		loadModule("src/Modules/FactionData.lua", env, app)
		local faction = app.Modules.FactionData
		local quest = { text = "Turn-in" }
		local amount, remaining = faction.CalculateRemainingTurnIns(0, 100, 1100)
		assert(amount == expected and remaining == 1100 / expected)
		assert(faction.AddQuestTooltipWithReputation({}, nil, quest, 100) == expected)
		assert(faction.AddQuestsTooltipWithReputation({}, "Quests", { quest }, 100) == expected)
	end
	local modern = {
		Enum = { SpellBookSpellBank = banks },
		C_SpellBook = { IsSpellKnown = function(id, bank)
			assert(id == 20599 and bank == banks.Player)
			return true
		end },
	}
	checkReputation(16002, modern, 1, 110)
	-- Enabling Blizzard's legacy shims must not change the selected spell bank.
	modern.IsPlayerSpell = rejectLegacy
	checkReputation(16002, modern, 1, 110)
	checkReputation(16002, modern, 2, 100)
	checkReputation(11509, { IsPlayerSpell = function(id) return id == 20599 end }, 1, 110)
	checkReputation(11509, { IsPlayerSpell = function() return false end }, 1, 100)
	checkReputation(11509, {}, 1, 100)
end

do
	local env = {
		IsPlayerSpell = function(id) return id == 1 end,
		IsSpellKnown = function(id, pet) return id == 2 and not pet or id == 3 and pet end,
		IsSpellKnownOrOverridesKnown = function(id, pet)
			return id == 4 and not pet or id == 5 and pet
		end,
	}
	local app = initialize(11509, env)
	loadSpells(app, env)
	for id = 1, 5 do assert(app.IsSpellKnownHelper(id) == true) end
	assert(app.IsSpellKnownHelper(6) == nil)
	assert(initialize(11509, {}).WOWAPI.IsPlayerSpell(1) == false)
end

do
	local function count() return 3 end
	local book = {GetNumSpellBookSkillLines = count, GetSpellBookSkillLineInfo = noop, GetSpellBookItemInfo = noop}
	local env = {C_SpellBook = book, Enum = {SpellBookSpellBank = banks}, GetNumSpellTabs = rejectLegacy}
	assert(initialize(16001, env).WOWAPI.GetNumSpellTabs() == 3)
	book.GetSpellBookItemInfo = nil
	env.GetNumSpellTabs = function() return 2 end
	assert(initialize(11509, env).WOWAPI.GetNumSpellTabs() == 2, "require a matching slot reader")
	env.GetNumSpellTabs = nil
	assert(initialize(16002, env).WOWAPI.GetNumSpellTabs == false)
end
do
	local function line(index)
		if index == 1 then
			return {name = "Class", iconID = 99, itemIndexOffset = 7, numSpellBookItems = 3,
				isGuild = false, offSpecID = 5, shouldHide = false, specID = 22}
		end
	end
	local book = {GetNumSpellBookSkillLines = noop, GetSpellBookSkillLineInfo = line, GetSpellBookItemInfo = noop}
	local env = {C_SpellBook = book, Enum = {SpellBookSpellBank = banks}, GetSpellTabInfo = rejectLegacy}
	local api = initialize(16002, env).WOWAPI
	local name, icon, offset, count, guild, offspec, hidden, spec = api.GetSpellTabInfo(1)
	assert(name == "Class" and icon == 99 and offset == 7 and count == 3)
	assert(guild == false and offspec == 5 and hidden == false and spec == 22)
	assert(api.GetSpellTabInfo(2) == nil)
	book.GetNumSpellBookSkillLines = nil
	env.GetSpellTabInfo = function() return "Legacy", nil, 10, 4 end
	assert(initialize(11509, env).WOWAPI.GetSpellTabInfo == env.GetSpellTabInfo)
	assert(initialize(16001, {}).WOWAPI.GetSpellTabInfo == false)
end
print("PASS spell knowledge and spellbook lines")
