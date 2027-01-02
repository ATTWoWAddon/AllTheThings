-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------
-- Descriptions used by this file.
local SELLS_THE_TIER_0_5_PIECES_OF_YOUR_CLASS_FOR_GOLD_AFTER_DESCRIPTION = createLocalizationString({
	readable = "Sells the Tier 0.5 pieces of your class for gold after you have completed the quests...",
	constant = "SELLS_THE_TIER_0_5_PIECES_OF_YOUR_CLASS_FOR_GOLD_AFTER_DESCRIPTION",
	export = true,
	text = {
		en = "Sells the Tier 0.5 pieces of your class for gold after you have completed the quests for them.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成相应任务后，该商人会以金币出售你所在职业的 T0.5 套装部件。",
		-- TODO: tw = "",
	},
});

-- The Tier 0.5 pieces which Deliana and Mokvar sell for gold. The merchant window only lists those of the player's class.
local TIER_ZERO_POINT_FIVE_VENDOR_ITEMS = {
	227017,	-- Bands of The Five Thunders
	226857,	-- Battleboots of Heroism
	226888,	-- Beastmaster's Belt
	226885,	-- Beastmaster's Bindings
	226887,	-- Beastmaster's Cap
	226883,	-- Beastmaster's Gauntlets
	226884,	-- Beastmaster's Mantle
	226882,	-- Beastmaster's Pants
	226881,	-- Beastmaster's Treads
	226886,	-- Beastmaster's Tunic
	226864,	-- Belt of Heroism
	227001,	-- Bindings of The Five Thunders
	226863,	-- Bracers of Heroism
	227009,	-- Bracers of The Five Thunders
	226862,	-- Breastplate of Heroism
	227024,	-- Chain of The Five Thunders
	226872,	-- Chestguard of Heroism
	227002,	-- Coif of The Five Thunders
	227008,	-- Cord of The Five Thunders
	226860,	-- Crown of Heroism
	227013,	-- Crown of The Five Thunders
	226832,	-- Darkmantle Belt
	226830,	-- Darkmantle Bracers
	226829,	-- Darkmantle Cap
	226831,	-- Darkmantle Footpads
	226828,	-- Darkmantle Grips
	226827,	-- Darkmantle Pants
	226826,	-- Darkmantle Spaulders
	226825,	-- Darkmantle Tunic
	226905,	-- Deathmist Belt
	226907,	-- Deathmist Bracers
	226910,	-- Deathmist Leggings
	226912,	-- Deathmist Mantle
	226908,	-- Deathmist Sandals
	226911,	-- Deathmist Wraps
	227021,	-- Face of The Five Thunders
	226869,	-- Faceguard of Heroism
	226804,	-- Feralheart Armor
	226788,	-- Feralheart Bands
	226782,	-- Feralheart Bindings
	226792,	-- Feralheart Cap
	226780,	-- Feralheart Cord
	226773,	-- Feralheart Cowl
	226783,	-- Feralheart Embrace
	226790,	-- Feralheart Epaulets
	226801,	-- Feralheart Faceguard
	226793,	-- Feralheart Fists
	226774,	-- Feralheart Galoshes
	226784,	-- Feralheart Gauntlets
	226789,	-- Feralheart Girdle
	226802,	-- Feralheart Grips
	226777,	-- Feralheart Hands
	226786,	-- Feralheart Headdress
	226779,	-- Feralheart Kilt
	226799,	-- Feralheart Legguards
	226785,	-- Feralheart Mantle
	226787,	-- Feralheart Pants
	226798,	-- Feralheart Pauldrons
	226781,	-- Feralheart Sandals
	226772,	-- Feralheart Sash
	226778,	-- Feralheart Spaulders
	226803,	-- Feralheart Treads
	226791,	-- Feralheart Trousers
	226795,	-- Feralheart Tunic
	226776,	-- Feralheart Vest
	226797,	-- Feralheart Waistguard
	226794,	-- Feralheart Walkers
	226775,	-- Feralheart Wraps
	226796,	-- Feralheart Wristguards
	227022,	-- Fists of The Five Thunders
	226861,	-- Gauntlets of Heroism
	227006,	-- Gauntlets of The Five Thunders
	227018,	-- Girdle of The Five Thunders
	227014,	-- Grasp of The Five Thunders
	227015,	-- Greaves of The Five Thunders
	226870,	-- Handguards of Heroism
	227005,	-- Kilt of The Five Thunders
	227012,	-- Leggings of The Five Thunders
	226868,	-- Legguards of Heroism
	226859,	-- Legplates of Heroism
	227020,	-- Legplates of The Five Thunders
	227011,	-- Mantle of The Five Thunders
	226867,	-- Pauldrons of Heroism
	227003,	-- Pauldrons of The Five Thunders
	226871,	-- Sabatons of Heroism
	227010,	-- Sash of The Five Thunders
	227007,	-- Slippers of The Five Thunders
	226934,	-- Sorcerer's Belt
	226929,	-- Sorcerer's Bindings
	226935,	-- Sorcerer's Crown
	226930,	-- Sorcerer's Gauntlets
	226933,	-- Sorcerer's Leggings
	226936,	-- Sorcerer's Mantle
	226932,	-- Sorcerer's Robes
	226931,	-- Sorcerer's Sandals
	226971,	-- Soulforge Belt
	226977,	-- Soulforge Bindings
	226970,	-- Soulforge Bracers
	226973,	-- Soulforge Breastplate
	226992,	-- Soulforge Chestguards
	226978,	-- Soulforge Cord
	226981,	-- Soulforge Crown
	226984,	-- Soulforge Embrace
	226979,	-- Soulforge Epaulets
	226989,	-- Soulforge Faceguard
	226982,	-- Soulforge Fists
	226975,	-- Soulforge Gauntlets
	226976,	-- Soulforge Greathelm
	226990,	-- Soulforge Handguards
	226980,	-- Soulforge Leggings
	226988,	-- Soulforge Legguards
	226972,	-- Soulforge Legplates
	226987,	-- Soulforge Pauldrons
	226991,	-- Soulforge Sabatons
	226969,	-- Soulforge Spaulders
	226983,	-- Soulforge Treads
	226986,	-- Soulforge Waistguard
	226974,	-- Soulforge Warboots
	226985,	-- Soulforge Wristguards
	226858,	-- Spaulders of Heroism
	227019,	-- Spaulders of The Five Thunders
	227023,	-- Treads of The Five Thunders
	227016,	-- Tunic of The Five Thunders
	227004,	-- Vest of The Five Thunders
	226948,	-- Virtuous Belt
	226949,	-- Virtuous Bracers
	226954,	-- Virtuous Cord
	226957,	-- Virtuous Cowl
	226947,	-- Virtuous Crown
	226955,	-- Virtuous Epaulets
	226960,	-- Virtuous Gown
	226958,	-- Virtuous Hands
	226956,	-- Virtuous Leggings
	226951,	-- Virtuous Mantle
	226950,	-- Virtuous Mitts
	226945,	-- Virtuous Robe
	226952,	-- Virtuous Sandals
	226946,	-- Virtuous Skirt
	226959,	-- Virtuous Slippers
	226953,	-- Virtuous Wraps
	226866,	-- Waistguard of Heroism
	226865,	-- Wristguards of Heroism
};
root(ROOTS.Instances, n(TIER_ZERO_POINT_FIVE_SETS, {
	n(ACHIEVEMENTS, {
		ach(62054, {	-- Lord Valthalak Laid to Rest
			sourceQuests = {
				84195,	-- Saving the Best for Last [A] (Druid)
				84203,	-- Saving the Best for Last [H] (Druid)
				84196,	-- Saving the Best for Last [A] (Hunter)
				84204,	-- Saving the Best for Last [H] (Hunter)
				84197,	-- Saving the Best for Last [A] (Mage)
				84205,	-- Saving the Best for Last [H] (Mage)
				84198,	-- Saving the Best for Last [A] (Paladin)
				97414,	-- Saving the Best for Last [H] (Paladin)
				84199,	-- Saving the Best for Last [A] (Priest)
				84206,	-- Saving the Best for Last [H] (Priest)
				84200,	-- Saving the Best for Last [A] (Rogue)
				84207,	-- Saving the Best for Last [H] (Rogue)
				97450,	-- Saving the Best for Last [A] (Shaman)
				84208,	-- Saving the Best for Last [H] (Shaman)
				84201,	-- Saving the Best for Last [A] (Warlock)
				84209,	-- Saving the Best for Last [H] (Warlock)
				84202,	-- Saving the Best for Last [A] (Warrior)
				84210,	-- Saving the Best for Last [H] (Warrior)
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
		}),
	}),
	cl(DRUID, {
		{	-- An Earnest Proposition
			allianceQuestData = q(84147, {	-- An Earnest Proposition [A]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
				maps = { MAP.WINTERSPRING, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Winterspring Blood Sample
						provider = { "i", 21928 },	-- Winterspring Blood Sample
						crs = {
							  7445,	-- Elder Shardtooth
							  7431,	-- Frostsaber
							  7430,	-- Frostsaber Cub
							  7433,	-- Frostsaber Huntress
							  7434,	-- Frostsaber Pride Watcher
							  7432,	-- Frostsaber Stalker
							269276,	-- Kamuro
							269275,	-- Kuroma
							  7446,	-- Rabid Shardtooth
							  7444,	-- Shardtooth Bear
							  7443,	-- Shardtooth Mauler
						},
					}),
				},
			}),
			hordeQuestData = q(84155, {	-- An Earnest Proposition [H]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
				maps = { MAP.SILITHUS, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Silithus Venom Sample
						provider = { "i", 22381 },	-- Silithus Venom Sample
						crs = {
							11739,	-- Rock Stalker
							11738,	-- Sand Skitterer
							11737,	-- Stonelash Flayer
							11736,	-- Stonelash Pincer
							11735,	-- Stonelash Scorpid
						},
					}),
				},
			}),
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { DRUID },
			cost = {
				{ "g", 200000 },	-- 20g
			},
			lvl = 58,
			groups = {
				objective(2, {	-- 0/1 Wildheart Bracers
					cost = {{ "i", 16714, 1 }},	-- Wildheart Bracers
				}),
				i(226796),	-- Feralheart Wristguards
				i(226788),	-- Feralheart Bands
				i(226782),	-- Feralheart Bindings
				i(226775),	-- Feralheart Wraps
			},
		},
		{	-- Anthion's Parting Words
			allianceQuestData = q(84179),	-- Anthion's Parting Words [A]
			hordeQuestData = q(84187),	-- Anthion's Parting Words [H]
			qg = 16016,	-- Anthion Harmon
			qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			sourceQuest = 9015,	-- The Challenge
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			maps = {
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { DRUID },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Wildheart Boots
					cost = {{ "i", 16715, 1 }},	-- Wildheart Boots
				}),
				objective(2, {	-- 0/1 Wildheart Kilt
					cost = {{ "i", 16719, 1 }},	-- Wildheart Kilt
				}),
				objective(3, {	-- 0/1 Wildheart Spaulders
					cost = {{ "i", 16718, 1 }},	-- Wildheart Spaulders
				}),
				i(227359, {	-- Feline Boots, Legs, and Shoulders Set
					i(226794),	-- Feralheart Walkers
					i(226791),	-- Feralheart Trousers
					i(226790),	-- Feralheart Epaulets
				}),
				i(227360, {	-- Astral Boots, Legs, and Shoulders Set
					-- Balance
					i(226774),	-- Feralheart Galoshes
					i(226779),	-- Feralheart Kilt
					i(226778),	-- Feralheart Spaulders
				}),
				i(227361, {	-- Guardian's Boots, Legs, and Shoulders Set
					-- Feral Tank
					i(226803),	-- Feralheart Treads
					i(226799),	-- Feralheart Legguards
					i(226798),	-- Feralheart Pauldrons
				}),
				i(227365, {	-- Mender's Boots, Legs, and Shoulders Set
					-- Restoration
					i(226781),	-- Feralheart Sandals
					i(226787),	-- Feralheart Pants
					i(226785),	-- Feralheart Mantle
				}),
			},
		},
		{	-- Just Compensation
			allianceQuestData = q(84163, {	-- Just Compensation [A]
				sourceQuest = 8977,	-- Return to Deliana
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84171, {	-- Just Compensation [H]
				sourceQuest = 8978,	-- Return to Mokvar
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.SCHOLOMANCE,
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { DRUID },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Wildheart Belt
					cost = {{ "i", 16716, 1 }},	-- Wildheart Belt
				}),
				objective(2, {	-- 0/1 Wildheart Gloves
					cost = {{ "i", 16717, 1 }},	-- Wildheart Gloves
				}),
				i(227337, {	-- Feline Gloves and Belt Set
					-- Feral DPS
					i(226793),	-- Feralheart Fists
					i(226789),	-- Feralheart Girdle
				}),
				i(227338, {	-- Astral Gloves and Belt Set
					-- Balance
					i(226777),	-- Feralheart Hands
					i(226772),	-- Feralheart Sash
				}),
				i(227339, {	-- Guardian's Gloves and Belt Set
					-- Feral Tank
					i(226802),	-- Feralheart Grips
					i(226797),	-- Feralheart Waistguard
				}),
				i(227340, {	-- Mender's Gloves and Belt Set
					-- Restoration
					i(226784),	-- Feralheart Gauntlets
					i(226780),	-- Feralheart Cord
				}),
			},
		},
		{	-- Saving the Best for Last
			allianceQuestData = q(84195, {	-- Saving the Best for Last [A]
				sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84203, {	-- Saving the Best for Last [H]
				sourceQuest = 8998,	-- Back to the Beginning [HORDE]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { DRUID },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Wildheart Cowl
					cost = {{ "i", 16720, 1 }},	-- Wildheart Cowl
				}),
				objective(2, {	-- 0/1 Wildheart Vest
					cost = {{ "i", 16706, 1 }},	-- Wildheart Vest
				}),
				i(227383, {	-- Feline Helm and Chestpiece Set
					-- Feral DPS
					i(226792),	-- Feralheart Cap
					i(226795),	-- Feralheart Tunic
				}),
				i(227384, {	-- Astral Helm and Chestpiece Set
					-- Balance
					i(226773),	-- Feralheart Cowl
					i(226776),	-- Feralheart Vest
				}),
				i(227385, {	-- Guardian's Helm and Chestpiece Set
					-- Feral Tank
					i(226801),	-- Feralheart Faceguard
					i(226804),	-- Feralheart Armor
				}),
				i(227387, {	-- Mender's Helm and Chestpiece Set
					-- Restoration
					i(226786),	-- Feralheart Headdress
					i(226783),	-- Feralheart Embrace
				}),
			},
		},
	}),
	cl(HUNTER, {
		{	-- An Earnest Proposition
			allianceQuestData = q(84148, {	-- An Earnest Proposition [A]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
				maps = { MAP.WINTERSPRING, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Winterspring Blood Sample
						provider = { "i", 21928 },	-- Winterspring Blood Sample
						crs = {
							  7445,	-- Elder Shardtooth
							  7431,	-- Frostsaber
							  7430,	-- Frostsaber Cub
							  7433,	-- Frostsaber Huntress
							  7434,	-- Frostsaber Pride Watcher
							  7432,	-- Frostsaber Stalker
							269276,	-- Kamuro
							269275,	-- Kuroma
							  7446,	-- Rabid Shardtooth
							  7444,	-- Shardtooth Bear
							  7443,	-- Shardtooth Mauler
						},
					}),
				},
			}),
			hordeQuestData = q(84156, {	-- An Earnest Proposition [H]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
				maps = { MAP.SILITHUS, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Silithus Venom Sample
						provider = { "i", 22381 },	-- Silithus Venom Sample
						crs = {
							11739,	-- Rock Stalker
							11738,	-- Sand Skitterer
							11737,	-- Stonelash Flayer
							11736,	-- Stonelash Pincer
							11735,	-- Stonelash Scorpid
						},
					}),
				},
			}),
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { HUNTER },
			cost = {
				{ "g", 200000 },	-- 20g
			},
			lvl = 58,
			groups = {
				objective(2, {	-- 0/1 Beaststalker's Bindings
					cost = {{ "i", 16681, 1 }},	-- Beaststalker's Bindings
				}),
				i(226885),	-- Beastmaster's Bindings
			},
		},
		{	-- Anthion's Parting Words
			allianceQuestData = q(84180),	-- Anthion's Parting Words [A]
			hordeQuestData = q(84188),	-- Anthion's Parting Words [H]
			qg = 16016,	-- Anthion Harmon
			qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			sourceQuest = 9015,	-- The Challenge
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			maps = {
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { HUNTER },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Beaststalker's Boots
					cost = {{ "i", 16675, 1 }},	-- Beaststalker's Boots
				}),
				objective(2, {	-- 0/1 Beaststalker's Pants
					cost = {{ "i", 16678, 1 }},	-- Beaststalker's Pants
				}),
				objective(3, {	-- 0/1 Beaststalker's Mantle
					cost = {{ "i", 16679, 1 }},	-- Beaststalker's Mantle
				}),
				i(227366, {	-- Pursuer's Boots, Legs, and Shoulders Set
					-- Ranged DPS
					i(226881),	-- Beastmaster's Treads
					i(226882),	-- Beastmaster's Pants
					i(226884),	-- Beastmaster's Mantle
				}),
			},
		},
		{	-- Just Compensation
			allianceQuestData = q(84164, {	-- Just Compensation [A]
				sourceQuest = 8977,	-- Return to Deliana
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84172, {	-- Just Compensation [H]
				sourceQuest = 8978,	-- Return to Mokvar
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { HUNTER },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Beaststalker's Belt
					cost = {{ "i", 16680, 1 }},	-- Beaststalker's Belt
				}),
				objective(2, {	-- 0/1 Beaststalker's Gloves
					cost = {{ "i", 16676, 1 }},	-- Beaststalker's Gloves
				}),
				i(227341, {	-- Pursuer's Gloves and Belt Set
					-- Ranged DPS
					i(226883),	-- Beastmaster's Gauntlets
					i(226888),	-- Beastmaster's Belt
				}),
			},
		},
		{	-- Saving the Best for Last
			allianceQuestData = q(84196, {	-- Saving the Best for Last [A]
				sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84204, {	-- Saving the Best for Last [H]
				sourceQuest = 8998,	-- Back to the Beginning [HORDE]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { HUNTER },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Beaststalker's Cap
					cost = {{ "i", 16677, 1 }},	-- Beaststalker's Cap
				}),
				objective(2, {	-- 0/1 Beaststalker's Tunic
					cost = {{ "i", 16674, 1 }},	-- Beaststalker's Tunic
				}),
				i(227388, {	-- Pursuer's Helm and Chestpiece Set
					-- Ranged DPS
					i(226887),	-- Beastmaster's Cap
					i(226886),	-- Beastmaster's Tunic
				}),
			},
		},
	}),
	cl(MAGE, {
		{	-- An Earnest Proposition
			allianceQuestData = q(84149, {	-- An Earnest Proposition [A]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
				maps = { MAP.WINTERSPRING, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Winterspring Blood Sample
						provider = { "i", 21928 },	-- Winterspring Blood Sample
						crs = {
							  7445,	-- Elder Shardtooth
							  7431,	-- Frostsaber
							  7430,	-- Frostsaber Cub
							  7433,	-- Frostsaber Huntress
							  7434,	-- Frostsaber Pride Watcher
							  7432,	-- Frostsaber Stalker
							269276,	-- Kamuro
							269275,	-- Kuroma
							  7446,	-- Rabid Shardtooth
							  7444,	-- Shardtooth Bear
							  7443,	-- Shardtooth Mauler
						},
					}),
				},
			}),
			hordeQuestData = q(84157, {	-- An Earnest Proposition [H]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
				maps = { MAP.SILITHUS, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Silithus Venom Sample
						provider = { "i", 22381 },	-- Silithus Venom Sample
						crs = {
							11739,	-- Rock Stalker
							11738,	-- Sand Skitterer
							11737,	-- Stonelash Flayer
							11736,	-- Stonelash Pincer
							11735,	-- Stonelash Scorpid
						},
					}),
				},
			}),
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { MAGE },
			cost = {
				{ "g", 200000 },	-- 20g
			},
			lvl = 58,
			groups = {
				objective(2, {	-- 0/1 Magister's Bindings
					cost = {{ "i", 16683, 1 }},	-- Magister's Bindings
				}),
				i(226929),	-- Sorcerer's Bindings
			},
		},
		{	-- Anthion's Parting Words
			allianceQuestData = q(84181, {	-- Anthion's Parting Words [A]
				qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			}),
			hordeQuestData = q(84189, {	-- Anthion's Parting Words [H]
				qi = 21986,	-- Banner of Provocation (PQI!)
			}),
			qg = 16016,	-- Anthion Harmon
			sourceQuest = 9015,	-- The Challenge
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			maps = { MAP.SCHOLOMANCE, MAP.STRATHOLME },
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { MAGE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Magister's Boots
					cost = {{ "i", 16682, 1 }},	-- Magister's Boots
				}),
				objective(2, {	-- 0/1 Magister's Leggings
					cost = {{ "i", 16687, 1 }},	-- Magister's Leggings
				}),
				objective(3, {	-- 0/1 Magister's Mantle
					cost = {{ "i", 16689, 1 }},	-- Magister's Mantle
				}),
				i(226931),	-- Sorcerer's Sandals
				i(226933),	-- Sorcerer's Leggings
				i(226936),	-- Sorcerer's Mantle
			},
		},
		{	-- Just Compensation
			allianceQuestData = q(84165, {	-- Just Compensation [A]
				sourceQuest = 8977,	-- Return to Deliana
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84173, {	-- Just Compensation [H]
				sourceQuest = 8978,	-- Return to Mokvar
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.SCHOLOMANCE,
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { MAGE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Magister's Belt
					cost = {{ "i", 16685, 1 }},	-- Magister's Belt
				}),
				objective(2, {	-- 0/1 Magister's Gloves
					cost = {{ "i", 16684, 1 }},	-- Magister's Gloves
				}),
				i(226934),	-- Sorcerer's Belt
				i(226930),	-- Sorcerer's Gauntlets
			},
		},
		{	-- Saving the Best for Last
			allianceQuestData = q(84197, {	-- Saving the Best for Last [A]
				sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84205, {	-- Saving the Best for Last [H]
				sourceQuest = 8998,	-- Back to the Beginning [HORDE]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { MAGE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Magister's Crown
					cost = {{ "i", 16686, 1 }},	-- Magister's Crown
				}),
				objective(2, {	-- 0/1 Magister's Robes
					cost = {{ "i", 16688, 1 }},	-- Magister's Robes
				}),
				i(226935),	-- Sorcerer's Crown
				i(226932),	-- Sorcerer's Robes
			},
		},
	}),
	cl(PALADIN, {
		q(84150, {	-- An Earnest Proposition [A]
			qg = 230319,	-- Deliana
			coord = { 43.5, 52.5, MAP.IRONFORGE },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.WINTERSPRING, MAP.SCHOLOMANCE, MAP.STRATHOLME },
			classes = { PALADIN },
			races = ALLIANCE_ONLY,
			cost = {
				{ "g", 200000 },	-- 20g
			},
			lvl = 58,
			groups = {
				objective(1, {	-- 0/15 Winterspring Blood Sample
					provider = { "i", 21928 },	-- Winterspring Blood Sample
					crs = {
						  7445,	-- Elder Shardtooth
						  7431,	-- Frostsaber
						  7430,	-- Frostsaber Cub
						  7433,	-- Frostsaber Huntress
						  7434,	-- Frostsaber Pride Watcher
						  7432,	-- Frostsaber Stalker
						269276,	-- Kamuro
						269275,	-- Kuroma
						  7446,	-- Rabid Shardtooth
						  7444,	-- Shardtooth Bear
						  7443,	-- Shardtooth Mauler
					},
				}),
				objective(2, {	-- 0/1 Lightforge Bracers
					cost = {{ "i", 16722, 1 }},	-- Lightforge Bracers
				}),
				i(226985),	-- Soulforge Wristguards
				i(226977),	-- Soulforge Bindings
				i(226970),	-- Soulforge Bracers
			},
		}),
		q(97411, {	-- An Earnest Proposition [H]
			qg = 230317,	-- Mokvar
			coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.SILITHUS, MAP.SCHOLOMANCE, MAP.STRATHOLME },
			races = HORDE_ONLY,
			cost = { { "g", 200000 } },	-- 20g
			lvl = 58,
			groups = {
				objective(1, {	-- 0/15 Silithus Venom Sample
					provider = { "i", 22381 },	-- Silithus Venom Sample
					crs = {
						11739,	-- Rock Stalker
						11738,	-- Sand Skitterer
						11737,	-- Stonelash Flayer
						11736,	-- Stonelash Pincer
						11735,	-- Stonelash Scorpid
					},
				}),
				objective(2, {	-- 0/1 Lightforge Bracers
					provider = { "i", 16722 },	-- Lightforge Bracers
				}),
				i(226985),	-- Soulforge Wristguards
				i(226977),	-- Soulforge Bindings
				i(226970),	-- Soulforge Bracers
			},
		}),
		q(84182, {	-- Anthion's Parting Words [A]
			qg = 16016,	-- Anthion Harmon
			qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			sourceQuest = 9015,	-- The Challenge
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			classes = { PALADIN },
			races = ALLIANCE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Lightforge Boots
					cost = {{ "i", 16725, 1 }},	-- Lightforge Boots
				}),
				objective(2, {	-- 0/1 Lightforge Legplates
					cost = {{ "i", 16728, 1 }},	-- Lightforge Legplates
				}),
				objective(3, {	-- 0/1 Lightforge Spaulders
					cost = {{ "i", 16729, 1 }},	-- Lightforge Spaulders
				}),
				i(227368, {	-- Merciful Boots, Legs, and Shoulders Set
					-- Holy
					i(226983),	-- Soulforge Treads
					i(226980),	-- Soulforge Leggings
					i(226979),	-- Soulforge Epaulets
				}),
				i(227369, {	-- Radiant Boots, Legs, and Shoulders Set
					-- Retribution
					i(226974),	-- Soulforge Warboots
					i(226972),	-- Soulforge Legplates
					i(226969),	-- Soulforge Spaulders
				}),
				i(227370, {	-- Divine Will Boots, Legs, and Shoulders Set
					-- Protection
					i(226991),	-- Soulforge Sabatons
					i(226988),	-- Soulforge Legguards
					i(226987),	-- Soulforge Pauldrons
				}),
			},
		}),
		q(97413, {	-- Anthion's Parting Words [H]
			qg = 230317,	-- Mokvar
			qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			sourceQuest = 9015,	-- The Challenge
			coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			races = HORDE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Lightforge Boots
					provider = { "i", 16725 },	-- Lightforge Boots
				}),
				objective(2, {	-- 0/1 Lightforge Legplates
					provider = { "i", 16728 },	-- Lightforge Legplates
				}),
				objective(3, {	-- 0/1 Lightforge Spaulders
					provider = { "i", 16729 },	-- Lightforge Spaulders
				}),
				i(227368, {	-- Merciful Boots, Legs, and Shoulders Set
					-- Holy
					i(226983),	-- Soulforge Treads
					i(226980),	-- Soulforge Leggings
					i(226979),	-- Soulforge Epaulets
				}),
				i(227369, {	-- Radiant Boots, Legs, and Shoulders Set
					-- Retribution
					i(226974),	-- Soulforge Warboots
					i(226972),	-- Soulforge Legplates
					i(226969),	-- Soulforge Spaulders
				}),
				i(227370, {	-- Divine Will Boots, Legs, and Shoulders Set
					-- Protection
					i(226991),	-- Soulforge Sabatons
					i(226988),	-- Soulforge Legguards
					i(226987),	-- Soulforge Pauldrons
				}),
			},
		}),
		q(84166, {	-- Just Compensation [A]
			sourceQuest = 8977,	-- Return to Deliana
			qg = 230319,	-- Deliana
			coord = { 43.5, 52.5, MAP.IRONFORGE },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.BLACKROCK_DEPTHS, MAP.STRATHOLME },
			classes = { PALADIN },
			races = ALLIANCE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Lightforge Belt
					cost = {{ "i", 16723, 1 }},	-- Lightforge Belt
				}),
				objective(2, {	-- 0/1 Lightforge Gauntlets
					cost = {{ "i", 16724, 1 }},	-- Lightforge Gauntlets
				}),
				i(227343, {	-- Merciful Gloves and Belt Set
					-- Holy
					i(226982),	-- Soulforge Fists
					i(226978),	-- Soulforge Cord
				}),
				i(227344, {	-- Radiant Gloves and Belt Set
					-- Retribution
					i(226975),	-- Soulforge Gauntlets
					i(226971),	-- Soulforge Belt
				}),
				i(227345, {	-- Divine Will Gloves and Belt Set
					-- Protection
					i(226990),	-- Soulforge Handguards
					i(226986),	-- Soulforge Waistguard
				}),
			},
		}),
		q(97412, {	-- Just Compensation [H]
			sourceQuest = 8978,	-- Return to Mokvar
			qg = 230317,	-- Mokvar
			coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.STRATHOLME },
			races = HORDE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Lightforge Belt
					provider = { "i", 16723 },	-- Lightforge Belt
				}),
				objective(2, {	-- 0/1 Lightforge Gauntlets
					provider = { "i", 16724 },	-- Lightforge Gauntlets
				}),
				i(227343, {	-- Merciful Gloves and Belt Set
					-- Holy
					i(226982),	-- Soulforge Fists
					i(226978),	-- Soulforge Cord
				}),
				i(227344, {	-- Radiant Gloves and Belt Set
					-- Retribution
					i(226975),	-- Soulforge Gauntlets
					i(226971),	-- Soulforge Belt
				}),
				i(227345, {	-- Divine Will Gloves and Belt Set
					-- Protection
					i(226990),	-- Soulforge Handguards
					i(226986),	-- Soulforge Waistguard
				}),
			},
		}),
		q(84198, {	-- Saving the Best for Last [A]
			sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
			qg = 230319,	-- Deliana
			coord = { 43.5, 52.5, MAP.IRONFORGE },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			classes = { PALADIN },
			races = ALLIANCE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Lightforge Helm
					cost = {{ "i", 16727, 1 }},	-- Lightforge Helm
				}),
				objective(2, {	-- 0/1 Lightforge Breastplate
					cost = {{ "i", 16726, 1 }},	-- Lightforge Breastplate
				}),
				i(227390, {	-- Merciful Helm and Chestpiece Set
					-- Holy
					i(226981),	-- Soulforge Crown
					i(226984),	-- Soulforge Embrace
				}),
				i(227391, {	-- Radiant Helm and Chestpiece Set
					-- Retribution
					i(226976),	-- Soulforge Greathelm
					i(226973),	-- Soulforge Breastplate
				}),
				i(227392, {	-- Divine Will Helm and Chestpiece Set
					-- Protection
					i(226989),	-- Soulforge Faceguard
					i(226992),	-- Soulforge Chestguards
				}),
			},
		}),
		q(97414, {	-- Saving the Best for Last [H]
			sourceQuest = 8998,	-- Back to the Beginning [HORDE]
			qg = 230317,	-- Mokvar
			coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			races = HORDE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Lightforge Helm
					provider = { "i", 16727 },	-- Lightforge Helm
				}),
				objective(2, {	-- 0/1 Lightforge Breastplate
					provider = { "i", 16726 },	-- Lightforge Breastplate
				}),
				i(227390, {	-- Merciful Helm and Chestpiece Set
					-- Holy
					i(226981),	-- Soulforge Crown
					i(226984),	-- Soulforge Embrace
				}),
				i(227391, {	-- Radiant Helm and Chestpiece Set
					-- Retribution
					i(226976),	-- Soulforge Greathelm
					i(226973),	-- Soulforge Breastplate
				}),
				i(227392, {	-- Divine Will Helm and Chestpiece Set
					-- Protection
					i(226989),	-- Soulforge Faceguard
					i(226992),	-- Soulforge Chestguards
				}),
			},
		}),
	}),
	cl(PRIEST, {
		{	-- An Earnest Proposition
			allianceQuestData = q(84151, {	-- An Earnest Proposition [A]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
				maps = { MAP.WINTERSPRING, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Winterspring Blood Sample
						provider = { "i", 21928 },	-- Winterspring Blood Sample
						crs = {
							  7445,	-- Elder Shardtooth
							  7431,	-- Frostsaber
							  7430,	-- Frostsaber Cub
							  7433,	-- Frostsaber Huntress
							  7434,	-- Frostsaber Pride Watcher
							  7432,	-- Frostsaber Stalker
							269276,	-- Kamuro
							269275,	-- Kuroma
							  7446,	-- Rabid Shardtooth
							  7444,	-- Shardtooth Bear
							  7443,	-- Shardtooth Mauler
						},
					}),
				},
			}),
			hordeQuestData = q(84158, {	-- An Earnest Proposition [H]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
				maps = { MAP.SILITHUS, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Silithus Venom Sample
						provider = { "i", 22381 },	-- Silithus Venom Sample
						crs = {
							11739,	-- Rock Stalker
							11738,	-- Sand Skitterer
							11737,	-- Stonelash Flayer
							11736,	-- Stonelash Pincer
							11735,	-- Stonelash Scorpid
						},
					}),
				},
			}),
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { PRIEST },
			cost = {
				{ "g", 200000 },	-- 20g
			},
			lvl = 58,
			groups = {
				objective(2, {	-- 0/1 Devout Bracers
					cost = {{ "i", 16697, 1 }},	-- Devout Bracers
				}),
				i(226953),	-- Virtuous Wraps
				i(226949),	-- Virtuous Bracers
			},
		},
		{	-- Anthion's Parting Words
			allianceQuestData = q(84183),	-- Anthion's Parting Words [A]
			hordeQuestData = q(84190),	-- Anthion's Parting Words [H]
			qg = 16016,	-- Anthion Harmon
			qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			sourceQuest = 9015,	-- The Challenge
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			maps = {
				MAP.SCHOLOMANCE,
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { PRIEST },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Devout Sandals
					cost = {{ "i", 16691, 1 }},	-- Devout Sandals
				}),
				objective(2, {	-- 0/1 Devout Skirt
					cost = {{ "i", 16694, 1 }},	-- Devout Skirt
				}),
				objective(3, {	-- 0/1 Devout Mantle
					cost = {{ "i", 16695, 1 }},	-- Devout Mantle
				}),
				i(227371, {	-- Dawn Boots, Legs, and Shoulders Set
					-- Healer
					i(226952),	-- Virtuous Sandals
					i(226946),	-- Virtuous Skirt
					i(226951),	-- Virtuous Mantle
				}),
				i(227372, {	-- Twilight Boots, Legs, and Shoulders Set
					-- Shadow
					i(226959),	-- Virtuous Slippers
					i(226956),	-- Virtuous Leggings
					i(226955),	-- Virtuous Epaulets
				}),
			},
		},
		{	-- Just Compensation
			allianceQuestData = q(84167, {	-- Just Compensation [A]
				sourceQuest = 8977,	-- Return to Deliana
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84174, {	-- Just Compensation [H]
				sourceQuest = 8978,	-- Return to Mokvar
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { PRIEST },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Devout Belt
					cost = {{ "i", 16696, 1 }},	-- Devout Belt
				}),
				objective(2, {	-- 0/1 Devout Gloves
					cost = {{ "i", 16692, 1 }},	-- Devout Gloves
				}),
				i(227346, {	-- Dawn Gloves and Belt Set
					-- Healer
					i(226950),	-- Virtuous Mitts
					i(226948),	-- Virtuous Belt
				}),
				i(227347, {	-- Twilight Gloves and Belt Set
					-- Shadow
					i(226958),	-- Virtuous Hands
					i(226954),	-- Virtuous Cord
				}),
			},
		},
		{	-- Saving the Best for Last
			allianceQuestData = q(84199, {	-- Saving the Best for Last [A]
				sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84206, {	-- Saving the Best for Last [H]
				sourceQuest = 8998,	-- Back to the Beginning [HORDE]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { PRIEST },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Devout Crown
					cost = {{ "i", 16693, 1 }},	-- Devout Crown
				}),
				objective(2, {	-- 0/1 Devout Robe
					cost = {{ "i", 16690, 1 }},	-- Devout Robe
				}),
				i(227393, {	-- Dawn Helm and Chestpiece Set
					-- Healer
					i(226947),	-- Virtuous Crown
					i(226945),	-- Virtuous Robe
				}),
				i(227394, {	-- Twilight Helm and Chestpiece Set
					-- Shadow
					i(226957),	-- Virtuous Cowl
					i(226960),	-- Virtuous Gown
				}),
			},
		},
	}),
	cl(ROGUE, {
		{	-- An Earnest Proposition
			allianceQuestData = q(84152, {	-- An Earnest Proposition [A]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
				maps = { MAP.WINTERSPRING, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Winterspring Blood Sample
						provider = { "i", 21928 },	-- Winterspring Blood Sample
						crs = {
							  7445,	-- Elder Shardtooth
							  7431,	-- Frostsaber
							  7430,	-- Frostsaber Cub
							  7433,	-- Frostsaber Huntress
							  7434,	-- Frostsaber Pride Watcher
							  7432,	-- Frostsaber Stalker
							269276,	-- Kamuro
							269275,	-- Kuroma
							  7446,	-- Rabid Shardtooth
							  7444,	-- Shardtooth Bear
							  7443,	-- Shardtooth Mauler
						},
					}),
				},
			}),
			hordeQuestData = q(84159, {	-- An Earnest Proposition [H]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
				maps = { MAP.SILITHUS, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Silithus Venom Sample
						provider = { "i", 22381 },	-- Silithus Venom Sample
						crs = {
							11739,	-- Rock Stalker
							11738,	-- Sand Skitterer
							11737,	-- Stonelash Flayer
							11736,	-- Stonelash Pincer
							11735,	-- Stonelash Scorpid
						},
					}),
				},
			}),
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { ROGUE },
			cost = {
				{ "g", 200000 },	-- 20g
			},
			lvl = 58,
			groups = {
				objective(2, {	-- 0/1 Shadowcraft Bracers
					cost = {{ "i", 16710, 1 }},	-- Shadowcraft Bracers
				}),
				i(226830),	-- Darkmantle Bracers
			},
		},
		{	-- Anthion's Parting Words
			allianceQuestData = q(84184),	-- Anthion's Parting Words [A]
			hordeQuestData = q(84191),	-- Anthion's Parting Words [H]
			qg = 16016,	-- Anthion Harmon
			qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			sourceQuest = 9015,	-- The Challenge
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			maps = { MAP.SCHOLOMANCE, MAP.STRATHOLME },
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { ROGUE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Shadowcraft Boots
					cost = {{ "i", 16711, 1 }},	-- Shadowcraft Boots
				}),
				objective(2, {	-- 0/1 Shadowcraft Pants
					cost = {{ "i", 16709, 1 }},	-- Shadowcraft Pants
				}),
				objective(3, {	-- 0/1 Shadowcraft Spaulders
					cost = {{ "i", 16708, 1 }},	-- Shadowcraft Spaulders
				}),
				i(227373, {	-- Thrill's Boots, Legs, and Shoulders Set
					-- Melee DPS
					i(226831),	-- Darkmantle Footpads
					i(226827),	-- Darkmantle Pants
					i(226826),	-- Darkmantle Spaulders
				}),
			},
		},
		{	-- Just Compensation
			allianceQuestData = q(84168, {	-- Just Compensation [A]
				sourceQuest = 8977,	-- Return to Deliana
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84175, {	-- Just Compensation [H]
				sourceQuest = 8978,	-- Return to Mokvar
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { ROGUE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Shadowcraft Belt
					cost = {{ "i", 16713, 1 }},	-- Shadowcraft Belt
				}),
				objective(2, {	-- 0/1 Shadowcraft Gloves
					cost = {{ "i", 16712, 1 }},	-- Shadowcraft Gloves
				}),
				i(227348, {	-- Thrill's Gloves and Belt Set
					-- Melee DPS
					i(226828),	-- Darkmantle Grips
					i(226832),	-- Darkmantle Belt
				}),
			},
		},
		{	-- Saving the Best for Last
			allianceQuestData = q(84200, {	-- Saving the Best for Last [A]
				sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84207, {	-- Saving the Best for Last [H]
				sourceQuest = 8998,	-- Back to the Beginning [HORDE]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { ROGUE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Shadowcraft Cap
					cost = {{ "i", 16707, 1 }},	-- Shadowcraft Cap
				}),
				objective(2, {	-- 0/1 Shadowcraft Tunic
					cost = {{ "i", 16721, 1 }},	-- Shadowcraft Tunic
				}),
				i(227395, {	-- Thrill's Helm and Chestpiece Set
					-- Melee DPS
					i(226829),	-- Darkmantle Cap
					i(226825),	-- Darkmantle Tunic
				}),
			},
		},
	}),
	cl(SHAMAN, {
		q(97447, {	-- An Earnest Proposition [A]
			qg = 230319,	-- Deliana
			coord = { 42.4, 52.2, MAP.IRONFORGE },
			timeline = { TIMELINE.ADDED_1_60_1 },
			races = ALLIANCE_ONLY,
			cost = { { "g", 200000 } },	-- 20g
			lvl = 58,
			groups = {
				objective(1, {	-- 0/15 Winterspring Blood Sample
					provider = { "i", 21928 },	-- Winterspring Blood Sample
					crs = {
						  7445,	-- Elder Shardtooth
						  7431,	-- Frostsaber
						  7430,	-- Frostsaber Cub
						  7433,	-- Frostsaber Huntress
						  7434,	-- Frostsaber Pride Watcher
						  7432,	-- Frostsaber Stalker
						269276,	-- Kamuro
						269275,	-- Kuroma
						  7446,	-- Rabid Shardtooth
						  7444,	-- Shardtooth Bear
						  7443,	-- Shardtooth Mauler
					},
				}),
				objective(2, {	-- 0/1 Bindings of Elements
					provider = { "i", 16671 },	-- Bindings of Elements
				}),
				i(227001),	-- Bindings of The Five Thunders
				i(227009),	-- Bracers of The Five Thunders
				i(227017),	-- Bands of The Five Thunders
			},
		}),
		q(84160, {	-- An Earnest Proposition [H]
			qg = 230317,	-- Mokvar
			coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.SILITHUS, MAP.SCHOLOMANCE, MAP.STRATHOLME },
			classes = { SHAMAN },
			races = HORDE_ONLY,
			cost = {
				{ "g", 200000 },	-- 20g
			},
			lvl = 58,
			groups = {
				objective(1, {	-- 0/15 Silithus Venom Sample
					provider = { "i", 22381 },	-- Silithus Venom Sample
					crs = {
						11739,	-- Rock Stalker
						11738,	-- Sand Skitterer
						11737,	-- Stonelash Flayer
						11736,	-- Stonelash Pincer
						11735,	-- Stonelash Scorpid
					},
				}),
				objective(2, {	-- 0/1 Bindings of Elements
					cost = {{ "i", 16671, 1 }},	-- Bindings of Elements
				}),
				i(227001),	-- Bindings of The Five Thunders
				i(227009),	-- Bracers of The Five Thunders
				i(227017),	-- Bands of The Five Thunders
			},
		}),
		q(97449, {	-- Anthion's Parting Words [A]
			qg = 230319,	-- Deliana
			qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			sourceQuest = 9015,	-- The Challenge
			coord = { 42.4, 52.2, MAP.IRONFORGE },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			races = ALLIANCE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Boots of Elements
					provider = { "i", 16670 },	-- Boots of Elements
				}),
				objective(2, {	-- 0/1 Kilt of Elements
					provider = { "i", 16668 },	-- Kilt of Elements
				}),
				objective(3, {	-- 0/1 Pauldrons of Elements
					provider = { "i", 16669 },	-- Pauldrons of Elements
				}),
				i(227375, {	-- Relief's Boots, Legs, and Shoulders Set
					-- Restoration
					i(227015),	-- Greaves of The Five Thunders
					i(227012),	-- Leggings of The Five Thunders
					i(227011),	-- Mantle of The Five Thunders
				}),
				i(227376, {	-- Eruption's Boots, Legs, and Shoulders Set
					-- Elemental
					i(227007),	-- Slippers of The Five Thunders
					i(227005),	-- Kilt of The Five Thunders
					i(227003),	-- Pauldrons of The Five Thunders
				}),
				i(227377, {	-- Impact's Boots, Legs, and Shoulders Set
					-- Enhancement DPS
					i(227023),	-- Treads of The Five Thunders
					i(227020),	-- Legplates of The Five Thunders
					i(227019),	-- Spaulders of The Five Thunders
				}),
			},
		}),
		q(84192, {	-- Anthion's Parting Words [H]
			qg = 16016,	-- Anthion Harmon
			qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			sourceQuest = 9015,	-- The Challenge
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			classes = { SHAMAN },
			races = HORDE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Boots of Elements
					cost = {{ "i", 16670, 1 }},	-- Boots of Elements
				}),
				objective(2, {	-- 0/1 Kilt of Elements
					cost = {{ "i", 16668, 1 }},	-- Kilt of Elements
				}),
				objective(3, {	-- 0/1 Pauldrons of Elements
					cost = {{ "i", 16669, 1 }},	-- Pauldrons of Elements
				}),
				i(227375, {	-- Relief's Boots, Legs, and Shoulders Set
					-- Restoration
					i(227015),	-- Greaves of The Five Thunders
					i(227012),	-- Leggings of The Five Thunders
					i(227011),	-- Mantle of The Five Thunders
				}),
				i(227376, {	-- Eruption's Boots, Legs, and Shoulders Set
					-- Elemental
					i(227007),	-- Slippers of The Five Thunders
					i(227005),	-- Kilt of The Five Thunders
					i(227003),	-- Pauldrons of The Five Thunders
				}),
				i(227377, {	-- Impact's Boots, Legs, and Shoulders Set
					-- Enhancement DPS
					i(227023),	-- Treads of The Five Thunders
					i(227020),	-- Legplates of The Five Thunders
					i(227019),	-- Spaulders of The Five Thunders
				}),
			},
		}),
		q(97448, {	-- Just Compensation [A]
			sourceQuest = 8977,	-- Return to Deliana
			qg = 230319,	-- Deliana
			coord = { 42.4, 52.2, MAP.IRONFORGE },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MAP.BLACKROCK_SPIRE },
			races = ALLIANCE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Cord of Elements
					provider = { "i", 16673 },	-- Cord of Elements
				}),
				objective(2, {	-- 0/1 Gauntlets of Elements
					provider = { "i", 16672 },	-- Gauntlets of Elements
				}),
				i(227350, {	-- Relief's Gloves and Belt Set
					-- Restoration
					i(227014),	-- Grasp of The Five Thunders
					i(227010),	-- Sash of The Five Thunders
				}),
				i(227351, {	-- Eruption's Gloves and Belt Set
					-- Elemental
					i(227006),	-- Gauntlets of The Five Thunders
					i(227008),	-- Cord of The Five Thunders
				}),
				i(227352, {	-- Impact's Gloves and Belt Set
					-- Enhancement DPS
					i(227022),	-- Fists of The Five Thunders
					i(227018),	-- Girdle of The Five Thunders
				}),
			},
		}),
		q(84176, {	-- Just Compensation [H]
			sourceQuest = 8978,	-- Return to Mokvar
			qg = 230317,	-- Mokvar
			coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.BLACKROCK_SPIRE,
			},
			classes = { SHAMAN },
			races = HORDE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Cord of Elements
					cost = {{ "i", 16673, 1 }},	-- Cord of Elements
				}),
				objective(2, {	-- 0/1 Gauntlets of Elements
					cost = {{ "i", 16672, 1 }},	-- Gauntlets of Elements
				}),
				i(227350, {	-- Relief's Gloves and Belt Set
					-- Restoration
					i(227014),	-- Grasp of The Five Thunders
					i(227010),	-- Sash of The Five Thunders
				}),
				i(227351, {	-- Eruption's Gloves and Belt Set
					-- Elemental
					i(227006),	-- Gauntlets of The Five Thunders
					i(227008),	-- Cord of The Five Thunders
				}),
				i(227352, {	-- Impact's Gloves and Belt Set
					-- Enhancement DPS
					i(227022),	-- Fists of The Five Thunders
					i(227018),	-- Girdle of The Five Thunders
				}),
			},
		}),
		q(97450, {	-- Saving the Best for Last [A]
			sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
			qg = 230319,	-- Deliana
			coord = { 42.4, 52.2, MAP.IRONFORGE },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			races = ALLIANCE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Coif of Elements
					provider = { "i", 16667 },	-- Coif of Elements
				}),
				objective(2, {	-- 0/1 Vest of Elements
					provider = { "i", 16666 },	-- Vest of Elements
				}),
				i(227397, {	-- Relief's Helm and Chestpiece Set
					-- Restoration
					i(227013),	-- Crown of The Five Thunders
					i(227016),	-- Tunic of The Five Thunders
				}),
				i(227398, {	-- Eruption's Helm and Chestpiece Set
					-- Elemental
					i(227002),	-- Coif of The Five Thunders
					i(227004),	-- Vest of The Five Thunders
				}),
				i(227399, {	-- Impact's Helm and Chestpiece Set
					-- Enhancement DPS
					i(227021),	-- Face of The Five Thunders
					i(227024),	-- Chain of The Five Thunders
				}),
			},
		}),
		q(84208, {	-- Saving the Best for Last [H]
			sourceQuest = 8998,	-- Back to the Beginning [HORDE]
			qg = 230317,	-- Mokvar
			coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			classes = { SHAMAN },
			races = HORDE_ONLY,
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Coif of Elements
					cost = {{ "i", 16667, 1 }},	-- Coif of Elements
				}),
				objective(2, {	-- 0/1 Vest of Elements
					cost = {{ "i", 16666, 1 }},	-- Vest of Elements
				}),
				i(227397, {	-- Relief's Helm and Chestpiece Set
					-- Restoration
					i(227013),	-- Crown of The Five Thunders
					i(227016),	-- Tunic of The Five Thunders
				}),
				i(227398, {	-- Eruption's Helm and Chestpiece Set
					-- Elemental
					i(227002),	-- Coif of The Five Thunders
					i(227004),	-- Vest of The Five Thunders
				}),
				i(227399, {	-- Impact's Helm and Chestpiece Set
					-- Enhancement DPS
					i(227021),	-- Face of The Five Thunders
					i(227024),	-- Chain of The Five Thunders
				}),
			},
		}),
	}),
	cl(WARLOCK, {
		{	-- An Earnest Proposition
			allianceQuestData = q(84153, {	-- An Earnest Proposition [A]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
				maps = { MAP.WINTERSPRING, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Winterspring Blood Sample
						provider = { "i", 21928 },	-- Winterspring Blood Sample
						crs = {
							  7445,	-- Elder Shardtooth
							  7431,	-- Frostsaber
							  7430,	-- Frostsaber Cub
							  7433,	-- Frostsaber Huntress
							  7434,	-- Frostsaber Pride Watcher
							  7432,	-- Frostsaber Stalker
							269276,	-- Kamuro
							269275,	-- Kuroma
							  7446,	-- Rabid Shardtooth
							  7444,	-- Shardtooth Bear
							  7443,	-- Shardtooth Mauler
						},
					}),
				},
			}),
			hordeQuestData = q(84161, {	-- An Earnest Proposition [H]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
				maps = { MAP.SILITHUS, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Silithus Venom Sample
						provider = { "i", 22381 },	-- Silithus Venom Sample
						crs = {
							11739,	-- Rock Stalker
							11738,	-- Sand Skitterer
							11737,	-- Stonelash Flayer
							11736,	-- Stonelash Pincer
							11735,	-- Stonelash Scorpid
						},
					}),
				},
			}),
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { WARLOCK },
			cost = {
				{ "g", 200000 },	-- 20g
			},
			lvl = 58,
			groups = {
				objective(2, {	-- 0/1 Dreadmist Bracers
					cost = {{ "i", 16703, 1 }},	-- Dreadmist Bracers
				}),
				i(226907),	-- Deathmist Bracers
			},
		},
		{	-- Anthion's Parting Words
			allianceQuestData = q(84185),	-- Anthion's Parting Words [A]
			hordeQuestData = q(84193),	-- Anthion's Parting Words [H]
			qg = 16016,	-- Anthion Harmon
			qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			sourceQuest = 9015,	-- The Challenge
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			maps = { MAP.SCHOLOMANCE, MAP.STRATHOLME },
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { WARLOCK },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Dreadmist Sandals
					cost = {{ "i", 16704, 1 }},	-- Dreadmist Sandals
				}),
				objective(2, {	-- 0/1 Dreadmist Leggings
					cost = {{ "i", 16699, 1 }},	-- Dreadmist Leggings
				}),
				objective(3, {	-- 0/1 Dreadmist Mantle
					cost = {{ "i", 16701, 1 }},	-- Dreadmist Mantle
				}),
				i(227379, {	-- Corrupted Boots, Legs, and Shoulders Set
					-- Ranged DPS
					i(226908),	-- Deathmist Sandals
					i(226910),	-- Deathmist Leggings
					i(226912),	-- Deathmist Mantle
				}),
			},
		},
		{	-- Just Compensation
			allianceQuestData = q(84169, {	-- Just Compensation [A]
				sourceQuest = 8977,	-- Return to Deliana
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84177, {	-- Just Compensation [H]
				sourceQuest = 8978,	-- Return to Mokvar
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = { MAP.SCHOLOMANCE, MAP.STRATHOLME },
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { WARLOCK },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Dreadmist Belt
					cost = {{ "i", 16702, 1 }},	-- Dreadmist Belt
				}),
				objective(2, {	-- 0/1 Dreadmist Wraps
					cost = {{ "i", 16705, 1 }},	-- Dreadmist Wraps
				}),
				i(227354, {	-- Corrupted Gloves and Belt Set
					-- Ranged DPS
					i(226911),	-- Deathmist Wraps
					i(226905),	-- Deathmist Belt
				}),
			},
		},
		{	-- Saving the Best for Last
			allianceQuestData = q(84201, {	-- Saving the Best for Last [A]
				sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84209, {	-- Saving the Best for Last [H]
				sourceQuest = 8998,	-- Back to the Beginning [HORDE]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { WARLOCK },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Dreadmist Mask
					cost = {{ "i", 16698, 1 }},	-- Dreadmist Mask
				}),
				objective(2, {	-- 0/1 Dreadmist Robe
					cost = {{ "i", 16700, 1 }},	-- Dreadmist Robe
				}),
				i(227401, {	-- Corrupted Helm and Chestpiece Set
					-- Ranged DPS
					i(226909),	-- Deathmist Mask
					i(226906),	-- Deathmist Robe
				}),
			},
		},
	}),
	cl(WARRIOR, {
		{	-- An Earnest Proposition
			allianceQuestData = q(84154, {	-- An Earnest Proposition [A]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
				maps = { MAP.WINTERSPRING, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Winterspring Blood Sample
						provider = { "i", 21928 },	-- Winterspring Blood Sample
						crs = {
							  7445,	-- Elder Shardtooth
							  7431,	-- Frostsaber
							  7430,	-- Frostsaber Cub
							  7433,	-- Frostsaber Huntress
							  7434,	-- Frostsaber Pride Watcher
							  7432,	-- Frostsaber Stalker
							269276,	-- Kamuro
							269275,	-- Kuroma
							  7446,	-- Rabid Shardtooth
							  7444,	-- Shardtooth Bear
							  7443,	-- Shardtooth Mauler
						},
					}),
				},
			}),
			hordeQuestData = q(84162, {	-- An Earnest Proposition [H]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
				maps = { MAP.SILITHUS, MAP.SCHOLOMANCE, MAP.STRATHOLME },
				groups = {
					objective(1, {	-- 0/15 Silithus Venom Sample
						provider = { "i", 22381 },	-- Silithus Venom Sample
						crs = {
							11739,	-- Rock Stalker
							11738,	-- Sand Skitterer
							11737,	-- Stonelash Flayer
							11736,	-- Stonelash Pincer
							11735,	-- Stonelash Scorpid
						},
					}),
				},
			}),
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { WARRIOR },
			cost = {
				{ "g", 200000 },	-- 20g
			},
			lvl = 58,
			groups = {
				objective(2, {	-- 0/1 Bracers of Valor
					cost = {{ "i", 16735, 1 }},	-- Bracers of Valor
				}),
				i(226865),	-- Wristguards of Heroism
				i(226863),	-- Bracers of Heroism
			},
		},
		{	-- Anthion's Parting Words
			allianceQuestData = q(84186),	-- Anthion's Parting Words [A]
			hordeQuestData = q(84194),	-- Anthion's Parting Words [H]
			qg = 16016,	-- Anthion Harmon
			qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
			sourceQuest = 9015,	-- The Challenge
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			maps = {
				MAP.SCHOLOMANCE,
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { WARRIOR },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Boots of Valor
					cost = {{ "i", 16734, 1 }},	-- Boots of Valor
				}),
				objective(2, {	-- 0/1 Legplates of Valor
					cost = {{ "i", 16732, 1 }},	-- Legplates of Valor
				}),
				objective(3, {	-- 0/1 Spaulders of Valor
					cost = {{ "i", 16733, 1 }},	-- Spaulders of Valor
				}),
				i(227381, {	-- Immoveable Boots, Legs, and Shoulders Set
					-- Tank
					i(226871),	-- Sabatons of Heroism
					i(226868),	-- Legguards of Heroism
					i(226867),	-- Pauldrons of Heroism
				}),
				i(227382, {	-- Unstoppable Boots, Legs, and Shoulders Set
					-- Melee DPS
					i(226857),	-- Battleboots of Heroism
					i(226859),	-- Legplates of Heroism
					i(226858),	-- Spaulders of Heroism
				}),
			},
		},
		{	-- Just Compensation
			allianceQuestData = q(84170, {	-- Just Compensation [A]
				sourceQuest = 8977,	-- Return to Deliana
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84178, {	-- Just Compensation [H]
				sourceQuest = 8978,	-- Return to Mokvar
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.STRATHOLME,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { WARRIOR },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Belt of Valor
					cost = {{ "i", 16736, 1 }},	-- Belt of Valor
				}),
				objective(2, {	-- 0/1 Gauntlets of Valor
					cost = {{ "i", 16737, 1 }},	-- Gauntlets of Valor
				}),
				i(227356, {	-- Immoveable Gloves and Belt Set
					-- Protection
					i(226870),	-- Handguards of Heroism
					i(226866),	-- Waistguard of Heroism
				}),
				i(227357, {	-- Unstoppable Gloves and Belt Set
					-- Melee DPS
					i(226861),	-- Gauntlets of Heroism
					i(226864),	-- Belt of Heroism
				}),
			},
		},
		{	-- Saving the Best for Last
			allianceQuestData = q(84202, {	-- Saving the Best for Last [A]
				sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
				qg = 230319,	-- Deliana
				coord = { 43.5, 52.5, MAP.IRONFORGE },
			}),
			hordeQuestData = q(84210, {	-- Saving the Best for Last [H]
				sourceQuest = 8998,	-- Back to the Beginning [HORDE]
				qg = 230317,	-- Mokvar
				coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.SCHOLOMANCE,
				MAP.BLACKROCK_SPIRE,
			},
			timeline = { TIMELINE.ADDED_1_60_1 },
			classes = { WARRIOR },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Helm of Valor
					cost = {{ "i", 16731, 1 }},	-- Helm of Valor
				}),
				objective(2, {	-- 0/1 Breastplate of Valor
					cost = {{ "i", 16730, 1 }},	-- Breastplate of Valor
				}),
				i(227403, {	-- Immoveable Helm and Chestpiece Set
					-- Protection
					i(226869),	-- Faceguard of Heroism
					i(226872),	-- Chestguard of Heroism
				}),
				i(227404, {	-- Unstoppable Helm and Chestpiece Set
					-- Melee DPS
					i(226860),	-- Crown of Heroism
					i(226862),	-- Breastplate of Heroism
				}),
			},
		},
	}),
	n(QUESTS, {
		q(8925, {	-- A Portable Power Source
			sourceQuest = 8924,	-- Hunting for Ectoplasm
			qg = 16014,	-- Mux Manascrambler
			coord = { 52.4, 27.2, MAP.TANARIS },
			maps = { MAP.BURNING_STEPPES },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Magma Core
					provider = { "i", 21938 },	-- Magma Core
					coord = { 36.0, 56.4, MAP.BURNING_STEPPES },
					cr = 16043,	-- Magma Lord Bokk
				}),
			},
		}),
		q(8928, {	-- A Shifty Merchant
			sourceQuest = 8925,	-- A Portable Power Source
			qg = 16014,	-- Mux Manascrambler
			coord = { 52.4, 27.2, MAP.TANARIS },
			maps = { MAP.WINTERSPRING },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Fel Elemental Rod
					cost = {{ "i", 21939, 1 }},	-- Fel Elemental Rod
				}),
			},
		}),
		{	-- A Supernatural Device
			allianceQuestData = q(8922, {	-- A Supernatural Device [A]
				sourceQuests = {
					84147,	-- An Earnest Proposition [DRUID]
					84148,	-- An Earnest Proposition [HUNTER]
					84149,	-- An Earnest Proposition [MAGE]
					84150,	-- An Earnest Proposition [PALADIN]
					84151,	-- An Earnest Proposition [PRIEST]
					84152,	-- An Earnest Proposition [ROGUE]
					97447,	-- An Earnest Proposition [SHAMAN]
					84153,	-- An Earnest Proposition [WARLOCK]
					84154,	-- An Earnest Proposition [WARRIOR]
				},
				qgs = {
					16013,	-- Deliana
					230319,	-- Deliana
				},
				qi = 21985,	-- Sealed Blood Container
				coord = { 43.5, 52.6, MAP.IRONFORGE },
			}),
			hordeQuestData = q(8923, {	-- A Supernatural Device [H]
				sourceQuests = {
					84155,	-- An Earnest Proposition [DRUID]
					84156,	-- An Earnest Proposition [HUNTER]
					84157,	-- An Earnest Proposition [MAGE]
					97411,	-- An Earnest Proposition [PALADIN]
					84158,	-- An Earnest Proposition [PRIEST]
					84159,	-- An Earnest Proposition [ROGUE]
					84160,	-- An Earnest Proposition [SHAMAN]
					84161,	-- An Earnest Proposition [WARLOCK]
					84162,	-- An Earnest Proposition [WARRIOR]
				},
				qgs = {
					16012,	-- Mokvar
					230317,	-- Mokvar
				},
				qi = 22382,	-- Sealed Venom Container
				coord = { 35.0, 38.3, MAP.ORGRIMMAR },
			}),
			maps = { MAP.TANARIS },
			lvl = 58,
		},
		q(8948, {	-- Anthion's Old Friend
			sourceQuest = 8947,	-- Anthion's Strange Request
			qg = 16016,	-- Anthion Harmon
			qi = 21983,	-- Incomplete Banner of Provocation
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			maps = {
				MAP.DIRE_MAUL,
				235,	-- Gordok Commons
				236,	-- Capital Gardens
				237,	-- Court of the Highborne
				238,	-- Prison of Immol'Thar
			},
			lvl = 58,
		}),
		q(8947, {	-- Anthion's Strange Request
			sourceQuest = 8946,	-- Proof of Life
			qg = 16016,	-- Anthion Harmon
			coord = { 26.2, 11.3, MAP.EASTERN_PLAGUELANDS },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/3 Dark Iron Bar
					cost = {{ "i", 11371, 3 }},	-- 3x Dark Iron Bar
				}),
				objective(2, {	-- 0/20 Enchanted Leather
					cost = {{ "i", 12810, 20 }},	-- 20x Enchanted Leather
				}),
				objective(3, {	-- 0/3 Mooncloth
					cost = {{ "i", 14342, 3 }},	-- 3x Mooncloth
				}),
				objective(4, {	-- 0/4 Cured Rugged Hide
					cost = {{ "i", 15407, 4 }},	-- 4x Cured Rugged Hide
				}),
			},
		}),
		{	-- Back to the Beginning
			allianceQuestData = q(8997, {	-- Back to the Beginning [A]
				maps = { MAP.BLACKROCK_MOUNTAIN, MAP.IRONFORGE },
			}),
			hordeQuestData = q(8998, {	-- Back to the Beginning [H]
				maps = { MAP.BLACKROCK_MOUNTAIN, MAP.ORGRIMMAR },
			}),
			qg = 16033,	-- Bodley
			sourceQuest = 8996,	-- Return to Bodley
			lvl = 58,
		},
		{	-- Bodley's Unfortunate Fate
			allianceQuestData = q(8960, {	-- Bodley's Unfortunate Fate [A]
				sourceQuests = {
					84179,	-- Anthion's Parting Words [ALLIANCE]
					84180,	-- Anthion's Parting Words [ALLIANCE]
					84181,	-- Anthion's Parting Words [ALLIANCE]
					84182,	-- Anthion's Parting Words [ALLIANCE]
					84183,	-- Anthion's Parting Words [ALLIANCE]
					84184,	-- Anthion's Parting Words [ALLIANCE]
					84185,	-- Anthion's Parting Words [ALLIANCE]
					84186,	-- Anthion's Parting Words [ALLIANCE]
					97449,	-- Anthion's Parting Words [ALLIANCE]
				},
				qg = 16013,	-- Deliana
				coord = { 43.53, 52.64, MAP.IRONFORGE },
			}),
			hordeQuestData = q(9032, {	-- Bodley's Unfortunate Fate [H]
				sourceQuests = {
					84187,	-- Anthion's Parting Words [HORDE]
					84188,	-- Anthion's Parting Words [HORDE]
					84189,	-- Anthion's Parting Words [HORDE]
					84190,	-- Anthion's Parting Words [HORDE]
					84191,	-- Anthion's Parting Words [HORDE]
					84192,	-- Anthion's Parting Words [HORDE]
					84193,	-- Anthion's Parting Words [HORDE]
					84194,	-- Anthion's Parting Words [HORDE]
					97413,	-- Anthion's Parting Words [HORDE]
				},
				qg = 16012,	-- Mokvar
				coord = { 34.95, 38.29, MAP.ORGRIMMAR },
			}),
			maps = {
				MAP.BLACKROCK_MOUNTAIN,
				MAP.BLACKROCK_SPIRE,
			},
			description = [[~L.BODLEY_IS_STANDING_RIGHT_OUTSIDE_THE_ENTRANCE_TO_DESCRIPTION]],
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			lvl = 58,
		},
		q(8964, {	-- Components of Importance [HUNTER, ROGUE]
			sourceQuest = 8961,	-- Three Kings of Flame
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.EASTERN_PLAGUELANDS },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { HUNTER, ROGUE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Brilliant Sword of Zealotry
					provider = { "i", 22228 },	-- Brilliant Sword of Zealotry
					cr = 9448,	-- Scarlet Praetorian
				}),
			},
		}),
		q(8965, {	-- Components of Importance [PALADIN, PRIEST, SHAMAN]
			sourceQuest = 8961,	-- Three Kings of Flame
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.HILLSBRAD_FOOTHILLS },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { PALADIN, PRIEST, SHAMAN },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Soul Ashes of the Banished
					provider = { "i", 22229 },	-- Soul Ashes of the Banished
					crs = {
						7068,	-- Condemned Acolyte
						7070,	-- Condemned Cleric
						7069,	-- Condemned Monk
						7072,	-- Cursed Justicar
						7071,	-- Cursed Paladin
						7075,	-- Writhing Mage
					},
				}),
			},
		}),
		q(8963, {	-- Components of Importance [WARLOCK, DRUID]
			sourceQuest = 8961,	-- Three Kings of Flame
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.WINTERSPRING },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { WARLOCK, DRUID },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Starbreeze Village Relic
					provider = { "i", 22227 },	-- Starbreeze Village Relic
					crs = {
						7428,	-- Frostmaul Giant
						7429,	-- Frostmaul Preserver
					},
				}),
			},
		}),
		q(8962, {	-- Components of Importance [WARRIOR, MAGE]
			sourceQuest = 8961,	-- Three Kings of Flame
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.SILITHUS },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { WARRIOR, MAGE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Druidical Remains
					provider = { "i", 22226 },	-- Druidical Remains
					crs = {
						11730,	-- Hive'Regal Ambusher
						11731,	-- Hive'Regal Burrower
						11734,	-- Hive'Regal Hive Lord
						11733,	-- Hive'Regal Slavemaker
						11732,	-- Hive'Regal Spitfire
					},
				}),
			},
		}),
		q(8945, {	-- Dead Man's Plea
			sourceQuests = {
				8929,	-- In Search of Anthion [ALLIANCE]
				8930,	-- In Search of Anthion [HORDE]
			},
			qg = 16016,	-- Anthion Harmon
			coord = { 26.11, 11.30, MAP.EASTERN_PLAGUELANDS },
			maps = { MAP.STRATHOLME },
			lvl = 58,
			groups = {
				objective(1, {	-- Ysida freed
					provider = { "n", 16031 },	-- Ysida Harmon
				}),
				i(22137),	-- Ysida's Satchel
			},
		}),
		q(8949, {	-- Falrin's Vendetta
			sourceQuest = 8948,	-- Anthion's Old Friend
			qg = 16032,	-- Falrin Treeshaper
			maps = {
				MAP.DIRE_MAUL,
				235,	-- Gordok Commons
				236,	-- Capital Gardens
				237,	-- Court of the Highborne
				238,	-- Prison of Immol'Thar
				MAP.BLACKROCK_SPIRE,
			},
			lvl = 58,
			groups = {
				objective(1, {	-- 0/25 Ogre Warbeads
					provider = { "i", 21982 },	-- Ogre Warbeads
					crs = {
						11441,	-- Gordok Brute
						14351,	-- Gordok Bushwacker
						11445,	-- Gordok Captain
						11440,	-- Gordok Enforcer
						11444,	-- Gordok Mage-Lord
						11442,	-- Gordok Mauler
						11443,	-- Gordok Ogre-Mage
						11450,	-- Gordok Reaver
						11448,	-- Gordok Warlock
						 9196,	-- Highlord Omokk
						11501,	-- King Gordok
						 9218,	-- Spirestone Battle Lord
						 9197,	-- Spirestone Battle Mage
						 9219,	-- Spirestone Butcher
						 9199,	-- Spirestone Enforcer
						 9217,	-- Spirestone Lord Magus
						 9198,	-- Spirestone Mystic
						 9201,	-- Spirestone Ogre Magus
						 9200,	-- Spirestone Reaver
						 9216,	-- Spirestone Warlord
						10584,	-- Urok Doomhowl
						10601,	-- Urok Enforcer
						10602,	-- Urok Ogre Magus
					},
				}),
				i(22150),	-- Beads of Ogre Might
				i(22149),	-- Beads of Ogre Mojo
			},
		}),
		q(8994, {	-- Final Preparations
			sourceQuests = {
				8990,	-- The Right Piece of Lord Valthalak's Amulet [WARRIOR, ROGUE]
				8989,	-- The Right Piece of Lord Valthalak's Amulet [DRUID, PALADIN, SHAMAN]
				8991,	-- The Right Piece of Lord Valthalak's Amulet [PRIEST, MAGE]
				8992,	-- The Right Piece of Lord Valthalak's Amulet [HUNTER, WARLOCK]
			},
			qg = 16033,	-- Bodley
			qi = 22048,	-- Lord Valthalak's Amulet (PQI!)
			maps = {
				MAP.BLACKROCK_MOUNTAIN,
				MAP.BLACKROCK_SPIRE,
			},
			lvl = 58,
			groups = {
				objective(1, {	-- 0/40 Blackrock Bracer
					provider = { "i", 22138 },	-- Blackrock Bracer
				}),
				objective(2, {	-- 0/1 Flask of Supreme Power
					cost = {{ "i", 13512, 1 }},	-- Flask of Supreme Power
				}),
			},
		}),
		q(8924, {	-- Hunting for Ectoplasm
			sourceQuest = 8921,	-- The Ectoplasmic Distiller
			qg = 16014,	-- Mux Manascrambler
			coord = { 52.4, 27.2, MAP.TANARIS },
			maps = { MAP.EASTERN_PLAGUELANDS, MAP.SILITHUS, MAP.WINTERSPRING },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/12 Scorched Ectoplasm
					providers = {
						{ "i", 21937 },	-- Scorched Ectoplasm
						{ "i", 21946 },	-- Ectoplasmic Distiller
					},
					cost = {{ "i", 9061, 1 }},	-- Goblin Rocket Fuel
					crs = {
						12178,	-- Tortured Druid
						12179,	-- Tortured Sentinel
					},
				}),
				objective(2, {	-- 0/12 Frozen Ectoplasm
					providers = {
						{ "i", 21936 },	-- Frozen Ectoplasm
						{ "i", 21946 },	-- Ectoplasmic Distiller
					},
					cost = {{ "i", 9061, 1 }},	-- Goblin Rocket Fuel
					crs = {
						7524,	-- Anguished Highborne
						7523,	-- Suffering Highborne
					},
				}),
				objective(3, {	-- 0/12 Stable Ectoplasm
					providers = {
						{ "i", 21935 },	-- Stable Ectoplasm
						{ "i", 21946 },	-- Ectoplasmic Distiller
					},
					cost = {{ "i", 9061, 1 }},	-- Goblin Rocket Fuel
					crs = {
						8542,	-- Death Singer
						8539,	-- Eyeless Watcher
						8541,	-- Hate Shrieker
						8540,	-- Torn Screamer
						8538,	-- Unseen Servant
					},
				}),
			},
		}),
		q(8970, {	-- I See Alcaz Island In Your Future...
			sourceQuests = {
				8966,	-- The Left Piece of Lord Valthalak's Amulet [WARRIOR, MAGE]
				8967,	-- The Left Piece of Lord Valthalak's Amulet [WARLOCK, DRUID]
				8968,	-- The Left Piece of Lord Valthalak's Amulet [HUNTER, ROGUE]
				8969,	-- The Left Piece of Lord Valthalak's Amulet [PALADIN, PRIEST, SHAMAN]
			},
			qg = 16033,	-- Bodley
			qi = 21984,	-- Left Piece of Lord Valthalak's Amulet (PQI!)
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.DUSTWALLOW_MARSH },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/20 Bloodkelp
					providers = {
						{ "i",  22094 },	-- Bloodkelp
						{ "o", 181053 },	-- Basket of Bloodkelp
					},
					crs = {
						4368,	-- Strashaz Myrmidon
						4366,	-- Strashaz Serpent Guard
						4371,	-- Strashaz Siren
						4370,	-- Strashaz Sorceress
						4364,	-- Strashaz Warrior
						16072,	-- Tidelord Rrurgaz
					},
				}),
			},
		}),
		{	-- In Search of Anthion
			allianceQuestData = q(8929, {	-- In Search of Anthion [A]
				sourceQuests = {
					84163,	-- Just Compensation [ALLIANCE]
					84164,	-- Just Compensation [ALLIANCE]
					84165,	-- Just Compensation [ALLIANCE]
					84166,	-- Just Compensation [ALLIANCE]
					84167,	-- Just Compensation [ALLIANCE]
					84168,	-- Just Compensation [ALLIANCE]
					84169,	-- Just Compensation [ALLIANCE]
					84170,	-- Just Compensation [ALLIANCE]
					97448,	-- Just Compensation [ALLIANCE]
				},
				qg = 16013,	-- Deliana
				coord = { 43.53, 52.64, MAP.IRONFORGE },
			}),
			hordeQuestData = q(8930, {	-- In Search of Anthion [H]
				sourceQuests = {
					84171,	-- Just Compensation [HORDE]
					84172,	-- Just Compensation [HORDE]
					84173,	-- Just Compensation [HORDE]
					84174,	-- Just Compensation [HORDE]
					84175,	-- Just Compensation [HORDE]
					84176,	-- Just Compensation [HORDE]
					84177,	-- Just Compensation [HORDE]
					84178,	-- Just Compensation [HORDE]
					97412,	-- Just Compensation [HORDE]
				},
				qg = 16012,	-- Mokvar
				coord = { 34.95, 38.29, MAP.ORGRIMMAR },
			}),
			maps = { MAP.EASTERN_PLAGUELANDS, MAP.STRATHOLME },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			lvl = 58,
		},
		q(8995, {	-- Mea Culpa, Lord Valthalak
			sourceQuest = 8994,	-- Final Preparations
			qg = 16033,	-- Bodley
			qi = 22056,	-- Brazier of Beckoning [Lord Valthalak] (PQI!)
			maps = {
				MAP.BLACKROCK_MOUNTAIN,
				MAP.BLACKROCK_SPIRE,
			},
			cr = 16042,	-- Lord Valthalak
			lvl = 58,
			groups = {
				objective(2, {	-- 0/1 Lord Valthalak's Amulet
					cost = {{ "i", 22048, 1 }},	-- Lord Valthalak's Amulet
				}),
			},
		}),
		q(8986, {	-- More Components of Importance [DRUID, PALADIN, SHAMAN]
			sourceQuest = 8970,	-- I See Alcaz Island In Your Future...
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.SILITHUS },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { DRUID, PALADIN, SHAMAN },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Druidical Remains
					provider = { "i", 22226 },	-- Druidical Remains
					crs = {
						11730,	-- Hive'Regal Ambusher
						11731,	-- Hive'Regal Burrower
						11734,	-- Hive'Regal Hive Lord
						11733,	-- Hive'Regal Slavemaker
						11732,	-- Hive'Regal Spitfire
					},
				}),
				i(22192),	-- Bloodkelp Elixir of Dodging
				i(22193),	-- Bloodkelp Elixir of Resistance
			},
		}),
		q(8988, {	-- More Components of Importance [HUNTER, WARLOCK]
			sourceQuest = 8970,	-- I See Alcaz Island In Your Future...
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.HILLSBRAD_FOOTHILLS },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { HUNTER, WARLOCK },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Soul Ashes of the Banished
					provider = { "i", 22229 },	-- Soul Ashes of the Banished
					crs = {
						7068,	-- Condemned Acolyte
						7070,	-- Condemned Cleric
						7069,	-- Condemned Monk
						7072,	-- Cursed Justicar
						7071,	-- Cursed Paladin
						7075,	-- Writhing Mage
					},
				}),
				i(22192),	-- Bloodkelp Elixir of Dodging
				i(22193),	-- Bloodkelp Elixir of Resistance
			},
		}),
		q(8987, {	-- More Components of Importance [PRIEST, MAGE]
			sourceQuest = 8970,	-- I See Alcaz Island In Your Future...
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.EASTERN_PLAGUELANDS },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { PRIEST, MAGE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Brilliant Sword of Zealotry
					provider = { "i", 22228 },	-- Brilliant Sword of Zealotry
					cr = 9448,	-- Scarlet Praetorian
				}),
				i(22192),	-- Bloodkelp Elixir of Dodging
				i(22193),	-- Bloodkelp Elixir of Resistance
			},
		}),
		q(8985, {	-- More Components of Importance [WARRIOR, ROGUE]
			sourceQuest = 8970,	-- I See Alcaz Island In Your Future...
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.WINTERSPRING },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { WARRIOR, ROGUE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Starbreeze Village Relic
					provider = { "i", 22227 },	-- Starbreeze Village Relic
					crs = {
						7428,	-- Frostmaul Giant
						7429,	-- Frostmaul Preserver
					},
				}),
				i(22192),	-- Bloodkelp Elixir of Dodging
				i(22193),	-- Bloodkelp Elixir of Resistance
			},
		}),
		q(8946, {	-- Proof of Life
			sourceQuest = 8945,	-- Dead Man's Plea
			qg = 16031,	-- Ysida Harmon
			qi = 22139,	-- Ysida's Locket (PQI!)
			maps = { MAP.EASTERN_PLAGUELANDS, MAP.STRATHOLME },
			lvl = 58,
		}),
		q(8996, {	-- Return to Bodley
			sourceQuest = 8995,	-- Mea Culpa, Lord Valthalak
			qg = 16073,	-- Spirit of Lord Valthalak
			maps = {
				MAP.BLACKROCK_MOUNTAIN,
				MAP.BLACKROCK_SPIRE,
			},
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Brazier of Beckoning [Lord Valthalak]
					cost = {{ "i", 22056, 1 }},	-- Brazier of Beckoning [Lord Valthalak]
				}),
				i(22057),	-- Brazier of Invocation
				i(22344),	-- Brazier of Invocation: User's Manual
			},
		}),
		{	-- Return to Deliana / Return to Mokvar
			allianceQuestData = q(8977, {	-- Return to Deliana [A]
				maps = { MAP.IRONFORGE },
			}),
			hordeQuestData = q(8978, {	-- Return to Mokvar [H]
				maps = { MAP.ORGRIMMAR },
			}),
			qg = 16014,	-- Mux Manascrambler
			sourceQuest = 8928,	-- A Shifty Merchant
			coord = { 52.4, 27.2, MAP.TANARIS },
			lvl = 58,
			groups = {
				i(22115),	-- Extra-Dimensional Ghost Revealer
			},
		},
		q(9015, {	-- The Challenge
			sourceQuest = 8950,	-- The Instigator's Enchantment
			qg = 16032,	-- Falrin Treeshaper
			maps = {
				MAP.BLACKROCK_DEPTHS,
				MAP.DIRE_MAUL,
				235,	-- Gordok Commons
				236,	-- Capital Gardens
				237,	-- Court of the Highborne
				238,	-- Prison of Immol'Thar
			},
			lvl = 58,
			groups = {
				objective(1, {	-- Theldren's Team Defeated
					provider = { "i", 21986 },	-- Banner of Provocation
				}),
				objective(2, {	-- Top Piece of Lord Valthalak's Amulet
					provider = { "i", 22047 },	-- Top Piece of Lord Valthalak's Amulet
					cr = 16059,	-- Theldren
				}),
				{
					itemID = 21986,	-- Banner of Provocation
					description = [[~L.LONG_AFTER_CLASSIC_IS_OVER_YOU_CAN_USE_DESCRIPTION]],
				},
			},
		}),
		q(8921, {	-- The Ectoplasmic Distiller
			sourceQuests = {
				8922,	-- A Supernatural Device [ALLIANCE]
				8923,	-- A Supernatural Device [HORDE]
			},
			qg = 16014,	-- Mux Manascrambler
			coord = { 52.4, 27.2, MAP.TANARIS },
			maps = { MAP.BURNING_STEPPES },
			cost = {
				{ "g", 400000 },	-- 40g
			},
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Delicate Arcanite Converter
					cost = {{ "i", 16006, 1 }},	-- Delicate Arcanite Converter
				}),
				objective(2, {	-- 0/4 Greater Eternal Essence
					cost = {{ "i", 16203, 4 }},	-- 4x Greater Eternal Essence
				}),
				objective(3, {	-- 0/10 Stonescale Oil
					cost = {{ "i", 13423, 10 }},	-- 10x Stonescale Oil
				}),
				objective(4, {	-- 0/25 Volcanic Ash
					providers = {
						{ "i",  22338 },	-- Volcanic Ash
						{ "o", 181098 },	-- Volcanic Ash
					},
					cr = 10078,	-- Terrorspark
				}),
				i(22320),	-- Mux's Quality Goods
				i(21946),	-- Ectoplasmic Distiller
			},
		}),
		q(8950, {	-- The Instigator's Enchantment
			sourceQuest = 8949,	-- Falrin's Vendetta
			qg = 16032,	-- Falrin Treeshaper
			maps = {
				MAP.DIRE_MAUL,
				235,	-- Gordok Commons
				236,	-- Capital Gardens
				237,	-- Court of the Highborne
				238,	-- Prison of Immol'Thar
			},
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Jeering Spectre's Essence
					provider = { "i", 22224 },	-- Jeering Spectre's Essence
					crs = {
						11471,	-- Eldreth Apparition
						11475,	-- Eldreth Phantasm
						11469,	-- Eldreth Seether
						11470,	-- Eldreth Sorcerer
						11473,	-- Eldreth Spectre
						11472,	-- Eldreth Spirit
						11474,	-- Eldreth Wraith
						14690,	-- Revanchion
					},
				}),
				objective(2, {	-- 0/4 Dark Rune
					cost = {{ "i", 20520, 4 }},	-- 4x Dark Rune
				}),
				objective(3, {	-- 0/8 Large Brilliant Shard
					cost = {{ "i", 14344, 8 }},	-- 8x Large Brilliant Shard
				}),
			},
		}),
		q(8968, {	-- The Left Piece of Lord Valthalak's Amulet [HUNTER, ROGUE]
			sourceQuest = 8964,	-- Components of Importance [HUNTER, ROGUE]
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.STRATHOLME },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { HUNTER, ROGUE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Jarien slain
					providers = {
						{ "n", 16101 },	-- Jarien
						{ "i", 22051 },	-- Brazier of Beckoning [Jarien and Sothos]
					},
				}),
				objective(2, {	-- 0/1 Sothos slain
					providers = {
						{ "n", 16102 },	-- Sothos
						{ "i", 22051 },	-- Brazier of Beckoning [Jarien and Sothos]
					},
				}),
				objective(3, {	-- 0/1 Left Piece of Lord Valthalak's Amulet
					provider = { "i", 21984 },	-- Left Piece of Lord Valthalak's Amulet
				}),
			},
		}),
		q(8969, {	-- The Left Piece of Lord Valthalak's Amulet [PALADIN, PRIEST, SHAMAN]
			sourceQuest = 8965,	-- Components of Importance [PALADIN, PRIEST, SHAMAN]
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.SCHOLOMANCE },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { PALADIN, PRIEST, SHAMAN },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Kormok slain
					providers = {
						{ "n", 16118 },	-- Kormok
						{ "i", 22052 },	-- Brazier of Beckoning [Kormok]
					},
				}),
				objective(2, {	-- 0/1 Left Piece of Lord Valthalak's Amulet
					provider = { "i", 21984 },	-- Left Piece of Lord Valthalak's Amulet
				}),
			},
		}),
		q(8967, {	-- The Left Piece of Lord Valthalak's Amulet [WARLOCK, DRUID]
			sourceQuest = 8963,	-- Components of Importance [WARLOCK, DRUID]
			qg = 16033,	-- Bodley
			maps = {
				MAP.BLACKROCK_MOUNTAIN,
				MAP.DIRE_MAUL,
				239,	-- Warpwood Quarter
			},
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { WARLOCK, DRUID },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Isalien slain
					providers = {
						{ "n", 16097 },	-- Isalien
						{ "i", 22050 },	-- Brazier of Beckoning [Isalien]
					},
				}),
				objective(2, {	-- 0/1 Left Piece of Lord Valthalak's Amulet
					provider = { "i", 21984 },	-- Left Piece of Lord Valthalak's Amulet
				}),
			},
		}),
		q(8966, {	-- The Left Piece of Lord Valthalak's Amulet [WARRIOR, MAGE]
			sourceQuest = 8962,	-- Components of Importance [WARRIOR, MAGE]
			qg = 16033,	-- Bodley
			maps = {
				MAP.BLACKROCK_MOUNTAIN,
				MAP.BLACKROCK_SPIRE,
			},
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { WARRIOR, MAGE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Mor Grayhoof slain
					providers = {
						{ "n", 16080 },	-- Mor Grayhoof
						{ "i", 22049 },	-- Brazier of Beckoning [Mor Grayhoof]
					},
				}),
				objective(2, {	-- 0/1 Left Piece of Lord Valthalak's Amulet
					provider = { "i", 21984 },	-- Left Piece of Lord Valthalak's Amulet
				}),
			},
		}),
		q(8989, {	-- The Right Piece of Lord Valthalak's Amulet [DRUID, PALADIN, SHAMAN]
			sourceQuest = 8986,	-- More Components of Importance [DRUID, PALADIN, SHAMAN]
			qg = 16033,	-- Bodley
			maps = {
				MAP.BLACKROCK_MOUNTAIN,
				MAP.BLACKROCK_SPIRE,
			},
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { DRUID, PALADIN, SHAMAN },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Mor Grayhoof slain
					providers = {
						{ "n", 16080 },	-- Mor Grayhoof
						{ "i", 22049 },	-- Brazier of Beckoning [Mor Grayhoof]
					},
				}),
				objective(2, {	-- 0/1 Lord Valthalak's Amulet
					provider = { "i", 22048 },	-- Lord Valthalak's Amulet
				}),
				i(22048, {	-- Lord Valthalak's Amulet (QI!)
					cost = {
						{ "i", 22047, 1 },	-- 1x Top Piece of Lord Valthalak's Amulet
						{ "i", 22046, 1 },	-- 1x Right Piece of Lord Valthalak's Amulet
						{ "i", 21984, 1 },	-- 1x Left Piece of Lord Valthalak's Amulet
					},
				}),
			},
		}),
		q(8992, {	-- The Right Piece of Lord Valthalak's Amulet [HUNTER, WARLOCK]
			sourceQuest = 8988,	-- More Components of Importance [HUNTER, WARLOCK]
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.SCHOLOMANCE },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { HUNTER, WARLOCK },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Kormok slain
					providers = {
						{ "n", 16118 },	-- Kormok
						{ "i", 22052 },	-- Brazier of Beckoning [Kormok]
					},
				}),
				objective(2, {	-- 0/1 Lord Valthalak's Amulet
					provider = { "i", 22048 },	-- Lord Valthalak's Amulet
				}),
				i(22048, {	-- Lord Valthalak's Amulet (QI!)
					cost = {
						{ "i", 22047, 1 },	-- 1x Top Piece of Lord Valthalak's Amulet
						{ "i", 22046, 1 },	-- 1x Right Piece of Lord Valthalak's Amulet
						{ "i", 21984, 1 },	-- 1x Left Piece of Lord Valthalak's Amulet
					},
				}),
			},
		}),
		q(8991, {	-- The Right Piece of Lord Valthalak's Amulet [PRIEST, MAGE]
			sourceQuest = 8987,	-- More Components of Importance [PRIEST, MAGE]
			qg = 16033,	-- Bodley
			maps = { MAP.BLACKROCK_MOUNTAIN, MAP.STRATHOLME },
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { PRIEST, MAGE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Jarien slain
					providers = {
						{ "n", 16101 },	-- Jarien
						{ "i", 22051 },	-- Brazier of Beckoning [Jarien & Sothos]
					},
				}),
				objective(2, {	-- 0/1 Sothos slain
					providers = {
						{ "n", 16102 },	-- Sothos
						{ "i", 22051 },	-- Brazier of Beckoning [Jarien & Sothos]
					},
				}),
				objective(3, {	-- 0/1 Lord Valthalak's Amulet
					provider = { "i", 22048 },	-- Lord Valthalak's Amulet
				}),
				i(22048, {	-- Lord Valthalak's Amulet (QI!)
					cost = {
						{ "i", 22047, 1 },	-- 1x Top Piece of Lord Valthalak's Amulet
						{ "i", 22046, 1 },	-- 1x Right Piece of Lord Valthalak's Amulet
						{ "i", 21984, 1 },	-- 1x Left Piece of Lord Valthalak's Amulet
					},
				}),
			},
		}),
		q(8990, {	-- The Right Piece of Lord Valthalak's Amulet [WARRIOR, ROGUE]
			sourceQuest = 8985,	-- More Components of Importance [WARRIOR, ROGUE]
			qg = 16033,	-- Bodley
			maps = {
				MAP.BLACKROCK_MOUNTAIN,
				MAP.DIRE_MAUL,
				239,	-- Warpwood Quarter
			},
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			classes = { WARRIOR, ROGUE },
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Isalien slain
					providers = {
						{ "n", 16097 },	-- Isalien
						{ "i", 22050 },	-- Brazier of Beckoning [Isalien]
					},
				}),
				objective(2, {	-- 0/1 Lord Valthalak's Amulet
					provider = { "i", 22048 },	-- Lord Valthalak's Amulet
				}),
				i(22048, {	-- Lord Valthalak's Amulet (QI!)
					cost = {
						{ "i", 22047, 1 },	-- 1x Top Piece of Lord Valthalak's Amulet
						{ "i", 22046, 1 },	-- 1x Right Piece of Lord Valthalak's Amulet
						{ "i", 21984, 1 },	-- 1x Left Piece of Lord Valthalak's Amulet
					},
				}),
			},
		}),
		q(8961, {	-- Three Kings of Flame
			sourceQuests = {
				8960,	-- Bodley's Unfortunate Fate [ALLIANCE]
				9032,	-- Bodley's Unfortunate Fate [HORDE]
			},
			qg = 16033,	-- Bodley
			maps = {
				MAP.BLACKROCK_MOUNTAIN,
				MAP.BLACKROCK_DEPTHS,
				MAP.BLACKROCK_SPIRE,
				MAP.BURNING_STEPPES,
				MAP.EASTERN_PLAGUELANDS,
				MAP.WESTERN_PLAGUELANDS,
				MAP.TIRISFAL_GLADES,
			},
			cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
			lvl = 58,
			groups = {
				objective(1, {	-- 0/1 Incendicite of Incendius
					provider = { "i", 21987 },	-- Incendicite of Incendius
					cr = 9017,	-- Lord Incendius
				}),
				objective(2, {	-- 0/1 Ember of Emberseer
					provider = { "i", 21988 },	-- Ember of Emberseer
					cr = 9816,	-- Pyroguard Emberseer
				}),
				objective(3, {	-- 0/1 Ash of Asharell
					provider = { "i", 279415 },	-- Ash of Asharell
					coord = { 72.6, 68.8, MAP.BURNING_STEPPES },
					cr = 270451,	-- Executor Asharell
				}),
				objective(4, {	-- 0/1 Hallowed Brazier
					provider = { "i", 22014 },	-- Hallowed Brazier
				}),
			},
		}),
	}),
	n(VENDORS, {
		n(230319, {	-- Deliana
			description = SELLS_THE_TIER_0_5_PIECES_OF_YOUR_CLASS_FOR_GOLD_AFTER_DESCRIPTION,
			coord = { 43.5, 52.5, MAP.IRONFORGE },
			timeline = { TIMELINE.ADDED_1_60_1 },
			races = ALLIANCE_ONLY,
			-- TODO: Deathmist Robe (226906) and Deathmist Mask (226909) are only recorded at Mokvar so far.
			sym = {{ "select", "itemID", unpack(TIER_ZERO_POINT_FIVE_VENDOR_ITEMS) }},
		}),
		n(230317, {	-- Mokvar
			description = SELLS_THE_TIER_0_5_PIECES_OF_YOUR_CLASS_FOR_GOLD_AFTER_DESCRIPTION,
			coord = { 35.0, 38.0, MAP.ORGRIMMAR },
			timeline = { TIMELINE.ADDED_1_60_1 },
			races = HORDE_ONLY,
			sym = {{ "select", "itemID",
				226909,	-- Deathmist Mask
				226906,	-- Deathmist Robe
				unpack(TIER_ZERO_POINT_FIVE_VENDOR_ITEMS)
			}},
		}),
	}),
}));

