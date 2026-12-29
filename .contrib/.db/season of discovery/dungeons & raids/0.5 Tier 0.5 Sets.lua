-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

local TIER_ZERO_POINT_FIVE_RACES = { DRUID, HUNTER, MAGE, PALADIN, PRIEST, ROGUE, SHAMAN, WARLOCK, WARRIOR };

root(ROOTS.Instances, {
	applyclassicphase(PHASE_FIVE_TIER_ZERO_POINT_FIVE_SETS, n(TIER_ZERO_POINT_FIVE_SETS, {
		classes = TIER_ZERO_POINT_FIVE_RACES,
		groups = {
			cl(DRUID, {
				{	-- An Earnest Proposition
					allianceQuestData = q(84147, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
					}),
					hordeQuestData = q(84155, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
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
					classes = { DRUID },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Wildheart Bracers
							cost = {{ "i", 226714, 1 }},	-- Wildheart Bracers
						}),
						i(226782),	-- Feralheart Bindings
						i(226788),	-- Feralheart Bands
						i(226796),	-- Feralheart Wristguards
						i(226815),	-- Feralheart Wrists
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(84179),	-- Anthion's Parting Words [A]
					hordeQuestData = q(84187),	-- Anthion's Parting Words [H]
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
					groups = {
						objective(1, {	-- 0/1 Wildheart Boots
							cost = {{ "i", 226713, 1 }},	-- Wildheart Boots
						}),
						objective(2, {	-- 0/1 Wildheart Kilt
							cost = {{ "i", 226709, 1 }},	-- Wildheart Kilt
						}),
						objective(3, {	-- 0/1 Wildheart Spaulders
							cost = {{ "i", 226710, 1 }},	-- Wildheart Spaulders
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
						i(227365, {	-- Mender's Boots, Legs, and Shoulders Set
							-- Restoration
							i(226781),	-- Feralheart Sandals
							i(226787),	-- Feralheart Pants
							i(226785),	-- Feralheart Mantle
						}),
						i(227361, {	-- Guardian's Boots, Legs, and Shoulders Set
							-- Feral Tank
							i(226803),	-- Feralheart Treads
							i(226799),	-- Feralheart Legguards
							i(226798),	-- Feralheart Pauldrons
						}),
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(84163, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84171, {	-- Just Compensation [H]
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
							cost = {{ "i", 226712, 1 }},	-- Wildheart Belt
						}),
						objective(2, {	-- 0/1 Wildheart Gloves
							cost = {{ "i", 226711, 1 }},	-- Wildheart Gloves
						}),
						i(227338, {	-- Astral Gloves and Belt Set
							-- Balance
							i(226777),	-- Feralheart Hands
							i(226772),	-- Feralheart Sash
						}),
						i(227340, {	-- Mender's Gloves and Belt Set
							-- Restoration
							i(226784),	-- Feralheart Gauntlets
							i(226780),	-- Feralheart Cord
						}),
						i(227337, {	-- Feline Gloves and Belt Set
							-- Feral DPS
							i(226793),	-- Feralheart Fists
							i(226789),	-- Feralheart Girdle
						}),
						i(227339, {	-- Guardian's Gloves and Belt Set
							-- Feral Tank
							i(226802),	-- Feralheart Grips
							i(226797),	-- Feralheart Waistguard
						}),
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(84195, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84203, {	-- Saving the Best for Last [H]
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
							cost = {{ "i", 226708, 1 }},	-- Wildheart Cowl
						}),
						objective(2, {	-- 0/1 Wildheart Vest
							cost = {{ "i", 226715, 1 }},	-- Wildheart Vest
						}),
						i(227384, {	-- Astral Helm and Chestpiece Set
							-- Balance
							i(226773),	-- Feralheart Cowl
							i(226776),	-- Feralheart Vest
						}),
						i(227387, {	-- Mender's Helm and Chestpiece Set
							-- Restoration
							i(226786),	-- Feralheart Headdress
							i(226783),	-- Feralheart Embrace
						}),
						i(227383, {	-- Feline Helm and Chestpiece Set
							-- Feral DPS
							i(226792),	-- Feralheart Cap
							i(226795),	-- Feralheart Tunic
						}),
						i(227385, {	-- Guardian's Helm and Chestpiece Set
							-- Feral Tank
							i(226801),	-- Feralheart Faceguard
							i(226804),	-- Feralheart Armor
						}),
					},
				},
			}),
			cl(HUNTER, {
				{	-- An Earnest Proposition
					allianceQuestData = q(84148, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
					}),
					hordeQuestData = q(84156, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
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
					classes = { HUNTER },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Beaststalker's Bindings
							cost = {{ "i", 16681, 1 }},	-- Beaststalker's Bindings
						}),
						-- Beastmaster Bracers
						i(226885),	-- Beastmaster's Bindings
						i(226889),	-- Beastmaster's Bracers
						i(226897),	-- Beastmaster's Wrists
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(84180),	-- Anthion's Parting Words [A]
					hordeQuestData = q(84188),	-- Anthion's Parting Words [H]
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
					groups = {
						objective(1, {	-- 0/1 Beaststalker's Boots
							cost = {{ "i", 226722, 1 }},	-- Beaststalker's Boots
						}),
						objective(2, {	-- 0/1 Beaststalker's Pants
							cost = {{ "i", 226719, 1 }},	-- Beaststalker's Pants
						}),
						objective(3, {	-- 0/1 Beaststalker's Mantle
							cost = {{ "i", 226716, 1 }},	-- Beaststalker's Mantle
						}),
						i(227367, {	-- Prowler's Boots, Legs, and Shoulders Set
							-- Melee DPS
							i(226895),	-- Beastmaster's Greaves
							i(226892),	-- Beastmaster's Leggings
							i(226891),	-- Beastmaster's Pauldrons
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
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84172, {	-- Just Compensation [H]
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
							cost = {{ "i", 226718, 1 }},	-- Beaststalker's Belt
						}),
						objective(2, {	-- 0/1 Beaststalker's Gloves
							cost = {{ "i", 226721, 1 }},	-- Beaststalker's Gloves
						}),
						i(227341, {	-- Pursuer's Gloves and Belt Set
							-- Ranged DPS
							i(226883),	-- Beastmaster's Gauntlets
							i(226888),	-- Beastmaster's Belt
						}),
						i(227342, {	-- Prowler's Gloves and Belt Set
							-- Melee DPS
							i(226894),	-- Beastmaster's Fists
							i(226890),	-- Beastmaster's Waistwrap
						}),
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(84196, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84204, {	-- Saving the Best for Last [H]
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
							cost = {{ "i", 226720, 1 }},	-- Beaststalker's Cap
						}),
						objective(2, {	-- 0/1 Beaststalker's Tunic
							cost = {{ "i", 226723, 1 }},	-- Beaststalker's Tunic
						}),
						i(227388, {	-- Pursuer's Helm and Chestpiece Set
							-- Ranged DPS
							i(226887),	-- Beastmaster's Cap
							i(226886),	-- Beastmaster's Tunic
						}),
						i(227389, {	-- Prowler's Helm and Chestpiece Set
							-- Melee DPS
							i(226893),	-- Beastmaster's Coif
							i(226896),	-- Beastmaster's Chain
						}),
					},
				},
			}),
			cl(MAGE, {
				{	-- An Earnest Proposition
					allianceQuestData = q(84149, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
					}),
					hordeQuestData = q(84157, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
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
					classes = { MAGE },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Magister's Bindings
							cost = {{ "i", 16683, 1 }},	-- Magister's Bindings
						}),
						-- Sorcerer Bracers
						i(226929),	-- Sorcerer's Bindings
						i(226937),	-- Sorcerer's Wrists
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(84181),	-- Anthion's Parting Words [A]
					hordeQuestData = q(84189),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = { SCHOLOMANCE, STRATHOLME },
					classes = { MAGE },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Magister's Boots
							cost = {{ "i", 226730, 1 }},	-- Magister's Boots
						}),
						objective(2, {	-- 0/1 Magister's Leggings
							cost = {{ "i", 226727, 1 }},	-- Magister's Leggings
						}),
						objective(3, {	-- 0/1 Magister's Mantle
							cost = {{ "i", 226726, 1 }},	-- Magister's Mantle
						}),
						-- Sorcerer Boots
						i(226931),	-- Sorcerer's Sandals
						i(226943),	-- Sorcerer's Boots
						-- Sorcerer Legs
						i(226933),	-- Sorcerer's Leggings
						i(226940),	-- Sorcerer's Legs
						-- Sorcerer Shoulders
						i(226936),	-- Sorcerer's Mantle
						i(226939),	-- Sorcerer's Shoulders
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(84165, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84173, {	-- Just Compensation [H]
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
							cost = {{ "i", 226724, 1 }},	-- Magister's Belt
						}),
						objective(2, {	-- 0/1 Magister's Gloves
							cost = {{ "i", 226731, 1 }},	-- Magister's Gloves
						}),
						i(226934),	-- Sorcerer's Belt
						i(226930),	-- Sorcerer's Gauntlets
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(84197, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84205, {	-- Saving the Best for Last [H]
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
							cost = {{ "i", 226728, 1 }},	-- Magister's Crown
						}),
						objective(2, {	-- 0/1 Magister's Robes
							cost = {{ "i", 226729, 1 }},	-- Magister's Robes
						}),
						i(226935),	-- Sorcerer's Crown
						i(226932),	-- Sorcerer's Robes
					},
				},
			}),
			cl(PALADIN, {
				q(84150, {	-- An Earnest Proposition [A]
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
						-- Soulforge Bracers
						i(226970),	-- Soulforge Bracers
						i(226977),	-- Soulforge Bindings
						i(226985),	-- Soulforge Wristguards
						i(226993),	-- Soulforge Wrists
					},
				}),
				q(84182, {	-- Anthion's Parting Words [A]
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
					groups = {
						objective(1, {	-- 0/1 Lightforge Boots
							cost = {{ "i", 226738, 1 }},	-- Lightforge Boots
						}),
						objective(2, {	-- 0/1 Lightforge Legplates
							cost = {{ "i", 226736, 1 }},	-- Lightforge Legplates
						}),
						objective(3, {	-- 0/1 Lightforge Spaulders
							cost = {{ "i", 226735, 1 }},	-- Lightforge Spaulders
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
					qg = 16013,	-- Deliana
					coord = { 43.5, 52.6, IRONFORGE },
					maps = { BLACKROCK_DEPTHS, STRATHOLME },
					classes = { PALADIN },
					races = ALLIANCE_ONLY,
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Lightforge Belt
							cost = {{ "i", 226732, 1 }},	-- Lightforge Belt
						}),
						objective(2, {	-- 0/1 Lightforge Gauntlets
							cost = {{ "i", 226737, 1 }},	-- Lightforge Gauntlets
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
							cost = {{ "i", 226733, 1 }},	-- Lightforge Helm
						}),
						objective(2, {	-- 0/1 Lightforge Breastplate
							cost = {{ "i", 226734, 1 }},	-- Lightforge Breastplate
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
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
					}),
					hordeQuestData = q(84158, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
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
					classes = { PRIEST },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Devout Bracers
							cost = {{ "i", 16697, 1 }},	-- Devout Bracers
						}),
						-- Virtuous Bracers
						i(226949),	-- Virtuous Bracers
						i(226953),	-- Virtuous Wraps
						i(226961),	-- Virtuous Wrists
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(84183),	-- Anthion's Parting Words [A]
					hordeQuestData = q(84190),	-- Anthion's Parting Words [H]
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
					groups = {
						objective(1, {	-- 0/1 Devout Sandals
							cost = {{ "i", 226743, 1 }},	-- Devout Sandals
						}),
						objective(2, {	-- 0/1 Devout Skirt
							cost = {{ "i", 226747, 1 }},	-- Devout Skirt
						}),
						objective(3, {	-- 0/1 Devout Mantle
							cost = {{ "i", 226741, 1 }},	-- Devout Mantle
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
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84174, {	-- Just Compensation [H]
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
							cost = {{ "i", 226744, 1 }},	-- Devout Belt
						}),
						objective(2, {	-- 0/1 Devout Gloves
							cost = {{ "i", 226740, 1 }},	-- Devout Gloves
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
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84206, {	-- Saving the Best for Last [H]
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
							cost = {{ "i", 226746, 1 }},	-- Devout Crown
						}),
						objective(2, {	-- 0/1 Devout Robe
							cost = {{ "i", 226745, 1 }},	-- Devout Robe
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
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
					}),
					hordeQuestData = q(84159, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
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
					classes = { ROGUE },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Shadowcraft Bracers
							cost = {{ "i", 16710, 1 }},	-- Shadowcraft Bracers
						}),
						-- Darkmantle Bracers
						i(226830),	-- Darkmantle Bracers
						i(226835),	-- Darkmantle Wristguards
						i(226845),	-- Darkmantle Wrists
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(84184),	-- Anthion's Parting Words [A]
					hordeQuestData = q(84191),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = { SCHOLOMANCE, STRATHOLME },
					classes = { ROGUE },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Shadowcraft Boots
							cost = {{ "i", 226703, 1 }},	-- Shadowcraft Boots
						}),
						objective(2, {	-- 0/1 Shadowcraft Pants
							cost = {{ "i", 226705, 1 }},	-- Shadowcraft Pants
						}),
						objective(3, {	-- 0/1 Shadowcraft Spaulders
							cost = {{ "i", 226706, 1 }},	-- Shadowcraft Spaulders
						}),
						i(227373, {	-- Thrill's Boots, Legs, and Shoulders Set
							-- Melee DPS
							i(226831),	-- Darkmantle Footpads
							i(226827),	-- Darkmantle Pants
							i(226826),	-- Darkmantle Spaulders
						}),
						i(227374, {	-- Battle's Boots, Legs, and Shoulders Set
							-- Tank
							i(226842),	-- Darkmantle Treads
							i(226838),	-- Darkmantle Legguards
							i(226837),	-- Darkmantle Pauldrons
						}),
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(84168, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84175, {	-- Just Compensation [H]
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
							cost = {{ "i", 226701, 1 }},	-- Shadowcraft Belt
						}),
						objective(2, {	-- 0/1 Shadowcraft Gloves
							cost = {{ "i", 226702, 1 }},	-- Shadowcraft Gloves
						}),
						i(227348, {	-- Thrill's Gloves and Belt Set
							-- Melee DPS
							i(226828),	-- Darkmantle Grips
							i(226832),	-- Darkmantle Belt
						}),
						i(227349, {	-- Battle's Gloves and Belt Set
							-- Tank
							i(226840),	-- Darkmantle Handguards
							i(226836),	-- Darkmantle Waistguard
						}),
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(84200, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84207, {	-- Saving the Best for Last [H]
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
							cost = {{ "i", 226707, 1 }},	-- Shadowcraft Cap
						}),
						objective(2, {	-- 0/1 Shadowcraft Tunic
							cost = {{ "i", 226700, 1 }},	-- Shadowcraft Tunic
						}),
						i(227395, {	-- Thrill's Helm and Chestpiece Set
							-- Melee DPS
							i(226829),	-- Darkmantle Cap
							i(226825),	-- Darkmantle Tunic
						}),
						i(227396, {	-- Battle's Helm and Chestpiece Set
							-- Tank
							i(226841),	-- Darkmantle Faceguard
							i(226843),	-- Darkmantle Armor
						}),
					},
				},
			}),
			cl(SHAMAN, {
				q(84160, {	-- An Earnest Proposition [H]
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
						-- Bracers
						i(227001),	-- Bindings of The Five Thunders
						i(227009),	-- Bracers of The Five Thunders
						i(227017),	-- Bands of The Five Thunders
						i(227025),	-- Wristguards of The Five Thunders
						i(227033),	-- Wrists of The Five Thunders
					},
				}),
				q(84192, {	-- Anthion's Parting Words [H]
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
					groups = {
						objective(1, {	-- 0/1 Boots of Elements
							cost = {{ "i", 226752, 1 }},	-- Boots of Elements
						}),
						objective(2, {	-- 0/1 Kilt of Elements
							cost = {{ "i", 226750, 1 }},	-- Kilt of Elements
						}),
						objective(3, {	-- 0/1 Pauldrons of Elements
							cost = {{ "i", 226753, 1 }},	-- Pauldrons of Elements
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
						i(227378, {	-- Resolve's Boots, Legs, and Shoulders Set
							-- Enhancement Tank
							i(227031),	-- Sabatons of The Five Thunders
							i(227028),	-- Legguards of The Five Thunders
							i(227027),	-- Shoulderguards of The Five Thunders
						}),
					},
				}),
				q(84176, {	-- Just Compensation [H]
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
							cost = {{ "i", 226754, 1 }},	-- Cord of Elements
						}),
						objective(2, {	-- 0/1 Gauntlets of Elements
							cost = {{ "i", 226748, 1 }},	-- Gauntlets of Elements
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
						i(227353, {	-- Resolve's Gloves and Belt Set
							-- Enhancement Tank
							i(227030),	-- Handguards of The Five Thunders
							i(227026),	-- Waistguard of The Five Thunders
						}),
					},
				}),
				q(84208, {	-- Saving the Best for Last [H]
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
							cost = {{ "i", 226755, 1 }},	-- Coif of Elements
						}),
						objective(2, {	-- 0/1 Vest of Elements
							cost = {{ "i", 226749, 1 }},	-- Vest of Elements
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
						i(227400, {	-- Resolve's Helm and Chestpiece Set
							-- Enhancement Tank
							i(227029),	-- Headpiece of The Five Thunders
							i(227032),	-- Chestguard of The Five Thunders
						}),
					},
				}),
			}),
			cl(WARLOCK, {
				{	-- An Earnest Proposition
					allianceQuestData = q(84153, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
					}),
					hordeQuestData = q(84161, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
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
						i(226913),	-- Deathmist Bindings
						i(226921),	-- Deathmist Wrists
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(84185),	-- Anthion's Parting Words [A]
					hordeQuestData = q(84193),	-- Anthion's Parting Words [H]
					qg = 16016,	-- Anthion Harmon
					sourceQuest = 9015,	-- The Challenge
					coord = { 30.9, 16.8, EASTERN_PLAGUELANDS },
					maps = { SCHOLOMANCE, STRATHOLME },
					classes = { WARLOCK },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Dreadmist Sandals
							cost = {{ "i", 226763, 1 }},	-- Dreadmist Sandals
						}),
						objective(2, {	-- 0/1 Dreadmist Leggings
							cost = {{ "i", 226760, 1 }},	-- Dreadmist Leggings
						}),
						objective(3, {	-- 0/1 Dreadmist Mantle
							cost = {{ "i", 226756, 1 }},	-- Dreadmist Mantle
						}),
						i(227379, {	-- Corrupted Boots, Legs, and Shoulders Set
							-- Ranged DPS
							i(226908),	-- Deathmist Sandals
							i(226910),	-- Deathmist Leggings
							i(226912),	-- Deathmist Mantle
						}),
						i(227380, {	-- Wicked Boots, Legs, and Shoulders Set
							-- Tank
							i(226919),	-- Deathmist Treads
							i(226916),	-- Deathmist Pants
							i(226915),	-- Deathmist Epaulets
						}),
					},
				},
				{	-- Just Compensation
					allianceQuestData = q(84169, {	-- Just Compensation [A]
						sourceQuest = 8977,	-- Return to Deliana
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84177, {	-- Just Compensation [H]
						sourceQuest = 8978,	-- Return to Mokvar
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
					}),
					maps = { SCHOLOMANCE, STRATHOLME },
					classes = { WARLOCK },
					lvl = 58,
					groups = {
						objective(1, {	-- 0/1 Dreadmist Belt
							cost = {{ "i", 226761, 1 }},	-- Dreadmist Belt
						}),
						objective(2, {	-- 0/1 Dreadmist Wraps
							cost = {{ "i", 226758, 1 }},	-- Dreadmist Wraps
						}),
						i(227354, {	-- Corrupted Gloves and Belt Set
							-- Ranged DPS
							i(226911),	-- Deathmist Wraps
							i(226905),	-- Deathmist Belt
						}),
						i(227355, {	-- Wicked Gloves and Belt Set
							-- Tank
							i(226918),	-- Deathmist Grasps
							i(226914),	-- Deathmist Cord
						}),
					},
				},
				{	-- Saving the Best for Last
					allianceQuestData = q(84201, {	-- Saving the Best for Last [A]
						sourceQuest = 8997,	-- Back to the Beginning [ALLIANCE]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84209, {	-- Saving the Best for Last [H]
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
							cost = {{ "i", 226762, 1 }},	-- Dreadmist Mask
						}),
						objective(2, {	-- 0/1 Dreadmist Robe
							cost = {{ "i", 226757, 1 }},	-- Dreadmist Robe
						}),
						i(227401, {	-- Corrupted Helm and Chestpiece Set
							-- Ranged DPS
							i(226909),	-- Deathmist Mask
							i(226906),	-- Deathmist Robe
						}),
						i(227402, {	-- Wicked Helm and Chestpiece Set
							-- Tank
							i(226917),	-- Deathmist Hood
							i(226920),	-- Deathmist Embrace
						}),
					},
				},
			}),
			cl(WARRIOR, {
				{	-- An Earnest Proposition
					allianceQuestData = q(84154, {	-- An Earnest Proposition [A]
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
						maps = { WINTERSPRING, SCHOLOMANCE, STRATHOLME },
						groups = {
							objective(1, {	-- 0/15 Winterspring Blood Sample
								provider = { "i", 21928 },	-- Winterspring Blood Sample
							}),
						},
					}),
					hordeQuestData = q(84162, {	-- An Earnest Proposition [H]
						qg = 16012,	-- Mokvar
						coord = { 35.0, 38.3, ORGRIMMAR },
						maps = { SILITHUS, SCHOLOMANCE, STRATHOLME },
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
					classes = { WARRIOR },
					cost = {
						{ "g", 200000 },	-- 20g
					},
					lvl = 58,
					groups = {
						objective(2, {	-- 0/1 Bracers of Valor
							cost = {{ "i", 16735, 1 }},	-- Bracers of Valor
						}),
						-- Bracers
						i(226863),	-- Bracers of Heroism
						i(226865),	-- Wristguards of Heroism
						i(226873),	-- Wrists of Heroism
					},
				},
				{	-- Anthion's Parting Words
					allianceQuestData = q(84186),	-- Anthion's Parting Words [A]
					hordeQuestData = q(84194),	-- Anthion's Parting Words [H]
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
					groups = {
						objective(1, {	-- 0/1 Boots of Valor
							cost = {{ "i", 226764, 1 }},	-- Boots of Valor
						}),
						objective(2, {	-- 0/1 Legplates of Valor
							cost = {{ "i", 226767, 1 }},	-- Legplates of Valor
						}),
						objective(3, {	-- 0/1 Spaulders of Valor
							cost = {{ "i", 226768, 1 }},	-- Spaulders of Valor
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
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84178, {	-- Just Compensation [H]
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
							cost = {{ "i", 226765, 1 }},	-- Belt of Valor
						}),
						objective(2, {	-- 0/1 Gauntlets of Valor
							cost = {{ "i", 226771, 1 }},	-- Gauntlets of Valor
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
						qg = 16013,	-- Deliana
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(84210, {	-- Saving the Best for Last [H]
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
							cost = {{ "i", 226769, 1 }},	-- Helm of Valor
						}),
						objective(2, {	-- 0/1 Breastplate of Valor
							cost = {{ "i", 226770, 1 }},	-- Breastplate of Valor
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
							84147,	-- An Earnest Proposition
							84148,	-- An Earnest Proposition
							84149,	-- An Earnest Proposition
							84150,	-- An Earnest Proposition
							84151,	-- An Earnest Proposition
							84152,	-- An Earnest Proposition
							84153,	-- An Earnest Proposition
							84154,	-- An Earnest Proposition
						},
						qg = 16013,	-- Deliana
						qi = 21985,	-- Sealed Blood Container
						coord = { 43.5, 52.6, IRONFORGE },
					}),
					hordeQuestData = q(8923, {	-- A Supernatural Device [H]
						sourceQuests = {
							84155,	-- An Earnest Proposition
							84156,	-- An Earnest Proposition
							84157,	-- An Earnest Proposition
							84158,	-- An Earnest Proposition
							84159,	-- An Earnest Proposition
							84160,	-- An Earnest Proposition
							84161,	-- An Earnest Proposition
							84162,	-- An Earnest Proposition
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
							84179,	-- Anthion's Parting Words
							84180,	-- Anthion's Parting Words
							84181,	-- Anthion's Parting Words
							84182,	-- Anthion's Parting Words
							84183,	-- Anthion's Parting Words
							84184,	-- Anthion's Parting Words
							84185,	-- Anthion's Parting Words
							84186,	-- Anthion's Parting Words
						},
						qg = 16013,	-- Deliana
						coord = { 43.53, 52.64, IRONFORGE },
					}),
					hordeQuestData = q(9032, {	-- Bodley's Unfortunate Fate [H]
						sourceQuests = {
							84187,	-- Anthion's Parting Words
							84188,	-- Anthion's Parting Words
							84189,	-- Anthion's Parting Words
							84190,	-- Anthion's Parting Words
							84191,	-- Anthion's Parting Words
							84192,	-- Anthion's Parting Words
							84193,	-- Anthion's Parting Words
							84194,	-- Anthion's Parting Words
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
					description = "Bodley is standing right outside the entrance to Blackrock Spire.",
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
					groups = { i(22137) },	-- Ysida's Satchel
					groups = {
						objective(1, {	-- Ysida freed
							provider = { "n", 16031 },	-- Ysida Harmon
						}),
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
							84163,	-- Just Compensation
							84164,	-- Just Compensation
							84165,	-- Just Compensation
							84166,	-- Just Compensation
							84167,	-- Just Compensation
							84168,	-- Just Compensation
							84169,	-- Just Compensation
							84170,	-- Just Compensation
						},
						qg = 16013,	-- Deliana
						coord = { 43.53, 52.64, IRONFORGE },
					}),
					hordeQuestData = q(8930, {	-- In Search of Anthion [H]
						sourceQuests = {
							84171,	-- Just Compensation
							84172,	-- Just Compensation
							84173,	-- Just Compensation
							84174,	-- Just Compensation
							84175,	-- Just Compensation
							84176,	-- Just Compensation
							84177,	-- Just Compensation
							84178,	-- Just Compensation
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
					cr = 16042,	-- Lord Valthalak
					lvl = 58,
					groups = {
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
						objective(1, {	-- 0/1 Brazier of Beckoning [Lord Valthalak]
							cost = {{ "i", 22056, 1 }},	-- Brazier of Beckoning [Lord Valthalak]
						}),
						i(22057),	-- Brazier of Invocation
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
							description = "Long after Classic is over, you can use this item to summon Unobtainable bosses and earn quite a bit of gold doing so for Transmog and other purposes. Save this item forever.",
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
							providers = {
								{ "i", 22048 },	-- Lord Valthalak's Amulet
								{ "i", 22047 },	-- Top Piece of Lord Valthalak's Amulet
								{ "i", 22046 },	-- Right Piece of Lord Valthalak's Amulet
								{ "i", 21984 },	-- Left Piece of Lord Valthalak's Amulet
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
							providers = {
								{ "i", 22048 },	-- Lord Valthalak's Amulet
								{ "i", 22047 },	-- Top Piece of Lord Valthalak's Amulet
								{ "i", 22046 },	-- Right Piece of Lord Valthalak's Amulet
								{ "i", 21984 },	-- Left Piece of Lord Valthalak's Amulet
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
							providers = {
								{ "i", 22048 },	-- Lord Valthalak's Amulet
								{ "i", 22047 },	-- Top Piece of Lord Valthalak's Amulet
								{ "i", 22046 },	-- Right Piece of Lord Valthalak's Amulet
								{ "i", 21984 },	-- Left Piece of Lord Valthalak's Amulet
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
							providers = {
								{ "i", 22048 },	-- Lord Valthalak's Amulet
								{ "i", 22047 },	-- Top Piece of Lord Valthalak's Amulet
								{ "i", 22046 },	-- Right Piece of Lord Valthalak's Amulet
								{ "i", 21984 },	-- Left Piece of Lord Valthalak's Amulet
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
});
