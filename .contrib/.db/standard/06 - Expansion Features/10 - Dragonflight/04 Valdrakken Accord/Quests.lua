-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_VALDRAKKEN_ACCORD, {
		n(RENOWN, {
			n(QUESTS, bubbleDownRep(FACTION_VALDRAKKEN_ACCORD, {
				{		-- RENOWN 1 --
					q(72406, {	-- Orientation: Valdrakken
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
					}),
				}, {	-- RENOWN 2 --
					q(70839, {	-- The Search for Titan Relics
						provider = { "n", 195768 },	-- Sorotis
						coord = { 26.0, 40.0, VALDRAKKEN },
						groups = {
							sp(388303),	-- Titan Relics
						},
					}),
					q(72282, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198868),	-- Small Valdrakken Accord Supply Pack
						},
					}),
					------ BoP Titan Relic ------
					q(70840, {	-- A Titan Relic
						provider = { "n", 195768 },	-- Sorotis
						coord = { 26.0, 40.0, VALDRAKKEN },
						maxReputation = { FACTION_VALDRAKKEN_ACCORD, 30 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Titan Relic
								cost = {{ "i", 199906, 1 }},	-- Titan Relic
							}),
						},
					}),
					q(70841, {	-- More Titan Relics
						provider = { "n", 195768 },	-- Sorotis
						coord = { 26.0, 40.0, VALDRAKKEN },
						maxReputation = { FACTION_VALDRAKKEN_ACCORD, 30 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/5 Titan Relic
								cost = {{ "i", 199906, 5 }},	-- 5x Titan Relic
							}),
						},
					}),
					------ BoA Titan Relic ------
					q(71042, {	-- A Titan Relic
						provider = { "n", 195768 },	-- Sorotis
						coord = { 26.0, 40.0, VALDRAKKEN },
						maxReputation = { FACTION_VALDRAKKEN_ACCORD, 30 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Titan Relic
								cost = {{ "i", 200450, 1 }},	-- Titan Relic
							}),
						},
					}),
					q(71043, {	-- More Titan Relics
						provider = { "n", 195768 },	-- Sorotis
						coord = { 26.0, 40.0, VALDRAKKEN },
						maxReputation = { FACTION_VALDRAKKEN_ACCORD, 30 },
						repeatable = true,
						groups = {
							objective(1, {	-- 0/5 Titan Relic
								cost = {{ "i", 200450, 5 }},	-- 5x Titan Relic
							}),
						},
					}),
				}, {	-- RENOWN 3 --
					q(70880, {	-- To Cook With Finery
						provider = { "n", 185556 },	-- Erugosa
						coord = { 46.5, 46.2, VALDRAKKEN },
						groups = {
							i(199648),	-- Dragon Dinner Fork
							i(200750),	-- Dragon Dinner Knife
							i(199649),	-- Dragon Tea Set (TOY!)
							i(248655, {	-- Elegant Dracthyr's Tea Set (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
							i(200753),	-- Simple Gold Dragon Goblet
							i(200751),	-- Simple Silver Dragon Goblet
						},
					}),
					q(72669, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198868),	-- Small Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 4 --
					q(70882, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						-- timeline = { REMOVED_11_0_0 },	-- This one was not removed probably
						groups = {
							i(198868, {	-- Small Valdrakken Accord Supply Pack
								timeline = { ADDED_10_0_2_LAUNCH, REMOVED_11_0_0 },
							}),
							i(215359, {	-- Very Large Valdrakken Accord Supply Pack
								timeline = { ADDED_11_0_0 },
							}),
						},
					}),
				}, {	-- RENOWN 5 --
					q(71210, {	-- To Dragonbane Keep!
						-- #if BEFORE 10.2.6
						description = "Spawns Anywhere on Dragon Isles.",
						-- #endif
						provider = { "n", 197478 },	-- Herald Flaps <Valdrakken Messenger>
						-- #if AFTER 10.2.6
						coord = { 45.4, 55.2, VALDRAKKEN },
						-- #endif
						maps = {
							-- #if AFTER 10.2.6
							THE_WAKING_SHORES,
							-- #else
							THE_WAKING_SHORES, OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS, VALDRAKKEN,
							-- #endif
						},
					}),
					q(72671, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198868),	-- Small Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 6 --
					q(70883, {	-- A Hand In Cultivation
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						lockCriteria = {5,
							"sourceID", 182169,	-- Dragon Garden Fork
							"sourceID", 182173,	-- Dragon Garden Hand Shovel
							"sourceID", 182171,	-- Dragon Garden Hoe
							"sourceID", 182172,	-- Dragon Garden Rake
							"sourceID", 182174,	-- Dragon Garden Shovel
						},
						groups = {
							i(199647),	-- Dragon Garden Fork
							i(199653),	-- Dragon Garden Hand Shovel
							i(199651),	-- Dragon Garden Hoe
							i(199652),	-- Dragon Garden Rake
							i(199654),	-- Dragon Garden Shovel
						},
					}),
					q(72672, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198868),	-- Small Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 7 --
					q(71227, {	-- Aerial Challenges
						-- #if BEFORE 10.2.6
						description = "Spawns Anywhere on Dragon Isles.",
						-- #endif
						provider = { "n", 197478 },	-- Herald Flaps <Valdrakken Messenger>
						-- #if AFTER 10.2.6
						coord = { 45.4, 55.2, VALDRAKKEN },
						-- #endif
						maps = {
							-- #if AFTER 10.2.6
							THE_WAKING_SHORES, OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS,
							-- #else
							THE_WAKING_SHORES, OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS, VALDRAKKEN,
							-- #endif
						},
					}),
					q(72673, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198868),	-- Small Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 8 --
					q(70885, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						-- timeline = { REMOVED_11_0_0 },	-- This one was not removed probably
						groups = {
							i(198868, {	-- Small Valdrakken Accord Supply Pack
								timeline = { ADDED_10_0_2_LAUNCH, REMOVED_11_0_0 },
							}),
							i(215359, {	-- Very Large Valdrakken Accord Supply Pack
								timeline = { ADDED_11_0_0 },
							}),
						},
					}),
				}, {	-- RENOWN 9 --
					q(70887, {	-- Feeling Freedom
						provider = { "n", 185561 },	-- Kaestrasz
						coord = { 46.8, 78.8, VALDRAKKEN },
						lockCriteria = {4,
							"questID", 69215,	-- Cliffside Wylderdrake: Dark Skin Variation (MM!)
							"questID", 69203,	-- Cliffside Wylderdrake: Plated Brow (MM!)
							"questID", 69172,	-- Cliffside Wylderdrake: Spiked Cheek (MM!)
							"questID", 69177,	-- Cliffside Wylderdrake: Split Head Horns (MM!)
						},
						groups = {
							i(197015, {	-- Cliffside Wylderdrake: Dark Skin Variation (MM!)
								timeline = { ADDED_10_0_7 },
							}),
							i(196972),	-- Cliffside Wylderdrake: Plated Brow (MM!)
							i(197003),	-- Cliffside Wylderdrake: Spiked Cheek (MM!)
							i(196977),	-- Cliffside Wylderdrake: Split Head Horns (MM!)
						},
					}),
					q(72682, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198868),	-- Small Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 10 --
					q(70888, {	-- Rubbing Shoulders With The Best
						provider = { "n", 195770 },	-- Armorsmith Terisk
						coord = { 36.0, 49.7, VALDRAKKEN },
						groups = {
							i(199655),	-- Black Dragonspawn Shoulderpads
							i(199656),	-- Blue Dragonspawn Shoulderpads
							i(199657),	-- Bronze Dragonspawn Shoulderpads
							i(199658),	-- Green Dragonspawn Shoulderpads
							i(199659),	-- Red Dragonspawn Shoulderpads
						},
					}),
					q(72685, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198868),	-- Small Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 11 --
					q(72687, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 72688 },	-- Renown Supplies [Renown 12]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198868),	-- Small Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 12 --
					q(68794, {	-- Ally of Dragons
						-- #if BEFORE 10.2.6
						description = "Spawns Anywhere on Dragon Isles.",
						-- #endif
						provider = { "n", 197478 },	-- Herald Flaps <Valdrakken Messenger>
						-- #if AFTER 10.2.6
						coord = { 45.4, 55.2, VALDRAKKEN },
						-- #else
						maps = { THE_WAKING_SHORES, OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS, VALDRAKKEN },
						-- #endif
					}),
					header(HEADERS.Quest, 67074, {	-- The Gift of Silver
						icon = 134319,
						groups = {
							q(67074, {	-- The Gift of Silver
								sourceQuests = { 68794 },	-- Ally of Dragons
								provider = { "n", 187678 },	-- Alexstrasza the Life-Binder
								coord = { 58.5, 35.7, VALDRAKKEN },
								groups = {
									objective(3, {	-- 0/1 Collect the Silver Scale
										provider = { "o", 378281 },	-- Silver Scale
										coord = { 59.2, 37.3, VALDRAKKEN },
									}),
									objective(4, {	-- 0/1 Silver Scale
										provider = { "i", 197845 },	-- Silver Scale
									}),
								},
							}),
							q(70703, {	-- The Legacy of Tyrhold
								sourceQuests = { 67074 },	-- The Gift of Silver
								provider = { "n", 187678 },	-- Alexstrasza the Life-Binder
								coord = { 58.5, 35.7, VALDRAKKEN },
								groups = {
									objective(3, {	-- 0/1 Place the Silver Scale
										provider = { "o", 379032 },	-- Silver Scale
										coord = { 58.1, 58.8, THALDRASZUS },
									}),
									objective(4, {	-- 0/1 Activate Tyrhold device
										provider = { "o", 378286 },	-- Tyrhold Console
										coord = { 58.1, 58.7, THALDRASZUS },
									}),
									objective(5, {	-- 0/1 Silver Scale
										provider = { "i", 197845 },	-- Silver Scale
									}),
								},
							}),
							q(67075, {	-- The Magic Within
								sourceQuests = { 70703 },	-- The Legacy of Tyrhold
								provider = { "n", 192480 },	-- Watcher Koranos
								coord = { 58.2, 58.8, THALDRASZUS },
								groups = {
									objective(1, {	-- 0/6 Find hidden magic
										provider = { "o", 377962 },	-- Tyrhold Console
										coord = { 57.8, 55.6, THALDRASZUS },
									}),
									objective(2, {	-- 0/1 Place the Silver Scale
										provider = { "o", 378900 },	-- Silver Scale
										coord = { 58.1, 58.7, THALDRASZUS },
									}),
									objective(3, {	-- 0/1 Tyrhold Conduit
										provider = { "i", 198355 },	-- Tyrhold Conduit
									}),
								}
							}),
							q(67076, {	-- A Spark of Discovery
								sourceQuests = { 67075 },	-- The Magic Within
								provider = { "n", 192480 },	-- Watcher Koranos
								coord = { 58.2, 58.8, THALDRASZUS },
							}),
							q(67077, {	-- Memories of the Past
								sourceQuests = { 67076 },	-- A Spark of Discovery
								provider = { "n", 192573 },	-- Alexstrasza the Life-Binder
								coord = { 62.1, 59.3, THALDRASZUS },
							}),
							q(67078, {	-- Parting Instructions
								sourceQuests = { 67077 },	-- Memories of the Past
								provider = { "n", 192496 },	-- Keeper Tyr
								coord = { 62.2, 59.2, THALDRASZUS },
								groups = {
									objective(1, {	-- 0/1 Place the Silver Scale
										provider = { "o", 378449 },	-- Silver Scale
										coord = { 60.5, 58.7, THALDRASZUS },
									}),
									objective(2, {	-- 0/1 Activate the Forge
										provider = { "o", 378450 },	-- Forge Console
										coord = { 60.5, 58.7, THALDRASZUS },
									}),
								},
							}),
							q(67079, {	-- Hard Lock Life
								sourceQuests = { 67078 },	-- Parting Instructions
								provider = { "n", 192480 },	-- Watcher Koranos
								coord = { 60.4, 58.9, THALDRASZUS },
								groups = {
									objective(1, {	-- 0/1 Primary Security Disc
										provider = { "i", 197862 },	-- Primary Security Disc
										coord = { 57.8, 53.6, THALDRASZUS },
										cr = 192718,	-- Maiden of Diligence
									}),
									objective(2, {	-- 0/1 Secondary Security Disc
										provider = { "i", 197863 },	-- Secondary Security Disc
										coord = { 57.6, 63.6, THALDRASZUS },
										cr = 192720,	-- Maiden of Patience
									}),
									objective(3, {	-- 0/1 Tyrhold Conduit
										provider = { "i", 198355 },	-- Tyrhold Conduit
									}),
								}
							}),
							q(67081, {	-- Halls of Infusion: An Infusion of Materials
								sourceQuests = { 67079 },	-- Hard Lock Life
								provider = { "n", 192496 },	-- Keeper Tyr
								coord = { 60.5, 58.6, THALDRASZUS },
								maps = { 2082, 2083 },	-- Halls of Infusion
								groups = {
									objective(1, {	-- 0/10 Ancient Titansteel Ingot
										provider = { "i", 198038 },	-- Ancient Titansteel Ingot
										cr = 189719,	-- Watcher Irideus
									}),
									objective(2, {	-- 0/1 Defeat the Primal Tsunami
										provider = { "n", 189729 },	-- Primal Tsunami
									}),
								},
							}),
							q(67084, {	-- The Silver Purpose
								sourceQuests = { 67081 },	-- An Infusion of Materials
								provider = { "n", 192496 },	-- Keeper Tyr
								coord = { 60.5, 58.6, THALDRASZUS },
								groups = {
									objective(1, {	-- 0/1 Place the Ingots
										provider = { "o", 378706 },	-- Ancient Titansteel Ingots
										coord = { 60.7, 58.7, THALDRASZUS },
									}),
									objective(2, {	-- 0/2 Activate the secondary consoles
										provider = { "o", 378420 },	-- Forge Console
										coord = { 60.6, 58.5, THALDRASZUS },
									}),
									i(201781),	-- Memory of Tyr
								},
							}),
						},
					}),
					header(HEADERS.Quest, 72440, {	-- Silver Mettle
						icon = 4638415,
						timeline = { ADDED_10_1_0 },
						groups = {
							q(72440, {	-- Silver Mettle
								sourceQuests = { 67084 },	-- The Silver Purpose
								provider = { "n", 198941 },	-- Nozdormu
								coord = { 60.4, 58.8, THALDRASZUS },
								groups = {
									objective(2, {	-- 0/1 Use the portal to the tomb of Tyr
										provider = { "o", 386485 },	-- Portal to Tomb of Tyr
										coord = { 60.4, 58.8, THALDRASZUS },
									}),
								},
							}),
							q(72441, {	-- Breaching the Tomb
								sourceQuests = { 72440 },	-- Silver Mettle
								provider = { "n", 198947 },	-- Travard
								coord = { 39.2, 41.2, 20 },	-- Keeper's Rest
								groups = {
									objective(1, {	-- 0/1 Broken Orb Inspected
										provider = { "o", 384844 },	-- Broken Titan Orb
									}),
									objective(2, {	-- 0/1 Titan Orb Activated
										provider = { "o", 386413 },	-- Titan Orb
									}),
								},
							}),
							q(72442, {	-- The Remains of Tyr
								sourceQuests = { 72441 },	-- Breaching the Tomb
								provider = { "n", 199114 },	-- Watcher Koranos
								coord = { 38.0, 54.9, 20 },	-- Keeper's Rest
								groups = {
									objective(1, {	-- 0/100% Protect Koranos
										providers = {
											{ "n", 198946 },	-- Silver Golem
											{ "n", 202074 },	-- Silver Golem
											{ "n", 202072 },	-- Silver Golem
											{ "n", 202075 },	-- Silver Golem
											{ "n", 198951 },	-- Titan Knowledge Matrix
										},
									}),
								},
							}),
							q(72526, {	-- Keeper's Rest
								sourceQuests = { 72442 },	-- The Remains of Tyr
								provider = { "n", 199114 },	-- Watcher Koranos
								coord = { 38.0, 54.9, 20 },	-- Keeper's Rest
							}),
							q(72443, {	-- Tyr's Fall
								sourceQuests = { 72526 },	-- Keeper's Rest
								provider = { "n", 200078 },	-- Watcher Koranos
								coord = { 42.1, 85.7, 20 },	-- Keeper's Rest
								maps = 2146,	-- The Eastern Glades
								groups = {
									i(204474),	-- Silver Scale (QI!)
								},
							}),
							q(72444, {	-- A Sliver of Silver
								sourceQuests = { 72443 },	-- Tyr's Fall
								provider = { "n", 200078 },	-- Watcher Koranos
								coord = { 42.1, 85.7, 20 },	-- Keeper's Rest
								groups = {
									i(204686),	-- Titan Containment Device (TOY!)
								},
							}),
						},
					}),
					header(HEADERS.Quest, 75632, {	-- A Dislocated Disc
						icon = 5172995,
						timeline = { ADDED_10_1_7 },
						groups = {
							q(75632, {	-- A Dislocated Disc
								sourceQuests = { 72444 },	-- A Sliver of Silver
								provider = { "n", 187669 },	-- Nozdormu
								coord = { 60.8, 39.2, VALDRAKKEN },
							}),
							q(75633, {	-- We Have the Technology
								sourceQuests = { 75632 },	-- A Dislocated Disc
								provider = { "n", 204574 },	-- Eternus
								coord = { 60.4, 58.9, THALDRASZUS },
							}),
							q(75634, {	-- Reforging the Tyr`s Guard
								sourceQuests = { 75633 },	-- We Have the Technology
								provider = { "n", 204577 },	-- Travard
								coord = { 60.4, 58.9, THALDRASZUS },
							}),
							q(76171, {	-- Walking the Path of Tyr
								sourceQuests = { 75634 },	-- Reforging the Tyr`s Guard
								provider = { "n", 206221 },	-- Travard
								coord = { 17.5, 31.5, THE_AZURE_SPAN },
								groups = {
									objective(6, {	-- 0/1 Tyr's Guard Equipment
										provider = { "i", 206476 },	-- Tyr's Guard Equipment
									}),
									i(208198),	-- Tyr's Guard Bulwark
								},
							}),
							q(75950, {	-- An Exemplar of Order: Hadwin
								sourceQuests = { 76171 },	-- Walking the Path of Tyr
								provider = { "n", 204590 },	-- Hadwin
								coord = { 17.6, 31.4, THE_AZURE_SPAN },
								groups = {
									objective(2, {	-- 0/1 Rotpaw slain
										provider = { "n", 205995 },	-- Decaymonger Rotpaw
										coord = { 17.4, 38.8, THE_AZURE_SPAN },
									}),
								},
							}),
							q(75952, {	-- An Exemplar of Order: Nolaki
								sourceQuests = { 76171 },	-- Walking the Path of Tyr
								provider = { "n", 204592 },	-- Nolaki
								coord = { 17.5, 31.4, THE_AZURE_SPAN },
							}),
							q(75951, {	-- An Exemplar of Order: Talthis
								sourceQuests = { 76171 },	-- Walking the Path of Tyr
								provider = { "n", 204593 },	-- Talthis
								coord = { 17.5, 31.4, THE_AZURE_SPAN },
								groups = {
									objective(1, {	-- 0/5 Recovered Tuskarr Relic
										providers = {
											{ "i", 206204 },	-- Recovered Tuskarr Relic
											{ "o", 403464 },	-- Abandoned Tuskarr Relic
										},
										coords = {
											{ 18.3, 35.3, THE_AZURE_SPAN },
											{ 18.4, 36.3, THE_AZURE_SPAN },
										},
									}),
									objective(2, {	-- 0/1 Return the Tuskarr Relics to Talthis
										provider = { "o", 403464 },	-- Abandoned Tuskarr Relic
										coord = { 18.3, 35.3, THE_AZURE_SPAN },
									}),
								},
							}),
							q(75953, {	-- An Exemplar of Order: Valunei
								sourceQuests = { 76171 },	-- Walking the Path of Tyr
								provider = { "n", 204591 },	-- Valunei
								coord = { 17.6, 31.3, THE_AZURE_SPAN },
							}),
							q(75635, {	-- For Tyr!
								sourceQuests = {
									75950,	-- An Exemplar of Order: Hadwin
									75952,	-- An Exemplar of Order: Nolaki
									75951,	-- An Exemplar of Order: Talthis
									75953,	-- An Exemplar of Order: Valunei
								},
								qgs = {
									-- #if AFTER 12.1.7
									204602,	-- Travard
									-- #endif
									206221,	-- Travard
								},
								coords = {
									-- #if AFTER 12.1.7
									{ 59.8, 58.7, THALDRASZUS },
									-- #endif
									{ 17.6, 31.5, THE_AZURE_SPAN },
								},
							}),
							q(76176, {	-- First Steps
								sourceQuests = { 75635 },	-- For Tyr!
								provider = { "n", 208968 },	-- Travard
								coord = { 59.9, 58.7, THALDRASZUS },
							}),
							q(75636, {	-- Tyrangulation
								sourceQuests = { 76176 },	-- First Steps
								provider = { "n", 204667 },	-- Eternus
								coord = { 60.3, 58.8, THALDRASZUS },
								maps = { THE_STORM_PEAKS },
								groups = {
									objective(2, {	-- 0/100% Protect Travard
										providers = {
											{ "n", 206037 },	-- Winterskorn Vrykul
											{ "n", 206058 },	-- Clockwork Sapper
											{ "n", 206059 },	-- Stormforged Tactician
											{ "n", 206060 },	-- Titanium Vanguard
										},
										coord = { 53.4, 42.2, THE_STORM_PEAKS },
									}),
								},
							}),
							q(75637, {	-- The Final Beacon
								sourceQuests = { 75636 },	-- Tyrangulation
								provider = { "n", 206682 },	-- Travard
								coord = { 60.3, 58.7, THALDRASZUS },
								maps = { 2228 },	-- The Black Empire
								groups = {
									objective(4, {	-- 0/1 Deceiver Hr'qoth slain
										provider = { "n", 206784 },	-- Deceiver Hr'qoth
									}),
									objective(5, {	-- 0/100% Protect the Beacon
										providers = {
											{ "n", 204670 },	-- Monstrous Behemoth
											{ "n", 204669 },	-- Umbral Seer
											{ "n", 204671 },	-- Leeching Parasite
										},
									}),
								},
							}),
							q(75638, {	-- Dislocated Disc Located
								sourceQuests = { 75637 },	-- The Final Beacon
								provider = { "n", 204605 },	-- Travard
								coord = { 60.4, 58.9, THALDRASZUS },
								groups = {
									objective(1, {	-- 0/1 Speak with Travard
										provider = { "n", 204605 },	-- Travard <Tyr's Guard>
										coord = { 60.4, 58.8, THALDRASZUS },
									}),
									objective(2, {	-- 0/1 Speak with Nolaki
										provider = { "n", 204607 },	-- Nolaki <Tyr's Guard>
										coord = { 60.4, 58.8, THALDRASZUS },
									}),
									objective(3, {	-- 0/1 Speak with Talthis
										provider = { "n", 204606 },	-- Talthis <Tyr's Guard>
										coord = { 60.4, 59.0, THALDRASZUS },
									}),
									objective(4, {	-- 0/1 Speak with Hadwin
										provider = { "n", 204609 },	-- Hadwin <Tyr's Guard>
										coord = { 60.4, 59.0, THALDRASZUS },
									}),
									objective(5, {	-- 0/1 Speak with Valunei
										provider = { "n", 204608 },	-- Valunei <Tyr's Guard>
										coord = { 60.2, 58.8, THALDRASZUS },
									}),
									i(208200),	-- Dragon Isles Drakes: Gilded Armor (MM!)
								},
							}),
						},
					}),
					header(HEADERS.Quest, 77339, {	-- Data Recovery
						icon = 5245774,
						timeline = { ADDED_10_2_0 },
						groups = {
							q(77339, {	-- Data Recovery
								sourceQuests = { 75638 },	-- Dislocated Disc Located
								provider = { "n", 208703 },	-- Valunei
								coord = { 53.8, 61.0, VALDRAKKEN },
							}),
							q(77377, {	-- To Tyrhold! For Tyr!
								sourceQuests = { 77339 },	-- Data Recovery
								provider = { "n", 208701 },	-- Travard
								coord = { 60.6, 63.6, THALDRASZUS },
							}),
							q(77340, {	-- Infiltrating the Nighthold
								sourceQuests = { 77377 },	-- To Tyrhold! For Tyr!
								provider = { "n", 208832 },	-- Eternus
								coord = { 60.4, 59.0, THALDRASZUS },
								maps = {
									2221,	-- The Nighthold (Scenario)
									2220,	-- The Nighthold (Scenario)
								},
								groups = {
									o(410786, {	-- Alydrus' Research Notes
										questID = 78395,
										lockCriteria = {1,"questID",77340},	-- Infiltrating the Nighthold
										groups = {
											i(210255),	-- Alydrus' Research Notes
										},
									}),
								},
							}),
							q(77342, {	-- Disc Delivery
								sourceQuests = { 77340 },	-- Infiltrating the Nighthold'
								provider = { "n", 208834 },	-- Nozdormu
								coord = { 60.4, 58.7, THALDRASZUS },
								groups = {
									objective(1, {	-- 0/1 Disc placed
										provider = { "o", 408047 },	-- Disc of Tyr
										coord = { 60.5, 58.7, THALDRASZUS },
									}),
									i(208798),	-- Recorded Memories of Tyr's Guard (TOY!)
								},
							}),
							q(77343, {	-- A Tyrful Reunion
								sourceQuests = { 77342 },	-- Disc Delivery
								provider = { "n", 208833 },	-- Alexstrasza the Life-Binder
								coord = { 60.4, 58.6, THALDRASZUS },
							}),
							q(77344, {	-- Time to Process
								sourceQuests = { 77343 },	-- A Tyrful Reunion
								provider = { "n", 208800 },	-- Travard
								coord = { 60.4, 58.7, THALDRASZUS },
								groups = {
									i(208550),	-- Dragon Isles Drakes: White Scales (MM!)
									ach(18958, {	-- Of the Tyr's Guard
										title(516),	-- <Name> Of the Tyr's Guard
									}),
									-- #if BEFORE 10.2.5
									n(MAILBOX, {
										i(208826),	-- Letter from Valunei (QS!)
									}),
									-- #endif
								},
							}),
							q(77341, {	-- Logotyrapy
								sourceQuests = { 77344 },	-- Time to Process
								qs = 208826,	-- Letter from Valunei (QS!)
								-- #if AFTER 10.2.5
								provider = { "o", 414068 },	-- Sealed Letter
								coord = { 60.8, 63.6, THALDRASZUS },
								-- #else
								maps = { THALDRASZUS },
								-- #endif
								groups = {
									objective(2, {	-- 0/1 Letter from Valunei
										providers = {
											{ "i", 208826 },	-- Letter from Valunei
											{ "o", 414068 },	-- Sealed Letter
										},
										coord = { 60.8, 63.7, THALDRASZUS },
									}),
									i(208199),	-- Tabard of the Tyr's Guard
								},
							}),
						},
					}),
					q(72688, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						-- timeline = { REMOVED_11_0_0 },	-- This one was not removed probably
						groups = {
							i(198868),	-- Small Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 13 --
					q(70903, {	-- Wielding Titanic Might
						provider = { "n", 195768 },	-- Sorotis
						coord = { 26.1, 40.0, VALDRAKKEN },
						groups = {
							i(199774),	-- Ancient Titan Blunderbuss
							i(199772),	-- Titan Gatekeeper's Shield
							i(199776),	-- Titan Watcher's Broadsword
							i(199775),	-- Titan Watcher's Gladius
							i(199773),	-- Titan Watcher's Scepter
						},
					}),
					q(72694, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198869),	-- Large Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 14 --
					q(70892, {	-- Crafting Your Start
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = ALCHEMY,
						groups = {
							i(201706),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72329, {	-- Crafting Your Start
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = BLACKSMITHING,
						groups = {
							i(201708),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72330, {	-- Crafting Your Start
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = ENGINEERING,
						groups = {
							i(201710),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72331, {	-- Crafting Your Start
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = INSCRIPTION,
						groups = {
							i(201711),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72332, {	-- Crafting Your Start
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = MINING,
						groups = {
							i(201700),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72333, {	-- Crafting Your Start
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = TAILORING,
						groups = {
							i(201715),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72690, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						-- timeline = { REMOVED_11_0_0 },	-- This one was not removed probably
						groups = {
							i(198868, {	-- Small Valdrakken Accord Supply Pack
								timeline = { ADDED_10_0_2_LAUNCH, REMOVED_11_0_0 },
							}),
							i(215359, {	-- Very Large Valdrakken Accord Supply Pack
								timeline = { ADDED_11_0_0 },
							}),
						},
					}),
				}, {	-- RENOWN 15 --
					q(70895, {	-- Soaring in Style
						provider = { "n", 185561 },	-- Kaestrasz
						coord = { 46.8, 78.8, VALDRAKKEN },
						lockCriteria = {6,
							"questID", 69174,	-- Cliffside Wylderdrake: Four-Horned Chin (MM!)
							"questID", 69198,	-- Cliffside Wylderdrake: Hook Horns (MM!)
							"questID", 69209,	-- Cliffside Wylderdrake: Scaled Pattern (MM!)
							"questID", 69220,	-- Cliffside Wylderdrake: Spear Tail (MM!)
							"questID", 69204,	-- Cliffside Wylderdrake: Spiked Legs (MM!)
							"questID", 69189,	-- Cliffside Wylderdrake: White Hair (MM!)
						},
						groups = {
							i(196974, {	-- Cliffside Wylderdrake: Four-Horned Chin (MM!)
								timeline = { ADDED_10_0_7 },
							}),
							i(196998),	-- Cliffside Wylderdrake: Hook Horns (MM!)
							i(197009),	-- Cliffside Wylderdrake: Scaled Pattern (MM!)
							i(197020),	-- Cliffside Wylderdrake: Spear Tail (MM!)
							i(197004, {	-- Cliffside Wylderdrake: Spiked Legs (MM!)
								timeline = { ADDED_10_0_7 },
							}),
							i(196989),	-- Cliffside Wylderdrake: White Hair (MM!)
						},
					}),
					q(72283, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198869),	-- Large Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 16 --
					q(70896, {	-- Waist Not, Want Not
						provider = { "n", 193659 },	-- Provisioner Thom
						coord = { 36.5, 50.6, VALDRAKKEN },
					}),
				}, {	-- RENOWN 17 --
					q(70897, {	-- A Coming of Age
						provider = { "n", 195770 },	-- Armorsmith Terisk
						coord = { 36.0, 49.7, VALDRAKKEN },
						groups = {
							i(199682),	-- Bronze Drakonid Helmet
							i(199681),	-- Cobalt Drakonid Helmet
							i(199684),	-- Crimson Drakonid Helmet
							i(199680),	-- Obsidian Drakonid Helmet
							i(199683),	-- Verdant Drakonid Helmet
						},
					}),
					q(72691, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198869),	-- Large Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 18 --
					q(70901, {	-- A Collection of Creatures
						provider = { "n", 189197 },	-- Groundskeeper Kama
						coord = { 74.6, 63.2, VALDRAKKEN },
						groups = {
							i(199758),	-- Crimson Proto-Whelp (PET!)
							i(199757),	-- Magic Nibbler (PET!)
						},
					}),
					q(72692, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198869),	-- Large Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 19 --
					q(66620, {	-- Emerald Summons
						-- #if BEFORE 10.2.6
						description = "Spawns Anywhere on Dragon Isles.",
						-- #endif
						provider = { "n", 197478 },	-- Herald Flaps <Valdrakken Messenger>
						-- #if AFTER 10.2.6
						coord = { 45.4, 55.2, VALDRAKKEN },
						-- #endif
						maps = {
							-- #if AFTER 10.2.6
							OHNAHRAN_PLAINS,
							-- #else
							THE_WAKING_SHORES, OHNAHRAN_PLAINS, THE_AZURE_SPAN, THALDRASZUS, VALDRAKKEN,
							-- #endif
						},
					}),
					q(66178, {	-- A Day in the Groves
						sourceQuests = { 66620 },	-- Emerald Summons
						provider = { "n", 186955 },	-- Merithra
						coord = { 29.7, 60.0, OHNAHRAN_PLAINS },
					}),
					q(66179, {	-- Seeds for the Future
						sourceQuests = { 66178 },	-- A Day in the Groves
						provider = { "n", 187525 },	-- Merithra
						coord = { 33.2, 51.7, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/12 Garden Seed
								provider = { "i", 192547 },	-- Garden Seed
								crs = {
									187545,	-- Vigorous Lasher
									187546,	-- Sprouting Lasher
									190198,	-- Vigorous Lasher
									194588,	-- Giant Lasher
								},
							}),
							objective(2, {	-- 0/12 Garden Seeds delivered to Sisters
								provider = { "n", 190209 },	-- Sister of the Garden
								coord = { 29.4, 50.8, OHNAHRAN_PLAINS },
							}),
							objective(3, {	-- 0/1 Cormillia found
								provider = { "n", 187483 },	-- Cormillia
								coord = { 29.4, 51.8, OHNAHRAN_PLAINS },
							}),
							i(254335, {	-- Springleaf Swatch
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66180, {	-- Wake the Ancients
						sourceQuests = { 66178 },	-- A Day in the Groves
						provider = { "n", 187525 },	-- Merithra
						coord = { 33.2, 51.7, OHNAHRAN_PLAINS },
						qi = 192555,	-- Borrowed Breath (PQI!)
						groups = {
							objective(1, {	-- 0/1 Quercus woken
								provider = { "n", 187550 },	-- Quercus
								coord = { 30.0, 52.8, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/1 Dalicus woken
								provider = { "n", 187777 },	-- Dalicus
								coord = { 28.6, 51.8, OHNAHRAN_PLAINS },
							}),
							objective(3, {	-- 0/1 Asercus woken
								provider = { "n", 187778 },	-- Asercus
								coord = { 30.0, 50.4, OHNAHRAN_PLAINS },
							}),
							i(257246, {	-- Dreamfriend's Belt
								timeline = { ADDED_11_2_7 },
							}),
							i(257245, {	-- Dreamfriend's Girdle
								timeline = { ADDED_11_2_7 },
							}),
							i(257247, {	-- Dreamfriend's Sash
								timeline = { ADDED_11_2_7 },
							}),
							i(257244, {	-- Dreamfriend's Waistguard
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66182, {	-- Gerithus's Research
						sourceQuests = {
							66179,	-- Seeds for the Future
							66180,	-- Wake the Ancients
						},
						provider = { "n", 187525 },	-- Merithra
						coord = { 33.2, 51.7, OHNAHRAN_PLAINS },
					}),
					q(66183, {	-- Emerald Tears
						sourceQuests = { 66182 },	-- Gerithus's Research
						provider = { "n", 189849 },	-- Gerithus
						coord = { 28.4, 48.6, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/8 Emerald Tear's
								providers = {
									{ "i", 192558 },	-- Emerald Tear (QI!)
									{ "o", 376929 },	-- Emerald Tear
								},
								coords = {
									{ 27.3, 46.3, OHNAHRAN_PLAINS },
									{ 27.8, 45.1, OHNAHRAN_PLAINS },
									{ 27.9, 47.5, OHNAHRAN_PLAINS },
									{ 28.3, 48.6, OHNAHRAN_PLAINS },
									{ 28.9, 47.0, OHNAHRAN_PLAINS },
								},
							}),
							i(257267, {	-- Dreamfriend's Cap
								timeline = { ADDED_11_2_7 },
							}),
							i(257268, {	-- Dreamfriend's Greathelm
								timeline = { ADDED_11_2_7 },
							}),
							i(257266, {	-- Dreamfriend's Helm
								timeline = { ADDED_11_2_7 },
							}),
							i(257265, {	-- Dreamfriend's Hood
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66181, {	-- A Frenzied Defender
						sourceQuests = { 66182 },	-- Gerithus's Research
						provider = { "n", 189850 },	-- Rymek
						coord = { 28.4, 48.7, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Frenzied Grovetalon slain
								provider = { "n", 187507 },	-- Frenzied Grovetalon
								coord = { 27.8, 45.4, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(66184, {	-- Anchors to Life
						sourceQuests = {
							66183,	-- Emerald Tears
							66181,	-- A Frenzied Defender
						},
						provider = { "n", 189849 },	-- Gerithus
						coord = { 28.3, 48.6, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Empower First Anchor
								provider = { "n", 187563 },	-- Infused Anchor
								coord = { 28.2, 48.6, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/1 Empower Second Anchor
								provider = { "n", 187583 },	-- Infused Anchor
								coord = { 28.2, 48.6, OHNAHRAN_PLAINS },
							}),
							objective(3, {	-- 0/1 Empower Third Anchor
								provider = { "n", 187588 },	-- Infused Anchor
								coord = { 28.4, 48.6, OHNAHRAN_PLAINS },
							}),
							objective(4, {	-- 0/1 Wait for Merithra to Arrive
								provider = { "n", 187509 },	-- Merithra
								coord = { 28.4, 48.6, OHNAHRAN_PLAINS },
							}),
							i(257286, {	-- Dream-Touched Choker
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66393, {	-- To Somnikus
						sourceQuests = { 66184 },	-- Anchors to Life
						provider = { "n", 187509 },	-- Merithra
						coord = { 28.3, 48.6, OHNAHRAN_PLAINS },
					}),
					q(66395, {	-- The Chittering Rocks
						sourceQuests = { 66393 },	-- To Somnikus
						provider = { "n", 186469 },	-- Somnikus
						coord = { 21.9, 50.9, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/8 Glacial Tunneler slain
								provider = { "n", 188360 },	-- Glacial Tunneler
								coord = { 22.0, 49.8, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/24 Suspicious Permafrost slain
								provider = { "n", 189870 },	-- Suspicious Permafrost
								coord = { 22.0, 49.8, OHNAHRAN_PLAINS },
							}),
							objective(3, {	-- 0/1 Gerithus Arrives
								provider = { "n", 190457 },	-- Gerithus <Son of the Dream>
								coord = { 20.0, 49.2, OHNAHRAN_PLAINS },
							}),
							i(257287, {	-- Wistful Signet
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66396, {	-- Guarded Appreciation
						sourceQuests = { 66393 },	-- To Somnikus
						provider = { "n", 189857 },	-- Rymek
						coord = { 22.0, 50.8, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/6 Give Rymek's Gift to Emerald Guards
								providers = {
									{ "n", 189941 },	-- Emerald Scaleguard
									{ "n", 194684 },	-- Emerald Warden
								},
								coords = {
									{ 22.0, 50.4, OHNAHRAN_PLAINS },
									{ 22.4, 50.4, OHNAHRAN_PLAINS },
								},
							}),
							i(192744),	-- Rymek's Gift
							i(257291, {	-- Dreamfriend's Gauntlets
								timeline = { ADDED_11_2_7 },
							}),
							i(257292, {	-- Dreamfriend's Gloves
								timeline = { ADDED_11_2_7 },
							}),
							i(257290, {	-- Dreamfriend's Grips
								timeline = { ADDED_11_2_7 },
							}),
							i(257293, {	-- Dreamfriend's Handguards
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66190, {	-- So Close
						sourceQuests = {
							66395,	-- The Chittering Rocks
							66396,	-- Guarded Appreciation
						},
						provider = { "n", 189857 },	-- Rymek
						coord = { 22.0, 50.8, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Speak to Rymek in Ancient Bough
								provider = { "n", 191388 },	-- Rymek
								coord = { 22.0, 50.8, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/1 Ezralor slain
								provider = { "n", 188755 },	-- Ezralor <Herald of Frost>
								coord = { 21.4, 48.8, OHNAHRAN_PLAINS },
							}),
							i(257297, {	-- Dreamfriend's Breeches
								timeline = { ADDED_11_2_7 },
							}),
							i(257295, {	-- Dreamfriend's Leggings
								timeline = { ADDED_11_2_7 },
							}),
							i(257294, {	-- Dreamfriend's Legguards
								timeline = { ADDED_11_2_7 },
							}),
							i(257296, {	-- Dreamfriend's Scales
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66191, {	-- And Yet So Far
						sourceQuests = { 66190 },	-- So Close
						provider = { "n", 187561 },	-- Merithra
						coord = { 22.0, 49.1, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Speak to Merithra
								provider = { "n", 187561 },	-- Merithra
								coord = { 22.0, 49.2, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(66392, {	-- Rallying Nature's Allies
						sourceQuests = { 66191 },	-- And Yet So Far
						provider = { "n", 187561 },	-- Merithra
						coord = { 22.0, 49.2, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Speak to Aronus For a Lift to Shady Sanctuary
								provider = { "n", 188335 },	-- Aronus <Flight to Shady Sanctuary>
								coord = { 22.0, 50.2, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/3 Infused Anchors collected
								provider = { "n", 190626 },	-- Infused Anchor
								coord = { 30.4, 56.8, OHNAHRAN_PLAINS },
							}),
							objective(3, {	-- 0/1 Speak to Koda Steelclaw
								provider = { "n", 188340 },	-- Koda Steelclaw <Archdruid of the Claw>
								coord = { 29.4, 55.8, OHNAHRAN_PLAINS },
							}),
							objective(4, {	-- 0/1 Speak to Scout Tomul
								provider = { "n", 194328 },	-- Scout Tomul
								coord = { 30.0, 58.2, OHNAHRAN_PLAINS },
							}),
							objective(5, {	-- 0/1 Speak to Hamuul Runetotem
								provider = { "n", 188339 },	-- Archdruid Hamuul Runetotem <Cenarion Circle>
								coord = { 28.4, 60.0, OHNAHRAN_PLAINS },
							}),
							i(257299, {	-- Relic of the Somnambulant
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66185, {	-- Across the Weald
						sourceQuests = { 66392 },	-- Rallying Nature's Allies
						provider = { "n", 187594 },	-- Somnikus
						coord = { 28.4, 57.9, OHNAHRAN_PLAINS },
					}),
					q(66186, {	-- The Price
						sourceQuests = { 66185 },	-- Across the Weald
						provider = { "n", 187634 },	-- Ysera
						coord = { 45.8, 60.9, ARDENWEALD },
						groups = {
							objective(1, {	-- 0/1 Speak to Malfurion Stormrage
								provider = { "n", 187636 },	-- Malfurion Stormrage
								coord = { 45.8, 60.8, ARDENWEALD },
							}),
							i(257288, {	-- Loop of Dreams
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66188, {	-- Storm's Rest
						sourceQuests = { 66186 },	-- The Price
						provider = { "n", 187636 },	-- Malfurion Stormrage
						coord = { 45.8, 60.8, ARDENWEALD },
						groups = {
							objective(2, {	-- 0/3 Activate Globes of Rebirth
								providers = {
									{ "n", 189943 },	-- Globe of Rebirth
									{ "n", 194363 },	-- Globe of Rebirth
									{ "n", 194365 },	-- Globe of Rebirth
								},
								coords = {
									{ 45.0, 63.8, ARDENWEALD },
									{ 45.4, 63.6, ARDENWEALD },
									{ 45.0, 63.2, ARDENWEALD },
								},
							}),
						},
					}),
					q(66189, {	-- Step Into the Life
						sourceQuests = { 66188 },	-- Storm's Rest
						provider = { "n", 188348 },	-- Ysera
						coord = { 45.2, 63.6, ARDENWEALD },
						maps = { 2084 },	-- The Emerald Dreamway
						groups = {
							objective(1, {	-- 0/1 Cross into the Emerald Dreamway
								provider = { "n", 190777 },	-- Cross into the Emerald Dreamway
							}),
							objective(2, {	-- 0/100% Emerald Dreamway cleared
								providers = {
									{ "n", 188357 },	-- Freezing Front
									{ "n", 188540 },	-- Drenched Rager
									{ "n", 194917 },	-- Arctic Summoner
									{ "n", 194945 },	-- Frost Shard
									{ "n", 194951 },	-- Frost Shard
								},
							}),
							objective(3, {	-- 0/1 First Infused Anchor placed
								provider = { "n", 187642 },	-- Infused Anchor
							}),
							objective(4, {	-- 0/1 Second Infused Anchor placed
								provider = { "n", 187643 },	-- Infused Anchor
							}),
							objective(5, {	-- 0/1 Third Infused Anchor placed
								provider = { "n", 187644 },	-- Infused Anchor
							}),
							objective(6, {	-- 0/3 Anchors Placed
								providers = {
									{ "n", 187642 },	-- Infused Anchor
									{ "n", 187643 },	-- Infused Anchor
									{ "n", 187644 },	-- Infused Anchor
								},
							}),
							objective(7, {	-- 0/1 Cross Over Into Ancient Bough
								provider = { "n", 190027 },	-- Dream Portal
							}),
							i(257303, {	-- Dreamfriend's Bracers
								timeline = { ADDED_11_2_7 },
							}),
							i(257304, {	-- Dreamfriend's Bindings
								timeline = { ADDED_11_2_7 },
							}),
							i(257302, {	-- Dreamfriend's Vambraces
								timeline = { ADDED_11_2_7 },
							}),
							i(257301, {	-- Dreamfriend's Wraps
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66394, {	-- Thin the Veil
						sourceQuests = { 66189 },	-- Step Into the Life
						provider = { "n", 187646 },	-- Ysera
						coord = { 18.7, 51.8, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/6 Deactivate Barrier Moorings
								provider = { "n", 188383 },	-- Barrier Mooring
								coord = { 19.4, 50.4, OHNAHRAN_PLAINS },
							}),
							i(257307, {	-- Dreamfriend's Mantle
								timeline = { ADDED_11_2_7 },
							}),
							i(257308, {	-- Dreamfriend's Monnion
								timeline = { ADDED_11_2_7 },
							}),
							i(257306, {	-- Dreamfriend's Pauldrons
								timeline = { ADDED_11_2_7 },
							}),
							i(257305, {	-- Dreamfriend's Spaulders
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66397, {	-- Our Full Strength
						sourceQuests = { 66189 },	-- Step Into the Life
						provider = { "n", 187646 },	-- Ysera
						coord = { 18.7, 51.8, OHNAHRAN_PLAINS },
						groups = {
							objective(2, {	-- 0/1 Free Gerithus
								provider = { "n", 187657 },	-- Gerithus <Son of the Dream>
								coord = { 20.2, 49.0, OHNAHRAN_PLAINS },
							}),
							objective(3, {	-- 0/4 Free Emerald Scaleguards or Wardens
								providers = {
									{ "n", 190385 },	-- Emerald Scaleguard
									{ "n", 194700 },	-- Emerald Warden
								},
								coords = {
									{ 19.4, 49.8, OHNAHRAN_PLAINS },
									{ 18.4, 49.0, OHNAHRAN_PLAINS },
								},
							}),
							objective(4, {	-- 0/5 Volatile Frostfire
								provider = { "i", 193221 },	-- Volatile Frostfire
								crs = {
									188449,	-- Frost Shackler
									206517,	-- Sentinel of the New Moon
								},
							}),
						},
					}),
					q(66635, {	-- Reunited, Once Again
						sourceQuests = {
							66394,	-- Thin the Veil
							66397,	-- Our Full Strength
						},
						provider = { "n", 187646 },	-- Ysera
						coord = { 18.7, 51.9, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Speak with Ysera
								provider = { "n", 187646 },	-- Ysera
								coord = { 18.6, 51.8, OHNAHRAN_PLAINS },
							}),
						},
					}),
					q(66398, {	-- The Emerald Dragonflight
						sourceQuests = { 66635 },	-- Reunited, Once Again
						provider = { "n", 187660 },	-- Merithra
						coord = { 18.8, 51.1, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Speak to Gerithus
								provider = { "n", 188763 },	-- Gerithus <Son of the Dream>
								coord = { 18.6, 51.6, OHNAHRAN_PLAINS },
							}),
							i(257300, {	-- Seed from the Dream
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66399, {	-- We'll Cross the Bridge
						sourceQuests = { 66398 },	-- The Emerald Dragonflight
						provider = { "n", 188787 },	-- Gerithus
						coord = { 21.9, 76.0, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 First Frost Core destroyed
								provider = { "n", 190004 },	-- Frost Core
								coord = { 21.0, 76.6, OHNAHRAN_PLAINS },
							}),
							objective(2, {	-- 0/1 Second Frost Core destroyed
								provider = { "n", 190005 },	-- Frost Core
								coord = { 21.8, 78.4, OHNAHRAN_PLAINS },
							}),
							objective(3, {	-- 0/2 Cores Destroyed
								providers = {
									{ "n", 190004 },	-- Frost Core
									{ "n", 190005 },	-- Frost Core
									{ "n", 188804 },	-- Frostdrake
								},
								coords = {
									{ 21.0, 76.6, OHNAHRAN_PLAINS },
									{ 21.8, 78.4, OHNAHRAN_PLAINS },
									{ 21.2, 79.0, OHNAHRAN_PLAINS },
								},
							}),
							objective(4, {	-- 0/1 Wind Barrier Removed
								provider = { "n", 191146 },	-- Wind Resistance
							}),
							i(257312, {	-- Dreamfriend's Boots
								timeline = { ADDED_11_2_7 },
							}),
							i(257311, {	-- Dreamfriend's Cover
								timeline = { ADDED_11_2_7 },
							}),
							i(257309, {	-- Dreamfriend's Sabatons
								timeline = { ADDED_11_2_7 },
							}),
							i(257310, {	-- Dreamfriend's Slippers
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66400, {	-- Winter's Fall
						sourceQuests = { 66399 },	-- We'll Cross the Bridge
						provider = { "n", 188840 },	-- Somnikus
						coord = { 20.8, 79.7, OHNAHRAN_PLAINS },
						groups = {
							objective(1, {	-- 0/1 Rymek defeated
								provider = { "n", 188846 },	-- Rymek
								coord = { 20.2, 81.0, OHNAHRAN_PLAINS },
							}),
							i(257314, {	-- Dreamfriend's Chestplate
								timeline = { ADDED_11_2_7 },
							}),
							i(257315, {	-- Dreamfriend's Hauberk
								timeline = { ADDED_11_2_7 },
							}),
							i(257316, {	-- Dreamfriend's Vest
								timeline = { ADDED_11_2_7 },
							}),
							i(257313, {	-- Dreamfriend's Vestments
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66401, {	-- The Dreamer
						sourceQuests = { 66400 },	-- Winter's Fall
						provider = { "n", 188847 },	-- Merithra
						coord = { 19.7, 81.6, OHNAHRAN_PLAINS },
						groups = {
							i(257321, {	-- Dreamdaughter's Walking Stick
								timeline = { ADDED_11_2_7 },
							}),
							i(269986, {	-- Dreamer's Spellblade
								timeline = { ADDED_12_0_1 },
							}),
							i(257324, {	-- Dreamforged Bludgeon
								timeline = { ADDED_11_2_7 },
							}),
							i(257322, {	-- Dreamwood Crossbow
								timeline = { ADDED_11_2_7 },
							}),
							i(257323, {	-- Drusahl's Hatchet
								timeline = { ADDED_11_2_7 },
							}),
							i(257327, {	-- Drusahl's Polearm
								timeline = { ADDED_11_2_7 },
							}),
							i(257325, {	-- Greatsword of the Somnambulant
								timeline = { ADDED_11_2_7 },
							}),
							i(257318, {	-- Lucid Dreamer's Guide
								timeline = { ADDED_11_2_7 },
							}),
							i(257320, {	-- Thornwood Sticker
								timeline = { ADDED_11_2_7 },
							}),
							i(257317, {	-- Verdant Defender's Bulwark
								timeline = { ADDED_11_2_7 },
							}),
							i(257319, {	-- Viridian Shortsword
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(66402, {	-- Like Mother, Like Daughter
						sourceQuests = { 66401 },	-- The Dreamer
						provider = { "n", 188850 },	-- Ysera
						coord = { 19.8, 81.6, OHNAHRAN_PLAINS },
						groups = {
							i(201779),	-- Merithra's Blessing
						},
					}),
					q(72693, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						-- timeline = { REMOVED_11_0_0 },	-- This one was not removed probably
						groups = {
							i(198869),	-- Large Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 20 --
					q(70891, {	-- Fitting In
						provider = { "n", 195782 },	-- Giera
						coord = { 31.6, 69.3, VALDRAKKEN },
						groups = {
							iensemble(199754),	-- Ensemble: Azure Valdrakken Clothing
							iensemble(199753),	-- Ensemble: Black Valdrakken Clothing
							iensemble(199756),	-- Ensemble: Bronze Valdrakken Clothing
							iensemble(199752),	-- Ensemble: Crimson Valdrakken Clothing
							iensemble(199755),	-- Ensemble: Green Valdrakken Clothing
						},
					}),
					q(72689, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198869),	-- Large Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 21 --
					q(70904, {	-- Variety is the Spice of Life
						provider = { "n", 185561 },	-- Kaestrasz
						coord = { 46.8, 78.8, VALDRAKKEN },
						groups = {
							i(197145),	-- Highland Drake: Bronze Scales (MM!)
							i(197391),	-- Renewed Proto-Drake: Bronze Scales (MM!)
							i(197613),	-- Windborne Velocidrake: Bronze Scales (MM!)
							i(203351, {	-- Winding Slitherdrake: Bronze Scales (MM!)
								timeline = { ADDED_10_1_0 },
							}),
						},
					}),
					q(72695, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198869),	-- Large Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 22 --
					q(70915, {	-- Crowning Achievement
						provider = { "n", 193659 },	-- Provisioner Thom
						coord = { 36.6, 50.6, VALDRAKKEN },
					}),
				}, {	-- RENOWN 23 --
					q(70905, {	-- Flying with Our Colors
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.2, 35.6, VALDRAKKEN },
						groups = {
							i(198732),	-- Valdrakken Accord Tabard
						},
					}),
					q(72372, {	-- Taming the Dragon...kin
						provider = { "n", 185561 },	-- Kaestrasz
						coord = { 46.8, 78.8, VALDRAKKEN },
						classes = { HUNTER },
						groups = {
							i(201791),	-- How to Train a Dragonkin (CI!)
						},
					}),
					q(72696, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198869),	-- Large Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 24 --
					q(70889, {	-- Crafting for Expertise
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = ALCHEMY,
						groups = {
							i(201706),	-- Notebook of Crafting Knowledge
						},
					}),
					q(70902, {	-- Crafting for Expertise
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = ENGINEERING,
						groups = {
							i(201710),	-- Notebook of Crafting Knowledge
						},
					}),
					q(70909, {	-- Crafting for Expertise
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = BLACKSMITHING,
						groups = {
							i(201708),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72334, {	-- Crafting for Expertise
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = INSCRIPTION,
						groups = {
							i(201711),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72335, {	-- Crafting for Expertise
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = MINING,
						groups = {
							i(201716),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72336, {	-- Crafting for Expertise
						provider = { "n", 191000 },	-- Dothenos
						coord = { 36.4, 62.9, VALDRAKKEN },
						requireSkill = TAILORING,
						groups = {
							i(201715),	-- Notebook of Crafting Knowledge
						},
					}),
					q(72697, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						lockCriteria = { 1, "questID", 72698 },	-- Renown Supplies [Renown 25]
						DisablePartySync = true,
						-- technically not accurate, but no other way to lock this properly for first character
						groups = {
							i(198869),	-- Large Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 25 --
					q(70910, {	-- Mysteries in Paper and Glass
						provider = { "n", 195782 },	-- Giera
						coord = { 31.6, 68.8, VALDRAKKEN },
						groups = {
							i(199742),	-- A Mender's Mentality
							i(199744),	-- Academy Student's Journal
							i(199741),	-- Compendium of Advanced Spells
							i(199745),	-- Everflame Night Torch
							i(194320),	-- Reinforced Lavender Bottle
							i(199743),	-- Runic Symbols and their Meaning
							i(198388),	-- Swirling Draconian Concoction
							i(198389),	-- Weighted Potion Cylinder
						},
					}),
					q(72698, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(198869),	-- Large Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 26 --
					q(70911, {	-- Armored and ready
						provider = { "n", 185561 },	-- Kaestrasz
						coord = { 46.8, 78.8, VALDRAKKEN },
						groups = {
							i(196962),	-- Cliffside Wylderdrake: Silver and Purple Armor (MM!)
							i(197093),	-- Highland Drake: Silver and Purple Armor (MM!)
							i(197350),	-- Renewed Proto-Drake: Silver and Purple Armor (MM!)
							i(197581),	-- Windborne Velocidrake: Silver and Purple Armor (MM!)

							-- auto learns these Mount Mods
							i(196961),	-- Cliffside Wylderdrake: Armor (MM!)
							i(210471, {	-- Flourishing Whimsydrake: Body Armor (MM!)
								timeline = { ADDED_10_2_7 },	-- maybe since 10.2.0?
							}),
							i(207760, {	-- Grotto Netherwing Drake: Armor (MM!)
								timeline = { ADDED_10_2_7 },	-- maybe since 10.2.0?
							}),
							i(197099),	-- Highland Drake: Armor (MM!)
							i(197357),	-- Renewed Proto-Drake: Armor (MM!)
							i(197588),	-- Windborne Velocidrake: Armor (MM!)
							i(203305, {	-- Winding Slitherdrake: Armor (MM!)
								timeline = { ADDED_10_1_0 },
							}),
						},
					}),
					q(72284, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(199475),	-- Overflowing Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 27 --
					q(70912, {	-- The Accord's High Standards
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						groups = {
							i(199768),	-- Black Dragon Banner (TOY!)
							i(199769),	-- Blue Dragon Banner (TOY!)
							i(199770),	-- Bronze Dragon Banner (TOY!)
							i(199771),	-- Green Dragon Banner (TOY!)
							i(199767),	-- Red Dragon Banner (TOY!)
						},
					}),
					q(72701, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(199475),	-- Overflowing Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 28 --
					q(70913, {	-- To Bear Our Mantle
						provider = { "n", 195770 },	-- Armorsmith Terisk
						coord = { 36.0, 49.7, VALDRAKKEN },
						lockCriteria = { 5,
							"sourceID", 182182,	-- Amber Jeweled Shoulderpads
							"sourceID", 182181,	-- Azure Jeweled Shoulderpads
							"sourceID", 182183,	-- Emerald Jeweled Shoulderpads
							"sourceID", 182180,	-- Obsidian Jeweled Shoulderpads
							"sourceID", 182184,	-- Ruby Jeweled Shoulderpads
						},
						groups = {
							i(199662),	-- Amber Jeweled Shoulderpads
							i(199661),	-- Azure Jeweled Shoulderpads
							i(199663),	-- Emerald Jeweled Shoulderpads
							i(199660),	-- Obsidian Jeweled Shoulderpads
							i(199664),	-- Ruby Jeweled Shoulderpads
						},
					}),
					q(72702, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(199475),	-- Overflowing Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 29 --
					q(70914, {	-- The Breadth of Dragon Weaponry
						provider = { "n", 195769 },	-- Weaponsmith Koref
						coord = { 36.4, 51.7, VALDRAKKEN },
						sym = {{"select","itemID",
							200456,	-- Valdrakken Armor Opener
							199825,	-- Valdrakken Belt Knife
							199700,	-- Valdrakken Bladewing Decapitator
							199730,	-- Valdrakken Bladewing Staff
							199806,	-- Valdrakken Drakeclaw Barrier
							201796,	-- Valdrakken Drakonid's Claw
							199823,	-- Valdrakken Gatekeeper's Polearm
							199702,	-- Valdrakken Guard's Barrier
							201795,	-- Valdrakken Guard's Claw
							199734,	-- Valdrakken Guard's Cutlass
							199820,	-- Valdrakken Guard's Skullsplitter
							199705,	-- Valdrakken Guard's Spear
							199821,	-- Valdrakken Serrated Shortsword
							199726,	-- Valdrakken Spellweaver's Scepter
							199728,	-- Valdrakken Spellweaver's Stave
							199732,	-- Valdrakken Wing Glaive
							199707,	-- Valdrakken Wingguard Polearm
						}},
						-- This became a once-per-account quest, and all items are available from Vendor permanently
					}),
					q(72703, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(199475),	-- Overflowing Valdrakken Accord Supply Pack
						},
					}),
				}, {	-- RENOWN 30 --
					q(70916, {	-- Beknownst and Glorious
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.2, 35.8, VALDRAKKEN },
						groups = {
							i(197921),	-- Primal Infusion
							spell(388978),	-- Ally of Dragons
							title(474),	-- <Name>, Ally of Dragons
						},
					}),
					q(72704, {	-- Renown Supplies
						provider = { "n", 193015 },	-- Unatos
						coord = { 58.1, 35.2, VALDRAKKEN },
						timeline = { REMOVED_11_0_0 },
						groups = {
							i(199475),	-- Overflowing Valdrakken Accord Supply Pack
						},
					}),
					------ PARAGON ------
					q(71023, {	-- Renowned with the Valdrakken Accord
						repeatable = true,
						groups = {
							i(199475, {	-- Overflowing Valdrakken Accord Supply Pack
								timeline = { ADDED_10_0_2_LAUNCH, REMOVED_10_0_7 },
							}),
							i(204381, {	-- Brimming Valdrakken Accord Supply Pack
								timeline = { ADDED_10_0_7 },
							}),
						},
					}),
				},
			})),
		}),
		i(199906),	-- Titan Relic [BoP]
		i(200450),	-- Titan Relic [BoA]
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	header(HEADERS.Faction, FACTION_VALDRAKKEN_ACCORD, {
		n(QUESTS, {
			q(72403),	-- triggered when reaching renown 12 with Valdrakken Accord
			q(72404),	-- triggered when reaching renown 19 with Valdrakken Accord
			q(72776),	-- triggered with 'Ally of Dragons' (questID 68794) (spellID 396628)
			q(70974),	-- triggers right after 'Hard Lock Life' (questID 67079)
			q(72757),	-- triggered with 'The Silver Purpose' (questID 67084) (spellID 397082)
			q(72777),	-- triggered with 'Emerald Summons' (questID 66620) (spellID 396638)
			q(72759),	-- triggered with 'And Yet So Far' (questID 66191) (spellID 397080)
			q(72758),	-- triggered with 'Like Mother, Like Daughter' (questID 66402) (spellID 397081)
			q(72439, {	-- triggered when you accept 'Silver Mettle' (questID 72440) (spellID 412509)
				timeline = { ADDED_10_1_0 },
				repeatable = true,
			}),
			q(76177, {timeline = {ADDED_10_1_7}}),	-- RP after finishing `Dislocated Disc Located`(questID 75638)
			q(78141, {timeline = {ADDED_10_1_7}}),	-- RP after finishing `Dislocated Disc Located`(questID 75638) (for whatever reason this one pop now?)
			q(77819, {timeline = {ADDED_10_2_0}}),	-- After questID 77344 Receiving Achievement?
			q(77820, {timeline = {ADDED_10_2_0}}),	-- After questID 77344 Receiving Title 516?
		}),
	}),
}));
