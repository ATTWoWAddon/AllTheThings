-- Run from the repository root with lua5.1 tests/encounter-journal-ids.lua .
-- Check independent journal and battle IDs before ATT chooses an object class.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."

-- Supply the same region and season inputs as the instance tests. Keep groups
-- intact so each boss can be checked under its original instance and difficulty.
Enum = { FlightPathFaction = { Horde = 2 } }
GetCVar = function() return "US" end
local function identity(t) return t end
local function fields(_, data)
	return type(data) == "table" and data or {}
end

-- A false expectation means that no single battle applies to this declaration.
-- Use the enclosing difficulty to distinguish bosses with a shared ATT key.
local function checkBattle(node, expected, label)
	if expected == false then expected = nil end
	assert(node.dungeonEncounterID == expected,
		label .. " expected battle " .. tostring(expected) .. ", got " .. tostring(node.dungeonEncounterID))
end

-- Deadmines uses the ATT key as the Normal journal ID. Cataclysm and
-- Mists share both IDs across difficulties. Retail splits them in 11.0.5.
local deadmines = {
	[89] = { shared = 1064, normal = 2976, heroic = 2981, heroicJournal = 2624 },
	[90] = { shared = 1065, normal = 2977, heroic = 2982, heroicJournal = 2623 },
	[91] = { shared = 1063, normal = 2975, heroic = 2980, heroicJournal = 2622 },
	[92] = { shared = 1062, normal = 2974, heroic = 2979, heroicJournal = 2621 },
	[93] = { shared = 1060, normal = 2973, heroic = 2978, heroicJournal = 2620 },
}
local function checkDeadmines(data, file, split)
	assert(data.gameMapID == 36 and data.journalInstanceID == 63, file .. " wrong Deadmines instance")
	local versions = { [1] = {}, [2] = {} }
	for _, group in ipairs(data.g) do
		local bosses = versions[group.difficultyID]
		if bosses then
			for _, child in ipairs(group.g or group) do
				local key = child.encounterID
				if deadmines[key] then
					assert(not bosses[key], file .. " duplicate Deadmines boss " .. key)
					bosses[key] = child
				end
			end
		end
	end
	for difficulty, bosses in pairs(versions) do
		for key, ids in pairs(deadmines) do
			local label = file .. " e(" .. key .. ") difficulty " .. difficulty
			local boss = assert(bosses[key], label .. " missing")
			local journal = split and difficulty == 2 and ids.heroicJournal or key
			local battle = difficulty == 2 and ids.heroic or ids.normal
			assert(boss.journalEncounterID == journal, label .. " expected journal entry " .. journal)
			checkBattle(boss, split and battle or ids.shared, label)
		end
	end
end

-- Every old raid key is reused in the dungeon. In particular, 191 is Zul'jin
-- in the raid but Daakara in the guide. Only the dungeon can inherit a row.
local function checkZulAman(data, file)
	local found = {}
	local battles = { [186] = 1189, [187] = 1190, [188] = 1191, [189] = 1192, [190] = 1193, [191] = 1194 }
	local function visit(node)
		local id = node.encounterID
		if id and id >= 186 and id <= 191 then
			local expected
			if not data.rwp then expected = id end
			assert(node.journalEncounterID == expected, file .. " mixed up Zul'Aman boss " .. id)
			checkBattle(node, expected and battles[id], file .. " Zul'Aman " .. id)
			found[id] = true
		end
		for _, child in ipairs(node.g or node) do visit(child) end
	end
	visit(data)
	for id = 186, 191 do assert(found[id], file .. " lost Zul'Aman boss " .. id) end
end

