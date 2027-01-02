---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local FRIENDLY_IS_THE_HIGHEST_YOU_CAN_CURRENTLY_REACH_DESCRIPTION = createLocalizationString({
	readable = "Friendly is the highest you can currently reach with the Bolder'ok Clan: every Rivergla...",
	constant = "FRIENDLY_IS_THE_HIGHEST_YOU_CAN_CURRENTLY_REACH_DESCRIPTION",
	export = true,
	text = {
		en = "Friendly is the highest you can currently reach with the Bolder'ok Clan: every Riverglades quest together only gets you partway into Friendly.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "目前你在博尔德洛克氏族能达到的最高声望是友善：把河岸林地的所有任务全部做完，也只能让你在友善声望中前进一小段。",
		-- TODO: tw = "",
	},
});

maproot(MAP.EASTERN_KINGDOMS, MAP.RIVERGLADES, {
	lore = "A sprawling landscape in the Eastern Kingdom which shifts from lush hillsides to ruined keeps of old.",
	timeline = { TIMELINE.ADDED_1_60_1 },
	icon = 1032150,
	groups = {
		n(ACHIEVEMENTS, {
			ach(62354),	-- Explore Riverglades
		}),
		explorationHeader({
			exploration(16726),	-- Bolder'ok
			exploration(16737),	-- Bristle Hills
			exploration(16734),	-- Elbrim's Farm
			exploration(16724),	-- Farholde Keep
			exploration(17780),	-- Krol'dok Stronghold
			exploration(16735),	-- Meadowsbrook
			exploration(16727),	-- Powderfuse Port
			exploration(16743),	-- Rog'mar
			exploration(16723),	-- Sunnyglade
			exploration(16729),	-- Terral's Watch
			exploration(16736),	-- Turner's Logging Camp
			exploration(16685),	-- Twilight's Shroud
			exploration(16725),	-- Wheeler's Grange
			exploration(16731),	-- Windstead
		}),
		n(FACTIONS, {
			faction(2782, {	-- Bolder'ok Clan
				icon = 237277,	-- Bolder'ok Loincloth
				description = FRIENDLY_IS_THE_HIGHEST_YOU_CAN_CURRENTLY_REACH_DESCRIPTION,
				minReputation = { 2782, FRIENDLY },	-- Bolder'ok Clan, Friendly
				races = HORDE_ONLY,
			}),
			faction(2826, {	-- Brotherhood of the Horse
				races = ALLIANCE_ONLY,
			}),
			faction(2827, {	-- Powderfuse
				icon = 133784,
			}),
		}),
		n(FLIGHT_PATHS, {
			fp(3276, {	-- Farholde Keep, Riverglades
				cr = 257087,	-- Gretchen Mayberry <Gryphon Master>
				coord = { 60.6, 81.6, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
			}),
			fp(3203, {	-- Rog'mar, Riverglades
				cr = 255993,	-- Grakna <Wind Rider Master>
				coord = { 59.4, 45.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
			}),
		}),
		n(PROFESSIONS, {
			n(260562, {	-- Melbin Powderfuse <Master Goblin Engineer>
				coord = { 77.8, 50.8, MAP.RIVERGLADES },
				sym = {
					SymSelector.select("ENGINEERING_GOBLIN_ENGINEERING"),
					{"pop"},
				},
			}),
			prof(BLACKSMITHING, {
				n(259250, {	-- Alphonse Dumas <Journeyman Blacksmith>
					coord = { 64.4, 82.0, MAP.RIVERGLADES },
					sym = {
						SymSelector.select("BLACKSMITHING_APPRENTICE"),
						{"pop"},
					},
				}),
				n(256658, {	-- Gur'dok <Journeyman Blacksmith>
					coord = { 60.0, 46.2, MAP.RIVERGLADES },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("BLACKSMITHING_APPRENTICE"),
						{"pop"},
					},
				}),
			}),
			prof(COOKING, {
				n(256655, {	-- Gorg <Cook>
					coord = { 58.6, 44.4, MAP.RIVERGLADES },
					races = HORDE_ONLY,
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
				n(259287, {	-- Melanie Sable <Expert Enchanter>
					coord = { 66.2, 83.2, MAP.RIVERGLADES },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ENCHANTING_EXPERT"),
						{"pop"},
					},
				}),
			}),
			prof(FISHING, {
				n(260558, {	-- Krix <Superior Fisherman>
					coord = { 79.2, 54.8, MAP.RIVERGLADES },
					sym = {
						SymSelector.select("FISHING_APPRENTICE"),
						SymSelector.select("FISHING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(MINING, {
				n(255891, {	-- Grungle <Miner>
					coord = { 77.6, 51.8, MAP.RIVERGLADES },
					sym = {
						SymSelector.select("MINING_APPRENTICE"),
						SymSelector.select("MINING_JOURNEYMAN"),
						SymSelector.select("MINING_EXPERT"),
						SymSelector.select("MINING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
		}),
		n(QUESTS, {
			q(95123, {	-- A Blast Ye Scurvy Dogs!
				sourceQuest = 95119,	-- Unfriendly Competition
				qg = 259961,	-- Wharfmaster Whizzbuzz
				coord = { 79.4, 52.6, MAP.RIVERGLADES },
				lvl = 38,
				groups = {
					objective(1, {	-- 0/5 Eastsea Powder Keg
						providers = {
							{ "i", 268346 },	-- Eastsea Powder Keg
							{ "o", 629451 },	-- Powder Keg
						},
						coords = {
							{ 77.7, 31.9, MAP.RIVERGLADES },
							{ 77.7, 33.7, MAP.RIVERGLADES },
							{ 78.2, 37.3, MAP.RIVERGLADES },
							{ 78.3, 34.8, MAP.RIVERGLADES },
							{ 78.5, 36.0, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(94734, {	-- A Boar's Delight
				sourceQuest = 94733,	-- Our Ogre Friend
				qg = 257058,	-- Gobam
				coord = { 66.8, 17.2, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Sweetberry
						providers = {
							{ "i", 265808 },	-- Sweetberry
							{ "o", 620424 },	-- Freshly Picked Berries
						},
						coords = {
							{ 78.4, 37.0, MAP.RIVERGLADES },
							{ 78.7, 31.0, MAP.RIVERGLADES },
							{ 78.9, 36.4, MAP.RIVERGLADES },
							{ 79.1, 38.1, MAP.RIVERGLADES },
							{ 80.0, 37.4, MAP.RIVERGLADES },
						},
					}),
					objective(2, {	-- 0/12 Riverweed
						providers = {
							{ "i", 265806 },	-- Riverweed
							{ "o", 620422 },	-- Riverweed
						},
						coords = {
							{ 41.8, 65.3, MAP.RIVERGLADES },
							{ 42.3, 67.0, MAP.RIVERGLADES },
							{ 42.6, 59.7, MAP.RIVERGLADES },
							{ 42.9, 63.5, MAP.RIVERGLADES },
							{ 43.3, 56.4, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(95983, {	-- A Feast for Buzzards [A]
				qg = 263316,	-- Picked Carcass
				qi = 271777,	-- Gnawed Skull (PQI!)
				coord = { 61.6, 58.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(96103, {	-- A Feast for Buzzards [H]
				qg = 263316,	-- Picked Carcass
				qi = 271777,	-- Gnawed Skull (PQI!)
				coord = { 61.5, 58.7, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94928, {	-- A Few Furs for Friz
				sourceQuest = 94925,	-- A Fur Trade
				qg = 259352,	-- Watcher Cornelius
				qi = 267263,	-- Bundle of Lion Pelts (PQI!)
				coord = { 59.5, 63.9, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(94925, {	-- A Fur Trade
				qg = 259352,	-- Watcher Cornelius
				coord = { 59.5, 63.9, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Prized Lion Hide
						provider = { "i", 266888 },	-- Prized Lion Hide
						crs = {
							259054,	-- Wildplains Patriarch
							259055,	-- Wildplains Huntress
						},
					}),
				},
			}),
			q(94480, {	-- A Gift From Our Enemies
				qg = 256418,	-- Krom'rosh
				qi = 265065,	-- Stolen Feed (PQI!)
				coord = { 59.4, 45.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(96109, {	-- A Hunter's Quiver
				sourceQuest = 96108,	-- Poison Tips
				qg = 258031,	-- Neza Bloodsnout
				coord = { 60.4, 47.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/6 Prized Lion Hide
						provider = { "i", 266888 },	-- Prized Lion Hide
						crs = {
							259054,	-- Wildplains Patriarch
							259055,	-- Wildplains Huntress
						},
					}),
					i(274926),	-- Matriarch Quiver
				},
			}),
			q(93786, {	-- A Message in Blood
				qg = 256418,	-- Krom'rosh
				coord = { 59.4, 45.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/12 Meadowsbrook Farmhand slain
						provider = { "n", 256383 },	-- Meadowsbrook Farmhand
					}),
				},
			}),
			q(96015, {	-- A Miner Problem
				qg = 258023,	-- Sergeant Riftan
				coord = { 30.7, 49.1, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/5 Ogre Miner
						provider = { "n", 260995 },	-- Ogre Miner
					}),
					objective(2, {	-- 0/5 Twilight Subjugator slain
						provider = { "n", 260996 },	-- Twilight Subjugator
					}),
					i(275028),	-- Twilight Mine Light
				},
			}),
			q(94481, {	-- A Serving of Strength
				sourceQuest = 94480,	-- A Gift From Our Enemies
				qg = 256655,	-- Gorg <Cook>
				qi = 265066,	-- Hearty Stew (PQI!)
				coord = { 58.6, 44.5, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Rog'mar Trainee fed
						provider = { "n", 256749 },	-- Rog'mar Trainee fed
					}),
				},
			}),
			q(94907, {	-- A Small Favor
				qg = 257591,	-- Ashe Amberhall
				qi = 268646,	-- Amberhall's Soulstone (PQI!)
				coord = { 66.6, 81.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Twilight Thrall
						provider = { "n", 258652 },	-- Twilight Thrall
					}),
				},
			}),
			q(95121, {	-- A Taste of the Sea
				qg = 259962,	-- Fimbo Greasemitz
				coord = { 78.8, 54.2, MAP.RIVERGLADES },
				lvl = 36,
				groups = {
					objective(1, {	-- 0/12 Saltwater Murloc Eye
						provider = { "i", 268344 },	-- Saltwater Murloc Eye
						crs = {
							255903,	-- Murloc Hunter
							255898,	-- Murloc Oracle
							255900,	-- Murloc Raider
							255904,	-- Murloc Tidebringer
							255899,	-- Murloc Tideskimmer
							256801,	-- Murloc Warrior
						},
					}),
					objective(2, {	-- 0/6 Sand Crawler Meat
						provider = { "i", 268345 },	-- Sand Crawler Meat
						crs = {
							255901,	-- Sand Crawler
							256807,	-- Shore Crawler
						},
					}),
					i(274972),	-- Recipe: Briny Seafood Stew
				},
			}),
			q(94737, {	-- A Treat for a Friend
				sourceQuest = 94734,	-- A Boar's Delight
				qg = 257058,	-- Gobam
				qi = 265810,	-- Treat for Snufflesnout (PQI!)
				coord = { 66.8, 17.2, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(95642, {	-- Abominable Magics
				qg = 256831,	-- Apprentice Claire
				coord = { 47.6, 47.2, MAP.RIVERGLADES },
				qi = 269990,	-- Crystal Catalyst (PQI!)
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/25 Crystal Catalyst filled
						crs = {
							261711,	-- Empowered Brute
							262006,	-- Twilight Ritual Circle
							262169,	-- Twilight Ritualist
						},
					}),
				},
			}),
			q(95124, {	-- Admiral Lamora
				sourceQuests = {
					95122,	-- Unchecked Expansion
					95123,	-- A Blast Ye Scurvy Dogs!
				},
				qg = 259961,	-- Wharfmaster Whizzbuzz
				coord = { 79.4, 52.6, MAP.RIVERGLADES },
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Admiral Lamora slain
						cr = 257861,	-- Admiral Lamora
					}),
					objective(2, {	-- 0/1 Lamora's Loot
						providers = {
							{ "i", 268506 },	-- Lamora's Loot
							{ "i", 268520 },	-- Lamora's Key
							{ "o", 629472 },	-- Admiral's Treasure Chest
						},
						coords = {
							{ 90.5, 29.2, MAP.RIVERGLADES },
							{ 90.5, 29.5, MAP.RIVERGLADES },
						},
						cr = 257861,	-- Admiral Lamora
					}),
				},
			}),
			q(94858, {	-- All That's Left
				sourceQuest = 94829,	-- What We Lost
				qg = 258697,	-- Farmer Elbrim
				coord = { 52.8, 42.4, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Discarded Doll
						providers = {
							{ "i", 266251 },	-- Discarded Doll
							{ "o", 622001 },	-- Discarded Doll
						},
						coord = { 53.7, 44.8, MAP.RIVERGLADES },
					}),
					objective(2, {	-- 0/1 Damaged Locket
						provider = { "i", 266252 },	-- Damaged Locket
						cr = 259258,	-- Converted Farmer
					}),
				},
			}),
			q(95327, {	-- All's Well That Ends Well
				sourceQuest = 95326,	-- The Big Payback
				qg = 3945,	-- Caravaneer Ruzzgot
				qi = 268810,	-- Ruzzgot's Shipment (PQI!)
				coord = { 27.4, 74.1, MAP.STRANGLETHORN_VALE },
				lvl = 36,
			}),
			q(96126, {	-- An Ogre's Captive
				qg = 259057,	-- Dunston Willis
				coord = { 68.7, 12.6, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Gronok's Key
						provider = { "i", 272190 },	-- Gronok's Key
						cr = 263749,	-- Gronok the Butcher
					}),
				},
			}),
			q(94884, {	-- An Unsettling Discovery
				qg = 256831,	-- Apprentice Claire
				coord = { 47.6, 47.2, MAP.RIVERGLADES },
				qi = 266426,	-- Filled Crystal Catalyst (PQI!)
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95561, {	-- Apple of My Eye
				qg = 263089,	-- Tessa Dawnbright
				coord = { 63.8, 82.2, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				sym = {{ "select", "itemID", 4539 }},	-- Goldenbark Apple
				groups = {
					objective(1, {	-- 0/6 Fresh Apple
						providers = {
							{ "i", 271431 },	-- Fresh Apple
							{ "o", 645233 },	-- Fresh Apple
						},
						coords = {
							{ 61.1, 86.1, MAP.RIVERGLADES },
							{ 61.3, 83.3, MAP.RIVERGLADES },
							{ 62.0, 86.1, MAP.RIVERGLADES },
							{ 62.1, 81.3, MAP.RIVERGLADES },
							{ 62.9, 83.8, MAP.RIVERGLADES },
							{ 64.8, 83.2, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(97884, {	-- Armory of Sunnyglade
				qg = 5819,	-- Mirelle Tremayne
				coord = { 61.6, 28.4, MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Tremayne Family Blacksmithing Techniques
						providers = {
							{ "i", 278868 },	-- Tremayne Family Blacksmithing Techniques
							{ "o", 668295 },	-- Tremayne Family Blacksmithing Techniques
						},
						coord = { 46.9, 49.9, MAP.RIVERGLADES },
					}),
					i(280943, {	-- Tome of Tremayne Family Blacksmithing Techniques
						sym = {
							{ "select", "itemID",
								7992,	-- Plans: Blue Glittering Axe
								3868,	-- Plans: Frost Tiger Blade
								3873,	-- Plans: Golden Scale Cuirass
								7975,	-- Plans: Heavy Mithril Pants
								7976,	-- Plans: Mithril Shield Spike
								3874,	-- Plans: Polished Steel Boots
								3869,	-- Plans: Shadow Crescent Axe
								8029,	-- Plans: Wicked Mithril Blade
							},
						},
					}),
				},
			}),
			q(95603, {	-- Bats in the Belfry
				qg = 262031,	-- Sister Rowland
				coord = { 61.8, 83.2, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/5 Roosting Duskbat slain
						provider = { "n", 262037 },	-- Roosting Duskbat
					}),
				},
			}),
			q(94961, {	-- Biting the Hand (1/2)
				qg = 259158,	-- Fuzzle
				coord = { 47.4, 51.2, MAP.RIVERGLADES },
				lvl = 36,
				groups = {
					objective(1, {	-- 0/20 Twilight Finger Bone
						provider = { "i", 267073 },	-- Twilight Finger Bone
						crs = {
							254560,	-- Twilight Shadowmancer
							256798,	-- Twilight Neophyte
							256952,	-- Twilight Raider
							260969,	-- Twilight Instigator
						},
					}),
				},
			}),
			q(94963, {	-- Biting the Hand (2/2)
				sourceQuest = 94961,	-- Biting the Hand (1/2)
				qg = 259158,	-- Fuzzle
				provider = { "o", 625582 },	-- Fuzzle's Treasure
				coords = {
					{ 47.3, 51.3, MAP.RIVERGLADES },
					{ 41.7, 47.7, MAP.RIVERGLADES },
				},
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Fuzzle slain
						provider = { "n", 259158 },	-- Fuzzle
					}),
				},
			}),
			q(94668, {	-- Bloodmaster's Ring (1/7)
				sourceQuests = {
					95424,	-- Might Makes Right
					95425,	-- Unworthy Champion
				},
				qg = 255829,	-- Clugfist
				coord = { 64.5, 14.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94670, {	-- Bloodmaster's Ring (2/7)
				sourceQuest = 94669,	-- Pay to Play
				qg = 257062,	-- Jezap Jinglesprocket <Fight Promoter>
				coord = { 65.6, 21.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94739, {	-- Bloodmaster's Ring (3/7)
				sourceQuest = 94670,	-- Bloodmaster's Ring (2/7)
				qg = 257062,	-- Jezap Jinglesprocket <Fight Promoter>
				coord = { 65.6, 21.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94962, {	-- Bloodmaster's Ring (4/7)
				sourceQuest = 94739,	-- Bloodmaster's Ring (3/7)
				qg = 257062,	-- Jezap Jinglesprocket <Fight Promoter>
				coord = { 65.6, 21.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94964, {	-- Bloodmaster's Ring (5/7)
				sourceQuest = 94962,	-- Bloodmaster's Ring (4/7)
				qg = 257062,	-- Jezap Jinglesprocket <Fight Promoter>
				coord = { 65.6, 21.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94965, {	-- Bloodmaster's Ring (6/7)
				sourceQuest = 94737,	-- A Treat for a Friend
				qg = 257062,	-- Jezap Jinglesprocket <Fight Promoter>
				coord = { 65.6, 21.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				sym = {{ "select", "itemID",
					3928,	-- Superior Healing Potion
					13443,	-- Superior Mana Potion
				}},
			}),
			q(95063, {	-- Bloodmaster's Ring (7/7)
				sourceQuest = 94965,	-- Bloodmaster's Ring (6/7)
				qg = 257062,	-- Jezap Jinglesprocket <Fight Promoter>
				coord = { 65.6, 21.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					i(275043),	-- Bloodmaster's Ring
					i(275044),	-- Bloodsport Band
					i(275045),	-- Ogre Horn Ring
				},
			}),
			q(93788, {	-- Borrowed Blades
				qg = 256657,	-- Kreza Darkthorn <Weaponsmith & Armorcrafter>
				coord = { 59.8, 46.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/10 Woodworker's Axe
						provider = { "i", 263972 },	-- Woodworker's Axe
						cr = 256434,	-- Turner's Mill Lumberjack
					}),
				},
			}),
			q(94748, {	-- Break Their Chains
				sourceQuest = 94744,	-- The Wayward Warrior
				qg = 258570,	-- Da'grosh
				coord = { 33.4, 38.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/5 Rog'mar Scout rescued
						providers = {
							{ "n", 257450 },	-- Rog'mar Scout
							{ "i", 265821 },	-- Twilight Key
							{ "o", 618568 },	-- Twilight Cage
						},
						cr = 256799,	-- Twilight Champion
					}),
				},
			}),
			q(94768, {	-- Bring Me His Head [H]
				sourceQuests = {
					94748,	-- Break Their Chains
					94745,	-- Carving a Path [H]
				},
				qg = 258570,	-- Da'grosh
				coord = { 33.4, 38.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Kilgar's Head
						provider = { "i", 265837 },	-- Kilgar's Head
						cr = 256881,	-- Overlord Kilgar
					}),
					i(275050),	-- Cloak of the Cult
					i(275051),	-- Twilight Barrier
				},
			}),
			q(94890, {	-- Bring Me His Head [A]
				qg = 258023,	-- Sergeant Riftan
				coord = { 30.7, 49.1, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Kilgar's Head
						provider = { "i", 265837 },	-- Kilgar's Head
						cr = 256881,	-- Overlord Kilgar
					}),
					i(275049),	-- Farholde Bastion
					i(275046),	-- Twilight Overlord Drape
				},
			}),
			q(94535, {	-- Bristle Hills Bandits
				-- TODO: offered after turning in both; which one unlocks it isn't confirmed yet. Contributor reports will flag it if one isn't required.
				sourceQuests = {
					96109,	-- A Hunter's Quiver
					96105,	-- King of the Wild Plains [H]
				},
				qg = 256657,	-- Kreza Darkthorn <Weaponsmith & Armorcrafter>
				coord = { 59.8, 46.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/40 Stolen Ore
						provider = { "i", 265358 },	-- Stolen Ore
						crs = {
							255769,	-- Redridge Brute
							255770,	-- Redridge Mystic
							255772,	-- Redridge Trapper
							255774,	-- Redridge Scout
						},
					}),
				},
			}),
			q(94745, {	-- Carving a Path [H]
				sourceQuest = 94744,	-- The Wayward Warrior
				qg = 258570,	-- Da'grosh
				coord = { 33.4, 38.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/8 Twilight Fanatic slain
						provider = { "n", 256795 },	-- Twilight Fanatic
					}),
					objective(2, {	-- 0/8 Twilight Corrupter slain
						provider = { "n", 256797 },	-- Twilight Corrupter
					}),
					objective(3, {	-- 0/8 Twilight Champion slain
						provider = { "n", 256799 },	-- Twilight Champion
					}),
				},
			}),
			q(94889, {	-- Carving a Path [A]
				qg = 258023,	-- Sergeant Riftan
				coord = { 30.7, 49.1, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/8 Twilight Fanatic slain
						provider = { "n", 256795 },	-- Twilight Fanatic
					}),
					objective(2, {	-- 0/8 Twilight Corrupter slain
						provider = { "n", 256797 },	-- Twilight Corrupter
					}),
					objective(3, {	-- 0/8 Twilight Champion slain
						provider = { "n", 256799 },	-- Twilight Champion
					}),
				},
			}),
			q(95792, {	-- Clear 'em Out
				qg = 262399,	-- Gelinda Coppergleam
				coord = { 30.2, 69.1, MAP.RIVERGLADES },
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Cinderscale Whelp slain
						provider = { "n", 262473 },	-- Cinderscale Whelp
					}),
					objective(2, {	-- 0/4 Cinderscale Warrior slain
						provider = { "n", 262477 },	-- Cinderscale Warrior
					}),
				},
			}),
			q(96083, {	-- Clerical Quarantine
				qg = 263613,	-- Brother Lowley
				coord = { 65.5, 79.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95428, {	-- Clugfist's Decree
				sourceQuests = {
					95424,	-- Might Makes Right
					95425,	-- Unworthy Champion
				},
				qg = 255829,	-- Clugfist
				coord = { 64.5, 14.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(95312, {	-- Coming to Collect
				sourceQuest = 95383,	-- Shipping and Handling (2/2)
				qg = 260857,	-- Tazzik
				coord = { 67.3, 23.9, MAP.TANARIS },
				lvl = 36,
			}),
			q(95472, {	-- Consolation Prize
				sourceQuest = 95321,	-- Tazzik's Dues
				qg = 260857,	-- Tazzik
				qi = 268805,	-- Tazzik's Sweaty Shirt (PQI!)
				coord = { 67.3, 23.9, MAP.TANARIS },
				lvl = 36,
				groups = {
					i(270334),	-- Sweat-Stained Shirt
				},
			}),
			q(94617, {	-- Coyote Huntin'
				sourceQuest = 94615,	-- Foal Play
				qg = 258317,	-- Benjy Wheeler
				coord = { 54.6, 72.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Sootfur's Pelt
						provider = { "i", 265738 },	-- Sootfur's Pelt
						cr = 258522,	-- Sootfur
					}),
				},
			}),
			q(94881, {	-- Curious Trinkets
				qg = 257591,	-- Ashe Amberhall
				coord = { 66.6, 81.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/25 Twilight Charm
						provider = { "i", 266425 },	-- Twilight Charm
						crs = {
							254560,	-- Twilight Shadowmancer
							256798,	-- Twilight Neophyte
						},
					}),
				},
			}),
			q(95562, {	-- Cut Off the Heads
				qg = 256831,	-- Apprentice Claire
				coord = { 47.6, 47.2, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Chogg's Head
						provider = { "i", 265750 },	-- Chogg's Head
						cr = 256899,	-- Chogg'Zac
					}),
					objective(2, {	-- 0/1 Zac's Head
						provider = { "i", 265751 },	-- Zac's Head
						cr = 256899,	-- Chogg'Zac
					}),
				},
			}),
			q(95433, {	-- Death to the Executioner
				sourceQuest = 95432,	-- Rise Up!
				qg = 260993,	-- Crag'rog
				coord = { 27.4, 37.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Executioner's Mace
						provider = { "i", 269351 },	-- Executioner's Mace
						cr = 256891,	-- Executioner Morg
					}),
					i(275011),	-- Thud Hammer
				},
			}),
			q(94929, {	-- Deliver the Second Shipment
				qg = 5476,	-- Watcher Biggs
				qi = 266891,	-- Shipment to Farholde Keep (PQI!)
				coord = { 26.8, 59.8, MAP.SWAMP_OF_SORROWS },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(94893, {	-- Delivering Closure
				sourceQuest = 94892,	-- Dying Wish
				qg = 257558,	-- Demar Brant
				qi = 266428,	-- Marshal Ryan's Crest (PQI!)
				coord = { 66.6, 81.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(94727, {	-- Digging for Answers
				sourceQuest = 94680,	-- Twilight Missives
				qg = 256710,	-- Tran'gul
				coord = { 59.4, 44.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Twilight miner convinced
						provider = { "n", 260931 },	-- Twilight miner convinced
					}),
				},
			}),
			q(96082, {	-- Doctor's Orderly
				qg = 263613,	-- Brother Lowley
				qi = 272126,	-- Makeshift Bandages (PQI!)
				coord = { 65.5, 79.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/3 Wounded Soldier treated
						provider = { "n", 263614 },	-- Wounded Soldier treated
					}),
				},
			}),
			q(95957, {	-- Drink Up!
				sourceQuest = 95988,	-- Goes Down Smooth
				qg = 255894,	-- Innkeeper Zizplink <Innkeeper>
				qi = 271822,	-- Frothing Mug (PQI!)
				coord = { 78.8, 54.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95163, {	-- Drive Them Back
				qg = 256728,	-- Na'zok
				qi = 268521,	-- Swineherd's Staff (PQI!)
				coord = { 70.6, 28.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/10 Young Paletusk
						provider = { "n", 258331 },	-- Young Paletusk
					}),
				},
			}),
			q(94926, {	-- Drop the Hammer
				-- TODO: Wowhead doesn't list the quest giver yet.
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Komuk's Warmaul
						provider = { "i", 266889 },	-- Komuk's Warmaul
						cr = 259056,	-- Komuk
					}),
					i(275036),	-- Pauldron of Order
				},
			}),
			q(94927, {	-- Dunston Checks Out
				qg = 259057,	-- Dunston Willis
				-- TODO: coord. Wowhead shows them wandering around 66-69, 13-29.
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					i(275023),	-- Bolder'ok Loincloth
					i(275025),	-- Dunston's Ogre Duster
					i(275021),	-- Prisoner Handwraps
				},
			}),
			q(94892, {	-- Dying Wish
				sourceQuest = 94887,	-- Saving Marshal Ryan
				qg = 257250,	-- Marshal Ryan
				qi = 266428,	-- Marshal Ryan's Crest (PQI!)
				coord = { 26.2, 40.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(94672, {	-- Encroaching Twilight
				qg = 256710,	-- Tran'gul
				coord = { 59.4, 44.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Twilight Raider slain
						provider = { "n", 256952 },	-- Twilight Raider
					}),
					objective(2, {	-- 0/8 Twilight Shadowmancer slain
						provider = { "n", 254560 },	-- Twilight Shadowmancer
					}),
					objective(3, {	-- 0/8 Twilight Neophyte slain
						provider = { "n", 256798 },	-- Twilight Neophyte
					}),
				},
			}),
			q(94999, {	-- Eyes for the Watchman
				qg = 259050,	-- Eleanor Holmsby
				qi = 267244,	-- Care Package (PQI!)
				coord = { 43.5, 82.5, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(93971, {	-- Farholde Scouting Report
				qs = 263930,	-- Farholde Scouting Report (QS!)
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					i(275041),	-- Bloodied Sash
					i(275040),	-- Head-Harvest Crossbow
				},
			}),
			q(96107, {	-- Feathers for Fletching
				qg = 258031,	-- Neza Bloodsnout
				coord = { 60.4, 47.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/6 Plains Buzzard Feather
						provider = { "i", 271793 },	-- Plains Buzzard Feather
						cr = 263343,	-- Low Plains Buzzard
					}),
				},
			}),
			q(95951, {	-- Fetch 'n' Fletch
				qg = 263190,	-- Tan'jani
				coord = { 58.2, 45.2, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/20 Makeshift Stickin' Spear
						providers = {
							{ "i", 271630 },	-- Makeshift Stickin' Spear
							{ "i", 271629 },	-- Wood Bundle
							{ "o", 645516 },	-- Bundle of Wood
						},
						coords = {
							{ 37.2, 63.5, MAP.RIVERGLADES },
							{ 37.3, 61.4, MAP.RIVERGLADES },
							{ 37.4, 65.7, MAP.RIVERGLADES },
							{ 41.8, 60.7, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(94885, {	-- Field Marshal's Log
				-- TODO: Wowhead doesn't list the quest giver yet. A Contributor Report accepted it at 47.3, 51.1.
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Field Marshal's Log
						provider = { "i", 266427 },	-- Field Marshal's Log
						crs = {
							254560,	-- Twilight Shadowmancer
							256798,	-- Twilight Neophyte
							256952,	-- Twilight Raider
							260969,	-- Twilight Instigator
							260996,	-- Twilight Subjugator
						},
					}),
				},
			}),
			q(95143, {	-- Finding Tan'jani
				qg = 2706,	-- Tor'gan
				coord = { 74.6, 36.4, MAP.ARATHI_HIGHLANDS },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(95913, {	-- Fit for a Princess
				sourceQuest = 95561,	-- Apple of My Eye
				qg = 263089,	-- Tessa Dawnbright
				coord = { 63.8, 82.2, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/3 Coyote Pelt
						provider = { "i", 271432 },	-- Coyote Pelt
						cr = 259267,	-- Plains Coyote
					}),
					i(274932),	-- Coyote Hide Wraps
					i(274931),	-- Fur-Lined Bracers
				},
			}),
			q(94615, {	-- Foal Play
				sourceQuest = 94613,	-- My Kingdom for a Horse
				qg = 258317,	-- Benjy Wheeler
				coord = { 54.6, 72.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Pawprint Tracing
						providers = {
							{ "i", 267223 },	-- Pawprint Tracing
							{ "o", 625779 },	-- Track
						},
						coords = {
							{ 54.3, 77.8, MAP.RIVERGLADES },
							{ 54.8, 78.0, MAP.RIVERGLADES },
							{ 54.8, 78.5, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(93787, {	-- Food for the Taking
				qg = 256418,	-- Krom'rosh
				coord = { 59.4, 45.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/6 Feed Satchel
						providers = {
							{ "i", 262640 },	-- Feed Satchel
							{ "o", 616740 },	-- Feed Satchel
						},
						coords = {
							{ 43.1, 82.4, MAP.RIVERGLADES },
							{ 44.6, 79.8, MAP.RIVERGLADES },
							{ 45.0, 80.5, MAP.RIVERGLADES },
							{ 45.4, 81.9, MAP.RIVERGLADES },
							{ 45.9, 79.2, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(95943, {	-- Foreman's Plight
				qg = 260070,	-- Bertrand Ironbrow <Foreman>
				coord = { 63.2, 80.6, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Foreman's Crate
						providers = {
							{ "i", 271620 },	-- Foreman's Crate
							{ "o", 645449 },	-- Foreman's Crate
						},
						coord = { 51.1, 57.5, MAP.RIVERGLADES },
					}),
				},
			}),
			q(95059, {	-- Frazzlespark's Crate [A]
				qg = 255897,	-- Friz Frazzlespark <Specialty Goods>
				qi = 276066,	-- Frazzlespark's Crate (PQI!)
				coord = { 77.0, 52.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95062, {	-- Frazzlespark's Crate [H]
				qg = 255897,	-- Friz Frazzlespark <Specialty Goods>
				qi = 276066,	-- Frazzlespark's Crate (PQI!)
				coord = { 77.0, 52.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94614, {	-- Freshwater Fiends
				qg = 258317,	-- Benjy Wheeler
				coord = { 54.6, 72.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Mudfin Warrior slain
						provider = { "n", 258574 },	-- Mudfin Warrior
					}),
					objective(2, {	-- 0/8 Mudfin Oracle slain
						provider = { "n", 258573 },	-- Mudfin Oracle
					}),
				},
			}),
			q(95219, {	-- From Port to Port
				qg = 255897,	-- Friz Frazzlespark <Specialty Goods>
				qi = 276068,	-- Cask of Powderfuse Port (PQI!)
				coord = { 77.0, 52.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 40,
			}),
			q(94843, {	-- From Seed to Sprout
				qg = 256438,	-- Halligan Turner <Foreman>
				coord = { 41.0, 62.8, MAP.RIVERGLADES },
				qi = 266161,	-- Tree Sprouting Kit (PQI!)
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/5 Sapling planted
						provider = { "o", 621767 },	-- Sapling planted
						coord = { 37.5, 63.3, MAP.RIVERGLADES },
					}),
				},
			}),
			q(96063, {	-- Gaseous Gold
				qg = 263367,	-- Sleebo Fizzlespout
				coord = { 68.2, 48.7, MAP.RIVERGLADES },
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Marsh Gas Vial
						providers = {
							{ "i", 272004 },	-- Marsh Gas Vial
							{ "o", 649232 },	-- Marsh Gas Vent
						},
						coords = {
							{ 59.4, 59.2, MAP.RIVERGLADES },
							{ 60.2, 58.4, MAP.RIVERGLADES },
							{ 60.2, 60.9, MAP.RIVERGLADES },
							{ 60.7, 59.3, MAP.RIVERGLADES },
							{ 60.7, 59.6, MAP.RIVERGLADES },
						},
					}),
					i(274922),	-- Riverglades Marsh Gas
				},
			}),
			q(95322, {	-- Get the Goods
				sourceQuest = 95295,	-- I Know a Guy
				qg = 3945,	-- Caravaneer Ruzzgot
				coord = { 27.4, 74.1, MAP.STRANGLETHORN_VALE },
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Bloodsail Trunk examined
						provider = { "o", 639870 },	-- Bloodsail Trunk
						coord = { 29.9, 71.1, MAP.STRANGLETHORN_VALE },
					}),
				},
			}),
			q(94532, {	-- Gnoll Infestation [H]
				sourceQuest = 96109,	-- A Hunter's Quiver
				qg = 258031,	-- Neza Bloodsnout
				coord = { 60.4, 47.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Redridge Mystic slain
						provider = { "n", 255770 },	-- Redridge Mystic
					}),
					objective(2, {	-- 0/8 Redridge Trapper slain
						provider = { "n", 255772 },	-- Redridge Trapper
					}),
					objective(3, {	-- 0/6 Redridge Brute slain
						provider = { "n", 255769 },	-- Redridge Brute
					}),
				},
			}),
			q(94678, {	-- Gnoll Infestation [A]
				qg = 259353,	-- Cedric Dalton <Watch Captain>
				coord = { 39.5, 74.6, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Redridge Mystic slain
						provider = { "n", 255770 },	-- Redridge Mystic
					}),
					objective(2, {	-- 0/8 Redridge Trapper slain
						provider = { "n", 255772 },	-- Redridge Trapper
					}),
					objective(3, {	-- 0/6 Redridge Brute slain
						provider = { "n", 255769 },	-- Redridge Brute
					}),
				},
			}),
			q(95988, {	-- Goes Down Smooth
				qg = 255894,	-- Innkeeper Zizplink <Innkeeper>
				qi = 276101,	-- Zizplink's Grocery List (PQI!)
				coord = { 78.8, 54.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/3 Crawler Spittle
						provider = { "i", 271650 },	-- Crawler Spittle
						cr = 256807,	-- Shore Crawler
					}),
					objective(2, {	-- 0/1 Fresh Chum
						provider = { "i", 271657 },	-- Fresh Chum
					}),
					objective(3, {	-- 0/1 Goblin Degreaser
						provider = { "i", 271653 },	-- Goblin Degreaser
					}),
					objective(4, {	-- 0/1 Expired Poison
						provider = { "i", 271654 },	-- Expired Poison
					}),
					i(274935),	-- Tessa's Tonic
				},
			}),
			q(95935, {	-- Hail the Dragonslayer [A]
				qs = 271612,	-- Head of Scaldaron (QS!)
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95936, {	-- Hail the Dragonslayer [H]
				qs = 271613,	-- Head of Scaldaron (QS!)
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94923, {	-- Hats Off
				qg = 259049,	-- Robbie Holmsby
				coord = { 43.4, 82.6, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Robbie's Hat
						providers = {
							{ "i", 266884 },	-- Robbie's Hat
							{ "o", 624202 },	-- Hollow Clam Shell
						},
						coord = { 49.2, 78.7, MAP.RIVERGLADES },
					}),
				},
			}),
			q(94861, {	-- Helping Hands
				qg = 258963,	-- Hurley
				coord = { 41.4, 64.5, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					i(274928),	-- Curly's Chopper
					i(274929),	-- Hurley's Felling Axe
				},
			}),
			q(95975, {	-- Her World
				sourceQuest = 95957,	-- Drink Up!
				qg = 263120,	-- Gray Dawnbright
				coord = { 78.8, 54.1, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/20 Wildflower
						providers = {
							{ "i", 271823 },	-- Wildflower
							{ "o", 648994 },	-- Wildflower
						},
						coords = {
							{ 55.4, 56.9, MAP.RIVERGLADES },
							{ 56.2, 59.8, MAP.RIVERGLADES },
							{ 56.4, 57.9, MAP.RIVERGLADES },
							{ 57.0, 53.4, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(96009, {	-- High Stakes
				qg = 260070,	-- Bertrand Ironbrow <Foreman>
				coord = { 63.4, 80.4, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/10 Wood Bundle
						providers = {
							{ "i", 271877 },	-- Wood Bundle
							{ "o", 645516 },	-- Bundle of Wood
						},
						coords = {
							{ 37.2, 63.5, MAP.RIVERGLADES },
							{ 37.3, 61.4, MAP.RIVERGLADES },
							{ 37.4, 65.7, MAP.RIVERGLADES },
						},
					}),
					i(274957),	-- Lumber Luggers
				},
			}),
			q(94924, {	-- Hunting the Hunters
				qg = 259352,	-- Watcher Cornelius
				coord = { 59.3, 63.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/12 Rog'mar Poacher slain
						provider = { "n", 259052 },	-- Rog'mar Poacher
					}),
				},
			}),
			q(95295, {	-- I Know a Guy
				sourceQuest = 95294,	-- Smuggler's Bargain
				qg = 255897,	-- Friz Frazzlespark <Specialty Goods>
				coord = { 77.0, 52.8, MAP.RIVERGLADES },
				lvl = 36,
			}),
			q(94857, {	-- If a Tree Falls, and No One Hears...
				qg = 258935,	-- Curly
				coord = { 46.1, 71.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95615, {	-- In Memoriam
				qg = 262031,	-- Sister Rowland
				coord = { 61.8, 83.2, MAP.RIVERGLADES },
				qi = 269997,	-- Bundle of Candles (PQI!)
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/3 Candles replaced
						provider = { "o", 642517 },	-- Candles replaced
						coord = { 61.7, 83.4, MAP.RIVERGLADES },
					}),
					i(274915),	-- Sacristan Band
					i(274916),	-- Verger Greaves
					i(274918),	-- Warding Candle
				},
			}),
			q(96125, {	-- In Need of Relief
				qg = 259352,	-- Watcher Cornelius
				coord = { 59.5, 63.9, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
			}),
			q(95643, {	-- Indiscriminate Purge
				qg = 256831,	-- Apprentice Claire
				coord = { 47.6, 47.2, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/5 Empowered Brute slain
						cr = 261711,	-- Empowered Brute
					}),
					objective(2, {	-- 0/5 Twilight Ritualist slain
						cr = 262169,	-- Twilight Ritualist
					}),
				},
			}),
			q(95278, {	-- It Is Time, Brother...
				sourceQuest = 94768,	-- Bring Me His Head [H]
				qg = 258570,	-- Da'grosh
				qi = 268705,	-- Blood and Battle (PQI!)
				coord = { 33.4, 38.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
			}),
			q(95261, {	-- It Takes Guts
				qg = 260231,	-- Argo Brinewhistle
				coord = { 79.9, 52.4, MAP.RIVERGLADES },
				lvl = 38,
				groups = {
					objective(1, {	-- 0/15 Beast Entrails
						provider = { "i", 268632 },	-- Beast Entrails
						crs = {
							255851,	-- Mature Paletusk
							255901,	-- Sand Crawler
							256807,	-- Shore Crawler
							257017,	-- Twilight Worg
							258331,	-- Young Paletusk
							258522,	-- Sootfur
							258617,	-- Snort
							259046,	-- Freshwater Crocolisk
							259054,	-- Wildplains Patriarch
							259055,	-- Wildplains Huntress
							259267,	-- Plains Coyote
							259269,	-- High Plains Buzzard
							260235,	-- Trapclaw
							262037,	-- Roosting Duskbat
							263307,	-- Glade Viper
							263343,	-- Low Plains Buzzard
							263348,	-- Roving Tallstrider
							263380,	-- Ghostmaw
							266862,	-- Juvenile Paletusk
							268831,	-- Plains Prowler
						},
					}),
					objective(2, {	-- 0/8 Rotflesh Mushroom
						providers = {
							{ "i", 268664 },	-- Rotflesh Mushroom
							{ "o", 630588 },	-- Rotflesh Mushroom
						},
						coords = {
							{ 73.4, 24.6, MAP.RIVERGLADES },
							{ 73.9, 26.7, MAP.RIVERGLADES },
							{ 74.1, 25.4, MAP.RIVERGLADES },
							{ 74.8, 25.6, MAP.RIVERGLADES },
							{ 74.8, 27.0, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(94556, {	-- Jom-jom's Escape
				qg = 258048,	-- Jom-jom
				coord = { 73.5, 24.7, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- Help Jom-jom reach Bolder'ok
						provider = { "n", 258048 },	-- Jom-jom
					}),
					i(274955),	-- Clobrok's Block Rock
					i(274952),	-- Jom-jom's Gabbar
				},
			}),
			q(95613, {	-- Keeping the Light On
				qg = 262031,	-- Sister Rowland
				coord = { 61.8, 83.2, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/5 Holy Candle
						provider = { "i", 17028 },	-- Holy Candle
					}),
				},
			}),
			q(95986, {	-- King of the Wild Plains [A]
				sourceQuest = 95984,	-- Song of the Strider [A]
				qg = 259352,	-- Watcher Cornelius
				qi = 271779,	-- Tallstrider Call (PQI!)
				coord = { 59.5, 63.9, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Ombassa's Hide
						provider = { "i", 281052 },	-- Ombassa's Hide
						cr = 263315,	-- Ombassa
					}),
				},
			}),
			q(96105, {	-- King of the Wild Plains [H]
				sourceQuest = 96104,	-- Song of the Strider [H]
				qg = 258031,	-- Neza Bloodsnout
				qi = 271779,	-- Tallstrider Call (PQI!)
				coord = { 60.4, 47.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Ombassa's Hide
						provider = { "i", 281052 },	-- Ombassa's Hide
						cr = 263315,	-- Ombassa
					}),
				},
			}),
			q(95420, {	-- Land of Giants
				sourceQuest = 95418,	-- Spread the Word
				qg = 256710,	-- Tran'gul
				qi = 265750,	-- Chogg's Head (PQI!)
				coord = { 59.4, 44.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94841, {	-- Lost Shipping Crate [A] [Desolace]
				provider = { "o", 656789 },	-- Lost Shipping Crate
				qi = 276067,	-- Lost Shipping Crate (PQI!)
				coord = { 64.6, 10.3, MAP.DESOLACE },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(93443, {	-- Lost Shipping Crate [A] [Stranglethorn Vale]
				provider = { "o", 658116 },	-- Lost Shipping Crate
				qi = 276067,	-- Lost Shipping Crate (PQI!)
				coord = { 38.0, 3.0, MAP.STRANGLETHORN_VALE },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(94895, {	-- Lost Shipping Crate [H] [Desolace]
				provider = { "o", 658115 },	-- Lost Shipping Crate
				qi = 276067,	-- Lost Shipping Crate (PQI!)
				coord = { 23.4, 72.6, MAP.DESOLACE },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94930, {	-- Lost Shipping Crate [H] [Thousand Needles]
				provider = { "o", 658117 },	-- Lost Shipping Crate
				qi = 276067,	-- Lost Shipping Crate (PQI!)
				coord = { 45.0, 49.2, MAP.THOUSAND_NEEDLES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(95330, {	-- Love Thy Neighbor
				qg = 259863,	-- Cassandra Wheeler <Food & Drink>
				qi = 268816,	-- Surplus Crops (PQI!)
				coord = { 64.7, 82.9, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(96028, {	-- Magic Over Might
				-- TODO: Wowhead doesn't list the quest giver yet. Turned in to Bal'mog in Bolder'ok.
				timeline = { TIMELINE.CREATED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/10 Plains Prowler slain
						provider = { "n", 268831 },	-- Plains Prowler
						coord = { 68.1, 37.2, MAP.RIVERGLADES },
					}),
				},
			}),
			q(95424, {	-- Might Makes Right
				sourceQuest = 95420,	-- Land of Giants
				qg = 255829,	-- Clugfist
				coord = { 64.5, 14.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/7 Twilight Mauler slain
						provider = { "n", 260968 },	-- Twilight Mauler
					}),
					objective(2, {	-- 0/7 Twilight Firecaller slain
						provider = { "n", 261497 },	-- Twilight Firecaller
					}),
				},
			}),
			q(96027, {	-- Might Over Magic
				-- TODO: Wowhead doesn't list the quest giver yet. Turned in to Bal'mog in Bolder'ok.
				timeline = { TIMELINE.CREATED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/10 Good Rock
						providers = {
							{ "i", 271892 },	-- Good Rock
							{ "o", 649094 },	-- Rock Pile
						},
						coords = {
							{ 65.2, 25.0, MAP.RIVERGLADES },
							{ 65.3, 34.4, MAP.RIVERGLADES },
							{ 65.4, 32.7, MAP.RIVERGLADES },
							{ 65.9, 31.5, MAP.RIVERGLADES },
							{ 66.0, 26.0, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(94613, {	-- My Kingdom for a Horse
				qg = 257558,	-- Demar Brant
				coord = { 66.6, 81.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(94891, {	-- News to Farholde
				sourceQuest = 94890,	-- Bring Me His Head [A]
				qg = 258023,	-- Sergeant Riftan
				qi = 265837,	-- Kilgar's Head (PQI!)
				coord = { 30.7, 49.1, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					i(275042),	-- Farholde Keep Tabard
				},
			}),
			q(94888, {	-- No Soldier Left Behind
				qg = 258023,	-- Sergeant Riftan
				coord = { 30.7, 49.1, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/5 Farholde Scouts rescued
						providers = {
							-- TODO: captive scout NPC ID
							{ "i", 265821 },	-- Twilight Key
							{ "o", 620625 },	-- Twilight Cage
						},
						cr = 256799,	-- Twilight Champion
					}),
				},
			}),
			q(95982, {	-- Not My Circus
				qg = 260540,	-- Jasper Geartoggle
				coord = { 75.8, 52.6, MAP.RIVERGLADES },
				lvl = 36,
				groups = {
					objective(1, {	-- 0/10 Briny Seafood Stew
						provider = { "i", 274971 },	-- Briny Seafood Stew
					}),
				},
			}),
			q(95033, {	-- On the Other Side
				qg = 263190,	-- Tan'jani
				coord = { 58.2, 45.2, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 40,
			}),
			q(94733, {	-- Our Ogre Friend
				sourceQuest = 94964,	-- Bloodmaster's Ring (5/7)
				qg = 257062,	-- Jezap Jinglesprocket <Fight Promoter>
				coord = { 65.6, 21.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(95329, {	-- Out in the Field
				qg = 257558,	-- Demar Brant
				coord = { 66.6, 81.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95144, {	-- Overseas Delivery
				qg = 7733,	-- Innkeeper Fizzgrimble <Innkeeper>
				qi = 276065,	-- Fizzgrimble's Mysterious Crate (PQI!)
				coord = { 52.4, 27.8, MAP.TANARIS },
				lvl = 36,
			}),
			q(95162, {	-- Paletusk Harvesting
				qg = 256728,	-- Na'zok
				coord = { 70.6, 28.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/10 Chunk of Boar Meat
						cost = {{ "i", 769, 10 }},	-- 10x Chunk of Boar Meat
					}),
					i(274977),	-- Recipe: Plain Ol' Paletusk
				},
			}),
			q(94669, {	-- Pay to Play
				sourceQuest = 94668,	-- Bloodmaster's Ring (1/7)
				qg = 257062,	-- Jezap Jinglesprocket <Fight Promoter>
				coord = { 65.6, 21.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(96108, {	-- Poison Tips
				sourceQuest = 96107,	-- Feathers for Fletching
				qg = 258031,	-- Neza Bloodsnout
				coord = { 60.4, 47.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/4 Glade Viper Venom
						provider = { "i", 271776 },	-- Glade Viper Venom
						cr = 263307,	-- Glade Viper
					}),
				},
			}),
			q(95064, {	-- Preventative Measures
				qg = 259352,	-- Watcher Cornelius
				coord = { 59.5, 63.9, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/12 Rog'mar Trainee slain
						provider = { "n", 256749 },	-- Rog'mar Trainee
					}),
					i(274961),	-- Brute Slayer Band
					i(274959),	-- Farholde Horns
				},
			}),
			q(95934, {	-- Proof of Profit
				qg = 262399,	-- Gelinda Coppergleam
				coord = { 30.2, 69.0, MAP.RIVERGLADES },
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Cubic Draconia
						providers = {
							{ "i", 271611 },	-- Cubic Draconia
							{ "o", 648590 },	-- Cubic Draconia
						},
						coord = { 30.1, 73.2, MAP.RIVERGLADES },
					}),
				},
			}),
			q(95141, {	-- Report to Rog'mar
				qg = 2464,	-- Commander Aggro'gosh
				coord = { 32.2, 28.8, MAP.STRANGLETHORN_VALE },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(94992, {	-- Rescue Roundup
				qg = 259254,	-- Lost Horse
				coord = { 53.4, 66.4, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- Escort the lost horse to Wheeler's Grange
						provider = { "n", 259254 },	-- Lost Horse
					}),
				},
			}),
			q(95432, {	-- Rise Up!
				sourceQuest = 95431,	-- Rumblings of Discontent
				qg = 260993,	-- Crag'rog
				coord = { 27.4, 37.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/5 Ogre Miner
						provider = { "n", 260995 },	-- Ogre Miner
					}),
				},
			}),
			q(96067, {	-- Rock 'em and Sock 'em
				sourceQuest = 96063,	-- Gaseous Gold
				qg = 263367,	-- Sleebo Fizzlespout
				coord = { 68.1, 48.7, MAP.RIVERGLADES },
				lvl = 36,
				groups = {
					objective(1, {	-- Fight G45-B4G in a stress test of Sleebo's engine.
						provider = { "n", 263369 },	-- G45-B4G
					}),
				},
			}),
			q(95426, {	-- Rog'mar Supplies
				qg = 259352,	-- Watcher Cornelius
				coord = { 59.5, 63.9, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Rog'mar Supply Crate
						providers = {
							{ "i", 274975 },	-- Rog'mar Supply Crate
							{ "o", 654618 },	-- Rog'mar Supply Crate
						},
						coords = {
							{ 57.2, 36.3, MAP.RIVERGLADES },
							{ 57.3, 36.9, MAP.RIVERGLADES },
							{ 57.7, 36.4, MAP.RIVERGLADES },
							{ 59.4, 37.9, MAP.RIVERGLADES },
							{ 59.4, 38.8, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(95431, {	-- Rumblings of Discontent
				sourceQuest = 94744,	-- The Wayward Warrior
				qg = 258570,	-- Da'grosh
				coord = { 33.4, 38.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
			}),
			q(95118, {	-- Saltwater Savages
				qg = 259961,	-- Wharfmaster Whizzbuzz
				coord = { 79.4, 52.6, MAP.RIVERGLADES },
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Murloc Warrior slain
						provider = { "n", 256801 },	-- Murloc Warrior
					}),
					objective(2, {	-- 0/8 Murloc Oracle slain
						provider = { "n", 255898 },	-- Murloc Oracle
					}),
				},
			}),
			q(94887, {	-- Saving Marshal Ryan
				sourceQuest = 94885,	-- Field Marshal's Log
				qg = 257558,	-- Demar Brant
				qi = 267256,	-- Field Marshal's Log (PQI!)
				coord = { 66.6, 81.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Marshal Ryan found
						provider = { "n", 257250 },	-- Marshal Ryan found
					}),
				},
			}),
			q(94877, {	-- Saving Sunnyglade
				qg = 257558,	-- Demar Brant
				coord = { 66.6, 81.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Twilight Raider slain
						provider = { "n", 256952 },	-- Twilight Raider
					}),
					objective(2, {	-- 0/8 Twilight Shadowmancer slain
						provider = { "n", 254560 },	-- Twilight Shadowmancer
					}),
					objective(3, {	-- 0/8 Twilight Neophyte slain
						provider = { "n", 256798 },	-- Twilight Neophyte
					}),
					i(274919),	-- Neophyte's Wand
					i(274920),	-- Twilight Carver
				},
			}),
			q(94879, {	-- Scraps of Knowledge
				qg = 257591,	-- Ashe Amberhall
				coord = { 66.6, 81.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/5 Twilight Page
						providers = {
							{ "i", 266424 },	-- Twilight Page
							{ "o", 623246 },	-- Twilight Page
						},
						coords = {
							{ 43.3, 47.6, MAP.RIVERGLADES },
							{ 43.9, 47.2, MAP.RIVERGLADES },
							{ 44.2, 50.4, MAP.RIVERGLADES },
							{ 45.0, 49.5, MAP.RIVERGLADES },
							{ 45.0, 51.8, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(95165, {	-- See Ya, Scallywags!
				sourceQuests = {
					95122,	-- Unchecked Expansion
					95123,	-- A Blast Ye Scurvy Dogs!
				},
				qg = 259961,	-- Wharfmaster Whizzbuzz
				qi = 268505,	-- Remote Explosive Charge (PQI!)
				coord = { 79.4, 52.6, MAP.RIVERGLADES },
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 First Ship Charge planted
						provider = { "o", 629425 },	-- Cannon Ammunition
						coord = { 88.4, 25.8, MAP.RIVERGLADES },
					}),
					objective(2, {	-- 0/1 Second Ship Charge planted
						provider = { "o", 629426 },	-- Cannon Ammunition
						coords = {
							{ 90.5, 29.3, MAP.RIVERGLADES },
							{ 90.6, 29.6, MAP.RIVERGLADES },
						},
					}),
					objective(3, {	-- 0/1 Third Ship Charge planted
						provider = { "o", 629427 },	-- Cannon Ammunition
						coord = { 90.9, 39.5, MAP.RIVERGLADES },
					}),
				},
			}),
			q(95296, {	-- Shipping and Handling (1/2)
				sourceQuest = 95294,	-- Smuggler's Bargain
				qg = 255897,	-- Friz Frazzlespark <Specialty Goods>
				coord = { 77.0, 52.8, MAP.RIVERGLADES },
				qi = 268811,	-- Friz's Secret Stash (PQI!)
				lvl = 36,
			}),
			q(95383, {	-- Shipping and Handling (2/2)
				sourceQuest = 95296,	-- Shipping and Handling (1/2)
				qg = 260405,	-- Wharfmaster Steamfizzle
				qi = 268811,	-- Friz's Secret Stash (PQI!)
				coord = { 67.5, 23.0, MAP.TANARIS },
				lvl = 36,
			}),
			q(94483, {	-- Show Them How It's Done
				qg = 256418,	-- Krom'rosh
				coord = { 59.4, 45.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Farholde Priest slain
						provider = { "n", 270667 },	-- Farholde Priest
					}),
					objective(2, {	-- 0/12 Farholde Scout slain
						provider = { "n", 257926 },	-- Farholde Scout
					}),
				},
			}),
			q(95602, {	-- Sickening Lights
				sourceQuest = 94727,	-- Digging for Answers
				qg = 260931,	-- Clubtoe
				coord = { 49.8, 47.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/5 Twilight Ritual Circle destroyed
						cr = 262006,	-- Twilight Ritual Circle
						coord = { 49.2, 46.7, MAP.RIVERGLADES },
					}),
				},
			}),
			q(95294, {	-- Smuggler's Bargain
				sourceQuest = 95293,	-- Smuggler's Special
				qg = 260391,	-- Captain Haynes
				coord = { 91.2, 39.6, MAP.RIVERGLADES },
				lvl = 38,
			}),
			q(95288, {	-- Smuggler's Paradise
				sourceQuests = {
					93976,	-- The Goblin Trader
					94928,	-- A Few Furs for Friz
				},
				qg = 255897,	-- Friz Frazzlespark <Specialty Goods>
				coord = { 77.0, 52.8, MAP.RIVERGLADES },
				lvl = 38,
				groups = {
					objective(1, {	-- 0/8 Smuggled Goods
						provider = { "i", 268796 },	-- Smuggled Goods
						crs = {
							257901,	-- Eastsea Buccaneer
							257910,	-- Eastsea Musketeer
						},
					}),
				},
			}),
			q(95293, {	-- Smuggler's Special
				sourceQuest = 95288,	-- Smuggler's Paradise
				qg = 255897,	-- Friz Frazzlespark <Specialty Goods>
				coord = { 77.0, 52.8, MAP.RIVERGLADES },
				qi = 268824,	-- The Friz Special (PQI!)
				lvl = 38,
			}),
			q(94533, {	-- Snargl's Snout [H]
				sourceQuest = 96109,	-- A Hunter's Quiver
				qg = 258031,	-- Neza Bloodsnout
				coord = { 60.4, 47.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Snargl's Snout
						provider = { "i", 265357 },	-- Snargl's Snout
						cr = 255906,	-- Snargl
					}),
					i(274944),	-- Bloodsnout Striker
					i(274942),	-- Bristlepelt Vest
					i(274943),	-- Gnoll Crusher Leggings
					i(274946),	-- Gnollblood Robe
				},
			}),
			q(94679, {	-- Snargl's Snout [A]
				qg = 259353,	-- Cedric Dalton <Watch Captain>
				coord = { 39.5, 74.6, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Snargl's Snout
						provider = { "i", 265357 },	-- Snargl's Snout
						cr = 255906,	-- Snargl
					}),
					i(274941),	-- Bristle Hills Mystic Robe
					i(274938),	-- Gnollhide Tunic
					i(274939),	-- Southern Watch Leggings
					i(274940),	-- Unbalanced Fighting Stick
				},
			}),
			q(96084, {	-- Something's in the Water
				qg = 262031,	-- Sister Rowland
				qi = 281229,	-- Empty Phial (PQI!)
				coord = { 61.8, 83.2, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Filled Freshwater Phial
						provider = { "i", 281228 },	-- Filled Freshwater Phial
					}),
				},
			}),
			q(95984, {	-- Song of the Strider [A]
				sourceQuest = 95983,	-- A Feast for Buzzards [A]
				qg = 259352,	-- Watcher Cornelius
				coord = { 59.5, 63.9, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Intact Tallstrider Beak
						provider = { "i", 271778 },	-- Intact Tallstrider Beak
						cr = 263348,	-- Roving Tallstrider
					}),
				},
			}),
			q(96104, {	-- Song of the Strider [H]
				sourceQuest = 96103,	-- A Feast for Buzzards [H]
				qg = 258031,	-- Neza Bloodsnout
				coord = { 60.4, 47.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Intact Tallstrider Beak
						provider = { "i", 271778 },	-- Intact Tallstrider Beak
						cr = 263348,	-- Roving Tallstrider
					}),
				},
			}),
			q(95148, {	-- Southern Watch Gnoll Report
				sourceQuest = 95147,	-- The Lost Scout
				qg = 259353,	-- Cedric Dalton <Watch Captain>
				qi = 268421,	-- Southern Watch Gnoll Report (PQI!)
				coord = { 39.5, 74.6, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95418, {	-- Spread the Word
				sourceQuest = 95427,	-- Twilight No More!
				qg = 260931,	-- Clubtoe
				qi = 265750,	-- Chogg's Head (PQI!)
				coord = { 49.8, 47.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(95183, {	-- Step One: Rock
				sourceQuests = {
					95424,	-- Might Makes Right
					95425,	-- Unworthy Champion
				},
				qg = 263440,	-- Hamur
				coord = { 67.2, 21.6, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/10 Good Rock
						providers = {
							{ "i", 271892 },	-- Good Rock
							{ "o", 649094 },	-- Rock Pile
						},
						coords = {
							{ 65.2, 25.0, MAP.RIVERGLADES },
							{ 65.3, 34.4, MAP.RIVERGLADES },
							{ 65.4, 32.7, MAP.RIVERGLADES },
							{ 65.9, 31.5, MAP.RIVERGLADES },
							{ 66.0, 26.0, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(96026, {	-- Step Two: More Rock
				sourceQuests = {
					95183,	-- Step One: Rock
					96027,	-- Might Over Magic
					96028,	-- Magic Over Might
				},
				sourceQuestNumRequired = 1,
				qg = 263440,	-- Hamur
				coord = { 67.2, 21.6, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/10 Heavy Weightstone
						cost = {{ "i", 3241, 10 }},	-- 10x Heavy Weightstone
					}),
					i(251460),	-- Plans: Mithril Warhammer
				},
			}),
			q(95961, {	-- Stepped Out
				sourceQuest = 95913,	-- Fit for a Princess
				qg = 263089,	-- Tessa Dawnbright
				coord = { 63.8, 82.2, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95955, {	-- Stick 'Em
				sourceQuest = 95951,	-- Fetch 'n' Fletch
				qg = 263190,	-- Tan'jani
				qi = 271639,	-- Makeshift Stickin' Spear (PQI!)
				coord = { 58.2, 45.2, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/10 Freshwater Crocolisk impaled
						provider = { "n", 259046 },	-- Freshwater Crocolisk
					}),
				},
			}),
			q(94931, {	-- Stolen Saws
				qg = 256438,	-- Halligan Turner <Foreman>
				coord = { 41.0, 62.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Saw Blade
						providers = {
							{ "i", 266897 },	-- Saw Blade
							{ "o", 624265 },	-- Stolen Tools
						},
						coords = {
							{ 17.4, 72.0, MAP.RIVERGLADES },
							{ 17.7, 70.4, MAP.RIVERGLADES },
							{ 17.9, 71.1, MAP.RIVERGLADES },
							{ 18.3, 69.4, MAP.RIVERGLADES },
							{ 18.5, 70.7, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(95156, {	-- Stuff 'Em and Stick 'Em
				qg = 260080,	-- Ember Bladewhisper <Weapons Trainer>
				coord = { 66.0, 79.6, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/3 Bundle of Hay
						providers = {
							{ "i", 268536 },	-- Bundle of Hay
							{ "o", 629484 },	-- Hay Bale
						},
						coords = {
							{ 53.7, 75.3, MAP.RIVERGLADES },
							{ 54.0, 77.0, MAP.RIVERGLADES },
							{ 54.7, 75.2, MAP.RIVERGLADES },
							{ 54.8, 76.6, MAP.RIVERGLADES },
							{ 55.1, 75.5, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(95321, {	-- Tazzik's Dues
				sourceQuest = 95312,	-- Coming to Collect
				qg = 220984,	-- Fizbuz Mithril
				coord = { 51.6, 27.5, MAP.TANARIS },
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Tazzik confronted
						provider = { "n", 260857 },	-- Tazzik confronted
					}),
				},
			}),
			q(95260, {	-- Terrors From the Deep
				provider = { "o", 629761 },	-- Painted Hide
				coord = { 72.3, 61.8, MAP.RIVERGLADES },
				lvl = 38,
			}),
			q(93976, {	-- The Goblin Trader
				sourceQuest = 93788,	-- Borrowed Blades
				qg = 256657,	-- Kreza Darkthorn <Weaponsmith & Armorcrafter>
				qi = 263973,	-- Beguiler's Blade (PQI!)
				coord = { 59.8, 46.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(95147, {	-- The Lost Scout
				qg = 260026,	-- Scout Bolain
				qi = 263931,	-- Crudely Fashioned Report (PQI!)
				coord = { 23.6, 67.9, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95267, {	-- The Monster Surfaces
				qg = 260231,	-- Argo Brinewhistle
				qi = 268647,	-- Big Ball o' Bait (PQI!)
				coord = { 79.8, 52.4, MAP.RIVERGLADES },
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Sea Monster's Head
						providers = {
							{ "i", 268633 },	-- Sea Monster's Head
							{ "o", 630533 },	-- Fresh Wreckage
						},
						coord = { 74.4, 72.4, MAP.RIVERGLADES },
						cr = 260244,	-- Monstrous Threshadon
					}),
					i(274948),	-- Bottle of Powderfuse Port
				},
			}),
			q(95417, {	-- The Purple Ones (1/2)
				sourceQuest = 94727,	-- Digging for Answers
				qg = 260931,	-- Clubtoe
				coord = { 49.8, 47.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(95601, {	-- The Purple Ones (2/2)
				sourceQuest = 95417,	-- The Purple Ones (1/2)
				qg = 261208,	-- Twilight Brute
				coord = { 49.2, 46.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/5 Empowered Brute slain
						cr = 261711,	-- Empowered Brute
					}),
					objective(2, {	-- 0/10 Twilight Ritualist slain
						cr = 262169,	-- Twilight Ritualist
					}),
				},
			}),
			q(95315, {	-- The Riverglades Report
				qg = 2700,	-- Captain Nials
				qi = 275994,	-- Captain Nials' Correspondence (PQI!)
				coord = { 45.8, 47.4, MAP.ARATHI_HIGHLANDS },
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(95066, {	-- The Rog'mar Situation
				qg = 259352,	-- Watcher Cornelius
				qi = 274981,	-- Rog'mar Report (PQI!)
				coord = { 59.5, 63.9, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					i(275052),	-- Orc Bone Bow
				},
			}),
			q(95184, {	-- The Sharpest of Blades
				qg = 260080,	-- Ember Bladewhisper <Weapons Trainer>
				coord = { 66.0, 79.6, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/8 Solid Sharpening Stone
						provider = { "i", 7964 },	-- Solid Sharpening Stone
					}),
				},
			}),
			q(94894, {	-- The Twilight Threat
				qg = 257558,	-- Demar Brant
				qi = 265837,	-- Kilgar's Head (PQI!)
				coord = { 66.6, 81.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
			}),
			q(94744, {	-- The Wayward Warrior
				sourceQuest = 95428,	-- Clugfist's Decree
				qg = 256418,	-- Krom'rosh
				coord = { 59.4, 45.4, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
			}),
			q(94886, {	-- The Western Front
				qg = 257558,	-- Demar Brant
				coord = { 66.6, 81.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
			}),
			q(97332, {	-- Twice Misplaced Trust
				qg = 4631,	-- Wharfmaster Lozgil
				qi = 277974,	-- Twice Reordered Package (PQI!)
				coord = { 26.2, 73.4, MAP.STRANGLETHORN_VALE },
				lvl = 36,
				sym = {{ "select", "itemID", 2595 }},	-- Jug of Badlands Bourbon
				groups = {
					i(278019),	-- Apology Ring
					i(278017),	-- Refunded Ring
					i(278018),	-- Renegotiated Ring
				},
			}),
			q(94680, {	-- Twilight Missives
				qg = 256710,	-- Tran'gul
				coord = { 59.4, 44.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/3 Twilight Missive
						provider = { "i", 265745 },	-- Twilight Missive
						cr = 254560,	-- Twilight Shadowmancer
					}),
				},
			}),
			q(95427, {	-- Twilight No More!
				sourceQuest = 95601,	-- The Purple Ones (2/2)
				qg = 260931,	-- Clubtoe
				coord = { 49.8, 47.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Chogg's Head
						provider = { "i", 265750 },	-- Chogg's Head
						cr = 256899,	-- Chogg'Zac
					}),
					objective(2, {	-- 0/1 Zac's Head
						provider = { "i", 265751 },	-- Zac's Head
						cr = 256899,	-- Chogg'Zac
					}),
				},
			}),
			q(95181, {	-- Twilight Scouting Report
				-- TODO: Wowhead doesn't list the quest giver yet.
				qi = 268516,	-- Twilight Scouting Report (PQI!)
				timeline = { TIMELINE.CREATED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 36,
			}),
			q(95122, {	-- Unchecked Expansion
				sourceQuest = 95119,	-- Unfriendly Competition
				qg = 259961,	-- Wharfmaster Whizzbuzz
				coord = { 79.4, 52.6, MAP.RIVERGLADES },
				lvl = 38,
				groups = {
					objective(1, {	-- 0/8 Eastsea Raider slain
						provider = { "n", 257915 },	-- Eastsea Raider
					}),
					objective(2, {	-- 0/8 Eastsea Bombardier slain
						provider = { "n", 257916 },	-- Eastsea Bombardier
					}),
				},
			}),
			q(95119, {	-- Unfriendly Competition
				qg = 259961,	-- Wharfmaster Whizzbuzz
				coord = { 79.4, 52.6, MAP.RIVERGLADES },
				lvl = 38,
				groups = {
					objective(1, {	-- 0/10 Eastsea Buccaneer slain
						provider = { "n", 257901 },	-- Eastsea Buccaneer
					}),
					objective(2, {	-- 0/10 Eastsea Musketeer slain
						provider = { "n", 257910 },	-- Eastsea Musketeer
					}),
				},
			}),
			q(94842, {	-- Unsavory Plant Food
				qg = 256438,	-- Halligan Turner <Foreman>
				coord = { 41.0, 62.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/4 Jumbo Crawfish Shell
						provider = { "i", 266157 },	-- Jumbo Crawfish Shell
						cr = 258588,	-- Jumbo Crawfish
					}),
					objective(2, {	-- 0/4 Fresh Manure
						providers = {
							{ "i", 266156 },	-- Fresh Manure
							{ "o", 626594 },	-- Fresh Manure
						},
						coords = {
							{ 44.4, 79.0, MAP.RIVERGLADES },
							{ 44.6, 78.5, MAP.RIVERGLADES },
							{ 44.7, 79.6, MAP.RIVERGLADES },
							{ 45.0, 81.7, MAP.RIVERGLADES },
							{ 45.4, 81.1, MAP.RIVERGLADES },
							{ 45.5, 79.0, MAP.RIVERGLADES },
						},
					}),
					objective(3, {	-- 0/8 Mudfin Murloc Head
						provider = { "i", 267266 },	-- Mudfin Murloc Head
						crs = {
							255899,	-- Murloc Tideskimmer
							258573,	-- Mudfin Oracle
							258574,	-- Mudfin Warrior
						},
					}),
				},
			}),
			q(95425, {	-- Unworthy Champion
				sourceQuest = 95420,	-- Land of Giants
				qg = 255829,	-- Clugfist
				coord = { 64.5, 14.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Skullbasher
						provider = { "i", 269257 },	-- Skullbasher
						cr = 260973,	-- Klunk
					}),
				},
			}),
			q(96085, {	-- Upstream Contamination
				qg = 262031,	-- Sister Rowland
				coord = { 61.8, 83.2, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				sym = {{ "select", "itemID", 3928 }},	-- Superior Healing Potion
				groups = {
					objective(1, {	-- 0/1 Contaminant eliminated
						provider = { "n", 263615 },	-- Contaminant eliminated
					}),
				},
			}),
			q(95912, {	-- WANTED: Blademaster Kaijo
				provider = { "o", 707245 },	-- Wanted
				coord = { 65.9, 81.1, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Blademaster's Banner
						provider = { "i", 271425 },	-- Blademaster's Banner
						cr = 263071,	-- Blademaster Kaijo
					}),
					i(287072),	-- Bladewhisper's Namesake
					i(276102),	-- Bladewind
				},
			}),
			q(95991, {	-- WANTED: Ghostmaw [A]
				provider = { "o", 645166 },	-- WANTED!
				coord = { 65.6, 80.8, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Ghostmaw's Fang
						provider = { "i", 271828 },	-- Ghostmaw's Fang
						cr = 263380,	-- Ghostmaw
					}),
					i(274962),	-- Crocskin Waders
				},
			}),
			q(95992, {	-- WANTED: Ghostmaw [H]
				provider = { "o", 645164 },	-- WANTED!
				coord = { 59.5, 47.0, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Ghostmaw's Fang
						provider = { "i", 271828 },	-- Ghostmaw's Fang
						cr = 263380,	-- Ghostmaw
					}),
					i(274962),	-- Crocskin Waders
				},
			}),
			q(95120, {	-- WANTED: Old Rot-Chum
				provider = { "o", 628948 },	-- WANTED!
				coord = { 78.5, 53.9, MAP.RIVERGLADES },
				lvl = 36,
				groups = {
					objective(1, {	-- 0/1 Rot-Covered Harpoon
						provider = { "i", 268341 },	-- Rot-Covered Harpoon
						cr = 257001,	-- Old Rot-Chum
					}),
					i(274963),	-- Rot-Covered Harpoon
				},
			}),
			q(95882, {	-- WANTED: Scoutmaster Vargas
				provider = { "o", 707249 },	-- Wanted
				coord = { 59.6, 46.9, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				lvl = 38,
				groups = {
					objective(1, {	-- 0/1 Scoutmaster's Eye
						provider = { "i", 268581 },	-- Scoutmaster's Eye
						cr = 260211,	-- Scoutmaster Vargas
					}),
					i(276105),	-- Scoutmaster's Eyepatch
				},
			}),
			q(95254, {	-- WANTED: Trapclaw
				provider = { "o", 628948 },	-- WANTED!
				coord = { 78.5, 53.9, MAP.RIVERGLADES },
				lvl = 36,
				sym = {{ "select", "itemID", 16766 }},	-- Undermine Clam Chowder
				groups = {
					objective(1, {	-- 0/1 Trapclaw's Pincer
						provider = { "i", 268586 },	-- Trapclaw's Pincer
						cr = 260235,	-- Trapclaw
					}),
				},
			}),
			q(95325, {	-- We've Been Robbed!
				sourceQuest = 95322,	-- Get the Goods
				qg = 3945,	-- Caravaneer Ruzzgot
				coord = { 27.4, 74.1, MAP.STRANGLETHORN_VALE },
				lvl = 36,
			}),
			q(94829, {	-- What We Lost
				qg = 258697,	-- Farmer Elbrim
				coord = { 52.8, 42.4, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/5 Farmers' Mementos
						provider = { "i", 266148 },	-- Farmers' Mementos
						cr = 256952,	-- Twilight Raider
					}),
					objective(2, {	-- 0/5 Mementos buried
						provider = { "o", 621813 },	-- Loose Soil
						coords = {
							{ 46.9, 44.4, MAP.RIVERGLADES },
							{ 47.2, 44.9, MAP.RIVERGLADES },
							{ 48.3, 43.9, MAP.RIVERGLADES },
							{ 48.4, 43.2, MAP.RIVERGLADES },
							{ 48.4, 44.8, MAP.RIVERGLADES },
						},
					}),
				},
			}),
			q(94618, {	-- Wheeler's Fleeing Steeds
				qg = 258317,	-- Benjy Wheeler
				coord = { 54.6, 72.8, MAP.RIVERGLADES },
				qi = 267178,	-- Wheeler's Steed Feed (PQI!)
				races = ALLIANCE_ONLY,
				lvl = 36,
			}),
			q(96081, {	-- Wound Dressings
				qg = 263613,	-- Brother Lowley
				coord = { 65.5, 79.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				lvl = 36,
				groups = {
					objective(1, {	-- 0/20 Mageweave Cloth
						provider = { "i", 4338 },	-- Mageweave Cloth
					}),
				},
			}),
		}),
		n(RARES, {
			n(259758, {	-- Gul'gash
				coords = {
					{ 84.5, 24.5, MAP.RIVERGLADES },
					{ 84.4, 27.4, MAP.RIVERGLADES },
					{ 86.1, 30.6, MAP.RIVERGLADES },
					{ 84.6, 33.4, MAP.RIVERGLADES },
				},
				groups = {
					i(281648),	-- Gul'gash's Greathammer
				},
			}),
			n(256892, {	-- Kargra the Blind <Mistress of the Old Ones>
				coord = { 26.6, 47.8, MAP.RIVERGLADES },
				groups = {
					i(281666),	-- Robes of the Blind Cultist
				},
			}),
			n(257034, {	-- Mad Marrius
				coords = {
					{ 45.4, 56.0, MAP.RIVERGLADES },
					{ 45.6, 55.8, MAP.RIVERGLADES },
				},
				groups = {
					i(281657),	-- Corrupted Riverglades Pendant
				},
			}),
			n(259801, {	-- Mosh'gra
				coord = { 62.5, 36.0, MAP.RIVERGLADES },
				groups = {
					i(281676),	-- Rog'mar Trainee Shoulderpads
				},
			}),
			n(256410, {	-- Reginald Holmsby <Stablemaster>
				coords = {
					{ 46.2, 81.4, MAP.RIVERGLADES },
					{ 46.2, 82.2, MAP.RIVERGLADES },
				},
				groups = {
					i(281661),	-- Well-Worn Pitchfork
				},
			}),
			n(263141, {	-- Scaldaron
				coords = {
					{ 30.4, 72.2, MAP.RIVERGLADES },
					{ 31.2, 72.9, MAP.RIVERGLADES },
					{ 31.6, 73.2, MAP.RIVERGLADES },
				},
				groups = {
					i(281650),	-- Dragonscale Buckler
					i(271612, {	-- Head of Scaldaron [A] (QS!)
						races = ALLIANCE_ONLY,
					}),
					i(271613, {	-- Head of Scaldaron [H] (QS!)
						races = HORDE_ONLY,
					}),
				},
			}),
			n(258032, {	-- Twilight Forgemaster
				coords = {
					{ 27.3, 47.1, MAP.RIVERGLADES },
					{ 27.8, 46.0, MAP.RIVERGLADES },
					{ 27.9, 45.4, MAP.RIVERGLADES },
					{ 28.9, 45.6, MAP.RIVERGLADES },
					{ 29.2, 50.7, MAP.RIVERGLADES },
					{ 29.4, 45.3, MAP.RIVERGLADES },
					{ 29.9, 44.4, MAP.RIVERGLADES },
				},
				groups = {
					i(281665),	-- Twilight Forgehammer
				},
			}),
		}),
		n(VENDORS, {
			n(263230, {	-- Dorb <Rare Goods>
				coord = { 63.8, 17.0, MAP.RIVERGLADES },
				groups = {
					i(271646, {	-- How to Make Friend
						isLimited = true,
					}),
					i(271648, {	-- Ogre Tooth Cleaner
						isLimited = true,
					}),
					i(271647, {	-- Once Used Shoe
						isLimited = true,
					}),
				},
			}),
			n(259962, {	-- Fimbo Greasemitz
				coord = { 79.0, 54.2, MAP.RIVERGLADES },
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
			n(260566, {	-- Fizzix Boomshot <Gunsmith>
				coord = { 78.6, 53.6, MAP.RIVERGLADES },
				sym = {{ "select", "itemID",
					3024,	-- BKP 2700 "Enforcer"
					3025,	-- BKP 42 "Ultra"
					3023,	-- Large Bore Blunderbuss
				}},
				groups = {
					i(18650),	-- Schematic: EZ-Thro Dynamite II (RECIPE!)
				},
			}),
			n(255897, {	-- Friz Frazzlespark <Specialty Goods>
				coord = { 77.1, 52.9, MAP.RIVERGLADES },
				sym = {{ "select", "itemID",
					-- Weapons
					2520,	-- Broadsword
					2521,	-- Flamberge
					2522,	-- Crescent Axe
					2523,	-- Bullova
					3108,	-- Heavy Throwing Dagger
					2524,	-- Truncheon
					2525,	-- War Hammer
					2526,	-- Main Gauche
					2527,	-- Battle Staff
					-- General Goods
					11284,	-- Accurate Slugs
					4498,	-- Brown Leather Satchel
					8925,	-- Crystal Vial
					3137,	-- Deadly Throwing Axe
					3371,	-- Empty Vial
					15326,	-- Gleaming Throwing Axe
					4497,	-- Heavy Brown Bag
					2519,	-- Heavy Shot
					11285,	-- Jagged Arrow
					3107,	-- Keen Throwing Knife
					3372,	-- Leaded Vial
					1205,	-- Melon Juice
					1645,	-- Moonberry Juice
					3030,	-- Razor Arrow
					159,	-- Refreshing Spring Water
					2515,	-- Sharp Arrow
					3135,	-- Sharp Throwing Axe
					4470,	-- Simple Wood
					3033,	-- Solid Shot
					11291,	-- Star Wood
					1708,	-- Sweet Nectar
					15327,	-- Wicked Throwing Dagger
					-- Poison Supplies
					-- Not included.
				}},
				groups = bubbleDownClassicRep(2827, {	-- Powderfuse
					{	-- Neutral

					}, {	-- Friendly
						i(276200),	-- Crawler's Clackers
						i(276202),	-- Disengagement Ring
						i(276201),	-- Misplaced Pantaloons
					}, {	-- Honored
						i(276203),	-- Primitive Fishing Pole
						i(276204),	-- Thrash's Trash
					}, {	-- Revered
						i(276199),	-- Haughty Fellow's Monocle
					}, {	-- Exalted
					},
				}),
			}),
			n(272435, {	-- Goren Grayfellow <Armorer>
				coord = { 37.7, 76.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_AUGMENTED_CHAIN,	-- Augmented Chain
						SymSelector.VENDOR_RUSSET,	-- Russet
						SymSelector.VENDOR_STUDDED,	-- Studded
					},
					{ "pop" },
					{ "select", "itemID",
						17189,	-- Metal Buckler
						2448,	-- Heavy Pavise
						2463,	-- Studded Doublet
					},
				},
			}),
			n(260487, {	-- Gritta Chumwater <Fisherman>
				coord = { 78.4, 55.1, MAP.RIVERGLADES },
				sym = {{ "select", "itemID",
					6330,	-- Recipe: Bristle Whisker Catfish (RECIPE!)
					6368,	-- Recipe: Rainbow Fin Albacore (RECIPE!)
				}},
				groups = {
					i(271657),	-- Fresh Chum
				},
			}),
			n(255895, {	-- Grizzek <General Goods>
				coord = { 76.6, 53.3, MAP.RIVERGLADES },
				sym = {{ "select", "itemID",
					11284,	-- Accurate Slugs
					4498,	-- Brown Leather Satchel
					3137,	-- Deadly Throwing Axe
					15326,	-- Gleaming Throwing Axe
					4497,	-- Heavy Brown Bag
					2519,	-- Heavy Shot
					3108,	-- Heavy Throwing Dagger
					1179,	-- Ice Cold Milk
					11285,	-- Jagged Arrow
					3107,	-- Keen Throwing Knife
					1205,	-- Melon Juice
					1645,	-- Moonberry Juice
					3030,	-- Razor Arrow
					159,	-- Refreshing Spring Water
					2515,	-- Sharp Arrow
					3135,	-- Sharp Throwing Axe
					4470,	-- Simple Wood
					3033,	-- Solid Shot
					11291,	-- Star Wood
					1708,	-- Sweet Nectar
					15327,	-- Wicked Throwing Dagger
				}},
				groups = {
					i(16767),	-- Recipe: Undermine Clam Chowder (RECIPE!)
				},
			}),
			n(263440, {	-- Hamur
				coord = { 67.2, 21.6, MAP.RIVERGLADES },
				sym = {
					{ "select", "itemID",
						2527,	-- Battle Staff
						2524,	-- Truncheon
						2525,	-- War Hammer
					},
				},
			}),
			n(255894, {	-- Innkeeper Zizplink <Innkeeper>
				coord = { 78.8, 54.0, MAP.RIVERGLADES },
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_FOOD_DRINK,	-- Drink
						SymSelector.VENDOR_FOOD_MEAT,	-- Meat
					},
					{ "pop" },
				},
				groups = {
					i(18046),	-- Recipe: Tender Wolf Steak (RECIPE!)
				},
			}),
			n(270570, {	-- Justine Kai <Quartermaster>
				coord = { 64.0, 80.6, MAP.RIVERGLADES },
				sym = {{ "select", "itemID",
					926,	-- Battle Axe
					2025,	-- Bearded Axe
					1198,	-- Claymore
					2029,	-- Cleaver
					2451,	-- Crested Heater Shield
					851,	-- Cutlass
					922,	-- Dacian Falx
					927,	-- Double Axe
					2024,	-- Espadon
					925,	-- Flail
					1197,	-- Giant Mace
					2030,	-- Gnarled Staff
					2028,	-- Hammer
					853,	-- Hatchet
					2448,	-- Heavy Pavise
					2207,	-- Jambiya
					2446,	-- Kite Shield
					2209,	-- Kris
					2445,	-- Large Metal Shield
					928,	-- Long Staff
					923,	-- Longsword
					852,	-- Mace
					924,	-- Maul
					17189,	-- Metal Buckler
					17190,	-- Ornate Buckler
					2208,	-- Poniard
					854,	-- Quarter Staff
					17192,	-- Reinforced Targe
					17188,	-- Ringed Buckler
					2026,	-- Rock Hammer
					2027,	-- Scimitar
					1196,	-- Tabar
				}},
				groups = {
					i(4817),	-- Blessed Claymore
					i(4818),	-- Executioner's Sword
				},
			}),
			n(260565, {	-- Kor'gar <Engineering Supplies>
				coord = { 77.6, 50.8, MAP.RIVERGLADES },
				groups = {
					i(271653),	-- Goblin Degreaser
					i(16046),	-- Schematic: Masterwork Target Dummy (RECIPE!)
					i(16047),	-- Schematic: Thorium Tube (RECIPE!)
				},
			}),
			n(260560, {	-- Fimbo Greasemitz <Poison Vendor>
				coord = { 76.8, 51.1, MAP.RIVERGLADES },
				groups = {
					i(271654),	-- Expired Poison
				},
			}),
			n(256657, {	-- Kreza Darkthorn <Weaponsmith & Armorcrafter>
				coord = { 59.8, 46.0, MAP.RIVERGLADES },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_AUGMENTED_CHAIN,	-- Augmented Chain
						SymSelector.VENDOR_RUSSET,	-- Russet
						SymSelector.VENDOR_STUDDED,	-- Studded
					},
					{ "pop" },
					{ "select", "itemID",
						2527,	-- Battle Staff
						2520,	-- Broadsword
						2523,	-- Bullova
						2522,	-- Crescent Axe
						2521,	-- Flamberge
						2448,	-- Heavy Pavise
						2526,	-- Main Gauche
						17189,	-- Metal Buckler
						2524,	-- Truncheon
						2525,	-- War Hammer
					},
				},
			}),
			n(263326, {	-- Madam Swyndle <Agent of the Black Market>
				coord = { 78.3, 51.8, MAP.RIVERGLADES },
				sym = { SymSelector.select("BMAH") },	-- Select BMAH header
			}),
			n(260343, {	-- Maka <General Goods>
				coord = { 58.2, 45.8, MAP.RIVERGLADES },
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					3137,	-- Deadly Throwing Axe
					15326,	-- Gleaming Throwing Axe
					3108,	-- Heavy Throwing Dagger
					3107,	-- Keen Throwing Knife
					3135,	-- Sharp Throwing Axe
					15327,	-- Wicked Throwing Dagger
				}},
			}),
			n(259860, {	-- Martha Wellsworth <General Goods>
				coord = { 64.2, 84.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					11284,	-- Accurate Slugs
					4498,	-- Brown Leather Satchel
					3137,	-- Deadly Throwing Axe
					15326,	-- Gleaming Throwing Axe
					4497,	-- Heavy Brown Bag
					2519,	-- Heavy Shot
					3108,	-- Heavy Throwing Dagger
					1179,	-- Ice Cold Milk
					11285,	-- Jagged Arrow
					3107,	-- Keen Throwing Knife
					1205,	-- Melon Juice
					1645,	-- Moonberry Juice
					3030,	-- Razor Arrow
					159,	-- Refreshing Spring Water
					2515,	-- Sharp Arrow
					3135,	-- Sharp Throwing Axe
					4470,	-- Simple Wood
					3033,	-- Solid Shot
					11291,	-- Star Wood
					1708,	-- Sweet Nectar
					15327,	-- Wicked Throwing Dagger
				}},
				groups = {
					i(251460),	-- Plans: Mithril Warhammer (RECIPE!)
					i(274977),	-- Recipe: Plain Ol' Paletusk (RECIPE!)
				},
			}),
			n(272646, {	-- Miranda Turner <Cooking Supplier>
				coord = { 63.6, 82.6, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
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
			n(263384, {	-- Mister Graphed <Agent of the Black Market>
				coord = { 78.1, 51.9, MAP.RIVERGLADES },
				groups = {
					i(271871, {	-- Gift of Galloping
						cost = 1500000,	-- 150g
					}),
					i(12363),	-- Arcane Crystal
					i(249425),	-- Bauxite
					i(13468),	-- Black Lotus
					i(248822),	-- Death Lotus
					i(248819),	-- Fel Crystal
					i(249399),	-- Frilled Lichen
					i(249426),	-- Pitchblende
					i(249427),	-- Pristine Leather
					i(249428),	-- Pristine Hide
					i(249429),	-- Pristine Scale
					i(249391),	-- Pyrite
					i(249424),	-- Rosecap
					i(249274),	-- Stranglevine
					i(248820),	-- Torbernite
				},
			}),
			n(259861, {	-- Paige Armstrong
				coord = { 64.3, 82.0, MAP.RIVERGLADES },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_AUGMENTED_CHAIN,	-- Augmented Chain
						SymSelector.VENDOR_RUSSET,	-- Russet
						SymSelector.VENDOR_STUDDED,	-- Studded
					},
					{ "pop" },
					{ "select", "itemID",
						2463,	-- Studded Doublet
						17189,	-- Metal Buckler
						2448,	-- Heavy Pavise
						2520,	-- Broadsword
						2521,	-- Flamberge
						2522,	-- Crescent Axe
						2523,	-- Bullova
						2524,	-- Truncheon
						2525,	-- War Hammer
						2526,	-- Main Gauche
						2527,	-- Battle Staff
					},
				},
			}),
			n(6568, {	-- Vizzklick <Tailoring Supplies>
				coord = { 77.3, 51.3, MAP.RIVERGLADES },
				sym = {
					SymSelector.select("VENDOR_TAILORING_REAGENT_BAGS"),
					{ "pop" },
				},
				groups = {
					i(7088),	-- Pattern: Crimson Silk Robe (RECIPE!)
					i(21358),	-- Pattern: Soul Pouch (RECIPE!)
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(263930, {	-- Farholde Scouting Report (QS!)
				cr = 257079,	-- Cavalry Scout Alturin
				coords = {
					{ 53.6, 57.8, MAP.RIVERGLADES },
					{ 54.2, 59.0, MAP.RIVERGLADES },
					{ 55.0, 60.0, MAP.RIVERGLADES },
					{ 55.0, 61.6, MAP.RIVERGLADES },
					{ 55.1, 61.0, MAP.RIVERGLADES },
					{ 55.8, 71.2, MAP.RIVERGLADES },
					{ 56.2, 72.0, MAP.RIVERGLADES },
					{ 56.4, 68.8, MAP.RIVERGLADES },
					{ 56.8, 73.4, MAP.RIVERGLADES },
					{ 57.1, 66.1, MAP.RIVERGLADES },
					{ 57.3, 64.9, MAP.RIVERGLADES },
					{ 57.6, 65.3, MAP.RIVERGLADES },
					{ 57.8, 75.4, MAP.RIVERGLADES },
					{ 58.2, 76.0, MAP.RIVERGLADES },
					{ 58.8, 76.8, MAP.RIVERGLADES },
					{ 60.0, 78.4, MAP.RIVERGLADES },
					{ 60.2, 78.8, MAP.RIVERGLADES },
					{ 61.4, 80.4, MAP.RIVERGLADES },
				},
			}),
		}),
	},
});
