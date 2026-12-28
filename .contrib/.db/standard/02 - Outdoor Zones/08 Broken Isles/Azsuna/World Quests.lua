---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, AZSUNA, {
	n(WORLD_QUESTS, sharedData({
		isWorldQuest = true,
	}, {
		q(42119, {	-- A Cleansing Cocktail
			objective(1, {	-- 0/7 Cliffwing Hippogryph Egg
				providers = {
					{ "i", 136860 },	-- Cliffwing Hippogryph Egg
					{ "o", 249704 },	-- Cliffwing Hippogryph Egg
				},
				coords = {
					{ 40.4, 32.9, AZSUNA },
					{ 41.0, 34.6, AZSUNA },
					{ 41.8, 31.4, AZSUNA },
					{ 41.9, 37.7, AZSUNA },
					{ 43.1, 30.0, AZSUNA },
					{ 43.2, 38.1, AZSUNA },
					{ 43.3, 31.8, AZSUNA },
					{ 44.1, 38.0, AZSUNA },
					{ 44.2, 34.4, AZSUNA },
					{ 44.4, 35.7, AZSUNA },
				},
			}),
			objective(2, {	-- 0/5 Fat Bear Liver
				provider = { "i", 136859 },	-- Fat Bear Liver
				coord = { 43.8, 31.4, AZSUNA },
				cr = 90134,	-- Llothien Grizzly
			}),
		}),
		q(42024),	-- A Friend of My Enemy
		q(43803),	-- A Giant Murloc Problem
		q(42014),	-- A Tainted Vintage
		q(44784),	-- Advanced Wanding
		q(41545, {	-- Aethril Cluster
			requireSkill = HERBALISM,
		}),
		q(41286, {	-- Aethril Cluster
			requireSkill = HERBALISM,
		}),
		q(42652),	-- Ancient Exemplars
		q(41290, {	-- Aqueous Aethril
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/12 Aqueous Aethril
					provider = { "i", 135480 },	-- Aqueous Aethril
				}),
			},
		}),
		petbattle(q(42165)),	-- Azsuna Specimens
		q(45069),	-- Barrels o' Fun
		q(45203),	-- Battle for the Ruins (Invasion WQ)
		q(44894),	-- Bloodgazer Swarm!
		q(41495, {	-- Brilliant Leystone Seams
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/6 Brilliant Leystone Ore
					provider = { "i", 141228 },	-- Brilliant Leystone Ore
				}),
			},
		}),
		q(41481, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41482, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41483, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41529, {	-- Bushy Aethril
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Bushy Aethril
					provider = { "i", 140951 },	-- Bushy Aethril
				}),
			},
		}),
		q(41438, {	-- Charged Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Charged Leystone Ore
					provider = { "i", 141238 },	-- Charged Leystone Ore
				}),
			},
		}),
		q(46168),	-- Commander Vorlax (Invasion WQ)
		q(43091),	-- DANGER: Arcanor Prime
		q(44189),	-- DANGER: Bestrix
		q(43121),	-- DANGER: Chief Treasurer Jabrill
		q(44187),	-- DANGER: Cinderwing
		q(43175),	-- DANGER: Deepclaw
		q(43059),	-- DANGER: Fjordun
		q(43079),	-- DANGER: Immolian
		q(44190),	-- DANGER: Jade Darkhaven
		q(44191),	-- DANGER: Karthax
		q(44192),	-- DANGER: Lysanis Shadesoul
		q(43098),	-- DANGER: Marblub the Massive
		q(43027),	-- DANGER: Mortiferous
		q(44193),	-- DANGER: Sea King Tidross
		q(43063),	-- DANGER: Stormfeather
		q(43072),	-- DANGER: The Whisperer
		q(44194),	-- DANGER: Torrentius
		q(43040),	-- DANGER: Valakar the Thirsty
		petbattle(q(42146)),	-- Dazed and Confused and Adorable
		q(44054),	-- Demonicide
		q(42276, {	-- Disgusting, but Useful
			objective(1, {	-- 0/50 Manastalker Tendril
				providers = {
					{ "i", 137330 },	-- Manastalker Tendril
					{ "o", 250429 },	-- Hunk of Foul Smelling Meat
				},
				coord = { 31.2, 47.7, AZSUNA },
			}),
			objective(2, {	-- 0/10 Felsurge Spider Egg
				providers = {
					{ "i", 137335 },	-- Felsurge Spider Egg
					{ "o", 250267 },	-- Felsurge Egg
				},
				coords = {
					{ 31.8, 44.4, AZSUNA },
					{ 32.1, 41.9, AZSUNA },
					{ 32.4, 42.9, AZSUNA },
					{ 33.0, 44.8, AZSUNA },
					{ 33.2, 43.8, AZSUNA },
					{ 33.3, 41.6, AZSUNA },
					{ 33.9, 42.7, AZSUNA },
					{ 34.0, 45.9, AZSUNA },
					{ 34.0, 46.7, AZSUNA },
					{ 34.4, 42.0, AZSUNA },
					{ 36.1, 42.9, AZSUNA },
				},
			}),
		}),
		q(46169),	-- Dro'zek (Invasion WQ)
		q(43328),	-- Enigmatic
		q(44049),	-- Evil Has Many Legs
		q(42027),	-- Faronaar in Chaos
		q(42026),	-- Faronaar in Ruin
		q(41323, {	-- Fatty Lion Seal Skin
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Fatty Lion Seal Skin
					provider = { "i", 134807 },	-- Fatty Lion Seal Skin
					crs = {
						89013,	-- Azsuna Lion Seal
						89016,	-- Ravyn-Drath
						103784,	-- Well-Fed Lion Seal
						108423,	-- Salthide Seal
						109653,	-- Marblub the Massive
						111409,	-- Isle Lion Seal
						112878,	-- Water Wolf
						120323,	-- Weary Lion Seal
					},
				}),
			},
		}),
		q(46161),	-- Felcaller Thalezra (Invasion WQ)
		q(44044),	-- Felled Experiment
		q(41562, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41563, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41564, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41513, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(41514, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(41515, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(41437, {	-- Fine Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Fine Leystone Ore
					provider = { "i", 141225 },	-- Fine Leystone Ore
				}),
			},
		}),
		q(41289, {	-- Flourishing Aethril
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Flourishing Aethril
					provider = { "i", 140947 },	-- Flourishing Aethril
				}),
			},
		}),
		q(46166),	-- Garthulak the Crusher (Invasion wq)
		q(41455, {	-- Gleaming Leystone Outcropping
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/1 Gleaming Leystone Ore
					provider = { "i", 141229 },	-- Gleaming Leystone Ore
				}),
			},
		}),
		q(41434, {	-- Glowing Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Glowing Leystone Ore
					provider = { "i", 141223 },	-- Glowing Leystone Ore
				}),
			},
		}),
		q(43804),	-- Hate the Hatecoil
		q(42624),	-- Heads of the Fleet
		q(44737),	-- Helarjar Landing: Grey Shoals
		petbattle(q(42154)),	-- Help a Whelp
		q(41611, {	-- Huge Cursed Queenfish
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Cursed Queenfish
					provider = { "i", 134565 },	-- Huge Cursed Queenfish
				}),
			},
		}),
		q(41265, {	-- Huge Cursed Queenfish
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Cursed Queenfish
					provider = { "i", 134565 },	-- Huge Cursed Queenfish
				}),
			},
		}),
		q(41610, {	-- Huge Cursed Queenfish
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Cursed Queenfish
					provider = { "i", 134565 },	-- Huge Cursed Queenfish
				}),
			},
		}),
		q(45495),	-- Immolian
		q(42277),	-- Interlopers!
		q(42021),	-- Investigation at Mak'rana
		q(41528, {	-- Iridescent Aethril
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Iridescent Aethril
					provider = { "i", 140950 },	-- Iridescent Aethril
				}),
			},
		}),
		q(46165),	-- Kazruul (Invasion WQ)
		q(46167),	-- Kozrum (Invasion WQ)
		q(42101, {	-- Language of the Lost
			objective(1, {	-- 0/10 Illegible Writings
				providers = {
					{ "i", 136832 },	-- Illegible Writings
					{ "o", 249513 },	-- Illegible Writings
				},
				coords = {
					{ 58.3, 53.4, AZSUNA },
					{ 58.8, 54.5, AZSUNA },
					{ 59.0, 54.0, AZSUNA },
					{ 59.4, 52.3, AZSUNA },
					{ 59.9, 54.7, AZSUNA },
					{ 60.2, 53.7, AZSUNA },
					{ 60.5, 54.9, AZSUNA },
				},
			}),
			objective(2, {	-- 0/1 Oracle's Scrying Orb
				provider = { "i", 136833 },	-- Oracle's Scrying Orb
				coord = { 59.6, 55.2, AZSUNA },
				cr = 89850,	-- The Oracle
			}),
		}),
		q(42211),	-- Leodrath's Kin
		q(43325),	-- Ley Race
		q(42172),	-- Leyhollow Infestation
		q(41498, {	-- Leystone Basilisks
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/60 Leystone-Encrusted Spike
					provider = { "i", 134104 },	-- Leystone-Encrusted Spike
				}),
			},
		}),
		q(41501, {	-- Leystone Basilisks
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/60 Leystone-Encrusted Spike
					provider = { "i", 134104 },	-- Leystone-Encrusted Spike
				}),
			},
		}),
		q(41500, {	-- Leyworms
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/15 Leystone-Encrusted Spike
					provider = { "i", 134104 },	-- Leystone-Encrusted Spike
				}),
			},
		}),
		q(45046),	-- Like the Wind
		q(41527, {	-- Lively Aethril
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Lively Aethril
					provider = { "i", 140948 },	-- Lively Aethril
				}),
			},
		}),
		q(41598, {	-- Lively Cursed Queenfish
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Cursed Queenfish
					provider = { "i", 134564 },	-- Lively Cursed Queenfish
				}),
			},
		}),
		q(41599, {	-- Lively Cursed Queenfish
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Cursed Queenfish
					provider = { "i", 134564 },	-- Lively Cursed Queenfish
				}),
			},
		}),
		q(41264, {	-- Lively Cursed Queenfish
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Cursed Queenfish
					provider = { "i", 134564 },	-- Lively Cursed Queenfish
				}),
			},
		}),
		q(41454, {	-- Luminous Leystone Outcropping
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/1 Luminous Leystone Ore
					provider = { "i", 141226 },	-- Luminous Leystone Ore
				}),
			},
		}),
		q(46164),	-- Mal'serus (Invasion WQ)
		q(44786),	-- Midterm: Rune Aptitude
		q(42105, {	-- Mixology Mix-up
			objective(1, {	-- 0/20 Intact Murloc Eye
				provider = { "i", 136838 },	-- Intact Murloc Eye
				crs = {
					88099,	-- Salteye Hookblade
					88101,	-- Salteye Tide-Shaman
					89865,	-- Mrrgrl the Tide Reaver
					107439,	-- Salteye Beastfeeder
					109174,	-- Salteye Spearguard
					113866,	-- Salteye Clam Vanquisher
				},
			}),
			objective(2, {	-- 0/1 Egg of Gangamesh
				providers = {
					{ "i", 136839 },	-- Egg of Gangamesh
					{ "o", 249524 },	-- Egg of Gangamesh
				},
				coord = { 51.6, 32.5, AZSUNA },
			}),
		}),
		q(44048),	-- Nagana Happen
		q(42275),	-- Not On My Watch
		q(46116),	-- On Unhallowed Grounds (Invasion WQ)
		q(41896, {	-- Operation Murloc Freedom
			objective(1, {	-- 0/100% Clear Timeworn Strand of the naga invaders and slay Players
				providers = {
					{ "n", 110347 },	-- Timeworn Taskmaster
					{ "n", 110436 },	-- Timeworn Warrior
					{ "n", 105780 },	-- Lightning Witch
					{ "n", 110435 },	-- Shoalfin Slave
					{ "n", 110448 },	-- Shoalfin Slave
					{ "n", 105360 },	-- Timeworn Raider
					{ "n", 105361 },	-- Timeworn Riptail
					{ "n", 105362 },	-- Timeworn Stormcaller
					{ "n", 105363 },	-- Frost Behemoth
					{ "n", 106178 },	-- Solar Myrmidon
					{ "n", 110468 },	-- Kroniss
					{ "n", 110073 },	-- Ursaaj
				},
			}),
			ach(11475),	-- Mission Accomplished
		}),
		q(42623),	-- Piracy Doesn't Pay
		q(41268, {	-- Queen Queenfish
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/1 Queen Queenfish slain
					provider = { "n", 104258 },	-- Queen Queenfish
					coord = { 52.8, 31.2, AZSUNA },
				}),
			},
		}),
		q(41266, {	-- Raft Fishing
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Blue Barracuda
					provider = { "i", 134566 },	-- Blue Barracuda
				}),
			},
		}),
		q(42108),	-- Rally the Nightwatchers
		q(42123),	-- Reclaiming Llothien
		q(45058),	-- Release the Wardens (Invasion WQ)
		q(43776),	-- Scouting
		q(43765),	-- Scouting
		q(43801),	-- Shell Out Some Pain
		q(41324, {	-- Silky Prowler Fur
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Silky Prowler Fur
					provider = { "i", 134808 },	-- Silky Prowler Fur
				}),
			},
		}),
		petbattle(q(42063)),	-- Size Doesn't Matter
		q(41551, {	-- Slab of Bacon
			requireSkill = COOKING,
			groups = {
				objective(1, {	-- 0/1 Thick Slab of Bacon
					provider = { "i", 135511 },	-- Thick Slab of Bacon
					crs = {
						103681,	-- Well-Fed Ironhorn Bull
						103784,	-- Well-Fed Lion Seal
						103785,	-- Well-Fed Bear
						103786,	-- Well-Fed Musken
						103787,	-- Baconlisk
					},
				}),
			},
		}),
		q(41259, {	-- Slab of Bacon
			requireSkill = COOKING,
			groups = {
				objective(1, {	-- 0/1 Thick Slab of Bacon
					provider = { "i", 135511 },	-- Thick Slab of Bacon
					crs = {
						103681,	-- Well-Fed Ironhorn Bull
						103784,	-- Well-Fed Lion Seal
						103785,	-- Well-Fed Bear
						103786,	-- Well-Fed Musken
						103787,	-- Baconlisk
					},
				}),
			},
		}),
		q(41552, {	-- Slab of Bacon
			requireSkill = COOKING,
			groups = {
				objective(1, {	-- 0/1 Thick Slab of Bacon
					provider = { "i", 135511 },	-- Thick Slab of Bacon
					crs = {
						103681,	-- Well-Fed Ironhorn Bull
						103784,	-- Well-Fed Lion Seal
						103785,	-- Well-Fed Bear
						103786,	-- Well-Fed Musken
						103787,	-- Baconlisk
					},
				}),
			},
		}),
		q(41435, {	-- Smooth Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Smooth Leystone Ore
					provider = { "i", 141224 },	-- Smooth Leystone Ore
				}),
			},
		}),
		q(41582, {	-- Smooth Sunrunner Hide
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Smooth Sunrunner Hide
					provider = { "i", 137628 },	-- Smooth Sunrunner Hide
				}),
			},
		}),
		q(44847),	-- Straight From the Source
		q(46162),	-- Subjugator Val'rek (Invasion WQ)
		q(41288),	-- Supplies Needed: Aethril
		q(41315),	-- Supplies Needed: Leystone
		q(41327),	-- Supplies Needed: Stormscales
		q(46170),	-- Thar'gokk (Invasion WQ)
		q(46163),	-- Thaz'gul (Invasion WQ)
		q(42022),	-- The Broken Academy
		q(46146),	-- The Burning Shores (Invasion WQ)
		q(42711),	-- The Eternal Mages
		q(44050),	-- The Felsworn Must Fall
		q(43327),	-- The Magic of Flight
		q(45134),	-- The Soul Harvesters (Invasion WQ)
		petbattle(q(42148)),	-- The Wine's Gone Bad
		q(42112, {	-- The Withered Return
			objective(2, {	-- 0/10 Withered slain
				providers = {
					{ "n", 90379 },	-- Withered Exile
					{ "n", 90380 },	-- Withered Mana-Rager
				},
				coords = {
					{ 48.4, 14.8, AZSUNA },
					{ 46.6, 14.4, AZSUNA },
				},
			}),
			o(249702, {	-- Stolen Ley Crystals
				coords = {
					{ 43.3, 17.8, AZSUNA },
					{ 43.8, 18.1, AZSUNA },
					{ 45.9, 16.5, AZSUNA },
					{ 46.6, 14.4, AZSUNA },
					{ 46.7, 15.8, AZSUNA },
					{ 47.2, 14.6, AZSUNA },
					{ 47.5, 16.5, AZSUNA },
					{ 47.7, 15.0, AZSUNA },
					{ 49.1, 15.4, AZSUNA },
				},
				groups = { i(136850) },	-- Stolen Ley Crystal (QI!)
			}),
		}),
		q(42018),	-- Those Beyond Redemption
		q(42019, {	-- Tip the Scales
			objective(1, {	-- 0/100% Disrupt the Hatecoil Warcamp
				providers = {
					{ "n", 89025 },	-- Hatecoil Spitespeaker
					{ "n", 89803 },	-- Tide Breaker
					{ "n", 89891 },	-- Dragon Turtle
					{ "n", 93714 },	-- Blog the Pale
					{ "n", 104878 },	-- Narashi Spitescale
					{ "n", 89802 },	-- Hatecoil Skrog
					{ "n", 89816 },	-- Golza the Iron Fin
					{ "o", 239774 },	-- Coral Trident
					{ "n", 89808 },	-- Murloc Hatchery
				},
			}),
			o_repeated({	-- Stolen Nar'thalas Relic
				o(249464),	-- Stolen Nar'thalas Relic
				o(249466),	-- Stolen Nar'thalas Relic
				o(249467),	-- Stolen Nar'thalas Relic
				i(136822),	-- Stolen Nar'thalas Relic
			}),
		}),
		q(42506),	-- Tomes of Yore
		petbattle(q(42159)),	-- Training with the Nightwatchers
		q(42511),	-- Twisted Souls
		q(41322, {	-- Unscratched Hippogryph Scale
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Unscratched Hippogryph Scale
					provider = { "i", 134806 },	-- Unscratched Hippogryph Scale
				}),
			},
		}),
		q(42160),	-- Unwelcome Visitors
		q(41663, {	-- Vantus Rune Work Order: Elerethe Renferal
			requireSkill = INSCRIPTION,
			groups = {
				objective(1, {	-- 0/1 Vantus Rune: Elerethe Renferal
					provider = { "i", 128992 },	-- Vantus Rune: Elerethe Renferal
				}),
				i(137772),	-- Vantus Rune Technique: Elerethe Renferal [Rank 3] (RECIPE!)
			},
		}),
		q(42636),	-- WANTED: Arcanist Shal'iman
		q(43605),	-- WANTED: Arcanist Shal'iman (rare wq)
		q(42620),	-- WANTED: Arcavellus
		q(43606),	-- WANTED: Arcavellus (rare wq)
		q(43426),	-- WANTED: Brogozog
		q(43607),	-- WANTED: Brogozog (rare wq)
		q(43430),	-- WANTED: Captain Volo'ren
		q(43608),	-- WANTED: Captain Volo'ren (rare wq)
		q(43428),	-- WANTED: Doomlord Kazrok
		q(43609),	-- WANTED: Doomlord Kazrok (rare wq)
		q(43427),	-- WANTED: Infernal Lord
		q(43610),	-- WANTED: Infernal Lord (rare wq)
		q(42631),	-- WANTED: Inquisitor Tivos
		q(43611),	-- WANTED: Inquisitor Tivos (rare wq)
		q(43432),	-- WANTED: Normantis the Deposed
		q(43612),	-- WANTED: Normantis the Deposed (rare wq)
		q(43429),	-- WANTED: Syphonus
		q(43613),	-- WANTED: Syphonus (rare wq)
		q(42633),	-- WANTED: Vorthax
		q(43614),	-- WANTED: Vorthax (rare wq)
		q(43431),	-- WANTED: Warbringer Mox'na
		q(43615),	-- WANTED: Warbringer Mox'na (rare wq)
		q(43802),	-- Watery Graves
		q(46263),	-- Weaving Fel Webs (Invasion WQ)
		q(42274),	-- Won't Anyone Think of the Whelps?
		q(41287, {	-- Work Order: Aethril
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/40 Aethril
					provider = { "i", 124101 },	-- Aethril
					crs = {
						98232,	-- Withered Hungerer
						118716,	-- Bilespray Lasher
					},
				}),
			},
		}),
		q(41651, {	-- Work Order: Azsunite Pendant
			requireSkill = JEWELCRAFTING,
			groups = {
				objective(1, {	-- 0/1 Azsunite Pendant
					provider = { "i", 130228 },	-- Azsunite Pendant
				}),
				i(137843),	-- Design: Azsunite Pendant [Rank 3] (RECIPE!)
			},
		}),
		q(41639, {	-- Work Order: Battlebound Spaulders
			requireSkill = LEATHERWORKING,
			groups = {
				objective(1, {	-- 0/1 Battlebound Spaulders
					provider = { "i", 128897 },	-- Battlebound Spaulders
				}),
				i(137914),	-- Pattern: Battlebound Spaulders [Rank 3] (RECIPE!)
			},
		}),
		q(41675, {	-- Work Order: Blink-Trigger Headgun
			requireSkill = ENGINEERING,
			groups = {
				objective(1, {	-- 0/1 Blink-Trigger Headgun
					provider = { "i", 132500 },	-- Blink-Trigger Headgun
				}),
				i(137711),	-- Schematic: Blink-Trigger Headgun [Rank 3] (RECIPE!)
			},
		}),
		q(41267, {	-- Work Order: Cursed Queenfish
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/40 Cursed Queenfish
					provider = { "i", 124107 },	-- Cursed Queenfish
				}),
			},
		}),
		q(41657, {	-- Work Order: Draughts of Raw Magic
			requireSkill = ALCHEMY,
			groups = {
				objective(1, {	-- 0/2 Draught of Raw Magic
					provider = { "i", 127837 },	-- Draught of Raw Magic
				}),
				i(127920),	-- Recipe: Draught of Raw Magic [Rank 2] (RECIPE!)
			},
		}),
		q(41311, {	-- Work Order: Leystone
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/40 Leystone Ore
					provider = { "i", 123918 },	-- Leystone Ore
					crs = {
						89053,	-- Mak'rana Warrior
						103514,	-- Leystone Basilisk
						104877,	-- Leystone Basilisk
						106630,	-- Burrowing Leyworm
						106665,	-- Ualair <Menace of the Deep>
					},
				}),
			},
		}),
		q(41633, {	-- Work Order: Leystone Greaves (WQ)
			requireSkill = BLACKSMITHING,
			groups = {
				objective(1, {	-- 0/1 Leystone Greaves
					provider = { "i", 123895 },	-- Leystone Greaves
				}),
				i(123931),	-- Plans: Leystone Greaves [Rank 3] (RECIPE!)
			},
		}),
		q(41645, {	-- Work Order: Silkweave Epaulets
			requireSkill = TAILORING,
			groups = {
				objective(1, {	-- 0/1 Silkweave Epaulets
					provider = { "i", 126992 },	-- Silkweave Epaulets
				}),
				i(137963),	-- Pattern: Silkweave Epaulets [Rank 3] (RECIPE!)
			},
		}),
		q(41326, {	-- Work Order: Stormscales
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/40 Stormscale
					provider = { "i", 124115 },	-- Stormscale
					crs = {
						89386,	-- Cliffwing Hippogryph
						109803,	-- Leyscar Scuttler
						111383,	-- Lytheron Gloomscale
					},
				}),
			},
		}),
		q(41669, {	-- Work Order: Word of Critical Strike
			requireSkill = ENCHANTING,
			groups = {
				objective(1, {	-- 0/1 Enchant Ring - Word of Critical Strike
					provider = { "i", 128537 },	-- Enchant Ring - Word of Critical Strike
				}),
				i(128596),	-- Formula: Enchant Ring - Word of Critical Strike [Rank 3] (RECIPE!)
			},
		}),
		q(44788),	-- Work Study: Bestiaries of Azsuna
	})),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(AZSUNA, {
			n(WORLD_QUESTS, {
				q(43961),	-- Azsuna - WQ rare: Bestrix
				q(44882),	-- Azsuna - WQ rare: Bloodgazer Matriarch
				q(43960),	-- Azsuna - WQ rare: Cinderwing
				q(42699),	-- Azsuna - WQ rare: Coura, Mistress of Arcana
				q(45489),	-- Azsuna - WQ rare: Deepclaw
				q(45499),	-- Azsuna - WQ rare: Fjordun
				q(45516),	-- Azsuna - WQ rare: Mortiferous
				q(45497),	-- Azsuna - WQ rare: Stormfeather
				q(44035),	-- Azsuna - WQ rare: Torrentius
				q(45492),	-- Marlblub the Massive - triggered during WQ (questID 43098)
			}),
		}),
	}),
}));
