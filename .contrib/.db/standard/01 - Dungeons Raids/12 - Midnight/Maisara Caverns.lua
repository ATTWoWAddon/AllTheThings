-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

------ Encounter Constants ------
local MUROJIN = 2810;
local VORDAZA = 2811;
local RAKTUL = 2812;

------ EncounterToCRS ------
local EncounterToCRS = {
	[MUROJIN] = {
		247570,	-- Muro'jin
		247572,	-- Nekraxx
	},
	[VORDAZA] = { 248595 },	-- Vordaza
	[RAKTUL] = { 248605 },	-- Rak'tul
};

------ Boss Functions ------
local InstanceHelper = CreateInstanceHelper(EncounterToCRS)
InstanceHelper.DungeonEncounterIDs = {
	[MUROJIN] = 3212,	-- Muro'jin and Nekraxx
	[VORDAZA] = 3213,	-- Vordaza
	[RAKTUL] = 3214,	-- Rak'tul, Vessel of Souls
}
InstanceHelper.JournalEncounterIDs = {
	[MUROJIN] = 2810,	-- Muro'jin and Nekraxx
	[VORDAZA] = 2811,	-- Vordaza
	[RAKTUL] = 2812,	-- Rak'tul, Vessel of Souls
}
local BossOnly, Difficulty =
InstanceHelper.BossOnly, InstanceHelper.Difficulty

-- TODO: M+ tooltip
-- InstanceHelper.BossObjects = {
-- 	[MPLUS] = { 574410 },	-- Challenger's Cache
-- }

root(ROOTS.Instances, expansion(EXPANSION.MID, {
	inst(1315, {	-- Maisara Caverns
		gameMapID = 2874,	-- Maisara Caverns
		journalInstanceID = 1315,	-- Maisara Caverns
		coord = { 44.0, 39.6, MAP.MIDNIGHT.ZULAMAN },
		timeline = { ADDED_12_0_1_LAUNCH },
		maps = { 2501 },	-- Maisara Caverns
		groups = {
			n(QUESTS, {
				q(93575, {	-- Maisara Caverns: Maisara Hungers
					sourceQuests = { 92084 },	-- Halazzi's Guile
					qg = 244521,	-- Kul'amara the Fierce <Witherbark Tribe>
					coord = { 44.1, 34.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Vordaza slain
							provider = { "n", 248595 },	-- Vordaza
						}),
						objective(2, {	-- 0/1 Rak'tul slain
							provider = { "n", 248605 },	-- Rak'tul <Vessel of Souls>
						}),
					},
				}),
			}),
			Difficulty(DIFFICULTY.DUNGEON.MULTI.NORMAL_PLUS).AddGroups({
				BossOnly(MUROJIN, {
					i(251174),	-- Deceiver's Rotbow
					i(251166),	-- Falconer's Cinch
					i(251167),	-- Nightprey Stalkers
					i(251176),	-- Reanimator's Weight
					i(251162),	-- Traitor's Talon
					i(263193),	-- Trollhunter's Bands
				}),
				BossOnly(VORDAZA, {
					i(251178),	-- Ceremonial Hexblade
					i(251171),	-- Enthralled Bonespines
					i(251169),	-- Footwraps of Ill-Fate
					i(250223),	-- Soulcatcher's Charm
					i(251161),	-- Soulhunter's Mask
					i(251172),	-- Vilehex Bonds
					i(251170),	-- Wickedweave Trousers
				}),
				BossOnly(RAKTUL, {
					ach(61639),	-- Maisara Caverns
					i(264717),	-- Amani Warding Hex (DECOR!)
					i(256625),	-- Pattern: Hexwoven Strand (RECIPE!)
					i(251164),	-- Amalgamation's Harness
					i(251163),	-- Berserker's Hexclaws
					i(251179),	-- Decaying Cuirass
					i(251177),	-- Fetid Vilecrown
					i(251168),	-- Liferipper's Cutlass
					i(251175),	-- Soulblight Cleaver
					i(250258),	-- Vessel of Tortured Souls
				}),
			}),
			Difficulty(DIFFICULTY.DUNGEON.MULTI.HEROIC_PLUS, {
				timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0, ADDED_12_2_0 },
				groups = {
					BossOnly(RAKTUL, {
						ach(61644),	-- Heroic: Maisara Caverns
					}),
				},
			}),
			Difficulty(DIFFICULTY.DUNGEON.MYTHIC, {
				timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0, ADDED_12_2_0 },
				groups = {
					BossOnly(RAKTUL, {
						ach(61645),	-- Mythic: Maisara Caverns
						ach(61616),	-- Mythic: Maisara Caverns Guild Run
					}),
				},
			}),
		},
	}),
}));
