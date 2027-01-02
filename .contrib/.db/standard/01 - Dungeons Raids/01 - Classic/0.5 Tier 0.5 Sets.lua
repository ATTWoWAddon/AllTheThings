-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local IF_YOU_DID_COMPLETE_THE_QUEST_BEFORE_THE_DESCRIPTION = createLocalizationString({
	readable = "If you did complete the quest before the Cataclysm, you can request a new Brazier from...",
	constant = "IF_YOU_DID_COMPLETE_THE_QUEST_BEFORE_THE_DESCRIPTION",
	export = true,
	text = {
		en = "If you did complete the quest before the Cataclysm, you can request a new Brazier from Bodley.\nYou must have the Extra-Dimensional Ghost Revealer In order to see him outside UBRS Entrance in Black Rock Mountain.\nMux Manascrambler in Gadgetzan in Tanaris can assist you in getting the Ghost Revealer.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你在大灾变之前完成了该任务，可以向博德利要一个新的火盆。\n你必须拥有跨维度幽灵显形器，才能看见站在黑石山黑石塔上层入口外的他。\n塔纳利斯加基森的穆克斯·玛纳斯卡波可以协助你获得幽灵显形器。",
		-- TODO: tw = "",
	},
});

local TIER_ZERO_POINT_FIVE_RACES = { DRUID, HUNTER, MAGE, PALADIN, PRIEST, ROGUE, SHAMAN, WARLOCK, WARRIOR };