-- No expectations means the client has no journal. A false value requires
-- a specific ATT key to survive without an entry in an otherwise valid guide.
local function checkCategory(flavor, category, expected, battles, byDifficulty)
	local file = root .. "/db/" .. flavor .. "/Categories/" .. category .. ".lua"
	local seen, checked, tagged, assigned, raid, dungeon = {}, {}, 0, 0
	local retail = flavor == "Standard" or flavor == ".ptr" or flavor == ".beta"
	-- Timewalking puts difficulty 24 on the instance itself. Check its
	-- bosses just as we check the children of a regular difficulty group.
	-- Headers such as the Atal'ai Defenders can sit between a difficulty
	-- and its bosses. Stop at another difficulty, which checks its own tree.
	local function checkDifficulty(data, parentID)
		local id = data.difficultyID or parentID
		if not id or not byDifficulty then return end
		for _, child in ipairs(data.g or data) do
			local key = child.encounterID
			local variants = byDifficulty[key]
			if variants and variants[id] ~= nil then
				checkBattle(child, variants[id], file .. " e(" .. key .. ") difficulty " .. id)
				checked[key .. " difficulty " .. id] = true
			elseif not key and not child.difficultyID then
				checkDifficulty(child, id)
			end
		end
	end
	C_Seasons = { GetActiveSeason = function() return flavor == "VanillaSOD" and 2 or 1 end }
	local app = setmetatable({
		L = {}, Settings = {}, OnTooltipDB = {}, OnUpdateDB = {},
		OnInitDB = setmetatable({}, { __index = function() return identity end }),
		WOWAPI = { GetItemCount = function() return 0 end },
		ResolveQuestData = identity,
		AddEventHandler = function(_, build) build({}) end,
		-- Defense Protocol headers follow Heroic in the source. Their children
		-- must not use the last difficulty the helper happened to construct.
		CreateCustomHeader = function(id, data)
			data = fields(id, data)
			if id == -71 or id == -72 or id == -73 then
				for _, child in ipairs(data.g or data) do
					if child.encounterID == 583 or child.encounterID == 595 then
						checkBattle(child, false, file .. " Defense Protocol " .. id)
						checked.protocol = true
					end
				end
			end
			return data
		end,
		CreateDifficulty = function(id, data)
			data = fields(id, data)
			data.difficultyID = id
			checkDifficulty(data)
			return data
		end,
		CreateInstance = function(id, data)
			data = fields(id, data)
			checkDifficulty(data)
			if id == 63 and expected and category == "Instances" then
				checkDeadmines(data, file, retail)
				checked.deadmines = true
			elseif id == 77 and expected and category == "Instances" then
				checkZulAman(data, file)
				if data.rwp then raid = true else dungeon = true end
			end
			return data
		end,
		CreateEncounter = function(id, data)
			data = fields(id, data)
			data.encounterID = id
			local actual = data.journalEncounterID
			local label = file .. " e(" .. id .. ")"
			local battle = data.dungeonEncounterID
			if battle ~= nil then
				assert(type(battle) == "number" and battle > 0 and battle % 1 == 0, label .. " invalid battle")
				assigned = assigned + 1
			end
			if battles and battles[id] ~= nil then checkBattle(data, battles[id], label) end
			if not expected or expected[id] == false then
				assert(actual == nil, label .. " has no journal entry")
			elseif expected[id] then
				assert(actual == expected[id], label .. " expected journal entry " .. expected[id])
			elseif actual and actual ~= id then
				-- The instance check above verifies which difficulty owns each ID.
				local boss = retail and category == "Instances" and deadmines[id]
				assert(boss and actual == boss.heroicJournal, label .. " unexpected journal remap")
			end
			if actual then tagged = tagged + 1 end
			seen[id] = true
			return data
		end,
	}, { __index = function() return fields end })
	assert(loadfile(file))("ATT", app)
	assert(next(seen), file .. " did not load encounters")
	for id in pairs(expected or {}) do assert(seen[id], file .. " lost e(" .. id .. ")") end
	for id in pairs(battles or {}) do assert(seen[id], file .. " lost e(" .. id .. ")") end
	for key, variants in pairs(byDifficulty or {}) do
		for difficulty in pairs(variants) do
			assert(checked[key .. " difficulty " .. difficulty], file .. " lost e(" .. key .. ") difficulty " .. difficulty)
		end
	end
	if flavor == "Mists" then assert(checked.protocol, file .. " lost Defense Protocol cases") end
	if expected and category == "Instances" then
		assert(checked.deadmines, file .. " lost Deadmines")
		assert(raid and dungeon, file .. " must cover both versions of Zul'Aman")
	end
	-- Ordos uses bubbleDownSelf. Count all fields so copied IDs on loot or
	-- achievements are caught even when those constructors discard their data.
	local handle = assert(io.open(file, "r"))
	local source = handle:read("*a")
	handle:close()
	local _, written = source:gsub("journalEncounterID%s*=", "")
	local _, battleFields = source:gsub("dungeonEncounterID%s*=", "")
	assert(written == tagged, file .. " journal IDs must belong to encounters")
	assert(battleFields == assigned, file .. " battle IDs must belong to encounters")
end