-- The Classic versions of the class quests. A Forever quest completes the ones of every class, which unlocks the looks of the
-- original pieces which they awarded in Classic Era, also those of other classes
root(ROOTS.HiddenQuestTriggers, {
	q(8905, {	-- An Earnest Proposition [A] (classic, Druid), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22108),	-- Feralheart Bracers
		},
	}),
	q(8906, {	-- An Earnest Proposition [A] (classic, Hunter), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22011),	-- Beastmaster's Bindings
		},
	}),
	q(8907, {	-- An Earnest Proposition [A] (classic, Mage), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22063),	-- Sorcerer's Bindings
		},
	}),
	q(8908, {	-- An Earnest Proposition [A] (classic, Paladin), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22088),	-- Soulforge Bracers
		},
	}),
	q(8909, {	-- An Earnest Proposition [A] (classic, Priest), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22079),	-- Virtuous Bracers
		},
	}),
	q(8910, {	-- An Earnest Proposition [A] (classic, Rogue), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22004),	-- Darkmantle Bracers
		},
	}),
	q(8911, {	-- An Earnest Proposition [A] (classic, Warlock), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22071),	-- Deathmist Bracers
		},
	}),
	q(8912, {	-- An Earnest Proposition [A] (classic, Warrior), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(21996),	-- Bracers of Heroism
		},
	}),
	q(8913, {	-- An Earnest Proposition [H] (classic, Druid), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22108),	-- Feralheart Bracers
		},
	}),
	q(8914, {	-- An Earnest Proposition [H] (classic, Hunter), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22011),	-- Beastmaster's Bindings
		},
	}),
	q(8915, {	-- An Earnest Proposition [H] (classic, Mage), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22063),	-- Sorcerer's Bindings
		},
	}),
	q(8916, {	-- An Earnest Proposition [H] (classic, Priest), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22079),	-- Virtuous Bracers
		},
	}),
	q(8917, {	-- An Earnest Proposition [H] (classic, Rogue), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22004),	-- Darkmantle Bracers
		},
	}),
	q(8918, {	-- An Earnest Proposition [H] (classic, Shaman), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22095),	-- Bindings of The Five Thunders
		},
	}),
	q(8919, {	-- An Earnest Proposition [H] (classic, Warlock), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22071),	-- Deathmist Bracers
		},
	}),
	q(8920, {	-- An Earnest Proposition [H] (classic, Warrior), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(21996),	-- Bracers of Heroism
		},
	}),
	q(8926, {	-- Just Compensation [A] (classic, Druid), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22106),	-- Feralheart Belt
			i(22110),	-- Feralheart Gloves
		},
	}),
	q(8931, {	-- Just Compensation [A] (classic, Hunter), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22010),	-- Beastmaster's Belt
			i(22015),	-- Beastmaster's Gloves
		},
	}),
	q(8932, {	-- Just Compensation [A] (classic, Mage), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22062),	-- Sorcerer's Belt
			i(22066),	-- Sorcerer's Gloves
		},
	}),
	q(8933, {	-- Just Compensation [A] (classic, Paladin), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22086),	-- Soulforge Belt
			i(22090),	-- Soulforge Gauntlets
		},
	}),
	q(8934, {	-- Just Compensation [A] (classic, Priest), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22078),	-- Virtuous Belt
			i(22081),	-- Virtuous Gloves
		},
	}),
	q(8935, {	-- Just Compensation [A] (classic, Rogue), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22006),	-- Darkmantle Gloves
			i(22002),	-- Darkmantle Belt
		},
	}),
	q(8936, {	-- Just Compensation [A] (classic, Warlock), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22070),	-- Deathmist Belt
			i(22077),	-- Deathmist Wraps
		},
	}),
	q(8937, {	-- Just Compensation [A] (classic, Warrior), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(21994),	-- Belt of Heroism
			i(21998),	-- Gauntlets of Heroism
		},
	}),
	q(8927, {	-- Just Compensation [H] (classic, Druid), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22106),	-- Feralheart Belt
			i(22110),	-- Feralheart Gloves
		},
	}),
	q(8938, {	-- Just Compensation [H] (classic, Hunter), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22010),	-- Beastmaster's Belt
			i(22015),	-- Beastmaster's Gloves
		},
	}),
	q(8939, {	-- Just Compensation [H] (classic, Mage), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22062),	-- Sorcerer's Belt
			i(22066),	-- Sorcerer's Gloves
		},
	}),
	q(8940, {	-- Just Compensation [H] (classic, Priest), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22078),	-- Virtuous Belt
			i(22081),	-- Virtuous Gloves
		},
	}),
	q(8941, {	-- Just Compensation [H] (classic, Rogue), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22006),	-- Darkmantle Gloves
			i(22002),	-- Darkmantle Belt
		},
	}),
	q(8942, {	-- Just Compensation [H] (classic, Shaman), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22098),	-- Cord of The Five Thunders
			i(22099),	-- Gauntlets of The Five Thunders
		},
	}),
	q(8943, {	-- Just Compensation [H] (classic, Warlock), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22070),	-- Deathmist Belt
			i(22077),	-- Deathmist Wraps
		},
	}),
	q(8944, {	-- Just Compensation [H] (classic, Warrior), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(21994),	-- Belt of Heroism
			i(21998),	-- Gauntlets of Heroism
		},
	}),
	q(8951, {	-- Anthion's Parting Words [A] (classic, Druid), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22107),	-- Feralheart Boots
			i(22111),	-- Feralheart Kilt
			i(22112),	-- Feralheart Spaulders
		},
	}),
	q(8952, {	-- Anthion's Parting Words [A] (classic, Hunter), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22061),	-- Beastmaster's Boots
			i(22017),	-- Beastmaster's Pants
			i(22016),	-- Beastmaster's Mantle
		},
	}),
	q(8953, {	-- Anthion's Parting Words [A] (classic, Mage), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22064),	-- Sorcerer's Boots
			i(22067),	-- Sorcerer's Leggings
			i(22068),	-- Sorcerer's Mantle
		},
	}),
	q(8954, {	-- Anthion's Parting Words [A] (classic, Paladin), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22087),	-- Soulforge Boots
			i(22092),	-- Soulforge Legplates
			i(22093),	-- Soulforge Spaulders
		},
	}),
	q(8955, {	-- Anthion's Parting Words [A] (classic, Priest), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22084),	-- Virtuous Sandals
			i(22085),	-- Virtuous Skirt
			i(22082),	-- Virtuous Mantle
		},
	}),
	q(8956, {	-- Anthion's Parting Words [A] (classic, Rogue), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22003),	-- Darkmantle Boots
			i(22007),	-- Darkmantle Pants
			i(22008),	-- Darkmantle Spaulders
		},
	}),
	q(8958, {	-- Anthion's Parting Words [A] (classic, Warlock), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22076),	-- Deathmist Sandals
			i(22072),	-- Deathmist Leggings
			i(22073),	-- Deathmist Mantle
		},
	}),
	q(8959, {	-- Anthion's Parting Words [A] (classic, Warrior), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(21995),	-- Boots of Heroism
			i(22000),	-- Legplates of Heroism
			i(22001),	-- Spaulders of Heroism
		},
	}),
	q(9016, {	-- Anthion's Parting Words [H] (classic, Druid), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22107),	-- Feralheart Boots
			i(22111),	-- Feralheart Kilt
			i(22112),	-- Feralheart Spaulders
		},
	}),
	q(9017, {	-- Anthion's Parting Words [H] (classic, Hunter), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22061),	-- Beastmaster's Boots
			i(22017),	-- Beastmaster's Pants
			i(22016),	-- Beastmaster's Mantle
		},
	}),
	q(9018, {	-- Anthion's Parting Words [H] (classic, Mage), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22064),	-- Sorcerer's Boots
			i(22067),	-- Sorcerer's Leggings
			i(22068),	-- Sorcerer's Mantle
		},
	}),
	q(9019, {	-- Anthion's Parting Words [H] (classic, Priest), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22084),	-- Virtuous Sandals
			i(22085),	-- Virtuous Skirt
			i(22082),	-- Virtuous Mantle
		},
	}),
	q(9020, {	-- Anthion's Parting Words [H] (classic, Rogue), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22003),	-- Darkmantle Boots
			i(22007),	-- Darkmantle Pants
			i(22008),	-- Darkmantle Spaulders
		},
	}),
	q(8957, {	-- Anthion's Parting Words [H] (classic, Shaman), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22096),	-- Boots of The Five Thunders
			i(22100),	-- Kilt of The Five Thunders
			i(22101),	-- Pauldrons of The Five Thunders
		},
	}),
	q(9021, {	-- Anthion's Parting Words [H] (classic, Warlock), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22076),	-- Deathmist Sandals
			i(22072),	-- Deathmist Leggings
			i(22073),	-- Deathmist Mantle
		},
	}),
	q(9022, {	-- Anthion's Parting Words [H] (classic, Warrior), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(21995),	-- Boots of Heroism
			i(22000),	-- Legplates of Heroism
			i(22001),	-- Spaulders of Heroism
		},
	}),
	q(8999, {	-- Saving the Best for Last [A] (classic, Druid), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22109),	-- Feralheart Cowl
			i(22113),	-- Feralheart Vest
		},
	}),
	q(9000, {	-- Saving the Best for Last [A] (classic, Hunter), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22013),	-- Beastmaster's Cap
			i(22060),	-- Beastmaster's Tunic
		},
	}),
	q(9001, {	-- Saving the Best for Last [A] (classic, Mage), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22065),	-- Sorcerer's Crown
			i(22069),	-- Sorcerer's Robes
		},
	}),
	q(9002, {	-- Saving the Best for Last [A] (classic, Paladin), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22091),	-- Soulforge Helm
			i(22089),	-- Soulforge Breastplate
		},
	}),
	q(9003, {	-- Saving the Best for Last [A] (classic, Priest), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22080),	-- Virtuous Crown
			i(22083),	-- Virtuous Robe
		},
	}),
	q(9004, {	-- Saving the Best for Last [A] (classic, Rogue), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22005),	-- Darkmantle Cap
			i(22009),	-- Darkmantle Tunic
		},
	}),
	q(9005, {	-- Saving the Best for Last [A] (classic, Warlock), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22074),	-- Deathmist Mask
			i(22075),	-- Deathmist Robe
		},
	}),
	q(9006, {	-- Saving the Best for Last [A] (classic, Warrior), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(21999),	-- Helm of Heroism
			i(21997),	-- Breastplate of Heroism
		},
	}),
	q(9007, {	-- Saving the Best for Last [H] (classic, Druid), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22109),	-- Feralheart Cowl
			i(22113),	-- Feralheart Vest
		},
	}),
	q(9008, {	-- Saving the Best for Last [H] (classic, Hunter), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22013),	-- Beastmaster's Cap
			i(22060),	-- Beastmaster's Tunic
		},
	}),
	q(9014, {	-- Saving the Best for Last [H] (classic, Mage), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22065),	-- Sorcerer's Crown
			i(22069),	-- Sorcerer's Robes
		},
	}),
	q(9009, {	-- Saving the Best for Last [H] (classic, Priest), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22080),	-- Virtuous Crown
			i(22083),	-- Virtuous Robe
		},
	}),
	q(9010, {	-- Saving the Best for Last [H] (classic, Rogue), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22005),	-- Darkmantle Cap
			i(22009),	-- Darkmantle Tunic
		},
	}),
	q(9011, {	-- Saving the Best for Last [H] (classic, Shaman), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22097),	-- Coif of The Five Thunders
			i(22102),	-- Vest of The Five Thunders
		},
	}),
	q(9012, {	-- Saving the Best for Last [H] (classic, Warlock), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(22074),	-- Deathmist Mask
			i(22075),	-- Deathmist Robe
		},
	}),
	q(9013, {	-- Saving the Best for Last [H] (classic, Warrior), completed together with the Forever quest of the same name
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			i(21999),	-- Helm of Heroism
			i(21997),	-- Breastplate of Heroism
		},
	}),
});
