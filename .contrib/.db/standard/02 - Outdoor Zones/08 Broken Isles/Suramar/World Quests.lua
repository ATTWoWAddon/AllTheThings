---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(BROKEN_ISLES, SURAMAR, {
	n(WORLD_QUESTS, sharedData({
		isWorldQuest = true,
	}, {
		q(42859),	-- A Draught of Hope
		q(42969),	-- A Spy in Our Midst
		q(42111),	-- Aggressive Reconnaisance
		q(43445),	-- Air Superiority
		q(44802),	-- Ancient Guidance
		q(44769, {	-- Arming the Populace
			objective(2, {	-- 0/1 Nightborne Armaments
				providers = {
					{ "i", 142216 },	-- Nightborne Armaments
					{ "o", 254491 },	-- Nightborne Arms Cache
					{ "o", 266032 },	-- Nightborne Arms Cache
				},
			}),
		}),
		q(44780),	-- Backlash
		q(45068),	-- Barrels o' Fun
		q(41493, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41492, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41491, {	-- Brimstone Destroyer
			requireSkill = MINING,
			sym = SYM.LEGION.LEGION_MINING_INFERNAL_BRIMSTONE_R3,	-- Infernal Brimstone [Rank 3]
		}),
		q(41447, {	-- Burning Felslate Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Burning Felslate
					provider = { "i", 141250 },	-- Burning Felslate
				}),
			},
		}),
		petbattle(q(41990)),	-- Chopped
		q(45307),	-- Claws for Alarm!
		petbattle(q(41914)),	-- Clear the Catacombs
		q(42151, {	-- Clear the Skies
			objective(1, {	-- 0/1 Legion Ammunition
				provider = { "i", 141022 },	-- Legion Ammunition
			}),
			objective(2, {	-- 0/12 Sinister Shriekers shot down
				provider = { "n", 101900 },	-- Sinister Shrieker
				coord = { 31.2, 65.2, SURAMAR },
			}),
			i(141022),	-- Legion Ammunition
		}),
		q(44067, {	-- Consolidating Power
			qi = 141253,	-- Nightblade Pendant (PQI!)
			groups = {
				objective(1, {	-- 0/1 Callus slain
					provider = { "n", 112489 },	-- Callus
					coord = { 59.8, 58.4, SURAMAR },
				}),
				objective(2, {	-- 0/1 Garion slain
					provider = { "n", 112530 },	-- Garion
					coord = { 61.8, 61.0, SURAMAR },
				}),
				objective(3, {	-- 0/1 Leleyna slain
					provider = { "n", 112531 },	-- Leleyna
					coord = { 57.8, 62.0, SURAMAR },
				}),
			},
		}),
		q(44867),	-- Contain their Advance
		q(44816, {	-- Continued Exposure
			groups = {
				objective(1, {	-- 0/9 Withered Exposed to Volatile Fel
					provider = { "i", 142509 },	-- Withered Targeting Orb
				}),
			},
		}),
		q(41195),	-- Culling Ambervale
		q(44856),	-- Cut the Cattitude
		q(44113),	-- DANGER: Achronos (rare wq)
		q(44118),	-- DANGER: Auditor Esiel
		q(44121),	-- DANGER: Az'jatar (rare wq)
		q(41697),	-- DANGER: Colerian, Alteria, and Selenyi (rare wq)
		q(44114),	-- DANGER: Magistrix Vilessa
		q(42799),	-- DANGER: Oglok the Furious (rare wq)
		q(42797),	-- DANGER: Scythemaster Cil'raman
		q(44122),	-- DANGER: Sorallus (rare wq)
		q(44119),	-- DANGER: Volshax, Breaker of Will
		q(41446, {	-- Darkened Felslate Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Darkened Felslate
					provider = { "i", 141249 },	-- Darkened Felslate
				}),
			},
		}),
		q(44801),	-- Defending Shal'aran
		q(43778),	-- Enigmatic
		q(41347, {	-- Extra-Rancid Felhound Hide
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Extra-Rancid Felhound Hide
					provider = { "i", 134819 },	-- Extra-Rancid Felhound Hide
				}),
			},
		}),
		q(41572, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41573, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41571, {	-- Felhide
			requireSkill = SKINNING,
		}),
		q(41508, {	-- Felslate Basilisks
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/60 Felslate-Encrusted Spike
					provider = { "i", 134105 },	-- Felslate-Encrusted Spike
				}),
			},
		}),
		q(41509, {	-- Felslate Basilisks
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/60 Felslate-Encrusted Spike
					provider = { "i", 134105 },	-- Felslate-Encrusted Spike
				}),
			},
		}),
		q(41352, {	-- Felslate Basilisks
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/60 Felslate-Encrusted Spike
					provider = { "i", 134105 },	-- Felslate-Encrusted Spike
				}),
			},
		}),
		q(41523, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(41524, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(41522, {	-- Felwort
			requireSkill = HERBALISM,
		}),
		q(43930),	-- Fiends of Tel'anor
		q(41304, {	-- Flourishing Starlight Roses
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Flourishing Starlight Rose Petals
					provider = { "i", 140989 },	-- Flourishing Starlight Rose Petals
				}),
			},
		}),
		petbattle(q(40337)),	-- Flummoxed
		q(43932),	-- Forces of Oppression
		q(42209, {	-- Freeing the Taken
			objective(1, {	-- 0/4 Prisoners freed
				providers = {
					{ "n", 108068 },	-- Accused Suramar Citizen
					{ "n", 108070 },	-- Accused Suramar Citizen
				},
				coords = {
					{ 44.4, 66.6, SURAMAR },
					{ 44.8, 67.4, SURAMAR },
				},
			}),
			objective(2, {	-- 0/20 Control Orb
				provider = { "i", 138301 },	-- Control Orb
			}),
		}),
		q(41448, {	-- Heavy Felslate Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Heavy Felslate
					provider = { "i", 141251 },	-- Heavy Felslate
				}),
			},
		}),
		q(44811),	-- Help on the Way
		q(42071),	-- Honoring the Past
		q(41280, {	-- Huge Runescale Koi
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Runescale Koi
					provider = { "i", 134574 },	-- Huge Runescale Koi
				}),
			},
		}),
		q(41616, {	-- Huge Runescale Koi
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Runescale Koi
					provider = { "i", 134574 },	-- Huge Runescale Koi
				}),
			},
		}),
		q(41617, {	-- Huge Runescale Koi
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Huge Runescale Koi
					provider = { "i", 134574 },	-- Huge Runescale Koi
				}),
			},
		}),
		q(44805),	-- In the Thick of It
		q(41538, {	-- Iridescent Starlight Roses
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Iridescent Starlight Rose Petals
					provider = { "i", 140991 },	-- Iridescent Starlight Rose Petals
				}),
			},
		}),
		q(42169),	-- Left for Dead
		q(44813, {	-- Ley Line Interference
			objective(1, {	-- 0/1 Southeast Siphon destroyed
				provider = { "n", 116007 },	-- Ley Line Siphon
				coord = { 56.4, 45.4, SURAMAR },
			}),
			objective(2, {	-- 0/1 Southwest Siphon destroyed
				provider = { "n", 116061 },	-- Ley Line Siphon
				coord = { 54.0, 44.0, SURAMAR },
			}),
			objective(3, {	-- 0/1 Northeast Siphon destroyed
				provider = { "n", 116058 },	-- Ley Line Siphon
				coord = { 56.6, 41.4, SURAMAR },
			}),
			objective(4, {	-- 0/1 Northwest Siphon destroyed
				provider = { "n", 116060 },	-- Ley Line Siphon
				coord = { 55.2, 39.8, SURAMAR },
			}),
			objective(5, {	-- 0/1 Central Siphon destroyed
				provider = { "n", 116062 },	-- Ley Line Siphon
				coord = { 56.0, 40.2, SURAMAR },
			}),
			i(142446),	-- Leysight Spectacles (QI!)
		}),
		q(43774),	-- Ley Race
		q(43583),	-- Life Finds a Way
		q(44744),	-- Lifelines
		q(45032),	-- Like the Wind
		q(41279, {	-- Lively Runescale Koi
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Runescale Koi
					provider = { "i", 134573 },	-- Lively Runescale Koi
				}),
			},
		}),
		q(41605, {	-- Lively Runescale Koi
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Runescale Koi
					provider = { "i", 134573 },	-- Lively Runescale Koi
				}),
			},
		}),
		q(41604, {	-- Lively Runescale Koi
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/10 Lively Runescale Koi
					provider = { "i", 134573 },	-- Lively Runescale Koi
				}),
			},
		}),
		q(41537, {	-- Lively Starlight Roses
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Lively Starlight Rose Petals
					provider = { "i", 140990 },	-- Lively Starlight Rose Petals
				}),
			},
		}),
		q(41461, {	-- Malevolent Felslate Outcropping
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/1 Malevolent Felslate
					provider = { "i", 141247 },	-- Malevolent Felslate
				}),
			},
		}),
		petbattle(q(41931)),	-- Mana Tap
		q(42880),	-- Meeting their Quota
		q(41305, {	-- Nightborne Herb Trader
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/1 Gloryndel's Satchel
					provider = { "i", 135502 },	-- Gloryndel's Satchel
					coord = { 38.6, 61.8, SURAMAR },
					cr = 104344,	-- Gloryndel <Herb Trader>
				}),
			},
		}),
		q(44857, {	-- Not There, Not Then, Not Forever
			objective(1, {	-- 0/100% Purify the corruption
				provider = { "n", 106764 },	-- Darkfiend Despoiler
				coord = { 18.2, 22.4, SURAMAR },
			}),
			i(137189),	-- Satyr Horn (QI!)
		}),
		q(41353, {	-- Odious Felslate Outcropping
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/1 Odious Felslate
					provider = { "i", 141246 },	-- Odious Felslate
				}),
			},
		}),
		q(42830),	-- Pest Management
		q(41357, {	-- Primordial Felslate Deposits
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/10 Primordial Felslate
					provider = { "i", 141248 },	-- Primordial Felslate
				}),
			},
		}),
		q(41349, {	-- Rock-Hard Crab Chitin
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Rock-Hard Crab Chitin
					provider = { "i", 134822 },	-- Rock-Hard Crab Chitin
				}),
			},
		}),
		q(44812),	-- Running on Empty
		q(44799),	-- Safe Keeping
		q(42962, {	-- Secret Correspondence
			objective(1, {	-- 0/3 Stack of Letters
				providers = {
					{ "i", 137601 },	-- Stack of Letters
					{ "o", 250086 },	-- Cask of Arcwine
					{ "o", 266285 },	-- The Magistrix Will Fall!
				},
				coords = {
					{ 49.2, 76.6, SURAMAR },
					{ 46.9, 72.0, SURAMAR },
				},
				cr = 106919,	-- Nightborne Courier
			}),
			i(137299),	-- Nightborne Spellblade (QI!)
		}),
		q(42725, {	-- Sharing the Wealth
			objective(1, {	-- 0/20 Bottle of Arcwine
				providers = {
					{ "i", 137295 },	-- Bottle of Arcwine
					{ "o", 250239 },	-- Bottle of Arcwine
					{ "o", 250240 },	-- Bottle of Arcwine
					{ "o", 254446 },	-- Bottle of Arcwine
					{ "o", 254643 },	-- Bottle of Arcwine
					{ "o", 254645 },	-- Bottle of Arcwine
					{ "o", 254648 },	-- Bottle of Arcwine
					{ "o", 254650 },	-- Bottle of Arcwine
					{ "o", 254654 },	-- Bottle of Arcwine
				},
			}),
		}),
		q(41354, {	-- Shattered Felslate Seams
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/6 Shattered Felslate
					provider = { "i", 141252 },	-- Shattered Felslate
				}),
			},
		}),
		q(44815, {	-- Sick of the Sycophants
			objective(1, {	-- 0/20 Loyalist Sycophants slain
				providers = {
					{ "n", 111489 },	-- Loyalist Sycophant
					{ "n", 111490 },	-- Loyalist Sycophant
				},
				coord = { 59.8, 58.4, SURAMAR },
			}),
			i(142401),	-- Telemancy Orbs (QI!)
		}),
		q(42090, {	-- Skittering Subjects
			objective(1, {	-- 0/12 Leyline Spiderlings collected
				provider = { "i", 140916 },	-- Satchel of Locklimb Powder
			}),
			i(140916),	-- Satchel of Locklimb Powder (QI!)
		}),
		q(41558, {	-- Slab of Bacon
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
		q(41557, {	-- Slab of Bacon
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
		q(41262, {	-- Slab of Bacon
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
		q(41539, {	-- Sparkling Starlight Roses
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Sparkling Starlight Rose Petals
					provider = { "i", 140992 },	-- Sparkling Starlight Rose Petals
				}),
			},
		}),
		q(41301, {	-- Starlight Rose Cluster
			requireSkill = HERBALISM,
		}),
		q(43959),	-- Stelleris Shakedown
		q(41548, {	-- Starlight Rose Cluster
			requireSkill = HERBALISM,
		}),
		q(44817),	-- Stirring the Swarm
		q(41318),	-- Supplies Needed: Felslate
		q(41303),	-- Supplies Needed: Starlight Roses
		q(41351),	-- Supplies Needed: Stonehide Leather
		q(41283, {	-- The Angler Mangler
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/1 Gobo slain
					provider = { "n", 104331 },	-- Gobo <The Angler Mangler>
					coord = { 25.8, 15.8, SURAMAR },
				}),
			},
		}),
		q(43435),	-- The Battle Rages On
		q(42089),	-- The Fallen Ones
		q(43777),	-- The Magic of Flight
		petbattle(q(41895, {	-- The Master of Pets
			sourceQuest = 44052,	-- And They Will Tremble (wowhead report, maybe guessed)
			minReputation = { FACTION_THE_NIGHTFALLEN, HONORED },
		})),
		q(42082),	-- The Shattered Locus
		petbattle(q(42015)),	-- Threads of Fate
		q(44002),	-- Undersea Survey
		q(43814),	-- Unspeakable Collaborators
		q(41667, {	-- Vantus Rune Work Order: Xavius
			requireSkill = INSCRIPTION,
			groups = {
				objective(1, {	-- 0/1 Vantus Rune: Xavius
					provider = { "i", 128991 },	-- Vantus Rune: Xavius
				}),
				i(137771),	-- Vantus Rune Technique: Xavius [Rank 3] (RECIPE!)
			},
		}),
		q(41346, {	-- Velvety Stalker Hide
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/12 Velvety Stalker Hide
					provider = { "i", 134818 },	-- Velvety Stalker Hide
				}),
			},
		}),
		q(44017),	-- WANTED: Apothecary Faldren
		q(44032),	-- WANTED: Apothecary Faldren (rare wq)
		q(42796),	-- WANTED: Broodmother Shu'malis
		q(44186),	-- WANTED: Broodmother Shu'malis (rare wq)
		q(44016),	-- WANTED: Cadraeus
		q(44031),	-- WANTED: Cadraeus (rare wq)
		q(44013),	-- WANTED: Guardian Thor'el
		q(44030),	-- WANTED: Guardian Thor'el (rare wq)
		q(44021),	-- WANTED: Hertha Grimdottir
		q(44029),	-- WANTED: Hertha Grimdottir (rare wq)
		q(44019),	-- WANTED: Lieutenant Strathmar
		q(44028),	-- WANTED: Lieutenant Strathmar (rare wq)
		q(44018),	-- WANTED: Magister Phaedris
		q(44027),	-- WANTED: Magister Phaedris (rare wq)
		q(44015),	-- WANTED: Mal'Dreth the Corruptor
		q(44026),	-- WANTED: Mal'Dreth the Corruptor (rare wq)
		q(44010),	-- WANTED: Oreth the Vile
		q(44025),	-- WANTED: Oreth the Vile (rare wq)
		q(42795),	-- WANTED: Sanaar
		q(44185),	-- WANTED: Sanaar (rare wq)
		q(44022),	-- WANTED: Shal'an
		q(44024),	-- WANTED: Shal'an (rare wq)
		q(44012),	-- WANTED: Siegemaster Aedrin
		q(44023),	-- WANTED: Siegemaster Aedrin (rare wq)
		q(43943, {	-- Withered Army Training
			qgs = {
				97140,	-- First Arcanist Thalyssra (Frail)
				115736,	-- First Arcanist Thalyssra (Kinda Hot)
			},
			maps = {
				692,	-- Falanaar Arcway
				693,	-- Falanaar Arcway
			},
			groups = {
				o(252452, {	-- Glimmering Treasure Chest
					coord = { 22.9, 36.2, SURAMAR },
					cr = 109564,	-- Glimmering Treasure Chest
					groups = {
						i(140495),	-- Torn Invitation (QS!)
						i(139565, {	-- Spark of the Fallen Exarch [Protection Paladin Hidden Artifact Appearance]
							artifact(720),	-- Find Hidden Artifact Skin
						}),
						i(139563, {	-- The Stormfist [Windwalker Monk Hidden Artifact Appearance]
							artifact(527),	-- Find Hidden Artifact Skin
						}),
						i(139546, {	-- Twisting Anima of Souls [Death Knight Hidden Artifact Appearance]
							artifact(921),	-- Find Hidden Artifact Skin
						}),
						i(147418),	-- Arcane Remnant of Falanaar
						i(147416),	-- Arcane Tablet of Falanaar
						i(141297),	-- Arcano-Shower (TOY!)
						i(141298),	-- Displacer Meditation Stone (TOY!)
						i(140780),	-- Fal'dorei Egg (TOY!)
						i(141299),	-- Kaldorei Light Globe (TOY!)
						i(140786),	-- Ley Spider Eggs (TOY!)
						i(141301),	-- Unstable Powder Box (TOY!)
						i(141306),	-- Wisp in a Bottle (TOY!)
						i(245449, { timeline = { ADDED_11_2_7 } }),	-- Ancient Elven Highback Chair (DECOR!)
					},
				}),
				o(251754, {	-- Glimmering Treasure Chest
					questID = 43071,
					coord = { 22.8, 36.2, SURAMAR },
					groups = { i(139011) },	-- Berserking Helm of Ondry'el
				}),
				o(251755, {	-- Glimmering Treasure Chest
					questID = 43145,
					coord = { 22.9, 36.2, SURAMAR },
					groups = { i(140450) },	-- Berserking Helm of Taenna
				}),
				o(251756, {	-- Glimmering Treasure Chest
					questID = 43128,
					coord = { 23.0, 36.2, SURAMAR },
					groups = { i(139019) },	-- Spellmask of Alla'onus
				}),
				o(251757, {	-- Glimmering Treasure Chest
					questID = 43146,
					coord = { 22.6, 36.0, SURAMAR },
					groups = { i(140451) },	-- Spellmask of Azsylla
				}),
				o(251758, {	-- Glimmering Treasure Chest
					questID = 43134,
					coord = { 22.7, 36.0, SURAMAR },
					groups = { i(139027) },	-- Lenses of Spellseer Dellian
				}),
				o(251759, {	-- Glimmering Treasure Chest
					questID = 43135,
					coord = { 22.8, 36.2, SURAMAR },
					groups = { i(139028) },	-- Disc of the Starcaller
				}),
				n(109497, {	-- Small Treasure Chest
					i(137823),	-- Design: Prophetic Band [Rank 2] (RECIPE!)
					i(137892),	-- Pattern: Dreadleather Bindings [Rank 3] (RECIPE!)
					i(137718),	-- Schematic: Ironsight Cranial Cannon [Rank 3] (RECIPE!)
				}),
				o(251668, {	-- Treasure Chest
					questID = 43140,
					coord = { 22.7, 36.2, SURAMAR },
					groups = { i(140778) },	-- Traveler's Banking Chest (QS!)
				}),
				o(251669, {	-- Treasure Chest
					coord = { 22.7, 36.2, SURAMAR },
					cr = 109556,	-- Treasure Chest
					groups = { i(136914) },	-- Leyline Broodling (PET!)
				}),
				o(251747, {	-- Treasure Chest
					questID = 43144,
					coord = { 23.0, 36.2, SURAMAR },
					groups = { i(141296) },	-- Ancient Mana Basin (TOY!)
				}),
				o(251748, {	-- Treasure Chest
					coord = { 22.7, 36.2, SURAMAR },
					groups = { i(139018) },	-- Box of Calming Whispers
				}),
				o(251749, {	-- Treasure Chest
					questID = 43149,
					coord = { 22.7, 36.2, SURAMAR },
					groups = { i(139010) },	-- Petrified Silkweave
				}),
				o(251751, {	-- Treasure Chest
					questID = 43111,
					coord = { 22.8, 36.2, SURAMAR },
					groups = { i(139017) },	-- Soothing Leystone Shard
				}),
				o(251753, {	-- Treasure Chest
					questID = 43148,
					coord = { 22.9, 36.2, SURAMAR },
					groups = { i(140448) },	-- Lens of Qin'dera
				}),
			},
		}),
		q(43807),	-- Withered Wrangling: Ambervale
		q(44158),	-- Withered Wrangling: Falanaar
		q(44157),	-- Withered Wrangling: Tel'anor
		q(41643, {	-- Work Order: Battlebound Leggings
			requireSkill = LEATHERWORKING,
			groups = {
				objective(1, {	-- 0/1 Battlebound Leggings
					provider = { "i", 128896 },	-- Battlebound Leggings
				}),
				i(137909),	-- Pattern: Battlebound Leggings [Rank 3] (RECIPE!)
			},
		}),
		q(41679, {	-- Work Order: Deployable Bullet Dispenser
			requireSkill = ENGINEERING,
			groups = {
				objective(1, {	-- 0/1 Deployable Bullet Dispenser
					provider = { "i", 132509 },	-- Deployable Bullet Dispenser
				}),
				i(137719),	-- Schematic: Deployable Bullet Dispenser [Rank 3] (RECIPE!)
			},
		}),
		q(41314, {	-- Work Order: Felslate
			requireSkill = MINING,
			groups = {
				objective(1, {	-- 0/40 Felslate
					provider = { "i", 123919 },	-- Felslate
					crs = {
						99764,	-- Felsoul Crusher
						101868,	-- Felfire Basilisk
						104895,	-- Felslate Basilisk
						114113,	-- Felslate Basilisk
					},
				}),
			},
		}),
		q(41637, {	-- Work Order: Leystone Pauldrons
			requireSkill = BLACKSMITHING,
			groups = {
				objective(1, {	-- 0/1 Leystone Pauldrons
					provider = { "i", 123896 },	-- Leystone Pauldrons
				}),
				i(123938),	-- Plans: Leystone Pauldrons [Rank 3] (RECIPE!)
			},
		}),
		q(41655, {	-- Work Order: Queen's Opal Pendant
			requireSkill = JEWELCRAFTING,
			groups = {
				objective(1, {	-- 0/1 Queen's Opal Pendant
					provider = { "i", 136712 },	-- Queen's Opal Pendant
				}),
				i(137866),	-- Design: Queen's Opal Pendant [Rank 3] (RECIPE!)
			},
		}),
		q(41282, {	-- Work Order: Runescale Koi
			requireSkill = FISHING,
			groups = {
				objective(1, {	-- 0/40 Runescale Koi
					provider = { "i", 124111 },	-- Runescale Koi
				}),
			},
		}),
		q(41649, {	-- Work Order: Silkweave Slippers
			requireSkill = TAILORING,
			groups = {
				objective(1, {	-- 0/1 Silkweave Slippers
					provider = { "i", 126988 },	-- Silkweave Slippers
				}),
				i(138014),	-- Pattern: Silkweave Slippers [Rank 3] (RECIPE!)
			},
		}),
		q(41661, {	-- Work Order: Skystep Potions
			requireSkill = ALCHEMY,
			groups = {
				objective(1, {	-- 0/5 Skystep Potion
					provider = { "i", 127841 },	-- Skystep Potion
				}),
				i(127924),	-- Recipe: Skystep Potion [Rank 2] (RECIPE!)
			},
		}),
		q(41302, {	-- Work Order: Starlight Roses
			requireSkill = HERBALISM,
			groups = {
				objective(1, {	-- 0/10 Starlight Rose
					provider = { "i", 124105 },	-- Starlight Rose
					coord = { 34.2, 48.8, SURAMAR },
					cr = 98233,	-- Withered Hungerer
				}),
			},
		}),
		q(41350, {	-- Work Order: Stonehide Leather
			requireSkill = SKINNING,
			groups = {
				objective(1, {	-- 0/40 Stonehide Leather
					provider = { "i", 124113 },	-- Stonehide Leather
					crs = {
						99584,	-- Ravenous Magehunter
						101900,	-- Sinister Shrieker
						103326,	-- Mana Saber
						104224,	-- Suramar Snarler
						104404,	-- Thicket Hunter
						108314,	-- Felsoul Ravener
						110253,	-- Moonfeather Prowler
						113198,	-- Trapped Thicket Hunter
					},
				}),
			},
		}),
		q(41673, {	-- Work Order: Word of Mastery
			requireSkill = ENCHANTING,
			groups = {
				objective(1, {	-- 0/1 Enchant Ring - Word of Mastery
					provider = { "i", 128539 },	-- Enchant Ring - Word of Mastery
				}),
				i(128598),	-- Formula: Enchant Ring - Word of Mastery [Rank 3] (RECIPE!)
			},
		}),
	})),
});
root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	m(BROKEN_ISLES, {
		m(SURAMAR, {
			n(WORLD_QUESTS, {
				-- Suramar - Withered Training
				q(43051),	-- 7.0 Suramar Collapse Scenario - Door 01
				q(43052),	-- 7.0 Suramar Collapse Scenario - Door 02
				q(43053),	-- 7.0 Suramar Collapse Scenario - Door 03
				q(44491),	-- 7.0 Suramar Collapse Scenario - Run Once
				q(43070),	-- 7.0 Suramar Collapse Scenario - Treasure 01 - Army Size Increase 01
				q(43141),	-- 7.0 Suramar Collapse Scenario - Treasure 03 - Army Size Increase 03
				q(43142),	-- 7.0 Suramar Collapse Scenario - Treasure 04 - Army Size Increase 04: used to be from an increase to max withered army size, but no longer in game (5 withered, objectID 43142)
				q(43120),	-- 7.0 Suramar Collapse Scenario - Treasure 07 - Focus Attacks 01
				q(43150),	-- 7.0 Suramar Collapse Scenario - Treasure 09 - Focus Attacks 03
				q(43147),	-- 7.0 Suramar Collapse Scenario - Treasure 11 - Reduce Runaways 02
				q(45478),	-- Suramar - WQ rare: Achronos
				q(45504),	-- Suramar - WQ rare: Alteria
				q(45475),	-- Suramar - WQ rare: Auditor Esiel
				q(45471),	-- Suramar - WQ rare: Az'jatar
				q(45503),	-- Suramar - WQ rare: Colerian
				q(39533),	-- Suramar - WQ rare: Durguth - attached WQ to rare so his special drop shows in /attwq
				q(45476),	-- Suramar - WQ rare: Magistrix Vilessa
				q(45506),	-- Suramar - WQ rare: Oglok the Furious
				q(45505),	-- Suramar - WQ rare: Scythemaster Cil'raman
				q(45502),	-- Suramar - WQ rare: Selenyi
				q(45477),	-- Suramar - WQ rare: Sorallus
				q(45474),	-- Suramar - WQ rare: Volshax, Breaker of Willy
			}),
		}),
	}),
}));
