-- Run from the repository root with lua5.1 tests/encounter-journal-ids.lua .
-- Check independent journal and battle IDs before ATT chooses an object class.
assert(_VERSION == "Lua 5.1", "These tests require Lua 5.1")
local root = arg[1] or "."

-- Supply the same region and season inputs as the instance tests. Keep groups
-- intact so each boss can be checked under its original instance and difficulty.
Enum = { FlightPathFaction = { Horde = 1, Alliance = 2 } }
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
local function checkDeadmines(data, file, split, pending)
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
			pending[boss] = nil
		end
	end
end

-- The existing Siege section contains just the Heroic+ first bosses.
-- Keep the Horde loot on Bainbridge without inventing a Heroic guide entry.
local function checkBoralus(data, file, pending)
	assert(data.gameMapID == 1822 and data.journalInstanceID == 1023, file .. " wrong Siege instance")
	local found = {}
	for _, group in ipairs(data.g) do
		for _, boss in ipairs(group.g or group) do
			local key = boss.encounterID
			if key == 2132 or key == 2133 then
				local label = file .. " Siege e(" .. key .. ")"
				assert(not found[key] and group.difficultyID == 104, label .. " moved or duplicated")
				local ids = {}
				for _, id in ipairs(group.difficulties) do ids[id] = true end
				assert(#group.difficulties == 3 and ids[2] and ids[8] and ids[23], label .. " wrong difficulties")
				local redhook = key == 2132
				assert(boss.npcID == (redhook and 128650 or 128649), label .. " wrong NPC")
				assert(boss.journalEncounterID == (redhook and 2654 or nil), label .. " wrong journal")
				assert((redhook and not boss.r) or (not redhook and boss.r == 1), label .. " wrong faction")
				checkBattle(boss, redhook and 2098 or 2097, label)
				found[key] = true
				pending[boss] = nil
			end
		end
	end
	assert(found[2132] and found[2133], file .. " lost Siege first boss")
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

-- These Retail NPCs own the battle field directly. The original Visions
-- use different NPCs and battles from the Revisited quests. The assault
-- NPC Tashara still lacks a confirmed battle on this map.
local npcBattles = {
	Zones = { [157300] = 2325 },
	Holidays = { [36296] = 2879, [25740] = 3317 },
	ExpansionFeatures = {
		[152089] = 2332, [155098] = 2370, [153244] = 2372, [152874] = 2373,
		[152718] = 2338, [156577] = 2374, [158157] = 2376, [158035] = 2377,
		[155958] = false,
	},
}

-- No expectations means the client has no journal. A false value requires
-- a specific ATT key to survive without an entry in an otherwise valid guide.
local function checkCategory(flavor, category, expected, battles, byDifficulty)
	local file = root .. "/db/" .. flavor .. "/Categories/" .. category .. ".lua"
	local seen, checked, tagged, assigned, raid, dungeon = {}, {}, 0, 0
	local retail = flavor == "Standard" or flavor == ".ptr" or flavor == ".beta"
	local classic = flavor == "Vanilla" or flavor == "VanillaSOD" or flavor == "Camelot"
	-- A correct guide or battle ID can still point at the wrong creature.
	-- Check each placement, including the first NPC used for name fallback.
	local members = {}
	if category == "Instances" then
		if not classic then members[536] = 22930 end -- Yor has a distinct ID from the Ethereum Prisoner
		if retail then members[900] = 75247 end -- Groyat replaced the old Blind Hunter
		if flavor == "Camelot" then
			-- The Battalion has three combatants and a controller. Keep
			-- Basaltus first and leave all three Baelin entries on the Council.
			members[3339] = "250080,250081,261790,263564"
			members[3347] = "250082,250083,250084,250085,263142,263143"
		end
	elseif category == "Holidays" then
		members[536] = 22930 -- Timewalking keeps Yor even without a battle ID
	elseif category == "WorldEvents" then
		-- Each Remix difficulty lists the Dark Shaman next to Iron Juggernaut.
		members[856] = "71858,71859"
		members[864] = 71466
	end
	-- Constructors run from the inside out. Only the enclosing instance
	-- can approve a remap for a particular boss and difficulty.
	local pending = {}
	-- Only boss source constructors may carry these fields. NPCs and
	-- chests keep their original key even when they share a battle.
	local sources = {}
	local combined = retail or flavor == "Mists"
	local function source(kind, id, data)
		data = fields(id, data)
		local battle, journal = data.dungeonEncounterID, data.journalEncounterID
		if not battle and not journal then return data end
		local key = kind .. id
		local label = file .. " " .. key
		assert(not data.encounterID, label .. " gained an ATT encounter key")
		if battle then
			assert(type(battle) == "number" and battle > 0 and battle % 1 == 0, label .. " invalid battle")
			assigned = assigned + 1
		end
		if journal then
			assert(expected and type(journal) == "number" and journal > 0 and journal % 1 == 0, label .. " invalid journal")
			tagged = tagged + 1
		end
		-- The same NPC may appear in more than one difficulty. Keep all
		-- placements so the cases below can check each of their fields.
		local placements = sources[key] or {}
		placements[#placements + 1] = data
		sources[key] = placements
		return data
	end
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
		-- Zones reads localized header names while building unrelated rares.
		L = { HEADER_NAMES = {} }, Settings = {}, OnTooltipDB = {}, OnUpdateDB = {},
		OnInitDB = setmetatable({}, { __index = function() return identity end }),
		WOWAPI = { GetItemCount = function() return 0 end },
		ResolveQuestData = identity,
		AddEventHandler = function(_, build) build({}) end,
		CreateNPC = function(id, data) return source("n", id, data) end,
		CreateObject = function(id, data) return source("o", id, data) end,
		CreateCustomHeader = function(id, data)
			data = source("h", id, data)
			-- Both Mana-Tombs loot lists inherit the helper's NPCs
			-- independently of the Heroic encounter declaration.
			if id == -19 and data.crs and data.crs[1] == 18341 then
				assert(table.concat(data.crs, ",") == "18341,18343,18344,22930", file .. " wrong Mana-Tombs bosses")
				checked.manaTombs = (checked.manaTombs or 0) + 1
			end
			-- Defense Protocol headers cannot use the previous Heroic difficulty.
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
				checkDeadmines(data, file, retail, pending)
				checked.deadmines = true
			elseif id == 1023 and retail and category == "Instances" then
				assert(not checked.boralus, file .. " duplicate Siege instance")
				checkBoralus(data, file, pending)
				checked.boralus = true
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
			if members[id] then
				local npcs = data.npcID or (data.crs and table.concat(data.crs, ","))
				assert(npcs == members[id], label .. " expected NPCs " .. members[id] .. ", got " .. tostring(npcs))
			end
			-- Only the later journal sources combine both Zul'Farrak bosses.
			if id == 487 and category == "Instances" then
				if combined then
					assert(actual == 487 and table.concat(data.crs, ",") == "7275,7796", label .. " lost pair")
					checkBattle(data, false, label)
				else
					assert(not actual and data.npcID == 7275, label .. " expected Sezz'ziz alone")
					checkBattle(data, 599, label)
				end
			end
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
				pending[data] = label .. " unexpected journal remap to " .. actual
			end
			if actual then tagged = tagged + 1 end
			seen[id] = (seen[id] or 0) + 1
			return data
		end,
	}, { __index = function() return fields end })
	assert(loadfile(file))("ATT", app)
	if category == "Instances" then
		-- Check both presence and ownership. Moving the field onto an item,
		-- a new e() or the wrong NPC must fail even when totals are unchanged.
		local function check(key, battle, journal)
			local label = file .. " " .. key
			local placements = assert(sources[key], label .. " missing")
			for _, row in ipairs(placements) do
				checkBattle(row, battle, label)
				assert(row.journalEncounterID == journal, label .. " wrong journal")
			end
			return placements[1]
		end
		assert(seen[487], file .. " lost pyramid boss")
		if not classic then assert(checked.manaTombs == 2, file .. " lost Mana-Tombs shared drops") end
		if combined then assert(not sources.n7796, file .. " duplicated Nekrum") else check("n7796", 598) end
		if flavor ~= "Camelot" then check("n7795", 593, combined and 482 or nil) end
		-- Thalnos and Malown keep their NPC numbers across the original
		-- and restored dungeons, but their battle IDs change.
		if flavor ~= "Mists" then
			check("n4543", classic and 2779 or retail and 2818 or 445)
			check("n3976", 450)
			check("n3977", 450)
		else
			-- Mists lacks the old Scarlet bosses.
			for _, npc in ipairs({ 4543, 3976, 3977 }) do
				assert(not sources["n" .. npc], file .. " unexpected battle on NPC " .. npc)
			end
			-- Map 531 has one battle per group even though every Mists
			-- battle on this map lists difficulty 3. Keep all five loot sources.
			for _, npc in ipairs({ 15511, 15543, 15544 }) do check("n" .. npc, 710) end
			check("n15275", 715)
			check("n15276", 715)
		end
		-- Only Era, SoD and Forever list these IDs for the summoned bosses.
		-- Keep their reagents and the NPC key shared by Fras Siabi and Ezra Grimm.
		if classic then
			assert(check("n16118", 3055).cost[1][2] == 22052, file .. " lost Kormok's brazier")
			assert(#check("n14506", 2793).cost == 3, file .. " lost Hel'nurath's ritual items")
			check("n11058", 2797)
		else
			for _, npc in ipairs({ 16118, 14506, 11058 }) do
				assert(not sources["n" .. npc], file .. " unexpected battle on NPC " .. npc)
			end
		end
		check("n11032", 476, combined and 749 or nil)
		if classic then check("n11143", 2798) elseif retail then check("n11143", 1885, 2633) end
		if not classic and not retail then check("n5710", 488, combined and 458 or nil) end
		if not retail then
			for npc = 6906, 6908 do check("n" .. npc, 548, combined and 468 or nil) end
		end
		if flavor == "Vanilla" or flavor == "VanillaSOD" or flavor == "TBC" then
			-- The Four Horsemen share a header and a chest.
			local horsemen = check("h-350", 1121)
			assert(table.concat(horsemen.qgs, ",") == "16062,16063,16064,16065", file .. " lost Horseman")
			assert(horsemen.providers[1][2] == 181366, file .. " lost Horsemen chest")
		end
		-- The Blackened Urn is the first provider in TBC. It must not
		-- replace Nightbane's NPC key or the urn object on the terrace.
		if not classic then
			local providers = check("n17225", 662).providers
			assert(providers[#providers][1] == "o" and providers[#providers][2] == 194092, file .. " lost urn")
			if flavor == "TBC" then
				assert(providers[1][1] == "i" and providers[1][2] == 24140, file .. " lost Blackened Urn")
			end
		end
		if retail then check("n114895", 2031) end
		if expected then
			for npc, journal in pairs({ [52258] = 177, [52271] = 178, [52269] = 179, [52286] = 180 }) do
				check("n" .. npc, false, journal)
			end
		end
		if classic or retail then
			local kirtonos = check("n10506", retail and 451 or 2805)
			-- Restored Scholomance uses a new Blood of Innocents with the same brazier.
			local blood = retail and 206370 or 13523
			assert(kirtonos.providers[1][1] == "i" and kirtonos.providers[1][2] == blood, file .. " lost blood")
			assert(kirtonos.providers[2][1] == "o" and kirtonos.providers[2][2] == 175564, file .. " lost brazier")
			check("n1853", retail and 463 or 2801)
		end
		if flavor == "VanillaSOD" then
			-- The old 40-player encounters and the new NPCs share battles, never loot.
			for npc, battle in pairs({
				[228429] = 663, [228430] = 664, [228431] = 665, [228432] = 666, [228433] = 668,
				[228434] = 667, [228435] = 670, [228436] = 669, [228437] = 671, [228438] = 672, [227939] = 3018,
			}) do
				local boss = check("n" .. npc, battle)
				assert(boss.u ~= 2, file .. " removed active boss " .. npc)
			end
			assert(sources.n228437[1].providers[1][2] == 179703, file .. " lost Cache of the Firelord")
			check("n221637", 2954)
			check("n238365", 3145)
		elseif flavor == "Camelot" then
			check("n259905", 3485)
			check("n259906", 3485)
			check("n259911", 3487)
			check("o665113", 3487)
			check("o651023", 3490)
			check("n16102", 3760)
		end
	end
	local unexpected, reason = next(pending)
	assert(not unexpected, reason)
	-- Zones and Delves have no e() in these exports. Check the original
	-- NPC keys instead, including the Beta build before Kindo'jan existed.
	local direct = retail and npcBattles[category]
	if retail and category == "Delves" then
		direct = { [266500] = flavor ~= ".beta" and 3548 }
	end
	for npc, battle in pairs(direct or {}) do
		local label = file .. " n(" .. npc .. ")"
		local rows = sources["n" .. npc]
		if battle then
			assert(rows and #rows == 1, label .. " missing or duplicated")
			checkBattle(rows[1], battle, label)
			assert(not rows[1].journalEncounterID, label .. " unexpected journal")
		else
			assert(not rows, label .. " unexpected encounter ID")
		end
	end
	if category ~= "Zones" and category ~= "Delves" then
		assert(next(seen), file .. " did not load encounters")
	end
	for id in pairs(members) do
		local count = category == "WorldEvents" and 4 or 1
		assert(seen[id] == count, file .. " expected " .. count .. " placements of e(" .. id .. ")")
	end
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
		if retail then assert(checked.boralus, file .. " lost Siege of Boralus") end
		assert(raid and dungeon, file .. " must cover both versions of Zul'Aman")
	end
	-- Ordos uses bubbleDownSelf. Count all fields so copied IDs on loot or
	-- achievements are caught even when those constructors discard their data.
	local handle = assert(io.open(file, "r"))
	local source = handle:read("*a")
	handle:close()
	local _, written = source:gsub("journalEncounterID%s*=", "")
	local _, battleFields = source:gsub("dungeonEncounterID%s*=", "")
	assert(written == tagged, file .. " unexpected journal ID outside a boss source")
	assert(battleFields == assigned, file .. " unexpected battle ID outside a boss source")
end

-- The battle table exists independently of the journal. A key can even be
-- the battle ID in Scarlet Enclave or Forever while other keys differ.
checkCategory("Vanilla", "Instances", nil, { [901] = 2778, [1519] = 663, [9543] = 240 })
checkCategory("VanillaSOD", "Instances", nil, { [1519] = 663, [3185] = 3185 })
checkCategory("TBC", "Instances", nil, { [191] = 1194, [542] = 1904, [901] = 443 })
checkCategory("Wrath", "Instances", nil, { [191] = 1194, [622] = 528, [1641] = 748 })
-- The four Wardens still share e(459). The pyramid bosses have separate
-- sources on Forever, where e(487) contains only Shadowpriest Sezz'ziz.
checkCategory("Camelot", "Instances", nil, {
	[1084] = 1084, [3403] = 3403, [459] = false, [482] = 593, [487] = 599,
	[3301] = 3301, [3339] = 3339, [3347] = 3347, [3355] = 3355, [3495] = 3495,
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
	checkCategory(flavor, "Zones")
	checkCategory(flavor, "Delves")
end
print("Encounter keys, journal entries and battles passed for all flavors.")
