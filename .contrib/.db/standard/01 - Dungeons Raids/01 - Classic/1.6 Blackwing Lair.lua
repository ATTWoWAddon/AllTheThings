-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

local SOD_REMOVED_1_15_4 = {
};

root(ROOTS.Instances, expansion(EXPANSION.CLASSIC, applyclassicphase(PHASE_THREE, {
	inst(742, {	-- Blackwing Lair
		gameMapID = 469,	-- Blackwing Lair
		-- #if RETAIL
		journalInstanceID = 742,	-- Blackwing Lair
		-- #endif
		lore = "In the dark recesses of the mountain's peak, Nefarian, the eldest son of Deathwing, conducts some of his most awful experimentation, controlling mighty beings like puppets and combining the eggs of different dragonflights with horrific results. Should he prove successful, even darker pursuits rest on the horizon.\n\nAnd, yet, the Lord of Blackrock is not a mere scientist - he is a great dragon cornered in his lair. Can he truly be defeated by mortal hands?",
		-- #if BEFORE WRATH
		zoneTextAreaID = 2677,	-- Blackwing Lair
		-- #endif
		-- #if BEFORE WOD
		attunement = { { "q", 7761 } },	-- Blackhand's Command
		-- #endif
		provider = { "o", 179879 },	-- Orb of Command
		mapID = BLACKWING_LAIR,
		coord = { 64.2, 71.0, BLACKROCK_MOUNTAIN },
		timeline = { ADDED_1_6_0 },
		maps = { BLACKWING_LAIR_LEVEL2, BLACKWING_LAIR_LEVEL3, BLACKWING_LAIR_LEVEL4 },
		sharedLockout = 1,
		isRaid = true,
		lvl = lvlsquish(50, 50, 25),
		groups = {
			-- #if AFTER 7.2.0
			n(ACHIEVEMENTS, {
				ach(11742, {timeline = {ADDED_7_2_0}}),	-- Dress in Lairs (Blackwing Lair)
			}),
			-- #endif
			n(QUESTS,
			{
				q(7781, {	-- The Lord of Blackrock [A] (1/2)
					qs = 19003,	-- Head of Nefarian (QS!)
					maps = { STORMWIND_CITY },
					races = ALLIANCE_ONLY,
				}),
				q(7782, {	-- The Lord of Blackrock [A] (2/2)
					sourceQuest = 7781,	-- The Lord of Blackrock [A]
					qgs = {
						-- #if AFTER LEGION
						107574,	-- Anduin Wrynn
						1750,	-- Grand Admiral Jes-Tereth
						-- #elseif AFTER WRATH
						29611,	-- King Varian Wrynn <King of Stormwind>
						-- #else
						1748,	-- Highlord Bolvar Fordragon
						-- #endif
					},
					coords = {
						-- #if AFTER LEGION
						{ 85.6, 31.8, STORMWIND_CITY },	-- Anduin Wrynn <King of Stormwind>
						{ 85.8, 32.4, STORMWIND_CITY },	-- Grand Admiral Jes-Tereth
						-- #elseif AFTER WRATH
						{ 85.6, 31.8, STORMWIND_CITY },	-- King Varian Wrynn <King of Stormwind>
						-- #else
						{ 78.0, 18.0, STORMWIND_CITY },	-- Highlord Bolvar Fordragon
						-- #endif
					},
					races = ALLIANCE_ONLY,
					groups = {
						i(19366),	-- Master Dragonslayer's Orb
						i(19383),	-- Master Dragonslayer's Medallion
						i(19384),	-- Master Dragonslayer's Ring
					},
				}),
				q(7783, {	-- The Lord of Blackrock [H] (1/2)
					qs = 19002,	-- Head of Nefarian (QS!)
					maps = { ORGRIMMAR },
					races = HORDE_ONLY,
				}),
				q(7784, {	-- The Lord of Blackrock [H] (2/2)
					sourceQuest = 7783,	-- The Lord of Blackrock [H]
					qgs = {
						-- #if AFTER BFA
						3144,	-- Eitrigg
						-- #elseif AFTER LEGION
						14720,	-- High Overlord Saurfang
						-- #elseif AFTER WOD
						86832,	-- Vol'jin <Warchief>
						-- #elseif AFTER CATA
						39605,	-- Garrosh Hellscream <Warchief>
						-- #else
						4949,	-- Thrall <Warchief>
						-- #endif
					},
					coords = {
						-- #if AFTER BFA
						{ 49.0, 72.8, ORGRIMMAR },	-- Eitrigg
						-- #elseif AFTER CATA
						{ 48.6, 71.0, ORGRIMMAR },	-- Saurfang, Vol'jin, Garrosh
						-- #else
						{ 32.0, 37.8, ORGRIMMAR },	-- Thrall <Warchief>
						-- #endif
					},
					races = HORDE_ONLY,
					groups = {
						i(19383),	-- Master Dragonslayer's Medallion
						i(19366),	-- Master Dragonslayer's Orb
						i(19384),	-- Master Dragonslayer's Ring
					},
				}),
			}
			),
			n(TREASURES, {
				applyclassicphase(PHASE_FIVE, o(180667, {	-- Draconic for Dummies
					timeline = { ADDED_1_9_0, REMOVED_4_0_3 },
					description = "Located in Blackwing Lair on one of the tables on the ramp after the first wyrmguard overseer pull.",
					coord = { 32.0, 42.9, BLACKWING_LAIR },
					groups = {
						i(21109),	-- Draconic for Dummies [Chapter VII]
					},
				})),
			}),
			n(ZONE_DROPS, {
				i(18562, {	-- Elementium Ingot
					crs = {
						13996,	-- Blackwing Technician
						14401,	-- Master Elemental Shaper Krixix
					},
				}),
				i(19434, {	-- Band of Dark Dominion
					crs = {
						12457,	-- Blackwing Spellbinder
						12459,	-- Blackwing Warlock
						12461,	-- Death Talon Overseer
					},
				}),
				i(19437, {	-- Boots of Pure Thought
					crs = {
						12467,	-- Death Talon Captain
						12463,	-- Death Talon Flamescale
						12464,	-- Death Talon Seether
						12465,	-- Death Talon Wyrmkin
					},
				}),
				i(19436, {	-- Cloak of Draconic Might
					crs = {
						12467,	-- Death Talon Captain
						12463,	-- Death Talon Flamescale
						12464,	-- Death Talon Seether
						12465,	-- Death Talon Wyrmkin
					},
				}),
				i(19362, {	-- Doom's Edge
					crs = {
						12457,	-- Blackwing Spellbinder
						12459,	-- Blackwing Warlock
						12461,	-- Death Talon Overseer
					},
				}),
				i(19354, {	-- Draconic Avenger
					cr = 12460,	-- Death Talon Wyrmguard
				}),
				i(19358, {	-- Draconic Maul
					crs = {
						12467,	-- Death Talon Captain
						12463,	-- Death Talon Flamescale
						12464,	-- Death Talon Seether
						12465,	-- Death Talon Wyrmkin
					},
				}),
				i(19435, {	-- Essence Gatherer
					crs = {
						12457,	-- Blackwing Spellbinder
						12459,	-- Blackwing Warlock
						12461,	-- Death Talon Overseer
					},
				}),
				i(19439, {	-- Interlaced Shadow Jerkin
					cr = 12460,	-- Death Talon Wyrmguard
				}),
				i(19438, {	-- Ringo's Blizzard Boots
					cr = 12460,	-- Death Talon Wyrmguard
				}),
				i(19183),	-- Hourglass Sand
			}),
			e(1529, {	-- Razorgore the Untamed
				dungeonEncounterID = 610,	-- Razorgore the Untamed
				-- #if RETAIL
				journalEncounterID = 1529,	-- Razorgore the Untamed
				-- #endif
				creatureID = 12435,
				groups = {
					i(93036, {	-- Untamed Hatchling (PET!)
						timeline = { ADDED_5_1_0 },
					}),
					i(19334),	-- The Untamed Blade
					i(19335),	-- Spineshatter
					i(19370),	-- Mantle of the Blackwing Cabal
					i(16926),	-- Bindings of Transcendence
					i(16911),	-- Bloodfang Bracers
					i(16959),	-- Bracelets of Wrath
					i(16943),	-- Bracers of Ten Storms
					i(16935),	-- Dragonstalker's Bracers
					i(16951),	-- Judgment Bindings
					i(16934),	-- Nemesis Bracers
					i(16918),	-- Netherwind Bindings
					i(16904),	-- Stormrage Bracers
					i(19369),	-- Gloves of Rapid Evolution
					i(19336),	-- Arcane-Infused Gem
					i(19337),	-- The Black Book
				},
			}),
			e(1530, {	-- Vaelastrasz the Corrupt
				dungeonEncounterID = 611,	-- Vaelastrasz the Corrupt
				-- #if RETAIL
				journalEncounterID = 1530,	-- Vaelastrasz the Corrupt
				-- #endif
				creatureID = 13020,
				groups = {
					i(19346),	-- Dragonfang Blade
					i(19348),	-- Red Dragonscale Protector
					i(19372),	-- Helm of Endless Rage
					i(19371),	-- Pendant of the Fallen Dragon
					i(16944),	-- Belt of Ten Storms
					i(16925),	-- Belt of Transcendence
					i(16910),	-- Bloodfang Belt
					i(16936),	-- Dragonstalker's Belt
					i(16952),	-- Judgment Belt
					i(16933),	-- Nemesis Belt
					i(16818),	-- Netherwind Belt
					i(16903),	-- Stormrage Belt
					i(16960),	-- Waistband of Wrath
					i(19339),	-- Mind Quickening Gem
					i(19340),	-- Rune of Metamorphosis
				},
			}),
			e(1531, {	-- Broodlord Lashlayer
				dungeonEncounterID = 612,	-- Broodlord Lashlayer
				-- #if RETAIL
				journalEncounterID = 1531,	-- Broodlord Lashlayer
				-- #endif
				creatureID = 12017,
				groups = {
					i(93037, {	-- Death Talon Whelpguard (PET!)
						timeline = { ADDED_5_1_0 },
					}),
					i(19351),	-- Maladath, Runed Blade of the Black Flight
					i(19350),	-- Heartstriker
					i(19373),	-- Black Brood Pauldrons
					i(19374),	-- Bracers of Arcane Accuracy
					i(16906),	-- Bloodfang Boots
					i(16919),	-- Boots of Transcendence
					i(16941),	-- Dragonstalker's Greaves
					i(16949),	-- Greaves of Ten Storms
					i(16957),	-- Judgment Sabatons
					i(16927),	-- Nemesis Boots
					i(16912),	-- Netherwind Boots
					i(16965),	-- Sabatons of Wrath
					i(16898),	-- Stormrage Boots
					i(19341),	-- Lifegiving Gem
					i(19342),	-- Venomous Totem
				},
			}),
			e(1532, {	-- Firemaw
				dungeonEncounterID = 613,	-- Firemaw
				-- #if RETAIL
				journalEncounterID = 1532,	-- Firemaw
				-- #endif
				creatureID = 11983,
				groups = {
					i(19353),	-- Drake Talon Cleaver
					i(19355),	-- Shadow Wing Focus Staff
					i(19365),	-- Claw of the Black Drake
					i(19394),	-- Drake Talon Pauldrons
					i(19398),	-- Cloak of Firemaw
					i(19399),	-- Black Ash Robe
					i(16907),	-- Bloodfang Gloves
					i(16940),	-- Dragonstalker's Gauntlets
					i(16928),	-- Nemesis Gloves
					i(16948),	-- Gauntlets of Ten Storms
					i(16964),	-- Gauntlets of Wrath
					i(16920),	-- Handguards of Transcendence
					i(16956),	-- Judgment Gauntlets
					i(16913),	-- Netherwind Gloves
					i(16899),	-- Stormrage Handguards
					i(19400),	-- Firemaw's Clutch
					i(19396),	-- Taut Dragonhide Belt
					i(19402),	-- Legguards of the Fallen Crusader
					i(19401),	-- Primalist's Linked Legguards
					i(19397),	-- Ring of Blackrock
					i(19344),	-- Natural Alignment Crystal
					i(19395),	-- Rejuvenating Gem
					i(19343),	-- Scrolls of Blinding Light
				},
			}),
			n(14401, {	-- Master Elemental Shaper Krixix
				-- #if BEFORE WRATH
				description = "When Krixix is mind controlled, one of the abilities available to the priest will be to teach a friendly target to Smelt Elementium.",
				groups = { r(22967) },	-- Smelt Elementium
				-- #else
				i(44956),	-- Goblin's Guide to Elementium (RECIPE!)
				-- #endif
			}),
			e(1533, {	-- Ebonroc
				dungeonEncounterID = 614,	-- Ebonroc
				-- #if RETAIL
				journalEncounterID = 1533,	-- Ebonroc
				-- #endif
				creatureID = 14601,
				groups = {
					i(19353),	-- Drake Talon Cleaver
					i(19355),	-- Shadow Wing Focus Staff
					i(19368),	-- Dragonbreath Hand Cannon
					i(19394),	-- Drake Talon Pauldrons
					i(19405),	-- Malfurion's Blessed Bulwark
					i(16907),	-- Bloodfang Gloves
					i(16940),	-- Dragonstalker's Gauntlets
					i(19407),	-- Ebony Flame Gloves
					i(16948),	-- Gauntlets of Ten Storms
					i(16964),	-- Gauntlets of Wrath
					i(16920),	-- Handguards of Transcendence
					i(16956),	-- Judgment Gauntlets
					i(16928),	-- Nemesis Gloves
					i(16913),	-- Netherwind Gloves
					i(16899),	-- Stormrage Handguards
					i(19396),	-- Taut Dragonhide Belt
					i(19403),	-- Band of Forced Concentration
					i(19397),	-- Ring of Blackrock
					i(19345),	-- Aegis of Preservation
					i(19406),	-- Drake Fang Talisman
					i(19395),	-- Rejuvenating Gem
				},
			}),
			e(1534, {	-- Flamegor
				dungeonEncounterID = 615,	-- Flamegor
				-- #if RETAIL
				journalEncounterID = 1534,	-- Flamegor
				-- #endif
				creatureID = 11981,
				groups = {
					i(19353),	-- Drake Talon Cleaver
					i(19357),	-- Herald of Woe
					i(19355),	-- Shadow Wing Focus Staff
					i(19367),	-- Dragon's Touch
					i(19394),	-- Drake Talon Pauldrons
					i(19430),	-- Shroud of Pure Thought
					i(16907),	-- Bloodfang Gloves
					i(16940),	-- Dragonstalker's Gauntlets
					i(16948),	-- Gauntlets of Ten Storms
					i(16964),	-- Gauntlets of Wrath
					i(16920),	-- Handguards of Transcendence
					i(16956),	-- Judgment Gauntlets
					i(16928),	-- Nemesis Gloves
					i(16913),	-- Netherwind Gloves
					i(16899),	-- Stormrage Handguards
					i(19396),	-- Taut Dragonhide Belt
					i(19433),	-- Emberweave Leggings
					i(19432),	-- Circle of Applied Force
					i(19397),	-- Ring of Blackrock
					i(19395),	-- Rejuvenating Gem
					i(19431),	-- Styleen's Impeding Scarab
				},
			}),
			e(1535, {	-- Chromaggus
				dungeonEncounterID = 616,	-- Chromaggus
				-- #if RETAIL
				journalEncounterID = 1535,	-- Chromaggus
				-- #endif
				creatureID = 14020,
				groups = {
					i(93038, {	-- Chrominius (PET!)
						timeline = { ADDED_5_1_0 },
					}),
					i(19352),	-- Chromatically Tempered Sword
					i(19347),	-- Claw of Chromaggus
					i(19361),	-- Ashjre'thul, Crossbow of Smiting
					i(19349),	-- Elementium Reinforced Bulwark
					i(16832),	-- Bloodfang Spaulders
					i(16937),	-- Dragonstalker's Spaulders
					i(16945),	-- Epaulets of Ten Storms
					i(16953),	-- Judgment Spaulders
					i(16932),	-- Nemesis Spaulders
					i(16917),	-- Netherwind Mantle
					i(16924),	-- Pauldrons of Transcendence
					i(16961),	-- Pauldrons of Wrath
					i(16902),	-- Stormrage Pauldrons
					i(19389),	-- Taut Dragonhide Shoulderpads
					i(19386),	-- Elementium Threaded Cloak
					i(19390),	-- Taut Dragonhide Gloves
					i(19388),	-- Angelista's Grasp
					i(19392),	-- Girdle of the Fallen Crusader
					i(19393),	-- Primalist's Linked Waistguard
					i(19385),	-- Empowered Leggings
					i(19387),	-- Chromatic Boots
					i(19391),	-- Shimmering Geta
					-- #if AFTER WOD
					prof(SKINNING, {
						i(12607, {	-- Brilliant Chromatic Scale
							description = "Can only be obtained from Chromaggus.",
						}),
					}),
					-- #endif
				},
			}),
			e(1536, {	-- Nefarian
				dungeonEncounterID = 617,	-- Nefarian
				-- #if RETAIL
				journalEncounterID = 1536,	-- Nefarian
				-- #endif
				crs = {
					11583,	-- Nefarian
					10162,	-- Lord Victor Nefarius
				},
				groups = {
					ach(685),	-- Blackwing Lair
					ach(5057, {	-- Blackwing Lair Guild Run
						timeline = { ADDED_4_0_3 },
					}),
					-- #if ANYCLASSIC
					ach(15333, {	-- Survivor of the Shadow Flame (Season of Mastery)
						timeline = { ADDED_1_14_1, REMOVED_1_15_0 },	-- Was only available in Season of Mastery
					}),
					-- #endif
					i(19003, {	-- Head of Nefarian (A)
						races = ALLIANCE_ONLY,
					}),
					i(19002, {	-- Head of Nefarian (H)
						races = HORDE_ONLY,
					}),
					i(170511, {	-- Head of Nefarian (Paladin, for Artifact appearance)
						timeline = { ADDED_8_2_0 },
						classes = { PALADIN },
					}),
					i(19364),	-- Ashkandi, Greatsword of the Brotherhood
					i(19356),	-- Staff of the Shadow Flame
					i(19363),	-- Crul'shorukh, Edge of Chaos
					i(19360),	-- Lok'amir il Romathis
					i(19375),	-- Mish'undare, Circlet of the Mind Flayer
					-- #if AFTER WRATH
					i(16908),	-- Bloodfang Hood
					i(16939),	-- Dragonstalker's Helm
					i(16921),	-- Halo of Transcendence
					i(16963),	-- Helm of Wrath
					i(16947),	-- Helmet of Ten Storms
					i(16955),	-- Judgment Crown
					i(16929),	-- Nemesis Skullcap
					i(16914),	-- Netherwind Crown
					i(16900),	-- Stormrage Cover
					-- #endif
					i(19377),	-- Prestor's Talisman of Connivery
					i(19378),	-- Cloak of the Brood Lord
					i(16905),	-- Bloodfang Chestpiece
					i(16950),	-- Breastplate of Ten Storms
					i(16966),	-- Breastplate of Wrath
					i(16942),	-- Dragonstalker's Breastplate
					i(16958),	-- Judgment Breastplate
					i(16931),	-- Nemesis Robes
					i(16916),	-- Netherwind Robes
					i(16923),	-- Robes of Transcendence
					i(16897),	-- Stormrage Chestguard
					i(19380),	-- Therazane's Link
					i(19381),	-- Boots of the Shadow Flame
					i(19376),	-- Archimtiros' Ring of Reckoning
					i(19382),	-- Pure Elementium Band
					i(19379),	-- Neltharion's Tear
					i(17964),	-- Gray Sack of Gems
					i(17969),	-- Red Sack of Gems
					-- #IF AFTER 4.0.3
					i(17963),	-- Green Sack of Gems
					i(17965),	-- Yellow Sack of Gems
					-- #ENDIF
				},
			}),
		},
	}),
})));
