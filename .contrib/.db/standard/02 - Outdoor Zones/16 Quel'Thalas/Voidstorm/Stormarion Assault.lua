---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local SPAWNS_RANDOMLY_AROUND_STORMARION_CITADEL_DESCRIPTION = createLocalizationString({
	readable = "Spawns randomly around Stormarion Citadel.",
	constant = "SPAWNS_RANDOMLY_AROUND_STORMARION_CITADEL_DESCRIPTION",
	export = true,
	text = {
		en = "Spawns randomly around Stormarion Citadel.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在斯托玛里昂要塞周围随机刷新。",
		-- TODO: tw = "",
	},
});

local STORMARION_ASSAULT = createHeader({
	readable = "Stormarion Assault",
	icon = 7431083,
	text = {
		en = "Stormarion Assault",
		de = "Angriff auf Sturmarion",
		es = "Asalto de Tormentarion",
		mx = "Ataque de Tormentarion",
		fr = "Assaut de Fulgarion",
		it = "Assalto di Buferion",
		ko = "스토마리온 공격",
		pt = "Assalto a Tempestrião",
		ru = "Атака на Штормарион",
		cn = "斯托玛兰突袭战",
		tw = "風瑪利昂襲擊",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.VOIDSTORM, {
	n(STORMARION_ASSAULT, {
		n(ACHIEVEMENTS, {
			ach(61913),	-- A Singular Problem
			ach(61912),	-- Anchoring the Defense
			ach(61922),	-- Ninety Percent is Good Enough
		}),
		n(EVENT_COMPLETION, {
			o(560325, {	-- Core Chest
				coord = { 26.8, 67.9, MAP.MIDNIGHT.VOIDSTORM },
				questID = 91719,
				isWeekly = true,	-- TODO: Blizzard bug, it unflagged in next event but it's not spawn chest).
			}),
		}),
		-- World Quests
		n(QUESTS, sharedData({
			isWorldQuest = true,
			coord = { 26.8, 67.9, MAP.MIDNIGHT.VOIDSTORM },
		},{
			q(90962, {	-- Stormarion Assault
				groups = {
					i(269704, {	-- Victorious Stormarion Cache (Leveling)
						timeline = { ADDED_12_0_1_SEASONSTART },
						sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
					}),
					i(268485, {	-- Victorious Stormarion Pinnacle Cache (Pre-Season)
						timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_0_1_SEASONSTART },
						sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
					}),
					i(260940, {	-- Victorious Stormarion Pinnacle Cache (Season 1)
						timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
						sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
					}),
					i(279526, {	-- Victorious Stormarion Pinnacle Cache (Season 2)
						timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
						sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
					}),
				},
			}),
			q(94581, {	-- Stand Your Ground
				groups = {
					i(260979, {	-- Victorious Stormarion Cache
						timeline = { ADDED_12_0_1_SEASONSTART },
					}),
				},
			}),
			-- TODO: think there's a 3rd one for green box
		})),
		-- Regular Quests
		n(QUESTS, {
			q(92365, {	-- Creating Defenses
				provider = { "n", 248114 },	-- Null-Theorist Selune
				coords = {
					{ 26.4, 67.5, MAP.MIDNIGHT.VOIDSTORM },
					{ 26.8, 68.0, MAP.MIDNIGHT.VOIDSTORM },
				},
				groups = {
					objective(1, {	-- 0/20 Selune's Stormarion Core
						providers = {
							{ "i", 250807 },	-- Selune's Stormarion Core
							{ "o", 571718 },	-- Selune's Stormarion Cores
						},
						coord = { 25.8, 68.7, MAP.MIDNIGHT.VOIDSTORM },
					}),
				},
			}),
			q(95175, {	-- Anchoring the Defense
				sourceQuests = { 92365 },	-- Creating Defenses
				provider = { "n", 248114 },	-- Null-Theorist Selune
				coord = { 26.4, 67.5, MAP.MIDNIGHT.VOIDSTORM },
			}),
			q(86810, {	-- Harvesting the Void
				provider = { "n", 248114 },	-- Null-Theorist Selune
				isWeekly = true,
				coord = { 26.4, 67.5, MAP.MIDNIGHT.VOIDSTORM },
			}),
			q(91700, {	-- Darkness Unmade
				qg = 244749,	-- Xy'dax <Shadowtrade Imports>
				isWeekly = true,
				coord = { 26.4, 67.5, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/2 Rare creatures slain
						providers = {
							{ "n", 248068 },	-- Nullspiral
							{ "n", 248459 },	-- The Many-Broken
							{ "n", 248791 },	-- Voidseer Orivane <Architect of Nothing>
							{ "n", 248700 },	-- Abysslick
							{ "n", 248823 },	-- Blackcore
						},
					}),
				},
			}),
			q(92407, {	-- Hidey-Hole
				--sourceQuests = { 86810 },	-- Harvesting the Void (TODO: ???)
				provider = { "n", 248114 },	-- Null-Theorist Selune
				isWeekly = true,
				coords = {
					{ 26.4, 67.5, MAP.MIDNIGHT.VOIDSTORM },
					{ 26.8, 68.0, MAP.MIDNIGHT.VOIDSTORM },
				},
				qi = 251284,	-- Anomaly Inverter (PQI!)
				groups = {
					objective(1, {	-- 0/1 Hidey-Holes collapsed
						provider = { "n", 250845 },	-- Hidey-Hole
						coord = { 25.6, 65.4, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(2, {	-- 0/1 Hidey-Holes collapsed
						provider = { "n", 250858 },	-- Hidey-Hole
						coord = { 24.8, 68.8, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(3, {	-- 0/1 Hidey-Holes collapsed
						provider = { "n", 250859 },	-- Hidey-Hole
						coord = { 25.8, 66.8, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(4, {	-- 0/1 Hidey-Holes collapsed
						provider = { "n", 250867 },	-- Hidey-Hole
						coord = { 27.4, 70.0, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(5, {	-- 0/1 Hidey-Holes collapsed
						provider = { "n", 250870 },	-- Hidey-Hole
						coord = { 28.2, 67.8, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(6, {	-- 0/5 Hidey-Holes collapsed
						provider = { "n", 250871 },	-- {DNT} Hidey-Hole
					}),
					objective(7, {	-- 0/1 Hidey-Hole slain
						provider = { "n", 260816 },	-- Hidey-Hole
						coord = { 27.2, 65.4, MAP.MIDNIGHT.VOIDSTORM },
					}),
					objective(8, {	-- 0/1 Hidey-Hole slain
						provider = { "n", 260817 },	-- Hidey-Hole
						coord = { 25.2, 70.2, MAP.MIDNIGHT.VOIDSTORM },
					}),
				},
			}),
			q(91928, {	-- What's For Lunch?
				qg = 244749,	-- Xy'dax <Shadowtrade Imports>
				coord = { 26.4, 67.9, MAP.MIDNIGHT.VOIDSTORM },
				_drop = { "races", "r" },	-- Blizzard bug - bad API data, marked as alliance only
				groups = {
					objective(1, {	-- 0/3 Trigore Flank
						provider = { "i", 248826 },	-- Trigore Flank
						crs = {
							248906,	-- Trigore Shard-Breaker
							249172,	-- Trigore Shard-Breaker
						},
					}),
					objective(2, {	-- 0/20 Shadow-Grown Berries
						provider = { "n", 248992 },	-- Shadow-Grown Berries
						coord = { 27.0, 65.4, MAP.MIDNIGHT.VOIDSTORM },
					}),
				},
			}),
			q(91929, {	-- What's For Lunch?
				qg = 244749,	-- Xy'dax <Shadowtrade Imports>
				coord = { 26.4, 67.6, MAP.MIDNIGHT.VOIDSTORM },
				_drop = { "races", "r" },	-- Blizzard bug - bad API data, marked as alliance only
				groups = {
					objective(1, {	-- 0/12 Void Malgrease
						provider = { "i", 248905 },	-- Void Malgrease
						crs = {
							248145,	-- Unstable Oozeling
							248700,	-- Abysslick
							248716,	-- Unstable Oozeling
						},
					}),
					objective(2, {	-- 0/3 Domanaar Microwell
						provider = { "n", 249005 },	-- Domanaar Microwell
						coord = { 27.0, 66.2, MAP.MIDNIGHT.VOIDSTORM },
					}),
				},
			}),
			q(54781, {	-- What's For Lunch?
				qg = 244749,	-- Xy'dax <Shadowtrade Imports>
				coord = { 26.4, 67.6, MAP.MIDNIGHT.VOIDSTORM },
				groups = {
					objective(1, {	-- 0/6 Stormray Fin
						provider = { "i", 248927 },	-- Stormray Fin
						coord = { 25.2, 70.4, MAP.MIDNIGHT.VOIDSTORM },
						cr = 249039,	-- Lurking Stormray
					}),
					objective(2, {	-- 0/6 Domanaar Snack Pack
						providers = {
							{ "i", 248929 },	-- Domanaar Snack Pack
							{ "o", 567209 },	-- Stormarion Supplies
						},
						coords = {
							{ 24.2, 68.1, MAP.MIDNIGHT.VOIDSTORM },
							{ 25.2, 66.0, MAP.MIDNIGHT.VOIDSTORM },
							{ 25.2, 69.7, MAP.MIDNIGHT.VOIDSTORM },
							{ 25.7, 68.5, MAP.MIDNIGHT.VOIDSTORM },
							{ 26.0, 67.1, MAP.MIDNIGHT.VOIDSTORM },
							{ 27.0, 66.1, MAP.MIDNIGHT.VOIDSTORM },
							{ 27.1, 69.0, MAP.MIDNIGHT.VOIDSTORM },
							{ 27.4, 69.8, MAP.MIDNIGHT.VOIDSTORM },
							{ 28.2, 70.2, MAP.MIDNIGHT.VOIDSTORM },
							{ 29.0, 67.4, MAP.MIDNIGHT.VOIDSTORM },
							{ 29.9, 68.6, MAP.MIDNIGHT.VOIDSTORM },
							{ 30.4, 66.9, MAP.MIDNIGHT.VOIDSTORM },
						},
					}),
				},
				_drop = { "races", "r" },	-- Blizzard bug - bad API data, marked as alliance only
			}),
		}),
		n(REWARDS, {
			i(246951),	-- Stormarion Core
			i(248680),	-- Unstable Focusing Crystal
			container(260940, {	-- Victorious Stormarion Pinnacle Cache (Season 1)
				providers = {
					{ "i", 268485 },	-- Victorious Stormarion Pinnacle Cache (Pre-Season)
					{ "i", 260979 },	-- Victorious Stormarion Cache
					{ "i", 279526 },	-- Victorious Stormarion Pinnacle Cache (Season 2)
				},
				timeline = { ADDED_12_0_1_SEASONSTART },
				groups = {
					i(257180),	-- Reins of Contained Stormarion Defender (MOUNT!)
					i(265030),	-- Kai (PET!)
					i(256761),	-- Formula: Enchant Shoulders - Voidtouched (RECIPE!)
					i(258134),	-- Pattern: Voidstrider Saddlebag (RECIPE!)
					i(258499),	-- Technique: Restful Bronze Bench (RECIPE!)
					i(264343),	-- Cosmic Void Gravitational Orb (DECOR!)
					i(264483),	-- Cosmic Void Campfire (DECOR!)
					i(262608),	-- Void Elf Stool (DECOR!)
					currency(3400),	-- Uncontaminated Void Sample
				},
			}),
		}),
		n(TREASURES, {
			o(566083, {	-- Stormarion Supplies
				description = SPAWNS_RANDOMLY_AROUND_STORMARION_CITADEL_DESCRIPTION,
			}),
			o(618828, {	-- Stormarion Fragment
				coord = { 27.1, 68.3, MAP.MIDNIGHT.VOIDSTORM },
				groups = { i(264506) },	-- Stormarion Fragment
			}),
		}),
	}),
});
root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.VOIDSTORM, {
			n(STORMARION_ASSAULT, {
				n(QUESTS, {
					q(90943),	-- "Stormarion Assault", Before Wave 1 preparation? / (un)flag completed right before end of event
					q(91938),	-- What's For Lunch (spellID 1248164), ???
					q(91931),	-- Flag Tracking (spellID 1248085) AND Clear Quest (spellID 1248080), after turn in questID 91928 (What's For Lunch?)
					--q(91463?),	-- Wave 1 started (Stage 2 of 7), no hqt
					q(91464),	-- Wave 2 preparation started (Stage 3 of 7)
					q(91465),	-- Wave 3 preparation started (Stage 5 of 7)
					q(95244),	-- Fail the event
				}),
			}),
		}),
	}),
}));
