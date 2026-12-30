---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local FOUND_ON_THE_TABLE_NEXT_TO_ARCHMAGE_ARUGAL_CE3D3_DESCRIPTION = createLocalizationString({
	readable = "Found on the table next to Archmage Arugal in Shadowfang Keep.",
	constant = "FOUND_ON_THE_TABLE_NEXT_TO_ARCHMAGE_ARUGAL_CE3D3_DESCRIPTION",
	export = true,
	text = {
		en = "Found on the table next to Archmage Arugal in Shadowfang Keep.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在影牙城堡的大法师阿鲁高旁边的桌子上找到。",
		-- TODO: tw = "",
	},
});
local AFTER_COMPLETING_THE_HORN_OF_XELTHOS_REACH_LEVEL_DESCRIPTION = createLocalizationString({
	readable = "After completing The Horn of Xelthos, reach level 30 and enter a major city to receive...",
	constant = "AFTER_COMPLETING_THE_HORN_OF_XELTHOS_REACH_LEVEL_DESCRIPTION",
	export = true,
	text = {
		en = "After completing The Horn of Xelthos, reach level 30 and enter a major city to receive a letter from 'C'. You can then pick this up at the Dead Drop in Silverpine Forest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成“泽尔索斯号角”后，达到30级并进入一座主要城市，就会收到一封来自“C”的信。然后你就可以在银松森林的密件投放点取得它。",
		-- TODO: tw = "",
	},
});

