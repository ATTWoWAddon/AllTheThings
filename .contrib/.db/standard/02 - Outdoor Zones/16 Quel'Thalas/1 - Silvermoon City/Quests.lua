---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local FINISH_THE_MAIN_CAMPAIGN_BEFORE_LEVEL_TO_ACCESS_DESCRIPTION = createLocalizationString({
	readable = "Finish the main campaign before level 90 to access. Note: This auto-completes when hitt...",
	constant = "FINISH_THE_MAIN_CAMPAIGN_BEFORE_LEVEL_TO_ACCESS_DESCRIPTION",
	export = true,
	text = {
		en = "Finish the main campaign before level 90 to access.\nNote: This auto-completes when hitting 90 anyway.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需在达到 90 级前完成主线战役方可参与。\n注意：达到 90 级时此内容会自动完成。",
		-- TODO: tw = "",
	},
});
local AUTOMATICALLY_ACQUIRED_ON_REACHING_LEVEL_IF_YOU_HAVE_DESCRIPTION = createLocalizationString({
	readable = "Automatically acquired on reaching level 90 if you have another level 90 character who...",
	constant = "AUTOMATICALLY_ACQUIRED_ON_REACHING_LEVEL_IF_YOU_HAVE_DESCRIPTION",
	export = true,
	text = {
		en = "Automatically acquired on reaching level 90 if you have another level 90 character who has completed the campaign.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你有另一个已完成战役的 90 级角色，达到 90 级时即可自动获得。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.SILVERMOON_CITY, {
	n(QUESTS, {
		q(95468, {	-- Hope in the Darkest Corners
			qg = 256210,	-- Halduron Brightwing
			coord = { 49.1, 64.6, MAP.MIDNIGHT.SILVERMOON_CITY },
			isWeekly = true,	-- Presumed
			groups = {
				i(265995, {	-- Quel'Thalas Adventurer's Cache
					sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
				}),
			},
		}),
		-- Battle Pet
		q(94012, {	-- Lost Lil' Strider
			--sourceQuests = { ??? },	-- ??
			qg = 257039,	-- Hawkrancher Saman
			coord = { 41.8, 76.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				objective(1, {	-- 0/1 Tiff captured
					provider = { "n", 257255 },	-- Tiff <Hawkrancher Saman's Companion>
					coord = { 36.8, 70.6, MAP.MIDNIGHT.SILVERMOON_CITY },
				}),
				objective(2, {	-- 0/1 Tiff captured, again
					provider = { "n", 257262 },	-- Tiff <Hawkrancher Saman's Companion>
					coord = { 30.8, 67.0, MAP.MIDNIGHT.SILVERMOON_CITY },
				}),
				objective(3, {	-- 0/1 Tiff captured, actually
					provider = { "n", 257264 },	-- Tiff <Hawkrancher Saman's Companion>
					coord = { 36.2, 66.6, MAP.MIDNIGHT.SILVERMOON_CITY },
				}),
				objective(4, {	-- 0/1 Tiff
					provider = { "i", 264165 },	-- Tiff
				}),
			},
		}),
		q(93965, {	-- Pet Wranglin'
			sourceQuest = 94012,	-- Lost Lil' Strider
			qg = 257039,	-- Hawkrancher Saman
			coord = { 41.8, 76.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				i(263871),	-- Holy Pet Leash (TOY!)
			},
		}),
		-- Catalyst
		q(93687, {	-- Taste True Power
			qg = 243229,	-- Eldara Dawnrunner
			timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
			coord = { 40.2, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		q(96614, {	-- Forged Through Fire
			qg = 243229,	-- Eldara Dawnrunner
			timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
			coord = { 40.2, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		q(99495, {	-- Set for Victory
			qg = 243229,	-- Eldara Dawnrunner
			timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
			coord = { 40.2, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		-- Crests, Season 1
		q(94430, {	-- Adventuring Gear
			qg = 239676,	-- Vaskarn
			timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		q(94417, {	-- Crests of the Dawn
			sourceQuest = 94430,	-- Adventuring Gear
			qg = 239676,	-- Vaskarn
			timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		q(94432, {	-- Veteran Equipment
			sourceQuest = 94417,	-- Crests of the Dawn
			qg = 239676,	-- Vaskarn
			timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		q(94418, {	-- Crest Transmutation
			sourceQuest = 94432,	-- Veteran Equipment
			qg = 239676,	-- Vaskarn
			timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		-- Crests, Season 2
		q(96633, {	-- Equipment Seminar
			qg = 239676,	-- Vaskarn
			timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		q(96635, {	-- Upgrade Practicum
			sourceQuest = 96633,	-- Equipment Seminar
			qg = 239676,	-- Vaskarn
			timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		q(96637, {	-- Veteran Symposium
			sourceQuest = 96635,	-- Upgrade Practicum
			qg = 239676,	-- Vaskarn
			timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		q(96649, {	-- Mistcrest Capstone
			sourceQuest = 96637,	-- Veteran Symposium
			qg = 239676,	-- Vaskarn
			timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		-- Crests, Season 3
		q(99496, {	-- Adventuring Forth
			qg = 239676,	-- Vaskarn
			timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		q(99497, {	-- Prismatic Upgrades
			sourceQuest = 99496,	-- Adventuring Forth
			qg = 239676,	-- Vaskarn
			timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
			coord = { 48.6, 62.0, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		-- Sparks
		q(93942, {	-- Spark of Radiance
			provider = { "i", 232875 },	-- Spark of Radiance
			timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
			coord = { 40.2, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		q(96446, {	-- Spark of Tides
			provider = { "i", 274476 },	-- Spark of Tides
			timeline = { ADDED_12_1_0 },
			coord = { 40.2, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
		}),
		--
		q(94474, {	-- The Great Vault
			qg = 239670,	-- Vaultkeeper Elysa
			coord = { 50.4, 64.9, MAP.MIDNIGHT.SILVERMOON_CITY },
			groups = {
				objective(1, {	-- 0/1 Silvermoon Splendor
					provider = { "i", 265039 },	-- Silvermoon Splendor
				}),
			},
		}),
		q(95245, {	-- Midnight: World Tour
			qg = 235787,	-- Lor'themar Theron
			coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
			lvl = 90,
		}),
		q(95276, {	-- The Last Push
			description = FINISH_THE_MAIN_CAMPAIGN_BEFORE_LEVEL_TO_ACCESS_DESCRIPTION,
			qg = 235787,	-- Lor'themar Theron <Regent Lord of Quel'Thalas>
			coord = { 45.4, 70.6, MAP.MIDNIGHT.SILVERMOON_CITY },
			lockCriteria = { 1, "lvl", 90 },
		}),
		q(96245, {	-- You've Seen it All Before
			description = AUTOMATICALLY_ACQUIRED_ON_REACHING_LEVEL_IF_YOU_HAVE_DESCRIPTION,
			timeline = { ADDED_12_0_5 },
			groups = {
				objective(1, {	-- 0/1 Speak with Soridormi
					provider = { "n", 259153 },	-- Soridormi
					coord = { 55.6, 69.8, MAP.MIDNIGHT.SILVERMOON_CITY },
				}),
			},
		}),
		-- Hunt for Xal'atath
		q(98172, {	-- Trailing Xal'atath
			qg = 270645,	-- Vereesa Windrunner
			coord = { 49.1, 64.6, MAP.MIDNIGHT.SILVERMOON_CITY },
			isWeekly = true,
			timeline = { ADDED_12_1_0 },
			qi = 279573,	-- Fading Voidwhisper (QI!)
			groups = { i(279576) },	-- Void Vestige
		}),
		-- Nebulous Voidcores
		q(97945, {	-- In the Catalyst's Shadow
			qg = 243907,	-- Decimus
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			timeline = { ADDED_12_1_0 },
		}),
		q(97978, {	-- Prismatic Potential
			sourceQuest = 97945,	-- In the Catalyst's Shadow
			qg = 269987,	-- Orin Straylight
			coord = { 40.0, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_1_0 },
			groups = {
				objective(1, {	-- 0/10 Elementary Voidcore Shard
					provider = { "i", 265695 },	-- Elementary Voidcore Shard
				}),
			},
		}),
		q(97981, {	-- Umbral Blessings of the Catalyst
			sourceQuest = 97978,	-- Prismatic Potential
			qg = 269987,	-- Orin Straylight
			coord = { 40.0, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_1_0 },
		}),
		q(98016, {	-- Nebulous Voidcores: Gold
			sourceQuest = 97981,	-- Umbral Blessings of the Catalyst
			qg = 269987,	-- Orin Straylight
			coord = { 40.0, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_1_0 },
			repeatable = true,
		}),
		q(98012, {	-- Nebulous Voidcores: Veteran Mistcrest
			sourceQuest = 97981,	-- Umbral Blessings of the Catalyst
			qg = 269987,	-- Orin Straylight
			coord = { 40.0, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_1_0 },
			repeatable = true,
		}),
		q(98015, {	-- Nebulous Voidcores: Voidlight Marl
			sourceQuest = 97981,	-- Umbral Blessings of the Catalyst
			qg = 269987,	-- Orin Straylight
			coord = { 40.0, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_1_0 },
			repeatable = true,
		}),
		q(98379, {	-- Ancient Depths, Ancient Venom
			qg = 269987,	-- Orin Straylight
			coord = { 40.0, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_1_5 },
			groups = {
				objective(1, {	-- 0/3 Primordial Venom Mote
					provider = { "i", 280678 },	-- Primordial Venom Mote
				}),
			},
		}),
		q(98390, {	-- Ascending with Venomstones
			sourceQuest = 98379,	-- Ancient Depths, Ancient Venom
			qg = 269987,	-- Orin Straylight
			coord = { 40.0, 64.8, MAP.MIDNIGHT.SILVERMOON_CITY },
			timeline = { ADDED_12_1_5 },
		}),
	}),
	-- PVP 4 Part Quest
	n(QUESTS, sharedData({
		qg = 256212,	-- Archmage Aethas Sunreaver
		coord = { 48.9, 64.6, MAP.MIDNIGHT.SILVERMOON_CITY },
	}, {
		-- Season 1
		q(94835, {	-- Early Morning Training
			timeline = { ADDED_12_0_1, REMOVED_12_0_5 },	-- removed on 7th week of season
			groups = { i(267076) },	-- Novice Combatant's Medallion
		}),
		q(94836, {	-- Late Night Training: Week 1 of 3
			sourceQuests = { 94835 },	-- Early Morning Training
			timeline = { ADDED_12_0_1, REMOVED_12_1_0 },
		}),
		q(94837, {	-- Midnight Training: Week 2 of 3
			sourceQuests = { 94836 },	-- Late Night Training: Week 1 of 3
			timeline = { ADDED_12_0_1, REMOVED_12_1_0 },
			groups = { i(267491) },	-- Novice Combatant's Cloak
		}),
		q(94838, {	-- Final Training: Week 3 of 3
			sourceQuests = { 94837 },	-- Midnight: Week 2 of 3
			timeline = { ADDED_12_0_1, REMOVED_12_1_0 },
		}),
		-- Season 2
		q(98234, {	-- Week 1 of 3: Gladiator's Distinction
			timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
			groups = {
				i(280097),	-- Venomous Aspirant's Insignia of Alacrity
				i(280118),	-- Venomous Aspirant's Medallion
			},
		}),
		q(98295, {	-- Week 2 of 3: Crowd Control
			timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
			groups = { i(267491) },	-- Novice Combatant's Cloak
		}),
		q(98311, {	-- Week 3 of 3: Interrupts and Dispels
			timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
			groups = {
				i(266314),	-- Novice Combatant's Necklace
				i(266317),	-- Novice Combatant's Ring
			},
		}),
	})),
	-- Dungeons
	n(QUESTS, sharedData({
		qg = 256210,	-- Halduron Brightwing
		coord = { 49.1, 64.6, MAP.MIDNIGHT.SILVERMOON_CITY },
		isWeekly = true,
	}, {
		q(93755),	-- Den of Nalorakk
		q(93753),	-- Magisters' Terrace
		q(93754),	-- Maisara Caverns
		q(93752),	-- Murder Row
		q(93758),	-- Nexus-Point Xenas
		q(93756),	-- The Blinding Vale
		q(93757),	-- Voidscar Arena
		q(93751),	-- Windrunner Spire
	})),
	-- Unity Against the Void
	n(QUESTS, sharedData({
		--provider = { "n", 256203 },	-- Lady Liadrin
		coord = { 49.0, 64.6, MAP.MIDNIGHT.SILVERMOON_CITY },
		isWeekly = true,
		groups = {
			i(268490, {	-- Apex Cache (Pre-Season)
				timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_0_1_SEASONSTART },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(254677, {	-- Apex Cache (Season 1)
				timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(279527, {	-- Apex Cache (Season 2)
				timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(287137, {	-- Apex Cache (Season 3)
				timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(279575, { timeline = { ADDED_12_1_0 } }),	-- Silvermoon Citizen's Emblem
		},
	}, {
		q(93744),	-- Unity Against the Void (fire in addition to player choose quest)
		q(93890),	-- Midnight: Abundance
		q(93767),	-- Midnight: Arcantina
		q(94457),	-- Midnight: Battlegrounds
		q(93909),	-- Midnight: Delves
		q(93911),	-- Midnight: Dungeons
		q(93912),	-- Midnight: Raid
		q(93913),	-- Midnight: World Boss
		q(93769),	-- Midnight: Housing
		q(93891),	-- Midnight: Legends of the Haranir
		q(96727, { timeline = { ADDED_12_0_7 } }),	-- Midnight: Offworld Showdowns
		q(93910),	-- Midnight: Prey
		q(95843, { timeline = { ADDED_12_0_5 } }),	-- Midnight: Ritual Sites
		q(93889),	-- Midnight: Saltheril's Soiree
		q(93892),	-- Midnight: Stormarion Assault
		q(98232, { timeline = { ADDED_12_1_0 } }),	-- Midnight: Vaults of Atal'Utek
		q(93766),	-- Midnight: World Quests
		q(95842, { timeline = { ADDED_12_0_5 } }),	-- Midnight: Void Assaults
	})),
	n(SPECIAL, {
		campsite(155, {	-- Silvermoon City (CAMPSITE!)
			timeline = { ADDED_12_1_0 },
			cost = { { "i", 279575, 1 } },	-- 1x Silvermoon Citizen's Emblem
		}),
		campsite(158, {	-- Silvermoon in Void (CAMPSITE!)
			timeline = { ADDED_12_1_0 },
			cost = { { "i", 279576, 4 } },	-- 4x Void Vestige
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.SILVERMOON_CITY, {
			n(QUESTS, {
				q(93067),	-- "Stay a while and listen" objectID 551501 (In Memoriam) @ 35.2, 70.3
				q(93275, name(HEADERS.Item, 232875, { isWeekly = true, timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 } })),	-- Weekly lockout for Spark of Radiance
				q(96447, name(HEADERS.Item, 274476, { isWeekly = true, timeline = { ADDED_12_1_0 } })),	-- Weekly lockout for Spark of Tides
				q(93789),	-- Apex Cache (season 1) was opened / bonus roll for something?
				q(94419, { timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 } }),	-- player receive 10x Veteran Dawncrest during questID 94418 (Crest Transmutation)
				q(94410),	-- After turning in Unity Against the Void? Spark lockout?
				q(93742, name(HEADERS.Currency, 3378, { timeline = { ADDED_12_0_1_SEASONSTART } })),	-- Looted Dawnlight Manaflux after Midnight Season 1: Catalyst Unbound
				q(96662, { timeline = { ADDED_12_1_0 } }),	-- Accepting 96649 to do crest downgrade
				q(98541, { timeline = { ADDED_12_1_0 } }),	-- Triggered when choosing to skip 'Legacy of the Amani' at Orweyna after 'The Preparations Are Complete' (92897); also completes every quest in the chapter
				q(96493, name(HEADERS.Currency, 3465)),	-- first loot of Venomblight Manaflux
			}),
		}),
	}),
}));
