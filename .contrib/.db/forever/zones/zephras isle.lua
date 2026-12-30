---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local AWARDED_AUTOMATICALLY_UPON_REACHING_EXALTED_WITH_THE_NIGHTCLAW_DESCRIPTION = createLocalizationString({
	readable = "Awarded automatically upon reaching Exalted with the Nightclaw Druids.",
	constant = "AWARDED_AUTOMATICALLY_UPON_REACHING_EXALTED_WITH_THE_NIGHTCLAW_DESCRIPTION",
	export = true,
	text = {
		en = "Awarded automatically upon reaching Exalted with the Nightclaw Druids.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与夜爪德鲁伊的声望达到崇拜时自动获得。",
		-- TODO: tw = "",
	},
});
local USE_A_NIGHT_WATCHMANS_TORCH_IN_THE_RUINS_DESCRIPTION = createLocalizationString({
	readable = "Use a Night Watchman's Torch in the Ruins of Ban'aethal to uncover the hilt.",
	constant = "USE_A_NIGHT_WATCHMANS_TORCH_IN_THE_RUINS_DESCRIPTION",
	export = true,
	text = {
		en = "Use a Night Watchman's Torch in the Ruins of Ban'aethal to uncover the hilt.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在巴纳伊萨尔遗迹使用守夜人的火把，以找出剑柄。",
		-- TODO: tw = "",
	},
});
local TARGET_THE_SINGING_FROGS_ON_THE_ROCK_AT_DESCRIPTION = createLocalizationString({
	readable = "Target the singing frogs on the rock at the top of the waterfall and use /sing (at leas...",
	constant = "TARGET_THE_SINGING_FROGS_ON_THE_ROCK_AT_DESCRIPTION",
	export = true,
	text = {
		en = "Target the singing frogs on the rock at the top of the waterfall and use /sing (at least two frogs need to be on the rock). They disappear and a Musical Gustjumper appears on the log next to you; click it to get the pet.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "选中瀑布顶端岩石上唱歌的青蛙并使用 /sing（岩石上至少需要两只青蛙）。它们会消失，随后你身旁的原木上会出现一只音乐跃风蛙；点击它即可获得该宠物。",
		-- TODO: tw = "",
	},
});
local A_SMALL_BLUE_GLOW_IN_THE_GROUND_IT_DESCRIPTION = createLocalizationString({
	readable = "A small blue glow in the ground. It has several spawn points.",
	constant = "A_SMALL_BLUE_GLOW_IN_THE_GROUND_IT_DESCRIPTION",
	export = true,
	text = {
		en = "A small blue glow in the ground. It has several spawn points.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "地面上的一小团蓝色光芒。它有多个刷新点。",
		-- TODO: tw = "",
	},
});
local SPAWNS_RANDOMLY_THROUGHOUT_ZEPHRAS_ISLE_DESCRIPTION = createLocalizationString({
	readable = "Spawns randomly throughout Zephras Isle.",
	constant = "SPAWNS_RANDOMLY_THROUGHOUT_ZEPHRAS_ISLE_DESCRIPTION",
	export = true,
	text = {
		en = "Spawns randomly throughout Zephras Isle.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在泽弗拉斯岛各处随机刷新。",
		-- TODO: tw = "",
	},
});

