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
			local ids, isArray = start()
			assert(isArray)
			for index, id in ipairs(ids) do each(index, id) end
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
-- Give the refresh a complete rank history while the book only shows some ranks.
local function refresh(build, env)
	local app = initialize(build, env)
	loadSpells(app, env)
	app.IsCached, app.IsAccountCached = noop, noop
	app.SkillDB = {SkillToSpell = {}, SpecializationSpells = {}}
	-- Exercise both cache layouts, a list of records and a single unwrapped record.
	local groups = {[101] = {{rank = 1}}, [102] = {{rank = 2}}, [103] = {{rank = 3}}}
	local lone = {[104] = {rank = 1}, [105] = {rank = 2}, [106] = {}}
	app.GetCachedFieldIDList = function(field)
		assert(field == "spellID")
		return {101, 102, 103, 104, 105, 106}
	end
	app.GetRawFieldThings = function(field, id)
		assert(field == "spellID")
		return groups[id], lone[id]
	end
	local saved
	app.SetBatchCached = function(_, batch, value) if value then saved = batch end end
	app.refresh()
	return saved, app
end
local names = {[101] = "杖擊", [102] = "杖擊", [103] = "杖擊", [104] = "急救", [105] = "急救", [106] = "跳躍"}
local function spellName(id) return names[id] end
do
	for _, build in ipairs({11509, 20506, 38002, 50504}) do
		local env = {
			GetNumSpellTabs = function() return 2 end,
			GetSpellTabInfo = function(i) if i == 2 then return "Class", nil, 3, 6 end end,
			GetSpellInfo = rejectLegacy,
			C_Spell = {GetSpellName = spellName},
			GetSpellBookItemName = function(slot, book)
				assert(book == "spell" and slot > 3 and slot <= 9)
				if slot == 4 then return names[102], "等級 2", 102 end
				if slot == 5 then return names[105], "中級", 105 end
				if slot == 6 then return "Flyout" end
				if slot == 7 then return "", nil, 103 end
				if slot == 8 then return "Flyout", nil, 0 end
				return names[106], "", 106
			end,
		}
		local saved, app = refresh(build, env)
		assert(not saved[0] and not app.SpellNameToSpellID[""], "ignore empty slots and invalid spell IDs")
		assert(saved[101] and saved[102] and not saved[103] and saved[104] and saved[105] and saved[106])
		assert(app.SpellNameToSpellID["杖擊"] == 102 and app.SpellNameToSpellID["急救"] == 105)
		assert(app.WOWAPI.GetSpellBookItemName == env.GetSpellBookItemName)
	end
end
do
	local env = {
		Enum = {SpellBookSpellBank = banks, SpellBookItemType = {Spell = 1, FutureSpell = 2, Flyout = 4}},
		C_Spell = {GetSpellName = spellName},
		C_SpellBook = {
			GetNumSpellBookSkillLines = function() return 2 end,
			GetSpellBookSkillLineInfo = function(i)
				if i == 2 then return {itemIndexOffset = 10, numSpellBookItems = 7} end
			end,
			GetSpellBookItemInfo = function(slot, bank)
				if bank == banks.Pet then return {name = "寵物", subName = "等級 1", spellID = 501} end
				assert(bank == banks.Player and slot >= 11 and slot <= 17)
				if slot == 11 then return {name = "Flyout", itemType = 4} end
				if slot == 12 then return {name = names[102], spellID = 102, subName = "等級 2"} end
				if slot == 13 then return {name = names[103], spellID = 103, isOffSpec = true} end
				if slot == 15 then return {name = names[105], spellID = 105, subName = "中級"} end
				if slot == 16 then return {name = names[103], spellID = 103, itemType = 2} end
				if slot == 17 then return {name = names[106], spellID = 106, subName = "等級 4"} end
			end,
		},
		GetSpellInfo = rejectLegacy, GetSpellBookItemName = rejectLegacy,
	}
	for _, build in ipairs({16001, 16002}) do
		local saved, app = refresh(build, env)
		assert(saved[101] and saved[102] and not saved[103], "skip off-spec and future spells")
		assert(saved[104] and saved[105] and saved[106], "include database and localized ranks")
		local name, rank, id = app.WOWAPI.GetSpellBookItemName(1, "pet")
		assert(name == "寵物" and rank == "等級 1" and id == 501)
	end
	env.C_SpellBook.GetNumSpellBookSkillLines = nil
	local saved = refresh(16002, env)
	assert(not next(saved), "a partial book must not mix slot providers")
