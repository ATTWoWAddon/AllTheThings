---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local NOTE_YOU_CURRENTLY_ALSO_GET_CREDIT_FOR_YOUR_DESCRIPTION = createLocalizationString({
	readable = "NOTE: You currently also get credit for YOUR character's Race when sharing a drink!",
	constant = "NOTE_YOU_CURRENTLY_ALSO_GET_CREDIT_FOR_YOUR_DESCRIPTION",
	export = true,
	text = {
		en = "NOTE: You currently also get credit for YOUR character's Race when sharing a drink!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "注意：目前分享饮品时，进度也会计入你角色所属的种族！",
		-- TODO: tw = "",
	},
});
local ON_THE_LEFT_SIDE_OF_LADY_DEATHWHISPERS_ROOM_DESCRIPTION = createLocalizationString({
	readable = "On the left side of Lady Deathwhisper's room.",
	constant = "ON_THE_LEFT_SIDE_OF_LADY_DEATHWHISPERS_ROOM_DESCRIPTION",
	export = true,
	text = {
		en = "On the left side of Lady Deathwhisper's room.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在亡语者女士房间的左侧。",
		-- TODO: tw = "",
	},
});
local ON_THE_LEFT_SIDE_OF_TENDRIS_WARPWOODS_ROOM_DESCRIPTION = createLocalizationString({
	readable = "On the left side of Tendris Warpwood's room.",
	constant = "ON_THE_LEFT_SIDE_OF_TENDRIS_WARPWOODS_ROOM_DESCRIPTION",
	export = true,
	text = {
		en = "On the left side of Tendris Warpwood's room.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在特迪斯·扭木房间的左侧。",
		-- TODO: tw = "",
	},
});
local LOCATED_TO_THE_LEFT_OF_THE_PATH_TOWARDS_DESCRIPTION = createLocalizationString({
	readable = "Located to the left of the path towards Omar the Unscarred.",
	constant = "LOCATED_TO_THE_LEFT_OF_THE_PATH_TOWARDS_DESCRIPTION",
	export = true,
	text = {
		en = "Located to the left of the path towards Omar the Unscarred.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于通往无疤者奥摩尔的道路左侧。",
		-- TODO: tw = "",
	},
});

