---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_ALLIANCE_DESCRIPTION = createLocalizationString({
	readable = "This item is only naturally accessible to Alliance players due to the allegiance of the...",
	constant = "THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_ALLIANCE_DESCRIPTION",
	export = true,
	text = {
		en = "This item is only naturally accessible to Alliance players due to the allegiance of the creatures that drop this item.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由于掉落此物品的生物的阵营归属，只有联盟玩家才能自然获得此物品。",
		-- TODO: tw = "",
	},
});

maproot(MAP.KALIMDOR, MAP.ASHENVALE, {
	lore = "Ashenvale is a beautiful forest and ancestral home of the Night Elves that has recently come under attack by the Horde. The capital city of Astranaar is under attack, as well as the forest from the Warsong Lumber Camp.",
	icon = 236713,
	groups = {
		n(ACHIEVEMENTS, {
			ach(845),	-- Explore Ashenvale
		}),
		explorationHeader({
			exploration(415),	-- Astranaar
			exploration(438),	-- Bough Shadow
			exploration(422),	-- Fallen Sky Lake
			exploration(434),	-- Felfire Hill
			exploration(417),	-- Fire Scar Shrine
			exploration(2359),	-- Greenpaw Village
			exploration(424),	-- Iris Lake
			exploration(441),	-- Lake Falathim
			exploration(413),	-- Maestra's Post
			exploration(421),	-- Mystral Lake
			exploration(428),	-- Night Run
			exploration(426),	-- Raynewood Retreat
			exploration(430),	-- Satyrnaar
			exploration(420),	-- Silverwind Refuge
			exploration(431),	-- Splintertree Post
			exploration(432),	-- The Dor'Danil Barrow Den
			exploration(419),	-- The Howling Vale
			exploration(418),	-- The Ruins of Stardust
			exploration(416),	-- The Shrine of Aessina
			exploration(414),	-- The Zoram Strand
			exploration(2301),	-- Thistlefur Village
			exploration(437),	-- Warsong Lumber Camp
		}),
		n(FLIGHT_PATHS, {
			fp(28, {	-- Astranaar, Ashenvale
				cr = 4267,	-- Daelyshia <Hippogryph Master>
				coord = { 34.4, 48.0, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
			}),
			fp(61, {	-- Splintertree Post, Ashenvale
				cr = 12616,	-- Vhulgra <Wind Rider Master>
				coord = { 73.2, 61.6, MAP.ASHENVALE },
				races = HORDE_ONLY,
			}),
			fp(58, {	-- Zoram'gar Outpost, Ashenvale
				cr = 11901,	-- Andruk <Wind Rider Master>
				coords = {
					{ 12.2, 33.8, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
			}),
		}),
		lockpicking({
			o(179487, {	-- Waterlogged Footlocker
				coord = { 13.8, 24.7, MAP.ASHENVALE },
				requireSkill = LOCKPICKING,
				learnedAt = 70,
			}),
		}),
		n(PROFESSIONS, {
			prof(ALCHEMY, {
				n(3964, {	-- Kylanna <Expert Alchemist>
					coord = { 50.8, 67.0, MAP.ASHENVALE },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("ALCHEMY_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(FISHING, {
				n(12961, {	-- Kil'Hiwana <Fisherman>
					coord = { 10.8, 33.4, MAP.ASHENVALE },
					races = HORDE_ONLY,
					sym = {
						SymSelector.select("FISHING_APPRENTICE"),
						SymSelector.select("FISHING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(HERBALISM, {
				n(3965, {	-- Cylania Rootstalker <Herbalist>
					coord = { 50.4, 67.0, MAP.ASHENVALE },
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
			prof(LEATHERWORKING, {
				n(3967, {	-- Aayndia Floralwind <Expert Leatherworker>
					coord = { 35.8, 52.0, MAP.ASHENVALE },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("LEATHERWORKING_JOURNEYMAN"),
						{"pop"},
					},
				}),
			}),
			prof(SKINNING, {
				n(6288, {	-- Jayla <Skinner>
					coord = { 50.0, 67.2, MAP.ASHENVALE },
					races = ALLIANCE_ONLY,
					sym = {
						SymSelector.select("SKINNING_APPRENTICE"),
						SymSelector.select("SKINNING_JOURNEYMAN"),
						SymSelector.select("SKINNING_EXPERT"),
						SymSelector.select("SKINNING_ARTISAN"),
						{"pop"},
					},
				}),
			}),
		}),
		n(QUESTS, {
			q(98252, {	-- A Void Path
				sourceQuest = 98251,	-- Never Coming Back
				qg = 267214,	-- Va'xug Firefure
				coord = { 40.4, 61.4, MAP.ASHENVALE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 18,
				-- Objective: guide Va'xug's Eye of Kilrogg (271181) back to the main Ashenvale road; it's tracked by a hidden credit NPC.
			}),
			q(78089, {	-- Advice From Stormwind
				sourceQuest = 78088,	-- A Strange Artifact
				qg = 3663,	-- Delgren the Purifier
				qi = 209748,	-- Althalaxx Orb (PQI!)
				coord = { 26.2, 38.6, MAP.ASHENVALE },
				maps = { MAP.STORMWIND_CITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 22,
			}),
			q(1025, {	-- An Aggressive Defense
				sourceQuest = 1023,	-- Raene's Cleansing (2/11)
				qg = 3691,	-- Raene Wolfrunner
				coord = { 36.6, 49.6, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Foulweald Den Watcher slain
						provider = { "n", 3746 },	-- Foulweald Den Watcher
					}),
					objective(2, {	-- 0/2 Foulweald Ursa slain
						provider = { "n", 3749 },	-- Foulweald Ursa
					}),
					objective(3, {	-- 0/10 Foulweald Totemic slain
						provider = { "n", 3750 },	-- Foulweald Totemic
					}),
					objective(4, {	-- 0/12 Foulweald Warrior slain
						provider = { "n", 3743 },	-- Foulweald Warrior
					}),
				},
			}),
			q(6503, {	-- Ashenvale Outrunners
				qg = 12867,	-- Kuray'bin
				coords = {
					{ 71.0, 68.2, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				lvl = 19,
				groups = {
					objective(1, {	-- 0/9 Ashenvale Outrunner slain
						provider = { "n", 12856 },	-- Ashenvale Outrunner
					}),
				},
			}),
			q(1010, {	-- Bathran's Hair
				qg = 3847,	-- Orendil Broadleaf
				coord = { 26.4, 38.6, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/5 Bathran's Hair
						providers = {
							{ "i", 5437 },	-- Bathran's Hair
							{ "o", 17282 },	-- Plant Bundle
						},
						coord = { 31.8, 22.9, MAP.ASHENVALE },
					}),
				},
			}),
			q(216, {	-- Between a Rock and a Thistlefur
				qg = 12757,	-- Karang Amakkar
				coords = {
					{ 11.8, 34.4, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				lvl = 21,
				groups = {
					objective(1, {	-- 0/12 Thistlefur Avenger slain
						provider = { "n", 3925 },	-- Thistlefur Avenger
					}),
					objective(2, {	-- 0/12 Thistlefur Shaman slain
						provider = { "n", 3924 },	-- Thistlefur Shaman
					}),
				},
			}),
			q(1054, {	-- Culling the Threat
				qg = 3691,	-- Raene Wolfrunner
				coord = { 36.6, 49.6, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Dal Bloodclaw's Skull
						provider = { "i", 5544 },	-- Dal Bloodclaw's Skull
						coord = { 37.6, 35.4, MAP.ASHENVALE },
						cr = 3987,	-- Dal Bloodclaw
					}),
					i(1970),	-- Restoring Balm
				},
			}),
			q(1016, {	-- Elemental Bracers [Vanilla] / Retaking Mystral Lake [CATA+]
				qg = 3885,	-- Sentinel Velene Starstrike
				coord = { 49.8, 67.2, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Divined Scroll
						provider = { "i", 5455 },	-- Divined Scroll
					}),
					i(5455, {	-- Divined Scroll (QI!)
						cost = {
							{ "i", 5456, 1 },	-- 1x Divining Scroll
							{ "i", 12220, 5 },	-- 5x Intact Elemental Bracer
						},
					}),
					i(5456),	-- Divining Scroll
					i(12220, {	-- Intact Elemental Bracer
						crs = {
							3917,	-- Befouled Water Elemental
							12759,	-- Tideress
						},
					}),
				},
			}),
			q(1033, {	-- Elune's Tear
				sourceQuest = 1020,	-- Orendil's Cure
				qg = 3894,	-- Pelturas Whitemoon
				coord = { 37.3, 51.8, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Elune's Tear
						providers = {
							{ "i", 5493 },	-- Elune's Tear
							{ "o", 19015 },	-- Elune's Tear
						},
						coord = { 46.0, 46.5, MAP.ASHENVALE },
					}),
				},
			}),
			q(1035, {	-- Fallen Sky Lake
				sourceQuest = 1034,	-- The Ruins of Stardust
				qg = 3894,	-- Pelturas Whitemoon
				coord = { 37.3, 51.8, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Fallen Moonstone
						provider = { "i", 5508 },	-- Fallen Moonstone
						coord = { 66.6, 82.0, MAP.ASHENVALE },
						cr = 3931,	-- Shadethicket Oracle
					}),
					i(5814),	-- Snapbrook Armor
					i(6722),	-- Beastial Manacles
					i(17047),	-- Luminescent Amice
				},
			}),
			q(1011, {	-- Forsaken Diseases
				sourceQuest = 4581,	-- Kayneth Stillwind
				qg = 3848,	-- Kayneth Stillwind
				coord = { 85.3, 44.7, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 24,
				groups = {
					objective(1, {	-- 0/1 Bottle of Disease
						providers = {
							{ "i", 5440 },	-- Bottle of Disease
							{ "i", 18036 },	-- Bottle of Disease
						},
						coord = { 75.3, 72.3, MAP.ASHENVALE },
					}),
				},
			}),
			q(6482, {	-- Freedom to Ruul
				qg = 12818,	-- Ruul Snowhoof
				coords = {
					{ 41.4, 34.4, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				lvl = 19,
				groups = {
					objective(1, {	-- Escort Ruul from the Thistlefurs
						provider = { "n", 12818 },	-- Ruul Snowhoof
					}),
				},
			}),
			q(98027, {	-- Gleaming Crescent Necklace
				provider = { "o", 669176 },	-- Gleaming Crescent Pendant
				qi = 279274,	-- Gleaming Crescent Necklace (PQI!)
				coord = { 63.0, 71.6, MAP.ASHENVALE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 22,
				groups = {
					i(281290),	-- Replica Crescent Necklace
				},
			}),
			q(1012, {	-- Insane Druids
				sourceQuest = 1011,	-- Forsaken Diseases
				qg = 3848,	-- Kayneth Stillwind
				coord = { 85.3, 44.7, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 24,
				groups = {
					objective(1, {	-- 0/1 Taneel Darkwood slain
						provider = { "n", 3940 },	-- Taneel Darkwood
						coord = { 77.0, 74.0, MAP.ASHENVALE },
					}),
					objective(2, {	-- 0/1 Uthil Mooncall slain
						provider = { "n", 3941 },	-- Uthil Mooncall
						coord = { 78.0, 72.8, MAP.ASHENVALE },
					}),
					objective(3, {	-- 0/1 Mavoris Cloudsbreak slain
						provider = { "n", 3942 },	-- Mavoris Cloudsbreak
						coord = { 74.8, 74.2, MAP.ASHENVALE },
					}),
					i(5813),	-- Emil's Brand
					i(270048, {	-- Uthil's Cudgel
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
					i(270049, {	-- Mavoris's Warstaff
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(824, {	-- Je'neu of the Earthen Ring
				sourceQuest = 1918,	-- The Befouled Element
				qg = 12737,	-- Mastok Wrilehiss
				qi = 16408,	-- Befouled Water Globe
				coords = {
					{ 73.6, 60.0, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				lvl = 23,
				groups = {
					i(16659),	-- Deftkin Belt
					i(16660),	-- Driftmire Shield
					i(16661),	-- Soft Willow Cape
				},
			}),
			q(1056, {	-- Journey to Stonetalon Peak
				qg = 3996,	-- Faldreas Goeth'Shael
				coord = { 35.6, 49.2, MAP.ASHENVALE },
				maps = { MAP.STONETALON_MOUNTAINS },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lvl = 18,
			}),
			q(4581, {	-- Kayneth Stillwind
				qg = 3845,	-- Shindrell Swiftfire
				qi = 12060,	-- Shindrell's Note
				coord = { 34.7, 48.9, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 24,
			}),
			q(6621, {	-- King of the Foulweald
				sourceQuests = {
					216,	-- Between a Rock and a Thistlefur
				},
				qgs = {
					12757,	-- Karang Amakkar
				},
				coords = {
					{ 11.8, 34.4, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				lvl = 21,
				groups = {
					objective(1, {	-- 0/1 Murgut's Totem
						providers = {
							{ "i",  16976 },	-- Murgut's Totem
							{ "o", 178227 },	-- Murgut's Totem Basket
							{ "i", 16972 },	-- Karang's Banner
						},
						coord = { 56.5, 63.5, MAP.ASHENVALE },
						cr = 12918,	-- Chief Murgut
					}),
					i(17005),	-- Boorguard Tunic
					i(17006),	-- Cobalt Legguards
				},
			}),
			q(1017, {	-- Mage Summoner
				sourceQuest = 1016,	-- Elemental Bracers
				qg = 3885,	-- Sentinel Velene Starstrike
				coord = { 49.8, 67.2, MAP.ASHENVALE },
				maps = { MAP.THE_BARRENS },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Sarilus Foulborne's Head
						provider = { "i", 5537 },	-- Sarilus Foulborne's Head
						coord = { 48.2, 19.0, MAP.THE_BARRENS },
						cr = 3986,	-- Sarilus Foulborne
					}),
					i(5816, {	-- Light of Elune
						description = [[~L.SINGLE_USE_SAVE_THIS_FOR_AQ40_OR_NAXX_DESCRIPTION]],
					}),
				},
			}),
			q(6442, {	-- Naga at the Zoram Strand
				qg = 12719,	-- Marukai
				coords = {
					{ 11.6, 34.8, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/20 Wrathtail Head
						provider = { "i", 5490 },	-- Wrathtail Head
						crs = {
							3711,	-- Wrathtail Myrmidon
							3944,	-- Wrathtail Priestess
							3712,	-- Wrathtail Razortail
							3715,	-- Wrathtail Sea Witch
							3717,	-- Wrathtail Sorceress
							3713,	-- Wrathtail Wave Rider
						},
					}),
				},
			}),
			q(98251, {	-- Never Coming Back
				qg = 267214,	-- Va'xug Firefure
				coord = { 40.4, 61.4, MAP.ASHENVALE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/6 Shadowhorn Stag slain
						provider = { "n", 3817 },	-- Shadowhorn Stag
						coord = { 36.2, 61.4, MAP.ASHENVALE },
					}),
					objective(2, {	-- 0/6 Ashenvale Bear slain
						provider = { "n", 3809 },	-- Ashenvale Bear
						coord = { 32.2, 39.4, MAP.ASHENVALE },
					}),
				},
			}),
			q(1020, {	-- Orendil's Cure
				sourceQuest = 1010,	-- Bathran's Hair
				qg = 3847,	-- Orendil Broadleaf
				qi = 5460,	-- Orendil's Cure
				coord = { 26.4, 38.6, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 20,
			}),
			q(1134, {	-- Pridewings of Stonetalon
				sourceQuest = 1008,	-- The Zoram Strand
				qg = 3845,	-- Shindrell Swiftfire
				coord = { 34.7, 48.9, MAP.ASHENVALE },
				maps = { MAP.STONETALON_MOUNTAINS },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/12 Pridewing Venom Sac
						provider = { "i", 5808 },	-- Pridewing Venom Sac
						crs = {
							4014,	-- Pridewing Consort
							4015,	-- Pridewing Patriarch
							4013,	-- Pridewing Skyhunter
							4012,	-- Pridewing Wyvern
							5928,	-- Sorrow Wing
							4011,	-- Young Pridewing
						},
					}),
				},
			}),
			q(991, {	-- Raene's Cleansing (1/11) [Vanilla] / Finding Teronis [CATA]
				qg = 3691,	-- Raene Wolfrunner
				coord = { 36.6, 49.6, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
			}),
			q(1023, {	-- Raene's Cleansing (2/11) [Vanilla] / The Lost Gem [CATA]
				sourceQuest = 991,	-- Raene's Cleansing (1/11)
				qg = 3891,	-- Teronis' Corpse
				qi = 5505,	-- Teronis' Journal
				coord = { 20.2, 42.2, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Glowing Gem
						provider = { "i", 5463 },	-- Glowing Gem
						crs = {
							3740,	-- Saltspittle Muckdweller
							3742,	-- Saltspittle Oracle
							3737,	-- Saltspittle Puddlejumper
							3739,	-- Saltspittle Warrior
						},
					}),
				},
			}),
			q(1024, {	-- Raene's Cleansing (3/11) [Vanilla] / Dryad Delivery [CATA]
				sourceQuest = 1023,	-- Raene's Cleansing (2/11)
				qg = 3691,	-- Raene Wolfrunner
				qi = 5463,	-- Glowing Gem
				coord = { 36.6, 49.6, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
			}),
			q(1026, {	-- Raene's Cleansing (4/11) [Vanilla] / Search the Bole [CATA]
				sourceQuest = 1024,	-- Raene's Cleansing (3/11)
				qg = 3916,	-- Shael'dryn
				coord = { 53.5, 46.3, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Iron Shaft
						providers = {
							{ "i", 5464 },	-- Iron Shaft
							{ "o", 19022 },	-- Worn Chest
							{ "i", 5475 },	-- Wooden Key
						},
						coord = { 54.4, 35.3, MAP.ASHENVALE },
						crs = {
							3834,	-- Crazed Ancient
							3919,	-- Withered Ancient
						},
					}),
				},
			}),
			q(1027, {	-- Raene's Cleansing (5/11) [Vanilla] / Playing Possum [CATA]
				sourceQuest = 1026,	-- Raene's Cleansing (4/11)
				qg = 3916,	-- Shael'dryn
				coord = { 53.5, 46.3, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Iron Pommel
						providers = {
							{ "i", 5519 },	-- Iron Pommel
							{ "o", 19021 },	-- Rusty Chest
						},
						description = [[~L.WHEN_YOU_KILL_A_SLIME_IT_CAN_DROP_DESCRIPTION]],
						cr = 3928,	-- Rotting Slime
					}),
				},
			}),
			q(1028, {	-- Raene's Cleansing (6/11)
				sourceQuest = 1027,	-- Raene's Cleansing (5/11)
				qg = 3916,	-- Shael'dryn
				qi = 5547,	-- Reconstructed Rod
				coord = { 53.5, 46.3, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					i(5462),	-- Dartol's Rod of Transformation
				},
			}),
			q(1055, {	-- Raene's Cleansing (7/11)
				sourceQuest = 1028,	-- Raene's Cleansing (6/11)
				provider = { "o", 19024 },	-- Hidden Shrine
				coord = { 56.38, 49.24, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
			}),
			q(1029, {	-- Raene's Cleansing (8/11) [Vanilla] / Return to Raene [CATA]
				sourceQuest = 1055,	-- Raene's Cleansing (7/11)
				qg = 3916,	-- Shael'dryn
				qi = 5462,	-- Dartol's Rod of Transformation
				coord = { 53.5, 46.3, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
			}),
			q(1030, {	-- Raene's Cleansing (9/11) [Vanilla] / Dartol's Rod [CATA]
				sourceQuest = 1029,	-- Raene's Cleansing (8/11)
				qg = 3691,	-- Raene Wolfrunner
				qi = 5462,	-- Dartol's Rod of Transformation
				coord = { 36.6, 49.6, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
			}),
			q(1045, {	-- Raene's Cleansing (10/11) [Vanilla] / A New Adornment [CATA]
				sourceQuest = 1030,	-- Raene's Cleansing (9/11)
				qg = 3897,	-- Krolg
				qi = 5462,	-- Dartol's Rod of Transformation
				coord = { 50.8, 75.0, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Ran Bloodtooth
						provider = { "i", 5388 },	-- Ran Bloodtooth's Skull
						coord = { 54.6, 79.4, MAP.ASHENVALE },
						cr = 3696,	-- Ran Bloodtooth
					}),
					objective(2, {	-- 0/4 Bloodtooth Guard
						provider = { "n", 3932 },	-- Bloodtooth Guard
					}),
				},
			}),
			q(1046, {	-- Raene's Cleansing (11/11) [Vanilla] / True Power of the Rod [CATA]
				sourceQuest = 1045,	-- Raene's Cleansing (10/11)
				qg = 3897,	-- Krolg
				coord = { 50.8, 75.0, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 18,
				groups = {
					objective(1, {	-- 0/1 Ran Bloodtooth's Skull
						provider = { "i", 5388 },	-- Ran Bloodtooth's Skull
					}),
					objective(2, {	-- 0/1 Dartol's Rod of Transformation
						provider = { "i", 5462 },	-- Dartol's Rod of Transformation
					}),
					i(5815),	-- Glacial Stone
					i(17046),	-- Gutterblade
					i(1116),	-- Ring of Pure Silver
					i(276242, {	-- Replica Dartol's Rod of Transformation
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			q(78093, {	-- Return to Delgren
				sourceQuest = 78092,	-- It Must Be Destroyed
				provider = { "o", 409315 },	-- Shattered Orb
				qi = 209800,	-- Orb Fragments (PQI!)
				coord = { 89.4, 77.0, MAP.ASHENVALE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_PALADINS,
				classes = { PALADIN },
				lvl = 22,
				groups = {
					i(277205),	-- Cloak of the Divine Storm
				},
			}),
			q(1009, {	-- Ruuzel
				sourceQuest = 1007,	-- The Ancient Statuette
				qg = 3846,	-- Talen
				coord = { 14.8, 31.3, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Ring of Zoram
						provider = { "i", 5445 },	-- Ring of Zoram
						coords = {
							{ 7.2, 13.0, MAP.ASHENVALE },
							{ 9.4, 15.2, MAP.ASHENVALE },
							{ 12.4, 19.6, MAP.ASHENVALE },
							{ 11.0, 29.6, MAP.ASHENVALE },
						},
						crs = {
							3943,	-- Ruuzel
							10559,	-- Lady Vespia
						},
					}),
					i(5812),	-- Robes of Antiquity
				},
			}),
			q(6441, {	-- Satyr Horns
				qg = 12724,	-- Pixel
				coords = {
					{ 73.0, 61.4, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				lvl = 21,
				groups = {
					objective(1, {	-- 0/16 Satyr Horns
						provider = { "i", 5481 },	-- Satyr Horns
						crs = {
							3898,	-- Aligar the Tormentor
							3899,	-- Balizar the Umbrage
							3771,	-- Bleakheart Hellcaller
							3765,	-- Bleakheart Satyr
							3770,	-- Bleakheart Shadowstalker
							3767,	-- Bleakheart Trickster
							3900,	-- Caedakar the Vicious
							3762,	-- Felmusk Felsworn
							3759,	-- Felmusk Rogue
							3758,	-- Felmusk Satyr
							3763,	-- Felmusk Shadowstalker
							4619,	-- Geltharis
							10647,	-- Prince Raze
							3754,	-- Xavian Betrayer
							3755,	-- Xavian Felsworn
							3757,	-- Xavian Hellcaller
							3752,	-- Xavian Rogue
						},
					}),
				},
			}),
			q(1032, {	-- Satyr Slaying!
				sourceQuest = 1031,	-- The Branch of Cenarius
				qg = 3901,	-- Illiyana
				coord = { 21.8, 53.2, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/16 Satyr Horns
						provider = { "i", 5481 },	-- Satyr Horns
						crs = {
							3898,	-- Aligar the Tormentor
							3899,	-- Balizar the Umbrage
							3771,	-- Bleakheart Hellcaller
							3765,	-- Bleakheart Satyr
							3770,	-- Bleakheart Shadowstalker
							3767,	-- Bleakheart Trickster
							3900,	-- Caedakar the Vicious
							3762,	-- Felmusk Felsworn
							3759,	-- Felmusk Rogue
							3758,	-- Felmusk Satyr
							3763,	-- Felmusk Shadowstalker
							4619,	-- Geltharis
							10647,	-- Prince Raze
							3754,	-- Xavian Betrayer
							3755,	-- Xavian Felsworn
							3757,	-- Xavian Hellcaller
							3752,	-- Xavian Rogue
						},
					}),
				},
			}),
			q(95737, {	-- Seeking Caitlin
				qg = 3970,	-- Llana <Reagent Supplies>
				coord = { 35.0, 48.4, MAP.ASHENVALE },
				maps = { MAP.WETLANDS },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				lockCriteria = { 1, "questID", 95647 },	-- Lost in the Thicket Things
				lvl = 24,
			}),
			q(24, {		-- Shadumbra's Head
				sourceQuest = 6383,	-- The Ashenvale Hunt (2/2)
				qs = 16304,	-- Shadumbra's Head (QS!)
				coords = {
					{ 59.8, 54.6, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				cr = 12677,	-- Shadumbra
				lvl = 20,
			}),
			q(98418, {	-- Shared Fury
				sourceQuest = 98417,	-- Vengeful Trail
				qg = 221269,	-- Maseara Autumnmoon
				coord = { 86.2, 45.8, MAP.ASHENVALE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 23,
				groups = {
					objective(1, {	-- 0/5 Xavian Betrayer slain
						provider = { "n", 3754 },	-- Xavian Betrayer
						coord = { 78.2, 45.4, MAP.ASHENVALE },
					}),
					objective(2, {	-- 0/5 Xavian Felsworn slain
						provider = { "n", 3755 },	-- Xavian Felsworn
						coord = { 77.4, 44.8, MAP.ASHENVALE },
					}),
					objective(3, {	-- 0/5 Xavian Hellcaller slain
						provider = { "n", 3757 },	-- Xavian Hellcaller
						coord = { 77.4, 44.8, MAP.ASHENVALE },
					}),
					objective(4, {	-- 0/5 Xavian Rogue slain
						provider = { "n", 3752 },	-- Xavian Rogue
						coord = { 77.2, 46.6, MAP.ASHENVALE },
					}),
				},
			}),
			q(2, {		-- Sharptalon's Claw
				sourceQuest = 6383,	-- The Ashenvale Hunt (2/2)
				qs = 16305,	-- Sharptalon's Claw (QS!)
				coords = {
					{ 75.8, 69.6, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				cr = 12676,	-- Sharptalon
				lvl = 20,
			}),
			q(86757, {	-- Slowing the Orc Advance
				qg = 3955,	-- Shandrina <Trade Goods>
				coord = { 49.4, 67.0, MAP.ASHENVALE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 27,
				groups = {
					objective(1, {	-- 0/6 Jagged Orcish Sword
						provider = { "i", 279505 },	-- Jagged Orcish Sword
						cr = 11682,	-- Horde Grunt
						coord = { 71.4, 81.2, MAP.ASHENVALE },
					}),
					objective(2, {	-- 0/4 Curved Orcish Dagger
						provider = { "i", 279507 },	-- Curved Orcish Dagger
						cr = 11680,	-- Horde Scout
						coord = { 69.4, 82.4, MAP.ASHENVALE },
					}),
				},
			}),
			q(25, {		-- Stonetalon Standstill / Simmer Down Now [CATA+]
				qg = 12737,	-- Mastok Wrilehiss
				coord = { 73.66, 60.01, MAP.ASHENVALE },
				races = HORDE_ONLY,
				lvl = 23,
				groups = {
					objective(1, {	-- 0/12 Befouled Water Elemental slain
						provider = { "n", 3917 },	-- Befouled Water Elemental
					}),
				},
			}),
			q(976, {	-- Supplies to Auberdine
				sourceQuest = 973,	-- The Tower of Althalaxx (5/9)
				qg = 4484,	-- Feero Ironhand
				coord = { 26.2, 38.9, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 19,
				groups = {
					objective(1, {	-- Protect Feero Ironhand
						provider = { "n", 4484 },	-- Feero Ironhand
					}),
					i(5323),	-- Everglow Lantern
					i(6721),	-- Chestplate of Kor
				},
			}),
			q(1007, {	-- The Ancient Statuette
				qg = 3846,	-- Talen
				coord = { 14.8, 31.3, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 19,
				groups = {
					objective(1, {	-- 0/1 Ancient Statuette
						providers = {
							{ "i", 5424 },	-- Ancient Statuette
							{ "o", 17783 },	-- Ancient Statuette
						},
						coord = { 14.2, 20.6, MAP.ASHENVALE },
					}),
				},
			}),
			q(235, {	-- The Ashenvale Hunt (1/2) [Orgrimmar]
				qg = 10880,	-- Warcaller Gorlach
				coord = { 46.6, 64.6, MAP.ORGRIMMAR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(6382, {	-- The Ashenvale Hunt (1/2) [The Barrens]
				qg = 3387,	-- Jorn Skyseer
				coord = { 44.86, 59.13, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(742, {	-- The Ashenvale Hunt (1/2) [Thunder Bluff]
				qg = 10881,	-- Bluff Runner Windstrider
				coord = { 41.4, 54.2, MAP.THUNDER_BLUFF },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
			}),
			q(6383, {	-- The Ashenvale Hunt (2/2)
				sourceQuests = {
					235,	-- The Ashenvale Hunt (1/2) [Orgrimmar]
					742,	-- The Ashenvale Hunt (1/2) [Thunder Bluff]
					6382,	-- The Ashenvale Hunt (1/2) [The Barrens]
				},
				qg = 12696,	-- Senani Thunderheart
				coord = { 73.6, 61.4, MAP.ASHENVALE },
				races = HORDE_ONLY,
				lvl = 20,
			}),
			q(1918, {	-- The Befouled Element
				sourceQuest = 25,	-- Stonetalon Standstill / Simmer Down Now [CATA]
				qs = 16408,	-- Befouled Water Globe (QS!)
				coord = { 50.8, 71.6, MAP.ASHENVALE },
				races = HORDE_ONLY,
				cr = 12759,	-- Tideress
				lvl = 23,
			}),
			q(1031, {	-- The Branch of Cenarius
				sourceQuest = 1021,	-- Vile Satyr! Dryads in Danger!
				qg = 3920,	-- Anilia
				coord = { 78.3, 44.8, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/1 Branch of Cenarius
						provider = { "i", 5461 },	-- Branch of Cenarius
						coord = { 78.6, 42.8, MAP.ASHENVALE },
						cr = 4619,	-- Geltharis
					}),
					i(5820),	-- Faerie Mantle
					i(11229),	-- Brightscale Girdle
				},
			}),
			q(1022, {	-- The Howling Vale
				qg = 3880,	-- Sentinel Melyria Frostshadow
				coord = { 22.2, 53.0, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 25,
				groups = {
					objective(1, {	-- View the Tome of Mel'Thandris
						provider = { "o", 19027 },	-- Tome of Mel'Thandris
						coord = { 50.5, 39.1, MAP.ASHENVALE },
					}),
				},
			}),
			q(247, {	-- The Hunt Completed
				sourceQuests = {
					24,	-- Shadumbra's Head
					2,	-- Sharptalon's Claw
					23,	-- Ursangous's Paw
				},
				qg = 12696,	-- Senani Thunderheart
				coord = { 73.6, 61.4, MAP.ASHENVALE },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					i(16658),	-- Wildhunter Cloak
				},
			}),
			q(6504, {	-- The Lost Pages
				qg = 12718,	-- Gurda Ragescar
				coord = { 70.0, 71.0, MAP.ASHENVALE },
				races = HORDE_ONLY,
				lvl = 23,
				groups = {
					objective(1, {	-- Shredder Operating Manual - Chapter 1
						provider = { "i", 16642 },	-- Shredder Operating Manual - Chapter 1
					}),
					objective(2, {	-- Shredder Operating Manual - Chapter 2
						provider = { "i", 16643 },	-- Shredder Operating Manual - Chapter 2
					}),
					objective(3, {	-- Shredder Operating Manual - Chapter 3
						provider = { "i", 16644 },	-- Shredder Operating Manual - Chapter 3
					}),
					i(16642, {	-- Shredder Operating Manual - Chapter 1 (QI!)
						cost = {
							{ "i", 16645, 1 },	-- 1x Shredder Operating Manual - Page 1
							{ "i", 16646, 1 },	-- 1x Shredder Operating Manual - Page 2
							{ "i", 16647, 1 },	-- 1x Shredder Operating Manual - Page 3
							{ "i", 16648, 1 },	-- 1x Shredder Operating Manual - Page 4
						},
					}),
					i(16643, {	-- Shredder Operating Manual - Chapter 2 (QI!)
						cost = {
							{ "i", 16649, 1 },	-- 1x Shredder Operating Manual - Page 5
							{ "i", 16650, 1 },	-- 1x Shredder Operating Manual - Page 6
							{ "i", 16651, 1 },	-- 1x Shredder Operating Manual - Page 7
							{ "i", 16652, 1 },	-- 1x Shredder Operating Manual - Page 8
						},
					}),
					i(16644, {	-- Shredder Operating Manual - Chapter 3 (QI!)
						cost = {
							{ "i", 16653, 1 },	-- 1x Shredder Operating Manual - Page 9
							{ "i", 16654, 1 },	-- 1x Shredder Operating Manual - Page 10
							{ "i", 16655, 1 },	-- 1x Shredder Operating Manual - Page 11
							{ "i", 16656, 1 },	-- 1x Shredder Operating Manual - Page 12
						},
					}),
					i(16740),	-- Shredder Operating Gloves
					i(16741),	-- Oilrag Handwraps
				},
			}),
			q(1034, {	-- The Ruins of Stardust
				sourceQuest = 1033,	-- Elune's Tear
				qg = 3894,	-- Pelturas Whitemoon
				coord = { 37.3, 51.8, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/5 Handful of Stardust
						providers = {
							{ "i", 5494 },	-- Handful of Stardust
							{ "o", 19016 },	-- Stardust Covered Bush
						},
						coord = { 33.9, 68.2, MAP.ASHENVALE },
					}),
				},
			}),
			q(970, {	-- The Tower of Althalaxx (4/9)
				sourceQuest = 967,	-- The Tower of Althalaxx (3/9) (Darkshore)
				qg = 3663,	-- Delgren the Purifier
				coord = { 26.2, 38.7, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 13,
				groups = {
					objective(1, {	-- Glowing Soul Gem
						provider = { "i", 5366 },	-- Glowing Soul Gem
						crs = {
							3728,	-- Dark Strand Adept
							3879,	-- Dark Strand Assassin
							3725,	-- Dark Strand Cultist
							3727,	-- Dark Strand Enforcer
							3730,	-- Dark Strand Excavator
						},
					}),
				},
			}),
			q(973, {	-- The Tower of Althalaxx (5/9)
				sourceQuest = 970,	-- The Tower of Althalaxx (4/9)
				qg = 3663,	-- Delgren the Purifier
				coord = { 26.2, 38.6, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 13,
				groups = {
					objective(1, {	-- 0/1 Ilkrud Magthrull's Tome
						provider = { "i", 5533 },	-- Ilkrud Magthrull's Tome
						coord = { 25.2, 60.6, MAP.ASHENVALE },
						cr = 3664,	-- Ilkrud Magthrull
					}),
					i(5622),	-- Clergy Ring
					i(5613),	-- Staff of the Purifier
				},
			}),
			q(1140, {	-- The Tower of Althalaxx (6/9)
				sourceQuest = 973,	-- The Tower of Althalaxx (5/9)
				qg = 3663,	-- Delgren the Purifier
				coord = { 26.2, 38.6, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 13,
				groups = {
					objective(1, {	-- Free the Highborne soul in Night Run
						provider = { "o", 19901 },	-- Circle of Imprisonment
						coord = { 66.7, 57.0, MAP.ASHENVALE },
					}),
					objective(2, {	-- Free the Highborne soul in Satyrnaar
						provider = { "o", 20352 },	-- Circle of Imprisonment
						coord = { 81.6, 48.5, MAP.ASHENVALE },
					}),
				},
			}),
			q(1167, {	-- The Tower of Althalaxx (7/9)
				sourceQuest = 1140,	-- The Tower of Althalaxx (6/9)
				qg = 3663,	-- Delgren the Purifier
				coord = { 26.2, 38.6, MAP.ASHENVALE },
				maps = { MAP.DARKSHORE },
				races = ALLIANCE_ONLY,
				lvl = 13,
			}),
			q(6543, {	-- The Warsong Reports
				sourceQuests = {
					6541,	-- Report to Kadrak (Barrens)
					6542,	-- Report to Kadrak (Stonetalon)
				},
				qg = 8582,	-- Kadrak
				qi = 16783,	-- Bundle of Reports
				coord = { 48.12, 5.42, MAP.THE_BARRENS },
				races = HORDE_ONLY,
				lvl = 17,
				groups = {
					q(6546, {	-- Warsong Outrider Update
						qg = 12864,	-- Warsong Outrider
						qi = 16746,	-- Warsong Report
						coord = { 83.6, 51.4, MAP.ASHENVALE },
						repeatable = true,
						groups = {
							objective(3, {	-- 0/1 Warsong Outrider Update
								questID = 6543,	-- The Warsong Reports
								provider = { "i", 16765 },	-- Warsong Outrider Update
							}),
						},
					}),
					q(6545, {	-- Warsong Runner Update
						qg = 12863,	-- Warsong Runner
						qi = 16746,	-- Warsong Report
						coord = { 12.2, 34.2, MAP.ASHENVALE },
						repeatable = true,
						groups = {
							objective(2, {	-- 0/1 Warsong Runner Update
								questID = 6543,	-- The Warsong Reports
								provider = { "i", 16763 },	-- Warsong Runner Update
							}),
						},
					}),
					q(6547, {	-- Warsong Scout Update
						qg = 12862,	-- Warsong Scout
						qi = 16746,	-- Warsong Report
						coord = { 71.04, 68.22, MAP.ASHENVALE },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Warsong Scout Update
								questID = 6543,	-- The Warsong Reports
								provider = { "i", 16764 },	-- Warsong Scout Update
							}),
						},
					}),
				},
			}),
			q(1008, {	-- The Zoram Strand
				qg = 3845,	-- Shindrell Swiftfire
				coord = { 34.7, 48.9, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 14,
				groups = {
					objective(1, {	-- 0/20 Wrathtail Head
						provider = { "i", 5490 },	-- Wrathtail Head
						crs = {
							3711,	-- Wrathtail Myrmidon
							3944,	-- Wrathtail Priestess
							3712,	-- Wrathtail Razortail
							3715,	-- Wrathtail Sea Witch
							3717,	-- Wrathtail Sorceress
							3713,	-- Wrathtail Wave Rider
						},
					}),
				},
			}),
			q(6544, {	-- Torek's Assault
				qg = 12858,	-- Torek
				coords = {
					{ 68.2, 75.2, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- Take Silverwing Outpost
						provider = { "n", 12858 },	-- Torek
					}),
					i(16889),	-- Polished Walking Staff
					i(16890),	-- Slatemetal Cutlass
				},
			}),
			q(6462, {	-- Troll Charm
				qg = 12721,	-- Mitsuwa
				coords = {
					{ 11.6, 34.8, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				lvl = 19,
				groups = {
					objective(1, {	-- 0/8 Troll Charm
						providers = {
							{ "i",  16602 },	-- Troll Charm
							{ "o", 178144 },	-- Troll Chest
						},
						coord = { 40.8, 32.9, MAP.ASHENVALE },
					}),
				},
			}),
			q(23, {		-- Ursangous's Paw
				sourceQuest = 6383,	-- The Ashenvale Hunt (2/2)
				qs = 16303,	-- Ursangous's Paw (QS!)
				coords = {
					{ 41.6, 66.6, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				cr = 12678,	-- Ursangous
				lvl = 20,
			}),
			q(1037, {	-- Velinde Starsong
				sourceQuest = 1022,	-- The Howling Vale
				qg = 3880,	-- Sentinel Melyria Frostshadow
				coord = { 22.2, 53.0, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 25,
			}),
			q(98417, {	-- Vengeful Trail
				qg = 221269,	-- Maseara Autumnmoon
				coord = { 86.2, 45.8, MAP.ASHENVALE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 23,
				groups = {
					objective(1, {	-- 0/1 Vine-Wrapped Scroll
						providers = {
							{ "i", 281014 },	-- Vine-Wrapped Scroll
							{ "o", 673431 },	-- Vine-Wrapped Scroll
						},
						coord = { 81.1, 50.3, MAP.ASHENVALE },
					}),
				},
			}),
			q(1021, {	-- Vile Satyr! Dryads in Danger!
				qg = 3901,	-- Illiyana
				coord = { 21.7, 53.4, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				lvl = 26,
			}),
			q(6641, {	-- Vorsha the Lasher
				qg = 12717,	-- Muglash
				coord = { 12.0, 34.6, MAP.ASHENVALE },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Vorsha the Lasher slain
						providers = {
							{ "n",  12940 },	-- Vorsha the Lasher
							{ "o", 178247 },	-- Naga Brazier
						},
						coord = { 9.6, 27.6, MAP.ASHENVALE },
					}),
					i(17692),	-- Horn Ring
				},
			}),
			q(6571, {	-- Warsong Supplies
				qg = 11820,	-- Locke Okarr
				coord = { 71.40, 67.64, MAP.ASHENVALE },
				maps = { MAP.STRANGLETHORN_VALE },
				races = HORDE_ONLY,
				lvl = 22,
				groups = {
					q(6581, {	-- Warsong Saw Blades
						qg = 12724,	-- Pixel
						coord = { 73.0, 61.4, MAP.ASHENVALE },
						races = HORDE_ONLY,
						repeatable = true,
						lvl = 22,
						groups = {
							objective(1, {	-- 0/1 Deadly Blunderbuss
								cost = {{ "i", 4369, 1 }},	-- Deadly Blunderbuss
							}),
							objective(1, {	-- 0/1 Warsong Saw Blades
								questID = 6571,	-- Warsong Supplies
								provider = { "i", 16742 },	-- Warsong Saw Blades
							}),
						},
					}),
					objective(2, {	-- 0/1 Warsong Axe Shipment
						providers = {
							{ "i",  16745 },	-- Warsong Axe Shipment
							{ "o", 178204 },	-- Warsong Axe Shipment
						},
						coord = { 25.6, 73.4, MAP.STRANGLETHORN_VALE },
					}),
					objective(3, {	-- 0/1 Warsong Oil
						providers = {
							{ "i",  16744 },	-- Warsong Oil
							{ "o", 178195 },	-- Warsong Oil
						},
						coords = {
							{ 66.5, 56.9, MAP.ASHENVALE },
							{ 79.1, 45.5, MAP.ASHENVALE },
							{ 80.7, 49.7, MAP.ASHENVALE },
						},
					}),
					objective(4, {	-- 0/1 Logging Rope
						provider = { "i", 16743 },	-- Logging Rope
						crs = {
							3746,	-- Foulweald Den Watcher
							3745,	-- Foulweald Pathfinder
							3748,	-- Foulweald Shaman
							3750,	-- Foulweald Totemic
							3749,	-- Foulweald Ursa
							3743,	-- Foulweald Warrior
							3925,	-- Thistlefur Avenger
							3923,	-- Thistlefur Den Watcher
							3926,	-- Thistlefur Pathfinder
							3924,	-- Thistlefur Shaman
							3922,	-- Thistlefur Totemic
							3921,	-- Thistlefur Ursa
						},
					}),
					i(16975),	-- Warsong Sash
					i(16977),	-- Warsong Boots
					i(16978),	-- Warsong Gauntlets
				},
			}),
		}),
		n(RARES, {
			n(3773, {	-- Akkrilus
				isBounty = true,
				coords = {
					{ 25.4, 60.8, MAP.ASHENVALE },
					{ 28.6, 61.4, MAP.ASHENVALE },
					{ 27.6, 64.0, MAP.ASHENVALE },
				},
			}),
			n(3735, {	-- Apothecary Falthis
				coords = {
					{ 33.2, 21.0, MAP.ASHENVALE },
					{ 33.2, 21.8, MAP.ASHENVALE },
				},
				races = ALLIANCE_ONLY,
				groups = {
					i(284668, {	-- Apothecary's Concoction
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10641, {	-- Branch Snapper
				coords = {
					{ 47.6, 46.6, MAP.ASHENVALE },
				},
				groups = {
					i(284574, {	-- Snapped Branch Wand
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(3736, {	-- Darkslayer Mordenthal
				isBounty = true,
				coords = {
					{ 75.0, 69.8, MAP.ASHENVALE },
					{ 74.4, 73.4, MAP.ASHENVALE },
					{ 78.0, 73.8, MAP.ASHENVALE },
				},
				races = ALLIANCE_ONLY,
			}),
			n(10642, {	-- Eck'alom
				isBounty = true,
				coords = {
					{ 45.6, 71.2, MAP.ASHENVALE },
					{ 48.6, 69.8, MAP.ASHENVALE },
					{ 54.2, 69.4, MAP.ASHENVALE },
				},
			}),
			n(10559, {	-- Lady Vespia
				coords = {
					{ 9.6, 15.6, MAP.ASHENVALE },
					{ 13.6, 19.6, MAP.ASHENVALE },
					{ 11.2, 29.4, MAP.ASHENVALE },
				},
				groups = {
					i(284704, {	-- Frostbitten Staff
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10644, {	-- Mist Howler
				coords = {
					{ 18.2, 30.2, MAP.ASHENVALE },
					{ 22.6, 29.6, MAP.ASHENVALE },
					{ 23.0, 35.6, MAP.ASHENVALE },
					{ 26.6, 18.6, MAP.ASHENVALE },
					{ 29.2, 16.8, MAP.ASHENVALE },
					{ 26.6, 15.0, MAP.ASHENVALE },
				},
				groups = {
					i(284666, {	-- Wolf Whistle
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10643, {	-- Mugglefin
				coords = {
					{ 21.6, 41.8, MAP.ASHENVALE },
					{ 20.6, 45.0, MAP.ASHENVALE },
					{ 19.2, 44.2, MAP.ASHENVALE },
				},
				groups = {
					i(284702, {	-- Slimy Sword
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10640, {	-- Oakpaw
				coords = {
					{ 50.0, 60.2, MAP.ASHENVALE },
					{ 54.2, 62.4, MAP.ASHENVALE },
					{ 56.6, 62.8, MAP.ASHENVALE },
				},
				groups = {
					i(284696, {	-- Carved Furbolg Tooth
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10647, {	-- Prince Raze
				coords = {
					{ 78.4, 42.6, MAP.ASHENVALE },
					{ 79.0, 45.6, MAP.ASHENVALE },
					{ 77.2, 46.2, MAP.ASHENVALE },
				},
				groups = {
					i(284697, {	-- Arcane Charged Robes
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(10639, {	-- Rorgish Jowl
				coords = {
					{ 36.6, 35.4, MAP.ASHENVALE },
				},
				groups = {
					i(284700, {	-- Den Guardian's Crusher
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
			n(3792, {	-- Terrowulf Packlord
				coords = {
					{ 50.6, 39.0, MAP.ASHENVALE },
				},
				groups = {
					i(5753),	-- Ruffled Chaplet
					i(5754),	-- Wolfpack Medallion
				},
			}),
			n(12037, {	-- Ursol'lok
				coords = {
					{ 83.0, 49.0, MAP.ASHENVALE },
					{ 83.4, 60.4, MAP.ASHENVALE },
					{ 88.6, 68.4, MAP.ASHENVALE },
				},
				groups = {
					i(284573, {	-- Ursol'lok's Paws
						timeline = { TIMELINE.ADDED_1_60_1 },
					}),
				},
			}),
		}),
		n(VENDORS, {
			n(3952, {	-- Aeolynn <Clothier>
				coords = {
					{ 34.4, 49.4, MAP.ASHENVALE },
					{ 34.4, 49.6, MAP.ASHENVALE },
					{ 34.6, 49.6, MAP.ASHENVALE },
				},
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_HEAVY_WEAVE,	-- Heavy Weave
						SymSelector.VENDOR_KNITTED,	-- Knitted
						SymSelector.VENDOR_PADDED,	-- Padded
						SymSelector.VENDOR_THICK_CLOTH,	-- Thick Cloth
					},
					{ "pop" },
				},
			}),
			n(3951, {	-- Bhaldaran Ravenshade <Bowyer>
				coords = {
					{ 50.3, 67.2, MAP.ASHENVALE },
				},
				races = ALLIANCE_ONLY,
				sym = {{"select","itemID",
					2507,	-- Laminated Recurve Bow
					3026,	-- Reinforced Bow
				}},
				groups = {
					i(11305, {	-- Dense Shortbow
						isLimited = true,
					}),
				},
			}),
			n(6028, {	-- Burkrum <Heavy Armor Merchant>
				coords = {
					{ 73.4, 60.4, MAP.ASHENVALE },
					{ 73.6, 60.4, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_AUGMENTED_CHAIN,	-- Augmented Chain
						SymSelector.VENDOR_POLISHED_SCALE,	-- Polished Scale
					},
					{ "pop" },
					{ "select", "itemID",
						2448,	-- Heavy Pavise
						2446,	-- Kite Shield
						17189,	-- Metal Buckler
						17192,	-- Reinforced Targe
					},
				},
			}),
			n(3954, {	-- Dalria <Trade Goods>
				coord = { 35.1, 52.1, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				groups = {
					i(11101, {	-- Formula: Enchant Bracer - Lesser Strength (RECIPE!)
						isLimited = true,
					}),
					i(11039, {	-- Formula: Enchant Cloak - Minor Agility (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3962, {	-- Haljan Oakheart <General Goods>
				coord = { 34.8, 50.8, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					3137,	-- Deadly Throwing Axe
					3108,	-- Heavy Throwing Dagger
					3107,	-- Keen Throwing Knife
					3135,	-- Sharp Throwing Axe
				}},
			}),
			n(3956, {	-- Harklan Moongrove <Alchemy Supplies>
				coords = {
					{ 50.8, 67.0, MAP.ASHENVALE },
				},
				races = ALLIANCE_ONLY,
				groups = {
					i(6054, {	-- Recipe: Shadow Protection Potion (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3958, {	-- Lardan <Leatherworking Supplies>
				coord = { 34.8, 49.8, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				groups = {
					i(5973, {	-- Pattern: Barbaric Leggings (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3955, {	-- Shandrina <Trade Goods>
				coords = {
					{ 49.5, 67.1, MAP.ASHENVALE },
				},
				races = ALLIANCE_ONLY,
				groups = {
					i(16072, {	-- Expert Cookbook
						rank = 3,
					}),
				},
			}),
			n(3953, {	-- Tandaan Lightmane <Leather Armor Merchant>
				coords = {
					{ 34.4, 49.8, MAP.ASHENVALE },
					{ 34.6, 49.8, MAP.ASHENVALE },
				},
				races = ALLIANCE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CUIRBOULLI,	-- Cuirboulli
						SymSelector.VENDOR_CURED_LEATHER,	-- Cured Leather
						SymSelector.VENDOR_ROUGH_LEATHER,	-- Rough Leather
						SymSelector.VENDOR_TANNED_LEATHER,	-- Tanned Leather
					},
					{ "pop" },
				},
			}),
			n(3960, {	-- Ulthaan <Butcher>
				coords = {
					{ 50.0, 66.6, MAP.ASHENVALE },
				},
				races = ALLIANCE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_MEAT"),	-- Meat
					{ "pop" },
				},
				groups = {
					i(3734),	-- Recipe: Big Bear Steak (RECIPE!)
					i(5489),	-- Recipe: Lean Venison (RECIPE!)
				},
			}),
			n(12962, {	-- Wik'Tar <Fish Merchant & Supplies>
				coords = {
					{ 11.8, 34.0, MAP.ASHENVALE },
				},
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("VENDOR_FOOD_FISH"),	-- Fish
					{ "pop" },
					{ "select", "itemID",
						6533,	-- Aquadynamic Fish Attractor
						6532,	-- Bright Baubles
						273636,	-- Chef's Knife
						6256,	-- Fishing Pole
						6530,	-- Nightcrawlers
						6529,	-- Shiny Bauble
						6365,	-- Strong Fishing Pole
					},
				},
				groups = {
					i(17062),	-- Recipe: Mithril Head Trout (RECIPE!)
					i(6369),	-- Recipe: Rockscale Cod (RECIPE!)
				},
			}),
			n(11137, {	-- Xai'ander <Weaponsmith>
				coord = { 35.8, 52.0, MAP.ASHENVALE },
				races = ALLIANCE_ONLY,
				sym = {{ "select", "itemID",
					926,	-- Battle Axe
					2527,	-- Battle Staff
					2520,	-- Broadsword
					2523,	-- Bullova
					2522,	-- Crescent Axe
					922,	-- Dacian Falx
					927,	-- Double Axe
					925,	-- Flail
					2521,	-- Flamberge
					2209,	-- Kris
					928,	-- Long Staff
					923,	-- Longsword
					2526,	-- Main Gauche
					924,	-- Maul
					2524,	-- Truncheon
					2525,	-- War Hammer
				}},
			}),
		}),
		n(ZONE_DROPS, {
			i(1351, {	-- Fingerbone Bracers
				description = THIS_ITEM_IS_ONLY_NATURALLY_ACCESSIBLE_TO_ALLIANCE_DESCRIPTION,
				coords = {
					{ 75.8, 73.6, MAP.ASHENVALE },
					{ 77.4, 75.4, MAP.ASHENVALE },
				},
				crs = {
					3808,	-- Forsaken Dark Stalker
				},
			}),
			i(249475, {	-- Formula: Enchant Bracer - Minor Healing Power (RECIPE!)
				cr = 3725,	-- Dark Strand Cultist
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(6346, {	-- Formula: Enchant Chest - Lesser Intellect (RECIPE!)
				timeline = { TIMELINE.ADDED_1_60_1 },
				cr = 3715,	-- Wrathtail Sea Witch
			}),
			i(11151, {	-- Formula: Enchant Gloves - Herbalism (RECIPE!)
				crs = {
					3834,	-- Crazed Ancient
					3919,	-- Withered Ancient
				},
			}),
			i(7361, {	-- Pattern: Herbalist's Gloves (RECIPE!)
				cr = 3783,	-- Shadethicket Raincaller
			}),
			i(251455, {	-- Plans: Bronze Dory (RECIPE!)
				cr = 3727,	-- Dark Strand Enforcer
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(251456, {	-- Plans: Iron Fists (RECIPE!)
				cr = 3771,	-- Bleakheart Hellcaller
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(250182, {	-- Recipe: Bear Brisket (RECIPE!)
				timeline = { TIMELINE.ADDED_1_60_1 },
				cr = 3809,	-- Ashenvale Bear
			}),
			i(250368, {	-- Recipe: Cleric's Elixir (RECIPE!)
				cr = 3757,	-- Xavian Hellcaller
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(250385, {	-- Recipe: Elixir of Strength (RECIPE!)
				cr = 3931,	-- Shadethicket Oracle
				timeline = { TIMELINE.ADDED_1_60_1 },
			}),
			i(16645),	-- Shredder Operating Manual - Page 1
			i(16646),	-- Shredder Operating Manual - Page 2
			i(16647),	-- Shredder Operating Manual - Page 3
			i(16648),	-- Shredder Operating Manual - Page 4
			i(16649),	-- Shredder Operating Manual - Page 5
			i(16650),	-- Shredder Operating Manual - Page 6
			i(16651),	-- Shredder Operating Manual - Page 7
			i(16652),	-- Shredder Operating Manual - Page 8
			i(16653),	-- Shredder Operating Manual - Page 9
			i(16654),	-- Shredder Operating Manual - Page 10
			i(16655),	-- Shredder Operating Manual - Page 11
			i(16656),	-- Shredder Operating Manual - Page 12
		}),
	},
});
