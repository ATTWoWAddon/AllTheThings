-----------------------------------------------------
--  D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------
instanceroot(3001, {	-- The Shaper's Terrace
	gameMapID = 3001,	-- The Shaper's Terrace
	-- Blizzard lists it for levels 58-60.
	--lore = "",
	icon = 409547,
	mapID = MAP.THE_SHAPERS_TERRACE,
	zoneTextAreaID = 16667,	-- The Shaper's Terrace
	coord = { 48.2, 6.0, MAP.UNGORO_CRATER },
	timeline = { TIMELINE.ADDED_1_60_1 },
	lvl = 58,
	groups = {
		n(QUESTS, {

			q(95928, {	-- Crystalline Elements
				qg = 263445,	-- Mayena Earthseeker
				coord = { 34.8, 22.0, MAP.MULGORE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/1 Fiery Crystal
						provider = { "i", 271894 },	-- Fiery Crystal
					}),
					objective(2, {	-- 0/1 Charged Crystal
						provider = { "i", 271898 },	-- Charged Crystal
					}),
					objective(3, {	-- 0/1 Noxious Crystal
						provider = { "i", 271902 },	-- Noxious Crystal
					}),
					objective(4, {	-- 0/1 Moist Crystal
						provider = { "i", 271912 },	-- Moist Crystal
					}),
					i(279904),	-- Crystalline Pauldrons
					i(279906),	-- Potent Treads
				},
			}),
			q(95790, {	-- Digestible Research
				-- TODO: Wowhead doesn't list the quest giver yet.
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/15 Partially Digested Journal Page
						provider = { "i", 271972 },	-- Partially Digested Journal Page
					}),
					i(279931),	-- Lost Researcher's Hood
					i(279901),	-- Expeditionary Legplates
				},
			}),
			q(97049, {	-- Essence of Seeping Slimes
				qg = 10136,	-- Chemist Fuely
				coord = { 47.6, 73.0, MAP.UNDERCITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/8 Seeping Slime Essence
						provider = { "i", 276235 },	-- Seeping Slime Essence
					}),
					i(279932),	-- Slime-Resistant Shroud
					i(279902),	-- Reinforced Muck Protectors
				},
			}),
			q(95925, {	-- Mapping the Way Forward
				qg = 8256,	-- Curator Thorius
				coord = { 71.4, 16.2, MAP.IRONFORGE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/1 Pillar of Assimilation
						provider = { "i", 271770 },	-- Explorers' League Cartographer's Kit
					}),
					objective(2, {	-- 0/1 The Achromatic Crystal
						provider = { "i", 271770 },	-- Explorers' League Cartographer's Kit
					}),
					objective(3, {	-- 0/1 The Western Gates
						provider = { "i", 271770 },	-- Explorers' League Cartographer's Kit
					}),
					objective(4, {	-- 0/1 The Regrowth Vestibule
						provider = { "i", 271770 },	-- Explorers' League Cartographer's Kit
					}),
					objective(5, {	-- 0/1 The Unearthed Stone Watcher
						provider = { "i", 271770 },	-- Explorers' League Cartographer's Kit
					}),
					i(279908),	-- Crystal-Infused Cleaver
					i(279910),	-- Beastslayer's Trident
					i(279912),	-- Faintly Glowing Orb
				},
			}),
			q(95924, {	-- Panic at the Digsite
				qg = 8256,	-- Curator Thorius
				coord = { 71.4, 16.2, MAP.IRONFORGE },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = ALLIANCE_ONLY,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/1 Venomridge slain
						provider = { "n", 261813 },	-- Venomridge
					}),
					objective(2, {	-- 0/6 Ravasaur Matriarch slain
						provider = { "n", 253215 },	-- Ravasaur Matriarch
					}),
					objective(3, {	-- 0/8 Ironhide Ravasaur slain
						provider = { "n", 261786 },	-- Ironhide Ravasaur
					}),
					i(279903),	-- Diemetradon Scale Spaulders
					i(279905),	-- Ravasaur Hide Footpads
				},
			}),
			q(95926, {	-- The Dark Crystal
				qg = 2055,	-- Master Apothecary Faranell
				coord = { 48.4, 69.4, MAP.UNDERCITY },
				timeline = { TIMELINE.ADDED_1_60_1 },
				races = HORDE_ONLY,
				lvl = 55,
				groups = {
					objective(1, {	-- 0/1 Drained Crystal Fragment
						provider = { "i", 271771 },	-- Drained Crystal Fragment
					}),
					i(279908),	-- Crystal-Infused Cleaver
					i(279910),	-- Beastslayer's Trident
					i(279912),	-- Faintly Glowing Orb
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(252938, {	-- Pattern: Blue Dragonscale Helm (RECIPE!)
				crs = {
					261770,	-- Azurepetal Trapper
					261774,	-- Azurepetal Flayer
					261780,	-- Quickpetal Lasher
					262164,	-- Emerald Flayer
					262166,	-- Emerald Overgrowth
					262167,	-- Emerald Seedling
					262168,	-- Emerald Harvester
					262188,	-- Emberleaf Flayer
					262190,	-- Emberleaf Germinator
					262191,	-- Emberleaf Scorcher
					262197,	-- Quickpetal Flayer
				},
			}),
			i(252882, {	-- Pattern: Tooled Leather Crown (RECIPE!)
				cr = 272319,	-- Scorching Elemental
			}),
			i(287042, {	-- Pauldrons of the Stone Guardian
				crs = {
					253214,	-- Ravasaur Hunter
					253215,	-- Ravasaur Matriarch
					261786,	-- Ironhide Ravasaur
					261898,	-- Ravasaur Juvenile
					261934,	-- Ravasaur Stalker
					262684,	-- Seeping Slime
					262689,	-- Ravasaur Juvenile
					262696,	-- Ravasaur Juvenile
				},
			}),
			i(287044, {	-- Predator's Shroud
				crs = {
					253214,	-- Ravasaur Hunter
					253215,	-- Ravasaur Matriarch
					261749,	-- Devilsaur
					261786,	-- Ironhide Ravasaur
					262117,	-- Stegodon Young
					262682,	-- Creeping Sludge
					262685,	-- Ravasaur Trapper
					262689,	-- Ravasaur Juvenile
					262696,	-- Ravasaur Juvenile
				},
			}),
			i(287046, {	-- Pylon Poker
				crs = {
					261785,	-- Plated Stegodon
					261786,	-- Ironhide Ravasaur
					261934,	-- Ravasaur Stalker
					262689,	-- Ravasaur Juvenile
					262696,	-- Ravasaur Juvenile
				},
			}),
			i(250183, {	-- Recipe: Prehistoric Pulled Raptor
				crs = {
					253214,	-- Ravasaur Hunter
					253215,	-- Ravasaur Matriarch
					261898,	-- Ravasaur Juvenile
					261934,	-- Ravasaur Stalker
					262689,	-- Ravasaur Juvenile
					262696,	-- Ravasaur Juvenile
				},
			}),
			i(287037, {	-- Shaper's Robe
				crs = {
					253214,	-- Ravasaur Hunter
					253215,	-- Ravasaur Matriarch
					261779,	-- Tar Walker
					261783,	-- Thunderstomp Stegodon
					261898,	-- Ravasaur Juvenile
					261934,	-- Ravasaur Stalker
					262117,	-- Stegodon Young
					262685,	-- Ravasaur Trapper
					262696,	-- Ravasaur Juvenile
				},
			}),
			i(287038, {	-- Naturopathy Footpads
				crs = {
					253214,	-- Ravasaur Hunter
					261786,	-- Ironhide Ravasaur
					261898,	-- Ravasaur Juvenile
				},
			}),
			i(287039, {	-- Tattered Explorer's Cuffs
				crs = {
					253215,	-- Ravasaur Matriarch
					261771,	-- Diemetradon
					261898,	-- Ravasaur Juvenile
					261934,	-- Ravasaur Stalker
					262684,	-- Seeping Slime
					262685,	-- Ravasaur Trapper
					262689,	-- Ravasaur Juvenile
				},
			}),
			i(287041, {	-- Time-Forgotten Bindings
				crs = {
					253214,	-- Ravasaur Hunter
					261786,	-- Ironhide Ravasaur
					262684,	-- Seeping Slime
					262685,	-- Ravasaur Trapper
				},
			}),
			i(287043, {	-- Predaceous Band
				crs = {
					253214,	-- Ravasaur Hunter
					262689,	-- Ravasaur Juvenile
				},
			}),
			i(287045, {	-- Ancient Mattock
				crs = {
					253214,	-- Ravasaur Hunter
					261786,	-- Ironhide Ravasaur
					261934,	-- Ravasaur Stalker
					262300,	-- Eastgrotto Dweller
					262689,	-- Ravasaur Juvenile
				},
			}),
		}),
		e(3498, {	-- Titanosaur
			dungeonEncounterID = 3498,	-- Titanosaur
			creatureID = 253201,	-- Titanosaur
			groups = {
				i(280009),	-- Titanosaur Scale Pendant
				i(280010),	-- Gargantuan Wristguards
				i(280011),	-- Deeproar Cord
			},
		}),
		e(3499, {	-- Ravasaur Hunters
			dungeonEncounterID = 3499,	-- Ravasaur Hunters
			crs = {
				253214,	-- Ravasaur Hunter
				262688,	-- Ravasaur Hunter
				261811,	-- Tor'Rel
			},
			groups = {
				i(280012),	-- Talon of Tor'Rel
				i(280013),	-- Frostfang Mail Vest
				i(280014),	-- Raptorscale Bulwark
			},
		}),
		e(3500, {	-- Thunderhoof
			dungeonEncounterID = 3500,	-- Thunderhoof
			creatureID = 261812,	-- Thunderhoof
			groups = {
				i(280018),	-- Hammer of Thundering Hooves
				i(280019),	-- Dinofrill Casque
				i(280020),	-- Deep Jungle Rifle
			},
		}),
		e(3501, {	-- Venomridge
			dungeonEncounterID = 3501,	-- Venomridge
			creatureID = 261813,	-- Venomridge
			groups = {
				i(280015),	-- Venomvessel Ring
				i(280016),	-- Spiderchitin Wrap
				i(280017),	-- Octoclaw Chain Boots
			},
		}),
		e(3507, {	-- Direhorn Matriarch
			dungeonEncounterID = 3507,	-- Direhorn Matriarch
			creatureID = 262127,	-- Direhorn Matriarch
			groups = {
				i(280045),	-- Regal Direhorn Drape
				i(280022),	-- Scaleguard Scimitar
				i(280021),	-- Tooth of the Matriarch
				i(285951),	-- Direhorn Matriarch's Heart
			},
		}),
		e(3503, {	-- Cinder
			dungeonEncounterID = 3503,	-- Cinder
			creatureID = 261974,	-- Cinder
			groups = {
				i(280028),	-- Heartflame Gauntlets
				i(280029),	-- Cinderedge Crescent
			},
		}),
		e(3504, {	-- King Op
			dungeonEncounterID = 3504,	-- King Op
			creatureID = 261993,	-- King Op
			groups = {
				i(280026),	-- Albinofur Grips
				i(280027),	-- Crownroar Chestplate
			},
		}),
		e(3597, {	-- Snowtalon
			dungeonEncounterID = 3597,	-- Snowtalon
			creatureID = 262297,	-- Snowtalon
			groups = {
				i(280026),	-- Albinofur Grips
				i(280027),	-- Crownroar Chestplate
			},
		}),
		e(3505, {	-- Bolt
			dungeonEncounterID = 3505,	-- Bolt
			creatureID = 262081,	-- Bolt
			groups = {
				i(280031),	-- Sparklance Wand
				i(280032),	-- Bolt's Charged Eyeball
			},
		}),
		e(3600, {	-- Vitrix
			dungeonEncounterID = 3600,	-- Vitrix
			creatureID = 272561,	-- Vitrix
			groups = {
				i(280026),	-- Albinofur Grips
				i(280027),	-- Crownroar Chestplate
				i(280028),	-- Heartflame Gauntlets
				i(280029),	-- Cinderedge Crescent
				i(280031),	-- Sparklance Wand
				i(280032),	-- Bolt's Charged Eyeball
			},
		}),
		e(3502, {	-- Nanaya
			dungeonEncounterID = 3502,	-- Nanaya
			creatureID = 261809,	-- Nanaya
			groups = {
				i(273116),	-- Blueprint: Arcane Forge (RECIPE!)
				i(280025),	-- Leggings of Curation
				i(280024),	-- Legplates of Reinforced Crystal
				i(280023),	-- Nanaya's Control Spire
				i(273128),	-- Maker's Spark
				i(285952),	-- Stone Heart of the Watcher
			},
		}),
	},
});
root(ROOTS.HiddenQuestTriggers, {
	q(100486, {	-- completed after killing the summoned bosses in The Shaper's Terrace (Contributor Report)
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
	q(100487, {	-- completed after killing the summoned bosses in The Shaper's Terrace (Contributor Report)
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
	q(100488, {	-- completed after killing the summoned bosses in The Shaper's Terrace (Contributor Report)
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
	q(100489, {	-- completed after killing the summoned bosses in The Shaper's Terrace (Contributor Report)
		timeline = { TIMELINE.ADDED_1_60_1 },
	}),
});