maproot(ARCANTINA, {
	icon = [[~_.asset("Arcantina")]],
	timeline = { ADDED_12_0_1_LAUNCH },
	groups = {
		n(ACHIEVEMENTS, {
			ach(64477, { timeline = { ADDED_12_2_0 } }),	-- Bonds Forged
			ach(61083),	-- Highly Decorated
			ach(64480, { timeline = { ADDED_12_2_0 } }),	-- Last Call at the Arcantina
			ach(64479, { timeline = { ADDED_12_2_0 } }),	-- Lavishly Decorated
			ach(63619, { timeline = { ADDED_12_1_0 } }),	-- New Friends
			ach(61082),	-- Old Soldiers
			ach(61081, {	-- Share a Drink
				description = NOTE_YOU_CURRENTLY_ALSO_GET_CREDIT_FOR_YOUR_DESCRIPTION,
				cost = { { "i", 251039, 26 } },	-- 26x Toasting Brew
			}),
			ach(63620, { timeline = { ADDED_12_1_0 } }),	-- Well Decorated
		}),
		n(QUESTS, {	-- TODO: same source for all, sourceQuests = { 86903 },	-- The Arcantina
			q(92319, {	-- A Favor to Axe
				provider = { "n", 250415 },	-- Danath Trollbane
				coord = { 46.3, 56.7, ARCANTINA },
				groups = {
					o(579193, {	-- Rusty Axe
						i(254283),	-- Rusty Axe (QI!)
					}),
					--
					i(253542),	-- Scarred Orcish Spear (DECOR!)
				},
			}),
			q(92321, {	-- A Frostbitten Tally
				provider = { "n", 250402 },	-- Gidwin Goldbraids
				coords = {
					{ 37.7, 53.6, ARCANTINA },
					{ 39.0, 55.1, ARCANTINA },
					{ 43.1, 64.3, ARCANTINA },
				},
				groups = {
					o(614636, {	-- Frostbitten Tabard
						i(260227),	-- Frostbitten Tabard (QI!)
					}),
					--
					i(253598),	-- Banner of the Ebon Blade (DECOR!)
				},
			}),
			q(92327, {	-- A Generational Moment
				provider = { "n", 250413 },	-- Lord Darius Crowley
				coords = {
					{ 48.5, 71.4, ARCANTINA },
					{ 52.1, 53.8, ARCANTINA },
				},
				groups = {
					o(572039, {	-- Clefthoof Hide
						coord = { 31.9, 34.6, BURNING_STEPPES },
						groups = { i(250882) },	-- Clefthoof Hide
					}),
					o(572038, {	-- Dried Roses
						coord = { 55.3, 52.8, RUINS_OF_GILNEAS },
						groups = { i(250881) },	-- Dried Roses
					}),
					--
					i(253543),	-- Clefthoof Hide Rug (DECOR!)
					i(253174),	-- Dried Gilnean Roses (DECOR!)
				},
			}),
			q(92325, {	-- Crumbling Legacy
				provider = { "n", 250410 },	-- Gorgonna
				coord = { 68.2, 58.5, ARCANTINA },
				groups = {
					o(617232, {	-- Forgotten Practice Equipment
						coord = { 53.1, 33.5, NAGRAND },
						groups = { i(262911) },	-- Practice Axe (QI!)
					}),
					o(572035, {	-- Weathered Tome
						coord = { 56.3, 34.3, NAGRAND },
						groups = { i(250878) },	-- Weathered Tome (QI!)
					}),
					--
					i(253544),	-- Weathered History of the Warchiefs (DECOR!)
				},
			}),
			q(95780, {	-- Hope for the Orphans
				qg = 259335,	-- Vanessa VanCleef
				coord = { 60.2, 50.1, ARCANTINA },
				timeline = { ADDED_12_1_0 },
				groups = { i(278038) },	-- Arathor Toy Sword (DECOR!)
			}),
			q(95779, {	-- Moments in a Mug
				qg = 259343,	-- Chen Stormstout
				coord = { 43.2, 61.5, ARCANTINA },
				timeline = { ADDED_12_1_0 },
				groups = {
					o_repeated({
						i(275038),	-- Stormstout Ingredients (QI!)
						o(667558),	-- Ingredients
						o(654975),	-- Ingredients
						o(667556),	-- Grain
					}),
					--
					i(278694),	-- Stormstout Hanging Lantern (DECOR!)
				},
			}),
			q(92320, {	-- Still Behind Enemy Portals
				provider = { "n", 250401 },	-- Marius Felbane
				coord = { 59.0, 78.0, ARCANTINA },
				maps = { 2558 },	-- Derelict Legion Vessel
				groups = { i(253178) },	-- Inactive Filigree Moon Lamp (DECOR!)
			}),
			q(92326, {	-- The Fragrance of the Dunes
				provider = { "n", 250411 },	-- Nisha
				coord = { 45.0, 81.4, ARCANTINA },
				groups = {
					i(257758),	-- Empty Pouch (PQI!)
					i(257757, {	-- Sack of Fragrant Sands (QI!)
						cost = {
							{ "i", 257756, 20 },	-- 20x Handful of Sand
							{ "i", 257758, 1 },	-- 1x Empty Pouch
						},
					}),
					o(607115, {	-- Loosened Sand
						coords = {
							{ 43.0, 50.9, VOLDUN },
							{ 43.2, 51.5, VOLDUN },
							{ 43.3, 50.0, VOLDUN },
							{ 43.6, 52.6, VOLDUN },
							{ 43.8, 51.6, VOLDUN },
							{ 44.0, 50.0, VOLDUN },
							{ 44.0, 50.8, VOLDUN },
							{ 44.6, 50.2, VOLDUN },
							{ 45.2, 51.9, VOLDUN },
							{ 45.4, 50.9, VOLDUN },
						},
						groups = { i(257756) },	-- Handful of Sand (QI!)
					}),
					--
					i(253179),	-- Ornamental Proudmoore Anchor (DECOR!)
					i(253700),	-- Sandy Vulpera Banner (DECOR!)
				},
			}),
			q(92322, {	-- Timear Foresees a Proof of Demise!
				provider = { "n", 264499 },	-- Archmage Lan'dalock
				coord = { 30.0, 19.3, ARCANTINA },
				groups = {
					i(255685),	-- Lan'dalock's Pocket Watch (QI!)
					o(572032, {	-- Ancient Zandalari Scroll
						i(250875),	-- Ancient Zandalari Scroll
					}),
					--
					i(253176),	-- Ancient Zandalari Ritual Scroll (DECOR!)
				},
			}),
			q(92324, {	-- Uncrowned's Cold Case
				provider = { "n", 250408 },	-- Kelsey Steelspark
				coord = { 78.7, 60.0, ARCANTINA },
				groups = {
					o(584750, {	-- Lost Page from Nostro's Compendium
						i(255681),	-- Lost Page from Nostro's Compendium (QI!)
					}),
					--
					i(253177),	-- Pylon Fragment (DECOR!)
				},
			}),
			q(92323, {	-- Where the Fire Once Burned
				provider = { "n", 250405 },	-- Thisalee Crow
				coord = { 76.4, 39.4, ARCANTINA },
				groups = {
					o(617884, {	-- Lucifern
						i(263872),	-- Lucifern (QI!)
					}),
					--
					i(253175),	-- Hyjal Climbing Vine (DECOR!)
				},
			}),
			h(q(90718, {	-- Request of the Arcantina
				sourceQuests = {
					92520,	-- Wake of the Darkwell
					92319,	-- A Favor to Axe
				},
				qg = 240265,	-- Chief Telemancer Oculeth
				coord = { 47.4, 69.6, MAP.MIDNIGHT.SILVERMOON_CITY },
				groups = { i(260165) },	-- Request for Reagents (PQI!)
			})),
		}),
		n(TREASURES, {	-- "Optional" Objects to loot while on or after completing Quests to get the Cost items for 'Highly Decorated'
			o(613535, {	-- Dark Evil Corrupted Chest of Tormented Darkness
				sourceQuest = 92320,	-- Still Behind Enemy Portals
				coords = {
					{ 49.9, 53.7, 2557 },	-- Derelict Legion Vessel
					{ 50.1, 53.8, BROKEN_SHORE },
				},
				groups = { i(250874) },	-- Corrupted Lantern
			}),
			o(572030, {	-- Ebon Banner
				sourceQuest = 92321,	-- A Frostbitten Tally
				description = ON_THE_LEFT_SIDE_OF_LADY_DEATHWHISPERS_ROOM_DESCRIPTION,
				maps = { 186 },	-- Icecrown Citadel
				groups = { i(250873) },	-- Ebon Banner
			}),
			o(572033, {	-- Evergreen Vine
				sourceQuest = 92323,	-- Where the Fire Once Burned
				maps = { FIRELANDS },
				groups = { i(250876) },	-- Evergreen Vine
			}),
			o(572036, {	-- Heavy Anchor
				sourceQuest = 92326,	-- The Fragrance of the Dunes
				coord = { 35.9, 36.1, VOLDUN },
				groups = { i(250879) },	-- Heavy Anchor
			}),
			o(572034, {	-- Pylon Fragment
				sourceQuest = 92324,	-- Uncrowned's Cold Case
				description = ON_THE_LEFT_SIDE_OF_TENDRIS_WARPWOODS_ROOM_DESCRIPTION,
				maps = { DIRE_MAUL_CAPITAL_GARDENS },
				groups = { i(250877) },	-- Pylon Fragment
			}),
			o(572037, {	-- Sandy Tapestry
				sourceQuest = 92326,	-- The Fragrance of the Dunes
				coord = { 58.6, 50.3, VOLDUN },
				groups = { i(250880) },	-- Sandy Tapestry
			}),
			o(572029, {	-- Scarred Spear
				sourceQuest = 92319,	-- A Favor to Axe
				description = LOCATED_TO_THE_LEFT_OF_THE_PATH_TOWARDS_DESCRIPTION,
				maps = { HELLFIRE_CITADEL_RAMPARTS },
				groups = { i(250872) },	-- Scarred Spear
			}),
			o(654977, {	-- Stormstout Brewery Lantern
				sourceQuest = 95779,	-- Moments in a Mug
				maps = { 441 },	-- Stormstout Brewery, Stormstout Brewhall
				timeline = { ADDED_12_1_0 },
				groups = { i(275047) },	-- Stormstout Brewery Lantern
			}),
			o(655007, {	-- Wooden Toy Sword
				coord = { 74.2, 53.0, SHATTRATH_CITY },
				sourceQuest = 95780,	-- Hope for the Orphans
				timeline = { ADDED_12_1_0 },
				groups = { i(275054) },	-- Wooden Toy Sword
			}),
		}),
		n(TREASURES, {	-- Highly Decorated placement Objects
			o(572450, {	-- Ancient Zandalari Scroll
				questID = 92378,
				cost = { { "i", 250875, 1 } },	-- Ancient Zandalari Scroll
				coord = { 25.8, 43.4, ARCANTINA },
			}),
			o(572458, {	-- Clefthoof Hide
				questID = 92385,
				cost = { { "i", 250882, 1 } },	-- Clefthoof Hide
				coord = { 37.0, 53.0, ARCANTINA },
			}),
			o(572449, {	-- Corrupted Lantern
				questID = 92377,
				cost = { { "i", 250874, 1 } },	-- Corrupted Lantern
				coord = { 75.3, 38.9, ARCANTINA },
			}),
			o(572457, {	-- Dried Roses
				questID = 92384,
				cost = { { "i", 250881, 1 } },	-- Dried Roses
				coord = { 41.7, 48.1, ARCANTINA },
			}),
			o(572448, {	-- Ebon Banner
				questID = 92376,
				cost = { { "i", 250873, 1 } },	-- Ebon Banner
				coord = { 39.8, 49.7, ARCANTINA },
			}),
			o(572451, {	-- Evergreen Vine
				questID = 92379,
				cost = { { "i", 250876, 1 } },	-- Evergreen Vine
				coord = { 37.2, 29.5, ARCANTINA },
			}),
			o(572455, {	-- Heavy Anchor
				questID = 92382,
				cost = { { "i", 250879, 1 } },	-- Heavy Anchor
				coord = { 38.1, 73.9, ARCANTINA },
			}),
			o(572453, {	-- Pylon Fragment
				questID = 92380,
				cost = { { "i", 250877, 1 } },	-- Pylon Fragment
				coord = { 23.9, 22.0, ARCANTINA },
			}),
			o(572456, {	-- Sandy Tapestry
				questID = 92383,
				cost = { { "i", 250880, 1 } },	-- Sandy Tapestry
				coord = { 45.9, 82.4, ARCANTINA },
			}),
			o(572446, {	-- Scarred Spear
				questID = 92375,
				cost = { { "i", 250872, 1 } },	-- Scarred Spear
				coord = { 67.0, 52.8, ARCANTINA },
			}),
			o(654980, {	-- Stormstout Brewery Lantern
				questID = 95782,
				cost = { { "i", 275047, 1 } },	-- Stormstout Brewery Lantern
				coord = { 63.6, 45.0, ARCANTINA },
				timeline = { ADDED_12_1_0 },
			}),
			o(572454, {	-- Weathered Tome
				questID = 92381,
				cost = { { "i", 250878, 1 } },	-- Weathered Tome
				coord = { 62.1, 42.6, ARCANTINA },
			}),
			o(655006, {	-- Wooden Toy Sword
				questID = 95783,
				cost = { { "i", 275054, 1 } },	-- Wooden Toy Sword
				coord = { 56.5, 60.2, ARCANTINA },
				timeline = { ADDED_12_1_0 },
			}),
		}),
		n(TREASURES, bubbleDownFiltered({
			isDaily = true,
			timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_1_0, ADDED_12_1_5 },
		},FILTERFUNC_questID,{
			o_repeated({	-- Giant Growth Potion
				i(6662),	-- Elixir of Giant Growth
				o(571494, {	-- Giant Growth Potion
					coord = { 45.0, 60.5, ARCANTINA },
					questID = 92349,
				}),
				o(571554, {	-- Giant Growth Potion
					coord = { 28.4, 39.5, ARCANTINA },
					questID = 92350,
				}),
				o(571555, {	-- Giant Growth Potion
					coord = { 18.4, 44.1, ARCANTINA },
					questID = 92351,
				}),
			}),
			o_repeated({	-- Inky Black Potion
				i(124640),	-- Inky Black Potion
				o(571493, {	-- Inky Black Potion
					coord = { 61.4, 58.1, ARCANTINA },
					questID = 92352,
				}),
				o(571556, {	-- Inky Black Potion
					coord = { 39.4, 81.1, ARCANTINA },
					questID = 92353,
				}),
				o(571557, {	-- Inky Black Potion
					coord = { 36.7, 54.8, ARCANTINA },
					questID = 92354,
				}),
			}),
			o_repeated({	-- Pygmy Oil
				i(40195),	-- Pygmy Oil
				o(571496, {	-- Pygmy Oil
					coord = { 61.9, 51.1, ARCANTINA },
					questID = 92355,
				}),
				o(571558, {	-- Pygmy Oil
					coord = { 34.2, 13.5, ARCANTINA },
					questID = 92356,
				}),
				o(571559, {	-- Pygmy Oil
					coord = { 74.8, 61.9, ARCANTINA },
					questID = 92357,
				}),
			}),
			o_repeated({	-- Reflecting Prism
				i(112384),	-- Reflecting Prism
				o(571497, {	-- Reflecting Prism
					coord = { 54.3, 44.1, ARCANTINA },
					questID = 92358,
				}),
				o(571560, {	-- Reflecting Prism
					coord = { 42.2, 42.4, ARCANTINA },
					questID = 92359,
				}),
				o(571561, {	-- Reflecting Prism
					coord = { 78.7, 45.9, ARCANTINA },
					questID = 92360,
				}),
			}),
			o_repeated({	-- Savory Deviate Delight
				i(6657),	-- Savory Deviate Delight
				o(571495, {	-- Savory Deviate Delight
					coord = { 55.8, 71.1, ARCANTINA },
					questID = 92361,
				}),
				o(571562, {	-- Savory Deviate Delight
					coord = { 35.3, 30.1, ARCANTINA },
					questID = 92362,
				}),
				o(571563, {	-- Savory Deviate Delight
					coord = { 68.0, 52.2, ARCANTINA },
					questID = 92363,
				}),
			}),
		})),
		n(VENDORS, {
			n(229333, {	-- Ari
				coord = { 36.1, 21.6, ARCANTINA },
				timeline = { REMOVED_12_1_0, ADDED_12_1_5 },
				groups = {
					i(234526),	-- Archivist's Codex
					i(267650),	-- Blood Knight Training Manual
					i(267628),	-- Historian's Tome
					i(234527),	-- Sacredite's Ledger
					i(267652),	-- Silver Hand Squire's Libram
				},
			}),
			n(250495, {	-- Bartender Bob
				coord = { 62.4, 66.9, ARCANTINA },
				groups = {
					i(267624),	-- Bamboo Tray
					i(268110),	-- Cheese Tray
					i(267627),	-- Decorative Tavern Cheese
					i(2460),	-- Elixir of Tongues
					i(268025),	-- Heavy Stein
					i(267615),	-- Imperial Mug
					i(268115),	-- Overbaked Donut
					i(268053),	-- Rugged Cup
					i(267618),	-- Rusty Receptacle
					i(267486),	-- Simple Cup
					i(267619),	-- Sipping Glass
					i(267617),	-- Sophisticated Goblet
					i(267626),	-- Stale Tavern Bread
					i(267379),	-- Tavern Mug
					i(251039),	-- Toasting Brew
				},
			}),
			n(259849, {	-- Janky <Candle Merchant>
				coord = { 19.7, 48.2, ARCANTINA },
				timeline = { REMOVED_12_1_0, ADDED_12_1_5 },
				groups = {
					i(268112),	-- Argunite Beacon
					i(268111),	-- Arkonite Beacon
					i(268085),	-- Hand Torch
					i(216708);	-- Holy Candle
					i(267625),	-- Lit Candle
					i(267623),	-- Simple Torch
					i(268068),	-- Sturdy Torch
					i(268116),	-- Twin-Flame Holder
				},
			}),
			n(252873, {	-- Morta Gage <Decor Specialist>
				coord = { 42.0, 50.1, ARCANTINA },
				groups = {
					i(253176, {	-- Ancient Zandalari Ritual Scroll (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 150 } },
					}),
					i(278038, {	-- Arathor Toy Sword (DECOR!)
						timeline = { ADDED_12_1_0 },
						cost = { { "c", VOIDLIGHT_MARL, 150 } },
					}),
					i(253598, {	-- Banner of the Ebon Blade (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 500 } },
					}),
					i(269316, {	-- Bartender Bob's "No Weapons Allowed" Rack (DECOR!)
						sourceAchievement = 61083,	-- Highly Decorated
						timeline = { ADDED_12_0_7 },
					}),
					i(253543, {	-- Clefthoof Hide Rug (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 150 } },
					}),
					i(253174, {	-- Dried Gilnean Roses (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 150 } },
					}),
					i(253175, {	-- Hyjal Climbing Vine (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 250 } },
					}),
					i(253178, {	-- Inactive Filigree Moon Lamp (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 150 } },
					}),
					i(253179, {	-- Ornamental Proudmoore Anchor (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 250 } },
					}),
					i(253177, {	-- Pylon Fragment (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 250 } },
					}),
					i(253700, {	-- Sandy Vulpera Banner (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 250 } },
					}),
					i(253542, {	-- Scarred Orcish Spear (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 150 } },
					}),
					i(278694, {	-- Stormstout Hanging Lantern (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 250 } },
						timeline = { ADDED_12_1_0 },
					}),
					i(253544, {	-- Weathered History of the Warchiefs (DECOR!)
						cost = { { "c", VOIDLIGHT_MARL, 150 } },
					}),
				},
			}),
		}),
	},
})