-- The battle table exists independently of the journal. A key can even be
-- the battle ID in Scarlet Enclave or Forever while other keys differ.
checkCategory("Vanilla", "Instances", nil, { [901] = 2778, [1519] = 663, [9543] = 240 })
-- The three plays share a loot list, but each play and each apprentice
-- has its own battle. Only the SoD raid versions use the new raid IDs.
checkCategory("VanillaSOD", "Instances", nil, {
	[1519] = 663, [3185] = 3185, [3018] = 3018,
	[3144] = 3144, [3168] = 3168, [3169] = 3169,
	[3170] = 3170, [3171] = 3171, [3172] = 3172,
}, {
	[2694] = { [198] = 2694 }, [2925] = { [198] = 2925 },
	-- The 20-player group uses ATT difficulty 201. Its battle uses DB2 difficulty 215.
	[2952] = { [201] = 2952 }, [2954] = { [201] = 2954 }, [2959] = { [201] = 2959 },
})
checkCategory("TBC", "Instances", nil, { [191] = 1194, [542] = 1904, [901] = 443 })
checkCategory("Wrath", "Instances", nil, { [191] = 1194, [622] = 528, [1641] = 748 })
-- Forever groups several battles under 459 and 487. The three renamed
-- dungeon bosses have confirmed single battles. Barrow Deeps also has
-- separate NPC and chest keys for loot from the same battle.
checkCategory("Camelot", "Instances", nil, {
	[1084] = 1084, [3403] = 3403, [459] = false, [487] = false,
	[3301] = 3301, [3355] = 3355, [3495] = 3495,
	[3485] = 3485, [259906] = 3485, [3487] = 3487, [665113] = 3487,
})
-- Cataclysm has Grim Batol. Mists adds the faction-specific Nexus bosses,
-- Ribbly and Charlga. Garalon and Sha of Anger have battle rows even though
-- their Mists journal entries have no direct reference to those rows.
checkCategory("Cata", "Instances", {
	[131] = 131, [132] = 132, [133] = 133, [134] = 134,
	[617] = false, [833] = false, [901] = false, [1519] = false, [9543] = false,
}, {
	[118] = 1054, [119] = 1053, [194] = 1206, [195] = 1205, [283] = false,
})
checkCategory("Mists", "Instances", {
	[131] = 131, [132] = 132, [133] = 133, [134] = 134, [536] = 536, [542] = 542,
	[617] = 617, [691] = 691, [713] = 713, [833] = 833, [861] = 861,
	[901] = 442, [1519] = false, [9543] = 382,
}, {
	[118] = 1054, [119] = 1053, [194] = 1206, [195] = 1205, [283] = false,
	[691] = 1564, [713] = 1463, [901] = 443, [9543] = 240,
}, {
	[583] = { [2] = 1989 }, [595] = { [2] = 1988 },
	[622] = { [1] = 528, [2] = false },
	[690] = { [1] = 1509, [2] = 1510, [102] = false },
})
-- Retail attaches four replacement entries to Grim Batol. Repeated versions
-- in Timewalking, world events and expansion features inherit the same fields.
for _, flavor in ipairs({ "Standard", ".ptr", ".beta" }) do
	checkCategory(flavor, "Instances", {
		[131] = 2617, [132] = 2627, [133] = 2618, [134] = 2619,
		[536] = 536, [583] = 583, [595] = 595, [713] = 713, [901] = 901,
		[1211] = 1211, [1262] = 1262, [1291] = 1291, [1452] = 1452,
		[1549] = 1549, [1637] = 1637, [2116] = 2116, [2140] = 2140, [2173] = 2173, [9543] = false,
	}, {
		[131] = 1051, [283] = 1884, [691] = 1564, [713] = 1463, [901] = 1661, [9543] = 240,
		-- All four Draenor guide rows point to zero. ATT has independent
		-- battles for Tarlna, Rukhmar and Kazzak, but none for Drov.
		[1211] = 1770, [1262] = 1755, [1291] = false, [1452] = 1801,
		[1637] = 1132, [2116] = 2108, [2140] = 2100, [2173] = 2109, [2323] = false, [2340] = false,
	}, {
		-- Yor, Amanitar and Eck keep these battles only on Heroic.
		[536] = { [2] = 250 }, [583] = { [2] = 1989 }, [595] = { [2] = 1988 },
		[622] = { [2] = 529, [102] = false },
	})
	checkCategory(flavor, "Holidays", {
		[131] = 2617, [132] = 2627, [133] = 2618, [134] = 2619,
		[536] = 536, [583] = 583, [595] = 595, [617] = 617, [833] = 833, [1637] = 1637,
	}, {
		[536] = false, [583] = false, [595] = false, [1637] = 1132,
	}, {
		-- Timewalking keeps all three guide entries and drops the Heroic IDs.
		[536] = { [24] = false }, [583] = { [24] = false }, [595] = { [24] = false },
	})
	checkCategory(flavor, "WorldEvents", { [713] = 713, [861] = 861 }, { [713] = 1463, [831] = 1580 })
	checkCategory(flavor, "ExpansionFeatures", { [2212] = 2212 })
end
print("Encounter keys, journal entries and battles passed for all flavors.")