maproot(MAP.EASTERN_KINGDOMS, MAP.SILVERPINE_FOREST, {
	lore = "Silverpine Forest is a vast ancient wood that runs along Lordaeron's rugged western coast. The land ranges from fairly flat to hilly, and is nestled among even taller mountains. The forest is eerily silent save for the occasional unnatural howling echoing among the trees. Mossy overhangs shiver in the cold breeze, and the trees are all sickly or dying. Dilapidated farmsteads and abandoned mines dot the land, home now to the darker denizens of the woods.\n\nThis woodland is haunted and wild, characterized by its tall, silver-barked pines towering over grassy knolls. The Alliance once protected Silverpine Forest when it was verdant and lively. Now the place is shrouded in ghostly mists. Forsaken control the northern forest. What remains of the human population retains control of the southern forest, but they are desperate and their forces thinly stretched. Dalaran sends frequent expeditions into Silverpine to defend these people and study the undead plague and worgen curse — a mysterious affliction that causes its victims to transform into bloodthirsty, lycanthropic worgen when the moon rises.",
	icon = 236830,
	groups = {
		n(ACHIEVEMENTS, {
			ach(769),	-- Explore Silverpine Forest
		}),
		explorationHeader({
			exploration(233),	-- Ambermill
			exploration(231),	-- Beren's Peril
			exploration(213),	-- Deep Elem Mine
			exploration(172),	-- Fenris Isle
			exploration(238),	-- Malden's Orchard
			exploration(928),	-- North Tide's Hollow
			exploration(229),	-- Olsen's Farthing
			exploration(204),	-- Pyrewood Village
			exploration(236),	-- Shadowfang Keep
			exploration(232),	-- The Dawning Isles
			exploration(240),	-- The Dead Field
			exploration(237),	-- The Decrepit Ferry
			exploration(230),	-- The Greymane Wall
			exploration(239),	-- The Ivar Patch
			exploration(228),	-- The Sepulcher
			exploration(927),	-- The Shining Strand
			exploration(226),	-- The Skittering Dark
			exploration(227),	-- Valgan's Field
		}),
		n(FLIGHT_PATHS, {
			fp(10, {	-- The Sepulcher, Silverpine Forest
				cr = 2226,	-- Karos Razok <Bat Handler>
				coord = { 45.6, 42.6, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
			}),
		}),
		lockpicking({
			o(103815, {	-- Ambermill Strongbox
				coord = { 63.7, 65.2, MAP.SILVERPINE_FOREST },
				requireSkill = LOCKPICKING,
				learnedAt = 1,
			}),
		}),
		n(PROFESSIONS, {
			prof(ALCHEMY, {
				n(1937, {	-- Apothecary Renferrel <Royal Apothecary Society>
					sourceQuest = 91921,	-- Return to Quinn (Again)
					coord = { 42.8, 40.8, MAP.SILVERPINE_FOREST },
					sym = {
						SymSelector.select("ALCHEMY_DISCOLORED_POTIONS"),
						{"pop"},
					},
				}),
			}),
			prof(BLACKSMITHING, {
				n(3557, {	-- Guillaume Sorouy <Journeyman Blacksmith>
					coord = { 43.0, 40.4, MAP.SILVERPINE_FOREST },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("BLACKSMITHING_APPRENTICE"),
						{"pop"},
					},
				}),
			}),
			prof(MINING, {
				n(3555, {	-- Johan Focht <Miner>
					coord = { 43.4, 40.4, MAP.SILVERPINE_FOREST },
					races = HORDE_ONLY,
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
			q(91859, {	-- A Curious Pair
				sourceQuest = 91858,	-- Diplomatic Incident
				qg = 248840,	-- Trevan Rol
				coord = { 43.4, 41.0, MAP.SILVERPINE_FOREST },
				races = HORDE_PALADINS,
				classes = { PALADIN },
				lvl = 18,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(91860, {	-- A Grim Fate
				sourceQuest = 91859,	-- A Curious Pair
				qg = 259611,	-- Deathguard Baldren
				coord = { 45.6, 41.8, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_PALADINS,
				classes = { PALADIN },
				lvl = 18,
			}),
			q(530, {	-- A Husband's Revenge
				sourceQuest = 441,	-- Raleigh and the Undercity
				qg = 2050,	-- Raleigh Andrean
				coord = { 62.0, 43.0, MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Valdred's Hands
						provider = { "i", 3613 },	-- Valdred's Hands
						coord = { 46.4, 84.6, MAP.SILVERPINE_FOREST },
						cr = 2332,	-- Valdred Moray
					}),
					i(3235),	-- Ring of Scorn
				},
			}),
			q(95036, {	-- A Moon-Kissed Blade
				sourceQuest = 95034,	-- The Debt
				qg = 259620,	-- Lumina Windsinger
				coord = { 43.2, 41.0, MAP.SILVERPINE_FOREST },
				maps = { MAP.ASHENVALE, MAP.BLACKFATHOM_DEEPS, MAP.DEADMINES, MAP.SHADOWFANG_KEEP },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_PALADINS,
				classes = { PALADIN },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Trevan's Weapon Notes
						provider = { "i", 267454 },	-- Trevan's Weapon Notes
						coord = { 43.4, 41.0, MAP.SILVERPINE_FOREST },
						cr = 248840,	-- Trevan Rol
					}),
					objective(2, {	-- 0/1 Whitestone Oak Lumber
						provider = { "i", 6994 },	-- Whitestone Oak Lumber
						cr = 641,	-- Goblin Woodcarver
					}),
					objective(3, {	-- 0/1 Enchanted Silver Ingot
						providers = {
							{ "i", 267361 },	-- Enchanted Silver Ingot
							{ "o", 629065 },	-- Enchanted Silver Ingot
						},
						description = FOUND_ON_THE_TABLE_NEXT_TO_ARCHMAGE_ARUGAL_CE3D3_DESCRIPTION,
					}),
					q(95042, {	-- Seeking the Kor Gem
						qg = 259649,	-- Ulric Frostveil
						coord = { 11.8, 34.4, MAP.ASHENVALE },
						timeline = { TIMELINE.ADDED_1_60_1 },
						races = HORDE_PALADINS,
						classes = { PALADIN },
						repeatable = true,
						lvl = 20,
						groups = {
							objective(1, {	-- 0/1 Corrupted Kor Gem
								provider = { "i", 6995 },	-- Corrupted Kor Gem
								crs = {
									4803,	-- Blackfathom Oracle
									4805,	-- Blackfathom Sea Witch
									4802,	-- Blackfathom Tide Priestess
								},
							}),
							objective(4, {	-- 0/1 Purified Kor Gem
								provider = { "i", 272448 },	-- Purified Kor Gem
								questID = 95036,	-- A Moon-Kissed Blade
							}),
						},
					}),
				},
			}),
			q(447, {	-- A Recipe For Death (1/3)
				qg = 1937,	-- Apothecary Renferrel
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/6 Grizzled Bear Heart
						provider = { "i", 3253 },	-- Grizzled Bear Heart
						crs = {
							1778,	-- Ferocious Grizzled Bear
							1797,	-- Giant Grizzled Bear
							12432,	-- Old Vicejaw
						},
					}),
					objective(2, {	-- 0/6 Skittering Blood
						provider = { "i", 3254 },	-- Skittering Blood
						crs = {
							12433,	-- Krethis Shadowspinner
							1781,	-- Mist Creeper
							1780,	-- Moss Stalker
						},
					}),
					i(3448),	-- Senggin Root
				},
			}),
			q(450, {	-- A Recipe For Death (2/3)
				sourceQuest = 447,	-- A Recipe For Death (1/3)
				qg = 2055,	-- Master Apothecary Faranell
				coord = { 48.6, 69.4, MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Berard's Journal
						providers = {
							{ "i", 3255 },	-- Berard's Journal
							{ "o", 1594 },	-- Berard's Bookshelf
						},
						coord = { 43.0, 73.3, MAP.SILVERPINE_FOREST },
					}),
				},
			}),
			q(451, {	-- A Recipe For Death (3/3)
				sourceQuest = 450,	-- A Recipe For Death (2/3)
				qg = 1937,	-- Apothecary Renferrel
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 9,
				sym = {{ "select", "itemID",
					2458,	-- Elixir of Minor Fortitude
					2459,	-- Swiftness Potion
				}},
				groups = {
					objective(1, {	-- 0/6 Lake Skulker Moss
						provider = { "i", 3256 },	-- Lake Skulker Moss
						crs = {
							1954,	-- Elder Lake Skulker
							1953,	-- Lake Skulker
						},
					}),
					objective(2, {	-- 0/6 Lake Creeper Moss
						provider = { "i", 3257 },	-- Lake Creeper Moss
						crs = {
							1956,	-- Elder Lake Creeper
							1955,	-- Lake Creeper
						},
					}),
					objective(3, {	-- 0/1 Hardened Tumor
						provider = { "i", 3258 },	-- Hardened Tumor
						crs = {
							1909,	-- Vile Fin Lakestalker
							1908,	-- Vile Fin Oracle
							1957,	-- Vile Fin Shorecreeper
							1767,	-- Vile Fin Shredder
							1958,	-- Vile Fin Tidecaller
							1768,	-- Vile Fin Tidehunter
						},
					}),
					i(3451),	-- Nightglow Concoction
					i(3582),	-- Acidproof Cloak
					i(276723, {	-- Wise Gauntlets
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(479, {	-- Ambermill Investigations
				sourceQuest = 482,	-- Dalaran's Intentions
				qg = 2121,	-- Shadow Priest Allister
				coord = { 44.0, 41.0, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/8 Dalaran Pendant
						provider = { "i", 3354 },	-- Dalaran Pendant
						crs = {
							1915,	-- Dalaran Conjuror
							1914,	-- Dalaran Mage
							1912,	-- Dalaran Protector
						},
					}),
				},
			}),
			q(95111, {	-- An Underrated Talent
				sourceQuest = 95036,	-- A Moon-Kissed Blade
				qg = 248840,	-- Trevan Rol
				coord = { 43.4, 41.0, MAP.SILVERPINE_FOREST },
				races = HORDE_PALADINS,
				classes = { PALADIN },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
				qi = 268192,	-- Bundle of Blacksmithing Materials (QI!)
			}),
			q(422, {	-- Arugal's Folly (1/5)
				sourceQuest = 421,	-- Prove Your Worth
				qg = 1938,	-- Dalar Dawnweaver
				coord = { 44.2, 39.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Remedy of Arugal
						providers = {
							{ "i", 3155 },	-- Remedy of Arugal
							{ "o", 1571 },	-- Dusty Spellbooks
						},
						coord = { 52.8, 28.4, MAP.SILVERPINE_FOREST },
					}),
				},
			}),
			q(423, {	-- Arugal's Folly (2/5)
				sourceQuest = 422,	-- Arugal's Folly (1/5)
				qg = 1938,	-- Dalar Dawnweaver
				coord = { 44.2, 39.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/6 Glutton Shackle
						provider = { "i", 3156 },	-- Glutton Shackle
						cr = 1779,	-- Moonrage Glutton
					}),
					objective(2, {	-- 0/3 Darksoul Shackle
						provider = { "i", 3157 },	-- Darksoul Shackle
						cr = 1782,	-- Moonrage Darksoul
					}),
				},
			}),
			q(424, {	-- Arugal's Folly (3/5)
				sourceQuest = 423,	-- Arugal's Folly (2/5)
				qg = 1938,	-- Dalar Dawnweaver
				coord = { 44.2, 39.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Head of Grimson
						provider = { "i", 3634 },	-- Head of Grimson
						coord = { 58.6, 44.8, MAP.SILVERPINE_FOREST },
						cr = 1972,	-- Grimson the Pale
					}),
				},
			}),
			q(99, {	-- Arugal's Folly (4/5)
				sourceQuest = 424,	-- Arugal's Folly (3/5)
				qg = 1938,	-- Dalar Dawnweaver
				coord = { 44.2, 39.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/6 Pyrewood Shackle
						provider = { "i", 3218 },	-- Pyrewood Shackle
						crs = {
							3529,	-- Moonrage Armorer
							1896,	-- Moonrage Elder
							3533,	-- Moonrage Leatherworker
							1893,	-- Moonrage Sentry
							3531,	-- Moonrage Tailor
							1892,	-- Moonrage Watcher
							3528,	-- Pyrewood Armorer
							1895,	-- Pyrewood Elder
							3532,	-- Pyrewood Leatherworker
							1894,	-- Pyrewood Sentry
							3530,	-- Pyrewood Tailor
							1891,	-- Pyrewood Watcher
						},
					}),
					i(3586),	-- Logsplitter
					i(3570),	-- Bonegrinding Pestle
					i(5242),	-- Cinder Wand
				},
			}),
			q(98298, {	-- Arugal's Folly (5/5)
				sourceQuest = 99,	-- Arugal's Folly (4/5)
				qg = 1938,	-- Dalar Dawnweaver
				coord = { 44.2, 39.81, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/6 Worgen Bits
						provider = { "i", 280375 },	-- Worgen Bits
						cr = 1924,	-- Moonrage Bloodhowler
					}),
					i(281315),	-- Foulfur Gloves
				},
			}),
			q(442, {	-- Assault on Fenris Isle
				sourceQuest = 448,	-- Report to Hadrec
				qg = 1952,	-- High Executor Hadrec
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Thule's Head
						provider = { "i", 3623 },	-- Thule's Head
						coord = { 65.6, 24.6, MAP.SILVERPINE_FOREST },
						cr = 1947,	-- Thule Ravenclaw
					}),
					i(3461),	-- High Robe of the Adjudicator
					i(3462),	-- Talonstrike
					i(270020, {	-- Gnollhide Pants
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
					i(276722, {	-- Gnoll Shackles
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(516, {	-- Beren's Peril
				qg = 2121,	-- Shadow Priest Allister
				coord = { 44.0, 41.0, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 16,
				groups = {
					objective(1, {	-- 0/6 Ravenclaw Drudger slain
						provider = { "n", 1974 },	-- Ravenclaw Drudger
					}),
					objective(2, {	-- 0/6 Ravenclaw Guardian slain
						provider = { "n", 1973 },	-- Ravenclaw Guardian
					}),
					i(5252),	-- Wand of Decay
				},
			}),
			q(477, {	-- Border Crossings
				qg = 2121,	-- Shadow Priest Allister
				provider = { "o", 1627 },	-- Dalaran Crate
				coord = { 44.0, 41.0, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(94505, {	-- Call of Water
				qg = 5895,	-- Minor Manifestation of Water
				coord = { 38.65, 44.58, MAP.SILVERPINE_FOREST },
				races = ALLIANCE_SHAMANS,
				classes = { SHAMAN },
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
				qi = 7813,	-- Shard of Water (QI!)
				groups = { i(5177) },	-- Water Totem
			}),
			q(481, {	-- Dalar's Analysis
				sourceQuest = 478,	-- Maps and Runes
				qg = 2121,	-- Shadow Priest Allister
				qi = 3353,	-- Rune-inscribed Pendant
				coord = { 44.0, 41.0, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(482, {	-- Dalaran's Intentions
				sourceQuest = 481,	-- Dalar's Analysis
				qg = 1938,	-- Dalar Dawnweaver
				coord = { 44.2, 39.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(435, {	-- Escorting Erland
				qg = 1978,	-- Deathstalker Erland
				coord = { 56.2, 9.2, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Erland must reach Rane Yorick
						provider = { "n", 1978 },	-- Deathstalker Erland
					}),
					i(3455),	-- Deathstalker Shortsword
				},
			}),
			q(91861, {	-- Into Fenris Keep
				sourceQuest = 91860,	-- A Grim Fate
				provider = { "o", 566037 },	-- Charred Remains
				coord = { 65.0, 34.2, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_PALADINS,
				classes = { PALADIN },
				lvl = 18,
			}),
			q(425, {	-- Ivar the Foul
				sourceQuest = 91921,	-- Return to Quinn (Again)
				qg = 1950,	-- Rane Yorick
				coord = { 53.4, 13.4, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Ivar's Head
						provider = { "i", 3621 },	-- Ivar's Head
						coord = { 51.8, 13.8, MAP.SILVERPINE_FOREST },
						cr = 1971,	-- Ivar the Foul
					}),
					i(3453),	-- Quilted Bracers
					i(3583),	-- Weathered Belt
				},
			}),
			q(493, {	-- Journey to Hillsbrad Foothills
				qg = 1937,	-- Apothecary Renferrel
				qi = 3468,	-- Renferrel's Findings
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 19,
			}),
			q(428, {	-- Lost Deathstalkers
				qg = 1952,	-- High Executor Hadrec
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 10,
			}),
			q(91862, {	-- Lumina Windsinger
				qg = 248755,	-- Lumina Windsinger
				coord = { 64.0, 34.0, MAP.SILVERPINE_FOREST },
				races = HORDE_PALADINS,
				classes = { PALADIN },
				lvl = 18,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- 0/1 Fenris Isle Key
						provider = { "i", 267412 },	-- Fenris Isle Key
						crs = {
							1943,	-- Raging Rot Hide
							1944,	-- Rot Hide Bruiser
							1942,	-- Rot Hide Savage
							1948,	-- Snarlmane
						},
					}),
				},
			}),
			q(478, {	-- Maps and Runes
				sourceQuest = 477,	-- Border Crossings
				provider = { "o", 1627 },	-- Dalaran Crate
				qi = 3353,	-- Rune-inscribed Pendant (PQI!)
				coord = { 49.9, 60.4, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(95140, {	-- Old Fire-Eye
				sourceQuest = 95126,	-- The Moonsilver Blade
				qg = 259620,	-- Lumina Windsinger
				coord = { 43.2, 41.0, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_PALADINS,
				classes = { PALADIN },
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Old Fire-Eye slain
						provider = { "n", 259897 },	-- Old Fire-Eye
						coords = {
							{ 43.4, 81.4, MAP.SILVERPINE_FOREST },
							{ 46.4, 83.5, MAP.SILVERPINE_FOREST },
							{ 49.2, 84.5, MAP.SILVERPINE_FOREST },
							{ 49.6, 87.2, MAP.SILVERPINE_FOREST },
							{ 50.4, 81.2, MAP.SILVERPINE_FOREST },
						},
					}),
					objective(2, {	-- 0/1 Moonsilver Blade
						provider = { "i", 268484 },	-- Moonsilver Blade
					}),
					i(267369),	-- Wolfsbane
				},
			}),
			q(421, {	-- Prove Your Worth
				qg = 1938,	-- Dalar Dawnweaver
				coord = { 44.2, 39.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/5 Moonrage Whitescalp slain
						provider = { "n", 1769 },	-- Moonrage Whitescalp
					}),
				},
			}),
			q(452, {	-- Pyrewood Ambush
				qg = 2058,	-- Deathstalker Faerleia
				coord = { 46.4, 74.2, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					i(3450),	-- Faerleia's Shield
					i(2818),	-- Stretched Leather Trousers
					i(3449),	-- Mystic Shawl
				},
			}),
			q(441, {	-- Raleigh and the Undercity
				sourceQuest = 440,	-- The Engraved Ring
				qg = 1499,	-- Magistrate Sevren
				qi = 3234,	-- Deliah's Ring
				coord = { 61.2, 50.8, MAP.TIRISFAL_GLADES },
				maps = { MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(448, {	-- Report to Hadrec
				sourceQuest = 446,	-- Thule Ravenclaw
				qg = 1937,	-- Apothecary Renferrel
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				sym = {{ "select", "itemID",
					3240,	-- Coarse Weightstone
					2863,	-- Coarse Sharpening Stone
					2313,	-- Medium Armor Kit
				}},
			}),
			q(460, {	-- Resting in Pieces
				qs = 3317,	-- A Talking Head (QS!)
				provider = { "o", 1599 },	-- Shallow Grave
				coord = { 65.2, 32.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 12,
			}),
			q(430, {	-- Return to Quinn
				sourceQuest = 429,	-- Wild Hearts
				qg = 1937,	-- Apothecary Renferrel
				qi = 3165,	-- Quinn's Potion
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(91921, {	-- Return to Quinn (Again)
				sourceQuests = { 91920 },	-- Wild Eyes
				qg = 1937,	-- Apothecary Renferrel <Royal Apothecary Society>
				coord = { 42.8, 40.86, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				timeline = { TIMELINE.ADDED_1_60_1 },
				qi = 248930,	-- Quinn's Potion (QI!)
			}),
			q(6323, {	-- Ride to the Undercity
				sourceQuest = 6321,	-- Supplying the Sepulcher / Supplying Brill [CATA+]
				qg = 2226,	-- Karos Razok
				qi = 16209,	-- Podrig's Order
				coord = { 45.6, 42.4, MAP.SILVERPINE_FOREST },
				races = { UNDEAD },
				lvl = 10,
			}),
			q(439, {	-- Rot Hide Clues
				sourceQuest = 438,	-- The Decrepit Ferry
				provider = { "o", 1593 },	-- Corpse Laden Boat
				qi = 3234,	-- Deliah's Ring (PQI!)
				coord = { 58.4, 34.9, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(443, {	-- Rot Hide Ichor
				sourceQuest = 439,	-- Rot Hide Clues
				qg = 1952,	-- High Executor Hadrec
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/8 Rot Hide Ichor
						provider = { "i", 3236 },	-- Rot Hide Ichor
						crs = {
							1943,	-- Raging Rot Hide
							1944,	-- Rot Hide Bruiser
							1939,	-- Rot Hide Brute
							1940,	-- Rot Hide Plague Weaver
							1942,	-- Rot Hide Savage
						},
					}),
				},
			}),
			q(444, {	-- Rot Hide Origins
				sourceQuest = 443,	-- Rot Hide Ichor
				qg = 1937,	-- Apothecary Renferrel
				qi = 3237,	-- Sample Ichor
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(3221, {	-- Speak with Renferrel
				sourceQuest = 449,	-- The Deathstalkers' Report
				qg = 1952,	-- High Executor Hadrec
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(98299, {	-- Stop the Spread
				sourceQuest = 99,	-- Arugal's Folly (4/5)
				qg = 1938,	-- Dalar Dawnweaver
				coord = { 44.2, 39.81, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 9,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- Haggard Refugee
						provider = { "n", 2053 },	-- Haggard Refugee
					}),
					objective(2, {	-- Sickly Refugee
						provider = { "n", 2054 },	-- Sickly Refugee
					}),
				},
			}),
			q(6321, {	-- Supplying the Sepulcher / Supplying Brill [CATA+]
				qg = 6389,	-- Deathguard Podrig
				qi = 16209,	-- Podrig's Order
				coord = { 43.4, 41.6, MAP.SILVERPINE_FOREST },
				races = { UNDEAD },
				lvl = 10,
			}),
			q(437, {	-- The Dead Fields
				qg = 1952,	-- High Executor Hadrec
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Essence of Nightlash
						providers = {
							{ "i", 3622 },	-- Essence of Nightlash
							{ "n", 1773 },	-- Rot Hide Mystic
							{ "n", 1772 },	-- Rot Hide Gladerunner
						},
						description = [[~L.YOU_MUST_KILL_ROT_HIDE_MYSTICS_AND_ROT_DESCRIPTION]],
						coord = { 45.8, 20.4, MAP.SILVERPINE_FOREST },
						cr = 1983,	-- Nightlash
					}),
					i(3454),	-- Reconnaissance Boots
				},
			}),
			q(449, {	-- The Deathstalkers' Report
				sourceQuest = 435,	-- Escorting Erland
				qg = 1950,	-- Rane Yorick
				qi = 3252,	-- Deathstalker Report
				coord = { 53.4, 13.4, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(95034, {	-- The Debt
				qg = 259620,	-- Lumina Windsinger
				coord = { 43.2, 41.0, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_PALADINS,
				classes = { PALADIN },
				lvl = 18,
				groups = {
					objective(1, {	-- Speak with Lumina Windsinger
						cr = 259620,	-- Lumina Windsinger
						coord = { 43.2, 41.0, MAP.SILVERPINE_FOREST },
					}),
				},
			}),
			q(438, {	-- The Decrepit Ferry
				sourceQuest = 437,	-- The Dead Fields
				qg = 1952,	-- High Executor Hadrec
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(440, {	-- The Engraved Ring
				sourceQuest = 439,	-- Rot Hide Clues
				qg = 1952,	-- High Executor Hadrec
				qi = 3234,	-- Deliah's Ring
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				maps = { MAP.TIRISFAL_GLADES },
				races = HORDE_ONLY,
				lvl = 10,
			}),
			q(78676, {	-- The Eye of Bhossca (1/2)
				sourceQuest = 78307,	-- The Horn of Xelthos (2/2)
				description = AFTER_COMPLETING_THE_HORN_OF_XELTHOS_REACH_LEVEL_DESCRIPTION,
				provider = { "o", 410369 },	-- Dead Drop
				coord = { 47.1, 71.1, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 25,
				groups = {
					objective(1, {	-- 0/1 Eye of Bhossca
						provider = { "i", 210953 },	-- Eye of Bhossca
					}),
				},
			}),
			q(78699, {	-- The Eye of Bhossca (2/2)
				sourceQuest = 78676,	-- The Eye of Bhossca (1/2)
				provider = { "o", 410369 },	-- Dead Drop
				coord = { 47.1, 71.1, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 25,
				groups = {
					i(277246),	-- Ruby-Adorned Blade
				},
			}),
			q(461, {	-- The Hidden Niche
				sourceQuest = 460,	-- Resting in Pieces
				provider = { "o", 1599 },	-- Shallow Grave
				qi = 3318,	-- Alaric's Remains (PQI!)
				coord = { 67.8, 24.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 12,
			}),
			q(78261, {	-- The Horn of Xelthos (1/2)
				provider = { "o", 410369 },	-- Dead Drop
				coord = { 47.1, 71.1, MAP.SILVERPINE_FOREST },
				maps = { MAP.SHADOWFANG_KEEP, MAP.STONETALON_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				groups = {
					objective(1, {	-- 0/1 Horn of Xelthos
						providers = {
							{ "i", 210183 },	-- Horn of Xelthos
							{ "o", 410528 },	-- Ornamented Chest
						},
					}),
					objective(2, {	-- Find Veenix
						cr = 4086,	-- Veenix <Venture Co. Merchant>
						coord = { 58.2, 51.6, MAP.STONETALON_MOUNTAINS },
					}),
				},
			}),
			q(78307, {	-- The Horn of Xelthos (2/2)
				sourceQuest = 78261,	-- The Horn of Xelthos (1/2)
				provider = { "o", 410369 },	-- Dead Drop
				coord = { 47.1, 71.1, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				groups = {
					i(277210),	-- Pyrewood Signet Ring
				},
			}),
			q(95885, {	-- The Offering of Blood
				sourceQuest = 95883,	-- The Tortured Soul
				provider = { "o", 645153 },	-- Offering Stone
				qi = 210713,	-- Tortured Soul (PQI!)
				coord = { 58.1, 69.8, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Tortured Soul slain
						providers = {
							{ "n", 212753 },	-- Tortured Soul
							{ "i", 210713 },	-- Tortured Soul
						},
						coord = { 58.0, 69.8, MAP.SILVERPINE_FOREST },
					}),
					i(281673),	-- Loop of Sacrifice
				},
			}),
			q(95884, {	-- The Offering Stone
				qs = 271343,	-- Note Scrap (QS!)
				coord = { 57.12, 71.02, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 20,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(95883, {	-- The Tortured Soul
				sourceQuest = 95884,	-- The Offering Stone
				provider = { "o", 645153 },	-- Offering Stone
				coord = { 58.1, 69.8, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Tortured Soul
						provider = { "i", 271350 },	-- Tortured Soul
						crs = {
							1974,	-- Ravenclaw Drudger
							1973,	-- Ravenclaw Guardian
						},
					}),
				},
			}),
			q(480, {	-- The Weaver
				sourceQuest = 479,	-- Ambermill Investigations
				qg = 2121,	-- Shadow Priest Allister
				coord = { 44.0, 41.0, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					-- FIX_ME!!!
					objective(1, {	-- 0/1 Ataeric's Staff
						provider = { "i", 3515 },	-- Ataeric's Staff
						cr = 2120,	-- Archmage Ataeric
					}),
					objective(1, {	-- 0/1 Ataeric's Staff
						provider = { "i", 3515 },	-- Ataeric's Staff
						coord = { 63.6, 64.0, MAP.SILVERPINE_FOREST },
						cr = 2120,	-- Archmage Ataeric
					}),
					i(3452),	-- Ceranium Rod
					i(3585),	-- Camouflaged Tunic
				},
			}),
			q(96204, {	-- The Windshaper's Wrath
				sourceQuest = 91862,	-- Lumina Windsinger
				qg = 248755,	-- Lumina Windsinger
				coord = { 65.4, 32.8, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_PALADINS,
				classes = { PALADIN },
				lvl = 18,
				groups = {
					objective(1, {	-- Escort Lumina Windsinger to safety
						provider = { "n", 248755 },	-- Lumina Windsinger
					}),
				},
			}),
			q(446, {	-- Thule Ravenclaw
				sourceQuest = 444,	-- Rot Hide Origins
				qg = 1498,	-- Bethor Iceshard
				qi = 3250,	-- Bethor's Scroll
				coord = { 84.2, 17.4, MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					i(3251),	-- Bethor's Potion
				},
			}),
			q(491, {	-- Wand to Bethor
				sourceQuest = 461,	-- The Hidden Niche
				provider = { "o", 112888 },	-- Dusty Shelf
				qi = 3425,	-- Woven Wand (PQI!)
				coord = { 65.3, 24.8, MAP.SILVERPINE_FOREST },
				maps = { MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					i(3457),	-- Stamped Trousers
					i(3458),	-- Rugged Mail Gloves
					i(3581),	-- Serrated Knife
				},
			}),
			q(95981, {	-- Watching the Roads
				qg = 2121,	-- Shadow Priest Allister
				coord = { 43.98, 40.93, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					objective(1, {	-- Dalaran Watcher
						provider = { "n", 1888 },	-- Dalaran Watcher
					}),
					objective(2, {	-- Dalaran Wizard
						provider = { "n", 1889 },	-- Dalaran Wizard
					}),
					i(281265),	-- Roadwatcher's Confidence
				},
			}),
			q(91920, {	-- Wild Eyes
				sourceQuests = { 430 },	-- Return to Quinn
				qg = 1951,	-- Quinn Yorick <Deathstalker>
				coord = { 53.43, 12.59, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 10,
				sym = {{ "select", "itemID", 4596 }},	-- Minor Discolored Healing Potion
				groups = {
					objective(1, {	-- Murloc Eye (3)
						cost = {{ "i", 730, 3 }},	-- 3x Murloc Eye
					}),
					i(4597),	-- Recipe: Minor Discolored Healing Potion (RECIPE!)
				},
			}),
			q(429, {	-- Wild Hearts
				sourceQuest = 428,	-- Lost Deathstalkers
				qg = 1950,	-- Rane Yorick
				coord = { 53.4, 13.4, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/6 Discolored Worg Heart
						provider = { "i", 3164 },	-- Discolored Worg Heart
						crs = {
							 1765,	-- Worg
							 1766,	-- Mottled Worg
							 1923,	-- Bloodsnout Worg
							12431,	-- Gorefang
						},
					}),
				},
			}),
			q(1359, {	-- Zinge's Delivery
				sourceQuest = 3221,	-- Speak with Renferrel
				qg = 1937,	-- Apothecary Renferrel
				qi = 10283,	-- Wolf Heart Sample
				coord = { 43.4, 40.8, MAP.SILVERPINE_FOREST },
				maps = { MAP.UNDERCITY },
				races = HORDE_ONLY,
				lvl = 10,
			}),
		}),
		n(RARES, {
			n(1920, {	-- Dalaran Spellscribe / Ambermill Spellscribe [CATA+]
				coord = { 63.4, 65.2, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				groups = {
					i(8491, {	-- Black Tabby Cat (PET!)
						description = [[~L.THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_HORDE_6B844_DESCRIPTION]],
					}),
					i(4437, {	-- Channeler's Staff
						description = [[~L.THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_HORDE_6B844_DESCRIPTION]],
					}),
					i(4436, {	-- Jewel-encrusted Sash
						description = [[~L.THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_HORDE_6B844_DESCRIPTION]],
					}),
				},
			}),
			n(12431, {	-- Gorefang
				coords = {
					{ 60.2, 10.0, MAP.SILVERPINE_FOREST },
					{ 47.6, 17.6, MAP.SILVERPINE_FOREST },
					{ 51.8, 19.6, MAP.SILVERPINE_FOREST },
					{ 48.0, 25.8, MAP.SILVERPINE_FOREST },
				},
				groups = {
					i(283361, {	-- Gorefang's Runners
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(12433, {	-- Krethis the Shadowspinner
				coords = {
					{ 35.6, 9.0, MAP.SILVERPINE_FOREST },
					{ 37.2, 15.6, MAP.SILVERPINE_FOREST },
				},
				groups = {
					i(1297),	-- Robes of the Shadowcaster
				},
			}),
			n(12432, {	-- Old Vicejaw
				coords = {
					{ 54.6, 52.0, MAP.SILVERPINE_FOREST },
					{ 51.6, 63.8, MAP.SILVERPINE_FOREST },
					{ 56.2, 62.4, MAP.SILVERPINE_FOREST },
				},
				groups = {
					i(283259, {	-- Bearhide Vicegrips
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(2283, {	-- Ravenclaw Regent
				coord = { 57.6, 69.8, MAP.SILVERPINE_FOREST },
				groups = {
					i(6628),	-- Raven's Claws
					i(5969),	-- Regent's Cloak
				},
			}),
			n(1944, {	-- Rot Hide Bruiser
				-- Moved to Tirisfall in 10.1.7
				coord = { 67.6, 24.4, MAP.SILVERPINE_FOREST },
				groups = {
					i(4439),	-- Bruiser Club
					i(5975),	-- Ruffian Belt
				},
			}),
			n(1948, {	-- Snarlmane
				coord = { 66.2, 25.0, MAP.SILVERPINE_FOREST },
				groups = {
					i(4445),	-- Flesh Carver
				},
			}),
		}),
		n(TREASURES, {
			o(410299, {	-- Arcane Secrets
				coord = { 43.4, 41.2, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				groups = {
					i(210177),	-- Ataeric: On Arcane Curiosities
				},
			}),
			o(409501, {	-- Dalaran Digest
				coord = { 63.4, 63.1, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(209844),	-- The Dalaran Digest, Vol. 23
				},
			}),
		}),
		n(VENDORS, {
			n(3552, {	-- Alexandre Lefevre <Leather Armor Merchant>
				coord = { 44.6, 39.2, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_TANNED_LEATHER"),	-- Tanned Leather
					{ "pop" },
				},
				groups = {
					i(4788, {	-- Agile Boots
						isLimited = true,
					}),
					i(4789, {	-- Stable Boots
						isLimited = true,
					}),
				},
			}),
			n(3554, {	-- Andrea Boynton <Clothier>
				coord = { 44.6, 39.2, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_HEAVY_WEAVE"),	-- Heavy Weave
					{ "pop" },
					{ "select", "itemID",
						16059,	-- Common Brown Shirt
						3428,	-- Common Gray Shirt
						16060,	-- Common White Shirt
					},
				},
				groups = {
					i(4782, {	-- Solstice Robe
						isLimited = true,
					}),
					i(4781, {	-- Whispering Vest
						isLimited = true,
					}),
					i(4786, {	-- Wise Man's Belt
						isLimited = true,
					}),
				},
			}),
			n(3556, {	-- Andrew Hilbert <Trade Supplies> [CATA+] / Andrew Hilbert <Trade Goods>
				coord = { 43.2, 40.6, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				groups = {
					i(6272, {	-- Pattern: Blue Linen Robe (RECIPE!)
						isLimited = true,
					}),
					i(5786, {	-- Pattern: Murloc Scale Belt (RECIPE!)
						isLimited = true,
					}),
					i(5787, {	-- Pattern: Murloc Scale Breastplate (RECIPE!)
						isLimited = true,
					}),
					i(5771, {	-- Pattern: Red Linen Bag (RECIPE!)
						isLimited = true,
					}),
					i(6892),	-- Recipe: Smoked Bear Meat (RECIPE!)
				},
			}),
			n(2140, {	-- Edwin Harly
				coord = { 44.1, 39.7, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					2946,	-- Balanced Throwing Dagger
					4498,	-- Brown Leather Satchel
					3111,	-- Crude Throwing Axe
					2519,	-- Heavy Shot
					1179,	-- Ice Cold Milk
					2516,	-- Light Shot
					159,	-- Refreshing Spring Water
					2512,	-- Rough Arrow
					2515,	-- Sharp Arrow
					4470,	-- Simple Wood
					4496,	-- Small Brown Pouch
					2947,	-- Small Throwing Knife
					3131,	-- Weighted Throwing Axe
				}},
			}),
			n(5748, {	-- Killian Sanatha <Fisherman>
				coord = { 33.0, 17.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					6368,	-- Recipe: Rainbow Fin Albacore (RECIPE!)
				}},
				groups = {
					i(6328),	-- Recipe: Longjaw Mud Snapper (RECIPE!)
				},
			}),
			n(5758, {	-- Leo Sarn <Enchanting Supplies>
				coord = { 54.0, 82.2, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_ENCHANTING_RECIPES"),
					{"pop"},
				},
				groups = {
					i(6349),	-- Formula: Enchant 2H Weapon - Lesser Intellect (RECIPE!)
				},
			}),
			n(5757, {	-- Lilly <Enchanting Supplies>
				coord = { 43.0, 50.8, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_ENCHANTING_RECIPES"),
					{"pop"},
				},
				groups = {
					i(6346),	-- Formula: Enchant Chest - Lesser Intellect (RECIPE!)
				},
			}),
			n(3529, {	-- Moonrage Armorer
				coords = {
					{ 45.3, 73.2, MAP.SILVERPINE_FOREST },
					{ 46.4, 72.0, MAP.SILVERPINE_FOREST },
					{ 46.4, 72.6, MAP.SILVERPINE_FOREST },
					{ 46.6, 72.6, MAP.SILVERPINE_FOREST },
					{ 46.9, 71.2, MAP.SILVERPINE_FOREST },
					{ 47.0, 71.8, MAP.SILVERPINE_FOREST },
				},
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_CHAINMAIL"),	-- Chainmail
					{ "pop" },
					{ "select", "itemID",
						17187,	-- Banded Buckler
						1202,	-- Wall Shield
					},
				},
			}),
			n(3533, {	-- Moonrage Leatherworker
				coords = {
					{ 43.9, 74.0, MAP.SILVERPINE_FOREST },
					{ 44.0, 73.4, MAP.SILVERPINE_FOREST },
					{ 44.6, 73.4, MAP.SILVERPINE_FOREST },
				},
				sym = {
					SymSelector.select("VENDOR_ROUGH_LEATHER"),	-- Rough Leather
					{ "pop" },
				},
			}),
			n(3531, {	-- Moonrage Tailor
				coords = {
					{ 46.3, 72.4, MAP.SILVERPINE_FOREST },
					{ 46.4, 72.6, MAP.SILVERPINE_FOREST },
					{ 46.5, 72.3, MAP.SILVERPINE_FOREST },
					{ 47.4, 72.5, MAP.SILVERPINE_FOREST },
					{ 47.6, 72.3, MAP.SILVERPINE_FOREST },
					{ 49.0, 71.8, MAP.SILVERPINE_FOREST },
				},
				sym = {
					SymSelector.select("VENDOR_KNITTED"),	-- Knitted
					{ "pop" },
				},
			}),
			n(9553, {	-- Nadia Vernon <Bowyer>
				coord = { 45.0, 39.4, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					2507,	-- Laminated Recurve Bow
					3026,	-- Reinforced Bow
				}},
				groups = {
					i(11304, {	-- Fine Longbow
						isLimited = true,
					}),
				},
			}),
			n(3528, {	-- Pyrewood Armorer
				coords = {
					{ 46.4, 71.8, MAP.SILVERPINE_FOREST },
					{ 46.4, 72.7, MAP.SILVERPINE_FOREST },
					{ 46.5, 72.4, MAP.SILVERPINE_FOREST },
					{ 46.6, 72.6, MAP.SILVERPINE_FOREST },
				},
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_CHAINMAIL"),	-- Chainmail
					{ "pop" },
					{ "select", "itemID",
						17187,	-- Banded Buckler
						1202,	-- Wall Shield
					},
				},
			}),
			n(3532, {	-- Pyrewood Leatherworker
				coords = {
					{ 44.0, 73.9, MAP.SILVERPINE_FOREST },
					{ 44.2, 73.4, MAP.SILVERPINE_FOREST },
					{ 44.6, 73.4, MAP.SILVERPINE_FOREST },
				},
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_ROUGH_LEATHER"),	-- Rough Leather
					{ "pop" },
				},
			}),
			n(3530, {	-- Pyrewood Tailor
				coords = {
					{ 45.8, 71.4, MAP.SILVERPINE_FOREST },
					{ 46.2, 71.7, MAP.SILVERPINE_FOREST },
					{ 46.4, 72.6, MAP.SILVERPINE_FOREST },
					{ 46.5, 72.3, MAP.SILVERPINE_FOREST },
					{ 46.6, 72.8, MAP.SILVERPINE_FOREST },
					{ 47.7, 72.2, MAP.SILVERPINE_FOREST },
				},
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_KNITTED"),	-- Knitted
					{ "pop" },
				},
			}),
			n(3553, {	-- Sebastian Meloche <Armorer>
				coord = { 43.2, 41.2, MAP.SILVERPINE_FOREST },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_CHAINMAIL"),	-- Chainmail
					{ "pop" },
				},
			}),
			n(3534, {	-- Wallace the Blind <Weaponsmith>
				coord = { 46.4, 86.4, MAP.SILVERPINE_FOREST },
				sym = {{ "select", "itemID",
					1198,	-- Claymore
					851,	-- Cutlass
					1197,	-- Giant Mace
					853,	-- Hatchet
					2207,	-- Jambiya
					852,	-- Mace
					854,	-- Quarter Staff
					1196,	-- Tabar
				}},
				groups = {
					i(4817, {	-- Blessed Claymore
						isLimited = true,
					}),
					i(4818, {	-- Executioner's Sword
						isLimited = true,
					}),
					i(11304, {	-- Fine Longbow
						isLimited = true,
					}),
					i(4778, {	-- Heavy Spiked Mace
						isLimited = true,
					}),
					i(4777, {	-- Ironwood Maul
						isLimited = true,
					}),
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(3317, {	-- A Talking Head
				races = HORDE_ONLY,
				crs = {
					1943,	-- Raging Rot Hide
					1944,	-- Rot Hide Bruiser
					1939,	-- Rot Hide Brute
					1940,	-- Rot Hide Plague Weaver
					1942,	-- Rot Hide Savage
				},
			}),
			i(3173, {	-- Bear Meat
				coord = { 52.0, 40.4, MAP.SILVERPINE_FOREST },
				crs = {
					1797,	-- Giant Grizzled Bear
					1778,	-- Ferocious Grizzled Bear
				},
			}),
			i(4767, {	-- Coppercloth Gloves
				description = [[~L.THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_HORDE_6B844_DESCRIPTION]],
				cr = 3578,	-- Dalaran Miner
			}),
			i(5110, {	-- Dalaran Wizard's Robe
				description = [[~L.THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_HORDE_6B844_DESCRIPTION]],
				crs = {
					2120,	-- Archmage Ataeric
					1867,	-- Dalaran Apprentice
					3577,	-- Dalaran Brewmaster
					1915,	-- Dalaran Conjuror
					1914,	-- Dalaran Mage
					3578,	-- Dalaran Miner
					1912,	-- Dalaran Protector
					1920,	-- Dalaran Spellscribe
					1913,	-- Dalaran Warder
					1888,	-- Dalaran Watcher
					1889,	-- Dalaran Wizard
				},
			}),
			i(271343, {	-- Note Scrap
				crs = {
					1974,	-- Ravenclaw Drudger
					1973,	-- Ravenclaw Guardian
				},
			}),
			i(5771, {	-- Pattern: Red Linen Bag (RECIPE!)
				crs = {
					3531,	-- Moonrage Tailor
					3530,	-- Pyrewood Tailor
				},
			}),
		}),
	},
});
