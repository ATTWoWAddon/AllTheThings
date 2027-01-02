---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(MAP.KALIMDOR, MAP.THOUSAND_NEEDLES, {
	lore =
		"This canyon desert gets its name from the innumerable sandstone spires that thrust up from the salt flats. Engineers have constructed bridges across the peaks of these towers, allowing travelers to cross the region without having to set foot on the ground below. The Thousand Needles is a dry and hot desert of salt. At its center is a stagnant lake ten times saltier than the ocean.\n\nResourceful goblins have discovered oil in the Scorched Basin, but they, a few scorpions, and the occasional centaur warband are the only signs of life in this parched land.",
	icon = 236848,
	groups = {
		n(ACHIEVEMENTS, {
			ach(846),	-- Explore Thousand Needles
		}),
		explorationHeader({
			exploration(480),	-- Camp E'thok
			exploration(2097),	-- Darkcloud Pinnacle
			exploration(484),	-- Freewind Post
			exploration(482),	-- Highperch
			exploration(481),	-- Splithoof Crag
			exploration(485),	-- The Great Lift
			exploration(483),	-- The Screeching Canyon
			exploration(439),	-- The Shimmering Flats
			exploration(2237),	-- Whitereach Post
			exploration(2303),	-- Windbreak Canyon
		}),
		n(FLIGHT_PATHS, {
			fp(30, {	-- Freewind Post, Thousand Needles
				crs = {
					4317,	-- Nyse <Wind Rider Master>
				},
				coord = { 45.0, 49.2, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
			}),
		}),
		n(QUESTS, {
			q(1175, {	-- A Bump in the Road
				qg = 4629,	-- Trackmaster Zherin
				coord = { 81.6, 77.9, MAP.THOUSAND_NEEDLES },
				lvl = 28,
				groups = {
					objective(1, {	-- 0/10 Saltstone Basilisk slain
						provider = { "n", 4147 },	-- Saltstone Basilisk
					}),
					objective(2, {	-- 0/10 Saltstone Crystalhide slain
						provider = { "n", 4151 },	-- Saltstone Crystalhide
					}),
					objective(3, {	-- 0/6 Saltstone Gazer slain
						provider = { "n", 4150 },	-- Saltstone Gazer
					}),
				},
			}),
			q(3842, {	-- A Short Incubation
				sourceQuest = 3841,	-- An Orphan Looking For a Home
				qg = 9238,	-- Quentin
				coord = { 78.4, 74.7, MAP.THOUSAND_NEEDLES },
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/2 Elixir of Lesser Fortitude
						cost = {{ "i", 3825, 2 }},	-- 2x Elixir of Lesser Fortitude
					}),
				},
			}),
			q(4821, {	-- Alien Egg
				qg = 10539,	-- Hagar Lightninghoof
				coord = { 44.64, 50.29, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 24,
				groups = {
					objective(1, {	-- 0/1 Alien Egg
						providers = {
							{ "i", 12467 },	-- Alien Egg
							{ "o", 175565 },	-- Alien Egg
						},
						coords = {
							{ 37.7, 56.1, MAP.THOUSAND_NEEDLES },
							{ 52.4, 55.2, MAP.THOUSAND_NEEDLES },
							{ 56.3, 50.4, MAP.THOUSAND_NEEDLES },
						},
					}),
				},
			}),
			q(5088, {	-- Arikara
				sourceQuest = 5062,	-- Sacred Fire
				qg = 4046,	-- Magatha Grimtotem
				coord = { 69.85, 30.90, MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 24,
				groups = {
					objective(1, {	-- 0/1 Arikara Serpent Skin
						providers = {
							{ "i",  12925 },	-- Arikara Serpent Skin
							{ "o", 175944 },	-- Sacred Fire of Life
							{ "i",  12785 },	-- Incendia Powder
						},
						coord = { 37.7, 56.1, MAP.THOUSAND_NEEDLES },
						cr = 10882,	-- Arikara <Vengeance>
					}),
					i(15464),	-- Brute Hammer
					i(15465),	-- Stingshot Wand
					i(15466),	-- Clink Shield
					i(270037, {	-- Smouldering Leggings
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(4881, {	-- Assassination Plot
				description = [[~L.THE_ITEM_THAT_STARTS_THIS_QUEST_IS_DROPPED_DESCRIPTION]],
				qs = 12564,	-- Assassination Note (QS!)
				coord = { 21.2, 32.0, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				cr = 10617,	-- Galak Messenger
				lvl = 23,
			}),
			q(1118, {	-- Back to Booty Bay
				sourceQuest = 1117,	-- Rumors for Kravel
				qg = 4452,	-- Kravel Koalbeard
				qi = 5826,	-- Kravel's Scheme
				coord = { 77.8, 77.2, MAP.THOUSAND_NEEDLES },
				maps = { MAP.STRANGLETHORN_VALE },
				lvl = 35,
			}),
			q(96136, {	-- Call of Air [Skyborne]
				qg = 259119,	-- Alaana Stormwalker
				coord = { 33.4, 22.4, MAP.MULGORE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = { SKYBORNE_HORDE },
				classes = { SHAMAN },
				lvl = 30,
				groups = {
					i(5178, {	-- Air Totem
						description = [[~L.YOU_MUST_KEEP_THIS_IN_YOUR_BAGS_FOREVER_DESCRIPTION]],
					}),
				},
			}),
			q(1531, {	-- Call of Air [Orgrimmar]
				qg = 5892,	-- Searn Firewarder
				coord = { 37.8, 37.4, MAP.ORGRIMMAR },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				lvl = 30,
				groups = {
					i(5178, {	-- Air Totem
						description = [[~L.YOU_MUST_KEEP_THIS_IN_YOUR_BAGS_FOREVER_DESCRIPTION]],
					}),
				},
			}),
			q(1532, {	-- Call of Air [Thunder Bluff]
				qg = 5906,	-- Xanis Flameweaver
				coord = { 25.2, 21.0, MAP.THUNDER_BLUFF },
				classes = { SHAMAN },
				races = HORDE_SHAMANS,
				lvl = 30,
				groups = {
					i(5178, {	-- Air Totem
						description = [[~L.YOU_MUST_KEEP_THIS_IN_YOUR_BAGS_FOREVER_DESCRIPTION]],
					}),
				},
			}),
			q(1114, {	-- Delivery to the Gnomes
				sourceQuest = 1112,	-- Parts for Kravel
				qg = 4452,	-- Kravel Koalbeard
				qi = 5802,	-- Delicate Car Parts
				coord = { 77.8, 77.2, MAP.THOUSAND_NEEDLES },
				lvl = 30,
			}),
			q(79360, {	-- Elemental Aid
				sourceQuests = {
					1531,	-- Call of Air [Orgrimmar]
					1532,	-- Call of Air [Thunder Bluff]
					96136,	-- Call of Air [Skyborne]
				},
				qg = 4722,	-- Rau Cliffrunner
				coord = { 46.0, 51.6, MAP.THOUSAND_NEEDLES },
				maps = { MAP.RAZORFEN_KRAUL },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_SHAMANS,
				classes = { SHAMAN },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Tattered Note
						provider = { "i", 274463 },	-- Tattered Note
						cr = 4421,	-- Charlga Razorflank <The Crone>
					}),
				},
			}),
			q(1107, {	-- Encrusted Tail Fins
				sourceQuest = 1105,	-- Hardened Shells
				qg = 4453,	-- Wizzle Brassbolts
				coord = { 78.1, 77.1, MAP.THOUSAND_NEEDLES },
				maps = { MAP.STRANGLETHORN_VALE },
				lvl = 28,
				groups = {
					objective(1, {	-- 0/10 Encrusted Tail Fin
						provider = { "i", 5796 },	-- Encrusted Tail Fin
						crs = {
							877,	-- Saltscale Forager
							879,	-- Saltscale Hunter
							873,	-- Saltscale Oracle
							875,	-- Saltscale Tide Lord
							871,	-- Saltscale Warrior
						},
					}),
				},
			}),
			q(79364, {	-- Eyes on the Sky
				sourceQuest = 79360,	-- Elemental Aid
				qg = 4722,	-- Rau Cliffrunner
				coord = { 46.0, 51.6, MAP.THOUSAND_NEEDLES },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_SHAMANS,
				classes = { SHAMAN },
				lvl = 30,
			}),
			q(5361, {	-- Family Tree
				qg = 10537,	-- Cliffwatcher Longhorn
				qi = 13507,	-- Cliffwatcher Longhorn Report
				coord = { 45.65, 50.80, MAP.THOUSAND_NEEDLES },
				maps = { MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 32,
			}),
			q(1394, {	-- Final Passage
				sourceQuest = 6628,	-- Test of Lore (6/6)
				qg = 4488,	-- Parqual Fintallas
				coord = { 57.75, 65.39, MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					i(6804),	-- Windstorm Hammer
					i(6806),	-- Dancing Flame
				},
			}),
			q(4904, {	-- Free at Last
				qg = 10646,	-- Lakota Windsong
				coord = { 38.0, 26.6, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- Escort Lakota Windsong from the Darkcloud Pinnacle
						provider = { "n", 10646 },	-- Lakota Windsong
					}),
					i(15469),	-- Windsong Cinch
					i(15468),	-- Windsong Drape
				},
			}),
			q(1120, {	-- Get the Gnomes Drunk
				sourceQuest = 1119,	-- Zanzil's Mixture and a Fool's Stout
				qg = 4452,	-- Kravel Koalbeard
				qi = 5806,	-- Fool's Stout
				coord = { 77.8, 77.2, MAP.THOUSAND_NEEDLES },
				lvl = 35,
				lockCriteria = { 1, "questID", 1121 },	-- Get the Goblins Drunk
			}),
			q(1121, {	-- Get the Goblins Drunk
				sourceQuest = 1119,	-- Zanzil's Mixture and a Fool's Stout
				qg = 4452,	-- Kravel Koalbeard
				qi = 5806,	-- Fool's Stout
				coord = { 77.8, 77.2, MAP.THOUSAND_NEEDLES },
				lvl = 35,
				lockCriteria = { 1, "questID", 1120 },	-- Get the Gnomes Drunk
			}),
			q(1950, {	-- Get the Scoop
				sourceQuest = 1949,	-- Hidden Secrets
				qg = 6548,	-- Magus Tirth
				coord = { 78.2, 75.8, MAP.THOUSAND_NEEDLES },
				classes = { MAGE },
				lvl = 30,
				groups = {
					objective(1, {	-- Secret phrase found
						provider = { "n", 6626 },	-- "Plucky" Johnson
						description = [[~L.TARGET_PLUCKY_AND_THEN_USE_BECKON_AT_HIM_DESCRIPTION]],
						coord = { 79.6, 75.6, MAP.THOUSAND_NEEDLES },
					}),
				},
			}),
			q(1178, {	-- Goblin Sponsorship (1/5)
				sourceQuest = 1176,	-- Load Lightening
				qg = 4630,	-- Pozzik
				coord = { 80.2, 75.9, MAP.THOUSAND_NEEDLES },
				maps = { MAP.THE_BARRENS },
				lvl = 29,
			}),
			q(1180, {	-- Goblin Sponsorship (2/5)
				sourceQuest = 1178,	-- Goblin Sponsorship (1/5)
				qg = 3391,	-- Gazlowe
				coord = { 62.68, 36.24, MAP.THE_BARRENS },
				maps = { MAP.STRANGLETHORN_VALE },
				lvl = 29,
			}),
			q(1181, {	-- Goblin Sponsorship (3/5)
				sourceQuest = 1180,	-- Goblin Sponsorship (2/5)
				qg = 4631,	-- Wharfmaster Lozgil
				coord = { 26.3, 73.6, MAP.STRANGLETHORN_VALE },
				lvl = 29,
			}),
			q(1182, {	-- Goblin Sponsorship (4/5)
				sourceQuest = 1181,	-- Goblin Sponsorship (3/5)
				qg = 2496,	-- Baron Revilgaz
				coord = { 27.2, 76.9, MAP.STRANGLETHORN_VALE },
				lvl = 29,
				groups = {
					objective(1, {	-- 0/1 Fuel Regulator Blueprints
						providers = {
							{ "i", 5852 },	-- Fuel Regulator Blueprints
							{ "o", 20691 },	-- Cozzle's Footlocker
							{ "i", 5851 },	-- Cozzle's Key
						},
						coord = { 43.33, 20.33, MAP.STRANGLETHORN_VALE },
					}),
					i(5851, {	-- Cozzle's Key
						coord = { 42.6, 18.6, MAP.STRANGLETHORN_VALE },
						cr = 4723,	-- Foreman Cozzle
					}),
				},
			}),
			q(1183, {	-- Goblin Sponsorship (5/5)
				sourceQuest = 1182,	-- Goblin Sponsorship (4/5)
				qg = 2496,	-- Baron Revilgaz
				qi = 5852,	-- Fuel Regulator Blueprints
				coord = { 27.2, 76.9, MAP.STRANGLETHORN_VALE },
				lvl = 29,
			}),
			q(5064, {	-- Grimtotem Spying
				sourceQuest = 4841,	-- Pacify the Centaur
				qg = 10537,	-- Cliffwatcher Longhorn
				coord = { 45.65, 50.80, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 24,
				groups = {
					objective(1, {	-- 0/1 Secret Note #1
						providers = {
							{ "i",  12765 },	-- Secret Note #1
							{ "o", 176344 },	-- Document Chest #1
						},
						coord = { 31.8, 32.4, MAP.THOUSAND_NEEDLES },
					}),
					objective(2, {	-- 0/1 Secret Note #2
						providers = {
							{ "i",  12766 },	-- Secret Note #2
							{ "o", 654507 },	-- Document Chest
						},
						coord = { 33.8, 39.9, MAP.THOUSAND_NEEDLES },
					}),
					objective(3, {	-- 0/1 Secret Note #3
						providers = {
							{ "i",  12768 },	-- Secret Note #3
							{ "o", 654508 },	-- Document Chest
						},
						coord = { 39.3, 41.4, MAP.THOUSAND_NEEDLES },
					}),
					i(15457),	-- Desert Shoulders
					i(15458),	-- Tundra Boots
					i(15459),	-- Grimtoll Wristguards
				},
			}),
			q(1105, {	-- Hardened Shells
				qg = 4453,	-- Wizzle Brassbolts
				coord = { 78.1, 77.1, MAP.THOUSAND_NEEDLES },
				lvl = 28,
				groups = {
					objective(1, {	-- 0/9 Hardened Tortoise Shell
						provider = { "i", 5795 },	-- Hardened Tortoise Shell
						crs = {
							4142,	-- Sparkleshell Tortoise
							4144,	-- Sparkleshell Borer
							4143,	-- Sparkleshell Snapper
						},
					}),
				},
			}),
			q(79366, {	-- Heed My Call
				sourceQuest = 79361,	-- Storm, Earth, and Fire
				qg = 4722,	-- Rau Cliffrunner
				qi = 268582,	-- Corrupted Totems (PQI!)
				coord = { 46.0, 51.6, MAP.THOUSAND_NEEDLES },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_SHAMANS,
				classes = { SHAMAN },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Eye of the Tempest
						provider = { "i", 212792 },	-- Eye of the Tempest
						cr = 216474,	-- Ravaging Tempest
						coord = { 54.0, 41.2, MAP.THOUSAND_NEEDLES },
					}),
				},
			}),
			q(5762, {	-- Hemet Nesingwary
				qg = 4452,	-- Kravel Koalbeard
				qi = 14542,	-- Kravel's Crate
				coord = { 77.8, 77.2, MAP.THOUSAND_NEEDLES },
				maps = { MAP.STRANGLETHORN_VALE },
				lvl = 28,
			}),
			q(4770, {	-- Homeward Bound
				qg = 10427,	-- Pao'ka Swiftmountain
				coord = { 17.8, 40.6, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- Escort Pao'ka from Highperch
						provider = { "n", 10427 },	-- Pao'ka Swiftmountain
					}),
				},
			}),
			q(5151, {	-- Hypercapacitor Gizmo
				qg = 10941,	-- Wizlo Bearingshiner
				coord = { 21.44, 32.55, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 24,
				groups = {
					objective(1, {	-- 0/1 Hypercapacitor Gizmo
						provider = { "i", 12946 },	-- Hypercapacitor Gizmo
						coord = { 22.8, 24.4, MAP.THOUSAND_NEEDLES },
						cr = 10992,	-- Enraged Panther
					}),
					i(15467),	-- Inventor's League Ring
					i(287066, {	-- Wizlo's Tuning Wrench
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(1192, {	-- Indurium Ore
				sourceQuest = 1194,	-- Rizzle's Schematics
				qg = 4630,	-- Pozzik
				coord = { 80.0, 75.8, MAP.THOUSAND_NEEDLES },
				repeatable = true,
				lvl = 29,
				groups = {
					objective(1, {	-- 0/4 Indurium Ore
						cost = {{ "i", 5833, 4 }},	-- 4x Indurium Ore
					}),
				},
			}),
			q(1190, {	-- Keeping Pace
				sourceQuest = 1137,	-- News for Frizzle
				qg = 4630,	-- Pozzik
				coord = { 80.2, 75.9, MAP.THOUSAND_NEEDLES },
				lvl = 29,
			}),
			q(1176, {	-- Load Lightening
				qg = 4630,	-- Pozzik
				coord = { 80.2, 75.9, MAP.THOUSAND_NEEDLES },
				lvl = 29,
				groups = {
					objective(1, {	-- 0/10 Hollow Vulture Bone
						provider = { "i", 5848 },	-- Hollow Vulture Bone
						crs = {
							4154,	-- Salt Flats Scavenger
							4158,	-- Salt Flats Vulture
						},
					}),
				},
			}),
			q(1106, {	-- Martek the Exiled
				sourceQuests = {
					1105,	-- Hardened Shells
					1104,	-- Salt Flat Venom
				},
				qg = 4454,	-- Fizzle Brassbolts
				qi = 5827,	-- Fizzle Brassbolts' Letter
				coord = { 78.1, 77.1, MAP.THOUSAND_NEEDLES },
				maps = { MAP.BADLANDS },
				lvl = 26,
			}),
			q(4542, {	-- Message to Freewind Post
				qg = 10079,	-- Brave Moonhorn
				qi = 11886,	-- Urgent Message
				coord = { 32.23, 22.17, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 23,
			}),
			q(4841, {	-- Pacify the Centaur
				sourceQuest = 4542,	-- Message to Freewind Post
				qg = 10537,	-- Cliffwatcher Longhorn
				coord = { 45.65, 50.80, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 23,
				groups = {
					objective(1, {	-- 0/12 Galak Scout slain
						provider = { "n", 4094 },	-- Galak Scout
					}),
					objective(2, {	-- 0/10 Galak Wrangler slain
						provider = { "n", 4093 },	-- Galak Wrangler
					}),
					objective(3, {	-- 0/6 Galak Windchaser slain
						provider = { "n", 4096 },	-- Galak Windchaser
					}),
				},
			}),
			q(1112, {	-- Parts for Kravel
				sourceQuest = 1111,	-- Wharfmaster Dizzywig
				qg = 3453,	-- Wharfmaster Dizzywig
				qi = 5800,	-- Kravel's Parts
				coord = { 63.35, 38.45, MAP.THE_BARRENS },
				lvl = 30,
			}),
			q(1148, {	-- Parts of the Swarm (1/2)
				qs = 5877,	-- Cracked Silithid Carapace (QS!)
				coord = { 70.2, 87.0, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 28,
				groups = {
					objective(1, {	-- 0/1 Silithid Heart
						provider = { "i", 5855 },	-- Silithid Heart
					}),
					objective(2, {	-- 0/5 Silithid Talon
						provider = { "i", 5854 },	-- Silithid Talon
					}),
					objective(3, {	-- 0/3 Intact Silithid Carapace
						provider = { "i", 5853 },	-- Intact Silithid Carapace
					}),
				},
			}),
			q(1184, {	-- Parts of the Swarm (2/2)
				sourceQuest = 1148,	-- Parts of the Swarm (1/2)
				qg = 3428,	-- Korran
				coord = { 51.0, 29.6, MAP.THE_BARRENS },
				maps = { MAP.ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 28,
				groups = {
					i(6737),	-- Dryleaf Pants
					i(6738),	-- Bleeding Crescent
				},
			}),
			q(4966, {	-- Protect Kanati Greycloud
				sourceQuest = 4881,	-- Assassination Plot
				qg = 10638,	-- Kanati Greycloud
				coord = { 21.27, 32.03, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 23,
				groups = {
					objective(1, {	-- Protect Kanati Greycloud
						provider = { "n", 10638 },	-- Kanati Greycloud
					}),
					i(15461),	-- Lightheel Boots
					i(15462),	-- Loamflake Bracers
					i(15463),	-- Palestrider Gloves
				},
			}),
			q(1187, {	-- Razzeric's Tweaking
				sourceQuest = 1186,	-- The Eighteenth Pilot
				qg = 4706,	-- Razzeric
				coord = { 80.3, 76.1, MAP.THOUSAND_NEEDLES },
				maps = { MAP.DUSTWALLOW_MARSH },
				lvl = 29,
				groups = {
					objective(1, {	-- 0/1 Seaforium Booster
						providers = {
							{ "i", 5862 },	-- Seaforium Booster
							{ "o", 20727 },	-- Gizmorium Shipping Crate
						},
						coord = { 54.1, 56.5, MAP.DUSTWALLOW_MARSH },
					}),
				},
			}),
			q(1122, {	-- Report Back to Fizzlebub
				sourceQuests = {
					1120,	-- Get the Gnomes Drunk
					1121,	-- Get the Goblins Drunk
				},
				qg = 4452,	-- Kravel Koalbeard
				qi = 5807,	-- Fool's Stout Report
				coord = { 77.8, 77.2, MAP.THOUSAND_NEEDLES },
				maps = { MAP.STRANGLETHORN_VALE },
				lvl = 35,
			}),
			q(1194, {	-- Rizzle's Schematics
				sourceQuest = 1190,	-- Keeping Pace
				provider = { "o", 20805 },	-- Rizzle's Unguarded Plans
				qi = 5866,	-- Sample of Indurium Ore (PQI!)
				coord = { 77.22, 77.39, MAP.THOUSAND_NEEDLES },
				lvl = 29,
			}),
			q(1110, {	-- Rocket Car Parts
				qg = 4452,	-- Kravel Koalbeard
				coord = { 77.8, 77.2, MAP.THOUSAND_NEEDLES },
				lvl = 28,
				groups = {
					objective(1, {	-- 0/30 Rocket Car Parts
						providers = {
							{ "i", 5798 },	-- Rocket Car Parts
							{ "o", 19868 },	-- Rocket Car Rubble
							{ "o", 19869 },	-- Rocket Car Rubble
							{ "o", 19870 },	-- Rocket Car Rubble
							{ "o", 19871 },	-- Rocket Car Rubble
							{ "o", 19872 },	-- Rocket Car Rubble
							{ "o", 19873 },	-- Rocket Car Rubble
						},
						coords = {
							{ 83.1, 64.7, MAP.THOUSAND_NEEDLES },
							{ 83.6, 56.2, MAP.THOUSAND_NEEDLES },
							{ 85.9, 59.6, MAP.THOUSAND_NEEDLES },
						},
					}),
				},
			}),
			q(1117, {	-- Rumors for Kravel
				sourceQuest = 1116,	-- Dream Dust in the Swamp
				qg = 773,	-- Krazek
				qi = 5804,	-- Goblin Rumors
				coord = { 27.0, 77.2, MAP.STRANGLETHORN_VALE },
				lvl = 30,
			}),
			q(5062, {	-- Sacred Fire
				sourceQuest = 4865,	-- Serpent Wild
				qg = 10428,	-- Motega Firemane
				coord = { 21.55, 32.34, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 24,
				groups = {
					objective(1, {	-- 0/10 Incendia Agave
						providers = {
							{ "i", 12732 },	-- Incendia Agave
							{ "o", 175928 },	-- Incendia Agave
						},
					}),
				},
			}),
			q(1188, {	-- Safety First (1/2)
				sourceQuest = 1187,	-- Razzeric's Tweaking
				qg = 4706,	-- Razzeric
				qi = 5862,	-- Seaforium Booster
				coord = { 80.3, 76.1, MAP.THOUSAND_NEEDLES },
				maps = { MAP.TANARIS },
				lvl = 29,
			}),
			q(1189, {	-- Safety First (2/2)
				sourceQuest = 1188,	-- Safety First (1/2)
				qg = 4708,	-- Shreev
				qi = 5865,	-- Modified Seaforium Booster
				coord = { 50.9, 27.0, MAP.TANARIS },
				lvl = 29,
				groups = {
					i(6726),	-- Razzeric's Customized Seatbelt
					i(6727),	-- Razzeric's Racing Grips
				},
			}),
			q(1104, {	-- Salt Flat Venom
				qg = 4454,	-- Fizzle Brassbolts
				coord = { 78.1, 77.1, MAP.THOUSAND_NEEDLES },
				lvl = 28,
				groups = {
					objective(1, {	-- 0/6 Salty Scorpid Venom
						provider = { "i", 5794 },	-- Salty Scorpid Venom
						crs = {
							4140,	-- Scorpid Reaver
							4139,	-- Scorpid Terror
							5937,	-- Vile Sting
						},
					}),
				},
			}),
			q(4865, {	-- Serpent Wild
				sourceQuest = 4821,	-- Alien Egg
				qg = 10539,	-- Hagar Lightninghoof
				coord = { 44.64, 50.29, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 24,
			}),
			q(98069, {	-- Stolen Freewind Supplies
				qg = 4877,	-- Jandia
				coord = { 46.0, 51.4, MAP.THOUSAND_NEEDLES },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/8 Stolen Freewind Supplies
						providers = {
							{ "i", 279383 },	-- Stolen Freewind Supplies
							{ "o", 670338 },	-- Stolen Freewind Supplies
						},
						coords = {
							{ 26.4, 52.2, MAP.THOUSAND_NEEDLES },
							{ 26.1, 56.0, MAP.THOUSAND_NEEDLES },
							{ 27.0, 55.3, MAP.THOUSAND_NEEDLES },
							{ 26.9, 47.2, MAP.THOUSAND_NEEDLES },
							{ 28.0, 50.5, MAP.THOUSAND_NEEDLES },
						},
					}),
				},
			}),
			q(98070, {	-- Stop the Screeching
				qg = 4877,	-- Jandia
				coord = { 46.0, 51.4, MAP.THOUSAND_NEEDLES },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/5 Screeching Harpy slain
						provider = { "n", 4100 },	-- Screeching Harpy
						coord = { 26.2, 52.6, MAP.THOUSAND_NEEDLES },
					}),
					objective(2, {	-- 0/5 Screeching Roguefeather slain
						provider = { "n", 4101 },	-- Screeching Roguefeather
						coord = { 26.0, 55.6, MAP.THOUSAND_NEEDLES },
					}),
					objective(3, {	-- 0/5 Screeching Windcaller slain
						provider = { "n", 4104 },	-- Screeching Windcaller
						coord = { 26.2, 52.6, MAP.THOUSAND_NEEDLES },
					}),
				},
			}),
			q(79361, {	-- Storm, Earth, and Fire
				sourceQuest = 79364,	-- Eyes on the Sky
				qg = 5905,	-- Prate Cloudseer
				qi = 274483,	-- The Walks of Shaman (PQI!)
				coord = { 53.6, 42.8, MAP.THOUSAND_NEEDLES },
				maps = { MAP.BADLANDS, MAP.SWAMP_OF_SORROWS, MAP.DESOLACE, MAP.DUSTWALLOW_MARSH },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_SHAMANS,
				classes = { SHAMAN },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/5 Twisted Fire Totem
						provider = { "i", 274044 },	-- Twisted Fire Totem
						crs = {
							2893,	-- Stonevault Bonesnapper
							2906,	-- Dustbelcher Warrior
							2701,	-- Dustbelcher Ogre
							2715,	-- Dustbelcher Brute
						},
					}),
					objective(2, {	-- 0/5 Twisted Earth Totem
						provider = { "i", 274045 },	-- Twisted Earth Totem
						crs = {
							757,	-- Lost One Fisherman
							760,	-- Lost One Muckdweller
							759,	-- Lost One Hunter
							755,	-- Lost One Mudlurker
						},
					}),
					objective(3, {	-- 0/5 Twisted Air Totem
						provider = { "i", 274047 },	-- Twisted Air Totem
						crs = {
							4656,	-- Maraudine Mauler
							4655,	-- Maraudine Wrangler
							4654,	-- Maraudine Scout
							4657,	-- Maraudine Windchaser
						},
					}),
					objective(4, {	-- 0/5 Twisted Water Totem
						provider = { "i", 274046 },	-- Twisted Water Totem
						crs = {
							4362,	-- Mirefin Coastrunner
							4359,	-- Mirefin Murloc
							4361,	-- Mirefin Muckdweller
							4360,	-- Mirefin Warrior
							4358,	-- Mirefin Puddlejumper
						},
					}),
				},
			}),
			q(1150, {	-- Test of Endurance
				sourceQuest = 1149,	-- Test of Faith
				qg = 2986,	-- Dorn Plainstalker
				coord = { 53.94, 41.49, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Grenka's Claw
						providers = {
							{ "i", 5843 },	-- Grenka's Claw
							{ "o", 20447 },	-- Harpy Foodstuffs
							{ "i", 5845 },	-- Flank of Meat
						},
						coord = { 26.0, 55.4, MAP.THOUSAND_NEEDLES },
						cr = 4490,	-- Grenka Bloodscreech
					}),
				},
			}),
			q(1149, {	-- Test of Faith
				qg = 2986,	-- Dorn Plainstalker
				coord = { 53.94, 41.49, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 25,
			}),
			q(1152, {	-- Test of Lore (1/6)
				sourceQuest = 1151,	-- Test of Strength
				qg = 2986,	-- Dorn Plainstalker
				coord = { 53.94, 41.49, MAP.THOUSAND_NEEDLES },
				maps = { MAP.STONETALON_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 25,
			}),
			q(1154, {	-- Test of Lore (2/6)
				sourceQuest = 1152,	-- Test of Lore (1/6)
				qg = 4489,	-- Braug Dimspirit
				coord = { 78.80, 45.68, MAP.STONETALON_MOUNTAINS },
				maps = { MAP.ASHENVALE },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Legacy of the Aspects
						providers = {
							{ "i", 5860 },	-- Legacy of the Aspects
							{ "o", 20725 },	-- The Legacy of the Aspects
						},
						coord = { 75.5, 74.4, MAP.ASHENVALE },
					}),
				},
			}),
			q(6627, {	-- Test of Lore (3/6)
				sourceQuest = 1154,	-- Test of Lore (2/6)
				qg = 4489,	-- Braug Dimspirit
				coord = { 78.80, 45.68, MAP.STONETALON_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- Answer Braug Dimspirit's question correctly
						description = [[~L.THE_ANSWER_IS_NELTHARION_DESCRIPTION]],
					}),
				},
			}),
			q(1159, {	-- Test of Lore (4/6)
				sourceQuest = 6627,	-- Test of Lore (3/6)
				qg = 4489,	-- Braug Dimspirit
				coord = { 78.80, 45.68, MAP.STONETALON_MOUNTAINS },
				maps = { MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 25,
			}),
			q(6628, {	-- Test of Lore (6/6)
				sourceQuest = 1160,	-- Test of Lore (5/6)
				qg = 4488,	-- Parqual Fintallas
				coord = { 57.75, 65.39, MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- Answer Parqual Fintallas' question correctly
						description = [[~L.THE_ANSWER_IS_NERZHUL_DESCRIPTION]],
					}),
				},
			}),
			q(1151, {	-- Test of Strength
				sourceQuest = 1150,	-- Test of Endurance
				qg = 2986,	-- Dorn Plainstalker
				coord = { 53.94, 41.49, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Fragments of Rok'Alim
						provider = { "i", 5844 },	-- Fragments of Rok'Alim
						cr = 4499,	-- Rok'Alim the Pounder
					}),
				},
			}),
			q(1179, {	-- The Brassbolts Brothers
				qg = 2092,	-- Pilot Longbeard
				qi = 5849,	-- Crate of Crash Helmets
				coord = { 72.4, 93.6, MAP.IRONFORGE },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(1186, {	-- The Eighteenth Pilot
				sourceQuest = 1183,	-- Goblin Sponsorship (5/5)
				qg = 4630,	-- Pozzik
				coord = { 80.2, 75.9, MAP.THOUSAND_NEEDLES },
				lvl = 29,
			}),
			q(3843, {	-- The Newest Member of the Family
				sourceQuest = 3842,	-- A Short Incubation
				qg = 9238,	-- Quentin
				qi = 11471,	-- Fragile Sprite Darter Egg
				coord = { 78.4, 74.7, MAP.THOUSAND_NEEDLES },
				maps = { MAP.THE_HINTERLANDS },
				races = ALLIANCE_ONLY,
				lvl = 38,
			}),
			q(1115, {	-- The Rumormonger
				qg = 4452,	-- Kravel Koalbeard
				coord = { 77.8, 77.2, MAP.THOUSAND_NEEDLES },
				maps = { MAP.STRANGLETHORN_VALE },
				lvl = 30,
			}),
			q(1145, {	-- The Swarm Grows (1/3)
				qg = 3428,	-- Korran
				qi = 5846,	-- Korran's Sealed Note
				coord = { 51.07, 29.62, MAP.THE_BARRENS },
				maps = { MAP.ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 29,
			}),
			q(1146, {	-- The Swarm Grows (2/3)
				sourceQuest = 1145,	-- The Swarm Grows (1/3)
				qg = 4485,	-- Belgrom Rockmaul
				qi = 5850,	-- Belgrom's Sealed Note
				coord = { 75.0, 34.2, MAP.ORGRIMMAR },
				races = HORDE_ONLY,
				lvl = 29,
			}),
			q(1147, {	-- The Swarm Grows (3/3)
				sourceQuest = 1146,	-- The Swarm Grows (2/3)
				qg = 4483,	-- Moktar Krin
				coord = { 67.60, 63.93, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 29,
				groups = {
					objective(1, {	-- 0/5 Silithid Searcher slain
						provider = { "n", 4130 },	-- Silithid Searcher
					}),
					objective(2, {	-- 0/5 Silithid Hive Drone slain
						provider = { "n", 4133 },	-- Silithid Hive Drone
					}),
					objective(3, {	-- 0/5 Silithid Invader slain
						provider = { "n", 4131 },	-- Silithid Invader
					}),
				},
			}),
			q(79442, {	-- The Tempest's Weapons
				sourceQuest = 79366,	-- Heed My Call
				qg = 4722,	-- Rau Cliffrunner
				qi = 212792,	-- Eye of the Tempest (PQI!)
				coord = { 46.0, 51.6, MAP.THOUSAND_NEEDLES },
				maps = { MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_SHAMANS,
				classes = { SHAMAN },
				lvl = 30,
				groups = {
					i(280607),	-- Lightning's Grasp
					i(280604),	-- Rage of the Storm
					i(280605),	-- Tidebringer's Claw
				},
			}),
			q(5147, {	-- Wanted - Arnak Grimtotem
				provider = { "o", 176115 },	-- Wanted Poster - Arnak Grimtotem
				coord = { 46.01, 50.86, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Arnak's Hoof
						provider = { "i", 12884 },	-- Arnak's Hoof
						coord = { 38.2, 27.0, MAP.THOUSAND_NEEDLES },
						cr = 10896,	-- Arnak Grimtotem
					}),
					i(15471),	-- Brawnhide Armor
					i(15470),	-- Plainsguard Leggings
				},
			}),
			q(1111, {	-- Wharfmaster Dizzywig
				qg = 4452,	-- Kravel Koalbeard
				qi = 5799,	-- Kravel's Parts Order
				coord = { 77.8, 77.2, MAP.THOUSAND_NEEDLES },
				lvl = 30,
			}),
			q(4767, {	-- Wind Rider
				qg = 10377,	-- Elu
				coord = { 44.84, 48.97, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 25,
				sym = {{ "select", "itemID", 4265 }},	-- Heavy Armor Kit
				groups = {
					objective(1, {	-- 0/10 Highperch Wyvern Egg
						providers = {
							{ "i", 12356 },	-- Highperch Wyvern Egg
							{ "o", 175384 },	-- Highperch Wyvern Egg
						},
						coord = { 11.7, 35.8, MAP.THOUSAND_NEEDLES },
					}),
				},
			}),
			q(79365, {	-- With Wind Beneath Your Wings
				qg = 6176,	-- Bath'rah the Windwatcher
				qi = 212982,	-- Squall-breakers Potion (PQI!)
				coord = { 80.4, 63.0, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_SHAMANS,
				classes = { SHAMAN },
				lockCriteria = { 1, "questID", 79366 },	-- Heed My Call
				isBreadcrumb = true,
				-- TODO: Wowhead Forever lists "Requires level 100" (changed from 30), yet Data for Azeroth shows Forever players completing it (seen Nov 27, 2026). Find out when Bath'rah offers it.
			}),
			q(1191, {	-- Zamek's Distraction
				description = [[~L.THIS_QUEST_IS_REPEATABLE_BUT_CAN_ONLY_BE_9D32E_DESCRIPTION]],
				altQuests = { 1190 },	-- Keeping Pace
				qg = 4709,	-- Zamek
				coord = { 79.8, 77.0, MAP.THOUSAND_NEEDLES },
				repeatable = true,
				lvl = 29,
			}),
			q(1119, {	-- Zanzil's Mixture and a Fool's Stout
				sourceQuest = 1118,	-- Back to Booty Bay
				qg = 2498,	-- Crank Fizzlebub
				qi = 5806,	-- Fool's Stout
				coord = { 27.1, 77.2, MAP.STRANGLETHORN_VALE },
				lvl = 35,
			}),
		}),
		n(RARES, {
			n(5933, {	-- Achellios the Banished
				coords = {
					{ 21.6, 33.4, MAP.THOUSAND_NEEDLES },
					{ 21.4, 37.2, MAP.THOUSAND_NEEDLES },
					{ 20.0, 39.4, MAP.THOUSAND_NEEDLES },
					{ 17.8, 36.8, MAP.THOUSAND_NEEDLES },
					{ 21.2, 41.6, MAP.THOUSAND_NEEDLES },
					{ 24.0, 43.6, MAP.THOUSAND_NEEDLES },
					{ 25.6, 41.4, MAP.THOUSAND_NEEDLES },
					{ 26.0, 39.6, MAP.THOUSAND_NEEDLES },
					{ 25.2, 36.8, MAP.THOUSAND_NEEDLES },
				},
				groups = {
					i(285191, {	-- Banished Centaur's Pauldrons
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(14427, {	-- Gibblesnik
				coords = {
					{ 51.8, 43.6, MAP.THOUSAND_NEEDLES },
					{ 55.6, 49.6, MAP.THOUSAND_NEEDLES },
					{ 59.6, 47.6, MAP.THOUSAND_NEEDLES },
					{ 60.6, 58.6, MAP.THOUSAND_NEEDLES },
				},
				groups = {
					i(285192, {	-- Kobold Firestarter
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(14426, {	-- Harb Foulmountain
				coords = {
					{ 33.0, 27.6, MAP.THOUSAND_NEEDLES },
					{ 34.8, 31.6, MAP.THOUSAND_NEEDLES },
					{ 36.6, 31.6, MAP.THOUSAND_NEEDLES },
				},
				groups = {
					i(285212, {	-- Foulmountain Family Hammer
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5934, {	-- Heartrazor
				coords = {
					{ 17.8, 40.6, MAP.THOUSAND_NEEDLES },
					{ 18.0, 42.6, MAP.THOUSAND_NEEDLES },
					{ 15.8, 41.2, MAP.THOUSAND_NEEDLES },
				},
				groups = {
					i(285190, {	-- Wyvern Heart Band
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(5935, {	-- Ironeye the Invincible
				coords = {
					{ 76.4, 60.2, MAP.THOUSAND_NEEDLES },
					{ 82.0, 58.0, MAP.THOUSAND_NEEDLES },
					{ 86.6, 70.2, MAP.THOUSAND_NEEDLES },
					{ 88.6, 73.4, MAP.THOUSAND_NEEDLES },
					{ 88.6, 78.8, MAP.THOUSAND_NEEDLES },
					{ 86.0, 80.6, MAP.THOUSAND_NEEDLES },
					{ 86.6, 76.8, MAP.THOUSAND_NEEDLES },
					{ 84.2, 72.8, MAP.THOUSAND_NEEDLES },
				},
				groups = {
					i(8223),	-- Blade of the Basilisk
				},
			}),
			n(4132, {	-- Silithid Ravager
				coords = {
					{ 68.8, 83.0, MAP.THOUSAND_NEEDLES },
					{ 72.6, 84.6, MAP.THOUSAND_NEEDLES },
					{ 69.4, 88.6, MAP.THOUSAND_NEEDLES },
					{ 65.6, 85.6, MAP.THOUSAND_NEEDLES },
				},
				groups = {
					i(285283, {	-- Serrated Axes
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
					i(8224),	-- Silithid Ripper
				},
			}),
			n(5937, {	-- Vile Sting
				coords = {
					{ 69.8, 64.6, MAP.THOUSAND_NEEDLES },
					{ 71.6, 64.4, MAP.THOUSAND_NEEDLES },
					{ 73.0, 67.8, MAP.THOUSAND_NEEDLES },
					{ 72.8, 72.0, MAP.THOUSAND_NEEDLES },
					{ 71.8, 72.4, MAP.THOUSAND_NEEDLES },
					{ 74.2, 76.8, MAP.THOUSAND_NEEDLES },
				},
				groups = {
					i(285177, {	-- Nature's Sting Legguards
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
		}),
		n(TREASURES, {
			o(19861, {	-- Henrig Lonebrow's Journal
				coord = { 30.0, 24.0, MAP.THOUSAND_NEEDLES },
				groups = {
					i(5791),	-- Henrig Lonebrow's Journal (QS!)
				},
			}),
			o(423895, {	-- Scrolls
				coord = { 34.4, 40.1, MAP.THOUSAND_NEEDLES },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(215683),	-- Geomancy: The Stone-Cold Truth
				},
			}),
		}),
		n(VENDORS, {
			n(6496, {	-- Brivelthwerp <Ice Cream Vendor>
				coord = { 77.4, 76.9, MAP.THOUSAND_NEEDLES },
				groups = {
					i(7228),	-- Tigule's Strawberry Ice Cream
				},
			}),
			n(4877, {	-- Jandia <Trade Supplies>
				coord = { 46.0, 51.6, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				groups = {
					i(5973, {	-- Pattern: Barbaric Leggings (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(4876, {	-- Jawn Highmesa <General Goods>
				coord = { 46.0, 51.4, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					3137,	-- Deadly Throwing Axe
					3108,	-- Heavy Throwing Dagger
					3107,	-- Keen Throwing Knife
					3135,	-- Sharp Throwing Axe
				}},
			}),
			n(6730, {	-- Jinky Twizzlefixxit <Engineering Supplies>
				-- NOTE: There is still a Jinky Twizzlefixxit, but she doesn't sell things anymore. New ID and everything.
				coord = { 77.7, 77.8, MAP.THOUSAND_NEEDLES },
				groups = {
					i(7560, {	-- Schematic: Gnomish Universal Remote (RECIPE!)
						isLimited = true,
					}),
					i(13309, {	-- Schematic: Lovingly Crafted Boomstick (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(6548, {	-- Magus Tirth
				coord = { 78.30, 75.70, MAP.THOUSAND_NEEDLES },
				groups = {
					i(11023),	-- Ancona Chicken (PET!)
				},
			}),
			n(4878, {	-- Montarr <Lorekeeper>
				coord = { 45.2, 50.6, MAP.THOUSAND_NEEDLES },
				groups = {
					i(6068),	-- Recipe: Shadow Oil (RECIPE!)
				},
			}),
			n(9551, {	-- Starn <Gunsmith & Bowyer>
				coord = { 45.0, 50.6, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					3024,	-- BKP 2700 "Enforcer"
					3027,	-- Heavy Recurve Bow
					2511,	-- Hunter's Boomstick
					3023,	-- Large Bore Blunderbuss
					2509,	-- Ornate Blunderbuss
					3026,	-- Reinforced Bow
				}},
				groups = {
					i(11305, {	-- Dense Shortbow
						isLimited = true,
					}),
					i(11304, {	-- Fine Longbow
						isLimited = true,
					}),
				},
			}),
			n(3053, {	-- Synge <Gun Merchant>
				coord = { 80.4, 76.9, MAP.THOUSAND_NEEDLES },
				sym = {{ "select", "itemID",
					3024,	-- BKP 2700 "Enforcer"
					3023,	-- Large Bore Blunderbuss
				}},
			}),
		}),
		n(ZONE_DROPS, {
			i(5877, {	-- Cracked Silithid Carapace
				crs = {
					4133,	-- Silithid Hive Drone
					4130,	-- Silithid Searcher
					4131,	-- Silithid Invader
					4132,	-- Silithid Ravager
				},
			}),
			i(1493, {	-- Heavy Marauder Scimitar
				coords = {
					{ 44.6, 33.6, MAP.THOUSAND_NEEDLES },
					{ 20.6, 22.2, MAP.THOUSAND_NEEDLES },
				},
				crs = {
					4099,	-- Galak Marauder
				},
			}),
			i(254000, {	-- Pattern: Earthen Leggings (RECIPE!)
				cr = 4116,	-- Gravelsnout Surveyor
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(251385, {	-- Plans: Hard Gold Cuirass (RECIPE!)
				cr = 4101,	-- Screeching Roguefeather
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(251457, {	-- Plans: Steel Spear (RECIPE!)
				cr = 4151,	-- Saltstone Crystalhide
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(250389, {	-- Recipe: Elixir of Intellect (RECIPE!)
				cr = 4095,	-- Galak Mauler
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(729, {	-- Stringy Vulture Meat
				crs = {
					4158,	-- Salt Flats Vulture
					4154,	-- Salt Flats Scavenger
				},
			}),
		}),
	},
});
