---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local YOULL_NEED_TO_FIND_VILE_CONCOCTIONS_AND_THE_DESCRIPTION = createLocalizationString({
	readable = "You'll need to find 2 Vile Concoctions and the Hollow Emblem. - The Hollow Emblem is on...",
	constant = "YOULL_NEED_TO_FIND_VILE_CONCOCTIONS_AND_THE_DESCRIPTION",
	export = true,
	text = {
		en = "You'll need to find 2 Vile Concoctions and the Hollow Emblem.\n\n- The Hollow Emblem is on the second from the left upper hut on the right wall if you're facing the pyramid. You can climb the hill to the right of the pyramid to get there.\n\n- 1 Vile Concoction is inside the hut closest to the pyramid and the other is inside a hut on the corner of the left path after the first fork of the dungeon(that left path that no group ever takes).\n\n- Use one Vile Concoction on the cauldron of Witch Doctor Zum'rah (it doesn't break stealth) to kill him and loot the satchel beside him to loot a trinket. Equip the trinket to see which grave contains the Offering of Blood.\n\n- Use the other Vile Concoction on the cauldron of Antu'sul and loot the Offering of Bone beside him.\n\n- Combine both offerings, then use the Hollow Emblem to make the Emblem of Blood Magic. This is the key to open the chest on the top of the pyramid to finally get the Talisman for the quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你需要找到2瓶恶毒药剂和空心徽记。\n\n- 面向金字塔时，空心徽记就在右侧墙边上层小屋中从左数第二间里。你可以爬上金字塔右侧的山坡到达那里。\n\n- 1瓶恶毒药剂在最靠近金字塔的小屋里，另一瓶在副本第一个岔路口之后左路拐角的小屋里（就是那条从来没有队伍会走的左路）。\n\n- 对巫医祖姆拉的坩埚使用一瓶恶毒药剂（这不会打破潜行）来杀死他，然后搜刮他身旁的挎包，拿到一件饰品。装备这件饰品，就能看出哪座坟墓里藏着鲜血祭品。\n\n- 把另一瓶恶毒药剂用在安图苏尔的坩埚上，然后拾取他身旁的白骨祭品。\n\n- 将两件祭品组合，再使用空心徽记制作出血魔法徽记。这是打开金字塔顶端宝箱的钥匙，你终于能拿到任务所需的护符了。",
		-- TODO: tw = "",
	},
});