root(ROOTS.Instances, expansion(EXPANSION.CLASSIC, {
	applyclassicphase(PHASE_FIVE_TIER_ZERO_POINT_FIVE_SETS, n(TIER_ZERO_POINT_FIVE_SETS, {
		timeline = { REMOVED_4_0_3 },
		classes = TIER_ZERO_POINT_FIVE_RACES,
		groups = {
			cl(DRUID, {
				{	-- An Earnest Proposition
					allianceQuestData = q(8905, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
						-- #endif
					}),
					hordeQuestData = q(8913, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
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
						-- #endif
					}),
					classes = { DRUID },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Wildheart Bracers
							cost = {{ "i", 16714, 1 }},	-- Wildheart Bracers
						}),
						i(22108),	-- Feralheart Bracers
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(8951),	-- Anthion's Parting Words [A]
					hordeQuestData = q(9016),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = {
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { DRUID },
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(22107),	-- Feralheart Boots
						i(22111),	-- Feralheart Kilt
						i(22112),	-- Feralheart Spaulders
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(8926, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(8927, {	-- Just Compensation [H]
						sourceQuest = 8978,	-- Return to Mokvar
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { DRUID },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Wildheart Belt
							cost = {{ "i", 16716, 1 }},	-- Wildheart Belt
						}),
						objective(2, {	-- 0/1 Wildheart Gloves
							cost = {{ "i", 16717, 1 }},	-- Wildheart Gloves
						}),
						i(22106),	-- Feralheart Belt
						i(22110),	-- Feralheart Gloves
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(8999, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(9007, {	-- Saving the Best for Last [H]
						sourceQuest = 8998,	-- Back to the Beginning [HORDE]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { DRUID },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Wildheart Cowl
							cost = {{ "i", 16720, 1 }},	-- Wildheart Cowl
						}),
						objective(2, {	-- 0/1 Wildheart Vest
							cost = {{ "i", 16706, 1 }},	-- Wildheart Vest
						}),
						i(22109),	-- Feralheart Cowl
						i(22113),	-- Feralheart Vest
					},
				},
			}),
			cl(HUNTER, {
				{	-- An Earnest Proposition
					allianceQuestData = q(8906, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
						-- #endif
					}),
					hordeQuestData = q(8914, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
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
						-- #endif
					}),
					classes = { HUNTER },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Beaststalker's Bindings
							cost = {{ "i", 16681, 1 }},	-- Beaststalker's Bindings
						}),
						i(22011),	-- Beastmaster's Bindings
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(8952),	-- Anthion's Parting Words [A]
					hordeQuestData = q(9017),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = {
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { HUNTER },
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(22061),	-- Beastmaster's Boots
						i(22017),	-- Beastmaster's Pants
						i(22016),	-- Beastmaster's Mantle
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(8931, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(8938, {	-- Just Compensation [H]
						sourceQuest = 8978,	-- Return to Mokvar
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { HUNTER },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Beaststalker's Belt
							cost = {{ "i", 16680, 1 }},	-- Beaststalker's Belt
						}),
						objective(2, {	-- 0/1 Beaststalker's Gloves
							cost = {{ "i", 16676, 1 }},	-- Beaststalker's Gloves
						}),
						i(22010),	-- Beastmaster's Belt
						i(22015),	-- Beastmaster's Gloves
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(9000, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(9008, {	-- Saving the Best for Last [H]
						sourceQuest = 8998,	-- Back to the Beginning [HORDE]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { HUNTER },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Beaststalker's Cap
							cost = {{ "i", 16677, 1 }},	-- Beaststalker's Cap
						}),
						objective(2, {	-- 0/1 Beaststalker's Tunic
							cost = {{ "i", 16674, 1 }},	-- Beaststalker's Tunic
						}),
						i(22013),	-- Beastmaster's Cap
						i(22060),	-- Beastmaster's Tunic
					},
				},
			}),
			cl(MAGE, {
				{	-- An Earnest Proposition
					allianceQuestData = q(8907, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
						-- #endif
					}),
					hordeQuestData = q(8915, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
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
						-- #endif
					}),
					classes = { MAGE },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Magister's Bindings
							cost = {{ "i", 16683, 1 }},	-- Magister's Bindings
						}),
						i(22063),	-- Sorcerer's Bindings
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(8953),	-- Anthion's Parting Words [A]
					hordeQuestData = q(9018),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = { SCHOLOMANCE, STRATHOLME },
					classes = { MAGE },
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(22064),	-- Sorcerer's Boots
						i(22067),	-- Sorcerer's Leggings
						i(22068),	-- Sorcerer's Mantle
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(8932, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(8939, {	-- Just Compensation [H]
						sourceQuest = 8978,	-- Return to Mokvar
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { MAGE },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Magister's Belt
							cost = {{ "i", 16685, 1 }},	-- Magister's Belt
						}),
						objective(2, {	-- 0/1 Magister's Gloves
							cost = {{ "i", 16684, 1 }},	-- Magister's Gloves
						}),
						i(22062),	-- Sorcerer's Belt
						i(22066),	-- Sorcerer's Gloves
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(9001, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(9014, {	-- Saving the Best for Last [H]
						sourceQuest = 8998,	-- Back to the Beginning [HORDE]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { MAGE },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Magister's Crown
							cost = {{ "i", 16686, 1 }},	-- Magister's Crown
						}),
						objective(2, {	-- 0/1 Magister's Robes
							cost = {{ "i", 16688, 1 }},	-- Magister's Robes
						}),
						i(22065),	-- Sorcerer's Crown
						i(22069),	-- Sorcerer's Robes
					},
				},
			}),
			cl(PALADIN, {
				-- #if AFTER TBC
				{	-- An Earnest Proposition
					allianceQuestData = q(8908, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
						-- #endif
					}),
					hordeQuestData = q(10493, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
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
						-- #endif
					}),
					classes = { PALADIN },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Lightforge Bracers
							cost = {{ "i", 16722, 1 }},	-- Lightforge Bracers
						}),
						i(22088),	-- Soulforge Bracers
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(8954),	-- Anthion's Parting Words [A]
					hordeQuestData = q(10497),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = {
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { PALADIN },
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(22087),	-- Soulforge Boots
						i(22092),	-- Soulforge Legplates
						i(22093),	-- Soulforge Spaulders
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(8933, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(10495, {	-- Just Compensation [H]
						sourceQuest = 8978,	-- Return to Mokvar
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = { BLACKROCK_DEPTHS, STRATHOLME },
					classes = { PALADIN },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Lightforge Belt
							cost = {{ "i", 16723, 1 }},	-- Lightforge Belt
						}),
						objective(2, {	-- 0/1 Lightforge Gauntlets
							cost = {{ "i", 16724, 1 }},	-- Lightforge Gauntlets
						}),
						i(22086),	-- Soulforge Belt
						i(22090),	-- Soulforge Gauntlets
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(9002, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(10499, {	-- Saving the Best for Last [H]
						sourceQuest = 8998,	-- Back to the Beginning [HORDE]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { PALADIN },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Lightforge Helm
							cost = {{ "i", 16727, 1 }},	-- Lightforge Helm
						}),
						objective(2, {	-- 0/1 Lightforge Breastplate
							cost = {{ "i", 16726, 1 }},	-- Lightforge Breastplate
						}),
						i(22091),	-- Soulforge Helm
						i(22089),	-- Soulforge Breastplate
					},
				},
				-- #else
				q(8908, {	-- An Earnest Proposition [A]
					qg = 16013,	-- Deliana
					coord = { 43.5, 52.6, IRONFORGE },
					maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					classes = { PALADIN },
					races = ALLIANCE_ONLY,
					lvl = 58,
					groups = {
						objective(1, {	-- 0/15 Winterspring Blood Sample
							provider = { "i", 21928 },	-- Winterspring Blood Sample
						}),
						objective(2, {	-- 0/1 Lightforge Bracers
							cost = {{ "i", 16722, 1 }},	-- Lightforge Bracers
						}),
						i(22088),	-- Soulforge Bracers
					},
				}),
				q(8954, {	-- Anthion's Parting Words [A]
					sourceQuest = 9015,	-- The Challenge
					qg = 16016,	-- Anthion Harmon
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = {
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { PALADIN },
					races = ALLIANCE_ONLY,
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(22087),	-- Soulforge Boots
						i(22092),	-- Soulforge Legplates
						i(22093),	-- Soulforge Spaulders
					},
				}),
				q(8933, {	-- Just Compensation [A]
					sourceQuest = 8977,	-- Return to Deliana
					qg = 16013,	-- Deliana
					coord = { 43.5, 52.6, IRONFORGE },
					maps = { BLACKROCK_DEPTHS, STRATHOLME },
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
						i(22086),	-- Soulforge Belt
						i(22090),	-- Soulforge Gauntlets
					},
				}),
				q(9002, {	-- Saving the Best for Last [A]
					sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
					qg = 16013,	-- Deliana
					coord = { 43.5, 52.6, IRONFORGE },
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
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
						i(22091),	-- Soulforge Helm
						i(22089),	-- Soulforge Breastplate
					},
				}),
				-- #endif
			}),
			cl(PRIEST, {
				{	-- An Earnest Proposition
					allianceQuestData = q(8909, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
						-- #endif
					}),
					hordeQuestData = q(8916, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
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
						-- #endif
					}),
					classes = { PRIEST },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Devout Bracers
							cost = {{ "i", 16697, 1 }},	-- Devout Bracers
						}),
						i(22079),	-- Virtuous Bracers
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(8955),	-- Anthion's Parting Words [A]
					hordeQuestData = q(9019),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = {
						SCHOLOMANCE,
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { PRIEST },
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(22084),	-- Virtuous Sandals
						i(22085),	-- Virtuous Skirt
						i(22082),	-- Virtuous Mantle
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(8934, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(8940, {	-- Just Compensation [H]
						sourceQuest = 8978,	-- Return to Mokvar
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { PRIEST },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Devout Belt
							cost = {{ "i", 16696, 1 }},	-- Devout Belt
						}),
						objective(2, {	-- 0/1 Devout Gloves
							cost = {{ "i", 16692, 1 }},	-- Devout Gloves
						}),
						i(22078),	-- Virtuous Belt
						i(22081),	-- Virtuous Gloves
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(9003, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(9009, {	-- Saving the Best for Last [H]
						sourceQuest = 8998,	-- Back to the Beginning [HORDE]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { PRIEST },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Devout Crown
							cost = {{ "i", 16693, 1 }},	-- Devout Crown
						}),
						objective(2, {	-- 0/1 Devout Robe
							cost = {{ "i", 16690, 1 }},	-- Devout Robe
						}),
						i(22080),	-- Virtuous Crown
						i(22083),	-- Virtuous Robe
					},
				},
			}),
			cl(ROGUE, {
				{	-- An Earnest Proposition
					allianceQuestData = q(8910, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
						-- #endif
					}),
					hordeQuestData = q(8917, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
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
						-- #endif
					}),
					classes = { ROGUE },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Shadowcraft Bracers
							cost = {{ "i", 16710, 1 }},	-- Shadowcraft Bracers
						}),
						i(22004),	-- Darkmantle Bracers
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(8956),	-- Anthion's Parting Words [A]
					hordeQuestData = q(9020),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = { SCHOLOMANCE, STRATHOLME },
					classes = { ROGUE },
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(22003),	-- Darkmantle Boots
						i(22007),	-- Darkmantle Pants
						i(22008),	-- Darkmantle Spaulders
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(8935, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(8941, {	-- Just Compensation [H]
						sourceQuest = 8978,	-- Return to Mokvar
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { ROGUE },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Shadowcraft Belt
							cost = {{ "i", 16713, 1 }},	-- Shadowcraft Belt
						}),
						objective(2, {	-- 0/1 Shadowcraft Gloves
							cost = {{ "i", 16712, 1 }},	-- Shadowcraft Gloves
						}),
						i(22006),	-- Darkmantle Gloves
						i(22002),	-- Darkmantle Belt
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(9004, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(9010, {	-- Saving the Best for Last [H]
						sourceQuest = 8998,	-- Back to the Beginning [HORDE]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { ROGUE },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Shadowcraft Cap
							cost = {{ "i", 16707, 1 }},	-- Shadowcraft Cap
						}),
						objective(2, {	-- 0/1 Shadowcraft Tunic
							cost = {{ "i", 16721, 1 }},	-- Shadowcraft Tunic
						}),
						i(22005),	-- Darkmantle Cap
						i(22009),	-- Darkmantle Tunic
					},
				},
			}),
			cl(SHAMAN, {
				-- #if AFTER TBC
				{	-- An Earnest Proposition
					allianceQuestData = q(10492, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
						-- #endif
					}),
					hordeQuestData = q(8918, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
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
						-- #endif
					}),
					classes = { SHAMAN },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Bindings of Elements
							cost = {{ "i", 16671, 1 }},	-- Bindings of Elements
						}),
						i(22095),	-- Bindings of The Five Thunders
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(10496),	-- Anthion's Parting Words [A]
					hordeQuestData = q(8957),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = {
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { SHAMAN },
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(22096),	-- Boots of The Five Thunders
						i(22100),	-- Kilt of The Five Thunders
						i(22101),	-- Pauldrons of The Five Thunders
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(10494, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(8942, {	-- Just Compensation [H]
						sourceQuest = 8978,	-- Return to Mokvar
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { SHAMAN },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Cord of Elements
							cost = {{ "i", 16673, 1 }},	-- Cord of Elements
						}),
						objective(2, {	-- 0/1 Gauntlets of Elements
							cost = {{ "i", 16672, 1 }},	-- Gauntlets of Elements
						}),
						i(22098),	-- Cord of The Five Thunders
						i(22099),	-- Gauntlets of The Five Thunders
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(10498, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(9011, {	-- Saving the Best for Last [H]
						sourceQuest = 8998,	-- Back to the Beginning [HORDE]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { SHAMAN },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Coif of Elements
							cost = {{ "i", 16667, 1 }},	-- Coif of Elements
						}),
						objective(2, {	-- 0/1 Vest of Elements
							cost = {{ "i", 16666, 1 }},	-- Vest of Elements
						}),
						i(22097),	-- Coif of The Five Thunders
						i(22102),	-- Vest of The Five Thunders
					},
				},
				-- #else
				q(8918, {	-- An Earnest Proposition [H]
					qg = 16012,	-- Mokvar
					coord = { 35.0, 38.3, ORGRIMMAR },
					maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					classes = { SHAMAN },
					races = HORDE_ONLY,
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
						i(22095),	-- Bindings of The Five Thunders
					},
				}),
				q(8957, {	-- Anthion's Parting Words [H]
					sourceQuest = 9015,	-- The Challenge
					qg = 16016,	-- Anthion Harmon
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = {
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { SHAMAN },
					races = HORDE_ONLY,
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(22096),	-- Boots of The Five Thunders
						i(22100),	-- Kilt of The Five Thunders
						i(22101),	-- Pauldrons of The Five Thunders
					},
				}),
				q(8942, {	-- Just Compensation [H]
					sourceQuest = 8978,	-- Return to Mokvar
					qg = 16012,	-- Mokvar
					coord = { 35.0, 38.3, ORGRIMMAR },
					maps = {
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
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
						i(22098),	-- Cord of The Five Thunders
						i(22099),	-- Gauntlets of The Five Thunders
					},
				}),
				q(9011, {	-- Saving the Best for Last [H]
					sourceQuest = 8998,	-- Back to the Beginning [HORDE]
					qg = 16012,	-- Mokvar
					coord = { 35.0, 38.3, ORGRIMMAR },
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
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
						i(22097),	-- Coif of The Five Thunders
						i(22102),	-- Vest of The Five Thunders
					},
				}),
				-- #endif
			}),
			cl(WARLOCK, {
				{	-- An Earnest Proposition
					allianceQuestData = q(8911, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
						-- #endif
					}),
					hordeQuestData = q(8919, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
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
						-- #endif
					}),
					classes = { WARLOCK },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Dreadmist Bracers
							cost = {{ "i", 16703, 1 }},	-- Dreadmist Bracers
						}),
						i(22071),	-- Deathmist Bracers
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(8958),	-- Anthion's Parting Words [A]
					hordeQuestData = q(9021),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = { SCHOLOMANCE, STRATHOLME },
					classes = { WARLOCK },
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(22076),	-- Deathmist Sandals
						i(22072),	-- Deathmist Leggings
						i(22073),	-- Deathmist Mantle
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(8936, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(8943, {	-- Just Compensation [H]
						sourceQuest = 8978,	-- Return to Mokvar
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = { SCHOLOMANCE, STRATHOLME },
					classes = { WARLOCK },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Dreadmist Belt
							cost = {{ "i", 16702, 1 }},	-- Dreadmist Belt
						}),
						objective(2, {	-- 0/1 Dreadmist Wraps
							cost = {{ "i", 16705, 1 }},	-- Dreadmist Wraps
						}),
						i(22070),	-- Deathmist Belt
						i(22077),	-- Deathmist Wraps
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(9005, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(9012, {	-- Saving the Best for Last [H]
						sourceQuest = 8998,	-- Back to the Beginning [HORDE]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { WARLOCK },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Dreadmist Mask
							cost = {{ "i", 16698, 1 }},	-- Dreadmist Mask
						}),
						objective(2, {	-- 0/1 Dreadmist Robe
							cost = {{ "i", 16700, 1 }},	-- Dreadmist Robe
						}),
						i(22074),	-- Deathmist Mask
						i(22075),	-- Deathmist Robe
					},
				},
			}),
			cl(WARRIOR, {
				{	-- An Earnest Proposition
					allianceQuestData = q(8912, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
						-- #endif
					}),
					hordeQuestData = q(8920, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
						-- #if BEFORE 4.0.3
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
						-- #endif
					}),
					classes = { WARRIOR },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Bracers of Valor
							cost = {{ "i", 16735, 1 }},	-- Bracers of Valor
						}),
						i(21996),	-- Bracers of Heroism
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(8959),	-- Anthion's Parting Words [A]
					hordeQuestData = q(9022),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = {
						SCHOLOMANCE,
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { WARRIOR },
					lvl = 58,
					qi = 22047,	-- Top Piece of Lord Valthalak's Amulet (PQI!)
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
						i(21995),	-- Boots of Heroism
						i(22000),	-- Legplates of Heroism
						i(22001),	-- Spaulders of Heroism
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(8937, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(8944, {	-- Just Compensation [H]
						sourceQuest = 8978,	-- Return to Mokvar
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						STRATHOLME,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { WARRIOR },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Belt of Valor
							cost = {{ "i", 16736, 1 }},	-- Belt of Valor
						}),
						objective(2, {	-- 0/1 Gauntlets of Valor
							cost = {{ "i", 16737, 1 }},	-- Gauntlets of Valor
						}),
						i(21994),	-- Belt of Heroism
						i(21998),	-- Gauntlets of Heroism
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(9006, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(9013, {	-- Saving the Best for Last [H]
						sourceQuest = 8998,	-- Back to the Beginning [HORDE]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = {
						SCHOLOMANCE,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					classes = { WARRIOR },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Helm of Valor
							cost = {{ "i", 16731, 1 }},	-- Helm of Valor
						}),
						objective(2, {	-- 0/1 Breastplate of Valor
							cost = {{ "i", 16730, 1 }},	-- Breastplate of Valor
						}),
						i(21999),	-- Helm of Heroism
						i(21997),	-- Breastplate of Heroism
					},
				},
			}),
			n(QUESTS, bubbleDownFiltered({ classes = TIER_ZERO_POINT_FIVE_RACES }, (function(t) return t.questID or t.allianceQuestData; end), {
				q(8925, {	-- A Portable Power Source
					sourceQuest = 8924,	-- Hunting for Ectoplasm
					qg = 16014,	-- Mux Manascrambler
					coord = { 52.4, 27.2, TANARIS },
					maps = { BURNING_STEPPES },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Magma Core
							provider = { "i", 21938 },	-- Magma Core
							coord = { 36.0, 56.4, BURNING_STEPPES },
							cr = 16043,	-- Magma Lord Bokk
						}),
					},
				}),
				q(8928, {	-- A Shifty Merchant
					sourceQuest = 8925,	-- A Portable Power Source
					qg = 16014,	-- Mux Manascrambler
					coord = { 52.4, 27.2, TANARIS },
					maps = { WINTERSPRING },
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
							8905,	-- An Earnest Proposition [DRUID]
							8906,	-- An Earnest Proposition [HUNTER]
							8907,	-- An Earnest Proposition [MAGE]
							8908,	-- An Earnest Proposition [PALADIN]
							8909,	-- An Earnest Proposition [PRIEST]
							8910,	-- An Earnest Proposition [ROGUE]
							-- #if AFTER TBC
							10492,	-- An Earnest Proposition [SHAMAN]
							-- #endif
							8911,	-- An Earnest Proposition [WARLOCK]
							8912,	-- An Earnest Proposition [WARRIOR]
						},
						qg = 16013,	-- Deliana
						qi = 21985,	-- Sealed Blood Container
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(8923, {	-- A Supernatural Device [H]
						sourceQuests = {
							8913,	-- An Earnest Proposition [DRUID]
							8914,	-- An Earnest Proposition [HUNTER]
							8915,	-- An Earnest Proposition [MAGE]
							-- #if AFTER TBC
							10493,	-- An Earnest Proposition [PALADIN]
							-- #endif
							8916,	-- An Earnest Proposition [PRIEST]
							8917,	-- An Earnest Proposition [ROGUE]
							8918,	-- An Earnest Proposition [SHAMAN]
							8919,	-- An Earnest Proposition [WARLOCK]
							8920,	-- An Earnest Proposition [WARRIOR]
						},
						qg = 16012,	-- Mokvar
						qi = 22382,	-- Sealed Venom Container
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = { TANARIS },
					lvl = 58,
				},
				q(8948, {	-- Anthion's Old Friend
					sourceQuest = 8947,	-- Anthion's Strange Request
					qg = 16016,	-- Anthion Harmon
					qi = 21983,	-- Incomplete Banner of Provocation
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = {
						DIRE_MAUL,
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
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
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
						maps = { BLACKROCK_MOUNTAIN, IRONFORGE },
					}),
					hordeQuestData = q(8998, {	-- Back to the Beginning [H]
						maps = { BLACKROCK_MOUNTAIN, ORGRIMMAR },
					}),
					qg = 16033,	-- Bodley
					sourceQuest = 8996,	-- Return to Bodley
					lvl = 58,
				},
				{	-- Bodley's Unfortunate Fate
					allianceQuestData = q(8960, {	-- Bodley's Unfortunate Fate [A]
						sourceQuests = {
							8951,	-- Anthion's Parting Words [ALLIANCE]
							8952,	-- Anthion's Parting Words [ALLIANCE]
							8953,	-- Anthion's Parting Words [ALLIANCE]
							8954,	-- Anthion's Parting Words [ALLIANCE]
							8955,	-- Anthion's Parting Words [ALLIANCE]
							8956,	-- Anthion's Parting Words [ALLIANCE]
							8958,	-- Anthion's Parting Words [ALLIANCE]
							8959,	-- Anthion's Parting Words [ALLIANCE]
							-- #if AFTER TBC
							10496,	-- Anthion's Parting Words [ALLIANCE]
							-- #endif
						},
						qg = 16013,	-- Deliana
						coord = { 43.53, 52.64, IRONFORGE },
					}),
					hordeQuestData = q(9032, {	-- Bodley's Unfortunate Fate [H]
						sourceQuests = {
							9016,	-- Anthion's Parting Words [HORDE]
							9017,	-- Anthion's Parting Words [HORDE]
							9018,	-- Anthion's Parting Words [HORDE]
							9019,	-- Anthion's Parting Words [HORDE]
							9020,	-- Anthion's Parting Words [HORDE]
							8957,	-- Anthion's Parting Words [HORDE]
							9021,	-- Anthion's Parting Words [HORDE]
							9022,	-- Anthion's Parting Words [HORDE]
							-- #if AFTER TBC
							10497,	-- Anthion's Parting Words [HORDE]
							-- #endif
						},
						qg = 16012,	-- Mokvar
						coord = { 34.95, 38.29, ORGRIMMAR },
					}),
					maps = {
						BLACKROCK_MOUNTAIN,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					description = [[~L.BODLEY_IS_STANDING_RIGHT_OUTSIDE_THE_ENTRANCE_TO_DESCRIPTION]],
					cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
					lvl = 58,
				},
				q(8962, {	-- Components of Importance [WARRIOR, MAGE]
					sourceQuest = 8961,	-- Three Kings of Flame
					qg = 16033,	-- Bodley
					maps = { BLACKROCK_MOUNTAIN, SILITHUS },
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
				q(8963, {	-- Components of Importance [WARLOCK, DRUID]
					sourceQuest = 8961,	-- Three Kings of Flame
					qg = 16033,	-- Bodley
					maps = { BLACKROCK_MOUNTAIN, WINTERSPRING },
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
				q(8964, {	-- Components of Importance [HUNTER, ROGUE]
					sourceQuest = 8961,	-- Three Kings of Flame
					qg = 16033,	-- Bodley
					maps = { BLACKROCK_MOUNTAIN, EASTERN_PLAGUELANDS },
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
					maps = { BLACKROCK_MOUNTAIN, HILLSBRAD_FOOTHILLS },
					cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
					classes = { PALADIN, PRIEST, SHAMAN },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Soul Ashes of the Banished
							provider = { "i", 22229 },	-- Soul Ashes of the Banished
						}),
					},
				}),
				q(8945, {	-- Dead Man's Plea
					sourceQuests = {
						8929,	-- In Search of Anthion [ALLIANCE]
						8930,	-- In Search of Anthion [HORDE]
					},
					qg = 16016,	-- Anthion Harmon
					coord = { 30.85, 16.75, EASTERN_PLAGUELANDS },
					maps = { STRATHOLME },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Ysida Freed
							provider = { "n", 16031 },	-- Ysida Harmon
						}),
						i(22137),	-- Ysida's Satchel
					},
				}),
				q(8949, {	-- Falrin's Vendetta
					sourceQuest = 8948,	-- Anthion's Old Friend
					qg = 16032,	-- Falrin Treeshaper
					maps = {
						DIRE_MAUL,
						235,	-- Gordok Commons
						236,	-- Capital Gardens
						237,	-- Court of the Highborne
						238,	-- Prison of Immol'Thar
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					lvl = 58,
					groups = {
						objective(1, {	-- 0/25 Ogre Warbeads
							provider = { "i", 21982 },	-- Ogre Warbeads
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
						BLACKROCK_MOUNTAIN,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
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
					coord = { 52.4, 27.2, TANARIS },
					maps = { EASTERN_PLAGUELANDS, SILITHUS, WINTERSPRING },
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
					maps = { BLACKROCK_MOUNTAIN, DUSTWALLOW_MARSH },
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
							8926,	-- Just Compensation [ALLIANCE]
							8931,	-- Just Compensation [ALLIANCE]
							8932,	-- Just Compensation [ALLIANCE]
							8933,	-- Just Compensation [ALLIANCE]
							8934,	-- Just Compensation [ALLIANCE]
							8935,	-- Just Compensation [ALLIANCE]
							8936,	-- Just Compensation [ALLIANCE]
							8937,	-- Just Compensation [ALLIANCE]
							-- #if AFTER TBC
							10494,	-- Just Compensation [ALLIANCE]
							-- #endif
						},
						qg = 16013,	-- Deliana
						coord = { 43.53, 52.64, IRONFORGE },
					}),
					hordeQuestData = q(8930, {	-- In Search of Anthion [H]
						sourceQuests = {
							8927,	-- Just Compensation [HORDE]
							8938,	-- Just Compensation [HORDE]
							8939,	-- Just Compensation [HORDE]
							8940,	-- Just Compensation [HORDE]
							8941,	-- Just Compensation [HORDE]
							8942,	-- Just Compensation [HORDE]
							8943,	-- Just Compensation [HORDE]
							8944,	-- Just Compensation [HORDE]
							-- #if AFTER TBC
							10495,	-- Just Compensation [HORDE]
							-- #endif
						},
						qg = 16012,	-- Mokvar
						coord = { 34.95, 38.29, ORGRIMMAR },
					}),
					maps = { EASTERN_PLAGUELANDS, STRATHOLME },
					cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
					lvl = 58,
				},
				q(8995, {	-- Mea Culpa, Lord Valthalak
					sourceQuest = 8994,	-- Final Preparations
					qg = 16033,	-- Bodley
					qi = 22056,	-- Brazier of Beckoning [Lord Valthalak] (PQI!)
					maps = {
						BLACKROCK_MOUNTAIN,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Lord Valthalak slain
							provider = { "n", 16042 },	-- Lord Valthalak
						}),
						objective(2, {	-- 0/1 Lord Valthalak's Amulet
							cost = {{ "i", 22048, 1 }},	-- Lord Valthalak's Amulet
						}),
					},
				}),
				q(8985, {	-- More Components of Importance [WARRIOR, ROGUE]
					sourceQuest = 8970,	-- I See Alcaz Island In Your Future...
					qg = 16033,	-- Bodley
					maps = { BLACKROCK_MOUNTAIN, WINTERSPRING },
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
				q(8986, {	-- More Components of Importance [DRUID, PALADIN, SHAMAN]
					sourceQuest = 8970,	-- I See Alcaz Island In Your Future...
					qg = 16033,	-- Bodley
					maps = { BLACKROCK_MOUNTAIN, SILITHUS },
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
				q(8987, {	-- More Components of Importance [PRIEST, MAGE]
					sourceQuest = 8970,	-- I See Alcaz Island In Your Future...
					qg = 16033,	-- Bodley
					maps = { BLACKROCK_MOUNTAIN, EASTERN_PLAGUELANDS },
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
				q(8988, {	-- More Components of Importance [HUNTER, WARLOCK]
					sourceQuest = 8970,	-- I See Alcaz Island In Your Future...
					qg = 16033,	-- Bodley
					maps = { BLACKROCK_MOUNTAIN, HILLSBRAD_FOOTHILLS },
					cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
					classes = { HUNTER, WARLOCK },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Soul Ashes of the Banished
							provider = { "i", 22229 },	-- Soul Ashes of the Banished
							crs = {
								7071,	-- Cursed Paladin
								7072,	-- Cursed Justicar
								7075,	-- Writhing Mage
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
					maps = { EASTERN_PLAGUELANDS, STRATHOLME },
					lvl = 58,
				}),
				q(8996, {	-- Return to Bodley
					sourceQuest = 8995,	-- Mea Culpa, Lord Valthalak
					qg = 16073,	-- Spirit of Lord Valthalak
					maps = {
						BLACKROCK_MOUNTAIN,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
					},
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Brazier of Beckoning
							cost = {{ "i", 22056, 1 }},	-- Brazier of Beckoning [Lord Valthalak]
						}),
						i(22057, {	-- Brazier of Invocation
							-- #if AFTER CATA
							description = IF_YOU_DID_COMPLETE_THE_QUEST_BEFORE_THE_DESCRIPTION,
							-- #endif
						}),
						i(22344),	-- Brazier of Invocation: User's Manual
					},
				}),
				{	-- Return to Deliana / Return to Mokvar
					allianceQuestData = q(8977, {	-- Return to Deliana [A]
						maps = { IRONFORGE },
					}),
					hordeQuestData = q(8978, {	-- Return to Mokvar [H]
						maps = { ORGRIMMAR },
					}),
					qg = 16014,	-- Mux Manascrambler
					sourceQuest = 8928,	-- A Shifty Merchant
					coord = { 52.4, 27.2, TANARIS },
					lvl = 58,
					qi = 22115,	-- Extra-Dimensional Ghost Revealer (PQI!)
					groups = {
						i(22115),	-- Extra-Dimensional Ghost Revealer
					},
				},
				q(9015, {	-- The Challenge
					sourceQuest = 8950,	-- The Instigator's Enchantment
					qg = 16032,	-- Falrin Treeshaper
					maps = {
						BLACKROCK_DEPTHS,
						DIRE_MAUL,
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
					coord = { 52.4, 27.2, TANARIS },
					maps = { BURNING_STEPPES },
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
						DIRE_MAUL,
						235,	-- Gordok Commons
						236,	-- Capital Gardens
						237,	-- Court of the Highborne
						238,	-- Prison of Immol'Thar
					},
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Jeering Spectre's Essence
							provider = { "i", 22224 },	-- Jeering Spectre's Essence
						}),
						objective(2, {	-- 0/4 Dark Rune
							cost = {{ "i", 20520, 4 }},	-- 4x Dark Rune
						}),
						objective(3, {	-- 0/8 Large Brilliant Shard
							cost = {{ "i", 14344, 8 }},	-- 8x Large Brilliant Shard
						}),
					},
				}),
				q(8966, {	-- The Left Piece of Lord Valthalak's Amulet [WARRIOR, MAGE]
					sourceQuest = 8962,	-- Components of Importance [WARRIOR, MAGE]
					qg = 16033,	-- Bodley
					maps = {
						BLACKROCK_MOUNTAIN,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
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
				q(8967, {	-- The Left Piece of Lord Valthalak's Amulet [WARLOCK, DRUID]
					sourceQuest = 8963,	-- Components of Importance [WARLOCK, DRUID]
					qg = 16033,	-- Bodley
					maps = {
						BLACKROCK_MOUNTAIN,
						DIRE_MAUL,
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
				q(8968, {	-- The Left Piece of Lord Valthalak's Amulet [HUNTER, ROGUE]
					sourceQuest = 8964,	-- Components of Importance [HUNTER, ROGUE]
					qg = 16033,	-- Bodley
					maps = { BLACKROCK_MOUNTAIN, STRATHOLME },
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
					maps = { BLACKROCK_MOUNTAIN, SCHOLOMANCE },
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
				q(8990, {	-- The Right Piece of Lord Valthalak's Amulet [WARRIOR, ROGUE]
					sourceQuest = 8985,	-- More Components of Importance [WARRIOR, ROGUE]
					qg = 16033,	-- Bodley
					maps = {
						BLACKROCK_MOUNTAIN,
						DIRE_MAUL,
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
				q(8989, {	-- The Right Piece of Lord Valthalak's Amulet [DRUID, PALADIN, SHAMAN]
					sourceQuest = 8986,	-- More Components of Importance [DRUID, PALADIN, SHAMAN]
					qg = 16033,	-- Bodley
					maps = {
						BLACKROCK_MOUNTAIN,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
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
				q(8991, {	-- The Right Piece of Lord Valthalak's Amulet [PRIEST, MAGE]
					sourceQuest = 8987,	-- More Components of Importance [PRIEST, MAGE]
					qg = 16033,	-- Bodley
					maps = { BLACKROCK_MOUNTAIN, STRATHOLME },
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
				q(8992, {	-- The Right Piece of Lord Valthalak's Amulet [HUNTER, WARLOCK]
					sourceQuest = 8988,	-- More Components of Importance [HUNTER, WARLOCK]
					qg = 16033,	-- Bodley
					maps = { BLACKROCK_MOUNTAIN, SCHOLOMANCE },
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
				q(8961, {	-- Three Kings of Flame
					sourceQuests = {
						8960,	-- Bodley's Unfortunate Fate [ALLIANCE]
						9032,	-- Bodley's Unfortunate Fate [HORDE]
					},
					qg = 16033,	-- Bodley
					maps = {
						BLACKROCK_MOUNTAIN,
						BLACKROCK_DEPTHS,
						BLACKROCK_SPIRE,
						LBRS_SKITTERWEB_TUNNELS,
						LBRS_HORDEMAR_CITY,
						LBRS_HALL_OF_BLACKHAND,
						LBRS_HALYCONS_LAIR,
						LBRS_CHAMBER_OF_BATTLE,
						EASTERN_PLAGUELANDS,
						SILITHUS,
						WESTERN_PLAGUELANDS,
						TIRISFAL_GLADES,
					},
					cost = { { "i", 22115, 1 } },	-- Extra-Dimensional Ghost Revealer
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Incendicite of Incendius
							provider = { "i", 21987 },	-- Incendicite of Incendius
						}),
						objective(2, {	-- 0/1 Ember of Emberseer
							provider = { "i", 21988 },	-- Ember of Emberseer
						}),
						objective(3, {	-- 0/1 Cinder of Cynders
							provider = { "i", 21989 },	-- Cinder of Cynders
						}),
						objective(4, {	-- 0/1 Hallowed Brazier
							provider = { "i", 22014 },	-- Hallowed Brazier
						}),
					},
				}),
			})),
		},
	})),
}));
