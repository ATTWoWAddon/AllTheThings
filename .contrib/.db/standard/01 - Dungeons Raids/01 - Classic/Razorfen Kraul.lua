-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

root(ROOTS.Instances, expansion(EXPANSION.CLASSIC, {
	inst(234, {	-- Razorfen Kraul
		gameMapID = 47,	-- Razorfen Kraul
		-- #if BEFORE MOP
		lore = "Ten thousand years ago - during the War of the Ancients, the mighty demigod, Agamaggan, came forth to battle the Burning Legion. Though the colossal boar fell in combat, his actions helped save Azeroth from ruin. Yet over time, in the areas where his blood fell, massive thorn-ridden vines sprouted from the earth.\n\nThe quillboar - believed to be the mortal offspring of the mighty god, came to occupy these regions and hold them sacred. The heart of these thorn-colonies was known as the Razorfen. The great mass of Razorfen Kraul was conquered by the old crone, Charlga Razorflank. Under her rule, the shamanistic quillboar stage attacks on rival tribes as well as Horde villages. Some speculate that Charlga has even been negotiating with agents of the Scourge - aligning her unsuspecting tribe with the ranks of the Undead for some insidious purpose.",
		-- #else
		journalInstanceID = 234,	-- Razorfen Kraul
		-- #endif
		zoneTextAreaID = 491,	-- Razorfen Kraul
		mapID = RAZORFEN_KRAUL,
		coords = {
			-- #if AFTER CATA
			{ 41.0, 94.6, SOUTHERN_BARRENS },
			-- #else
			{ 40.94, 94.55, THE_BARRENS },
			-- #endif
		},
		lvl = lvlsquish(17, 25, 10),
		groups = {
			n(QUESTS, {
				q(1102, {	-- A Vengeful Fate
					qg = 4451,	-- Auld Stonespire
					coord = { 36.2, 59.8, THUNDER_BLUFF },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 29,
					groups = {
						objective(1, {	-- 0/1 Razorflank's Heart
							provider = { "i", 5793 },	-- Razorflank's Heart
						}),
						i(6725),	-- Marbled Buckler
						i(4197),	-- Berylline Pads
						i(6742),	-- Stonefist Girdle
					},
				}),
				q(26906, {	-- Agamaggan
					qg = 44402,	-- Auld Stonespire
					timeline = { ADDED_4_0_3 },
					lvl = lvlsquish(30, 30, 10),
				}),
				q(26905, {	-- Agamaggan's Charge
					sourceQuest = 26906,	-- Agamaggan
					qg = 44415,	-- Spirit of Agamaggan
					timeline = { ADDED_4_0_3 },
					lvl = lvlsquish(30, 30, 10),
					groups = {
						objective(1, {	-- 0/1 Razorflank's Heart
							provider = { "i", 5793 },	-- Razorflank's Heart
						}),
						i(65968),	-- Agamaggan-Blessed Greaves
						i(66007),	-- Agamaggan's Silent Tear
						i(65991),	-- Boots of the Noble Path
						i(65944),	-- Charlga's Breastplate
						i(65918),	-- Agamaggan's Gift
						i(131617, {	-- Razorflank's Chainmail
							timeline = { ADDED_7_0_3 },
						}),
					},
				}),
				q(6522, {	-- An Unholy Alliance (1/2) (Before Wrathgate?)
					-- #if BEFORE 4.0.3
					-- #if AFTER 3.3.0
					description = "This version of the quest is given to players that HAVE NOT completed The Wrath Gate yet.",
					-- #endif
					-- #endif
					qs = 17008,	-- Small Scroll (QS!)
					timeline = { REMOVED_4_0_3 },
					maps = { UNDERCITY },
					races = HORDE_ONLY,
					lvl = 28,
				}),
				q(14352, {	-- An Unholy Alliance (1/2) (After Wrathgate?)
					-- #if BEFORE 4.0.3
					-- #if AFTER 3.3.0
					description = "This version of the quest is given to players that HAVE completed The Wrath Gate.",
					-- #endif
					-- #endif
					qs = 49205,	-- Small Scroll (QS!)
					timeline = { ADDED_3_3_0, REMOVED_4_0_3 },
					maps = { UNDERCITY },
					races = HORDE_ONLY,
					lvl = 28,
				}),
				q(1221, {	-- Blueleaf Tubers
					qg = 3446,	-- Mebok Mizzyrix
					coord = { 62.4, 37.6, THE_BARRENS },
					timeline = { REMOVED_4_0_3 },
					lvl = 20,
					groups = {
						objective(1, {	-- 0/6 Blueleaf Tuber
							providers = {
								{ "i", 5876 },	-- Blueleaf Tuber
								{ "o", 20920 },	-- Blueleaf Tuber
								{ "i", 5880 },	-- Crate With Holes
								{ "i", 6684 },	-- Snufflenose Command Stick
							},
							cr = 4781,	-- Snufflenose Gopher
						}),
						objective(2, {	-- 0/1 Crate With Holes
							providers = {
								{ "i", 5880 },	-- Crate With Holes
								{ "o", 21277 },	-- Crate With Holes
							},
							coord = { 62.3, 37.6, THE_BARRENS },
						}),
						objective(3, {	-- 0/1 Snufflenose Owner's Manual
							providers = {
								{ "i", 5897 },	-- Snufflenose Owner's Manual
								{ "o", 21530 },	-- Snufflenose Owner's Manual
							},
							coord = { 62.3, 37.6, THE_BARRENS },
						}),
						objective(4, {	-- 0/1 Snufflenose Command Stick
							providers = {
								{ "i", 6684 },	-- Snufflenose Command Stick
								{ "o", 68865 },	-- Snufflenose Command Stick
							},
							coord = { 62.3, 37.6, THE_BARRENS },
						}),
						i(6755, {	-- A Small Container of Gems
							i(6756),	-- Jewelry Box
						}),
					},
				}),
				q(26908, {	-- Feeling Thorny
					qg = 37812,	-- Mahka
					coord = { 45.1, 85.4, SOUTHERN_BARRENS },
					timeline = { ADDED_4_0_3 },
					lvl = 30,
				}),
				q(1109, {	-- Going, Going, Guano!
					qg = 2055,	-- Master Apothecary Faranell <Royal Apothecary Society>
					coord = { 49.0, 69.8, UNDERCITY },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					lvl = 30,
					groups = {
						objective(1, {	-- 0/1 Kraul Guano
							provider = { "i", 5801 },	-- Kraul Guano
							crs = {
								75247,	-- Groyat, the Blind Hunter
								75466,	-- Vile Bat
								75467,	-- Cave Bat
							},
						}),
					},
				}),
				q(26901, {	-- Going, Going, Guano!
					qg = 44402,	-- Auld Stonespire
					timeline = { ADDED_4_0_3 },
					groups = {
						objective(1, {	-- 0/1 Kraul Guano
							provider = { "i", 5801 },	-- Kraul Guano
							crs = {
								75247,	-- Groyat, the Blind Hunter
								75466,	-- Vile Bat
								75467,	-- Cave Bat
							},
						}),
					},
				}),
				q(1100, {	-- Lonebrow's Journal
					qs = 5791,	-- Henrig Lonebrow's Journal (QS!)
					qi = 5790,	-- Henrig Lonebrow's Journal (PQI!)
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 29,
				}),
				q(1142, {	-- Mortality Wanes
					qg = 4510,	-- Heralath Fallowbrook
					coord = { 69.4, 67.6, DARNASSUS },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 25,
					groups = {
						objective(1, {	-- 0/1 Treshala's Pendant
							provider = { "i", 5825 },	-- Treshala's Pendant
						}),
						i(6751),	-- Mourning Shawl
						i(6752),	-- Lancer Boots
					},
				}),
				q(26907, {	-- Take Them Down!
					qg = 44402,	-- Auld Stonespire
					timeline = { ADDED_4_0_3 },
					lvl = lvlsquish(30, 30, 10),
					groups = {
						-- #if AFTER 6.0.2
						objective(1, {	-- 0/1 Hunter Bonetusk slain
							provider = { "n", 75001 },	-- Hunter Bonetusk <Pack Leader>
						}),
						objective(2, {	-- 0/1 Warlord Ramtusk slain
							provider = { "n", 74462 },	-- Warlord Ramtusk
						}),
						objective(3, {	-- 0/1 Roogug slain
							provider = { "n", 74948 },	-- Roogug <Geomagus Overseer>
						}),
						-- #else
						objective(1, {	-- 0/1 Agathelos the Raging slain
							provider = { "n", 4422 },	-- Agathelos the Raging
						}),
						objective(2, {	-- 0/1 Overlord Ramtusk slain
							provider = { "n", 4420 },	-- Overlord Ramtusk
						}),
						objective(3, {	-- 0/1 Death Speaker Jargba slain
							provider = { "n", 4428 },	-- Death Speaker Jargba <Death's Head Captain>
						}),
						objective(4, {	-- 0/1 Aggem Thorncurse slain
							provider = { "n", 4424 },	-- Aggem Thorncurse <Death's Head Prophet>
						}),
						-- #endif
					},
				}),
				q(1101, {	-- The Crone of the Kraul
					sourceQuest = 1100,	-- Lonebrow's Journal
					qg = 4048,	-- Falfindel Waywarder
					coord = { 89.6, 46.6, FERALAS },
					timeline = { REMOVED_4_0_3 },
					races = ALLIANCE_ONLY,
					lvl = 29,
					groups = {
						objective(1, {	-- 0/1 Razorflank's Medallion
							provider = { "i", 5792 },	-- Razorflank's Medallion
						}),
						i(6725),	-- Marbled Buckler
						i(4197),	-- Berylline Pads
						i(6742),	-- Stonefist Girdle
						-- #if AFTER TBC
						i(29200, {	-- Falfindel's Blaster
							timeline = { ADDED_2_0_1, REMOVED_4_0_3 },
						}),
						-- #else
						i(3041),	-- "Mage-Eye" Blunderbuss
						-- #endif
					},
				}),
				q(1144, {	-- Willix the Importer
					qg = 4508,	-- Willix the Importer
					timeline = { REMOVED_4_0_3 },
					lvl = 22,
					groups = {
						objective(1, {	-- Help Willix the Importer escape from Razorfen Kraul
							provider = { "n", 4508 },	-- Willix the Importer
						}),
						-- #if BEFORE 4.0.3
						i(6748, {	-- Monkey Ring
							timeline = { REMOVED_6_0_2 },
						}),
						i(6750, {	-- Snake Hoop
							timeline = { REMOVED_6_0_2 },
						}),
						i(6749, {	-- Tiger Band
							timeline = { REMOVED_6_0_2 },
						}),
						-- #endif
					},
				}),
				q(26903, {	-- Willix the Importer
					qg = 4508,	-- Willix the Importer
					timeline = { ADDED_4_0_3, REMOVED_6_0_2 },
					lvl = 30,
					groups = {
						i(6748, {	-- Monkey Ring
							timeline = { REMOVED_6_0_2 },
						}),
						i(6750, {	-- Snake Hoop
							timeline = { REMOVED_6_0_2 },
						}),
						i(6749, {	-- Tiger Band
							timeline = { REMOVED_6_0_2 },
						}),
					},
				}),
			}),
			n(ZONE_DROPS, {
				-- #if ANYCLASSIC
				i(3172, {	-- Boar Intestines
					crs = {
						4512,	-- Rotting Agam'ar
						4514,	-- Raging Agam'ar
						4511,	-- Agam'ar
					},
				}),
				-- #endif
				i(5801, {	-- Kraul Guano
					crs = {
						-- #if AFTER 6.0.2
						75467,	-- Cave Bat
						75247,	-- Groyat, the Blind Hunter
						75466,	-- Vile Bat
						-- #else
						4539,	-- Greater Kraul Bat
						4538,	-- Kraul Bat
						-- #endif
					},
				}),
				i(5825, {	-- Treshala's Pendant
					timeline = { REMOVED_4_0_3 },
				}),
				i(1488),	-- Avenger's Armor
				i(2264),	-- Mantle of Thieves
				i(2039),	-- Plains Ring
				i(4438),	-- Pugilist Bracers
				i(1975),	-- Pysan's Old Greatsword
				i(1976),	-- Slaghammer
				i(2549),	-- Staff of the Shade
				i(1727),	-- Sword of Decay
				i(776),	-- Vendetta
				i(3569, {	-- Vicar's Robe
					timeline = { REMOVED_6_0_2, ADDED_10_1_7 },
					-- #if BEFORE 6.0.2
					cr = 4517,	-- Death's Head Priest
					-- #endif
				}),
				i(1978),	-- Wolfclaw Gloves
			}),
			n(74900, {	-- Kraulshaper Tukaar
				-- #if AFTER 10.1.7
				description = "This NPC is always present since 10.1.7.\nTo obtain their drops you have to be in an appropriate loot spec or they will not drop. However their drops are also located on other bosses in the dungeon.",
				-- #endif
				timeline = { ADDED_6_0_2 },
				groups = {
					i(6689),	-- Wind Spirit Staff
					i(6688),	-- Whisperwind Headdress
				},
			}),
			n(6168, {	-- Roogug
				-- #if BEFORE TBC
				dungeonEncounterID = 2773,	-- Roogug
				-- #elseif BEFORE WOD
				dungeonEncounterID = 438,	-- Roogug
				-- #endif
				timeline = { REMOVED_6_0_2 },
				-- #if BEFORE 4.0.3
				description = "Warriors will need to kill this boss for their racial armor quest. If you are the leader of the group, don't be surprised if they ask to kill this boss first.",
				groups = {
					i(6841, {	-- Vial of Phlogiston
						timeline = { REMOVED_4_0_3 },
					}),
				},
				-- #endif
			}),
			n(4424, {	-- Aggem Thorncurse <Death's Head Prophet>
				-- #if BEFORE TBC
				dungeonEncounterID = 2774,	-- Aggem Thorncurse
				-- #elseif BEFORE WOD
				dungeonEncounterID = 439,	-- Aggem Thorncurse
				-- #endif
				-- #if MOP
				journalEncounterID = 439,	-- Aggem Thorncurse
				-- #endif
				timeline = { REMOVED_6_0_2 },
				groups = {
					i(6681),	-- Thornspike
				},
			}),
			n(4428, {	-- Death Speaker Jargba <Death's Head Captain>
				-- #if BEFORE TBC
				dungeonEncounterID = 2775,	-- Death Speaker Jargba
				-- #elseif BEFORE WOD
				dungeonEncounterID = 440,	-- Death Speaker Jargba
				-- #endif
				-- #if MOP
				journalEncounterID = 438,	-- Death Speaker Jargba
				-- #endif
				timeline = { REMOVED_6_0_2 },
				groups = {
					i(2816),	-- Death Speaker Scepter
					i(6685),	-- Death Speaker Mantle
					i(6682),	-- Death Speaker Robes
				},
			}),
			e(896, {	-- Hunter Bonetusk
				dungeonEncounterID = 1656,	-- Hunter Bonetusk
				-- #if RETAIL
				journalEncounterID = 896,	-- Hunter Bonetusk
				-- #endif
				creatureID = 75001,	-- Hunter Bonetusk
				timeline = { ADDED_6_0_2 },
				groups = {
					i(151442, {	-- Bonetusk Cloak
						timeline = { ADDED_7_3_0 },
					}),
					i(6681),	-- Thornspike
					i(6689, {	-- Wind Spirit Staff
						timeline = { ADDED_10_1_7 },
					}),
				},
			}),
			e(895, {	-- Roogug
				dungeonEncounterID = 438,	-- Roogug
				-- #if RETAIL
				journalEncounterID = 895,	-- Roogug
				-- #endif
				creatureID = 74948,	-- Roogug
				timeline = { ADDED_6_0_2 },
				groups = {
					i(6691),	-- Swinetusk Shank
					i(151443, {	-- Roogug's Swinesteel Girdle
						timeline = { ADDED_7_3_0 },
					}),
					i(132565, {	-- Carnal Britches
						timeline = { ADDED_7_0_3 },
					}),
					i(6690),	-- Ferine Leggings
				},
			}),
			n(4438, {	-- Razorfen Spearhide
				-- #if MOP
				journalEncounterID = 440,	-- Overlord Ramtusk. The guide lists Spearhide's Armor Piercer under Ramtusk.
				-- #endif
				timeline = { REMOVED_6_0_2 },
				groups = {
					i(6679),	-- Armor Piercer
				},
			}),
			n(4420, {	-- Overlord Ramtusk
				-- #if BEFORE TBC
				dungeonEncounterID = 2776,	-- Overlord Ramtusk
				-- #elseif BEFORE WOD
				dungeonEncounterID = 441,	-- Overlord Ramtusk
				-- #endif
				-- #if MOP
				journalEncounterID = 440,	-- Overlord Ramtusk
				-- #endif
				timeline = { REMOVED_6_0_2 },
				groups = {
					i(6687),	-- Corpsemaker
					i(6686),	-- Tusken Helm
				},
			}),
			e(899, {	-- Warlord Ramtusk
				dungeonEncounterID = 1659,	-- Warlord Ramtusk
				-- #if RETAIL
				journalEncounterID = 899,	-- Warlord Ramtusk
				-- #endif
				creatureID = 74462,	-- Warlord Ramtusk
				timeline = { ADDED_6_0_2 },
				groups = {
					i(6687),	-- Corpsemaker
					i(6686),	-- Tusken Helm
					i(6685),	-- Death Speaker Mantle
					i(151445, {	-- Porcine-Warlord's Legplates
						timeline = { ADDED_7_3_0 },
					}),
					i(6688, {	-- Whisperwind Headdress
						timeline = { ADDED_10_1_7 },
					}),
				},
			}),
			n(RARES, {
				n(4842, {	-- Earthcaller Halmgar
					timeline = { REMOVED_6_0_2 },
					-- #if BEFORE 6.0.2
					description = "After you kill Overlord Ramtusk, go west over a bridge to a plateau.",
					-- #endif
					groups = {
						i(6689),	-- Wind Spirit Staff
						i(6688),	-- Whisperwind Headdress
					},
				}),
				n(4425, {	-- Blind Hunter
					timeline = { REMOVED_6_0_2 },
					groups = {
						i(6696),	-- Nightstalker Bow
						i(6695),	-- Stygian Bone Amulet
						i(6697),	-- Batwing Mantle
					},
				}),
			}),
			n(4422, {	-- Agathelos the Raging
				-- #if BEFORE TBC
				dungeonEncounterID = 2777,	-- Agathelos the Raging
				-- #elseif BEFORE WOD
				dungeonEncounterID = 883,	-- Agathelos the Raging
				-- #endif
				-- #if MOP
				journalEncounterID = 441,	-- Agathelos the Raging
				-- #endif
				timeline = { REMOVED_6_0_2 },
				groups = {
					i(6691),	-- Swinetusk Shank
					i(6690),	-- Ferine Leggings
				},
			}),
			e(900, {	-- Groyat, the Blind Hunter
				dungeonEncounterID = 1660,	-- Groyat, the Blind Hunter
				-- #if RETAIL
				journalEncounterID = 900,	-- Groyat, the Blind Hunter
				-- #endif
				creatureID = 75247,	-- Groyat, the Blind Hunter
				timeline = { ADDED_6_0_2 },
				groups = {
					i(6696),	-- Nightstalker Bow
					i(6695),	-- Stygian Bone Amulet
					i(6697),	-- Batwing Mantle
				},
			}),
			n(75590, {	-- Enormous Bullfrog
				timeline = { ADDED_6_0_2 },
				groups = {
					i(11026),	-- Tree Frog (PET!)
					i(11027),	-- Wood Frog (PET!)
					i(2278),	-- Forest Tracker Epaulets
					i(13045),	-- Viscous Hammer
					i(2299),	-- Burning War Axe
					i(13048),	-- Looming Gavel
					i(2277),	-- Necromancer Leggings
					i(13124),	-- Ravasaur Scale Boots
					i(13063),	-- Starfaller
					i(2877),	-- Combatant Claymore
					i(3020),	-- Enduring Cap
					i(13127),	-- Frostreaver Crown
					i(9405),	-- Girdle of Golem Strength
					i(9395),	-- Gloves of Old
					i(791),	-- Gnarled Ash Staff
					i(13019),	-- Harpyclaw Short Bow
					i(12974),	-- The Black Knight
					i(13108),	-- Tigerstrike Mantle
					i(2912),	-- Claw of the Shadowmancer
					i(13037),	-- Crystalpine Stinger
					i(13106),	-- Glowing Magical Bracelets
					i(2721),	-- Holy Shroud
					i(13137),	-- Ironweaver
					i(2565),	-- Rod of Molten Fire
					i(13033),	-- Zealot Blade
				},
			}),
			e(901, {	-- Charlga Razorflank
				-- #if CLASSIC
				dungeonEncounterID = 2778,	-- Charlga Razorflank
				-- #elseif RETAIL
				dungeonEncounterID = 1661,	-- Charlga Razorflank
				-- #else
				dungeonEncounterID = 443,	-- Charlga Razorflank
				-- #endif
				-- #if MOP
				journalEncounterID = 442,	-- Charlga Razorflank before the Warlords revamp
				-- #elseif RETAIL
				journalEncounterID = 901,	-- Charlga Razorflank
				-- #endif
				creatureID = 4421,	-- Charlga Razorflank
				groups = {
					ach(635),	-- Razorfen Kraul
					ach(5043, {	-- Razorfen Kraul Guild Run
						timeline = { ADDED_4_0_3 },
					}),
					i(5793),	-- Razorflank's Heart
					i(5792),	-- Razorflank's Medallion
					i(17008, {	-- Small Scroll (Before Wrathgate?)
						timeline = { REMOVED_4_0_3  },
					}),
					i(49205, {	-- Small Scroll (After Wrathgate?)
						timeline = { ADDED_3_3_0, REMOVED_4_0_3 },
					}),
					i(6692),	-- Pronged Reaver
					i(6694),	-- Heart of Agamaggan
					i(6693),	-- Agamaggan's Clutch
				},
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.WOD, {
	inst(234, {
		-- journalInstanceID = 234, gameMapID = 47,	-- Razorfen Kraul (inherited from the main declaration)
		q(35615),	-- Razorfen Kraul Reward Quest - Normal completion
	}),
}));