maproot(MAP.EASTERN_KINGDOMS, MAP.ALTERAC_MOUNTAINS, {
	lore = "Alterac Mountains is the location of the former nation of Alterac and the city-state of Dalaran, and its chief settlements included Alterac City, Dalaran and Strahnbrad. The central mountains have been overrun by ogres, while the organization called the Syndicate controls Strahnbrad and other areas. Dalaran was enclosed within an impregnable magic shell before the city was lifted in the air and moved to Northrend. A high, wooded region, the Alterac Mountains see much rainfall and its skies are constantly overcast. Crushridge ogres and the Syndicate, a wicked group of rogues led by fallen human nobles, clash repeatedly for control of this land.",
	icon = 236711,
	groups = {
		n(ACHIEVEMENTS, {
			ach(760),	-- Explore Alterac Mountains
		}),
		explorationHeader({
			exploration(1684),	-- Chillwind Point
			exploration(1679),	-- Corrahn's Dagger
			exploration(282),	-- Crushridge Hold
			exploration(279),	-- Dalaran
			exploration(1682),	-- Dandred's Fold
			exploration(1357),	-- Gallows' Corner
			exploration(1677),	-- Gavin's Naze
			exploration(1683),	-- Growless Cave
			exploration(278),	-- Lordamere Internment Camp
			exploration(1681),	-- Misty Shore
			exploration(3486),	-- Ravenholdt Manor
			exploration(281),	-- Ruins of Alterac
			exploration(283),	-- Slaughter Hollow
			exploration(1678),	-- Sofera's Naze
			exploration(280),	-- Strahnbrad
			exploration(1680),	-- The Headland
			exploration(284),	-- The Uplands
		}),
		n(FACTIONS, {
			faction(FACTION_FOREVER_KIRIN_TOR, {	-- Kirin Tor
				icon = 236693,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			faction(FACTION_RAVENHOLDT, {	-- Ravenholdt
				icon = 132292,
				OnTooltip = [[_.OnTooltipDB.Ravenholdt]],
			}),
			faction(FACTION_SYNDICATE, {	-- Syndicate
				description = [[~L.NEUTRAL_IS_THE_HIGHEST_YOU_CAN_CURRENTLY_REACH_DESCRIPTION]],
				minReputation = { FACTION_SYNDICATE, NEUTRAL - 1 },
				maxReputation = { FACTION_SYNDICATE, NEUTRAL },
			}),
		}),
		lockpicking({
			o(105570, {	-- Alliance Strongbox
				coords = {
					{ 21.4, 62.3, MAP.ALTERAC_MOUNTAINS },
					{ 12.6, 79.4, MAP.ALTERAC_MOUNTAINS },
				},
				races = HORDE_ONLY,
				requireSkill = LOCKPICKING,
				learnedAt = 70,
			}),
		}),
		pickpocketing({
			i(17124, {	-- Syndicate Emblem
				crs = {
					14221,	-- Gravis Slipknot
					2246,	-- Syndicate Assassin
					2247,	-- Syndicate Enforcer
					2240,	-- Syndicate Footpad
					2245,	-- Syndicate Saboteur
					2243,	-- Syndicate Sentry
					2242,	-- Syndicate Spy
					2241,	-- Syndicate Thief
					2319,	-- Syndicate Wizard
				},
			}),
		}),
		n(PROFESSIONS, {
			prof(ALCHEMY, {
				n(246795, {	-- Linzy Blackbolt <Alchemist>
					coord = { 18.4, 62.4, MAP.ALTERAC_MOUNTAINS },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ALCHEMY_EXPERT"),
						{"pop"},
					},
				}),
				n(275322, {	-- Patricia Egan <Alchemist>
					coord = { 18.4, 62.4, MAP.ALTERAC_MOUNTAINS },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ALCHEMY_EXPERT"),
						{"pop"},
					},
				}),
			}),
			prof(BLACKSMITHING, {
				n(28694, {	-- Alard Schmied <Blacksmith>
					coord = { 19.4, 63.2, MAP.ALTERAC_MOUNTAINS },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("BLACKSMITHING_EXPERT"),
						{"pop"},
					},
				}),
			}),
			prof(COOKING, {
				n(252084, {	-- Katherine Lee <Cooking Trainer>
					coord = { 12.4, 65.8, MAP.ALTERAC_MOUNTAINS },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("COOKING_APPRENTICE"),
						SymSelector.select("COOKING_JOURNEYMAN"),
						SymSelector.select("COOKING_EXPERT"),
						SymSelector.select("COOKING_ARTISAN"),
						{"pop"},
					},
				}),
				n(267000, {	-- Paige <Chef>
					coord = { 20.8, 74.6, MAP.ALTERAC_MOUNTAINS },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("COOKING_APPRENTICE"),
						SymSelector.select("COOKING_JOURNEYMAN"),
						SymSelector.select("COOKING_EXPERT"),
						SymSelector.select("COOKING_ARTISAN"),
						{"pop"},
						{ "select", "itemID",
							21219,	-- Recipe: Sagefish Delight (RECIPE!)
							21099,	-- Recipe: Smoked Sagefish (RECIPE!)
						},
					},
				}),
			}),
			prof(ENCHANTING, {
				n(251978, {	-- Vanessa Sellers <Enchanting Trainer>
					coord = { 16.6, 62.6, MAP.ALTERAC_MOUNTAINS },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ENCHANTING_EXPERT"),
						{"pop"},
					},
				}),
			}),
			prof(FIRST_AID, {
				n(251977, {	-- Angelique Butler <First Aid Trainer>
					coord = { 17.2, 61.0, MAP.ALTERAC_MOUNTAINS },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("FIRST_AID_APPRENTICE"),
						SymSelector.select("FIRST_AID_JOURNEYMAN"),
						SymSelector.select("FIRST_AID_EXPERT"),
						{"pop"},
					},
				}),
			}),
			prof(FISHING, {
				o(180685),	-- Waterlogged Wreckage
			}),
			prof(HERBALISM, {
				n(275321, {	-- Edward Egan <Herbalist>
					coord = { 18.4, 63.2, MAP.ALTERAC_MOUNTAINS },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("HERBALISM_APPRENTICE"),
						SymSelector.select("HERBALISM_JOURNEYMAN"),
						SymSelector.select("HERBALISM_EXPERT"),
						SymSelector.select("HERBALISM_ARTISAN"),
						{"pop"},
					},
				}),
			}),
			prof(POISONS, {
				n(6707, {	-- Fahrad <Grand Master Rogue>
					coord = { 84.4, 80.2, MAP.ALTERAC_MOUNTAINS },
					sym = {
						SymSelector.select("POISONS_RECIPES"),
						{"pop"},
					},
				}),
			}),
			prof(TAILORING, {
				n(251972, {	-- Charles Worth <Expert Tailor>
					coord = { 17.6, 60.2, MAP.ALTERAC_MOUNTAINS },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("TAILORING_EXPERT"),
						{"pop"},
					},
				}),
			}),
		}),
		n(QUESTS, {
			q(99193, {	-- A Donation of Mageweave [A]
				qg = 276170,	-- Belanaa Windveil
				coord = { 11.6, 57.8, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/60 Mageweave Cloth
						cost = {{ "i", 4338, 60 }},	-- 60x Mageweave Cloth
					}),
				},
			}),
			q(99194, {	-- A Donation of Runecloth
				qg = 276170,	-- Belanaa Windveil
				coord = { 11.6, 57.8, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/60 Runecloth
						cost = {{ "i", 14047, 60 }},	-- 60x Runecloth
					}),
				},
			}),
			q(99192, {	-- A Donation of Silk
				qg = 276170,	-- Belanaa Windveil
				coord = { 11.6, 57.9, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/60 Silk Cloth
						cost = {{ "i", 4306, 60 }},	-- 60x Silk Cloth
					}),
				},
			}),
			q(99191, {	-- A Donation of Wool
				qg = 276170,	-- Belanaa Windveil
				coord = { 11.6, 57.9, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/60 Wool Cloth
						cost = {{ "i", 2592, 60 }},	-- 60x Wool Cloth
					}),
				},
			}),
			q(8233, {	-- A Simple Request
				allianceQuestData = {
					qgs = {
						4163,	-- Syurna <Rogue Trainer>
						5165,	-- Hulfdan Blackbeard <Rogue Trainer>
						918,	-- Osborne the Night Man <Rogue Trainer>
					},
					coords = {
						{ 36.8, 21.8, MAP.DARNASSUS },	-- Syurna <Rogue Trainer>
						{ 51.6, 14.6, MAP.IRONFORGE },	-- Hulfdan Blackbeard <Rogue Trainer>
						{ 77.2, 65.2, MAP.STORMWIND_CITY },	-- Osborne the Night Man <Rogue Trainer>
					},
				},
				hordeQuestData = {
					qgs = {
						3328,	-- Ormok <Rogue Trainer>
						4583,	-- Miles Dexter <Rogue Trainer>
					},
					coords = {
						{ 44.0, 54.6, MAP.ORGRIMMAR },	-- Ormok <Rogue Trainer>
						{ 85.0, 75.2, MAP.UNDERCITY },	-- Miles Dexter <Rogue Trainer>
					},
				},
				classes = { ROGUE },
				isBreadcrumb = true,
				lvl = 50,
			}),
			q(96609, {	-- A Taste of Home
				qg = 29049,	-- Arille Azuregaze
				coord = { 18.4, 65.8, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.AZSHARA },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 44,
				groups = {
					objective(1, {	-- 0/10 Silvermoon Shimmerwine
						provider = { "i", 274966 },	-- Silvermoon Shimmerwine
						crs = {
							8581,	-- Blood Elf Defender
							6199,	-- Blood Elf Reclaimer
							6198,	-- Blood Elf Surveyor
							246920,	-- Blood Elf Arcanist
							246991,	-- Magister Hawkhelm
							247006,	-- Lieutenant Suncrest
							247013,	-- Ranger Lydrea
						},
					}),
					i(276896),	-- Everlasting Silvermoon Shimmerwine
					i(276903),	-- Shimmerwine Shanker
					i(276904),	-- Shimmerwine Spirits
				},
			}),
			q(96783, {	-- A Way In
				qg = 13085,	-- Myrokos Silentform
				coord = { 85.0, 80.4, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.ARATHI_HIGHLANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 24,
			}),
			q(99195, {	-- Additional Runecloth [A]
				-- TODO: sourceQuest (likely 99194 A Donation of Runecloth, like 99200 for the Horde) and the Runecloth cost.
				qg = 276170,	-- Belanaa Windveil
				coord = { 11.6, 57.8, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				maxReputation = { FACTION_HIGH_ORDER, EXALTED },
				races = ALLIANCE_ONLY,
				lvl = 50,
			}),
			q(522, {	-- Assassin's Contract
				qs = 3668,	-- Assassin's Contract (QS!)
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(523, {	-- Baron's Demise
				sourceQuest = 522,	-- Assassin's Contract
				qg = 2276,	-- Magistrate Henry Maleb
				coord = { 48.2, 59.4, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Head of Baron Vardus
						provider = { "i", 3626 },	-- Head of Baron Vardus
						coord = { 56.0, 26.2, MAP.ALTERAC_MOUNTAINS },
						cr = 2306,	-- Baron Vardus
					}),
				},
			}),
			q(80453, {	-- Best Laid Plans
				sourceQuest = 80411,	-- The Talisman of Kazdor
				qg = 6707,	-- Fahrad <Grand Master Rogue>
				qi = 217609,	-- Talisman of Kazdor (PQI!)
				coord = { 84.4, 80.3, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 45,
			}),
			q(80455, {	-- Biding Our Time
				sourceQuest = 80454,	-- One Last Drop
				provider = { "o", 410369 },	-- Dead Drop
				coord = { 47.1, 71.1, MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 45,
				groups = {
					i(219343),	-- Filcher's Cowl
				},
			}),
			q(506, {	-- Blackmoore's Legacy
				sourceQuest = 503,	-- Gol'dir
				qg = 2316,	-- Gol'dir
				coord = { 59.96, 43.74, MAP.ALTERAC_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 29,
			}),
			q(94912, {	-- Child of Nature
				qg = 270459,	-- Alfina Nightgaze <Druid Trainer>
				coord = { 11.8, 56.6, MAP.ALTERAC_MOUNTAINS },
				races = { SKYBORNE_ALLIANCE },
				classes = { DRUID },
				lvl = 10,
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			q(96782, {	-- Covert Extraction
				sourceQuest = 96781,	-- What's the Big Idea?
				qg = 13085,	-- Myrokos Silentform
				coord = { 85.0, 80.4, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 24,
				groups = {
					objective(1, {	-- 0/1 Blade of House Perenolde
						provider = { "i", 275635 },	-- Blade of House Perenolde
					}),
					objective(2, {	-- 0/1 Royal Aegis of Perenolde
						provider = { "i", 275636 },	-- Royal Aegis of Perenolde
					}),
				},
			}),
			q(500, {	-- Crushridge Bounty
				qg = 2263,	-- Marshal Redpath
				coord = { 49.6, 58.6, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/9 Dirty Knucklebones
						provider = { "i", 2843 },	-- Dirty Knucklebones
						crs = {
							2253,	-- Crushridge Brute
							2256,	-- Crushridge Enforcer
							2255,	-- Crushridge Mage
							2254,	-- Crushridge Mauler
							2252,	-- Crushridge Ogre
							2416,	-- Crushridge Plunderer
							2287,	-- Crushridge Warmonger
						},
					}),
				},
			}),
			q(504, {	-- Crushridge Warmongers
				sourceQuest = 500,	-- Crushridge Bounty
				qg = 2263,	-- Marshal Redpath
				coord = { 49.6, 58.6, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/15 Crushridge Warmonger
						provider = { "n", 2287 },	-- Crushridge Warmonger
						coord = { 38.0, 54.6, MAP.ALTERAC_MOUNTAINS },
					}),
					i(5249),	-- Burning Sliver
					i(3763),	-- Lunar Buckler
					i(270072, {	-- Alterac Assassin's Gloves
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(1712, {	-- Cyclonian
				sourceQuest = 1791,	-- The Windwatcher
				qg = 6176,	-- Bath'rah the Windwatcher
				qi = 6929,	-- Bath'rah's Parchment
				coord = { 80.4, 66.8, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.ARATHI_HIGHLANDS, MAP.STRANGLETHORN_VALE },
				classes = { WARRIOR },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/8 Liferoot
						cost = {{ "i", 3357, 8 }},	-- 8x Liferoot
					}),
					objective(2, {	-- 0/30 Bloodscalp Tusk
						provider = { "i", 3901 },	-- Bloodscalp Tusk
						crs = {
							694,	-- Bloodscalp Axe Thrower
							699,	-- Bloodscalp Beastmaster
							597,	-- Bloodscalp Berserker
							671,	-- Bloodscalp Headhunter
							595,	-- Bloodscalp Hunter
							701,	-- Bloodscalp Mystic
							702,	-- Bloodscalp Scavenger
							588,	-- Bloodscalp Scout
							697,	-- Bloodscalp Shaman
							587,	-- Bloodscalp Warrior
							660,	-- Bloodscalp Witch Doctor
						},
					}),
					q(1714, {	-- Essence of the Exile
						sourceQuest = 1791,	-- The Windwatcher
						qg = 6176,	-- Bath'rah the Windwatcher
						coord = { 80.4, 66.8, MAP.ALTERAC_MOUNTAINS },
						classes = { WARRIOR },
						repeatable = true,
						lvl = 30,
						groups = {
							objective(1, {	-- 0/8 Thundering Charm
								cost = {{ "i", 4480, 8 }},	-- 8x Thundering Charm
							}),
							objective(2, {	-- 0/8 Burning Charm
								cost = {{ "i", 4479, 8 }},	-- 8x Burning Charm
							}),
							objective(3, {	-- 0/8 Cresting Charm
								cost = {{ "i", 4481, 8 }},	-- 8x Cresting Charm
							}),
							objective(3, {	-- 0/1 Essence of the Exile
								questID = 1712,	-- Cyclonian
								provider = { "i", 6851 },	-- Essence of the Exile
							}),
						},
					}),
				},
			}),
			q(537, {	-- Dark Council
				sourceQuest = 525,	-- Further Mysteries
				qg = 2276,	-- Magistrate Henry Maleb
				coord = { 48.2, 59.4, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/4 Argus Shadow Mage slain
						provider = { "n", 2318 },	-- Argus Shadow Mage
					}),
					objective(2, {	-- 0/1 Head of Nagaz
						provider = { "i", 3672 },	-- Head of Nagaz
						coord = { 39.6, 15.8, MAP.ALTERAC_MOUNTAINS },
						cr = 2320,	-- Nagaz
					}),
				},
			}),
			q(8410, {	-- Elemental Mastery
				qgs = {
					5892,	-- Searn Firewarder <Shaman Trainer>
					3032,	-- Beram Skychaser <Shaman Trainer>
				},
				coords = {
					{ 38.0, 37.8, MAP.ORGRIMMAR },	-- Searn Firewarder
					{ 22.8, 19.4, MAP.THUNDER_BLUFF },	-- Beram Skychaser
				},
				races = HORDE_SHAMANS,
				classes = { SHAMAN },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Elemental Air
						cost = {{ "i", 7069, 1 }},	-- Elemental Air
					}),
					objective(2, {	-- 0/1 Elemental Fire
						cost = {{ "i", 7068, 1 }},	-- Elemental Fire
					}),
					objective(3, {	-- 0/1 Elemental Earth
						cost = {{ "i", 7067, 1 }},	-- Elemental Earth
					}),
					objective(4, {	-- 0/1 Elemental Water
						cost = {{ "i", 7070, 1 }},	-- Elemental Water
					}),
				},
			}),
			q(8235, {	-- Encoded Fragments
				sourceQuest = 8234,	-- Sealed Azure Bag
				qg = 8379,	-- Archmage Xylem
				coord = { 29.6, 40.6, MAP.AZSHARA },
				classes = { ROGUE },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/10 Encoded Fragment
						provider = { "i", 20023 },	-- Encoded Fragment
						cr = 8766,	-- Forest Ooze
					}),
				},
			}),
			q(511, {	-- Encrypted Letter
				providers = {
					{ "o", 1738 },	-- Syndicate Documents
					{ "o", 1739 },	-- Syndicate Documents
					{ "o", 1740 },	-- Syndicate Documents
					{ "i", 3521 },	-- Cleverly Encrypted Letter
				},
				coord = { 58.3, 68.0, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(80526, {	-- Fool Me Twice
				qg = 6707,	-- Fahrad <Grand Master Rogue>
				coord = { 84.4, 80.3, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 45,
			}),
			q(510, {	-- Foreboding Plans
				providers = {
					{ "o", 1738 },	-- Syndicate Documents
					{ "o", 1739 },	-- Syndicate Documents
					{ "o", 1740 },	-- Syndicate Documents
					{ "i", 3718 },	-- Foreboding Plans
				},
				coord = { 58.3, 68.0, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 26,
			}),
			q(525, {	-- Further Mysteries
				sourceQuest = 514,	-- Letter to Stormpike
				qg = 1356,	-- Prospector Stormpike
				qi = 3518,	-- Decrypted Letter
				coord = { 74.4, 12.0, MAP.IRONFORGE },
				maps = { MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(503, {	-- Gol'dir
				sourceQuest = 533,	-- Infiltration
				qg = 2229,	-- Krusk
				coord = { 63.24, 20.68, MAP.HILLSBRAD_FOOTHILLS },
				races = HORDE_ONLY,
				lvl = 29,
				groups = {
					objective(1, {	-- 0/1 Rusted Iron Key
						provider = { "i", 3704 },	-- Rusted Iron Key
						coord = { 61.8, 40.6, MAP.ALTERAC_MOUNTAINS },
						cr = 2431,	-- Jailor Borhuin
					}),
				},
			}),
			q(533, {	-- Infiltration
				sourceQuest = 498,	-- The Rescue
				qg = 2229,	-- Krusk
				coord = { 63.24, 20.68, MAP.HILLSBRAD_FOOTHILLS },
				races = HORDE_ONLY,
				lvl = 29,
				groups = {
					objective(1, {	-- 0/1 Syndicate Missive
						provider = { "i", 3601 },	-- Syndicate Missive
						description = [[~L.YOU_CAN_CHOOSE_TO_BRING_VALIK_A_DRINK_DESCRIPTION]],
						crs = {
							2240,	-- Syndicate Footpad
							2241,	-- Syndicate Thief
						},
					}),
				},
			}),
			q(8249, {	-- Junkboxes Needed (1/2)
				qg = 6707,	-- Fahrad <Grand Master Rogue>
				coord = { 84.4, 80.3, MAP.ALTERAC_MOUNTAINS },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/5 Heavy Junkbox
						cost = {{ "i", 16885, 5 }},	-- 5x Heavy Junkbox
					}),
					i(20086),	-- Dusksteel Throwing Knife
				},
			}),
			q(98529, {	-- Junkboxes Needed (2/2)
				sourceQuest = 8249,	-- Junkboxes Needed (1/2)
				qg = 6707,	-- Fahrad <Grand Master Rogue>
				coord = { 84.4, 80.3, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				maxReputation = { FACTION_RAVENHOLDT, EXALTED },
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/5 Heavy Junkbox
						cost = {{ "i", 16885, 5 }},	-- 5x Heavy Junkbox
					}),
				},
			}),
			q(514, {	-- Letter to Stormpike
				sourceQuest = 511,	-- Encrypted Letter
				qg = 2277,	-- Loremaster Dibbs
				qi = 3521,	-- Cleverly Encrypted Letter
				coord = { 50.4, 57.0, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(507, {	-- Lord Aliden Perenolde
				sourceQuest = 506,	-- Blackmoore's Legacy
				qg = 2229,	-- Krusk
				coord = { 63.24, 20.68, MAP.HILLSBRAD_FOOTHILLS },
				races = HORDE_ONLY,
				lvl = 29,
				groups = {
					objective(1, {	-- 0/1 Lord Aliden Perenolde slain
						provider = { "n", 2423 },	-- Lord Aliden Perenolde
						coord = { 39.2, 14.4, MAP.ALTERAC_MOUNTAINS },
					}),
				},
			}),
			q(8411, {	-- Mastering the Elements
				qg = 6176,	-- Bath'rah the Windwatcher
				coord = { 80.4, 66.8, MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_SHAMANS,
				classes = { SHAMAN },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Elemental Air
						cost = {{ "i", 7069, 1 }},	-- Elemental Air
					}),
					objective(2, {	-- 0/1 Elemental Earth
						cost = {{ "i", 7067, 1 }},	-- Elemental Earth
					}),
					objective(3, {	-- 0/1 Elemental Fire
						cost = {{ "i", 7068, 1 }},	-- Elemental Fire
					}),
					objective(4, {	-- 0/1 Elemental Water
						cost = {{ "i", 7070, 1 }},	-- Elemental Water
					}),
				},
			}),
			q(98471, {	-- Message from the Supreme Magister
				-- TODO: Wowhead doesn't list the quest giver yet. Meet Elaadrin Evengale at the cliffs overlooking The Uplands.
				qs = 281330,	-- Message from the Supreme Magister (QS!)
				timeline = { TIMELINE.CREATED_1_60_1 },
				races = { SKYBORNE_ALLIANCE },
				lvl = 30,
			}),
			q(96602, {	-- More Unstable Magic
				sourceQuest = 96603,	-- Unstable Magic
				qg = 252085,	-- Archmage Celindra
				coord = { 14.2, 60.0, MAP.ALTERAC_MOUNTAINS },
				maxReputation = { FACTION_FOREVER_KIRIN_TOR, HONORED },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				repeatable = true,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/5 Mote of Unstable Magic
						provider = { "i", 274964 },	-- Mote of Unstable Magic
					}),
				},
			}),
			q(512, {	-- Noble Deaths
				sourceQuest = 510,	-- Foreboding Plans
				qg = 2276,	-- Magistrate Henry Maleb
				coord = { 48.2, 59.4, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/7 Alterac Signet Ring
						provider = { "i", 3505 },	-- Alterac Signet Ring
						crs = {
							14221,	-- Gravis Slipknot
							2246,	-- Syndicate Assassin
							2247,	-- Syndicate Enforcer
							2245,	-- Syndicate Saboteur
							2243,	-- Syndicate Sentry
							2242,	-- Syndicate Spy
							2319,	-- Syndicate Wizard
						},
					}),
				},
			}),
			q(80454, {	-- One Last Drop
				sourceQuest = 80453,	-- Best Laid Plans
				qg = 6777,	-- Zan Shivsproket <Speciality Engineer>
				qi = 217737,	-- Modified Talisman (PQI!)
				coord = { 86.0, 80.0, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.SILVERPINE_FOREST },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 45,
			}),
			q(96800, {	-- Past Due
				qg = 264265,	-- Magus Olvek
				coord = { 9.4, 62.6, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.SCARLET_MONASTERY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 The Lost Magic of the Runemasters
						providers = {
							{ "i", 273169 },	-- The Lost Magic of the Runemasters
							{ "o", 650929 },	-- The Lost Magic of the Runemasters
						},
					}),
					i(276899),	-- Knucklebound Thimble
					i(276898),	-- Salve and Salvation
				},
			}),
			q(8234, {	-- Sealed Azure Bag
				sourceQuest = 8233,	-- A Simple Request
				qg = 6768,	-- Lord Jorach Ravenholdt <Lord of the Assassin's League>
				coord = { 86.0, 79.0, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.AZSHARA },
				classes = { ROGUE },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/1 Sealed Azure Bag
						provider = { "i", 19775 },	-- Sealed Azure Bag
						coord = { 43.5, 25.4, MAP.AZSHARA },
						cr = 6188,	-- Timbermaw Shaman
					}),
				},
			}),
			q(8412, {	-- Spirit Totem
				sourceQuests = {
					8410,	-- Elemental Mastery
					8411,	-- Mastering the Elements
				},
				qg = 6176,	-- Bath'rah the Windwatcher
				coord = { 80.4, 66.8, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.WESTERN_PLAGUELANDS },
				classes = { SHAMAN },
				lvl = 50,
				groups = {
					objective(1, {	-- 0/8 Bloodshot Spider Eye
						provider = { "i", 20610 },	-- Bloodshot Spider Eye
						crs = {
							1821,	-- Carrion Lurker
							1809,	-- Carrion Vulture
							1824,	-- Plague Lurker
							1822,	-- Venom Mist Lurker
						},
					}),
					objective(2, {	-- 0/8 Thick Black Claw
						provider = { "i", 20611 },	-- Thick Black Claw
						crs = {
							1809,	-- Carrion Vulture
							1815,	-- Diseased Black Bear
							1816,	-- Diseased Grizzly
						},
					}),
				},
			}),
			q(554, {	-- Stormpike's Deciphering
				sourceQuest = 551,	-- The Ensorcelled Parchment
				qg = 2277,	-- Loremaster Dibbs
				qi = 3706,	-- Ensorcelled Parchment
				coord = { 50.4, 57.0, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 28,
			}),
			q(95534, {	-- Strahnbrad Mystery
				qs = 213421,	-- Singed Note (QS!)
				-- Turned in to Kundric Zanden (Alliance) or Shara Blazen (Horde) in Hillsbrad.
				coord = { 59.4, 46.4, MAP.ALTERAC_MOUNTAINS },	-- Strahnbrad
				maps = { MAP.HILLSBRAD_FOOTHILLS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				lvl = 25,
				groups = {
					i(277206),	-- Brilliant Cloak
				},
			}),
			q(505, {	-- Syndicate Assassins
				qg = 2276,	-- Magistrate Henry Maleb
				coord = { 48.2, 59.4, MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/12 Syndicate Footpad slain
						provider = { "n", 2240 },	-- Syndicate Footpad
					}),
					objective(2, {	-- 0/8 Syndicate Thief slain
						provider = { "n", 2241 },	-- Syndicate Thief
					}),
					i(3758),	-- Crusader Belt
					i(3759),	-- Insulated Sage Gloves
				},
			}),
			q(6701, {	-- Syndicate Emblems
				sourceQuest = 6681,	-- The Manor, Ravenholdt
				qg = 6766,	-- Ravenholdt Guard <Assassin's League>
				coord = { 85.2, 79.4, MAP.ALTERAC_MOUNTAINS },
				maxReputation = { FACTION_RAVENHOLDT, FRIENDLY },
				classes = { ROGUE },
				repeatable = true,
				lvl = 24,
				groups = {
					objective(1, {	-- 0/1 Syndicate Emblem
						cost = {{ "i", 17124, 1 }},	-- Syndicate Emblem
					}),
				},
			}),
			q(96779, {	-- Syndicate Sabotage
				qg = 13085,	-- Myrokos Silentform
				coord = { 85.0, 80.4, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.HILLSBRAD_FOOTHILLS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 24,
				groups = {
					objective(1, {	-- 0/1 Lord Tomas slain
						provider = { "n", 266216 },	-- Lord Tomas
						coord = { 77.2, 43.9, MAP.HILLSBRAD_FOOTHILLS },
					}),
				},
			}),
			q(508, {	-- Taretha's Gift
				sourceQuest = 507,	-- Lord Aliden Perenolde
				qg = 2317,	-- Elysa
				qi = 3498,	-- Taretha's Necklace
				coord = { 39.30, 14.30, MAP.ALTERAC_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 29,
				groups = {
					i(3765),	-- Brigand's Pauldrons
					i(3764),	-- Mantis Boots
				},
			}),
			q(495, {	-- The Crown of Will (1/5)
				qg = 2227,	-- Sharlindra
				coord = { 57.60, 93.84, MAP.UNDERCITY },
				maps = { MAP.HILLSBRAD_FOOTHILLS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 34,
			}),
			q(518, {	-- The Crown of Will (2/5)
				sourceQuest = 495,	-- The Crown of Will (1/5)
				qg = 2278,	-- Melisara
				coord = { 62.61, 20.64, MAP.HILLSBRAD_FOOTHILLS },
				races = HORDE_ONLY,
				lvl = 34,
				groups = {
					objective(1, {	-- 0/14 Crushridge Mauler
						provider = { "n", 2254 },	-- Crushridge Mauler
					}),
				},
			}),
			q(519, {	-- The Crown of Will (3/5)
				sourceQuest = 518,	-- The Crown of Will (2/5)
				qg = 2278,	-- Melisara
				coord = { 62.61, 20.64, MAP.HILLSBRAD_FOOTHILLS },
				races = HORDE_ONLY,
				lvl = 34,
				groups = {
					objective(1, {	-- 0/1 Targ's Head
						provider = { "i", 3550 },	-- Targ's Head
						coord = { 39.6, 53.0, MAP.ALTERAC_MOUNTAINS },
						cr = 2420,	-- Targ
					}),
					objective(2, {	-- 0/1 Muckrake's Head
						provider = { "i", 3551 },	-- Muckrake's Head
						coord = { 38.8, 47.2, MAP.ALTERAC_MOUNTAINS },
						cr = 2421,	-- Muckrake
					}),
					objective(3, {	-- 0/1 Glommus's Head
						provider = { "i", 3552 },	-- Glommus's Head
						coord = { 39.4, 41.8, MAP.ALTERAC_MOUNTAINS },
						cr = 2422,	-- Glommus
					}),
				},
			}),
			q(520, {	-- The Crown of Will (4/5)
				sourceQuest = 519,	-- The Crown of Will (3/5)
				qg = 2278,	-- Melisara
				coord = { 62.61, 20.64, MAP.HILLSBRAD_FOOTHILLS },
				races = HORDE_ONLY,
				lvl = 34,
				groups = {
					objective(1, {	-- 0/1 Mug'thol's Head
						provider = { "i", 3553 },	-- Mug'thol's Head
						coord = { 35.8, 54.0, MAP.ALTERAC_MOUNTAINS },
						cr = 2257,	-- Mug'thol
					}),
					objective(2, {	-- 0/1 Crown of Will
						provider = { "i", 3554 },	-- Mug'thol's Head
						coord = { 35.8, 54.0, MAP.ALTERAC_MOUNTAINS },
						cr = 2257,	-- Mug'thol
					}),
				},
			}),
			q(521, {	-- The Crown of Will (5/5)
				sourceQuest = 520,	-- The Crown of Will (4/5)
				qg = 2278,	-- Melisara
				qi = 3554,	-- Crown of Will
				coord = { 62.61, 20.64, MAP.HILLSBRAD_FOOTHILLS },
				races = HORDE_ONLY,
				lvl = 34,
				groups = {
					i(4430),	-- Ethereal Talisman
				},
			}),
			q(551, {	-- The Ensorcelled Parchment
				qs = 3706,	-- Ensorcelled Parchment (QS!)
				provider = { "o", 1765 },	-- Worn Wooden Chest
				coord = { 39.2, 14.8, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.HILLSBRAD_FOOTHILLS },
				races = ALLIANCE_ONLY,
				lvl = 30,
			}),
			q(6681, {	-- The Manor, Ravenholdt
				description = [[~L.SPEAK_WITH_A_ROGUE_TRAINER_AND_USE_SELECT_DESCRIPTION]],
				qs = 17126,	-- Seal of Ravenholdt (QS!)
				qi = 17125,	-- Seal of Ravenholdt (PQI!)
				classes = { ROGUE },
				lvl = 24,
			}),
			q(1713, {	-- The Summoning
				sourceQuest = 1712,	-- Cyclonian
				qg = 6176,	-- Bath'rah the Windwatcher
				coord = { 80.4, 66.8, MAP.ALTERAC_MOUNTAINS },
				classes = { WARRIOR },
				lvl = 30,
				groups = {
					objective(1, {	-- 0/1 Whirlwind Heart
						provider = { "i", 6894 },	-- Whirlwind Heart
						coord = { 80.6, 62.6, MAP.ALTERAC_MOUNTAINS },
						cr = 6239,	-- Cyclonian
					}),
				},
			}),
			q(80411, {	-- The Talisman of Kazdor
				description = YOULL_NEED_TO_FIND_VILE_CONCOCTIONS_AND_THE_DESCRIPTION,
				sourceQuest = 80526,	-- Fool Me Twice
				qg = 6707,	-- Fahrad <Grand Master Rogue>
				coord = { 84.4, 80.3, MAP.ALTERAC_MOUNTAINS },
				maps = { MAP.ZULFARRAK },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 45,
				groups = {
					objective(1, {	-- 0/1 Talisman of Kazdor
						providers = {
							{ "i", 217609 },	-- Talisman of Kazdor
							{ "o", 433596 },	-- Spellbound War Chest
						},
					}),
				},
			}),
			q(96603, {	-- Unstable Magic
				qg = 252085,	-- Archmage Celindra
				qi = 275730,	-- Arcane Censer (PQI!)
				coord = { 14.2, 60.0, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/10 Mote of Unstable Magic
						provider = { "i", 274964 },	-- Mote of Unstable Magic
						-- TODO: Wowhead doesn't list where the motes come from yet.
					}),
				},
			}),
			q(535, {	-- Valik
				lockCriteria = { 1, "questID", 533 },	-- Infiltration (Can only be completed while on this quest)
				qg = 2333,	-- Henchman Valik
				coord = { 57.15, 69.50, MAP.ALTERAC_MOUNTAINS },
				races = HORDE_ONLY,
				lvl = 29,
				groups = {
					objective(1, {	-- 0/1 Southshore Stout
						cost = {{ "i", 3703, 1 }},	-- Southshore Stout
					}),
					i(3601),	-- Syndicate Missive
				},
			}),
			q(566, {	-- WANTED: Baron Vardus
				sourceQuest = 549,	-- WANTED: Syndicate Personnel
				provider = { "o", 556670 },	-- WANTED
				coord = { 62.61, 20.76, MAP.HILLSBRAD_FOOTHILLS },
				races = HORDE_ONLY,
				lvl = 35,
				groups = {
					objective(1, {	-- 0/1 Head of Baron Vardus
						provider = { "i", 3626 },	-- Head of Baron Vardus
						coord = { 56.0, 26.2, MAP.ALTERAC_MOUNTAINS },
						cr = 2306,	-- Baron Vardus
					}),
					i(2231),	-- Inferno Robe
				},
			}),
			q(96781, {	-- What's the Big Idea?
				qg = 13085,	-- Myrokos Silentform
				coord = { 85.0, 80.4, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				classes = { ROGUE },
				lvl = 24,
				groups = {
					objective(1, {	-- 0/1 Barton's Scouting Report
						provider = { "i", 275482 },	-- Barton's Scouting Report
					}),
				},
			}),
			q(1792, {	-- Whirlwind Weapon
				sourceQuest = 1713,	-- The Summoning
				qg = 6176,	-- Bath'rah the Windwatcher
				coord = { 80.5, 66.9, MAP.ALTERAC_MOUNTAINS },
				classes = { WARRIOR },
				lvl = 30,
				groups = {
					i(6975),	-- Whirlwind Axe
					i(6977),	-- Whirlwind Sword
					i(6976),	-- Whirlwind Warhammer
				},
			}),
		}),
		n(RARES, {
			n(14222, {	-- Araga
				coords = {
					{ 31.2, 71.0, MAP.ALTERAC_MOUNTAINS },
					{ 31.6, 86.8, MAP.ALTERAC_MOUNTAINS },
					{ 39.2, 92.0, MAP.ALTERAC_MOUNTAINS },
				},
				groups = {
					i(283253, {	-- Denmother's Hide
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(14223, {	-- Cranky Benj
				isBounty = true,
				coords = {
					{ 14.2, 54.2, MAP.ALTERAC_MOUNTAINS },
					{ 27.6, 41.0, MAP.ALTERAC_MOUNTAINS },
					{ 36.4, 16.2, MAP.ALTERAC_MOUNTAINS },
				},
			}),
			n(14221, {	-- Gravis Slipknot
				coord = { 60.0, 44.6, MAP.ALTERAC_MOUNTAINS },
				groups = {
					i(283255, {	-- Syndicate Executioner's Slicer
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(14281, {	-- Jimmy the Bleeder
				coords = {
					{ 48.6, 82.8, MAP.ALTERAC_MOUNTAINS },
					{ 58.6, 70.2, MAP.ALTERAC_MOUNTAINS },
				},
				groups = {
					i(282713, {	-- Bloodstained Pants
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(2453, {	-- Lo'Grosh
				coords = {
					{ 48.0, 34.2, MAP.ALTERAC_MOUNTAINS },
					{ 52.6, 46.2, MAP.ALTERAC_MOUNTAINS },
				},
				groups = {
					i(6327),	-- The Pacifier
					i(4810),	-- Boulder Pads
					i(1678),	-- Black Ogre Kickers
				},
			}),
			n(2447, {	-- Narillasanz
				description = [[~L.PATROLS_AROUND_THE_ENTIRE_ZONE_BUT_CAN_USUALLY_DESCRIPTION]],
				coord = { 79.2, 47.0, MAP.ALTERAC_MOUNTAINS },
				groups = {
					i(282778, {	-- Mark of the Red Flight
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(2452, {	-- Skhowl
				coords = {
					{ 30.6, 59.4, MAP.ALTERAC_MOUNTAINS },
					{ 31.6, 51.6, MAP.ALTERAC_MOUNTAINS },
					{ 38.6, 37.6, MAP.ALTERAC_MOUNTAINS },
					{ 43.8, 63.4, MAP.ALTERAC_MOUNTAINS },
				},
				groups = {
					i(3011),	-- Feathered Headdress
					i(6331),	-- Howling Blade
				},
			}),
			n(2258, {	-- Stone Fury
				coords = {
					{ 61.8, 37.8, MAP.ALTERAC_MOUNTAINS },
					{ 66.6, 47.2, MAP.ALTERAC_MOUNTAINS },
					{ 73.0, 46.2, MAP.ALTERAC_MOUNTAINS },
					{ 78.8, 47.4, MAP.ALTERAC_MOUNTAINS },
					{ 80.8, 34.2, MAP.ALTERAC_MOUNTAINS },
				},
				groups = {
					i(283254, {	-- Heart of Alterac
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
		}),
		n(TREASURES, {
			o(423896, {	-- Manual
				coord = { 48.4, 57.7, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = {
					i(215815),	-- Defensive Magics 101
				},
			}),
		}),
		n(VENDORS, {
			n(252019, {	-- Abra Cadabra <Wands>
				coord = { 12.0, 70.2, MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_ONLY,
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					5239,	-- Blackbone Wand
					5210,	-- Burning Wand
					5236,	-- Combustible Wand
					5211,	-- Dusk Wand
					5209,	-- Gloom Wand
					5347,	-- Pestilent Wand
					5238,	-- Pitchwood Wand
					5208,	-- Smoldering Wand
				}},
			}),
			n(28989, {	-- Aemara <Bowyer>
				coord = { 17.2, 71.4, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					3027,	-- Heavy Recurve Bow
					2506,	-- Hornwood Recurve Bow
					2507,	-- Laminated Recurve Bow
					2505,	-- Polished Shortbow
					3026,	-- Reinforced Bow
					2504,	-- Worn Shortbow
				}},
			}),
			n(28990, {	-- Anthony Durain <Shields>
				coords = {
					{ 20.0, 63.4, MAP.ALTERAC_MOUNTAINS },
					{ 20.0, 63.6, MAP.ALTERAC_MOUNTAINS },
				},
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					2451,	-- Crested Heater Shield
					2448,	-- Heavy Pavise
					2446,	-- Kite Shield
					2445,	-- Large Metal Shield
					17189,	-- Metal Buckler
					17190,	-- Ornate Buckler
					17192,	-- Reinforced Targe
					17188,	-- Ringed Buckler
				}},
			}),
			n(29547, {	-- Applebough <Fruit Vendor>
				coord = { 14.4, 65.8, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {
					SymSelector.select("VENDOR_FOOD_FRUIT"),	-- Fruit
					{ "pop" },
				},
				groups = {
					i(285359),	-- Warm Apple Juice
				},
			}),
			n(32287, {	-- Archmage Alvareaux <Quartermaster>
				coord = { 14.0, 63.2, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				groups = bubbleDownClassicRep(FACTION_FOREVER_KIRIN_TOR, {
					{	-- Neutral
					}, {	-- Friendly
						i(276986),	-- Pattern: Azure Gustwoven Hood (RECIPE!)
						i(276987),	-- Pattern: Azure Gustwoven Spaulders (RECIPE!)
						i(276990),	-- Pattern: Azure Stormsewn Cowl (RECIPE!)
						i(276991),	-- Pattern: Azure Stormsewn Epaulets (RECIPE!)
						i(276988),	-- Pattern: Azure Windraveled Cover (RECIPE!)
						i(276989),	-- Pattern: Azure Windraveled Drapes (RECIPE!)
						i(276984),	-- Plans: Azure Skyforged Helm (RECIPE!)
						i(276985),	-- Plans: Azure Skyforged Pauldrons (RECIPE!)
					}, {	-- Honored
					}, {	-- Revered
					}, {	-- Exalted
						i(285327),	-- Kirin Tor Tabard
					},
				}),
			}),
			n(275625, {	-- Bartram Haller <Dagger & Fist Weapon Merchant>
				coord = { 14.6, 71.2, MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_ONLY,
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					2207,	-- Jambiya
					2209,	-- Kris
					15909,	-- Left-Handed Blades
					15906,	-- Left-Handed Brass Knuckles
					15907,	-- Left-Handed Claw
					2208,	-- Poniard
					15904,	-- Right-Handed Blades
					15905,	-- Right-Handed Brass Knuckles
					15903,	-- Right-Handed Claw
				}},
			}),
			n(30885, {	-- Blazik Fireclaw <Armor Quartermaster>
				coord = { 16.0, 71.0, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {
					SymSelector.select("PREMIER_PVP_ALLIANCE"),
					{ "pop" },
					{ "exclude", "headerID", WEAPONS },
					{ "exclude", "itemID", 272698, 272699, 274969 },	-- Premier Sergeant's Cloak/Cape, Premier Master Sergeant's Insignia ("Dapper" Danik Blackshaft)
				},
				races = ALLIANCE_ONLY,
			}),
			n(275603, {	-- Bragund Brightlink <Mail Armor Merchant>
				coords = {
					{ 12.4, 71.0, MAP.ALTERAC_MOUNTAINS },
					{ 12.6, 70.8, MAP.ALTERAC_MOUNTAINS },
				},
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_POLISHED_SCALE,	-- Polished Scale
						SymSelector.VENDOR_SCALEMAIL,	-- Scalemail
					},
					{ "pop" },
				},
			}),
			n(252000, {	-- Brammold Deepmine <Antiques>
				coord = { 15.8, 68.6, MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_ONLY,
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					2361,	-- Battleworn Hammer
					35,	-- Bent Staff
					3661,	-- Handcrafted Staff
					2508,	-- Old Blunderbuss
					37,	-- Worn Axe
					12282,	-- Worn Battleaxe
					2092,	-- Worn Dagger
					36,	-- Worn Mace
					2504,	-- Worn Shortbow
					25,	-- Worn Shortsword
					876,	-- Worn Wooden Buckler
					2362,	-- Worn Wooden Shield
				}},
			}),
			n(2480, {	-- Bro'kin <Alchemy Supplies>
				coord = { 38.0, 38.0, MAP.ALTERAC_MOUNTAINS },
				groups = {
					i(14634, {	-- Recipe: Frost Oil (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(32337, {	-- Christi Stockton <Wine Vendor>
				coord = { 20.0, 67.2, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				groups = {
					i(260631),	-- Arcane Wine
					i(285362),	-- Red Wine Glass
				},
			}),
			n(32333, {	-- "Dapper" Danik Blackshaft <Officer Accessories Quartermaster>
				coords = {
					{ 16.0, 70.4, MAP.ALTERAC_MOUNTAINS },
					{ 16.2, 70.6, MAP.ALTERAC_MOUNTAINS },
				},
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {
					{ "select", "npcID", 12781 },	-- Master Sergeant Biggins <Officer Accessories Quartermaster>
					{ "pop" },
				},
				races = ALLIANCE_ONLY,
			}),
			n(251999, {	-- Debbi Moore
				coord = { 15.4, 68.2, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					7341,	-- Cubic Zirconia Ring
					7340,	-- Flawless Diamond Solitaire
					7339,	-- Miniscule Diamond Ring
					7338,	-- Mood Ring
					7342,	-- Silver Piffeny Band
					7337,	-- The Rock
				}},
			}),
			n(252083, {	-- Derek Odds <Cooking Supplies>
				coord = { 12.4, 65.8, MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					21219,	-- Recipe: Sagefish Delight (RECIPE!)
					21099,	-- Recipe: Smoked Sagefish (RECIPE!)
				}},
			}),
			n(251975, {	-- Harold Winston <Jewelry Vendor>
				-- TODO: coord (none on Wowhead yet)
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					7341,	-- Cubic Zirconia Ring
					7340,	-- Flawless Diamond Solitaire
					7339,	-- Miniscule Diamond Ring
					7338,	-- Mood Ring
					7342,	-- Silver Piffeny Band
					7337,	-- The Rock
				}},
			}),
			n(275622, {	-- Kerta the Bold <Axe & Polearm Merchant>
				coord = { 14.6, 70.8, MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_ONLY,
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					926,	-- Battle Axe
					2025,	-- Bearded Axe
					2029,	-- Cleaver
					927,	-- Double Axe
					853,	-- Hatchet
					15811,	-- Heavy Spear
					15810,	-- Short Spear
					1196,	-- Tabar
				}},
			}),
			n(251955, {	-- Lucian Trias <Bread & Cheese Vendor>
				coord = { 20.2, 67.4, MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_ONLY,
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					2209,	-- Kris
				}},
			}),
			n(32334, {	-- Nixi Fireclaw <Weapons Quartermaster>
				coord = { 16.2, 71.2, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {
					SymSelector.select("PREMIER_PVP_ALLIANCE"),
					{ "find", "headerID", WEAPONS },	-- Premier Grand Marshal Weapons
					{ "pop" },
				},
				races = ALLIANCE_ONLY,
			}),
			n(275596, {	-- Rafael Langrom <Leather Armor Merchant>
				coord = { 12.6, 71.0, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CUIRBOULLI,	-- Cuirboulli
						SymSelector.VENDOR_CURED_LEATHER,	-- Cured Leather
					},
					{ "pop" },
				},
			}),
			n(2684, {	-- Rizz Loosebolt <Engineering Supplies>
				coord = { 47.3, 35.2, MAP.ALTERAC_MOUNTAINS },
				groups = {
					i(13308, {	-- Schematic: Ice Deflector (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(251980, {	-- Rueben Lauren <Cloth Armor Merchant>
				coord = { 15.8, 65.2, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_EMBROIDERED,	-- Embroidered
						SymSelector.VENDOR_RUSSET,	-- Russet
					},
					{ "pop" },
				},
			}),
			n(251981, {	-- Sheddle Glossgleam <Cobbler>
				coords = {
					{ 16.4, 65.4, MAP.ALTERAC_MOUNTAINS },
					{ 16.4, 65.6, MAP.ALTERAC_MOUNTAINS },
				},
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					840,	-- Heavy Weave Shoes
					792,	-- Knitted Sandals
					2149,	-- Polished Scale Boots
					2467,	-- Studded Boots
					202,	-- Thick Cloth Shoes
					2117,	-- Thin Cloth Shoes
				}},
			}),
			n(6779, {	-- Smudge Thunderwood <Poison Vendor>
				coord = { 86.0, 79.6, MAP.ALTERAC_MOUNTAINS },
				groups = {
					i(18160, {	-- Recipe: Thistle Tea (RECIPE!)
						classes = { ROGUE },
					}),
				},
			}),
			n(251976, {	-- Tiffany Cartier <Jewelry Vendor>
				-- TODO: coord (none on Wowhead yet)
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					7341,	-- Cubic Zirconia Ring
					7340,	-- Flawless Diamond Solitaire
					7339,	-- Miniscule Diamond Ring
					7338,	-- Mood Ring
					7342,	-- Silver Piffeny Band
					7337,	-- The Rock
				}},
			}),
			n(275623, {	-- Valaden Silverblade <Sword Merchant>
				coord = { 14.6, 71.2, MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_ONLY,
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					1198,	-- Claymore
					851,	-- Cutlass
					922,	-- Dacian Falx
					2024,	-- Espadon
					2207,	-- Jambiya
					2209,	-- Kris
					923,	-- Longsword
					2208,	-- Poniard
					2027,	-- Scimitar
				}},
			}),
			n(275598, {	-- Valerie Langrom <Leather Armor Merchant>
				coord = { 12.6, 71.0, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CUIRBOULLI,	-- Cuirboulli
						SymSelector.VENDOR_CURED_LEATHER,	-- Cured Leather
					},
					{ "pop" },
				},
			}),
			n(275626, {	-- Walther Whiteford <Mace Merchant>
				coord = { 14.6, 71.2, MAP.ALTERAC_MOUNTAINS },
				races = ALLIANCE_ONLY,
				timeline = { TIMELINE.ADDED_1_60_1 },
				sym = {{ "select", "itemID",
					925,	-- Flail
					1197,	-- Giant Mace
					2028,	-- Hammer
					852,	-- Mace
					924,	-- Maul
					2026,	-- Rock Hammer
				}},
			}),
			n(256372, {	-- Windle Sparkshine
				coord = { 14.4, 66.4, MAP.ALTERAC_MOUNTAINS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				groups = {
					i(285104),	-- Windle's Lighter
				},
			}),
			n(6777, {	-- Zan Shivsproket <Speciality Engineer>
				coord = { 86.0, 80.0, MAP.ALTERAC_MOUNTAINS },
				groups = {
					i(7742, {	-- Schematic: Gnomish Cloaking Device (RECIPE!)
						isLimited = true,
					}),
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(3711, {	-- Belamoore's Research Journal
				cr = 2415,	-- Warden Belamoore
			}),
			i(8491, {	-- Black Tabby Cat (PET!)
				races = HORDE_ONLY,
				crs = {
					2271,	-- Dalaran Shield Guard
					2358,	-- Dalaran Summoner
					2272,	-- Dalaran Theurgist
				},
			}),
			i(1280, {	-- Cloaked Hood
				cr = 2246,	-- Syndicate Assassin
				coords = {
					{ 48.8, 9.2, MAP.ALTERAC_MOUNTAINS },
					{ 49.6, 10.0, MAP.ALTERAC_MOUNTAINS },
				},
			}),
			i(11206, {	-- Formula: Enchant Cloak - Lesser Agility (RECIPE!)
				cr = 2246,	-- Syndicate Assassin
			}),
			i(255727, {	-- Manual: Superior Poultice (RECIPE!)
				cr = 2243,	-- Syndicate Sentry
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(1993, {	-- Ogremind Ring
				cr = 2255,	-- Crushridge Mage
			}),
			i(5775, {	-- Pattern: Black Silk Pack (RECIPE!)
				cr = 2434,	-- Shadowy Assassin
			}),
			i(251391, {	-- Plans: Hard Gold Pauldrons (RECIPE!)
				cr = 2252,	-- Crushridge Ogre
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(3745, {	-- Rune of Opening
				cr = 2358,	-- Dalaran Summoner
			}),
			i(284870, {	-- Schematic: Unsanctified Grenade (RECIPE!)
				cr = 2287,	-- Crushridge Warmonger
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(1602, {	-- Sickle Axe
				cr = 2287,	-- Crushridge Warmonger
				coords = {
					{ 42.2, 28.8, MAP.ALTERAC_MOUNTAINS },
					{ 42.8, 31.0, MAP.ALTERAC_MOUNTAINS },
					{ 44.2, 33.8, MAP.ALTERAC_MOUNTAINS },
					{ 44.4, 30.4, MAP.ALTERAC_MOUNTAINS },
				},
			}),
			i(213421, {	-- Singed Note (QS!)
				timeline = { TIMELINE.ADDED_1_60_1 },
				crs = {
					2318,	-- Argus Shadow Mage
					2319,	-- Syndicate Wizard
				},
			}),
			i(3703, {	-- Southshore Stout
				cr = 2440,	-- Drunken Footpad
			}),
			i(5245, {	-- Summoner's Wand
				cr = 2358,	-- Dalaran Summoner
				coords = {
					{ 30.8, 31.6, MAP.ALTERAC_MOUNTAINS },
					{ 33.6, 40.6, MAP.ALTERAC_MOUNTAINS },
					{ 27.8, 40.6, MAP.ALTERAC_MOUNTAINS },
				},
				races = HORDE_ONLY,
			}),
		}),
	},
});