end
do
	-- Read the real automatic-header data. A cached bare name would prevent a
	-- subsequent lookup from displaying the localized profession tier.
	local cached, text = false, ""
	local function header(spells, legacy)
		local env = { C_Spell = spells, GetSpellInfo = legacy }
		local app = initialize(16002, env)
		app.Modules = { RetrievingData = {} }
		app.CreateCache, app.CreateClass = noop, noop
		loadModule("src/Classes/Header.lua", env, app)
		return function() return app.GetAutomaticHeaderData(105, "sr").name end
	end
	local function name() return "急救" end
	local read = header({
		GetSpellName = name,
		GetSpellSubtext = function() return text end,
		IsSpellDataCached = function(id) assert(id == 105) return cached end,
	})
	assert(read() == nil, "uncached empty subtext must allow a retry")
	cached, text = true, " 中級 "
	assert(read() == "急救 (中級)")
	text = ""
	assert(read() == "急救", "cached empty subtext is an unranked spell")
	assert(header({ GetSpellName = name })() == "急救", "client lacks subtext")
	assert(header({ GetSpellName = name }, function() return "急救", "中級" end)() == "急救 (中級)")
end

local function rankedSpells()
	local subtext = {[101] = "等級 1", [102] = "等級 2", [104] = "初級", [105] = "中級"}
	return {C_Spell = {
		GetSpellName = spellName,
		GetSpellSubtext = function(id) return subtext[id] end,
		GetSpellIDForSpellIdentifier = function(identifier)
			if identifier == "杖擊(等級 1)" then return 101 end
			if identifier == "急救(中級)" then return 105 end
			-- A bare-name override can yield a plausible ID with the wrong rank.
			return 102
		end,
	}}
end
do
	local env = rankedSpells()
	local api = initialize(16002, env).WOWAPI
	assert(api.GetSpellIDForNameAndRank("杖擊", "等級 1") == 101)
	assert(api.GetSpellIDForNameAndRank("急救", "中級") == 105)
	assert(not api.GetSpellIDForNameAndRank("杖擊", "等級 9"))
	assert(not api.GetSpellIDForNameAndRank("別名", "等級 2"))
	assert(not api.GetSpellIDForNameAndRank("急救", ""))
	env.C_Spell.GetSpellSubtext = noop
	assert(not api.GetSpellIDForNameAndRank("急救", "中級"), "do not guess an uncached rank")
	local function legacy(name, rank)
		assert(name == "急救" and rank)
		return name, "初級", nil, nil, nil, nil, 104
	end
	for _, client in ipairs({{}, rankedSpells()}) do
		client.GetSpellInfo = legacy
		local resolve = initialize(11509, client).WOWAPI.GetSpellIDForNameAndRank
		assert(resolve("急救", "初級") == 104)
		assert(not resolve("急救", "大師級"))
	end
end

do
	-- Real Classic recipe caching, including the reagent-to-recipe index.
	local env = rankedSpells()
	env.AllTheThingsAD = {}
	env.GetItemInfoInstant = function(link) return tonumber(link) end
	env.CraftFrame = { IsVisible = function() return true end }
	env.GetCraftDisplaySkillLine = function() return "急救" end
	env.GetNumCrafts = function() return 6 end
	env.GetCraftInfo = function(index)
		if index == 1 then return "急救", "中級", "easy" end
		if index == 2 then return "杖擊", "等級 9", "none" end
		if index == 3 then return "別名", "特殊", "none" end
		if index == 4 then return "無等級", nil, "none" end
		if index == 5 then return nil, "中級", "easy" end
		return "零等級", "", "none"
	end
	env.GameTooltip = { SetCraftSpell = noop }
	env.ATTCNPCHarvester = { GetItem = function() return nil, "800" end }
	env.GetCraftNumReagents = function() return 1 end
	env.GetCraftReagentItemLink = function() return "801" end
	env.GetCraftReagentInfo = function() return nil, nil, 3 end
	local app = initialize(11509, env)
	app.L, app.CurrentCharacter = {}, { Spells = {} }
	app.SpellNameToSpellID = { ["急救"] = 104, ["杖擊"] = 102, ["別名 (特殊)"] = 44153, ["無等級"] = 77, ["零等級"] = 78 }
	app.SkillDB = { SkillToSpell = {} }
	app.GetFieldContainer = function() return {} end
	app.SetThingCollected = function(_, id) app.CurrentCharacter.Spells[id] = true end
	app.AddEventHandler, app.CreateRawText = noop, noop
	local window = { SetMovable = noop, SetClampedToScreen = noop, AddEventHandler = noop,
		SetData = noop, RegisterEvent = noop }
	app.CreateWindow = function(_, _, definition) definition.OnInit(window, {}) end
	loadModule("src/UI/Windows/Tradeskills.lua", env, app)
	window:CacheRecipes()
	local known = app.CurrentCharacter.Spells
	assert(known[105] and not known[104] and not known[102])
	assert(known[44155] and known[77] and known[78], "craft alias and correction, unranked craft")
	local reagent = env.AllTheThingsAD.Reagents[801]
	assert(reagent[1][105] == 3 and reagent[2][800] == 3)
end

print("PASS spell knowledge, spellbooks, localized rank matching and craft caches")
