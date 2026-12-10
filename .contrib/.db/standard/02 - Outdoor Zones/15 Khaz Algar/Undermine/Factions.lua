---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(KHAZ_ALGAR, UNDERMINE, {
	timeline = { ADDED_11_1_0 },
	groups = {
		n(FACTIONS, {
			n(ACHIEVEMENTS, {
				ach(41349, {	-- In with the Cartels
					crit(102751, { minReputation = { FACTION_TWW_BILGEWATER_CARTEL, HONORED } }),	-- Bilgewater Cartel
					crit(102752, { minReputation = { FACTION_TWW_BLACKWATER_CARTEL, HONORED } }),	-- Blackwater Cartel
					crit(102753, { minReputation = { FACTION_TWW_STEAMWHEEDLE_CARTEL, HONORED } }),	-- Steamwheedle Cartel
					crit(102754, { minReputation = { FACTION_TWW_VENTURE_CO, HONORED } }),	-- Venture Co
					i(232807),	-- Iron Chick (PET!)
				}),
				ach(41351, {	-- Cartels Bestie
					crit(102751, { minReputation = { FACTION_TWW_BILGEWATER_CARTEL, REVERED } }),	-- Bilgewater Cartel
					crit(102752, { minReputation = { FACTION_TWW_BLACKWATER_CARTEL, REVERED } }),	-- Blackwater Cartel
					crit(102753, { minReputation = { FACTION_TWW_STEAMWHEEDLE_CARTEL, REVERED } }),	-- Steamwheedle Cartel
					crit(102754, { minReputation = { FACTION_TWW_VENTURE_CO, REVERED } }),	-- Venture Co
					-- Reward
					i(231739),	-- Black Bruiser's Helm
					i(231745),	-- Black Bruiser's Shoulderspikes
					i(231733),	-- Black Bruiser's Tabard
				}),
				ach(41352, {	-- Trade-Duke
					crit(102751, { minReputation = { FACTION_TWW_BILGEWATER_CARTEL, EXALTED } }),	-- Bilgewater Cartel
					crit(102752, { minReputation = { FACTION_TWW_BLACKWATER_CARTEL, EXALTED } }),	-- Blackwater Cartel
					crit(102753, { minReputation = { FACTION_TWW_STEAMWHEEDLE_CARTEL, EXALTED } }),	-- Steamwheedle Cartel
					crit(102754, { minReputation = { FACTION_TWW_VENTURE_CO, EXALTED } }),	-- Venture Co
					-- Reward
					title(607),	-- Trade-Duke <Name>
				}),
			}),
			header(HEADERS.Faction, FACTION_CARTELS_OF_UNDERMINE, {
				icon = 6252691,
				groups = {
					faction(FACTION_CARTELS_OF_UNDERMINE),	-- Cartels of Undermine
					ach(41086, {	-- Ally of Undermine
						minReputation = { FACTION_CARTELS_OF_UNDERMINE, 20 },
						groups = { title(603) },	-- <Name> the Explosive
					}),
					n(231409, {	-- Smaks Topskimmer <Renown Quartermaster>
						coord = { 43.6, 50.8, UNDERMINE },
						groups = bubbleDownRep(FACTION_CARTELS_OF_UNDERMINE, {
							{	-- RENOWN 1 --
							}, {	-- RENOWN 2 --
							}, {	-- RENOWN 3 --
							}, {	-- RENOWN 4 --
							}, {	-- RENOWN 5 --
								i(235338, { cost = { { "i", ARTISANS_ACUITY, 150 } } }),	-- Pattern: Charged Armor Kit (RECIPE!)
								i(234274, { cost = { { "i", ARTISANS_ACUITY, 150 } } }),	-- Schematic: 22H Slicks (RECIPE!)
								i(232535, { cost = { { "i", ARTISANS_ACUITY, 150 } } }),	-- Technique: Contract: The Cartels of Undermine (RECIPE!)
								i(233022, { cost = { { "i", ARTISANS_ACUITY, 150 } } }),	-- Technique: Vantus Rune: Undermine (RECIPE!)
								i(245318, {	-- Undermine Fence (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", RESONANCE_CRYSTALS, 450 } },
								}),
								i(245319, {	-- Undermine Fencepost (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", RESONANCE_CRYSTALS, 350 } },
								}),
							}, {	-- RENOWN 6 --
							}, {	-- RENOWN 7 --
								i(232384, {	-- Aqirite-Toe Boots
									modID = 14,
									cost = { { "c", RESONANCE_CRYSTALS, 2600 } },
								}),
								i(232381, {	-- Mostly Cobbled Shoes
									modID = 14,
									cost = { { "c", RESONANCE_CRYSTALS, 2600 } },
								}),
								i(232379, {	-- Slime-Slicked Slippers
									modID = 14,
									cost = { { "c", RESONANCE_CRYSTALS, 2600 } },
								}),
								i(232383, {	-- Soot-Encrusted Kickers
									modID = 14,
									cost = { { "c", RESONANCE_CRYSTALS, 2600 } },
								}),
							}, {	-- RENOWN 8 --
							}, {	-- RENOWN 9 --
							}, {	-- RENOWN 10 --
								i(243312, {	-- Undermine Rectangular Table
									timeline = { ADDED_11_2_7 },
									cost = { { "c", RESONANCE_CRYSTALS, 700 } },
								}),
								i(245314, {	-- Undermine Round Table (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", RESONANCE_CRYSTALS, 650 } },
								}),
							}, {	-- RENOWN 11 --
							}, {	-- RENOWN 12 --
							}, {	-- RENOWN 13 --
							}, {	-- RENOWN 14 --
								i(232410, {	-- Craftsman's Repurposed Mitts
									modID = 14,
									cost = { { "c", RESONANCE_CRYSTALS, 3900 } },
								}),
								i(232411, {	-- Goblin Boxer's Wraps
									modID = 14,
									cost = { { "c", RESONANCE_CRYSTALS, 3900 } },
								}),
								i(232413, {	-- Retired Bouncer's Gauntlets
									modID = 14,
									cost = { { "c", RESONANCE_CRYSTALS, 3900 } },
								}),
								i(232412, {	-- Undermine Smelter's Gloves
									modID = 14,
									cost = { { "c", RESONANCE_CRYSTALS, 3900 } },
								}),
							}, {	-- RENOWN 15 --
								i(229936, { cost = { { "c", RESONANCE_CRYSTALS, 8125 } } }),	-- Violet Armored Growler (MOUNT!)
							}, {	-- RENOWN 16 --
								i(232499, {	-- Undermine Treatise on Alchemy (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = ALCHEMY,
								}),
								i(232500, {	-- Undermine Treatise on Blacksmithing (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = BLACKSMITHING,
								}),
								i(232501, {	-- Undermine Treatise on Enchanting (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = ENCHANTING,
								}),
								i(232507, {	-- Undermine Treatise on Engineering (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = ENGINEERING,
								}),
								i(232503, {	-- Undermine Treatise on Herbalism (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = HERBALISM,
								}),
								i(232508, {	-- Undermine Treatise on Inscription (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = INSCRIPTION,
								}),
								i(232504, {	-- Undermine Treatise on Jewelcrafting (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = JEWELCRAFTING,
								}),
								i(232505, {	-- Undermine Treatise on Leatherworking (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = LEATHERWORKING,
								}),
								i(232509, {	-- Undermine Treatise on Mining (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = MINING,
								}),
								i(232506, {	-- Undermine Treatise on Skinning (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = SKINNING,
								}),
								i(232502, {	-- Undermine Treatise on Tailoring (CI!)
									cost = { { "i", ARTISANS_ACUITY, 50 } },
									requireSkill = TAILORING,
								}),
							}, {	-- RENOWN 17 --
								i(231743, { cost = { { "c", RESONANCE_CRYSTALS, 1625 } } }),	-- Undermine Enforcer's Helmet (COSMETIC!)
								i(231749, { cost = { { "c", RESONANCE_CRYSTALS, 3250 } } }),	-- Undermine Enforcer's Spikes (COSMETIC!)
								-- NOTE: These 4 ensembles reference Dungeon-based Items and 1 Rep-based Item (from Smaks)
								-- but these are not actually granted. I can find no logical way to distinguish this discrepancy
								-- from the Wago data, so for now the only solution would be to have a manual-sourceID-removal field
								-- I'd rather not need that...
								iensemble(237034, { cost = { { "c", RESONANCE_CRYSTALS, 9750 } } }),	-- Smartest in Town's Attire
								iensemble(237102, { cost = { { "c", RESONANCE_CRYSTALS, 9750 } } }),	-- Slickest in Town's Attire
								iensemble(237112, { cost = { { "c", RESONANCE_CRYSTALS, 9750 } } }),	-- Craftiest in Town's Attire
								iensemble(237122, { cost = { { "c", RESONANCE_CRYSTALS, 9750 } } }),	-- Toughest in Town's Attire
							}, {	-- RENOWN 18 --
								i(232515, { cost = { { "c", RESONANCE_CRYSTALS, 3250 } } }),	-- Experimental Goblin Jetpack (COSMETIC!)
							}, {	-- RENOWN 19 --
								i(229944, { cost = { { "c", RESONANCE_CRYSTALS, 11375 } } }),	-- The Topskimmer Special (MOUNT!)
								i(232981, { cost = { { "c", RESONANCE_CRYSTALS, 2600 } } }),	-- GNZ Airmaster 9000 (MM!)
							}, {	-- RENOWN 20 --
							},
						}),
					}),
					n(QUESTS, sharedData({
						qg = 231409,	-- Smaks Topskimmer
						coord = { 43.8, 50.8, UNDERMINE },
					}, bubbleDownRep(FACTION_CARTELS_OF_UNDERMINE, {
						{	-- RENOWN 1 --
						}, {	-- RENOWN 2 --
						}, {	-- RENOWN 3 --
							q(96114, { timeline = { ADDED_12_0_1_LAUNCH } }),	-- A Small Pouch of Crystals
							q(86934, {	-- Trash to Profit
								provider = { "n", 237649 },	-- Renzi Boltcutter
								coord = { 42.8, 50.4, UNDERMINE },
							}),
							q(86935, {	-- On-the-Job Training
								sourceQuests = { 86934 },	-- Trash to Profit
								provider = { "n", 237659 },	-- Carlo Greasegrind
								coord = { 26.6, 37.2, UNDERMINE },
							}),
						}, {	-- RENOWN 4 --
							q(85815),	-- A Small Pouch of Crystals
						}, {	-- RENOWN 5 --
							q(85816, { timeline = { ADDED_11_1_0, REMOVED_12_0_1_LAUNCH } }),	-- Valorstones
						}, {	-- RENOWN 6 --
							q(85817, { timeline = { ADDED_11_1_0, REMOVED_12_0_1_LAUNCH } }),	-- Weathered Crests
						}, {	-- RENOWN 7 --
						}, {	-- RENOWN 8 --
							q(85818),	-- A Small Pouch of Crystals
						}, {	-- RENOWN 9 --
							q(96115, { timeline = { ADDED_12_0_1_LAUNCH } }),	-- A Small Pouch of Crystals
							q(85819, { timeline = { ADDED_11_1_0, REMOVED_12_0_1_LAUNCH } }),	-- Weathered Crests
							q(90557, { timeline = { ADDED_11_1_0, REMOVED_12_0_1_LAUNCH } }),	-- Whose Key is This?
						}, {	-- RENOWN 10 --
							q(86555, {	-- Undermine Benefactor
								i(231737),	-- Undermine Enforcer's Padding (COSMETIC!)
							}),
						}, {	-- RENOWN 11 --
							-- TODO: missing Scrappy S.C.R.A.P.per II
							q(85820, { timeline = { ADDED_11_1_0, REMOVED_12_0_1_LAUNCH } }),	-- Valorstones
						}, {	-- RENOWN 12 --
							-- TODO: missing Master Negotiator
							q(85821, { timeline = { ADDED_11_1_0, REMOVED_12_0_1_LAUNCH } }),	-- Valorstones
						}, {	-- RENOWN 13 --
						}, {	-- RENOWN 14 --
						}, {	-- RENOWN 15 --
							q(85823, { timeline = { ADDED_11_1_0, REMOVED_12_0_1_LAUNCH } }),	-- Carved Crests
						}, {	-- RENOWN 16 --
						}, {	-- RENOWN 17 --
							q(85824, { timeline = { ADDED_11_1_0, REMOVED_12_0_1_LAUNCH } }),	-- Valorstones
						}, {	-- RENOWN 18 --
							q(85825, { timeline = { ADDED_11_1_0, REMOVED_12_0_1_LAUNCH } }),	-- Carved Crests
						}, {	-- RENOWN 19 --
						}, {	-- RENOWN 20 --
							q(85827, {	-- Glinting and Gleaming
								i(230936),	-- Enchanted Runed Undermine Crest
							}),
							------ Paragon ------
							q(85805, {	-- Renowned with the Cartels of Undermine
								isRepeatable = true,
								groups = { i(232463) },	-- Overflowing Undermine Trove
							}),
						},
					}))),
				},
			}),
			header(HEADERS.Faction, FACTION_DARKFUSE_SOLUTIONS, {
				faction(FACTION_DARKFUSE_SOLUTIONS),	-- Darkfuse Solutions
				ach(41350, {	-- A Long Fuse
					minReputation = { FACTION_DARKFUSE_SOLUTIONS, EXALTED },	-- Darkfuse Solutions Exalted
					groups = { title(606) },	-- Darkfuse Diplomat <Name>
				}),
				q(85808, {	-- Exalted with Darkfuse Solutions (Paragon)
					qg = 231396,	-- Sitch Lowdown <Darkfuse Solutions Quartermaster>
					coord = { 30.8, 38.2, UNDERMINE },
					minReputation = { FACTION_DARKFUSE_SOLUTIONS, EXALTED },	-- Darkfuse Solutions Exalted
					isRepeatable = true,
					groups = {
						i(232465, {	-- Darkfuse Trove (Paragon)
							i(233064),	-- Bronze Goblin Waveshredder (MOUNT!)
						}),
					},
				}),
				n(231396, {	-- Sitch Lowdown <Darkfuse Solutions Quartermaster>
					sourceQuest = 86961,	-- Diversified Investments
					coord = { 30.8, 38.2, UNDERMINE },
					groups = bubbleDownClassicRep(FACTION_DARKFUSE_SOLUTIONS, {
						{	-- Neutral
							i(235558, {	-- Box of Darkfuse Miscellany
								cost = { { "c", 3226, 100 } },	-- 100x Market Research
								groups = { currency(3177) },	-- Darkfuse Solutions Commendation
							}),
							i(235532, { cost = { { "c", RESONANCE_CRYSTALS, 100 } } }),	-- Experimental Goblin-FUEL Supplement
							i(237276),	-- Refurbished Rocket Glider
						}, {	-- Friendly
							i(229823, { cost = { { "c", RESONANCE_CRYSTALS, 100 } } }),	-- Canister of Darkfuse Solution
							i(235533, { cost = { { "c", RESONANCE_CRYSTALS, 100 } } }),	-- Prototype Auto-Advertiser
							i(256327, {	-- Open Rust-Plated Storage Crate (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 450 } },
								timeline = { ADDED_11_2_7 },
							}),
						}, {	-- Honored
							i(234950, { cost = { { "c", RESONANCE_CRYSTALS, 5000 } } }),	-- Atomic Regoblinator
							i(235534, { cost = { { "c", RESONANCE_CRYSTALS, 100 } } }),	-- Electropuncture Test Model
							i(245307, {	-- Undermine Bookcase (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 800 } },
								timeline = { ADDED_11_2_7 },
							}),
						}, {	-- Revered
							i(229950, { cost = { { "c", RESONANCE_CRYSTALS, 11375 } } }),	-- Darkfuse Demolisher (MOUNT!)
						}, {	-- Exalted
							i(231550, { cost = { { "c", RESONANCE_CRYSTALS, 3250 } } }),	-- Darkfuse Lowdown Coat
						},
					}),
				}),
			}),
			header(HEADERS.Faction, FACTION_TWW_BILGEWATER_CARTEL, {
				faction(FACTION_TWW_BILGEWATER_CARTEL),	-- Bilgewater Cartel
				n(231406, {	-- Rocco Razzboom <Bilgewater Quartermaster>
					coord = { 39.2, 22.2, UNDERMINE },
					groups = bubbleDownClassicRep(FACTION_TWW_BILGEWATER_CARTEL, {
						{	-- Neutral
							i(284636, {	-- Illuminated Undermine Shield Sign (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 300 } },
								timeline = { ADDED_12_1_7 },
							}),
						}, {	-- Friendly
							i(236764, {	-- Finder's Fee
								sourceAchievement = 41627,	-- C.H.E.T.T.ing it Twice
								cost = { { "i", 235053, 1 } },	-- Completed C.H.E.T.T. List
							}),
						}, {	-- Honored
							i(236672, { cost = { { "c", RESONANCE_CRYSTALS, 975 } } }),	-- The Ol' Low-and-Slow (MM!)
							i(235670, { cost = { { "c", RESONANCE_CRYSTALS, 5000 } } }),	-- Bilgewater Cartel Banner (TOY!)
							i(255674, {	-- Incontinental Table Lamp (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 450 } },
								timeline = { ADDED_11_2_7 },
							}),
							i(245313, {	-- Spring-Powered Undermine Chair (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 450 } },
								timeline = { ADDED_11_2_7 },
							}),
						}, {	-- Revered
							i(232845, { cost = { { "c", RESONANCE_CRYSTALS, 6500 } } }),	-- Bilgewater Junkhauler (PET!)
							i(235807, { cost = { { "c", RESONANCE_CRYSTALS, 5000 } } }),	-- Storefront-in-a-Box (TOY!)
						}, {	-- Exalted
							i(229935, { cost = { { "c", RESONANCE_CRYSTALS, 8125 } } }),	-- Crimson Armored Growler (MOUNT!)
							i(231526, { cost = { { "c", RESONANCE_CRYSTALS, 1625 } } }),	-- Bilgewater Undermine Tabard (COSMETIC!)
							i(235388, { cost = { { "c", RESONANCE_CRYSTALS, 1350 } } }),	-- Paint: Redlining Red (MM!)
						},
					}),
				}),
				n(QUESTS, sharedData({
					qg = 231406,	-- Rocco Razzboom
					coord = { 39.15, 22.19, UNDERMINE },
				}, {
					q(88870, {	-- Honored with the Bilgewater Cartel
						minReputation = { FACTION_TWW_BILGEWATER_CARTEL, HONORED },	-- Bilgewater Cartel Honored
						groups = { i(234745) },	-- Bilgewater's Trove (CI!) (Green)
					}),
					q(88871, {	-- Revered with the Bilgewater Cartel
						minReputation = { FACTION_TWW_BILGEWATER_CARTEL, REVERED },	-- Bilgewater Cartel Revered
						groups = { i(235258) },	-- Bilgewater's Trove (CI!) (Blue)
					}),
					q(88872, {	-- Exalted with the Bilgewater Cartel
						minReputation = { FACTION_TWW_BILGEWATER_CARTEL, EXALTED },	-- Bilgewater Cartel Exalted
						groups = { i(235259) },	-- Bilgewater's Trove (CI!) (Epic)
					}),
					q(85806, {	-- Exalted with the Bilgewater Cartel (Paragon)
						minReputation = { FACTION_TWW_BILGEWATER_CARTEL, EXALTED },	-- Bilgewater Cartel Exalted
						isRepeatable = true,
						groups = {
							i(237132, {	-- Bilgewater Trove (Paragon)
								i(234741),	-- Miscellaneous Mechanica
								i(229957),	-- Bilgewater Bombardier (MOUNT!)
							}),
						},
					}),
				})),
			}),
			header(HEADERS.Faction, FACTION_TWW_BLACKWATER_CARTEL, {
				faction(FACTION_TWW_BLACKWATER_CARTEL),	-- Blackwater Cartel
				n(231405, {	-- Boatswain Hardee <Blackwater Quartermaster>
					coord = { 63.4, 16.7, UNDERMINE },
					groups = bubbleDownClassicRep(FACTION_TWW_BLACKWATER_CARTEL, {
						{	-- Neutral
							i(284630, {	-- Goblins & Grummles Dice Set (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 100 } },
								timeline = { ADDED_12_1_7 },
							}),
							i(284632, {	-- Goblins & Grummles Four-Sided Die (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 100 } },
								timeline = { ADDED_12_1_7 },
							}),
						}, {	-- Friendly
							i(236763, {	-- Finder's Fee
								sourceAchievement = 41627,	-- C.H.E.T.T.ing it Twice
								cost = { { "i", 235053, 1 } },	-- 1x Completed C.H.E.T.T. List
							}),
						}, {	-- Honored
							i(236671, { cost = { { "c", RESONANCE_CRYSTALS, 975 } } }),	-- The Buzzer (MM!)
							i(235671, { cost = { { "c", RESONANCE_CRYSTALS, 5000 } } }),	-- Blackwater Cartel Banner (TOY!)
							i(255642, {	-- Undermine Alleyway Sconce (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 475 } },
								timeline = { ADDED_11_2_7 },
							}),
						}, {	-- Revered
							i(232839, { cost = { { "c", RESONANCE_CRYSTALS, 6500 } } }),	-- Wavebreaker Mechasaur (PET!)
							i(235801, { cost = { { "c", RESONANCE_CRYSTALS, 5000 } } }),	-- Personal Fishing Barge (TOY!)
							i(248758, {	-- Relaxing Goblin Beach Chair with Cup Gripper (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 900 } },
								timeline = { ADDED_11_2_7 },
							}),
						}, {	-- Exalted
							i(229948, { cost = { { "c", RESONANCE_CRYSTALS, 8125 } } }),	-- Blackwater Shredder Deluxe Mk 2 (MOUNT!)
							i(231528, { cost = { { "c", RESONANCE_CRYSTALS, 1625 } } }),	-- Blackwater Undermine Tabard (COSMETIC!)
							i(235390, { cost = { { "c", RESONANCE_CRYSTALS, 1350 } } }),	-- Paint: Body Roll Blue (MM!)
						},
					}),
				}),
				n(QUESTS, sharedData({
					qg = 231405,	-- Boatswain Hardee <Blackwater Quartermaster>
					coord = { 63.2, 17.2, UNDERMINE },
				}, {
					q(88876, {	-- Honored with the Blackwater Cartel
						minReputation = { FACTION_TWW_BLACKWATER_CARTEL, HONORED },	-- Blackwater Cartel Honored
						groups = { i(234744) },	-- Blackwater's Trove (CI!) (Green)
					}),
					q(88877, {	-- Revered with the Blackwater Cartel
						minReputation = { FACTION_TWW_BLACKWATER_CARTEL, REVERED },	-- Blackwater Cartel Revered
						groups = { i(235260) },	-- Blackwater's Trove (CI!) (Blue)
					}),
					q(88878, {	-- Exalted with the Blackwater Cartel
						minReputation = { FACTION_TWW_BLACKWATER_CARTEL, EXALTED },	-- Blackwater Cartel Exalted
						groups = { i(235261) },	-- Blackwater's Trove (CI!) (Purple)
					}),
					q(85807, {	-- Exalted with the Blackwater Cartel (Paragon)
						minReputation = { FACTION_TWW_BLACKWATER_CARTEL, EXALTED },	-- Blackwater Cartel Exalted
						isRepeatable = true,
						groups = {
							i(237135, {	-- Blackwater's Trove (Paragon)
								i(234741),	-- Miscellaneous Mechanica
								i(229937),	-- Blackwater Bonecrusher (MOUNT!)
							}),
						},
					}),
				})),
			}),
			header(HEADERS.Faction, FACTION_TWW_STEAMWHEEDLE_CARTEL, {
				faction(FACTION_TWW_STEAMWHEEDLE_CARTEL),	-- Steamwheedle Cartel
				n(231408, {	-- Lab Assistant Laszly <Steamwheedle Quartermaster>
					coord = { 27.5, 72.8, UNDERMINE },
					groups = bubbleDownClassicRep(FACTION_TWW_STEAMWHEEDLE_CARTEL, {
						{	-- Neutral
							i(284628, {	-- Gathering Goblins Game Deck (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 150 } },
								timeline = { ADDED_12_1_7 },
							}),
							i(284626, {	-- Gathering Goblins Game Spread (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 150 } },
								timeline = { ADDED_12_1_7 },
							}),
						}, {	-- Friendly
							i(236689, {	-- Finder's Fee
								sourceAchievement = 41627,	-- C.H.E.T.T.ing it Twice
								cost = { { "i", 235053, 1 } },	-- Completed C.H.E.T.T. List
							}),
							i(245321, {	-- Rust-Plated Storage Barrel (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 400 } },
								timeline = { ADDED_11_2_7 },
							}),
						}, {	-- Honored
							i(236670, { cost = { { "c", RESONANCE_CRYSTALS, 975 } } }),	-- Maniacal Melodies (MM!)
							i(235669, { cost = { { "c", RESONANCE_CRYSTALS, 5000 } } }),	-- Steamwheedle Cartel Banner (TOY!)
							i(255641, {	-- Undermine Mechanic's Hanging Lamp (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 500 } },
								timeline = { ADDED_11_2_7 },
							}),
						}, {	-- Revered
							i(232853, { cost = { { "c", RESONANCE_CRYSTALS, 6500 } } }),	-- Eepy (PET!)
							i(226373, { cost = { { "c", RESONANCE_CRYSTALS, 5000 } } }),	-- Everlasting Noggenfogger Elixir (TOY!)
						}, {	-- Exalted
							i(229956, { cost = { { "c", RESONANCE_CRYSTALS, 11375 } } }),	-- Mean Green Flying Machine (MOUNT!)
							i(231527, { cost = { { "c", RESONANCE_CRYSTALS, 1625 } } }),	-- Steamwheedle Undermine Tabard (COSMETIC!)
							i(235389, { cost = { { "c", RESONANCE_CRYSTALS, 1350 } } }),	-- Paint: Goblin Green (MM!)
						},
					}),
				}),
				n(QUESTS, sharedData({
					qg = 231408,	-- Lab Assistant Laszly <Steamwheedle Quartermaster>
					coord = { 27.6, 72.8, UNDERMINE },
				}, {
					q(88873, {	-- Honored with the Steamwheedle Cartel
						minReputation = { FACTION_TWW_STEAMWHEEDLE_CARTEL, HONORED },	-- Steamwheedle Cartel Honored
						groups = { i(235262) },	-- Steamwheedle's Trove (CI!) (Green)
					}),
					q(88874, {	-- Revered with the Steamwheedle Cartel
						minReputation = { FACTION_TWW_STEAMWHEEDLE_CARTEL, REVERED },	-- Steamwheedle Cartel Revered
						groups = { i(234743) },	-- Steamwheedle's Trove (CI!) (Blue)
					}),
					q(88875, {	-- Exalted with the Steamwheedle Cartel
						minReputation = { FACTION_TWW_STEAMWHEEDLE_CARTEL, EXALTED },	-- Steamwheedle Cartel Exalted
						groups = { i(235263) },	-- Steamwheedle's Trove (CI!) (Purple)
					}),
					q(85809, {	-- Exalted with the Steamwheedle Cartel (Paragon)
						minReputation = { FACTION_TWW_STEAMWHEEDLE_CARTEL, EXALTED },	-- Steamwheedle Cartel Exalted
						isRepeatable = true,
						groups = {
							i(237134, {	-- Steamwheedle Trove (Paragon)
								i(234741),	-- Miscellaneous Mechanica
								i(229943),	-- Steamwheedle Supplier (MOUNT!)
							}),
						},
					}),
				})),
			}),
			header(HEADERS.Faction, FACTION_TWW_VENTURE_CO, {
				faction(FACTION_TWW_VENTURE_CO),	-- Venture Co
				n(231407, {	-- Shredz the Scrapper <Venture Quartermaster>
					coord = { 53.3, 72.7, UNDERMINE },
					groups = bubbleDownClassicRep(FACTION_TWW_VENTURE_CO, {
						{	-- Neutral
							i(284634, {	-- Empty Cartel Supply Bin (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 150 } },
								timeline = { ADDED_12_1_7 },
							}),
						}, {	-- Friendly
							i(236765, {	-- Finder's Fee
								sourceAchievement = 41627,	-- C.H.E.T.T.ing it Twice
								cost = { { "i", 235053, 1 } },	-- Completed C.H.E.T.T. List
							}),
						}, {	-- Honored
							i(236669, { cost = { { "c", RESONANCE_CRYSTALS, 975 } } }),	-- The Whole Brass Band (MM!)
							i(235672, { cost = { { "c", RESONANCE_CRYSTALS, 5000 } } }),	-- Venture Co. Banner (TOY!)
							i(245311, {	-- Undermine Wall Shelf (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 600 } },
								timeline = { ADDED_11_2_7 },
							}),
						}, {	-- Revered
							i(232851, { cost = { { "c", RESONANCE_CRYSTALS, 6500 } } }),	-- Rocketfist (PET!)
							i(235799, { cost = { { "c", RESONANCE_CRYSTALS, 5000 } } }),	-- Throwin' Sawblade (TOY!)
							i(255647, {	-- Spring-Powered Pointer (DECOR!)
								cost = { { "c", RESONANCE_CRYSTALS, 650 } },
								timeline = { ADDED_11_2_7 },
							}),
						}, {	-- Exalted
							i(229946, { cost = { { "c", RESONANCE_CRYSTALS, 11375 } } }),	-- Ochre Delivery Rocket (MOUNT!)
							i(231542, { cost = { { "c", RESONANCE_CRYSTALS, 1625 } } }),	-- Venture Co. Undermine Tabard (COSMETIC!)
							i(235391, { cost = { { "c", RESONANCE_CRYSTALS, 1350 } } }),	-- Paint: Yellow Cake Yellow (MM!)
						},
					}),
				}),
				n(QUESTS, sharedData({
					qg = 231407,	-- Shredz the Scrapper <Venture Quartermaster>
					coord = { 53.2, 72.6, UNDERMINE },
				}, {
					q(88879, {	-- Honored with the Venture Co
						minReputation = { FACTION_TWW_VENTURE_CO, HONORED },	-- Venture Co Honored
						groups = { i(234746) },	-- Venture Co.'s Trove (CI!) (Green)
					}),
					q(88880, {	-- Revered with the Venture Co
						minReputation = { FACTION_TWW_VENTURE_CO, REVERED },	-- Venture Co Revered
						groups = { i(235264) },	-- Venture Co.'s Trove (CI!) (Blue)
					}),
					q(88881, {	-- Exalted with the Venture Co
						minReputation = { FACTION_TWW_VENTURE_CO, EXALTED },	-- Venture Co Exalted
						groups = { i(235265) },	-- Venture Co.'s Trove (CI!) (Purple)
					}),
					q(85810, {	-- Exalted with the Venture Co (Paragon)
						minReputation = { FACTION_TWW_VENTURE_CO, EXALTED },	-- Venture Co Exalted
						isRepeatable = true,
						groups = {
							i(237133, {	-- Venture Co Trove (Paragon)
								i(234741),	-- Miscellaneous Mechanica
								i(229951),	-- Venture Co-ordinator (MOUNT!)
							}),
						},
					}),
				})),
			}),
		}),
	},
});
