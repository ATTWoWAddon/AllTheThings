---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, HIGHMOUNTAIN, {
	n(WORLD_QUESTS, sharedData({
		isWorldQuest = true,
	},{
		q(41705),	-- Assault on Thunder Totem
		q(41026),	-- Back to the Shadows
		q(46191),	-- Balinar (Invasion wq)
		q(45071),	-- Barrels o' Fun
		q(40978),	-- Bears Behaving Badly
		q(40951, {	-- Bitestone Bazaar
			groups = {
				objective(1, {	-- 0/100% Havoc wrought
					providers = {
						{ "n", 98653 },	-- Manaspine Basilisk
						{ "o", 246865 },	-- Basilisk Meat
						{ "o", 246874 },	-- Holding Pen
						{ "n", 102827 },	-- Bitestone Chompkeeper
					},
					coords = {
						{ 44.0, 73.6, HIGHMOUNTAIN },
						{ 45.9, 75.3, HIGHMOUNTAIN },
						{ 43.8, 73.4, HIGHMOUNTAIN },
					},
				}),
				objective(2, {	-- 0/1 Basilisk Meat
					provider = { "i", 133972 },	-- Basilisk Meat
				}),
			},
		}),
		q(40925),	-- Bitestone Burglary
		q(40980),	-- Boilback Plague
		q(41308),	-- Border Reinforcements
		q(41310),	-- Border Reinforcements
		q(46193),	-- Borne of Fel (Invasion WQ)
		q(41203, {	-- Bright Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Bright Leystone Ore
					provider = { "i", 141231 },	-- Bright Leystone Ore
				}),
			},
		}),
		q(41208, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41209, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41210, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41706),	-- Briny Waters
		q(41233, {	-- Bristled Bear Skin
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Bristled Bear Skin
					provider = { "i", 134131 },	-- Bristled Bear Skin
				}),
			},
		}),
		q(41526, {	-- Bushy Foxflower
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Bushy Foxflower
					provider = { "i", 140988 },	-- Bushy Foxflower
				}),
			},
		}),
		q(41238, {	-- Calcified Wormscales
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Calcified Wormscale
					provider = { "i", 134132 },	-- Calcified Wormscale
				}),
			},
		}),
		q(41623),	-- Champions of Highmountain
		q(46196),	-- Class Dismissed (Invasion WQ)
		q(41201, {	-- Coarse Leystone Outcropping
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/1 Coarse Leystone Ore
					provider = { "i", 141220 },	-- Coarse Leystone Ore
				}),
			},
		}),
		q(46183),	-- Commander Zarthak (Invasion wq)
		q(41699),	-- Crabby Crunchies
		q(41622),	-- Crawliac's Legacy
		q(41095),	-- Critical Crops
		q(41202, {	-- Crude Leystone Seams
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/6 Crude Leystone Ore
					provider = { "i", 141221 },	-- Crude Leystone Ore
				}),
			},
		}),
		q(41685),	-- DANGER: Ala'washte
		q(41695),	-- DANGER: Defilia
		q(41696),	-- DANGER: Mawat'aki
		q(41686),	-- DANGER: Olokk the Shipbreaker
		q(41703),	-- DANGER: Ormagrogg
		q(41816),	-- DANGER: Oubdob da Smasher
		q(41013, {	-- Darkbrul Arena
			objective(1, {	-- 0/100% Arena combatants defeated.
				provider = { "n", 102623 },	-- Stonefist Brawler <Brick's Bruls>
				coord = { 51.0, 76.8, HIGHMOUNTAIN },
			}),
			ach(11478),	-- The Darkbrul-oh
		}),
		q(41835),	-- Deworming
		q(41024),	-- Dirge of the Dead
		q(43767),	-- Enigmatic
		q(39424),	-- Everything!
		q(41561, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41560, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41239, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41511, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(41512, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(41225, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(41432, {	-- Fiery Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Fiery Leystone Ore
					provider = { "i", 141239 },	-- Fiery Leystone Ore
				}),
			},
		}),
		q(41219, {	-- Flourishing Foxflower
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Flourishing Foxflower
					provider = { "i", 140986 },	-- Flourishing Foxflower
				}),
			},
		}),
		q(41228, {	-- Foxflower Cluster
			requireSkill = HERBALISM,
		}),
		q(41544, {	-- Foxflower Cluster
			requireSkill = HERBALISM,
		}),
		q(46197),	-- From the Skies They Fel (Invasion WQ)
		q(41014),	-- Fury Road
		q(46184),	-- Gelgothar (Invasion wq)
		q(41701),	-- Gettin' Tuffer
		q(41127, {	-- Gunksnout Infestation
			objective(1, {	-- 0/100% Purge the kobold nest
				providers = {
					{ "n", 103177 },	-- Gunksnout Runt
					{ "n", 103196 },	-- Kobold Candle
					{ "n", 103234 },	-- Taskmaster Skraggletail
					{ "n", 103235 },	-- Taskmaster Filthwhisker
					{ "n", 103227 },	-- Wax Miner
					{ "n", 103178 },	-- Gunksnout Scavenger
					{ "n", 103179 },	-- Gunksnout Geomancer
					{ "n", 104690 },	-- Beamer
					{ "n", 102633 },	-- Waxeye Glazer
					{ "n", 102634 },	-- Scalewhisker Cavalry
					{ "n", 104691 },	-- Gunksnout Backstabber
				},
			}),
			o_repeated({	-- Wax Ingot
				o(247072),	-- Wax Ingot
				o(247073),	-- Wax Ingot
				o(247074),	-- Wax Ingot
				i(134056),	-- Wax Ingot
			}),
		}),
		q(41204, {	-- Hard Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Hard Leystone Ore
					provider = { "i", 141222 },	-- Hard Leystone Ore
				}),
			},
		}),
		q(44746),	-- Helarjar Landing: Rockaway Coast
		q(41609, {	-- Huge Highmountain Salmon
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Highmountain Salmon
					provider = { "i", 134399 },	-- Huge Highmountain Salmon
				}),
			},
		}),
		q(41243, {	-- Huge Highmountain Salmon
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Highmountain Salmon
					provider = { "i", 134399 },	-- Huge Highmountain Salmon
				}),
			},
		}),
		q(46185),	-- Iroxus (Invasion wq)
		petbattle(q(42064)),	-- It's Illid... Wait.
		q(46186),	-- Ix'dreloth (Invasion WQ)
		q(46187),	-- Larthogg (Invasion WQ)
		q(43764),	-- Ley Race
		q(41196, {	-- Leystone Basilisks
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/60 Leystone-Encrusted Spike
					provider = { "i", 134104 },	-- Leystone-Encrusted Spike
				}),
			},
		}),
		q(41198, {	-- Leystone Basilisks
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/60 Leystone-Encrusted Spike
					provider = { "i", 134104 },	-- Leystone-Encrusted Spike
				}),
			},
		}),
		q(41199, {	-- Leystone Rumblers
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/12 Leystone-Rich Core
					provider = { "i", 134106 },	-- Leystone-Rich Core
				}),
			},
		}),
		q(45048),	-- Like the Wind
		q(41596, {	-- Lively Highmountain Salmon
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Highmountain Salmon
					provider = { "i", 134400 },	-- Lively Highmountain Salmon
				}),
			},
		}),
		q(41244, {	-- Lively Highmountain Salmon
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Highmountain Salmon
					provider = { "i", 134400 },	-- Lively Highmountain Salmon
				}),
			},
		}),
		q(41597, {	-- Lively Highmountain Salmon
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Highmountain Salmon
					provider = { "i", 134400 },	-- Lively Highmountain Salmon
				}),
			},
		}),
		q(41090),	-- Lords of the Hills
		q(41089),	-- Lords of the Hills
		q(41091),	-- Lords of the Hills
		q(41433, {	-- Massive Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Massive Leystone Ore
					provider = { "i", 141232 },	-- Massive Leystone Ore
				}),
			},
		}),
		q(41253, {	-- Migrating Highmountain Salmon
			requireSkill = FISHING,
		}),
		q(41122),	-- Mists Take You
		q(41077),	-- Munitions Testing
		q(41078),	-- Munitions Testing
		q(41076),	-- Munitions Testing
		q(46188),	-- Orgrokk (Invasion WQ)
		q(39462),	-- Primal Payback
		q(41057),	-- Primal Payback
		q(41055),	-- Primal Payback
		q(40850),	-- Prisoners of Greystone
		q(41416),	-- Retake the Skyhorn
		q(41789),	-- Return to the Crag
		q(41144, {	-- Return to the River
			objective(1, {	-- 0/100% Whitewater Wash purified
				providers = {
					{ "n", 95148 },	-- Whitewater Carp
					{ "n", 95013 },	-- Drogbar Wormhook
					{ "n", 96124 },	-- Drogbar Rivertroller
					{ "n", 94687 },	-- Infectious Worm
					{ "o", 247105 },	-- Drogbar Netting
				},
			}),
			o(243712, {	-- Fishing Supplies
				coords = {
					{ 37.8, 64.8, HIGHMOUNTAIN },
					{ 38.1, 62.8, HIGHMOUNTAIN },
					{ 38.2, 64.3, HIGHMOUNTAIN },
					{ 39.1, 63.5, HIGHMOUNTAIN },
					{ 39.4, 62.4, HIGHMOUNTAIN },
					{ 39.6, 64.1, HIGHMOUNTAIN },
					{ 40.0, 61.7, HIGHMOUNTAIN },
					{ 40.1, 62.8, HIGHMOUNTAIN },
					{ 40.9, 63.2, HIGHMOUNTAIN },
					{ 41.3, 63.8, HIGHMOUNTAIN },
					{ 41.9, 62.4, HIGHMOUNTAIN },
				},
				groups = { i(128398) },	-- Fishing Gear (QI!)
			}),
		}),
		q(40985),	-- Rimescale Naga Incursion: Highmountain
		q(41025),	-- Rise of the Fallen
		q(40966),	-- Ritualists in Our Midsts
		petbattle(q(41624)),	-- Rocko Needs a Shave
		q(41200, {	-- Rough Leystone Outcropping
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/1 Rough Leystone Ore
					provider = { "i", 141219 },	-- Rough Leystone Ore
				}),
			},
		}),
		q(46262),	-- Save the Tadpoles! (Invasion wq)
		q(41691),	-- Sea of Feathers
		q(41234, {	-- Shaggy Saber Hide
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Shaggy Saber Hide
					provider = { "i", 134130 },	-- Shaggy Saber Hide
				}),
			},
		}),
		q(46189),	-- Shel'zuul (Invasion WQ)
		q(41692),	-- Shipwreck Scavengers
		q(41242, {	-- Slab of Bacon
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
		q(41549, {	-- Slab of Bacon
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
		q(41550, {	-- Slab of Bacon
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
		petbattle(q(41687)),	-- Snail Fight!
		q(44892),	-- Snowfeather Swarm!
		q(40920),	-- Stonebinder Bounty
		q(41224),	-- Supplies Needed: Foxflower
		q(41207),	-- Supplies Needed: Leystone
		q(41237),	-- Supplies Needed: Stonehide Leather
		q(46195),	-- Swarming Skies (Invasion WQ)
		q(42086),	-- The Feltotem
		q(43766),	-- The Magic of Flight
		q(41232, {	-- Thick Ironhorn Hide
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Thick Ironhorn Hide
					provider = { "i", 134129 },	-- Thick Ironhorn Hide
				}),
			},
		}),
		q(40896),	-- Threnody of Chieftains
		q(44823),	-- Thunder Totem Cleanup Detail
		petbattle(q(40282)),	-- Tiny Poacher, Tiny Animals
		petbattle(q(40280)),	-- Training with Bredda
		q(46190),	-- Ulgrom (Invasion WQ)
		q(41011),	-- Umbralshard Rituals
		q(41428),	-- Unstable Portal
		q(41665, {	-- Vantus Rune Work Order: Ursoc
			requireSkill = INSCRIPTION,
			groups = {
				objective(1, {	-- 0/1 Vantus Rune: Ursoc
					provider = { "i", 128987 },	-- Vantus Rune: Ursoc
				}),
				i(137767),	-- Vantus Rune Technique: Ursoc [Rank 3] (RECIPE!)
			},
		}),
		q(41824),	-- WANTED: Arru
		q(44289),	-- WANTED: Arru (rare wq)
		q(41828),	-- WANTED: Bristlemaul
		q(44290),	-- WANTED: Bristlemaul (rare wq)
		q(41836),	-- WANTED: Bodash the Hoarder
		q(43616),	-- WANTED: Bodash the Hoarder (rare wq)
		q(41826),	-- WANTED: Crawshuk the Hungry
		q(44291),	-- WANTED: Crawshuk the Hungry (rare wq)
		q(43455),	-- WANTED: Devouring Darkness
		q(43617),	-- WANTED: Devouring Darkness (rare wq)
		q(41819),	-- WANTED: Gurbog da Basher
		q(43618),	-- WANTED: Gurbog da Basher (rare wq)
		q(41818),	-- WANTED: Majestic Elderhorn
		q(44292),	-- WANTED: Majestic Elderhorn (rare wq)
		q(41844),	-- WANTED: Sekhan
		q(44294),	-- WANTED: Sekhan (rare wq)
		q(41821),	-- WANTED: Shara Felbreath
		q(43619),	-- WANTED: Shara Felbreath (rare wq)
		q(44293),	-- WANTED: Slumber
		q(41838),	-- WANTED: Slumber
		q(41257, {	-- Warden Tower Assault: Cordana's Apex [A]
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/100% Kill Horde Forces or Players
					providers = {
						{ "n", 103210 },	-- Forsaken Defender <Queensguard>
						{ "n", 103245 },	-- Forsaken Befouler <Queensguard>
						{ "n", 103446 },	-- Forsaken Frostflinger <Queensguard>
						{ "n", 117942 },	-- Fallen Befouler <Queensguard>
						{ "n", 103215 },	-- Forsaken Deathwarder <Queensguard>
						{ "n", 103307 },	-- Forsaken Plaguebringer <Queensguard>
						{ "n", 103449 },	-- Forsaken Coldwitch <Queensguard>
						{ "n", 103729 },	-- Forsaken Archer <Queensguard>
						{ "n", 117943 },	-- Fallen Frostflinger <Queensguard>
						{ "n", 103218 },	-- Forsaken Deceiver <Queensguard>
						{ "n", 103430 },	-- Festering Abomination <Queensguard>
						{ "n", 103453 },	-- Forsaken Rector <Queensguard>
					},
				}),
			},
		}),
		q(41227, {	-- Warden Tower Assault: Cordana's Apex (H)
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/100% Kill Alliance Forces or Players
					providers = {
						{ "n", 102864 },	-- Gilnean Protector <Gilneas Brigade>
						{ "n", 102868 },	-- Gilnean Armsman <Gilneas Brigade>
						{ "n", 102873 },	-- Gilnean Cleric <Gilneas Brigade>
						{ "n", 102877 },	-- Gilnean Feralheart <Gilneas Brigade>
						{ "n", 117936 },	-- Fallen Feralheart <Gilneas Brigade>
						{ "n", 102865 },	-- Gilnean Shieldwarder <Gilneas Brigade>
						{ "n", 102869 },	-- Gilnean Warmonger <Gilneas Brigade>
						{ "n", 102874 },	-- Gilnean Lightbearer <Gilneas Brigade>
						{ "n", 102878 },	-- Gilnean Wildsoul <Gilneas Brigade>
						{ "n", 117937 },	-- Fallen Armsman <Gilneas Brigade>
						{ "n", 102866 },	-- Gilnean Swiftclaw <Gilneas Brigade>
						{ "n", 102871 },	-- Gilnean Shotgunner <Gilneas Brigade>
					},
				}),
			},
		}),
		q(41421, {	-- Warden Tower Assault: Nightwatcher's Perch [A]
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/100% Kill Horde Forces or Players
					providers = {
						{ "n", 103210 },	-- Forsaken Defender <Queensguard>
						{ "n", 103245 },	-- Forsaken Befouler <Queensguard>
						{ "n", 103446 },	-- Forsaken Frostflinger <Queensguard>
						{ "n", 117942 },	-- Fallen Befouler <Queensguard>
						{ "n", 103215 },	-- Forsaken Deathwarder <Queensguard>
						{ "n", 103307 },	-- Forsaken Plaguebringer <Queensguard>
						{ "n", 103449 },	-- Forsaken Coldwitch <Queensguard>
						{ "n", 103729 },	-- Forsaken Archer <Queensguard>
						{ "n", 117943 },	-- Fallen Frostflinger <Queensguard>
						{ "n", 103218 },	-- Forsaken Deceiver <Queensguard>
						{ "n", 103430 },	-- Festering Abomination <Queensguard>
						{ "n", 103453 },	-- Forsaken Rector <Queensguard>
					},
				}),
			},
		}),
		q(41420, {	-- Warden Tower Assault: Nightwatcher's Perch (H)
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/100% Kill Alliance Forces or Players
					providers = {
						{ "n", 102864 },	-- Gilnean Protector <Gilneas Brigade>
						{ "n", 102868 },	-- Gilnean Armsman <Gilneas Brigade>
						{ "n", 102873 },	-- Gilnean Cleric <Gilneas Brigade>
						{ "n", 102877 },	-- Gilnean Feralheart <Gilneas Brigade>
						{ "n", 117936 },	-- Fallen Feralheart <Gilneas Brigade>
						{ "n", 102865 },	-- Gilnean Shieldwarder <Gilneas Brigade>
						{ "n", 102869 },	-- Gilnean Warmonger <Gilneas Brigade>
						{ "n", 102874 },	-- Gilnean Lightbearer <Gilneas Brigade>
						{ "n", 102878 },	-- Gilnean Wildsoul <Gilneas Brigade>
						{ "n", 117937 },	-- Fallen Armsman <Gilneas Brigade>
						{ "n", 102866 },	-- Gilnean Swiftclaw <Gilneas Brigade>
						{ "n", 102871 },	-- Gilnean Shotgunner <Gilneas Brigade>
					},
				}),
			},
		}),
		q(41205, {	-- Warm Leystone Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Warm Leystone Ore
					provider = { "i", 141237 },	-- Warm Leystone Ore
				}),
			},
		}),
		q(41145),	-- Water of Life
		q(41321, {	-- Weapons of Deathwing
			objective(1, {	-- 0/1 Uzgarogg the Seer slain
				provider = { "n", 104244 },	-- Uzgarogg the Seer <Keeper of the Tablets>
				coord = { 52.8, 75.4, HIGHMOUNTAIN },
			}),
			objective(2, {	-- 0/1 Gazarogg the Stonespeaker slain
				provider = { "n", 104248 },	-- Gazarogg the Stonespeaker <Keeper of the Tablets>
				coord = { 50.4, 79.8, HIGHMOUNTAIN },
			}),
			o(247695, {	-- Elementium Slats
				coords = {
					{ 49.8, 78.3, HIGHMOUNTAIN },
					{ 50.9, 74.4, HIGHMOUNTAIN },
					{ 51.9, 76.1, HIGHMOUNTAIN },
					{ 52.3, 74.1, HIGHMOUNTAIN },
					{ 52.4, 75.3, HIGHMOUNTAIN },
				},
				groups = { i(134837) },	-- Impure Elementium Ore (QI!)
			}),
		}),
		q(41414, {	-- Weapons of Deathwing
			objective(1, {	-- 0/1 Uzgarogg the Seer slain
				provider = { "n", 104244 },	-- Uzgarogg the Seer <Keeper of the Tablets>
				coord = { 52.8, 75.4, HIGHMOUNTAIN },
			}),
			objective(2, {	-- 0/1 Gazarogg the Stonespeaker slain
				provider = { "n", 104248 },	-- Gazarogg the Stonespeaker <Keeper of the Tablets>
				coord = { 50.4, 79.8, HIGHMOUNTAIN },
			}),
			o(247695, {	-- Elementium Slats
				coords = {
					{ 49.8, 78.3, HIGHMOUNTAIN },
					{ 50.9, 74.4, HIGHMOUNTAIN },
					{ 51.9, 76.1, HIGHMOUNTAIN },
					{ 52.3, 74.1, HIGHMOUNTAIN },
					{ 52.4, 75.3, HIGHMOUNTAIN },
				},
				groups = { i(134837) },	-- Impure Elementium Ore (QI!)
			}),
		}),
		q(41252, {	-- Wild Northern Barracuda
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Wild Northern Barracuda
					provider = { "i", 134547 },	-- Wild Northern Barracuda
				}),
			},
		}),
		petbattle(q(41766)),	-- Wildlife Protection Force
		q(41525, {	-- Wispy Foxflower
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Wispy Foxflower
					provider = { "i", 140987 },	-- Wispy Foxflower
				}),
			},
		}),
		q(46194),	-- Wolves of the Legion (Invasion WQ)
		q(41677, {	-- Work Order: Auto-Hammer
			requireSkill = ENGINEERING,
			groups = {
				objective(1, {	-- 0/1 Auto-Hammer
					provider = { "i", 132514 },	-- Auto-Hammer
				}),
				i(137723),	-- Schematic: Auto-Hammer [Rank 3] (RECIPE!)
			},
		}),
		q(41659, {	-- Work Order: Avalanche Elixirs
			requireSkill = ALCHEMY,
			groups = {
				objective(1, {	-- 0/5 Avalanche Elixir
					provider = { "i", 127839 },	-- Avalanche Elixir
				}),
				i(127922),	-- Recipe: Avalanche Elixir [Rank 2] (RECIPE!)
			},
		}),
		q(41641, {	-- Work Order: Battlebound Armbands
			requireSkill = LEATHERWORKING,
			groups = {
				objective(1, {	-- 0/1 Battlebound Armbands
					provider = { "i", 128899 },	-- Battlebound Armbands
				}),
				i(137908),	-- Pattern: Battlebound Armbands [Rank 3] (RECIPE!)
			},
		}),
		q(41223, {	-- Work Order: Foxflower
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/40 Foxflower
					provider = { "i", 124103 },	-- Foxflower
				}),
			},
		}),
		q(41240, {	-- Work Order: Highmountain Salmon
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/40 Highmountain Salmon
					provider = { "i", 124109 },	-- Highmountain Salmon
					crs = {
						95935,	-- Ormgul the Pestilent
						97793,	-- Flamescale
					},
				}),
			},
		}),
		q(41206, {	-- Work Order: Leystone
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/40 Leystone Ore
					provider = { "i", 123918 },	-- Leystone Ore
				}),
			},
		}),
		q(41635, {	-- Work Order: Leystone Boots
			requireSkill = BLACKSMITHING,
			groups = {
				objective(1, {	-- 0/1 Leystone Boots
					provider = { "i", 123892 },	-- Leystone Boots
				}),
				i(137605),	-- Plans: Leystone Boots [Rank 3] (RECIPE!)
			},
		}),
		q(41647, {	-- Work Order: Silkweave Robe
			requireSkill = TAILORING,
			groups = {
				objective(1, {	-- 0/1 Silkweave Robe
					provider = { "i", 126987 },	-- Silkweave Robe
				}),
				i(137964),	-- Pattern: Silkweave Robe [Rank 3] (RECIPE!)
			},
		}),
		q(41653, {	-- Work Order: Skystone Pendant
			requireSkill = JEWELCRAFTING,
			groups = {
				objective(1, {	-- 0/1 Skystone Pendant
					provider = { "i", 130227 },	-- Skystone Pendant
				}),
				i(137842),	-- Design: Skystone Pendant [Rank 3] (RECIPE!)
			},
		}),
		q(41235, {	-- Work Order: Stonehide Leather
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/40 Stonehide Leather
					provider = { "i", 124113 },	-- Stonehide Leather
				}),
			},
		}),
		q(41671, {	-- Work Order: Word of Strength
			requireSkill = ENCHANTING,
			groups = {
				objective(1, {	-- 0/1 Enchant Cloak - Word of Strength
					provider = { "i", 128545 },	-- Enchant Cloak - Word of Strength
				}),
				i(128604),	-- Formula: Enchant Cloak - Word of Strength [Rank 3] (RECIPE!)
			},
		}),
		q(46279),	-- Zargrom (Invasion WQ)
		q(46192),	-- Zar'vok (Invasion WQ)
	})),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(HIGHMOUNTAIN, {
			n(WORLD_QUESTS, {
				q(45513),	-- Highmountain - WQ rare: Defilia
				q(45512),	-- Highmountain - WQ rare: Mawat'aki
				q(48381),	-- Highmountain - WQ rare: Obsidian Deathwarder
				q(45511),	-- Highmountain - WQ rare: Olokk the Shipbreaker
				q(45510),	-- Highmountain - WQ rare: Ormagrogg
				q(44039),	-- Highmountain - WQ rare: Sea King Tidross
				q(44879),	-- Highmountain - WQ rare: Snowfeather Matriarch
			}),
		}),
	}),
}));
