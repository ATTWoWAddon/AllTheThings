-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local VAL_IS_A_PLANET_OF_NOTHING_BUT_ICE_DESCRIPTION = createLocalizationString({
	readable = "Val is a planet of nothing but ice-covered valleys and billowing storms; even the Legio...",
	constant = "VAL_IS_A_PLANET_OF_NOTHING_BUT_ICE_DESCRIPTION",
	export = true,
	text = {
		en = "Val is a planet of nothing but ice-covered valleys and billowing storms; even the Legion loathed it. The planet is protected by enormous hailstorms capable of tearing through the hulls of Legion ships, and even after the demons established outposts, the soldiers sent there were usually done so as punishment.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "瓦尔是一颗只有冰封山谷与翻涌风暴的星球，就连燃烧军团也厌恶它。这颗星球受到巨大冰雹风暴的屏障保护，这些风暴足以撕裂军团舰船的船体；即使恶魔已在那里建立前哨站，被派去驻守的士兵通常也是作为惩罚。",
		-- TODO: tw = "",
	},
});
local CAN_BE_ACCEPTED_FROM_THE_ADVENTURE_JOURNAL_DESCRIPTION = createLocalizationString({
	readable = "Can be accepted from the Adventure Journal.",
	constant = "CAN_BE_ACCEPTED_FROM_THE_ADVENTURE_JOURNAL_DESCRIPTION",
	export = true,
	text = {
		en = "Can be accepted from the Adventure Journal.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可从冒险指南中接受。",
		-- TODO: tw = "",
	},
});
local INTERACT_WITH_THE_ENCHANTED_HILT_AT_THE_BACK_DESCRIPTION = createLocalizationString({
	readable = "Interact with the Enchanted Hilt at the back of the cave then slay two rares within 30...",
	constant = "INTERACT_WITH_THE_ENCHANTED_HILT_AT_THE_BACK_DESCRIPTION",
	export = true,
	text = {
		en = "Interact with the Enchanted Hilt at the back of the cave then slay two rares within 30 minutes to prove your worth. You will have 2 stacks of the 'Vanquishing' buff when completed. Return to the hilt again to claim your reward.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与洞穴深处的附魔剑柄交互，然后在 30 分钟内击杀两个稀有怪物以证明你的价值。完成时你将拥有 2 层“征服”增益效果。再次回到剑柄处领取奖励。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.MID, {
	n(SHOWDOWN, {
		timeline = { ADDED_12_0_7 },
		groups = {
			m(VAL, {
				description = VAL_IS_A_PLANET_OF_NOTHING_BUT_ICE_DESCRIPTION,
				icon = 429385,
				cr = 264308,	-- Greater Void Portal
				coord = { 51.4, 71.3, MAP.MIDNIGHT.VOIDSTORM },
				maps = {
					2620,	-- The Forgotten Depths
					2621,	-- The Forgotten Depths
					2617,	-- Void Acropolis (Upper)
					2618,	-- Void Acropolis (Lower)
					2619,	-- Void Acropolis
					-- There should be more maps here. There are a lot of sub-zones
				},
				groups = {
					n(ACHIEVEMENTS, {
						ach(62903),	-- Climate Strange: Val
						ach(63386),	-- Frosty Domanaar Politics
						ach(62917),	-- Heroic Climate Strange: Val
						ach(62881),	-- Showdown Slugger: Val
						ach(62880),	-- Showdown Success: Val
					}),
					-- Previous zhTW text:
					-- tw = "Portal Bridges",
					n(createHeader({
						readable = "Portal Bridges",
						icon = 6994475,
						text = {
							en = "Portal Bridges",
							--de = "Portal Bridges",
							--es = "Portal Bridges",
							--mx = "Portal Bridges",
							--fr = "Portal Bridges",
							--it = "Portal Bridges",
							--ko = "Portal Bridges",
							--pt = "Portal Bridges",
							--ru = "Portal Bridges",
							cn = "传送门桥梁",
							tw = "傳送門橋接器",
						},
						description = {
							en = "Portal Bridges are teleporters used to instantly move around Val.",
							-- TODO: de = "",
							-- TODO: es = "",
							-- TODO: mx = "",
							-- TODO: fr = "",
							-- TODO: it = "",
							-- TODO: ko = "",
							-- TODO: pt = "",
							-- TODO: ru = "",
							cn = "传送门桥梁是一种传送装置，可让你在瓦尔各地瞬间移动。",
							tw = "Portal Bridges 是可讓你在衛爾各處瞬間移動的傳送裝置。",	-- TODO: verify it.
						},
					}), {
						groups = sharedData({
							sourceQuest = 96497,	-- Spatial Reasoning
						}, {
							fp(3267, {	-- Umbral Base Camp
								coord = { 60.9, 16.2, VAL },
								cr = 265448,	-- Portal Bridge
							}),
							fp(3268, {	-- The Devouring Ingress
								coord = { 30.5, 67.8, VAL },
								cr = 265450,	-- Portal Bridge
							}),
							fp(3269, {	-- Void Acropolis
								coord = { 46.5, 71.4, VAL },
								cr = 265451,	-- Portal Bridge
							}),
							fp(3270, {	-- Steam Ravine
								coord = { 64.4, 69.4, VAL },
								cr = 265449,	-- Portal Bridge
							}),
						}),
					}),
					n(QUESTS, {
						q(97215, {	-- A Secondary Strike
							qg = 263479,	-- Riftblade Maella
							coord = { 47.6, 51.0, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						q(96048, {	-- The Time to Strike
							description = CAN_BE_ACCEPTED_FROM_THE_ADVENTURE_JOURNAL_DESCRIPTION,	-- Or will it pop-up on first log-in when eligible?
							isBreadcrumb = true,
							qg = 263929,	-- Riftblade Maella's Summons
							coord = { 48.3, 64.6, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						q(96049, {	-- Stalkers of the Stars
							sourceQuest = 96048,	-- The Time to Strike
							qg = 263479,	-- Riftblade Maella
							coord = { 47.6, 51.0, MAP.MIDNIGHT.SILVERMOON_CITY },
							groups = {
								objective(2, {	-- 0/1 Speak to Belath Dawnblade
									provider = { "n", 263523 },	-- Belath Dawnblade <Illidari>
									coord = { 51.4, 60.6, MAP.MIDNIGHT.SILVERMOON_CITY },
								}),
								objective(3, {	-- 0/1 Speak to Allari the Souleater
									provider = { "n", 263524 },	-- Allari the Souleater <Illidari>
									coord = { 51.4, 60.6, MAP.MIDNIGHT.SILVERMOON_CITY },
								}),
								objective(4, {	-- 0/1 Speak to Leona Darkstrider
									provider = { "n", 263525 },	-- Leona Darkstrider
									coord = { 51.4, 61.6, MAP.MIDNIGHT.SILVERMOON_CITY },
								}),
								objective(5, {	-- 0/100% Umbral Attuning Shard charged
									provider = { "n", 263668 },	-- Revealed Coalesced Shadows
								}),
							},
						}),
						q(96703, {	-- Veterans of the Great Dark
							sourceQuest = 96048,	-- The Time to Strike
							qg = 263479,	-- Riftblade Maella
							coord = { 47.6, 51.0, MAP.MIDNIGHT.SILVERMOON_CITY },
							groups = {
								objective(2, {	-- 0/1 Speak to Commander Tala'saan
									provider = { "n", 263522 },	-- Commander Tala'saan
									coord = { 49.8, 40.4, MAP.MIDNIGHT.SILVERMOON_CITY },
								}),
								objective(3, {	-- 0/1 Speak to Baraat the Longshot
									provider = { "n", 263520 },	-- Baraat the Longshot
									coord = { 50.4, 41.0, MAP.MIDNIGHT.SILVERMOON_CITY },
								}),
								objective(4, {	-- 0/1 Speak to Captain Fareeya
									provider = { "n", 268330 },	-- Captain Fareeya
									coord = { 49.8, 40.4, MAP.MIDNIGHT.SILVERMOON_CITY },
								}),
								objective(5, {	-- 0/1 Speak to Archmage Y'mera
									provider = { "n", 263519 },	-- Archmage Y'mera
									coord = { 49.8, 41.0, MAP.MIDNIGHT.SILVERMOON_CITY },
								}),
							},
						}),
						q(96708, {	-- To the Voidstorm and Beyond!
							sourceQuests = {
								96049,	-- Stalkers of the Stars
								96703,	-- Veterans of the Great Dark
							},
							qg = 263479,	-- Riftblade Maella
							coord = { 47.6, 51.0, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						q(96051, {	-- Through the Cold Rift
							sourceQuest = 96708,	-- To the Voidstorm and Beyond!
							qg = 263480,	-- Riftblade Maella
							coord = { 51.6, 71.1, MAP.MIDNIGHT.VOIDSTORM },
						}),
						q(96053, {	-- Surveying the Frozen Wastes
							sourceQuest = 96051,	-- Through the Cold Rift
							qg = 263482,	-- Riftblade Maella
							coord = { 59.3, 19.5, VAL },
							groups = {
								objective(1, {	-- 0/1 Speak to Allari the Souleater
									provider = { "n", 265956 },	-- Allari the Souleater <Illidari>
									coord = { 49.6, 29.4, VAL },
								}),
							},
						}),
						q(96473, {	-- Imperator Pertinax
							sourceQuest = 96053,	-- Surveying the Frozen Wastes
							qg = 263987,	-- Belath Dawnblade
							coord = { 41.7, 84.6, VAL },
							groups = {
								objective(2, {	-- 0/1 Imperator Pertinax slain
									provider = { "n", 261072 },	-- Imperator Pertinax <Collector of Exotic Beasts>
								}),
							},
						}),
						q(97071, {	-- A Frigid Welcome to Val
							sourceQuest = 96053,	-- Surveying the Frozen Wastes
							qg = 263987,	-- Belath Dawnblade
							coord = { 41.7, 84.6, VAL },
							groups = {
								objective(1, {	-- 0/1 Use the Lightveil Recall Beacon to return to Camp
									provider = { "i", 276373 },	-- Lightveil Recall Beacon
								}),
							},
						}),
						q(96310, {	-- Disrupting the Order
							sourceQuest = 96053,	-- Surveying the Frozen Wastes
							qg = 263482,	-- Riftblade Maella
							coord = { 59.5, 22.0, VAL },
							groups = {
								objective(1, {	-- 0/1 Kill Shadinos
									provider = { "n", 264669 },	-- Umbrawarden Shadinos
									coord = { 37.4, 55.7, VAL },
								}),
								objective(2, {	-- 0/1 Kill Vicium
									provider = { "n", 264677 },	-- Umbrawarden Vicium
									coord = { 41.1, 68.4, VAL },
								}),
							},
						}),
						q(96338, {	-- Port of Entry
							sourceQuest = 96310,	-- Disrupting the Order
							qg = 265166,	-- Baraat the Longshot
						}),
						q(96440, {	-- Victory Within Hindsight
							sourceQuest = 96338,	-- Port of Entry
							qg = 265166,	-- Baraat the Longshot
						}),
						q(96496, {	-- The Road Not Taken Twice
							sourceQuest = 96053,	-- Surveying the Frozen Wastes
							qg = 263482,	-- Riftblade Maella
							coord = { 59.5, 22.0, VAL },
						}),
						hqt(97294, {	-- Stay awhile and listen: Riftblade Maella
							sourceQuest = 96473,	-- Imperator Pertinax
							name = "Stay awhile and listen: Riftblade Maella",
							qg = 263482,	-- Riftblade Maella
							coord = { 59.5, 22.0, VAL },
						}),
						q(96382, {	-- A New Approach
							qg = 264879,	-- Decimus
							coord = { 59.8, 22.2, VAL },
							qi = 275667,	-- Veilcaster (QI!)
						}),
						q(96497, {	-- Spatial Reasoning
							qg = 263482,	-- Riftblade Maella
							coord = { 59.5, 22.0, VAL },
						}),
						q(96475, {	-- Captivating Science
							sourceQuest = 96497,	-- Spatial Reasoning
							qg = 265334,	-- Leona Darkstrider
							coord = { 63.7, 65.2, 2618 },	-- Void Acropolis
							groups = {
								objective(2, {	-- 0/100% Infuse with your own Void energy
									provider = { "n", 261007 },	-- Voidspawn
									coord = { 49.1, 79.2, VAL },
								}),
							},
						}),
						q(96389, {	-- A Place to Negotiate
							sourceQuest = 96475,	-- Captivating Science
							qg = 265334,	-- Leona Darkstrider
							coord = { 63.7, 65.2, 2618 },	-- Void Acropolis
						}),
						q(97077, {	-- A Shot at the Dark
							sourceQuest = 96389,	-- A Place to Negotiate
							qg = 267877,	-- Leona Darkstrider
							coord = { 61.2, 70.0, VAL },
						}),
						q(97034, {	-- Vanquish the Warmonger
							qg = 264879,	-- Decimus
							coord = { 59.8, 22.2, VAL },
							groups = {
								objective(2, {	-- 0/100% Domanaar forces disrupted
									providers = {
										{ "o", 660565 },	-- Weapons Crate
										{ "o", 661830 },	-- Supply Crate
									},
								}),
								objective(4, {	-- 0/1 Warmonger's Voidplate
									provider = { "i", 277116 },	-- Warmonger's Voidplate
									cr = 265200,	-- Ignedus
								}),
							},
						}),
						q(97035, {	-- Depose the Deranged
							sourceQuest = 97034,	-- Vanquish the Warmonger
							qg = 264941,	-- Impotus
							coord = { 62.3, 21.8, VAL },
							groups = {
								objective(5, {	-- 0/1 Periculus slain
									provider = { "n", 264939 },	-- Periculus
									coord = { 38.6, 61.4, VAL },
								}),
							},
						}),
						q(97036, {	-- Umbral Title Bout
							sourceQuest = 97035,	-- Depose the Deranged
							qg = 267578,	-- Impotus
							coord = { 62.3, 21.8, VAL },
							groups = {
								objective(2, {	-- 0/1 Gladius Reginax slain
									provider = { "n", 264942 },	-- Gladius Reginax
									coord = { 40.8, 74.8, VAL },
								}),
							},
						}),
						-- Repeatable
						q(96716, {	-- Showdown on Val (Low Level)
							qgs = {
								263479,	-- Riftblade Maella
								263482,	-- Riftblade Maella
							},
							coords = {
								{ 47.7, 51.1, MAP.MIDNIGHT.SILVERMOON_CITY },
								{ 59.3, 19.5, VAL },
								{ 59.5, 22.1, VAL },
							},
							isWeekly = true,
							groups = { i(272125) },	-- Recruit's Cache
						}),
						q(96713, {	-- Showdown on Val
							sourceQuest = 96051,	-- Through the Cold Rift
							qgs = {
								263479,	-- Riftblade Maella
								263482,	-- Riftblade Maella
							},
							coords = {
								{ 47.7, 51.1, MAP.MIDNIGHT.SILVERMOON_CITY },
								{ 59.3, 19.5, VAL },
								{ 59.5, 22.1, VAL },
							},
							Level = 90,
							isWeekly = true,
							groups = { i(275690) },	-- Riftstalker's Cache
						}),
						q(96714, {	-- Showdown on Val (Heroic)
							sourceQuest = 96051,	-- Through the Cold Rift
							qgs = {
								263479,	-- Riftblade Maella
								263482,	-- Riftblade Maella
							},
							coords = {
								{ 47.7, 51.1, MAP.MIDNIGHT.SILVERMOON_CITY },
								{ 59.3, 19.5, VAL },
								{ 59.5, 22.1, VAL },
							},
							Level = 90,
							isWeekly = true,
							groups = { i(275691) },	-- Riftstalker's Overflowing Cache
						}),
						q(97080, {	-- More Disruptions: Val
							sourceQuest = 96713,	-- Showdown on Val
							qg = 263482,	-- Riftblade Maella
							coord = { 59.5, 22.0, VAL },
							isWeekly = true,
							groups = { i(276387) },	-- Riftstalker's Favor
						}),
						q(97081, {	-- More Disruptions: Val (Heroic)
							sourceQuest = 96714,	-- Showdown on Val (Heroic)
							qg = 263482,	-- Riftblade Maella
							coord = { 59.5, 22.0, VAL },
							isWeekly = true,
							groups = { i(276388) },	-- Riftstalker's Overflowing Favor
						}),
						q(97082, {	-- Dangerous Enemies: Val
							sourceQuest = 96713,	-- Showdown on Val
							qg = 263482,	-- Riftblade Maella
							coord = { 59.5, 22.0, VAL },
							isWeekly = true,
							groups = { i(276389) },	-- Riftstalker's Prize
						}),
						q(97083, {	-- Dangerous Enemies: Val (Heroic)
							sourceQuest = 96714,	-- Showdown on Val (Heroic)
							qg = 263482,	-- Riftblade Maella
							coord = { 59.5, 22.0, VAL },
							isWeekly = true,
							groups = { i(276390) },	-- Riftstalker's Overflowing Prize
						}),
					}),
					n(RARES, {
						groups = sharedData({ isRepeatable = true }, {
							n(262421, {	-- Atomus <Portal Master>
								coord = { 38.2, 79.4, VAL },
								questID = 95940,
								sym = {{"select","itemID",
									274831,	-- Portal Shaper's Circlet
									274839,	-- Cold-World Cover
									274847,	-- Atomus's Headcover
									274855,	-- Portal-Keeper's Helm
									274868,	-- Portal Master's Shortblade
								}},
							}),
							n(261716, {	-- Glacial Broodmother <Frost-Hive Alpha>
								coord = { 67.2, 42.4, VAL },
								questID = 95559,
								sym = {{"select","itemID",
									274833,	-- Icy Spidersilk Mantle
									274841,	-- Frigid Cavedweller's Shoulderpads
									274849,	-- Frostscale Spider's Monnion
									274857,	-- Chitinous Broodmother's Spaulders
									274861,	-- Frosty Broodmother's Fang
								}},
							}),
							n(264866, {	-- Krilkan
								coord = { 44.6, 52.8, VAL },
								questID = 96372,
								sym = {{"select","itemID",
									274835,	-- Bands of Pincher Sinew
									274843,	-- Pincher-Proof Wristguards
									274851,	-- Glittering Frostscale Wraps
									274859,	-- Klaxid Plate Vambraces
									274893,	-- Frosty Klaxid Stinger
								}},
							}),
							n(264865, {	-- Mercilus
								coord = { 49.7, 79.2, VAL },
								questID = 96371,
								sym = {{"select","itemID",
									274834,	-- Cord of Domineering Resolve
									274842,	-- Gatekeeper's Leather Waistguard
									274850,	-- Mercilus's Chain Waistguard
									274858,	-- Domanaar Battle Belt
									274867,	-- Inscribed Domanaar's Sword
								}},
							}),
							n(264869, {	-- Nelgothar <The Forgotten>
								coord = { 23.2, 41.9, VAL },
								questID = 96374,
								sym = {{"select","itemID",
									274832,	-- Fel-Tainted Trousers
									274840,	-- Pants of the Lost Legion
									274848,	-- Legguards of Fel-Corruption
									274856,	-- Felguard's Frozen Greaves
									274892,	-- Resilient Felblood Vial
								}},
							}),
							n(264868, {	-- Opprimius <Reaper of Beasts>
								coord = { 33.0, 43.0, VAL },
								questID = 96373,
								sym = {{"select","itemID",
									274829,	-- Creature Corruptor Slippers
									274837,	-- Corrupted Hide Boots
									274845,	-- Greaves of Corrupted Scale
									274853,	-- Creature Crushers
									274822,	-- Band of the Beast Reaper
									274863,	-- Cudgel of the Twisted Reaper
								}},
							}),
							n(265269, {	-- Shadowguard Destroyer
								coord = { 46.0, 64.6, VAL },
								questID = 96465,
								sym = {{"select","itemID",
									274830,	-- Ice-Glazed Gloves
									274838,	-- Gloves of the Descending Destroyer
									274846,	-- Glacier Basin Gauntlets
									274854,	-- Shadowguard Plate Gauntlets
									274865,	-- Destroyer's Drop Hammer
								}},
							}),
							n(261965, {	-- Sleet-Rune <The Void-Infused Watcher>
								coord = { 55.2, 65.6, VAL },
								questID = 95939,
								sym = {{"select","itemID",
									274828,	-- Domanaar Subjugator's Vestments
									274836,	-- Sleet-Resistant Jerkin
									274844,	-- Sleetlink Hauberk
									274852,	-- Sleetstone Chestplate
									274869,	-- Void-Iced Warglaives
								}},
							}),
							n(264870, {	-- The Horror Below <The Living Whisper>
								coord = { 35.5, 57.6, VAL },
								questID = 96375,
								sym = {{"select","itemID",
									274818,	-- Drape of Intense Darkness
									274826,	-- Coiling Smoke Chain
									274872,	-- Darkness' Horrific Barb
								}},
							}),
							n(264864, {	-- Xirah <Voracious Glutton>
								coord = { 28.6, 74.6, VAL },
								questID = 96370,
								sym = {{"select","itemID",
									274820,	-- Cloak of the Voracious Gorger
									274824,	-- Worldeater's Bone Ring
									274875,	-- Riftwalker's Lantern
								}},
							}),
						}),
					}),
					n(REWARDS, {
						i(276089),	-- Field Accolades (Normal)
						i(276090),	-- Field Accolades (Heroic)
						i(276097),	-- Lost Armaments (Low Level)
						i(276091),	-- Lost Armaments (Normal)
						i(276092),	-- Lost Armaments (Heroic)
						i(276095),	-- Imperator Pertinax (Normal)
						i(276096),	-- Imperator Pertinax (Heroic)
						i(276098),	-- Raided Items (Low Level)
					}),
					-- Elite Patrols
					n(SPECIAL, {
						n(264876),	-- Reaper Gorzok <Blackstar Legion>
						n(265447),	-- Starseeker Dreadus <Blackstar Legion>
						n(265446),	-- Vanguard Kadoxe <Blackstar Legion>
						n(265445),	-- Mender Amatory <Blackstar Legion>
					}),
					n(TREASURES, {
						o(655270, {	-- Domanaar Storage Vessel
							description = [[~L.SPAWNS_RANDOMLY_THROUGHOUT_THE_ZONE_DESCRIPTION]],
							sym = {{"select","itemID",278027},{"pop"}},	-- TODO: use source tech eventually
						}),
						o(658799, {	-- Enchanted Hilt
							description = INTERACT_WITH_THE_ENCHANTED_HILT_AT_THE_BACK_DESCRIPTION,
							coords = {
								{ 61.4, 78.8, VAL },	-- Cave
								{ 70.5, 84.3, VAL },	-- Enchanted Hilt
							},
							groups = { i(276290) },	-- Ice Guardian's Sleetblade (COSMETIC!)
						}),
					}),
					n(WORLD_QUESTS, bubbleDownFiltered({
						isWorldQuest = true,
					}, FILTERFUNC_questID, {
						q(95403, { coord = { 27.6, 75.1, VAL } }),	-- A Lingering Echo
						q(96295, {	-- A Pertinent Punishment
							coord = { 40.2, 77.5, 2618 },	-- Void Acropolis (Lower)
							cr = { 261072 },	-- Imperator Pertinax
							groups = {
								objective(2, {	-- 0/1 Imperator Pertinax slain
									provider = { "n", 261072 },	-- Imperator Pertinax <Collector of Exotic Beasts>
								}),
							},
						}),
						q(96941, {	-- A Pertinent Punishment (Heroic)
							coord = { 40.2, 77.5, 2618 },	-- Void Acropolis (Lower)
							cr = { 261072 },	-- Imperator Pertinax
							groups = {
								objective(2, {	-- 0/1 Imperator Pertinax slain
									provider = { "n", 261072 },	-- Imperator Pertinax <Collector of Exotic Beasts>
								}),
							},
						}),
						q(95394, { coord = { 38.5, 39.2, VAL } }),	-- Aberration Liberation
						q(95393, { coord = { 61.6, 78.8, VAL } }),	-- Caver Savior
						q(95397, { coord = { 47.0, 28.8, VAL } }),	-- Cold Reception
						q(95398, { coord = { 20.3, 41.7, VAL } }),	-- Dissent and Divide
						q(95815, { coord = { 34.5, 74.5, VAL } }),	-- Downhill Jam (Bonus Objective)
						q(95404, { coord = { 56.0, 49.6, VAL } }),	-- Freeze Range Eggs
						q(95402, { coord = { 41.6, 73.5, VAL } }),	-- Ignoble Gas Collector
						q(95401, { coord = { 35.8, 74.3, VAL } }),	-- Junction Dysfunction
						q(96400, {	-- Lingering Corruption
							coord = { 68.6, 22.2, 2621 },	-- Forgotten Depths
						}),
						q(96433, { coord = { 41.8, 27.0, VAL } }),	-- Not the Mama (Bonus Objective)
						q(95392, { coord = { 45.4, 52.3, VAL } }),	-- One Friend is Plenty
						q(95399, {	-- Shadowy Strategies
							coord = { 79.4, 70.6, 2618 },	-- Void Acropolis (Lower)
							groups = {
								objective(1, {	-- 0/1 Disguise applied
									provider = { "o", 639005 },	-- Veilcaster
									coord = { 49.9, 76.9, VAL },
								}),
								objective(3, {	-- 0/1 Battle Plans stolen
									provider = { "o", 638871 },	-- Battle Plans
								}),
							},
						}),
						q(95400, { coord = { 46.8, 47.5, VAL } }),	-- Solid Cold
						q(96611, { coord = { 38.8, 65.2, VAL } }),	-- Storm Mitigation (Bonus Objective)
						q(96617, { coord = { 47.8, 80.4, VAL } }),	-- Storm Mitigation (Bonus Objective)
						q(96618, { coord = { 50.9, 56.2, VAL } }),	-- Storm Mitigation (Bonus Objective)
						q(95396, { coord = { 30.8, 38.9, VAL } }),	-- Tainted Ritual
						q(95572, {	-- Thunder Pains
							coord = { 46.2, 49.5, VAL },
							groups = { ach(62842) },	-- A Celestial Pain
						}),
						q(95395, {	-- Until it is Done
							coord = { 32.3, 50.1, VAL },
							groups = {
								objective(2, {	-- 0/100% Void forces defeated
									providers = {
										{ "n", 261007 },	-- Voidspawn
										{ "n", 261082 },	-- Skittering Creep
										{ "n", 263816 },	-- Voidspawn
										{ "n", 261008 },	-- Voidwraith
										{ "n", 261164 },	-- Ceaseless Voidling
										{ "n", 263363 },	-- Voidwraith
										{ "n", 263818 },	-- Wasting Voidripper
										{ "n", 261012 },	-- Wasting Voidripper
										{ "n", 261165 },	-- Lingering Voidspawn
										{ "n", 263732 },	-- Wasting Voidripper
										{ "n", 261085 },	-- Invasive Crystalback
										{ "n", 263815 },	-- Voidwraith
									},
								}),
								ach(63349),	-- Ultradon Carnage
							},
						}),
					})),
					n(ZONE_DROPS, {
						i(276299),	-- Umbralwarden's Soul Gavel (COSMETIC!)
					}),
				},
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(VAL, {
		timeline = { ADDED_12_0_7 },
		groups = {
			n(QUESTS, {
				q(96944),	-- Completes with 'Showdown on Val' (questID 96713)
				q(97218),	-- Completes with 'Showdown on Val (Heroic)' (questID 96714) or 'Showdown on Naigtal (Heroic)' (questID 96718)
				q(96943),	-- Completes with 'Showdown on Val' (questID 96713)
				q(96788, { isWeekly = true }),	-- Killing 'Imperator Pertinax' (npcID 261072) on Heroic
			}),
		},
	}),
}));
