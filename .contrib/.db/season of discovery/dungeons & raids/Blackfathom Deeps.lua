-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

instanceroot(227, {	-- Blackfathom Deeps
	gameMapID = 48,	-- Blackfathom Deeps
	lore = "Situated along the Zoram Strand of Ashenvale, Blackfathom Deeps was once a glorious temple dedicated to the night elves' moon-goddess, Elune. However, the great Sundering shattered the temple - sinking it beneath the waves of the Veiled Sea. There it remained untouched - until, drawn by its ancient power - the naga and satyr emerged to plumb its secrets. Legends hold that the ancient beast, Aku'mai, has taken up residence within the temple's ruins. Aku'mai, a favored pet of the primordial Old Gods, has preyed upon the area ever since. Drawn to Aku'mai's presence, the cult known as the Twilight's Hammer has also come to bask in the Old Gods' evil presence.",
	zoneTextAreaID = 719,	-- Blackfathom Deeps
	coord = { 14.0, 11.1, ASHENVALE },
	maps = { BLACKFATHOM_DEEPS, BLACKFATHOM_DEEPS_LEVEL2, BLACKFATHOM_DEEPS_LEVEL3 },
	sharedLockout = 1,
	isRaid = true,
	lvl = 19,
	groups = {
		n(ZONE_DROPS, {
			i(1454),	-- Axe of the Enforcer
			i(3414),	-- Crested Scepter
			i(3413),	-- Doomspike
			i(2567),	-- Evocator's Blade
			i(1481),	-- Grimclaw
			i(3416),	-- Martyr's Chain
			i(3417),	-- Onyx Claymore
			i(1491),	-- Ring of Precision
			i(2034),	-- Scholarly Robes
			i(2271),	-- Staff of the Blessed Seer
			i(3415),	-- Staff of the Friar
			i(1486),	-- Tree Bark Jacket
		}),
		-- In Season of Discovery, this version of the instance has been deprecated and removed in favor of the raid.
		d(DIFFICULTY.DUNGEON.NORMAL, bubbleDownTimelineEventSelf(REMOVED_1_15_0, {
		n(QUESTS, {
			q(6564, {	-- Allegiance to the Old Gods (1/2)
				description = "For this to drop, you need to be on the Essence of Aku'Mai quest.",
				sourceQuest = 6563,	-- The Essence of Aku'Mai [Pre-CATA]
				qs = 16790,	-- Damp Note (QS!)
				races = HORDE_ONLY,
				cr = 4802,	-- Blackfathom Tide Priestess
				lvl = 17,
			}),
			q(6565, {	-- Allegiance to the Old Gods (2/2)
				sourceQuest = 6564,	-- Allegiance to the Old Gods (1/2)
				qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
				coord = { 11.6, 34.3, ASHENVALE },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/1 Lorgus Jett slain
						provider = { "n", 12902 },	-- Lorgus Jett
					}),
					i(17695),	-- Chestnut Mantle
					i(17694),	-- Band of the Fist
				},
			}),
			q(908, {	-- Amongst the Ruins
				qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
				coord = { 11.6, 34.3, ASHENVALE },
				timeline = { REMOVED_1_2_4 },
				description = "This quest gets marked as completed when you complete the quest 'Amongst the Ruins' (6921).",
				races = HORDE_ONLY,
				lvl = 21,
				groups = {
					objective(1, {	-- 0/1 Fathom Core
						provider = { "i", 16762 },	-- Fathom Core
					}),
				},
			}),
			q(6921, {	-- Amongst the Ruins
				qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
				coord = { 11.6, 34.3, ASHENVALE },
				timeline = { ADDED_1_2_4 },
				races = HORDE_ONLY,
				lvl = 21,
				groups = {
					objective(1, {	-- 0/1 Fathom Core
						provider = { "i", 16762 },	-- Fathom Core
					}),
				},
			}),
			q(6922, {	-- Baron Aquanis
				qs = 16782,	-- Strange Water Globe (QS!)
				maps = { ASHENVALE },
				races = HORDE_ONLY,
				lvl = 21,
				groups = {
					i(16886),	-- Outlaw Sabre
					i(16887),	-- Witch's Finger
				},
			}),
			q(1200, {	-- Blackfathom Villainy (A)
				sourceQuest = 1198,	-- In Search of Thaelrid
				qg = 4787,	-- Argent Guard Thaelrid <The Argent Dawn>
				maps = { DARNASSUS },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Head of Kelris
						provider = { "i", 5881 },	-- Head of Kelris
						cr = 4832,	-- Twilight Lord Kelris
					}),
					i(7002),	-- Arctic Buckler
					i(7001),	-- Gravestone Scepter
				},
			}),
			q(6561, {	-- Blackfathom Villainy (H)
				qg = 4787,	-- Argent Guard Thaelrid <The Argent Dawn>
				maps = { THUNDER_BLUFF },
				races = HORDE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Head of Kelris
						provider = { "i", 5881 },	-- Head of Kelris
						cr = 4832,	-- Twilight Lord Kelris
					}),
					i(7002),	-- Arctic Buckler
					i(7001),	-- Gravestone Scepter
				},
			}),
			q(1198, {	-- In Search of Thaelrid
				description = "This quest is also available to Horde, though the questgiver is a bit out of the way. (And, of course, it doesn't grant the Darnassus rep.)",
				qg = 4786,	-- Dawnwatcher Shaedlass <The Argent Dawn>
				coord = { 28.7, 52.1, DARNASSUS },
				isBreadcrumb = true,
				lvl = 18,
			}),
			q(971, {	-- Knowledge in the Deeps
				sourceQuest = 968,	-- The Powers Below
				qg = 2786,	-- Gerrig Bonegrip
				coord = { 50.8, 5.6, IRONFORGE },
				races = ALLIANCE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Lorgalis Manuscript
						providers = {
							{ "i", 5359 },	-- Lorgalis Manuscript
							{ "o", 13949 },	-- Pitted Iron Chest
						},
						description = "Guarded by a few Naga in the underwater room directly to the right of Ghamoo-ra.",
					}),
					i(6743),	-- Sustaining Ring
				},
			}),
			q(1275, {	-- Researching the Corruption
				sourceQuest = 3765,	-- The Corruption Abroad
				qg = 8997,	-- Gershala Nightwhisper
				coord = { 38.3, 43.0, DARKSHORE },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/8 Corrupted Brain Stem
						provider = { "i", 5952 },	-- Corrupted Brain Stem
						crs = {
							4807,	-- Blackfathom Myrmidon
							4803,	-- Blackfathom Oracle
							4805,	-- Blackfathom Sea Witch
							4802,	-- Blackfathom Tide Priestess
							4799,	-- Fallenroot Hellcaller
							4789,	-- Fallenroot Rogue
							4788,	-- Fallenroot Satyr
							4798,	-- Fallenroot Shadowstalker
							4831,	-- Lady Sarevess
						},
					}),
					i(7003),	-- Beetle Clasps
					i(7004),	-- Prelacy Cape
				},
			}),
			q(6563, {	-- The Essence of Aku'Mai [Pre-CATA]
				sourceQuest = 6562,	-- Trouble in the Deeps
				qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
				coord = { 11.6, 34.3, ASHENVALE },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					objective(1, {	-- 0/20 Sapphire of Aku'Mai
						providers = {
							{ "i",  16784 },	-- Sapphire of Aku'Mai
							{ "o", 178184 },	-- Sapphire of Aku'Mai
							{ "o", 178185 },	-- Sapphire of Aku'Mai
							{ "o", 178186 },	-- Sapphire of Aku'Mai
						},
					}),
				},
			}),
			q(6562, {	-- Trouble in the Deeps
				qg = 11862,	-- Tsunaman
				coord = { 47.3, 64.4, STONETALON_MOUNTAINS },
				maps = { ASHENVALE },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 17,
			}),
			q(1199, {	-- Twilight Falls
				qg = 4784,	-- Argent Guard Manados <The Argent Dawn>
				coord = { 38.3, 43.0, DARNASSUS },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/10 Twilight Pendant
						provider = { "i", 5879 },	-- Twilight Pendant
						crs = {
							4809,	-- Twilight Acolyte
							4811,	-- Twilight Aquamancer
							4814,	-- Twilight Elementalist
							4812,	-- Twilight Loreseeker
							4810,	-- Twilight Reaver
							4813,	-- Twilight Shadowmage
						},
					}),
					i(7000),	-- Heartwood Girdle
					i(6998),	-- Nimbus Boots
				},
			}),
		}),
		n(TREASURES, {
			o(19018, {	-- Giant Clam
				i(2143),	-- Cuirboulli Boots (confirmed - Danny Donkey)
				i(5500),	-- Iridescent Pearl
				i(5504),	-- Tangy Clam Meat
			}),
		}),
		n(4887, {	-- Ghamoo-ra
			groups = {
				i(6907),	-- Tortoise Armor
				i(6908),	-- Ghamoo-ra's Bind
			},
		}),
		n(4831, {	-- Lady Sarevess
			groups = {
				i(11121),	-- Darkwater Talwar
				i(3078),	-- Naga Heartpiercer
				i(888),	-- Naga Battle Gloves
			},
		}),
		o(177964, {	-- Fathom Stone
			description = "In the water below the Twilight bridge.\n\nWARNING: Spawns Baron Aquanis.",
			sourceQuests = {
				6921,	-- Amongst the Ruins
			},
			races = HORDE_ONLY,
			groups = {
				i(16762),	-- Fathom Core
				n(12876, {	-- Baron Aquanis
					description = "This boss can only be summoned by Horde players on the Amongst the Ruins quest.",
					groups = {
						i(16782),	-- Strange Water Globe
					},
				}),
			},
		}),
		n(6243, {	-- Gelihast
			groups = {
				i(6906),	-- Algae Fists
				i(1470),	-- Murloc Skin Bag
				i(6905),	-- Reef Axe
			},
		}),
		n(4830, {	-- Old Serra'kis
			groups = {
				i(6904),	-- Bite of Serra'kis
				i(6902),	-- Bands of Serra'kis
				i(6901),	-- Glowing Thresher Cape
			},
		}),
		n(4832, {	-- Twilight Lord Kelris
			groups = {
				i(1155),	-- Rod of the Sleepwalker
				i(6903),	-- Gaze Dreamer Pants
			},
		}),
		n(4829, {	-- Aku'mai
			groups = {
				ach(632),	-- Blackfathom Deeps
				i(6909),	-- Strike of the Hydra
				i(6911),	-- Moss Cinch
				i(6910),	-- Leech Pants
			},
		}),
		})),
		applyclassicphase(SOD_PHASE_ONE, d(DIFFICULTY.SOD.PLAYER10, {
			description = "This instance was converted from a normal difficulty dungeon into a 10-player raid instance.",
			timeline = { ADDED_1_15_0 },
			lvl = 25,
			groups = {
				n(QUESTS, {
					q(78927, {	-- Allegiance to the Old Gods
						qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
						coord = { 11.6, 34.3, ASHENVALE },
						races = HORDE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/1 Lorgus Jett slain
								provider = { "n", 12902 },	-- Lorgus Jett
							}),
							i(211467),	-- Band of the Iron Fist
							i(211468),	-- Frayed Chestnut Mantle
						},
					}),
					q(79099, {	-- Baron Aquanis (A)
						description = "PROTIP: Completing this quest gives you a portal to BFD!",
						qg = 214876,	-- Davius Voidstar
						coord = { 36.8, 43.6, DARKSHORE },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/1 Strange Water Globe
								provider = { "i", 211818 },	-- Strange Water Globe
								cr = 202699,	-- Baron Aquanis
							}),
						},
					}),
					q(78920, {	-- Baron Aquanis (H)
						qg = 12736,	-- Je'neu Sancrea <The Earthen Ring>
						qs = 211454,	-- Strange Water Globe (QS!)
						coord = { 11.6, 34.2, ASHENVALE },
						races = HORDE_ONLY,
						lvl = 25,
						groups = {
							i(16886),	-- Outlaw Sabre
							i(16887),	-- Witch's Finger
						},
					}),
					q(78921, {	-- Blackfathom Villainy (A)
						qg = 4787,	-- Argent Guard Thaelrid <The Argent Dawn>
						maps = { DARNASSUS },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/1 Head of Kelris
								provider = { "i", 5881 },	-- Head of Kelris
								cr = 209678,	-- Twilight Lord Kelris
							}),
							i(211460),	-- Ancient Arctic Buckler
							i(211461),	-- Inscribed Gravestone Scepter
						},
					}),
					q(78922, {	-- Blackfathom Villainy (H)
						qg = 4787,	-- Argent Guard Thaelrid <The Argent Dawn>
						maps = { THUNDER_BLUFF },
						races = HORDE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/1 Head of Kelris
								provider = { "i", 5881 },	-- Head of Kelris
								cr = 209678,	-- Twilight Lord Kelris
							}),
							i(211460),	-- Ancient Arctic Buckler
							i(211461),	-- Inscribed Gravestone Scepter
						},
					}),
					q(78923, {	-- Knowledge in the Deeps
						qg = 2786,	-- Gerrig Bonegrip
						coord = { 50.8, 5.6, IRONFORGE },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/1 Lorgalis Manuscript
								providers = {
									{ "i", 5359 },	-- Lorgalis Manuscript
									{ "o", 13949 },	-- Pitted Iron Chest
								},
								description = "Guarded by a few Naga in the underwater room directly to the right of Ghamoo-ra.",
							}),
							i(211462),	-- Ever-Sustaining Ring
						},
					}),
					q(78926, {	-- Researching the Corruption
						sourceQuest = 3765,	-- The Corruption Abroad
						qg = 8997,	-- Gershala Nightwhisper
						coord = { 38.3, 43.0, DARKSHORE },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/8 Corrupted Brain Stem
								provider = { "i", 5952 },	-- Corrupted Brain Stem
								crs = {
									4807,	-- Blackfathom Myrmidon
									4803,	-- Blackfathom Oracle
									4805,	-- Blackfathom Sea Witch
									4802,	-- Blackfathom Tide Priestess
									4799,	-- Fallenroot Hellcaller
									4789,	-- Fallenroot Rogue
									4788,	-- Fallenroot Satyr
									4798,	-- Fallenroot Shadowstalker
									4831,	-- Lady Sarevess
									216660,	-- Fallenroot Rogue
									204645,	-- Blackfathom Elite
									216662,	-- Blackfathom Oracle
									216659,	-- Fallenroot Satyr
									216661,	-- Blackfathom Tide Priestess
								},
							}),
							i(211463),	-- Chittering Beetle Clasps
							i(211464),	-- Worn Prelacy Cape
						},
					}),
					q(3765, {	-- The Corruption Abroad
						qg = 4984,	-- Argos Nightwhisper
						coords = {
							{ 21.6, 55.6, STORMWIND_CITY },
						},
						maps = { DARKSHORE },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
						lvl = 20,
					}),
					q(78916, {	-- The Heart of the Void (A)
						qg = 215367,	-- Dawnwatcher Selgorm <The Argent Dawn>
						qs = 209693,	-- Perfect Blackfathom Pearl (QS!)
						coord = { 56.0, 24.5, DARNASSUS },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							i(211451),	-- Acolyte's Void Pearl
							i(211449),	-- Avenger's Void Pearl
							i(211450),	-- Invoker's Void Pearl
						},
					}),
					q(78917, {	-- The Heart of the Void (H)
						qg = 9087,	-- Bashana Runetotem
						qs = 211452,	-- Perfect Blackfathom Pearl (QS!)
						coord = { 70.8, 33.8, THUNDER_BLUFF },
						races = HORDE_ONLY,
						lvl = 25,
						groups = {
							i(211451),	-- Acolyte's Void Pearl
							i(211449),	-- Avenger's Void Pearl
							i(211450),	-- Invoker's Void Pearl
						},
					}),
					q(78925, {	-- Twilight Falls
						qg = 4784,	-- Argent Guard Manados <The Argent Dawn>
						coord = { 38.3, 43.0, DARNASSUS },
						races = ALLIANCE_ONLY,
						lvl = 25,
						groups = {
							objective(1, {	-- 0/10 Twilight Pendant
								provider = { "i", 5879 },	-- Twilight Pendant
								crs = {
									4809,	-- Twilight Acolyte
									4811,	-- Twilight Aquamancer
									4814,	-- Twilight Elementalist
									4812,	-- Twilight Loreseeker
									4810,	-- Twilight Reaver
									4813,	-- Twilight Shadowmage
								},
							}),
							i(211466),	-- Tender's Heartwood Girdle
							i(211465),	-- Nimbus Boots of Insight
						},
					}),
				}),
				n(PROFESSIONS, {
					n(212159, {	-- Old Serra'kis <The Devoured>
						sourceQuest = 78907,	-- Speak to the Dead
						OnUpdate = [[_.OnUpdateDB.SOD_FOR_CRAFTER]],
						groups = {
							i(211419),	-- Handful of Shifting Scales
						},
					}),
					o(411358, {	-- Artisan's Chest
						provider = { "i", 211420 },	-- Shifting Scale Talisman
						sourceQuest = 78909,	-- Shifting Scale Talisman
						OnUpdate = [[_.OnUpdateDB.SOD_FOR_CRAFTER]],
						groups = {
							i(211421),	-- The Box
						},
					}),
				}),
				n(TREASURES, {
					description = "After dealing with Aku'mai, you can head back to Lady Sarevess' cave and delve deeper, now that the waterfall is gone. At the very end of the cave, you will be able to loot the recipes from a table.",
					groups = {
						i(211849, {	-- Formula: Blackfathom Mana Oil
							provider = { "o", 415614 },	-- Mysterious Formulae
						}),
						i(211846, {	-- Blackfathom Sharpening Stone
							provider = { "o", 415614 },	-- Mysterious Formulae
						}),
					},
				}),
				n(COMMON_BOSS_DROPS, {
					description = "The Twilight armor sets can drop from any of the last 4 bosses.",
					crs = {
						204921,	-- Gelihast
						207356,	-- Lorgus Jett
						209678,	-- Twilight Lord Kelris
						213334,	-- Aku'mai
					},
					groups = {
						i(211505),	-- Twilight Avenger's Helm
						i(211504),	-- Twilight Avenger's Chain
						i(211506),	-- Twilight Avenger's Boots
						i(211507),	-- Twilight Elementalist's Cowl
						i(211509),	-- Twilight Elementalist's Robe
						i(211508),	-- Twilight Elementalist's Footpads
						i(209683),	-- Twilight Invoker's Shawl
						i(209671),	-- Twilight Invoker's Robes
						i(209669),	-- Twilight Invoker's Shoes
						i(211510),	-- Twilight Slayer's Cowl
						i(211512),	-- Twilight Slayer's Tunic
						i(211511),	-- Twilight Slayer's Footpads
					},
				}),
				e(2694, {	-- Baron Aquanis
					dungeonEncounterID = 2694,	-- Baron Aquanis
					creatureID = 202699,
					description = "Baron Aquanis sits stationary atop three broken platforms, and raid members must dodge his mechanics to avoid being thrown into the water and possibly aggroing extra enemies - Bubble Beam knocks enemies in front of him, and Depth Charge knocks back anyone close to the target! In addition to this, players must jump through platforms to avoid Torrential Downpour damage.",
					groups = {
						i(211454, {	-- Strange Water Globe
							races = HORDE_ONLY,
						}),
						i(204807),	-- Fathomblade
						i(209590),	-- Cracked Water Globe
						i(209825),	-- Droplet Choker
						i(209422),	-- High Tide Choker
						i(209423),	-- Flowing Scarf
						i(209676),	-- Shoulderguards of Crushing Depths
						i(209828),	-- Sub-Zero Pauldrons
						i(204804),	-- Hydraxian Bangles
						i(211852),	-- Handwraps of Befouled Water
						i(209421),	-- Cord of Aquanis
						i(209677),	-- Loop of Swift Currents
					},
				}),
				e(2697, {	-- Ghamoo-ra
					dungeonEncounterID = 2697,	-- Ghamoo-ra
					creatureID = 201722,
					description = "Ghamoo-ra patrols around an island and requires clearing around the area before being engageed. In the fight itself, tanks must taunt swap to avoid massive stacks of Crunch Armor, while other members of the raid must deal with Ghamoo-ra's shield, Aqua Shell - Deal damage to break it. Once Aqua Shell is broken, DPS the turtle down while dealing with massive raid-wide damage!",
					groups = {
						i(209436),	-- Chipped Bite of Serra'kis
						i(209830),	-- Ironhide Arbalest
						i(209424),	-- Shell Plate Barrier
						i(209523),	-- Shimmering Thresher Cape
						i(209678),	-- Mantle of the Thresher Slayer
						i(209824),	-- Shimmering Shoulderpads
						i(209418),	-- Adamantine Tortoise Armor
						i(209675),	-- Clamweave Tunic
						i(209524),	-- Bindings of Serra'kis
						i(209432),	-- Ghamoo-ra's Cinch
					},
				}),
				e(2699, {	-- Lady Sarevess
					dungeonEncounterID = 2699,	-- Lady Sarevess
					creatureID = 204068,
					description = "Lady Sarevess is accompanied by a tanky Blackfathom Elite that needs to be off-tanked. The main mechanic players must deal with is Freezing Arrow, in which a player is randomly targetted by an arrow that leaves a frost patch that the off-tank can move the Blackfathom Elite to stun it for a short duration. In addition to this, spread out to not chain Forked Lightning damage!",
					groups = {
						i(209564),	-- Guardian's Trident
						i(209525),	-- Honed Darkwater Talwar
						i(209563),	-- Naga Heartrender
						i(209822),	-- Strength of Purpose
						i(211789),	-- Artemis Cowl
						i(211843),	-- Mask of Scorn
						i(211842),	-- Rakkamar's Tattered Thinking Cap
						i(209680),	-- Waterproof Scarf
						i(209679),	-- Azshari Novice's Shoulderpads
						i(209527),	-- Naga Battle Gauntlets
						i(209566),	-- Leggings of the Faithful
						i(209565),	-- Band of Deep Places
						i(209823),	-- Signet of Beasts
					},
				}),
				e(2704, {	-- Gelihast
					dungeonEncounterID = 2704,	-- Gelihast
					creatureID = 204921,
					description = "Gelihast has a quite dangerous curse with Curse of Blackfathom, so you must have ways to decurse it off. The raid must avoid getting hit by Shadow Crash while the tanks taunt swap to prevent reaching high stacks of Shadow Strike. Healers can also dispel the random Fear he throws at people.\n\nThe big mechanic happens once the boss reaches 10% - March of the Murlocs will begin, spawning dozens of murlocs that players must dodge while the boss heals himself and throws more Shadow Crashes. Once fully healed, the fight starts again, with Gelihast summoning low-health Blackfathom Tendril that must be killed. Gelihast will heal himself to full twice with March of the Murlocs before finally dying.",
					groups = {
						i(209567),	-- Coral Reef Axe
						i(209571),	-- Deadlight
						i(209559),	-- Twilight Sage's Walking Stick
						i(209573),	-- Wrathful Spire
						i(209570),	-- Tome of Cavern Lore
						i(209820),	-- Black Shroud Choker
						i(209568),	-- Algae Gauntlets
						i(209572),	-- Black Boiled Leathers
						i(209569),	-- Murloc Hide Kneeboots
						i(209670),	-- Skinwalkers
						i(209821),	-- Ring of Shadowsight
						i(209681),	-- Black Murloc Egg
						i(211491),	-- Bottomless Murloc Skin Bag
					},
				}),
				e(2710, {	-- Lorgus Jett
					dungeonEncounterID = 2710,	-- Lorgus Jett
					creatureID = 207356,
					description = "Lorgus Jett can be found behind a gauntlet of Naga and Murlocs that must be dealt with before engaging the boss itself. Lorgus Jett himself has 3 totems he will use - One totem is spawned every 10 seconds in a set order. You can simply ignore two out of the three totems and DPS Lorgus Jett:\n\n    Corrupted Windfury Totem - Ignore and tank through his enhanced attacks;\n    Corrupted Lightning Shield Totem - Kill this totem immediately once it spawns;\n    Corrupted Molten Fury Totem - Ignore this totem and dodge the molten boulders it spawns.",
					groups = {
						i(209579),	-- Crashing Thunder
						i(209577),	-- Fist of the Wild
						i(209560),	-- Hammer of Righteous Judgement
						i(209818),	-- Sun-Touched Crescent
						i(209682),	-- Sturdy Hood
						i(209578),	-- Glowing Leather Bands
						i(209581),	-- Silver Hand Sabatons
						i(209575),	-- Carved Driftwood Icon
						i(209574),	-- Discarded Tenets of the Silver Hand
						i(209576),	-- Mind-Expanding Mushroom
					},
				}),
				e(2825, {	-- Twilight Lord Kelris
					dungeonEncounterID = 2825,	-- Twilight Lord Kelris
					creatureID = 209678,
					description = "Kelris is a two-phase fight with Phase 1 starting on pull and Phase 2 starting at 35%, so DPS must hold their big cooldowns until Kelris enters Phase 2. Through the fight, players must dodge Shadow Crashes and interrupt Shadowy Chains (priority) and Mind Blast.\n\nThe main difficult in the fight is the Dream Realm mechanic - Every so often, the two closest players to Kelris will be put to Sleep, being sent to a Dream Realm in which they need to kill neutral Phantasmal Priestesses for a chance to spawn a portal to be sent back to reality. After 30 seconds in the Dream Phase, the Priestesses will become aggressive and attack the two players on the Dream Realm. If possible, avoid using casters to go to the Dream Realm, as the Priestesses have high magical resistance.\n\nOnce Kelris reaches 35%, Phase 2 will start - Kelris will no longer send players to the Dream Realm, but will deal increased damage, in addition to his previous interruptible spells now being immune to interrupts. Save your resources and spread around the room to burn the boss down!",
					groups = {
						i(209561),	-- Rod of the Ancient Sleepwalker
						i(209694),	-- Blackfathom Ritual Dagger
						i(209674),	-- Phoenix Ignition
						i(211458),	-- Tome of Shadow Warding
						i(209673),	-- Glowing Fetish Amulet
						i(209686),	-- Jagged Bone Necklace
						i(209817),	-- Voidwalker Brooch
						i(209672),	-- Black Fingerless Gloves
						i(211455),	-- Slick Fingerless Gloves
						i(211457),	-- Twilight Defender's Girdle
						i(209667),	-- Gaze Dreamer Leggings
						i(209668),	-- Signet of the Twilight Lord
						i(209816),	-- Fetish of Mischief
						i(211492),	-- Kelris's Satchel
					},
				}),
				e(2891, {	-- Aku'mai
					dungeonEncounterID = 2891,	-- Aku'mai
					creatureID = 213334,
					description = "Once engaged, all raid members should stay close to Aku'mai at all times, to easily dodge the Corrosive Blast cones. Getting hit by this gives a stack of Corrosion. Tanks will naturally be affected with Corrosion over time, and once they reach 3-4 stacks of Corrosion, they must drag themselves and the boss to one of the four Cleansing Pool scattered across the room - Cleansing themselves and generating adds that must be killed.\n\nOnce Aku'mai hits 50%, he will enter Phase 2 by casting Dark Protection becoming big and voidlike. His abilities remain mostly the same, but now deal Shadow damage instead of Nature. The main difference is that Corrosion becomes Shadow Seep, and tanks must taunt swap to avoid getting high stacks of the debuff. It is possible to cleanse these the same way as you did Corrosion in Phase 1, but it is largely unnecessary if your DPS is good.",
					groups = {
						i(209693),	-- Perfect Blackfathom Pearl
						i(211452),	-- Perfect Blackfathom Pearl
						i(211456),	-- Dagger of Willing Sacrifice
						i(209562),	-- Deadly Strike of the Hydra
						i(209691),	-- Vampiric Boot Knife
						i(209534),	-- Azshari Arbalest
						i(209688),	-- Bael Modan Blunderbuss
						i(209580),	-- Gusting Wind
						i(209690),	-- Shadowscale Coif
						i(209692),	-- Sentinel Pauldrons
						i(209687),	-- Hydra Hide Cuirass
						i(209685),	-- Ancient Moss Cinch
						i(209684),	-- Soul Leech Pants
						i(209689),	-- Crabshell Waders
					},
				}),
			},
		})),
	},
});