maproot(MAP.ZEPHRAS_ISLE, {
	lore = "Once a secluded island oasis in the sky, Zephras Isle now welcomes the next generation of WoW’s newest race – the Skyborne – to protect this floating island and secure its future.",
	icon = [[~_.asset("zephrasisland")]],
	timeline = { TIMELINE.ADDED_1_60_1 },
	maps = { 2665 },	-- Zephras Isle (Flight Path Map)
	groups = {
		explorationHeader({
			exploration(17675),	-- East Pylon Watchtower
			exploration(17684),	-- Fairweather Stables
			exploration(16636),	-- Falaath Village
			exploration(16626),	-- Gustberry Lowlands
			exploration(17677),	-- Overlook Standing Stones
			exploration(16630),	-- Rohashi Spires
			exploration(16833),	-- Ruins of Ban'aethal
			exploration(16631),	-- Shadowgale Forest
			exploration(16623),	-- Shen'dar Highlands
			exploration(16624),	-- Shen'dar Village
			exploration(16629),	-- Shrine of Akir
			exploration(16622),	-- Thendal Grove
			exploration(17678),	-- Thendal Standing Stones
			exploration(16635),	-- Thendal Village
			exploration(16638),	-- Valanaar
			exploration(16628),	-- Valanaar Skydocks
			exploration(17674),	-- West Pylon Watchtower
			exploration(16663),	-- Windfield Orchard
			exploration(16625),	-- Windsong Lake
			exploration(17676),	-- Windsong Standing Stones
		}),
		n(FACTIONS, {
			faction(FACTION_HIGH_ORDER, {	-- High Order
				icon = 7749892,
				maps = { MAP.ALTERAC_MOUNTAINS },
				OnTooltip = [[_.OnTooltipDB.RuneclothTurnIns]],
				races = ALLIANCE_ONLY,
			}),
			faction(FACTION_NIGHTCLAW_DRUIDS, {	-- Nightclaw Druids
				icon = 132115,
				groups = {
					title(38, {	-- %s of the Nightclaw
						description = AWARDED_AUTOMATICALLY_UPON_REACHING_EXALTED_WITH_THE_NIGHTCLAW_DESCRIPTION,
					}),
				},
			}),
			faction(FACTION_WINDSHAPERS, {	-- Windshapers
				icon = 7813745,
				maps = { MAP.MULGORE },
				OnTooltip = [[_.OnTooltipDB.RuneclothTurnIns]],
				races = HORDE_ONLY,
			}),
		}),
		n(PROFESSIONS, {
			prof(ALCHEMY, {
				n(253004, {	-- Iaadaria Bitterwind <Alchemist>
					coord = { 66.2, 79.4, MAP.ZEPHRAS_ISLE },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ALCHEMY_APPRENTICE"),
						{"pop"},
					},
				}),
				n(257019, {	-- Nyassa Swiftdraught <Alchemist>
					coord = { 43.6, 43.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("ALCHEMY_APPRENTICE"),
						{"pop"},
					},
				}),
				n(257005, {	-- Valiena Swiftgale <Alchemist>
					coord = { 59.2, 76.2, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("ALCHEMY_APPRENTICE"),
						{"pop"},
					},
				}),
			}),
			prof(BLACKSMITHING, {
				n(251913, {	-- Aedi Thriceforged <Blacksmith>
					coord = { 44.8, 44.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("BLACKSMITHING_APPRENTICE"),
						{"pop"},
					},
				}),
				n(252479, {	-- Daeann Steelwind <Blacksmith>
					coord = { 65.4, 80.2, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("BLACKSMITHING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(COOKING, {
				n(257006, {	-- Nyalah Brightfire <Cook>
					coord = { 60.6, 72.6, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("COOKING_APPRENTICE"),
						SymSelector.select("COOKING_JOURNEYMAN"),
						SymSelector.select("COOKING_EXPERT"),
						SymSelector.select("COOKING_ARTISAN"),
						{"pop"},
					},
				}),
				n(251905, {	-- Zerril Softbreeze <Cook>
					coord = { 43.8, 43.8, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("COOKING_APPRENTICE"),
						SymSelector.select("COOKING_JOURNEYMAN"),
						SymSelector.select("COOKING_EXPERT"),
						SymSelector.select("COOKING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
			prof(ENCHANTING, {
				n(257004, {	-- Eaysaa Brightgust <Enchanter>
					coord = { 59.2, 76.2, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("ENCHANTING_APPRENTICE"),
						{"pop"},
					},
					groups = {
						i(6342),	-- Formula: Enchant Chest - Minor Intellect (RECIPE!)
					},
				}),
				n(257020, {	-- Nasalanna Windsinger <Enchanter>
					coord = { 43.2, 43.2, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("ENCHANTING_APPRENTICE"),
						{"pop"},
					},
				}),
			}),
			prof(ENGINEERING, {
				n(251684, {	-- Strange Hermit
					coord = { 54.0, 39.0, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("ENGINEERING_APPRENTICE"),
						{"pop"},
					},
				}),
			}),
			prof(FIRST_AID, {
				n(257007, {	-- Melasa Fairmend <Medic>
					coord = { 63.0, 72.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("FIRST_AID_APPRENTICE"),
						SymSelector.select("FIRST_AID_JOURNEYMAN"),
						SymSelector.select("FIRST_AID_EXPERT"),
						{"pop"},
					},
				}),
				n(257018, {	-- Naleeia Tattermend <Medic>
					coord = { 43.0, 46.2, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("FIRST_AID_APPRENTICE"),
						SymSelector.select("FIRST_AID_JOURNEYMAN"),
						SymSelector.select("FIRST_AID_EXPERT"),
						{"pop"},
					},
				}),
			}),
			prof(FISHING, {
				n(257008, {	-- Baelann Swiftcurrent <Fisher>
					coord = { 63.2, 75.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("FISHING_APPRENTICE"),
						SymSelector.select("FISHING_JOURNEYMAN"),
						{"pop"},
					},
				}),
				n(251992, {	-- Fenn Fairweather <Fisherman>
					coord = { 45.0, 48.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("FISHING_APPRENTICE"),
						SymSelector.select("FISHING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(HERBALISM, {
				n(257021, {	-- Halassa Fernbreeze <Herbalist>
					coord = { 43.0, 43.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("HERBALISM_APPRENTICE"),
						SymSelector.select("HERBALISM_JOURNEYMAN"),
						SymSelector.select("HERBALISM_EXPERT"),
						SymSelector.select("HERBALISM_ARTISAN"),
						{"pop"},
					},
				}),
				n(254345, {	-- Syriel Nightrain <Herbalist>
					coord = { 57.8, 75.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("HERBALISM_APPRENTICE"),
						SymSelector.select("HERBALISM_JOURNEYMAN"),
						SymSelector.select("HERBALISM_EXPERT"),
						SymSelector.select("HERBALISM_ARTISAN"),
						{"pop"},
					},
				}),
			}),
			prof(LEATHERWORKING, {
				n(252376, {	-- Emerii Tallgust <Leatherworker>
					coord = { 63.8, 80.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("LEATHERWORKING_JOURNEYMAN"),
						{"pop"},
					},
				}),
				n(251993, {	-- Indari Sunseam <Leatherworker>
					coord = { 44.6, 44.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("LEATHERWORKING_APPRENTICE"),
						{"pop"},
					},
				}),
			}),
			prof(MINING, {
				n(252388, {	-- Halavuul Cragwind <Mining Trainer>
					coord = { 65.4, 80.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("MINING_APPRENTICE"),
						SymSelector.select("MINING_JOURNEYMAN"),
						SymSelector.select("MINING_EXPERT"),
						SymSelector.select("MINING_ARTISAN"),
						{"pop"},
					},
				}),
				n(257022, {	-- Messana Crestwind <Miner>
					coord = { 44.6, 44.6, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("MINING_APPRENTICE"),
						SymSelector.select("MINING_JOURNEYMAN"),
						SymSelector.select("MINING_EXPERT"),
						SymSelector.select("MINING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
			prof(POISONS, {
				n(252379, {	-- Eltheen Nightbreeze <Rogue Trainer>
					coord = { 59.8, 72.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("POISONS_RECIPES"),
						{"pop"},
					},
				}),
			}),
			prof(SKINNING, {
				n(257003, {	-- Ishlee Breezewhisper <Skinner>
					coord = { 59.4, 76.0, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("SKINNING_APPRENTICE"),
						SymSelector.select("SKINNING_JOURNEYMAN"),
						SymSelector.select("SKINNING_EXPERT"),
						SymSelector.select("SKINNING_ARTISAN"),
						{"pop"},
					},
				}),
				n(257024, {	-- Mendalass Tattermend <Skinner>
					coord = { 43.2, 43.4, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("SKINNING_APPRENTICE"),
						SymSelector.select("SKINNING_JOURNEYMAN"),
						SymSelector.select("SKINNING_EXPERT"),
						SymSelector.select("SKINNING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
			prof(TAILORING, {
				n(252380, {	-- Othesia Evengale <Tailor>
					coord = { 64.4, 81.0, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("TAILORING_JOURNEYMAN"),
						{"pop"},
					},
				}),
				n(251991, {	-- Taleen Shimmerthread <Tailor>
					coord = { 44.8, 44.2, MAP.ZEPHRAS_ISLE },
					sym = {
						SymSelector.select("TAILORING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
		}),
		n(QUESTS, {
			q(93746, {	-- A Firm Response
				sourceQuest = 93738,	-- The Broken Construct
				qg = 251968,	-- Ayessa Dawnsinger
				coord = { 59.0, 79.6, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 4,
				sym = {{ "select", "itemID", 250339 }},	-- Minor Mageblood Elixir
				groups = {
					i(263305),	-- Windshaped Shield
				},
			}),
			q(92708, {	-- A Grand Adventure
				sourceQuest = 92700,	-- The Grand Skyseer
				qg = 251968,	-- Ayessa Dawnsinger
				coord = { 59.0, 79.6, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 7,
			}),
			q(92709, {	-- A Grand Adventure
				sourceQuest = 92699,	-- The Supreme Magister
				qg = 252475,	-- Elaadrin Evengale
				coord = { 66.6, 79.8, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 7,
				groups = {
					objective(1, {	-- 0/1 Listen to Elaadrin
						provider = { "n", 252475 },	-- Elaadrin Evengale
						coord = { 66.5, 79.8, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(93927, {	-- A Last Request
				sourceQuest = 93926,	-- The Western Watch
				qg = 252155,	-- Peacekeeper Vaaniel
				coord = { 42.4, 62.0, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				groups = {
					o(617704, {	-- Bloody Note
						coord = { 42.4, 62.1, MAP.ZEPHRAS_ISLE },
						groups = { i(254871) },	-- Bloody Note (QI!)
					}),
					o(617674, {	-- Arvensus Shadowsong
						coord = { 41.0, 64.1, MAP.ZEPHRAS_ISLE },
						groups = { i(263418) },	-- Shadowsong Family Signet (QI!)
					}),
					o(617675, {	-- Raani Windgazer
						coord = { 41.0, 64.1, MAP.ZEPHRAS_ISLE },
						groups = { i(263415) },	-- Raani's Lucky Feather (QI!)
					}),
				},
			}),
			q(93951, {	-- A Little Beauty
				sourceQuests = {
					92514,	-- Welcome to Shen'dar Village (H)
					93461,	-- Welcome to Shen'dar Village (A)
				},
				sourceQuestNumRequired = 1,
				qg = 251991,	-- Taleen Shimmerthread
				coord = { 44.8, 44.2, MAP.ZEPHRAS_ISLE },
				lvl = 4,
				groups = {
					o(617839, {	-- Hippogryph Down
						i(263493),	-- Hippogryph Down (QI!)
					}),
				},
			}),
			q(94413, {	-- A Magical Affront
				sourceQuest = 92596,	-- The High Order
				qg = 251903,	-- Rathiril Sunlance
				coord = { 45.0, 46.4, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 4,
				sym = {{ "select", "itemID", 2454 }},	-- Elixir of Minor Strength
				groups = {
					objective(1, {	-- 0/6 Windshaper Novice Seer defeated
						provider = { "n", 257532 },	-- Windshaper Novice Seer
					}),
					i(263428),	-- Dowsing Rod
				},
			}),
			q(94493, {	-- A Sacrifice in Vain
				altQuests = { 94484 },	-- Unnerving Silence
				qg = 257944,	-- Elegael Thornpaw <Nightclaw Druid>
				coord = { 61.6, 39.2, MAP.ZEPHRAS_ISLE },
				lvl = 8,
			}),
			q(92485, {	-- A Student of Nature
				sourceQuest = 92461,	-- Harmony in Balance
				qg = 251361,	-- Rorian the Dayseeker
				qi = 282420,	-- Folder Parchment (PQI!)
				coord = { 42.1, 23.5, MAP.ZEPHRAS_ISLE },
				classes = { DRUID },
				lvl = 2,
			}),
			q(92481, {	-- A Student of the Arcane
				qg = 251361,	-- Rorian the Dayseeker
				coord = { 42.1, 23.5, MAP.ZEPHRAS_ISLE },
				sourceQuest = 92461,	-- Harmony in Balance
				classes = { MAGE },
				races = ALLIANCE_ONLY,
				lvl = 2,
				groups = { i(282416), },	-- Glowing Recall Crystal
			}),
			q(92471, {	-- Aetheen of the Gales
				qg = 251361,	-- Rorian the Dayseeker
				coord = { 42.1, 23.5, MAP.ZEPHRAS_ISLE },
				lvl = 4,
			}),
			q(92473, {	-- Aggressive Encroachment
				sourceQuest = 92471,	-- Aetheen of the Gales
				qg = 257551,	-- Valreaa Valewind
				coord = { 42.4, 25.2, MAP.ZEPHRAS_ISLE },
				lvl = 3,
				groups = {
					objective(1, {	-- 0/6 Scrawny Ursera Claw
						provider = { "i", 251918 },	-- Scrawny Ursera Claw
						coord = { 40.4, 27.0, MAP.ZEPHRAS_ISLE },
						cr = 250926,	-- Scrawny Ursera
					}),
					i(257257),	-- Thendal Ranger's Shoes
					i(257264),	-- Thendal Ranger's Gloves
					i(257263),	-- Thendal Ranger's Belt
				},
			}),
			q(92465, {	-- Agitators
				sourceQuest = 92464,	-- Elemental Unrest
				qg = 249363,	-- Yala Windwatcher
				coord = { 47.3, 21.9, MAP.ZEPHRAS_ISLE },
				lvl = 2,
				groups = {
					objective(1, {	-- 0/7 Al'Aketh Convert
						provider = { "n", 251160 },	-- Al'Aketh Convert
					}),
					objective(2, {	-- 0/6 Roiling Winds
						provider = { "n", 251143 },	-- Roiling Winds
					}),
				},
			}),
			q(94896, {	-- Aid For The Refugees
				qg = 259012,	-- Ealaane Nimbuswalker
				coord = { 65.8, 74.4, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				groups = {
					objective(1, {	-- 0/8 Abandoned Belongings
						providers = {
							{ "i", 266433 },	-- Abandoned Belongings
							{ "o", 623295 },	-- Abandoned Belongings
						},
						coord = { 58.0, 31.9, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(98512, {	-- Al'Aketh Assassins
				qg = 273017,	-- Fendaal Windstone
				coord = { 56.8, 61.0, MAP.ZEPHRAS_ISLE },
				lvl = 6,
			}),
			q(92544, {	-- Al'Aketh Thugs
				qg = 252095,	-- Hanaa Nightwind
				coord = { 38.2, 30.2, MAP.ZEPHRAS_ISLE },
				lvl = 2,
				groups = {
					objective(1, {	-- 0/6 Al'Aketh Brute slain
						provider = { "n", 251145 },	-- Al'Aketh Brute
					}),
					objective(2, {	-- 0/4 Al'Aketh Neophyte slain
						provider = { "n", 251448 },	-- Al'Aketh Neophyte
					}),
					objective(3, {	-- 0/1 Malduko Cloudcrush slain
						provider = { "n", 256935 },	-- Malduko Cloudcrush
						coord = { 35.6, 33.2, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(92528, {	-- Among the Faithful
				sourceQuest = 92529,	-- Falaath Village
				qg = 257065,	-- Missionary Jasaan
				coord = { 46.8, 56.2, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				groups = {
					i(257332),	-- Stained Ritual Dagger
					i(257333),	-- Curved Scimitar
					i(273877),	-- Windswept Shortbow
				},
			}),
			q(92483, {	-- At Home in the Shadows
				sourceQuest = 92461,	-- Harmony in Balance
				qg = 251361,	-- Rorian the Dayseeker
				qi = 282422,	-- Simple Note (PQI!)
				coord = { 42.1, 23.5, MAP.ZEPHRAS_ISLE },
				classes = { ROGUE },
				lvl = 2,
			}),
			q(92834, {	-- Avenged Tenfold
				sourceQuest = 92840,	-- Catching Wind
				qg = 252475,	-- Elaadrin Evengale
				coord = { 66.6, 79.8, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 6,
				groups = {
					objective(1, {	-- 0/10 Al'Aketh Windstone Charm
						provider = { "i", 255658 },	-- Al'Aketh Windstone Charm
						crs = {
							253511,	-- Al'Aketh Pillager
							253195,	-- Al'Aketh Preacher
						},
						coords = {
							{ 66.2, 62.2, MAP.ZEPHRAS_ISLE },
							{ 64.6, 62.7, MAP.ZEPHRAS_ISLE },
						},
					}),
					i(263401),	-- Martyr's Armor
					i(263402),	-- Sash of Sorrow
					i(263403),	-- Cilice of Regret
				},
			}),
			q(93740, {	-- Blood for Blood
				sourceQuest = 93746,	-- A Firm Response
				qg = 251968,	-- Ayessa Dawnsinger
				coord = { 59.0, 79.6, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 6,
			}),
			q(92679, {	-- Blood Tithe
				qg = 252448,	-- Alvarion Windfield
				coord = { 62.0, 73.2, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				groups = {
					objective(1, {	-- 0/1 Find Aamelia Windfield
						provider = { "n", 252800 },	-- Aamelia Windfield
						coord = { 47.3, 79.6, MAP.ZEPHRAS_ISLE },
					}),
					objective(2, {	-- 0/1 Listen to Alvarion Windfield's Story (Optional)
						provider = { "n", 252448 },	-- Alvarion Windfield
						coord = { 62.0, 73.2, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(93797, {	-- Boughs in the Wind
				sourceQuest = 93791,	-- Speak with Belann
				qg = 256507,	-- Belann Windwood <Staff Merchant>
				coord = { 62.8, 77.4, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				classes = { MAGE },
				lvl = 10,
				sym = {{ "select", "itemID", 250344 }},	-- Elixir of Minor Spirit
				groups = {
					i(263430),	-- Windbough Wand
				},
			}),
			q(92645, {	-- Breaking the Breaker
				sourceQuest = 93320,	-- Tower Defense
				qg = 252378,	-- Yorana Windyreed
				coord = { 69.6, 67.0, MAP.ZEPHRAS_ISLE },
				lvl = 6,
				groups = {
					objective(1, {	-- 0/1 Commander Belguilos slain
						provider = { "n", 252666 },	-- Commander Belguilos
						coord = { 65.6, 65.5, MAP.ZEPHRAS_ISLE },
					}),
					i(263335),	-- Hunter's Cord
					i(263336),	-- Windsong Bangles
					i(263337),	-- Breaker's Gauntlets
				},
			}),
			q(93949, {	-- Bugged
				sourceQuest = 93948,	-- Deliver the Signet
				qg = 252383,	-- Valennia Stormfist
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				lvl = 6,
				groups = {
					objective(1, {	-- 0/8 Enchanted Skyhopper Exterminated
						providers = {
							--{ "n", 251314 },	-- Skyhopper (Currently gives no quest credit on Beta, uncomment if they fix it)
							{ "n", 251727 },	-- Skyhopper
						},
						coord = { 61.7, 75.8, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(92466, {	-- Call of Earth
				altQuests = {
					1516,	-- Call of Earth (1/3)
					1519,	-- Call of Earth (1/3)
				},
				qg = 251374,	-- Windshaper Boro <Shaman Trainer>
				coord = { 42.8, 23.6, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				classes = { SHAMAN },
				lvl = 3,
			}),
			q(92467, {	-- Call of Earth
				sourceQuest = 92466,	-- Call of Earth
				qg = 251374,	-- Windshaper Boro
				coord = { 42.8, 23.6, MAP.ZEPHRAS_ISLE },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 3,
			}),
			q(92468, {	-- Call of Earth
				sourceQuest = 92467,	-- Call of Earth
				qg = 251166,	-- Minor Manifestation of Earth
				coord = { 49.6, 24.0, MAP.ZEPHRAS_ISLE },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 3,
				groups = {
					i(5175),	-- Earth Totem
				},
			}),
			q(98517, {	-- Call of Fire (Breadcrumb)
				qgs = {
					3032,	-- Beram Skychaser <Shaman Trainer>
					3344,	-- Kardris Dreamseeker <Shaman Trainer>
					3066,	-- Narm Skychaser <Shaman Trainer>
					3173,	-- Swart <Shaman Trainer>
				},
				coords = {
					{ 22.8, 19.4, MAP.THUNDER_BLUFF },
					{ 38.8, 36.4, MAP.ORGRIMMAR },
					{ 48.4, 59.2, MAP.MULGORE },
					{ 54.4, 42.6, MAP.DUROTAR },
				},
				classes = { SHAMAN },
				races = { SKYBORNE_HORDE },
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(97243, {	-- Call of Fire
				sourceQuest = 98517,	-- Call of Fire (Breadcrumb)
				qgs = {
					254082,	-- Aarnor Galestrike <Shaman Trainer>
					252382,	-- Sessaria Skystride <Shaman Trainer>
				},
				qi = 6653,	-- Torch of the Dormant Flame (PQI!)
				coords = {
					{ 43.4, 44.8, MAP.ZEPHRAS_ISLE },
					{ 58.2, 78.4, MAP.ZEPHRAS_ISLE },
				},
				classes = { SHAMAN },
				races = { SKYBORNE_HORDE },
				lvl = 10,
			}),
			q(97244, {	-- Call of Fire
				sourceQuest = 97243,	-- Call of Fire
				qg = 268592,	-- Olariaan Swiftburn
				coord = { 51.2, 86.0, MAP.ZEPHRAS_ISLE },
				classes = { SHAMAN },
				races = { SKYBORNE_HORDE },
				lvl = 10,
			}),
			q(97245, {	-- Call of Fire
				sourceQuest = 97244,	-- Call of Fire
				qg = 268592,	-- Olariaan Swiftburn
				coord = { 51.2, 86.0, MAP.ZEPHRAS_ISLE },
				classes = { SHAMAN },
				races = { SKYBORNE_HORDE },
				lvl = 10,
			}),
			q(97257, {	-- Call of Fire
				sourceQuest = 97245,	-- Call of Fire
				qg = 268592,	-- Olariaan Swiftburn
				qi = 277329,	-- Torch of Eternal Flame (PQI!)
				coord = { 51.2, 86.0, MAP.ZEPHRAS_ISLE },
				classes = { SHAMAN },
				races = { SKYBORNE_HORDE },
				lvl = 10,
				groups = {
					i(5176),	-- Fire Totem
					i(263412),	-- Totem of Charged Flames
				},
			}),
			q(97963, {	-- Camping 101: Alchemy
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96045,	-- Camping 101: Alchemy [Dun Morogh]
					97899,	-- Camping 101: Alchemy [Durotar]
					97915,	-- Camping 101: Alchemy [Elwynn Forest]
					97927,	-- Camping 101: Alchemy [Mulgore]
					97938,	-- Camping 101: Alchemy [Teldrassil]
					97951,	-- Camping 101: Alchemy [Tirisfal Glades]
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = ALCHEMY,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1230564 },
				groups = { recipe(1230564), },
			}),
			q(97964, {	-- Camping 101: Blacksmithing
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96044,	-- Camping 101: Blacksmithing [Dun Morogh]
					97900,	-- Camping 101: Blacksmithing [Durotar]
					97916,	-- Camping 101: Blacksmithing [Elwynn Forest]
					97928,	-- Camping 101: Blacksmithing [Mulgore]
					97939,	-- Camping 101: Blacksmithing [Teldrassil]
					97952,	-- Camping 101: Blacksmithing [Tirisfal Glades]
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = BLACKSMITHING,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1230171 },
				groups = { recipe(1230171), },
			}),
			q(96646, {	-- Camping 101: Cooking
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96626,	-- Camping 101: Cooking [Elwynn Forest]
					96629,	-- Camping 101: Cooking [Dun Morogh]
					96634,	-- Camping 101: Cooking [Teldrassil]
					96655,	-- Camping 101: Cooking [Durotar]
					96658,	-- Camping 101: Cooking [Tirisfal Glades]
					96661,	-- Camping 101: Cooking [Mulgore]
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				lvl = 4,
			}),
			q(98284, {	-- Camping 101: Enchanting
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96059,	-- Camping 101: Enchanting [Dun Morogh]
					97901,	-- Camping 101: Enchanting [Durotar]
					97917,	-- Camping 101: Enchanting [Elwynn Forest]
					97929,	-- Camping 101: Enchanting [Mulgore]
					97940,	-- Camping 101: Enchanting [Teldrassil]
					97953,	-- Camping 101: Enchanting [Tirisfal Glades]
					98286,	-- Camping 101: Enchanting
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = ENCHANTING,
				races = HORDE_ONLY,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1230643 },
				groups = { recipe(1230643), },
			}),
			q(98286, {	-- Camping 101: Enchanting
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96059,	-- Camping 101: Enchanting [Dun Morogh]
					97901,	-- Camping 101: Enchanting [Durotar]
					97917,	-- Camping 101: Enchanting [Elwynn Forest]
					97929,	-- Camping 101: Enchanting [Mulgore]
					97940,	-- Camping 101: Enchanting [Teldrassil]
					97953,	-- Camping 101: Enchanting [Tirisfal Glades]
					98284,	-- Camping 101: Enchanting
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = ENCHANTING,
				races = ALLIANCE_ONLY,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1230643 },
				groups = { recipe(1230643), },
			}),
			q(98285, {	-- Camping 101: Engineering
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96058,	-- Camping 101: Engineering [Dun Morogh]
					97902,	-- Camping 101: Engineering [Durotar]
					97918,	-- Camping 101: Engineering [Elwynn Forest]
					97930,	-- Camping 101: Engineering [Mulgore]
					97941,	-- Camping 101: Engineering [Teldrassil]
					97954,	-- Camping 101: Engineering [Tirisfal Glades]
					98287,	-- Camping 101: Engineering
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = ENGINEERING,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1230656 },
				groups = { recipe(1230656), },
			}),
			q(97965, {	-- Camping 101: First Aid
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96047,	-- Camping 101: First Aid [Dun Morogh]
					97903,	-- Camping 101: First Aid [Durotar]
					97919,	-- Camping 101: First Aid [Elwynn Forest]
					97931,	-- Camping 101: First Aid [Mulgore]
					97942,	-- Camping 101: First Aid [Teldrassil]
					97955,	-- Camping 101: First Aid [Tirisfal Glades]
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = FIRST_AID,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1230117 },
				groups = { recipe(1230117), },
			}),
			q(97967, {	-- Camping 101: Fishing
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96050,	-- Camping 101: Fishing [Dun Morogh]
					97904,	-- Camping 101: Fishing [Durotar]
					97920,	-- Camping 101: Fishing [Elwynn Forest]
					97932,	-- Camping 101: Fishing [Mulgore]
					97943,	-- Camping 101: Fishing [Teldrassil]
					97956,	-- Camping 101: Fishing [Tirisfal Glades]
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = FISHING,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1229745 },
				groups = { recipe(1229745), },
			}),
			q(97968, {	-- Camping 101: Herbalism
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96055,	-- Camping 101: Herbalism [Dun Morogh]
					97905,	-- Camping 101: Herbalism [Durotar]
					97921,	-- Camping 101: Herbalism [Elwynn Forest]
					97933,	-- Camping 101: Herbalism [Mulgore]
					97944,	-- Camping 101: Herbalism [Teldrassil]
					97957,	-- Camping 101: Herbalism [Tirisfal Glades]
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = HERBALISM,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1229705 },
				groups = { recipe(1229705), },
			}),
			q(97969, {	-- Camping 101: Leatherworking
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96031,	-- Camping 101: Leatherworking [Dun Morogh]
					97906,	-- Camping 101: Leatherworking [Durotar]
					97922,	-- Camping 101: Leatherworking [Elwynn Forest]
					97934,	-- Camping 101: Leatherworking [Mulgore]
					97946,	-- Camping 101: Leatherworking [Teldrassil]
					97958,	-- Camping 101: Leatherworking [Tirisfal Glades]
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = LEATHERWORKING,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1229432 },
				groups = { recipe(1229432), },
			}),
			q(97970, {	-- Camping 101: Mining
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96046,	-- Camping 101: Mining [Dun Morogh]
					97907,	-- Camping 101: Mining [Durotar]
					97923,	-- Camping 101: Mining [Elwynn Forest]
					97935,	-- Camping 101: Mining [Mulgore]
					97948,	-- Camping 101: Mining [Teldrassil]
					97959,	-- Camping 101: Mining [Tirisfal Glades]
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = MINING,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1230161 },
				groups = { recipe(1230161), },
			}),
			q(97971, {	-- Camping 101: Skinning
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96056,	-- Camping 101: Skinning [Dun Morogh]
					97908,	-- Camping 101: Skinning [Durotar]
					97924,	-- Camping 101: Skinning [Elwynn Forest]
					97936,	-- Camping 101: Skinning [Mulgore]
					97949,	-- Camping 101: Skinning [Teldrassil]
					97960,	-- Camping 101: Skinning [Tirisfal Glades]
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = SKINNING,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1229517 },
				groups = { recipe(1229517), },
			}),
			q(97972, {	-- Camping 101: Tailoring
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96057,	-- Camping 101: Tailoring [Dun Morogh]
					96102,	-- Camping 101: Tailoring [Durotar]
					97925,	-- Camping 101: Tailoring [Elwynn Forest]
					97937,	-- Camping 101: Tailoring [Mulgore]
					97950,	-- Camping 101: Tailoring [Teldrassil]
					97961,	-- Camping 101: Tailoring [Tirisfal Glades]
					97973,	-- Camping 101: Tailoring
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = TAILORING,
				races = HORDE_ONLY,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1229504 },
				groups = {
					recipe(1229504),	-- Faction Banner (Horde)
				},
			}),
			q(97973, {	-- Camping 101: Tailoring
				sourceQuest = 96101,	-- The Great Outdoors [Zephras Isle]
				altQuests = {
					96057,	-- Camping 101: Tailoring [Dun Morogh]
					96102,	-- Camping 101: Tailoring [Durotar]
					97925,	-- Camping 101: Tailoring [Elwynn Forest]
					97937,	-- Camping 101: Tailoring [Mulgore]
					97950,	-- Camping 101: Tailoring [Teldrassil]
					97961,	-- Camping 101: Tailoring [Tirisfal Glades]
					97972,	-- Camping 101: Tailoring
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				requireSkill = TAILORING,
				races = ALLIANCE_ONLY,
				lvl = 4,
				lockCriteria = { 1, "spellID", 1263425 },
				groups = {
					recipe(1263425),	-- Faction Banner (Alliance)
				},
			}),
			q(92840, {	-- Catching Wind
				sourceQuest = 99260,	-- Fillion's Mission
				qg = 252475,	-- Elaadrin Evengale
				coord = { 66.6, 79.8, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 5,
				qi = 254584,	-- Index Esoteria (PQI!)
				sym = {{ "select", "itemID", 3382 }},	-- Minor Troll's Blood Elixir
				groups = {
					objective(1, {	-- 0/6 Gather Data on Elemental Currents
						provider = { "o", 697118 },	-- Windstone Formation
						coord = { 47.9, 68.9, MAP.ZEPHRAS_ISLE },
					}),
					i(263404),	-- Bow of Hours
				},
			}),
			q(92460, {	-- Coming of Age
				qg = 251362,	-- Ailee Farheart
				coord = { 42.8, 23.4, MAP.ZEPHRAS_ISLE },
				groups = {
					i(264908),	-- Ancient Heirloom
				},
			}),
			q(92646, {	-- Confront Lorthuna
				sourceQuest = 93958,	-- The Inner Sanctum
				qg = 252383,	-- Valennia Stormfist
				coord = { 65.2, 50.4, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 7,
				groups = {
					i(263405),	-- Belt of Blades
					i(263406),	-- Empyrean Shoes
					i(263407),	-- Empyrean Greatsword
					i(273875),	-- Empyrean Treads
				},
			}),
			q(93835, {	-- Confront Lorthuna
				sourceQuest = 93958,	-- The Inner Sanctum
				qgs = {
					252383,	-- Valennia Stormfist
					253590,	-- Valennia Stormfist
				},
				coord = { 65.2, 50.4, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 7,
				groups = {
					i(263405),	-- Belt of Blades
					i(263406),	-- Empyrean Shoes
					i(263407),	-- Empyrean Greatsword
					i(273875),	-- Empyrean Treads
				},
			}),
			q(93317, {	-- Crab Season
				qg = 257006,	-- Nyalah Brightfire
				coord = { 60.6, 72.6, MAP.ZEPHRAS_ISLE },
				lvl = 4,
				groups = {
					objective(1, {	-- 0/6 Windsong Crawler Meat
						provider = { "i", 257941 },	-- Windsong Crawler Meat (QI!)
						cr = 254588,	-- Windsong Crawler
						coord = { 64.1, 61.5, MAP.ZEPHRAS_ISLE },
					}),
					i(263513),	-- Recipe: Pincer Bites
					i(263512),	-- Pincer Bites
				},
			}),
			q(92703, {	-- Deliver the News
				sourceQuest = 92693,	-- Standing Our Ground
				qg = 252800,	-- Aamelia Windfield
				coord = { 46.6, 81.8, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				groups = {
					i(263312),	-- Planting Shovel
					i(263314),	-- Roofing Hammer
					i(263313),	-- Trusty Wrench
				},
			}),
			q(93948, {	-- Deliver the Signet
				sourceQuests = { 92550, 93927 },

				qg = 251523,	-- Constable Aonda <Peacekeeper>
				coord = { 45.6, 45.4, MAP.ZEPHRAS_ISLE },
				lvl = 6,
				qi = 263491,	-- Shadowsong Family Signet (QI!)
				groups = {
					objective(1, {	-- Deliver the Shadowsong Family Signet to Talaanis Shadowsong in Valanaar.
						provider = { "n", 252476 },	-- Talaanis Shadowsong <High Elder of Zephras Isle>
						coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(92640, {	-- Desperate Times
				sourceQuest = 94568,	-- The Cult's True Plans
				qg = 252476,	-- Talaanis Shadowsong
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				lvl = 6,
				groups = {
					i(257344),	-- Skywatcher's Vestments
					i(257342),	-- Elite Peacekeeper's Leggings
					i(273876),	-- Broken Cultist Gloves
				},
			}),
			q(92642, {	-- Disrupting Logistics
				sourceQuest = 93320,	-- Tower Defense
				qg = 252378,	-- Yorana Windyreed
				coord = { 69.6, 67.0, MAP.ZEPHRAS_ISLE },
				lvl = 6,
				groups = {
					objective(1, {	-- 0/4 Al'Aketh Healer slain
						provider = { "n", 254596 },	-- Al'Aketh Healer
						coord = { 65.5, 67.0, MAP.ZEPHRAS_ISLE },
					}),
					objective(2, {	-- 0/8 Al'Aketh Brawler slain
						provider = { "n", 270201 },	-- Al'Aketh Brawler
						coord = { 65.5, 66.6, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(92464, {	-- Elemental Unrest
				sourceQuest = 92461,	-- Harmony in Balance
				qg = 251361,	-- Rorian the Dayseeker
				coord = { 42.1, 23.5, MAP.ZEPHRAS_ISLE },
				lvl = 2,
				isBreadcrumb = true,
			}),
			q(97029, {	-- Eluvi'ana
				qg = 259012,	-- Ealaane Nimbuswalker <Ban'aethal Refugee>
				coord = { 65.8, 74.4, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ancient Skyborne Blade
						provider = { "i", 264501 },	-- Ancient Skyborne Blade
					}),
					i(276188),	-- Eluvi'ana
				},
			}),
			q(92484, {	-- Embracing the Elements
				sourceQuest = 92461,	-- Harmony in Balance
				qg = 251361,	-- Rorian the Dayseeker
				qi = 282418,	-- Humming Recall Crystal (PQI!)
				coord = { 42.1, 23.5, MAP.ZEPHRAS_ISLE },
				classes = { SHAMAN },
				races = HORDE_ONLY,
				lvl = 2,
			}),
			q(93963, {	-- Exploring the Alliance
				sourceQuest = 94947,	-- Welcome to Azeroth
				qg = 1748,	-- Highlord Bolvar Fordragon
				coord = { 80.1, 38.4, MAP.STORMWIND_CITY },
				maps = { MAP.IRONFORGE, MAP.DARNASSUS },
				races = SKYBORNE_ALLIANCE,
				lvl = 7,
				groups = {
					objective(1, {	-- Receive Instructions from Randal Emerson
						provider = { "i", 285356 },	-- Advison Emerson's Instructions (QI!)
						cr = 275491,	-- Randal Emerson
						coords = {
							{ 79.0, 44.8, MAP.STORMWIND_CITY },
							{ 79.2, 44.2, MAP.STORMWIND_CITY },
						},
					}),
					objective(2, {	-- Speak with High Tinker Mekkatorque
						provider = { "n", 7937 },
						coord = { 69.2, 49.2, MAP.IRONFORGE },
					}),
					objective(3, {	-- Speak with King Magni Bronzebeard
						provider = { "n", 2784 },
						coord = { 39.4, 55.8, MAP.IRONFORGE },
					}),
					objective(4, {	-- Speak with Tyrande Whisperwind
						provider = { "n", 7999 },
						coord = { 43.0, 77.8, MAP.DARNASSUS },
					}),
					i(286427),	-- Cloak of the Honored Guest
				},
			}),
			q(93739, {	-- Exploring the Horde
				sourceQuest = 95350,	-- Welcome to Azeroth
				qg = 4949,	-- Thrall <Warchief>
				coord = { 32.0, 37.8, MAP.ORGRIMMAR },
				races = { SKYBORNE_HORDE },
				lvl = 7,
				qi = 285357,	-- Advisor Nazgrel's Instructions (QI!)
				groups = {
					i(286426),	-- Honorbound Cloak
				},
			}),
			q(92529, {	-- Falaath Village
				sourceQuest = 93036,	-- Infiltrating the Cult
				qg = 251904,	-- Sania Silverstream
				coord = { 44.8, 45.4, MAP.ZEPHRAS_ISLE },
				lvl = 5,
			}),
			q(92474, {	-- Falling With Style
				qg = 263113,	-- Myriaal Mistwake
				coord = { 43.6, 24.0, MAP.ZEPHRAS_ISLE },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				lvl = 2,
			}),
			q(94486, {	-- Feathers for Binding
				sourceQuest = 94484,	-- Unnerving Silence
				qg = 257944,	-- Elegael Thornpaw
				coord = { 61.6, 39.2, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				qi = 265140,	-- Pristine Shriekling Feather (QI!)
			}),
			q(99260, {	-- Fillion's Mission
				sourceQuest = 92850,	-- The Missing Scholar
				qg = 253285,	-- Fillion Flamebreeze
				coord = { 66.2, 79.9, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 5,
			}),
			q(92683, {	-- Flutterfly Dust
				sourceQuest = 92679,	-- Blood Tithe
				qg = 252800,	-- Aamelia Windfield
				coord = { 46.6, 81.8, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				qi = 253666,	-- Flutterfly Swatter (PQI!)
				sym = {{ "select", "itemID", 2455 }},	-- Minor Mana Potion
				groups = {
					objective(1, {	-- 0/5 Flutterfly Dust
						providers = {
							{ "i", 253595 },	-- Flutterfly Dust
							{ "o", 578959 },	-- Flutterfly Dust
						},
						cr = 251622,	-- Flutterfly
						coord = { 51.9, 83.4, MAP.ZEPHRAS_ISLE },
					}),
					i(263329),	-- Flutterfly Swatter
				},
			}),
			q(92470, {	-- Foul Matriarch
				sourceQuest = 92471,	-- Aetheen of the Gales
				qg = 251366,	-- Aetheen of the Gales
				coord = { 42.8, 23.7, MAP.ZEPHRAS_ISLE },
				lvl = 2,
				groups = {
					objective(1, {	-- 0/8 Ursera Scavenger slain
						provider = { "n", 250937 },	-- Ursera Scavenger
						coord = { 37.6, 26.0, MAP.ZEPHRAS_ISLE },
					}),
					objective(2, {	-- 0/1 Head of Urs'anah
						provider = { "i", 252665 },	-- Head of Urs'anah
						coord = { 35.7, 25.3, MAP.ZEPHRAS_ISLE },
						cr = 251115,	-- Urs'anah <The Den Mother>
					}),
					i(258882),	-- Worn Greatsword
					i(257282),	-- Novice's Quarterstaff
					i(257283),	-- Scout Ranger's Dagger
					i(257276),	-- Peacekeeper's Pickhammer
					i(273879),	-- Refined Shortbow
				},
			}),
			q(93172, {	-- Free the Hollows
				sourceQuest = 93159,	-- The Strange Hermit
				qg = 251684,	-- Strange Hermit
				coord = { 54.0, 39.0, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				groups = {
					i(263309),	-- Freedom Walkers
					i(263310),	-- Sorrowsong Gloves
					i(263311),	-- Scuffed Cuffs
				},
			}),
			q(92461, {	-- Harmony in Balance
				sourceQuest = 92460,	-- Coming of Age
				qg = 251361,	-- Rorian the Dayseeker
				coord = { 42.1, 23.5, MAP.ZEPHRAS_ISLE },
				groups = {
					objective(1, {	-- 0/8 Juvenile Vuldren
						provider = { "n", 250873 },	-- Juvenile Vuldren
					}),
					i(257281),	-- Fur-Lined Shoes
					i(257280),	-- Vuldren Hide Bracers
				},
			}),
			q(93552, {	-- Harvesting Windstones
				sourceQuest = 92461,	-- Harmony in Balance
				qg = 251363,	-- Dalia the Collector
				coord = { 43.4, 24.0, MAP.ZEPHRAS_ISLE },
				lvl = 2,
				sym = {{ "select", "itemID", 255663 }},	-- Windstone
				groups = {
					objective(1, {	-- 0/15 Windstone Cluster
						providers = {
							{ "i", 258772 },	-- Windstone Cluster (QI!)
							{ "o", 613286 },	-- Raw Windstone
						},
						coords = {
							{ 48.6, 78.2, MAP.ZEPHRAS_ISLE },
						},
					}),
					i(247840),	-- Mining for Dummies
					i(247841),	-- Wild Harvest
					i(247846),	-- Pelt Collecting for Beginners
				},
			}),
			q(92550, {	-- Havoc in the Highlands
				sourceQuest = 92528,	-- Among the Faithful
				qg = 251523,	-- Constable Aonda
				coord = { 45.6, 45.4, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				qi = 252661,	-- Commander Cyclas's Head (QI!)
				groups = {
					i(263424),	-- Wolfhide Belt
					i(263425),	-- Elegant Cuffs
					i(263426),	-- Ex-Commander's Gauntlets
				},
			}),
			q(92516, {	-- Hippogryph Harassment
				sourceQuests = {
					92514,	-- Welcome to Shen'dar Village (H)
					93461,	-- Welcome to Shen'dar Village (A)
				},
				sourceQuestNumRequired = 1,
				qg = 251906,	-- Teeri Wellwind
				coord = { 44.4, 45.0, MAP.ZEPHRAS_ISLE },
				lvl = 4,
				groups = {
					objective(1, {	-- 0/8 Hippogryph Youth slain
						provider = { "n", 251291 },	-- Hippogryph Youth
					}),
					objective(2, {	-- 0/6 Hippogryph Protector slain
						provider = { "n", 251284 },	-- Hippogryph Protector
					}),
					objective(3, {	-- 0/1 Hippogryph Matriarch slain
						provider = { "n", 251261 },	-- Hippogryph Matriarch
					}),
				},
			}),
			q(94901, {	-- Hopping Helpers
				-- TODO: Wowhead doesn't list the quest giver or objectives yet (collect Gustjumper frogs).
				timeline = { TIMELINE.CREATED_1_60_1 },
				lvl = 8,
			}),
			q(92860, {	-- In Service of Zephras
				sourceQuest = 92834,	-- Avenged Tenfold
				qg = 252475,	-- Elaadrin Evengale
				coord = { 66.6, 79.8, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 6,
			}),
			q(92871, {	-- In Service of Zephras
				sourceQuest = 93746,	-- A Firm Response
				qg = 251968,	-- Ayessa Dawnsinger
				coord = { 59.0, 79.6, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 6,
			}),
			q(92462, {	-- Infestation Investigation
				sourceQuest = 92460,	-- Coming of Age
				qg = 251368,	-- Elatrell Featherlight
				coord = { 43.4, 24.8, MAP.ZEPHRAS_ISLE },
				groups = {
					objective(1, {	-- 0/8 Pesky Cirrusfly
						provider = { "n", 251169 },	-- Pesky Cirrusfly
					}),
				},
			}),
			q(93036, {	-- Infiltrating the Cult
				sourceQuest = 92517,	-- The Criminal Element
				qg = 251523,	-- Constable Aonda
				coord = { 45.6, 45.4, MAP.ZEPHRAS_ISLE },
				lvl = 5,
			}),
			q(97205, {	-- Learning to Ride
				qg = 265756,	-- Genn Fairweather
				coord = { 53.8, 81.2, MAP.ZEPHRAS_ISLE },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				lvl = 40,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(92682, {	-- Make Yourself Useful
				sourceQuest = 92679,	-- Blood Tithe
				qg = 252800,	-- Aamelia Windfield
				coord = { 46.6, 81.8, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				sym = {{ "select", "itemID", 252032 }},	-- Red Delicious Stormapple
				groups = {
					objective(1, {	-- 10/10 Ripe Stormapple
						providers = {
							{ "i", 253591 },	-- Ripe Stormapple
							{ "o", 578937 },	-- Ripe Stormapple
						},
						coord = { 47.6, 82.7, MAP.ZEPHRAS_ISLE },
					}),
					objective(2, {	-- 5/5 Hungry Bandit slain
						provider = { "n", 252802 },	-- Hungry Bandit
						coord = { 48.3, 82.6, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(92947, {	-- Making Our Move
				sourceQuest = 93065,	-- Prepare for Battle
				qgs = {
					252383,	-- Valennia Stormfist
					253844,	-- Valennia Stormfist
				},
				coord = { 61.2, 71.0, MAP.ZEPHRAS_ISLE },
				lvl = 7,
			}),
			q(94411, {	-- Meddlesome Mages
				sourceQuest = 92595,	-- The Windshapers
				qg = 251902,	-- Illaya Amberwind
				coord = { 43.6, 44.8, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 4,
			}),
			q(93165, {	-- Mercy Falls on Deaf Ears
				sourceQuest = 94484,	-- Unnerving Silence
				qg = 254151,	-- Vayn Moongaze
				coord = { 63.8, 36.0, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				qi = 258771,	-- Al'Alketh Cultist's Ear (QI!)
				groups = {
					i(263306),	-- Nightclaw Gloves
					i(263307),	-- Shadowgale Pants
					i(263308),	-- Cult Hunter's Boots
				},
			}),
			q(93459, {	-- More Al'Aketh Ears
				sourceQuest = 93165,	-- Mercy Falls on Deaf Ears
				qg = 254151,	-- Vayn Moongaze
				coord = { 63.8, 36.0, MAP.ZEPHRAS_ISLE },
				repeatable = true,
				lvl = 8,
				qi = 258771,	-- Al'Alketh Cultist's Ear (QI!)
			}),
			q(92684, {	-- Ornery Ornery Galestriders
				sourceQuest = 92679,	-- Blood Tithe
				qg = 252800,	-- Aamelia Windfield
				coord = { 46.6, 81.8, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				sym = {{ "select", "itemID", 252032 }},	-- Red Delicious Stormapple
				groups = {
					objective(1, {	-- 0/7 Lowlands Galestrider Tenderloin
						provider = { "i", 253597 },	-- Lowlands Galestrider Tenderloin
						cr = 251707,	-- Ornery Galestrider
						coord = { 53.3, 72.2, MAP.ZEPHRAS_ISLE },
					}),
					i(257340),	-- Farmer's Field Boots
					i(257331),	-- Brass-Banded Bracers
					i(257334),	-- Well-Worn Pants
				},
			}),
			q(93319, {	-- Pilfered Windstones
				sourceQuests = {
					92514,	-- Welcome to Shen'dar Village (H)
					93461,	-- Welcome to Shen'dar Village (A)
				},
				sourceQuestNumRequired = 1,
				qg = 251906,	-- Teeri Wellwind
				coord = { 44.4, 45.0, MAP.ZEPHRAS_ISLE },
				lvl = 4,
				qi = 257945,	-- Pilfered Windstone (QI!)
			}),
			q(93065, {	-- Prepare for Battle
				sourceQuest = 92640,	-- Desperate Times
				qg = 252383,	-- Valennia Stormfist
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				lvl = 7,
			}),
			q(92597, {	-- Reading the Leylines
				sourceQuest = 92461,	-- Harmony in Balance
				qg = 251371,	-- Falorne Fallwind <High Order>
				coord = { 43.3, 24.9, MAP.ZEPHRAS_ISLE },
				races = { SKYBORNE_ALLIANCE },
				lvl = 2,
			}),
			q(92553, {	-- Restocking the Larders
				sourceQuests = {
					92514,	-- Welcome to Shen'dar Village (H)
					93461,	-- Welcome to Shen'dar Village (A)
				},
				sourceQuestNumRequired = 1,
				qg = 251905,	-- Zerril Softbreeze
				coord = { 43.8, 43.8, MAP.ZEPHRAS_ISLE },
				lvl = 4,
				groups = {
					i(263511),	-- Recipe: Skywall Souffle
					i(263509),	-- Skywall Souffle
				},
			}),
			q(92469, {	-- Return to Rorian
				sourceQuest = 92465,	-- Agitators
				qg = 249363,	-- Yala Windwatcher
				coord = { 47.2, 21.8, MAP.ZEPHRAS_ISLE },
				lvl = 3,
				groups = {
					i(257277),	-- Windblown Short Cloak
					i(257272),	-- Skychain Belt
				},
			}),
			q(92880, {	-- Return to Valanaar
				sourceQuests = {
					92642,	-- Disrupting Logistics
					92645,	-- Breaking the Breaker
				},
				qg = 252378,	-- Yorana Windyreed
				coord = { 69.6, 67.0, MAP.ZEPHRAS_ISLE },
				lvl = 6,
				groups = {
					i(257345),	-- Honed Greathammer
					i(257346),	-- Quickblade's Dagger
					i(257343),	-- Balanced Quarterstaff
				},
			}),
			q(94490, {	-- Ripped Missive
				sourceQuests = {
					94485,	-- Tears of the Lady
					94486,	-- Feathers for Binding
					94487,	-- Unwanted and Unworthy
				},
				qs = 265476,	-- Ripped Missive (QS!)
				cr = 253622,	-- Commander Haalien
				coord = { 65.4, 36.2, MAP.ZEPHRAS_ISLE },
				lvl = 9,
			}),
			q(93791, {	-- Speak with Belann
				races = ALLIANCE_ONLY,
				qg = 252373,	-- Anathamaas Aetherwind
				coord = { 65.8, 80.4, MAP.ZEPHRAS_ISLE },
				classes = { MAGE },
				lvl = 10,
			}),
			q(92693, {	-- Standing Our Ground
				sourceQuest = 92685,	-- The Hills Have Eyes
				qg = 252800,	-- Aamelia Windfield
				coord = { 46.6, 81.8, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				sym = {{ "select", "itemID", 252032 }},	-- Red Delicious Stormapple
				groups = {
					objective(1, {	-- 0/1 Speak with Aamelia Windfield
						provider = { "n", 252800 },	-- Aamelia Windfield
						coord = { 47.3, 79.6, MAP.ZEPHRAS_ISLE },
					}),
					objective(2, {	-- 0/1 Follow Aamelia and make your final stand
						provider = { "n", 252800 },	-- Aamelia Windfield
						coord = { 47.3, 79.6, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(92551, {	-- Stolen Supplies
				sourceQuest = 92528,	-- Among the Faithful
				qg = 252172,	-- Danarii Bellowveil
				coord = { 45.2, 45.2, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				groups = {
					o(576179, {	-- Supply Cache
						i(252760),	-- Stolen Shen'dar Supplies (QI!)
					}),
				},
			}),
			q(94638, {	-- Strength and Mercy
				qg = 255853,	-- Urs'endris
				coord = { 69.8, 61.6, MAP.ZEPHRAS_ISLE },
				sourceQuest = 92840,	-- Catching Wind
				classes = { DRUID },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Ur'endra slain
						provider = { "n", 258443 },	-- Ur'endra
						coord = { 53.9, 65.3, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(99203, {	-- Swift as the Wind
				qg = 265756,	-- Genn Fairweather
				coord = { 53.8, 81.2, MAP.ZEPHRAS_ISLE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { SKYBORNE_HORDE },
				lvl = 60,
				groups = {
					objective(1),	-- 0/1 Learn: Journeyman Riding
				},
			}),
			q(94007, {	-- Taming the Beast
				qg = 254084,	-- Elayaa Easewind
				coord = { 45.2, 44.2, MAP.ZEPHRAS_ISLE },
				classes = { HUNTER },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				lvl = 10,
			}),
			q(94013, {	-- Taming the Beast
				sourceQuest = 94979,	-- Taming the Beast
				qg = 252389,	-- Quel'ana Quickgale <Hunter Trainer>
				qi = 264163,	-- Taming Rod (PQI!)
				coord = { 59.6, 72.6, MAP.ZEPHRAS_ISLE },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				classes = { HUNTER },
				lvl = 10,
			}),
			q(94978, {	-- Taming the Beast
				qg = 252389,	-- Quel'ana Quickgale
				qi = 267272,	-- Taming Rod (PQI!)
				coord = { 59.6, 72.6, MAP.ZEPHRAS_ISLE },
				classes = { HUNTER },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				lvl = 10,
			}),
			q(94979, {	-- Taming the Beast
				sourceQuest = 94978,	-- Taming the Beast
				qg = 252389,	-- Quel'ana Quickgale <Hunter Trainer>
				qi = 267298,	-- Taming Rod (PQI!)
				coord = { 59.6, 72.6, MAP.ZEPHRAS_ISLE },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				classes = { HUNTER },
				lvl = 10,
			}),
			q(94485, {	-- Tears of the Lady
				sourceQuest = 94484,	-- Unnerving Silence
				qg = 257944,	-- Elegael Thornpaw
				coord = { 61.6, 39.2, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				groups = {
					o(619450, {	-- Lady's Tear Moss
						i(265105),	-- Lady's Tear Moss (QI!)
					}),
				},
			}),
			q(96638, {	-- The Adventurer [Zephras Isle]
				sourceQuest = 92470,	-- Foul Matriarch
				altQuests = {
					96627,	-- The Adventurer [Elwynn Forest]
					96628,	-- The Adventurer [Dun Morogh]
					96630,	-- The Adventurer [Teldrassil]
					96652,	-- The Adventurer [Durotar]
					96656,	-- The Adventurer [Tirisfal Glades]
					96659,	-- The Adventurer [Mulgore]
				},
				qg = 251366,	-- Aetheen of the Gales <Elder of Zephras Isle>
				coord = { 42.6, 23.6, MAP.ZEPHRAS_ISLE },
				lvl = 4,
				isBreadcrumb = true,
			}),
			q(94414, {	-- The Anchors of Zephras
				qg = 257554,	-- Halaan Hawk-Eye
				coord = { 43.8, 24.0, MAP.ZEPHRAS_ISLE },
				lvl = 2,
			}),
			q(93161, {	-- The Ancient Hilt
				description = USE_A_NIGHT_WATCHMANS_TORCH_IN_THE_RUINS_DESCRIPTION,
				provider = { "o", 676059 },	-- Ancient Hilt
				qi = 272313,	-- Ancient Hilt (PQI!)
				coord = { 58.1, 24.1, MAP.ZEPHRAS_ISLE },
			}),
			q(93735, {	-- The Broken Construct
				sourceQuest = 92700,	-- The Grand Skyseer
				races = HORDE_ONLY,
				qg = 251968,	-- Ayessa Dawnsinger
				coord = { 59.0, 79.6, MAP.ZEPHRAS_ISLE },
				lvl = 4,
			}),
			q(93737, {	-- The Broken Construct
				sourceQuest = 93735,	-- The Broken Construct
				qg = 256083,	-- Riaani Nightwind
				coord = { 59.0, 73.0, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 4,
			}),
			q(93738, {	-- The Broken Construct
				sourceQuest = 93737,	-- The Broken Construct
				qg = 256083,	-- Riaani Nightwind
				coord = { 59.0, 73.0, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 4,
			}),
			q(92463, {	-- The Cirrusfly Queen
				sourceQuest = 92462,	-- Infestation Investigation
				qg = 251368,	-- Elatrell Featherlight
				coord = { 43.4, 24.8, MAP.ZEPHRAS_ISLE },
				lvl = 2,
				groups = {
					objective(1, {	-- 0/1 Cirrusfly Queen slain
						provider = { "n", 251404 },	-- Cirrusfly Queen
						coord = { 47.6, 28.9, MAP.ZEPHRAS_ISLE },
					}),
					i(263408),	-- Exterminator's Vest
					i(263409),	-- Gardening Pants
					i(263410),	-- Watcher's Mail Chest
				},
			}),
			q(92517, {	-- The Criminal Element
				sourceQuests = {
					93461,	-- Welcome to Shen'dar Village (A)
					92514,	-- Welcome to Shen'dar Village (H)
				},
				qg = 251523,	-- Constable Aonda
				coord = { 45.6, 45.4, MAP.ZEPHRAS_ISLE },
				lvl = 4,
				groups = {
					objective(1, {	-- 0/10 Highlands Bandit slain
						provider = { "n", 251918 },	-- Highlands Bandit
						coord = { 49.4, 36.0, MAP.ZEPHRAS_ISLE },
					}),
					objective(2, {	-- 0/1 "Badwind" Bennic slain
						provider = { "n", 255534 },	-- "Badwind" Bennic <Bandit Leader>
						coord = { 50.7, 34.0, MAP.ZEPHRAS_ISLE },
					}),
					i(263421),	-- Bandit's Jerkin
					i(263422),	-- Patchwork Leggings
					i(263423),	-- Highlands Mail Legguards
				},
			}),
			q(94568, {	-- The Cult's True Plans
				sourceQuest = 92644,	-- Unfortunate News
				qg = 252476,	-- Talaanis Shadowsong
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				lvl = 6,
			}),
			q(95349, {	-- The Earthen Ring
				sourceQuest = 93090,	-- What Comes Next
				qg = 251968,	-- Ayessa Dawnsinger
				coord = { 59.0, 79.6, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 7,
			}),
			q(94897, {	-- The Fate of a Loved One
				qg = 259012,	-- Ealaane Nimbuswalker
				coord = { 65.8, 74.4, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				groups = {
					objective(1, {	-- 0/1 Heirloom
						provider = { "i", 266434 },	-- Resaan's Heirloom
						cr = 259013,	-- Resaan Nimbuswalker
						coord = { 57.0, 29.5, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(94491, {	-- The Fate of the Den
				sourceQuest = 94490,	-- Ripped Missive
				qg = 257944,	-- Elegael Thornpaw
				coord = { 61.6, 39.2, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				qi = 265782,	-- Mysterious Orders (PQI!)
			}),
			q(93836, {	-- The Fate of Zephras
				sourceQuest = 92646,	-- Confront Lorthuna
				qg = 251968,	-- Ayessa Dawnsinger
				coord = { 59.0, 79.6, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 7,
			}),
			q(94369, {	-- The Fate of Zephras
				sourceQuest = 93835,	-- Confront Lorthuna
				qg = 252475,	-- Elaadrin Evengale
				coord = { 66.6, 79.8, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 7,
				groups = {
					objective(1, {	-- Speak with Talaanis Shadowsong
						provider = { "n", 252476 },	-- Talaanis Shadowsong <High Elder of Zephras Isle>
						coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(93160, {	-- The Forest's Bounty
				sourceQuest = 93159,	-- The Strange Hermit
				qg = 251684,	-- Strange Hermit
				coord = { 54.0, 39.0, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				groups = {
					o(613238, {	-- Zephyrseed Cone
						i(257128),	-- Zephyrseed (QI!)
					}),
				},
			}),
			q(92598, {	-- The Gift of Skysight
				qg = 251487,	-- Ventaari Brightwish
				coord = { 42.6, 24.4, MAP.ZEPHRAS_ISLE },
				races = { SKYBORNE_HORDE },
				lvl = 2,
			}),
			q(92700, {	-- The Grand Skyseer
				sourceQuest = 92579,	-- To Valanaar
				races = HORDE_ONLY,
				qg = 252383,	-- Valennia Stormfist
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				lvl = 4,
			}),
			q(96101, {	-- The Great Outdoors [Zephras Isle]
				sourceQuest = 96638,	-- The Adventurer [Zephras Isle]
				altQuests = {
					95998,	-- The Great Outdoors [Elwynn Forest]
					96604,	-- The Great Outdoors [Durotar]
					96605,	-- The Great Outdoors [Mulgore]
					96606,	-- The Great Outdoors [Teldrassil]
					96607,	-- The Great Outdoors [Tirisfal Glades]
					96608,	-- The Great Outdoors [Dun Morogh]
				},
				qg = 263664,	-- Raan Wildwind <Adventurer>
				coord = { 41.6, 44.8, MAP.ZEPHRAS_ISLE },
				lvl = 4,
			}),
			q(94006, {	-- The Great Ursera Spirit
				qg = 252359,	-- Lotheluum Starbreeze
				coord = { 64.0, 75.0, MAP.ZEPHRAS_ISLE },
				classes = { DRUID },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				lvl = 10,
			}),
			q(92881, {	-- The High Elder's Request
				sourceQuest = 92880,	-- Return to Valanaar
				qg = 252383,	-- Valennia Stormfist
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				lvl = 6,
			}),
			q(92596, {	-- The High Order
				sourceQuest = 92472,	-- The Next Step
				qg = 251903,	-- Rathiril Sunlance
				coord = { 45.0, 46.4, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 4,
			}),
			q(92685, {	-- The Hills Have Eyes
				sourceQuests = {
					92682,	-- Make Yourself Useful
					92683,	-- Flutterfly Dust
					92684,	-- Ornery Ornery Galestriders
				},
				qg = 252800,	-- Aamelia Windfield
				coord = { 46.6, 81.8, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				sym = {{ "select", "itemID", 252032 }},	-- Red Delicious Stormapple
				groups = {
					objective(1, {	-- 7/7 Blood-Stained Bandit Mask
						provider = { "i", 253596 },	-- Blood-Stained Bandit Mask (QI!)
						cr = 252820,	-- Bandit Highwayman
						coord = { 47.6, 76.1, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(93958, {	-- The Inner Sanctum
				sourceQuest = 92947,	-- Making Our Move
				qg = 253576,	-- Hyusaa Quickbreeze
				coord = { 63.8, 50.4, MAP.ZEPHRAS_ISLE },
				lvl = 7,
			}),
			q(94946, {	-- The Magical City of Dalaran
				sourceQuest = 93089,	-- What Comes Next
				qg = 252475,	-- Elaadrin Evengale
				coord = { 66.6, 79.9, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 7,
			}),
			q(93174, {	-- The Malfunctioning Construct
				-- TODO: Wowhead doesn't list the quest giver yet. Speak with Riaani Nightwind in Valanaar, then the Strange Hermit in Shadowgale Forest.
				timeline = { TIMELINE.CREATED_1_60_1 },
				lvl = 8,
			}),
			q(92727, {	-- The Missing Scholar
				sourceQuest = 92699,	-- The Supreme Magister
				races = ALLIANCE_ONLY,
				qg = 253204,	-- Dondallion Whisperwind
				coord = { 66.2, 79.8, MAP.ZEPHRAS_ISLE },
				lvl = 4,
			}),
			q(92849, {	-- The Missing Scholar
				sourceQuest = 92727,	-- The Missing Scholar
				provider = { "o", 581822 },	-- Bloodstained Satchel
				coord = { 53.3, 72.1, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 4,
				groups = {
					objective(1, {	-- 1/1 Find Fillion Flamebreeze
						provider = { "n", 253284 },	-- Fillion Flamebreeze
						coord = { 52.0, 69.4, MAP.ZEPHRAS_ISLE },
					}),
					objective(2, {	-- 1/1 Carry Fillion Flamebreeze to safety while avoiding enemies
						provider = { "n", 253284 },	-- Fillion Flamebreeze
						coord = { 52.0, 69.4, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(92850, {	-- The Missing Scholar
				sourceQuest = 92849,	-- The Missing Scholar
				qg = 253284,	-- Fillion Flamebreeze
				coord = { 52.0, 69.4, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 4,
				groups = {
					objective(1, {	-- 1/1 Shriekling Matriarch's Head
						provider = { "i", 257107 },	-- Shriekling Matriarch's Head
						cr = 253283,	-- Shriekling Matriarch
						coord = { 52.3, 65.6, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(92472, {	-- The Next Step
				sourceQuest = 92470,	-- Foul Matriarch
				qg = 251366,	-- Aetheen of the Gales
				coord = { 42.6, 23.6, MAP.ZEPHRAS_ISLE },
				lvl = 3,
			}),
			q(92515, {	-- The Problem With Prideclaws
				sourceQuests = {
					92514,	-- Welcome to Shen'dar Village (H)
					93461,	-- Welcome to Shen'dar Village (A)
				},
				sourceQuestNumRequired = 1,
				qg = 251993,	-- Indari Sunseam
				coord = { 44.6, 44.4, MAP.ZEPHRAS_ISLE },
				lvl = 4,
				qi = 252670,	-- Prideclaw Pelt (QI!)
				groups = {
					i(256935),	-- Simple Leather Satchel
				},
			}),
			q(94003, {	-- The Skybreaker Bulwark
				qg = 252377,	-- Seena Skybreaker
				coord = { 59.8, 72.8, MAP.ZEPHRAS_ISLE },
				classes = { WARRIOR },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				lvl = 10,
				qi = 263993,	-- Skybreaker Bulwark (QI!)
				groups = {
					i(275290),	-- Stormforged Protector
				},
			}),
			q(93159, {	-- The Strange Hermit
				qg = 251684,	-- Strange Hermit
				coord = { 54.0, 39.0, MAP.ZEPHRAS_ISLE },
				lvl = 8,
			}),
			q(92699, {	-- The Supreme Magister
				sourceQuest = 92701,	-- To Valanaar
				races = ALLIANCE_ONLY,
				qg = 252383,	-- Valennia Stormfist
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				lvl = 4,
			}),
			q(94488, {	-- The Ties That Bind
				sourceQuests = {
					94485,	-- Tears of the Lady
					94486,	-- Feathers for Binding
					94487,	-- Unwanted and Unworthy
				},
				qg = 257944,	-- Elegael Thornpaw <Nightclaw Druid>
				coord = { 61.6, 39.2, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				qi = 265475,	-- Commander Haalien's Severed Head (QI!)
			}),
			q(92643, {	-- The Turncoat
				sourceQuest = 92881,	-- The High Elder's Request
				qg = 252476,	-- Talaanis Shadowsong
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				lvl = 6,
				groups = {
					objective(1),	-- Find the secluded house in Shen'dar Highlands
					objective(2, {	-- Find the Al'Aketh Turncoat
						provider = { "n", 253372 },	-- Dead Cultist
						coord = { 56.0, 58.8, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(92532, {	-- The Warrior's Path
				sourceQuest = 92461,	-- Harmony in Balance
				qg = 251361,	-- Rorian the Dayseeker
				qi = 282419,	-- Crumpled Note (PQI!)
				coord = { 42.1, 23.5, MAP.ZEPHRAS_ISLE },
				classes = { WARRIOR },
				lvl = 2,
			}),
			q(92482, {	-- The Way of the Hunter
				sourceQuest = 92461,	-- Harmony in Balance
				qg = 251361,	-- Rorian the Dayseeker
				qi = 282421,	-- Scribbled Note (PQI!)
				coord = { 42.1, 23.5, MAP.ZEPHRAS_ISLE },
				classes = { HUNTER },
				lvl = 2,
			}),
			q(93926, {	-- The Western Watch
				sourceQuest = 92528,	-- Among the Faithful
				qg = 251523,	-- Constable Aonda
				coord = { 45.6, 45.4, MAP.ZEPHRAS_ISLE },
				lvl = 5,
				groups = {
					objective(1, {	-- Check in on the Western Watchtower in the Shen'dar Highlands
						provider = { "n", 252155 },	-- Peacekeeper Vaaniel
						coord = { 42.4, 62.0, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(92595, {	-- The Windshapers
				races = HORDE_ONLY,
				qg = 251902,	-- Illaya Amberwind
				coord = { 43.6, 44.8, MAP.ZEPHRAS_ISLE },
				lvl = 4,
			}),
			q(94489, {	-- The Wounds of Betrayal
				sourceQuests = {
					94485,	-- Tears of the Lady
					94486,	-- Feathers for Binding
					94487,	-- Unwanted and Unworthy
				},
				qg = 257944,	-- Elegael Thornpaw <Nightclaw Druid>
				coord = { 61.6, 39.2, MAP.ZEPHRAS_ISLE },
				lvl = 8,
			}),
			q(92579, {	-- To Valanaar
				sourceQuests = { 92550, 93927 },

				qg = 251523,	-- Constable Aonda <Peacekeeper>
				coord = { 45.6, 45.4, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 6,
				qi = 253152,	-- Aonda's Written Report (QI!)
				groups = {
					i(263414),	-- Traveler's Wraps
					i(263417),	-- Adventurer's Cloak
					i(263420),	-- Hiking Boots
				},
			}),
			q(92701, {	-- To Valanaar
				sourceQuests = { 92550, 93927 },

				qg = 251523,	-- Constable Aonda <Peacekeeper>
				coord = { 45.6, 45.4, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 6,
				qi = 253152,	-- Aonda's Written Report (QI!)
				groups = {
					objective(1, {	-- Deliver Aonda's Written Report to Valennia Stormfist in Valanaar.
						provider = { "n", 252383 },	-- Valennia Stormfist <Peacekeeper Captain>
						coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
					}),
				},
			}),
			q(93320, {	-- Tower Defense
				sourceQuests = {
					92860,	-- In Service of Zephras
					92871,	-- In Service of Zephras
				},
				sourceQuestNumRequired = 1,
				qg = 252383,	-- Valennia Stormfist
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				lvl = 6,
				groups = {
					i(263338),	-- Defender's Bracers
					i(263339),	-- Windswept Slippers
					i(263340),	-- Peacekeeper's Legguards
				},
			}),
			q(94050, {	-- Training the Beast
				sourceQuest = 94013,	-- Taming the Beast
				qg = 252389,	-- Quel'ana Quickgale <Hunter Trainer>
				coord = { 59.6, 72.6, MAP.ZEPHRAS_ISLE },
				races = { SKYBORNE_ALLIANCE, SKYBORNE_HORDE },
				classes = { HUNTER },
				lvl = 10,
			}),
			q(92644, {	-- Unfortunate News
				sourceQuest = 92643,	-- The Turncoat
				qg = 253372,	-- Dead Cultist
				coord = { 56.0, 58.8, MAP.ZEPHRAS_ISLE },
				lvl = 6,
				qi = 273852,	-- Glowing Crystal (PQI!)
				groups = {
					i(263330),	-- Tracker's Pants
					i(263332),	-- Elder's Tunic
					i(263333),	-- Peacekeeper's Mail
				},
			}),
			q(94484, {	-- Unnerving Silence
				altQuests = { 94493 },	-- A Sacrifice in Vain
				qg = 252359,	-- Lotheluum Starbreeze <Druid Trainer>
				coord = { 64.0, 75.0, MAP.ZEPHRAS_ISLE },
				lvl = 8,
			}),
			q(94487, {	-- Unwanted and Unworthy
				sourceQuest = 94484,	-- Unnerving Silence
				qg = 257944,	-- Elegael Thornpaw
				coord = { 61.6, 39.2, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				qi = 265141,	-- Bloody Heirloom (QI!)
			}),
			q(93736, {	-- Unwelcome Spirits
				sourceQuest = 92700,	-- The Grand Skyseer
				races = HORDE_ONLY,
				qg = 254344,	-- Endaria Mistgaze
				coord = { 58.2, 78.2, MAP.ZEPHRAS_ISLE },
				lvl = 4,
			}),
			q(92741, {	-- Unwelcome Visitors
				sourceQuest = 92699,	-- The Supreme Magister
				races = ALLIANCE_ONLY,
				qg = 253004,	-- Iaadaria Bitterwind
				coord = { 66.2, 79.6, MAP.ZEPHRAS_ISLE },
				lvl = 8,
				groups = {
					objective(1, {	-- 0/8 Shriekling Talons
						provider = { "i", 254378 },	-- Shriekling Talons
						crs = {
							256092,	-- Shadowgale Shriekling
							251247,	-- Shadowgale Manticore (location unknown)
						},
						coords = {
							{ 59.9, 38.4, MAP.ZEPHRAS_ISLE },	-- Shadowgale Shriekling
						},
					}),
				},
			}),
			q(94902, {	-- Valanaar Vintages
				-- TODO: Wowhead doesn't list the quest giver or objectives yet (collect grapes).
				timeline = { TIMELINE.CREATED_1_60_1 },
				lvl = 8,
			}),
			q(93318, {	-- WANTED: Vulgara the Insatiable
				sourceQuests = {
					92514,	-- Welcome to Shen'dar Village (H)
					93461,	-- Welcome to Shen'dar Village (A)
				},
				sourceQuestNumRequired = 1,
				provider = { "o", 610954 },	-- Bounty Available: Vulgara the Insatiable!
				coord = { 43.4, 45.9, MAP.ZEPHRAS_ISLE },
				lvl = 4,
				qi = 257942,	-- Vulgara's Head (QI!)
				groups = {
					i(257943),	-- Hunter's Simple Cloak
					i(257255),	-- Highlands Defender's Shield
				},
			}),
			q(94947, {	-- Welcome to Azeroth
				--sourceQuest = 94946,	-- The Magical City of Dalaran
				qg = 259084,	-- Denaaris Stargale
				coord = { 12.3, 56.4, MAP.ALTERAC_MOUNTAINS },
				races = SKYBORNE_ALLIANCE,
				lvl = 7,
			}),
			q(95350, {	-- Welcome to Azeroth
				sourceQuest = 95349,	-- The Earthen Ring
				qg = 259119,	-- Alaana Stormwalker
				coord = { 33.4, 22.4, MAP.MULGORE },
				races = { SKYBORNE_HORDE },
				lvl = 7,
			}),
			q(93461, {	-- Welcome to Shen'dar Village (A)
				qg = 251523,	-- Constable Aonda
				coord = { 45.6, 45.4, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 4,
			}),
			q(92514, {	-- Welcome to Shen'dar Village (H)
				qg = 251523,	-- Constable Aonda
				coord = { 45.6, 45.4, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 4,
			}),
			q(92454, {	-- Welcome!
				-- TODO: Wowhead doesn't list the quest giver yet. Bring the voucher to Dalia Windbreeze.
				qs = 251900,	-- Thendal Grove Gift Voucher (QS!)
				timeline = { TIMELINE.CREATED_1_60_1 },
				groups = {
					i(13584),	-- Diablo Stone
					i(13583),	-- Panda Collar
					i(13582),	-- Zergling Leash
				},
			}),
			q(93089, {	-- What Comes Next
				sourceQuest = 94369,	-- The Fate of Zephras
				qg = 252476,	-- Talaanis Shadowsong
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				races = ALLIANCE_ONLY,
				lvl = 7,
			}),
			q(93090, {	-- What Comes Next
				sourceQuest = 93836,	-- The Fate of Zephras
				qg = 252476,	-- Talaanis Shadowsong
				coord = { 66.2, 76.6, MAP.ZEPHRAS_ISLE },
				races = HORDE_ONLY,
				lvl = 7,
			}),
			q(92698, {	-- What Is My Purpose?
				sourceQuest = 92679,	-- Blood Tithe
				qg = 250929,	-- Malfunctioning Cyclone Construct
				coord = { 48.6, 78.2, MAP.ZEPHRAS_ISLE },
				lvl = 5,
			}),
		}),
		n(RARES, {
			n(250936, {	-- Den'dralass
				coords = {
					{ 56.4, 31.4, MAP.ZEPHRAS_ISLE },
					{ 60.1, 33.5, MAP.ZEPHRAS_ISLE },
					{ 62.8, 35.8, MAP.ZEPHRAS_ISLE },
				},
				groups = {
					i(263935),	-- Elunar Longstaff
					i(263936),	-- Windforged Shortblade
					i(263937),	-- Skyseeker's Greatstaff
				},
			}),
			n(256492, {	-- Fernfeather
				coords = {
					{ 48.4, 85.4, MAP.ZEPHRAS_ISLE },
					{ 51.4, 82.4, MAP.ZEPHRAS_ISLE },
				},
				groups = {
					i(285272),	-- Skyseer's Belt
					i(285273),	-- Scout Ranger's Belt
					i(285274),	-- Thendal Watcher's Belt
				},
			}),
			n(259398, {	-- Galemender Delanea
				coord = { 63.2, 61.9, MAP.ZEPHRAS_ISLE },	-- Walks around the area
				groups = {
					i(285254),	-- Scout Ranger's Gloves
					i(285253),	-- Skyseer's Gloves
					i(285255),	-- Thendal Watcher's Gloves
				},
			}),
			n(259388, {	-- Mystmane
				coords = {
					{ 59.9, 34.3, MAP.ZEPHRAS_ISLE },
					{ 60.6, 34.7, MAP.ZEPHRAS_ISLE },
					{ 60.7, 36.1, MAP.ZEPHRAS_ISLE },
				},
				groups = {
					i(285228),	-- Mystmane's Pelt
				},
			}),
			n(255887, {	-- Slydris
				coords = {
					{ 50.4, 50.4, MAP.ZEPHRAS_ISLE },
					{ 51.0, 51.8, MAP.ZEPHRAS_ISLE },
				},
				groups = {
					i(285238),	-- Chipped Spellstaff
					i(285239),	-- Explorer's Shortsword
					i(285236),	-- Worn Ranger's Dagger
				},
			}),
			n(259394, {	-- Snapbeak the Quick
				coords = {
					{ 34.2, 60.0, MAP.ZEPHRAS_ISLE },
					{ 35.0, 57.8, MAP.ZEPHRAS_ISLE },
					{ 35.8, 56.2, MAP.ZEPHRAS_ISLE },
				},
				groups = {
					i(285268),	-- Scout Ranger's Boots
					i(285264),	-- Skyseer's Slippers
					i(285269),	-- Thendal Watcher's Boots
				},
			}),
			n(259385, {	-- Tel'daeor the Stormspeaker
				coord = { 66.0, 53.8, MAP.ZEPHRAS_ISLE },
				groups = {
					i(263015),	-- Skyseer's Pants
					i(263016),	-- Scout Ranger's Leggings
					i(263017),	-- Thendal Watcher's Leggings
				},
			}),
			n(256028, {	-- The Lost One
				coord = { 53.2, 48.0, MAP.ZEPHRAS_ISLE },
				groups = {
					i(263006),	-- Scout Ranger's Tunic
					i(263007),	-- Skyseer's Vest
					i(263005),	-- Thendal Watcher's Vest
				},
			}),
		}),
		n(SPECIAL, {
			n(259843, {	-- Musical Gustjumper
				description = TARGET_THE_SINGING_FROGS_ON_THE_ROCK_AT_DESCRIPTION,
				coord = { 51.4, 72.2, MAP.ZEPHRAS_ISLE },
				groups = {
					i(268109),	-- Musical Gustjumper (PET!)
				},
			}),
		}),
		n(TREASURES, {
			o(618822, {	-- Ancient Sword
				description = A_SMALL_BLUE_GLOW_IN_THE_GROUND_IT_DESCRIPTION,
				coords = {
					{ 48.9, 72.7, MAP.ZEPHRAS_ISLE },
					{ 50.4, 44.3, MAP.ZEPHRAS_ISLE },	-- At the bottom of the big lake, next to a sunken log.
					{ 59.9, 82.2, MAP.ZEPHRAS_ISLE },
				},
				questID = 94634,
				groups = {
					i(264501),	-- Ancient Skyborne Blade
				},
			}),
			o(626718, {	-- Dented Chest
				coords = {
					{ 35.5, 22.5, MAP.ZEPHRAS_ISLE },
					{ 35.9, 24.7, MAP.ZEPHRAS_ISLE },
					{ 36.2, 25.5, MAP.ZEPHRAS_ISLE },
					{ 35.8, 33.8, MAP.ZEPHRAS_ISLE },
				},
				groups = {
					i(252023),	-- Zaalanarr Sharp
				},
			}),
			o(616907, {	-- Windstone
				description = SPAWNS_RANDOMLY_THROUGHOUT_ZEPHRAS_ISLE_DESCRIPTION,
				sourceQuest = 93552,	-- Harvesting Windstones
				groups = { i(255663) },	-- Windstone
			}),
			o(626718, {	-- Dented Chest
				coord = { 37.8, 24.6, MAP.ZEPHRAS_ISLE },
			}),
			o(626752, {	-- Dented Chest
				coords = {
					{ 56.0, 58.7, MAP.ZEPHRAS_ISLE },
					{ 66.1, 65.3, MAP.ZEPHRAS_ISLE },
				},
			}),
		}),
		n(VENDORS, {
			n(252390, {	-- Antelariaa Cloudgaze <General Goods>
				coord = { 63.0, 77.8, MAP.ZEPHRAS_ISLE },
				sym = {{ "select", "itemID",
					2946,	-- Balanced Throwing Dagger
					3111,	-- Crude Throwing Axe
					2947,	-- Small Throwing Knife
					3131,	-- Weighted Throwing Axe
				}},
			}),
			n(256507, {	-- Belann Windwood <Staff Merchant>
				coord = { 62.8, 77.4, MAP.ZEPHRAS_ISLE },
				sym = {{ "select", "itemID",
					2030,	-- Gnarled Staff
					928,	-- Long Staff
					854,	-- Quarter Staff
					2495,	-- Walking Stick
				}},
			}),
			n(254089, {	-- Coriella Calmbreeze <Innkeeper>
				coord = { 43.0, 43.2, MAP.ZEPHRAS_ISLE },
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_FOOD_DRINK,	-- Drink
						SymSelector.VENDOR_FOOD_MEAT,	-- Meat
						SymSelector.VENDOR_FOOD_MUSHROOM,	-- Mushroom
					},
					{ "pop" },
				},
				groups = {
					i(252027),	-- Gustberry Juice
					i(252026),	-- Gustberry Pie
					i(252029),	-- Hippogryph Flank
				},
			}),
			n(251364, {	-- Destin Thriceforged
				coord = { 43.5, 23.6, MAP.ZEPHRAS_ISLE },
				sym = {{ "select", "itemID",
					1194,	-- Bastard Sword
					2479,	-- Broad Axe
					2130,	-- Club
					2139,	-- Dirk
					2134,	-- Hand Axe
					2480,	-- Large Club
					2132,	-- Short Staff
					2131,	-- Shortsword
				}},
			}),
			n(255940, {	-- Donaal Downbreeze <Innkeeper>
				coord = { 62.2, 72.6, MAP.ZEPHRAS_ISLE },
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_FOOD_DRINK,	-- Drink
						SymSelector.VENDOR_FOOD_MEAT,	-- Meat
						SymSelector.VENDOR_FOOD_MUSHROOM,	-- Mushroom
					},
					{ "pop" },
				},
				groups = {
					i(252027),	-- Gustberry Juice
					i(252026),	-- Gustberry Pie
					i(252029),	-- Hippogryph Flank
				},
			}),
			n(271478, {	-- Elaria Anvilwind
				coord = { 59.5, 76.1, MAP.ZEPHRAS_ISLE },
				sym = {
					SymSelector.select("VENDOR_ZEPHRALI_MAIL"),	-- Zephrali (Mail)
					{ "pop" },
				},
				groups = {
					i(277083),	-- Zephrali Chain
					i(277080),	-- Zephrali Chainmail
				},
			}),
			n(271483, {	-- Ergaan Eastwind
				coord = { 59.7, 75.9, MAP.ZEPHRAS_ISLE },
				sym = {
					SymSelector.select("VENDOR_ZEPHRALI_LEATHER"),	-- Zephrali (Leather)
					{ "pop" },
				},
				groups = {
					i(277093),	-- Zephrali Armguards
					i(277086),	-- Zephrali Harness
					i(277094),	-- Zephrali Mitts
					i(277095),	-- Zephrali Strap
				},
			}),
			n(271465, {	-- Falfaan Halfwind
				coord = { 59.4, 75.8, MAP.ZEPHRAS_ISLE },
				sym = {{ "select", "itemID",
					277105,	-- Zephrali Blade
					277107,	-- Zephrali Bludgeon
					277110,	-- Zephrali Bow
					277111,	-- Zephrali Crossbow
					277109,	-- Zephrali Greatstaff
					277104,	-- Zephrali Greatsword
					277108,	-- Zephrali Knife
					277106,	-- Zephrali Smasher
				}},
			}),
			n(251965, {	-- Fevrath Skyhammer
				coord = { 43.4, 23.5, MAP.ZEPHRAS_ISLE },
				sym = {
					SymSelector.select("VENDOR_TARNISHED_CHAIN"),	-- Tarnished Chain
					{ "pop" },
					{ "select", "itemID",
						2129,	-- Large Round Shield
						17184,	-- Small Shield
					},
				},
			}),
			n(265756, {	-- Genn Fairweather
				coord = { 53.8, 81.2, MAP.ZEPHRAS_ISLE },
				groups = {
					i(269681),	-- Empyrean Galestrider (MOUNT!)
					i(269683),	-- Stormy Galestrider (MOUNT!)
					i(269671),	-- Swift Empyrean Galestrider (MOUNT!)
					i(269678),	-- Swift Stormy Galestrider (MOUNT!)
					i(274933),	-- Swift Umber Galestrider (MOUNT!)
					i(274930),	-- Umber Galestrider (MOUNT!)
				},
			}),
			n(251365, {	-- Jolee Brightmeadows
				coord = { 43.5, 23.7, MAP.ZEPHRAS_ISLE },
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CRACKED_LEATHER,	-- Cracked Leather
						SymSelector.VENDOR_THIN_CLOTH,	-- Thin Cloth
					},
					{ "pop" },
				},
			}),
			n(257020, {	-- Nasalanna Windsinger <Enchanter>
				coord = { 60.8, 44.2, MAP.ZEPHRAS_ISLE },
				sym = {
					SymSelector.select("VENDOR_ENCHANTING_RECIPES"),
					{"pop"},
				},
			}),
			n(257006, {	-- Nyalah Brightfire
				coord = { 60.7, 72.7, MAP.ZEPHRAS_ISLE },
				sym = {{ "select", "itemID",
					2692,	-- Hot Spices
					2678,	-- Mild Spices
					21219,	-- Recipe: Sagefish Delight (RECIPE!)
					21099,	-- Recipe: Smoked Sagefish (RECIPE!)
					159,	-- Refreshing Spring Water
					4536,	-- Shiny Red Apple
					10284,	-- Simple Flour
					4470,	-- Simple Wood
					3713,	-- Soothing Spices
					11291,	-- Star Wood
					272941,	-- Thick Logs
				}},
				groups = {
					i(6326),	-- Recipe: Slitherskin Mackerel (RECIPE!)
					i(6328),	-- Recipe: Longjaw Mud Snapper (RECIPE!)
					i(6325),	-- Recipe: Brilliant Smallfish (RECIPE!)
				},
			}),
			n(257422, {	-- Railee Thriceforged
				coord = { 59.0, 75.5, MAP.ZEPHRAS_ISLE },
				sym = {{ "select", "itemID",
					2492,	-- Cudgel
					11303,	-- Fine Shortbow
					2488,	-- Gladius
					2491,	-- Large Axe
					2494,	-- Stiletto
					2490,	-- Tomahawk
					2489,	-- Two-handed Sword
					2495,	-- Walking Stick
					2493,	-- Wooden Mallet
				}},
				groups = {
					i(287063, {	-- Serrated Knife
						isLimited = true,
					}),
				},
			}),
			n(251991, {	-- Taleen Shimmerthread <Tailor>
				coord = { 77.3, 51.3, MAP.ZEPHRAS_ISLE },
				sym = {
					SymSelector.select("VENDOR_TAILORING_REAGENT_BAGS"),
					{ "pop" },
				},
			}),
			n(271480, {	-- Taliaa Brightsky <Artisan Clothier>
				coord = { 59.3, 76.2, MAP.ZEPHRAS_ISLE },
				sym = {
					SymSelector.select("VENDOR_ZEPHRALI_CLOTH"),	-- Zephrali (Cloth)
					{ "pop" },
				},
				groups = {
					i(273812),	-- Airy Magister's Shirt
					i(273813),	-- Airy Peacekeeper's Shirt
					i(273814),	-- Airy Skyseer's Shirt
				},
			}),
			n(257421, {	-- Tephri Thriceforged <Weapon Merchant>
				coord = { 44.8, 44.2, MAP.ZEPHRAS_ISLE },
				sym = {{ "select", "itemID",
					2131,	-- Shortsword
					1194,	-- Bastard Sword
					2134,	-- Hand Axe
					2479,	-- Broad Axe
					2130,	-- Club
					2480,	-- Large Club
					2139,	-- Dirk
					2132,	-- Short Staff
					2488,	-- Gladius
					2489,	-- Two-handed Sword
					2490,	-- Tomahawk
					2491,	-- Large Axe
					2492,	-- Cudgel
					2493,	-- Wooden Mallet
					2494,	-- Stiletto
					2495,	-- Walking Stick
					2506,	-- Hornwood Recurve Bow
					2507,	-- Laminated Recurve Bow
				}},
			}),
			n(251537, {	-- Uualia Suncrest <General Goods>
				coord = { 42.8, 24.4, MAP.ZEPHRAS_ISLE },
				sym = {{ "select", "itemID",
					3111,	-- Crude Throwing Axe
					2947,	-- Small Throwing Knife
				}},
			}),
			n(254151, {	-- Vayn Moongaze
				coord = { 63.8, 36.0, MAP.ZEPHRAS_ISLE },
				groups = bubbleDownClassicRep(FACTION_NIGHTCLAW_DRUIDS, {
					{	-- Neutral
					}, {	-- Friendly
						i(276961),	-- Pattern: Azure Gustwoven Belt (RECIPE!)
						i(276963),	-- Pattern: Azure Gustwoven Boots (RECIPE!)
						i(276959),	-- Pattern: Azure Gustwoven Bracers (RECIPE!)
						i(276960),	-- Pattern: Azure Gustwoven Gloves (RECIPE!)
						i(276973),	-- Pattern: Azure Stormsewn Cord (RECIPE!)
						i(276971),	-- Pattern: Azure Stormsewn Cuffs (RECIPE!)
						i(276972),	-- Pattern: Azure Stormsewn Handwraps (RECIPE!)
						i(276975),	-- Pattern: Azure Stormsewn Shoes (RECIPE!)
						i(276965),	-- Pattern: Azure Windraveled Armguards (RECIPE!)
						i(276969),	-- Pattern: Azure Windraveled Footwraps (RECIPE!)
						i(276966),	-- Pattern: Azure Windraveled Mitts (RECIPE!)
						i(276967),	-- Pattern: Azure Windraveled Strap (RECIPE!)
						i(276937),	-- Pattern: Cloudy Gustwoven Belt (RECIPE!)
						i(276939),	-- Pattern: Cloudy Gustwoven Boots (RECIPE!)
						i(276935),	-- Pattern: Cloudy Gustwoven Bracers (RECIPE!)
						i(276936),	-- Pattern: Cloudy Gustwoven Gloves (RECIPE!)
						i(276949),	-- Pattern: Cloudy Stormsewn Cord (RECIPE!)
						i(276947),	-- Pattern: Cloudy Stormsewn Cuffs (RECIPE!)
						i(276948),	-- Pattern: Cloudy Stormsewn Handwraps (RECIPE!)
						i(276951),	-- Pattern: Cloudy Stormsewn Shoes (RECIPE!)
						i(276941),	-- Pattern: Cloudy Windraveled Armguards (RECIPE!)
						i(276945),	-- Pattern: Cloudy Windraveled Footwraps (RECIPE!)
						i(276942),	-- Pattern: Cloudy Windraveled Mitts (RECIPE!)
						i(276943),	-- Pattern: Cloudy Windraveled Strap (RECIPE!)
						i(276955),	-- Plans: Azure Skyforged Chain (RECIPE!)
						i(276954),	-- Plans: Azure Skyforged Gauntlets (RECIPE!)
						i(276957),	-- Plans: Azure Skyforged Greaves (RECIPE!)
						i(276953),	-- Plans: Azure Skyforged Wristguards (RECIPE!)
						i(276931),	-- Plans: Cloudy Skyforged Chain (RECIPE!)
						i(276930),	-- Plans: Cloudy Skyforged Gauntlets (RECIPE!)
						i(276933),	-- Plans: Cloudy Skyforged Greaves (RECIPE!)
						i(276929),	-- Plans: Cloudy Skyforged Wristguards (RECIPE!)
					}, {	-- Honored
						i(276958),	-- Pattern: Azure Gustwoven Harness (RECIPE!)
						i(276962),	-- Pattern: Azure Gustwoven Trousers (RECIPE!)
						i(276974),	-- Pattern: Azure Stormsewn Leggings (RECIPE!)
						i(276970),	-- Pattern: Azure Stormsewn Vest (RECIPE!)
						i(276964),	-- Pattern: Azure Windraveled Jerkin (RECIPE!)
						i(276968),	-- Pattern: Azure Windraveled Pants (RECIPE!)
						i(276934),	-- Pattern: Cloudy Gustwoven Harness (RECIPE!)
						i(276938),	-- Pattern: Cloudy Gustwoven Trousers (RECIPE!)
						i(276950),	-- Pattern: Cloudy Stormsewn Leggings (RECIPE!)
						i(276946),	-- Pattern: Cloudy Stormsewn Vest (RECIPE!)
						i(276940),	-- Pattern: Cloudy Windraveled Jerkin (RECIPE!)
						i(276944),	-- Pattern: Cloudy Windraveled Pants (RECIPE!)
						i(276952),	-- Plans: Azure Skyforged Chainmail (RECIPE!)
						i(276956),	-- Plans: Azure Skyforged Legguards (RECIPE!)
						i(276928),	-- Plans: Cloudy Skyforged Chainmail (RECIPE!)
						i(276932),	-- Plans: Cloudy Skyforged Legguards (RECIPE!)
					}, {	-- Revered
						i(280347),	-- Shadowgale Squirrel (PET!)
					}, {	-- Exalted
						i(280363),	-- Nightclaw Mantle
					},
				}),
			}),
			n(251905, {	-- Fimbo Greasemitz <Cook>
				coord = { 43.9, 43.8, MAP.ZEPHRAS_ISLE },
				sym = {{ "select", "itemID",
					2692,	-- Hot Spices
					2678,	-- Mild Spices
					21219,	-- Recipe: Sagefish Delight (RECIPE!)
					21099,	-- Recipe: Smoked Sagefish (RECIPE!)
					159,	-- Refreshing Spring Water
					4536,	-- Shiny Red Apple
					10284,	-- Simple Flour
					4470,	-- Simple Wood
					3713,	-- Soothing Spices
					11291,	-- Star Wood
					272941,	-- Thick Logs
				}},
			}),
			n(254358, {	-- Veena Vericloud <General Goods>
				coord = { 44.6, 45.4, MAP.ZEPHRAS_ISLE },
				sym = {{ "select", "itemID",
					2946,	-- Balanced Throwing Dagger
					3111,	-- Crude Throwing Axe
					2947,	-- Small Throwing Knife
					3131,	-- Weighted Throwing Axe
				}},
			}),
		}),
		n(ZONE_DROPS, {
			-- Notable Drops
			i(273815, {	-- Airy Windseeker's Shirt
				crs = {
					252765,	-- Al'Aketh Blademaster
					270201,	-- Al'Aketh Brawler
					252665,	-- Al'Aketh Footsoldier
					252762,	-- Al'Aketh Guardian
					252767,	-- Al'Aketh Honor Guard
					252764,	-- Al'Aketh Skypriest
					252763,	-- Al'Aketh Spiritcaller
					252664,	-- Al'Aketh Stormchaser
					256966,	-- Skypriest Aanders
				},
			}),
			i(277069),	-- Al'aketh Armguards	-- TODO: Wowhead doesn't list which creatures drop it yet.
			i(277065, {	-- Al'aketh Belt
				crs = {
					253511,	-- Al'Aketh Pillager
					253622,	-- Commander Haalien
				},
			}),
			i(277067),	-- Al'aketh Boots	-- TODO: Wowhead doesn't list which creatures drop it yet.
			i(277063, {	-- Al'aketh Bracers
				crs = {
					253195,	-- Al'Aketh Preacher
					252664,	-- Al'Aketh Stormchaser
				},
			}),
			i(277059, {	-- Al'aketh Chain
				cr = 253195,	-- Al'Aketh Preacher
			}),
			i(277056, {	-- Al'aketh Chainmail
				crs = {
					253195,	-- Al'Aketh Preacher
					253622,	-- Commander Haalien
				},
			}),
			i(277077, {	-- Al'aketh Cord
				crs = {
					253511,	-- Al'Aketh Pillager
					253195,	-- Al'Aketh Preacher
				},
			}),
			i(277075, {	-- Al'aketh Cuffs
				crs = {
					253511,	-- Al'Aketh Pillager
					253195,	-- Al'Aketh Preacher
				},
			}),
			i(277073, {	-- Al'aketh Footwraps
				cr = 253195,	-- Al'Aketh Preacher
			}),
			i(277058, {	-- Al'aketh Gauntlets
				cr = 253511,	-- Al'Aketh Pillager
			}),
			i(277064, {	-- Al'aketh Gloves
				crs = {
					253511,	-- Al'Aketh Pillager
					253195,	-- Al'Aketh Preacher
				},
			}),
			i(277061, {	-- Al'aketh Greaves
				crs = {
					253195,	-- Al'Aketh Preacher
					252664,	-- Al'Aketh Stormchaser
				},
			}),
			i(277076),	-- Al'aketh Handwraps	-- TODO: Wowhead doesn't list which creatures drop it yet.
			i(277062, {	-- Al'aketh Harness
				crs = {
					253511,	-- Al'Aketh Pillager
					253195,	-- Al'Aketh Preacher
				},
			}),
			i(277068, {	-- Al'aketh Jerkin
				cr = 252765,	-- Al'Aketh Blademaster
			}),
			i(277078, {	-- Al'aketh Leggings
				cr = 253511,	-- Al'Aketh Pillager
			}),
			i(277060, {	-- Al'aketh Legguards
				cr = 253511,	-- Al'Aketh Pillager
			}),
			i(277070, {	-- Al'aketh Mitts
				cr = 253511,	-- Al'Aketh Pillager
			}),
			i(277072, {	-- Al'aketh Pants
				crs = {
					253511,	-- Al'Aketh Pillager
					253195,	-- Al'Aketh Preacher
				},
			}),
			i(277079, {	-- Al'aketh Shoes
				crs = {
					253511,	-- Al'Aketh Pillager
					253622,	-- Commander Haalien
				},
			}),
			i(277071, {	-- Al'aketh Strap
				cr = 253195,	-- Al'Aketh Preacher
			}),
			i(277066, {	-- Al'aketh Trousers
				crs = {
					253511,	-- Al'Aketh Pillager
					253195,	-- Al'Aketh Preacher
				},
			}),
			i(277074, {	-- Al'aketh Vestments
				crs = {
					253511,	-- Al'Aketh Pillager
					252664,	-- Al'Aketh Stormchaser
				},
			}),
			i(277057, {	-- Al'aketh Wristguards
				cr = 253511,	-- Al'Aketh Pillager
			}),
			i(2057, {	-- Pitted Defias Shortsword
				coords = {
					{ 45.7, 18.7, MAP.ZEPHRAS_ISLE },
					{ 47.0, 20.0, MAP.ZEPHRAS_ISLE },
				},
				cr = 251160,	-- Al'Aketh Convert
			}),
			i(251932, {	-- Sharpened Cirrusfly Stinger
				coord = { 47.5, 27.7, MAP.ZEPHRAS_ISLE },
				cr = 251402,	-- Cirrusfly Soldier
			}),
			-- General Drops
			i(252031),	-- Crisp Spring Water
			i(252028),	-- Fresh Gustberry Bread
			i(252022),	-- Galestrider Jerky
			i(267474),	-- Galeswept Forestshroom
			i(252030),	-- Pungent Skycheddar
			i(252032),	-- Red Delicious Stormapple
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, {
	q(93462, {	-- Completed by the 'DNT Windshapers' spells (1263988, 1266840), likely the Horde counterpart of 93463 for 'The Windshapers' (92595).
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
	q(93463, {	-- Triggered when turning in 'The High Order', likely a shared quest flag for either faction having completed their initial introduction quest.
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
	q(92542, {	-- Completed after accepting quest Falaath Village (92529)
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
	q(93175, {	-- Reported completed in southern Zephras Isle [66.2, 76.6]
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
	q(93458, {	-- Completed by the 'Flag Tracking Quest' spell (1263980), reported at Vayn Moongaze (Nightclaw Druids) after the Unnerving Silence (94484) quests
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
});
