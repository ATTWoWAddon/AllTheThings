-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local PROFESSOR_PUTRICIDES_LOST_JOURNAL_DROPS_FROM_GHOULS_SUMMONED_DESCRIPTION = createLocalizationString({
	readable = "\"Professor Putricide's Lost Journal\" drops from ghouls summoned by your Apocalypse or A...",
	constant = "PROFESSOR_PUTRICIDES_LOST_JOURNAL_DROPS_FROM_GHOULS_SUMMONED_DESCRIPTION",
	export = true,
	text = {
		en = "\"Professor Putricide's Lost Journal\" drops from ghouls summoned by your Apocalypse or Army of the Dead spells anywhere in the world. If this is checked off as completed, you will be eligible to enter the trap door in Putricide's room under the Green Slime Pipe. You do not have to interact with the book to be eligible.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "“普崔塞德教授遗失的日记”由你的“天启”或“亡者大军”法术在世界各地召唤出的食尸鬼掉落。如果此项被勾选为已完成，你就有资格进入普崔塞德房间内绿色黏液管道下方的活板门。你不需要与日记互动即可获得资格。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.LEGION, {
	n(CLASS_HALL, {
		cl(DEATHKNIGHT, bubbleDownSelf({ classes = { DEATHKNIGHT } }, {
			maps = { ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },	-- Uppstairs/Down
			groups = {
				n(ACHIEVEMENTS, {
					timeline = { ADDED_11_2_7 },
					groups = {
						ach(42287, {	-- Hidden Potential of the Deathlord
							i(250123),	-- Replica Acherus Soul Forge (DECOR!)
						}),
						ach(60962, {	-- Legendary Research of the Ebon Blade
							i(260584),	-- Replica Libram of the Dead (DECOR!)
						}),
						ach(60981, {	-- Raise an Army for Acherus
							i(250112),	-- Ebon Blade Planning Map (DECOR!)
						}),
						ach(42270, {	-- The Deathlord's Campaign
							i(250115),	-- Ebon Blade Weapon Rack (DECOR!)
						}),
					},
				}),
				n(ARTIFACTS, {
					cl(DEATHKNIGHT, BLOOD, {
						i(139546, {	-- Twisting Anima of Souls
							artifact(921),	-- Maw of the Damned
						}),
					}),
					cl(DEATHKNIGHT, FROST, {
						i(139547, {	-- Runes of the Darkening
							artifact(870),	-- Blades of the Fallen Prince [Main Hand]
							artifact(870),	-- Blades of the Fallen Prince [Off Hand]
						}),
					}),
					cl(DEATHKNIGHT, UNHOLY, {
						n(111093, {	-- Stitchwork
							questID = 44188,	-- Hidden Tracking
							maps = { ICECROWN_CITADEL, 187, 188, 189, 190, 191, 192, 193 },	-- Icecrown Citadel
							description = PROFESSOR_PUTRICIDES_LOST_JOURNAL_DROPS_FROM_GHOULS_SUMMONED_DESCRIPTION,
							groups = {
								i(139548, {	-- The Bonereaper's Hook
									artifact(404),	-- Apocalypse
								}),
							},
						}),
					}),
				}),
				n(FLIGHT_PATHS, {
					fp(1862),
				}),
				n_TrainingFollowers({
					follower(663),	-- Ebon Knights
					follower(901),	-- Ebon Knights
					follower(902),	-- Ebon Knights
					follower(903),	-- Ebon Knights
					follower(894),	-- Ebon Ravagers
					follower(904),	-- Ebon Ravagers
					follower(905),	-- Ebon Ravagers
					follower(906),	-- Ebon Ravagers
					follower(664),	-- Geist Swarm
					follower(898),	-- Geist Swarm
					follower(899),	-- Geist Swarm
					follower(900),	-- Geist Swarm
					follower(662),	-- Pack of Ghouls
					follower(895),	-- Pack of Ghouls
					follower(896),	-- Pack of Ghouls
					follower(897),	-- Pack of Ghouls
					follower(1008),	-- Ebon Knight Frostreavers
					follower(1009),	-- Ebon Knight Frostreavers
					follower(1010),	-- Ebon Knight Frostreavers
					follower(1011),	-- Ebon Knight Frostreavers

					-- TODO itemID 140767
					follower(783),	-- Abomination
					follower(941),	-- Alliance:Abomination \\ Horde:Abomination
					follower(942),	-- Abomination
				}),
				n(QUESTS, {
					q(40714, {	-- The Call To War
						maps = { LEGION_DALARAN },
					}),
					-- Artifact
					q(40715, {	-- A Pact of Necessity
						sourceQuests = { 40714 },	-- The Call to War
						provider = { "n", 101441 },	-- Duke Lankral
						coord = { 72.8, 46.8, LEGION_DALARAN },
					}),
					q(43962, {	-- Blades of Destiny
						sourceQuest = 40715,	-- A Pact of Necessity
						provider = { "n", 109788 },	-- Duke Lankral
						coord = { 58.2, 60.6, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
					}),
					q(44401, {	-- A Weapon For Every Occasion
						sourceQuest = 43962,	-- Blades of Destiny
						provider = { "n", 109788 },	-- Duke Lankral
						coord = { 58.2, 60.6, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
					}),
					cl(DEATHKNIGHT, BLOOD, {
						q(40740, {	-- The Dead and the Damned
							sourceQuests = {
								40715,	-- A Pact of Necessity
								43962,	-- Blades of Destiny
								44401,	-- A Weapon For Every Occasion
							},
							sourceQuestNumRequired = 1,
							qgs = {
								101441,	-- Duke Lankral
								109788,	-- Duke Lankral
							},
							coords = {
								{ 72.8, 46.8, LEGION_DALARAN },
								{ 58.2, 60.6, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
							},
							maps = { 714 },	-- Niskara (Scenario Map)
							groups = {
								objective(1, {	-- 0/1 Ride Zeomus to the Broken Shore
									provider = { "n", 102403 },	-- Zeomus <Duke Lankral's Mount>
									coord = { 73.0, 47.6, LEGION_DALARAN },
								}),
								objective(2, {	-- 0/1 Enter into the Legion Portal
									provider = { "n", 102414 },	-- Legion Portal
									coord = { 32.0, 32.0, BROKEN_SHORE },
								}),
								objective(3, {	-- 0/1 Obtain the Maw of the Damned
									provider = { "n", 101478 },	-- Maw of the Damned
								}),
								o(247566, {	-- Maw of the Damned
									coords = { 64.6, 60.0, 714 },	-- Niskara (Scenario Map)
									groups = {
										i(128402, {	-- Maw of the Damned
											artifact(107),	-- Maw of the Damned
										}),
									},
								}),
							},
						}),
					}),
					cl(DEATHKNIGHT, FROST, {
						q(38990, {	-- The Call of Icecrown
							sourceQuests = {
								40715,	-- A Pact of Necessity
								43962,	-- Blades of Destiny
								44401,	-- A Weapon For Every Occasion
							},
							sourceQuestNumRequired = 1,
							qgs = {
								101441,	-- Duke Lankral
								109788,	-- Duke Lankral
							},
							coords = {
								{ 72.8, 46.8, LEGION_DALARAN },
								{ 58.2, 60.6, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
							},
							maps = { 698, 700, 701 },	-- Icecrown Citadel (Scenario Map)
							groups = {
								objective(2, {	-- 0/1 Obtain the Blades of the Fallen Prince
									provider = { "n", 94390 },	-- Blades of the Fallen Prince
								}),
								o_repeated({	-- Fragment of Frostmourne
									coords = {
										{ 51.5, 41.5, 700 },	-- Icecrown Citadel (Scenario Map)
										{ 51.6, 49.6, 700 },	-- Icecrown Citadel (Scenario Map)
										{ 52.5, 66.5, 700 },	-- Icecrown Citadel (Scenario Map)
										{ 60.1, 54.7, 700 },	-- Icecrown Citadel (Scenario Map)
									},
									groups = {
										i(127009),	-- Fragment of Frostmourne (QI!)
										o(251882),	-- Fragment of Frostmourne
										o(251884),	-- Fragment of Frostmourne
										o(251885),	-- Fragment of Frostmourne
										o(251886),	-- Fragment of Frostmourne
									},
								}),
								o(247386, {	-- Blades of the Fallen Prince
									coords = {
										{ 49.2, 52.3, 701 },	-- Icecrown Citadel (Scenario Map)
										{ 49.3, 50.8, 701 },	-- Icecrown Citadel (Scenario Map)
										{ 49.9, 51.4, 701 },	-- Icecrown Citadel (Scenario Map)
										{ 50.0, 52.7, 701 },	-- Icecrown Citadel (Scenario Map)
										{ 50.3, 51.6, 701 },	-- Icecrown Citadel (Scenario Map)
									},
									groups = {
										i(128292, {	-- Blades of the Fallen Prince [Main Hand]
											ItemAppearanceModifierID = 9,
											groups = {
												artifact(111),	-- Blades of the Fallen Prince [Main Hand]
											},
										}),
									},
								}),
								i(128293, {	-- Blades of the Fallen Prince [Off Hand]
									ItemAppearanceModifierID = 9,
									groups = {
										artifact(111),	-- Blades of the Fallen Prince [Off Hand]
									},
								}),
							},
						}),
					}),
					cl(DEATHKNIGHT, UNHOLY, {
						q(40930, {	-- Apocalypse
							sourceQuests = {
								40715,	-- A Pact of Necessity
								43962,	-- Blades of Destiny
								44401,	-- A Weapon For Every Occasion
							},
							sourceQuestNumRequired = 1,
							qgs = {
								101441,	-- Duke Lankral
								109788,	-- Duke Lankral
							},
							coords = {
								{ 72.8, 46.8, LEGION_DALARAN },
								{ 58.2, 60.6, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
							},
							groups = {
								i(173527, {	-- Duskwood Scroll (QI!)
									timeline = { ADDED_9_0_1 },
								}),
							},
						}),
						q(40931, {	-- Following the Curse
							sourceQuest = 40930,	-- Apocalypse
							provider = { "n", 100323 },	-- Revil Kost
							coord = { 77.4, 36.2, DUSKWOOD },
						}),
						q(40932, {	-- Disturbing the Past
							sourceQuest = 40931,	-- Following the Curse
							provider = { "n", 100729 },	-- Revil Kost
							coord = { 52.3, 34.5, DEADWIND_PASS },
							groups = {
								objective(1, {	-- 0/1 Ariden's Camp investigated
									provider = { "o", 245789 },	-- Battered Journal
									coord = { 52.3, 34.0, DEADWIND_PASS },
								}),
							},
						}),
						q(40933, {	-- A Grisly Task
							sourceQuest = 40932,	-- Disturbing the Past
							provider = { "n", 100729 },	-- Revil Kost
							coord = { 52.3, 34.5, DEADWIND_PASS },
						}),
						q(40934, {	-- The Dark Riders (Good)
							description = [[~L.OBTAINABLE_IF_YOU_ARE_GOOD_TO_REVIL_KOST_DESCRIPTION]],
							sourceQuest = 40933,	-- A Grisly Task
							provider = { "n", 100812 },	-- Revil Kost
							coord = { 49.4, 74.6, DEADWIND_PASS },
							groups = {
								o(246699, {	-- Apocalypse
									i(128403, {	-- Apocalypse
										ItemAppearanceModifierID = 9,
										groups = {
											artifact(110),	-- Standard
										},
									}),
								}),
							},
						}),
						q(40986, {	-- The Dark Riders (Bad)
							description = [[~L.OBTAINABLE_IF_YOU_ATTACK_REVIL_KOST_DESCRIPTION]],
							sourceQuest = 40933,	-- A Grisly Task
							provider = { "n", 100812 },	-- Revil Kost
							coord = { 49.4, 74.6, DEADWIND_PASS },
							groups = {
								o(246699, {	-- Apocalypse
									i(128403, {	-- Apocalypse
										ItemAppearanceModifierID = 9,
										groups = {
											artifact(110),	-- Standard
										},
									}),
								}),
							},
						}),
						q(40935, {	-- The Call of Vengeance (Good)
							description = [[~L.OBTAINABLE_IF_YOU_ARE_GOOD_TO_REVIL_KOST_DESCRIPTION]],
							sourceQuest = 40934,	-- The Dark Riders (Good)
							provider = { "n", 101282 },	-- Revil Kost
							coord = { 68.4, 27.0, 46 },	-- Karazhan Catacombs
							isBreadcrumb = true,
							groups = {
								objective(2, {	-- 0/1 Obtain the Mark of the Lich King
									provider = { "n", 102598 },	-- Mark of the Lich King
								}),
							},
						}),
						q(40987, {	-- The Call of Vengeance (Bad)
							description = [[~L.OBTAINABLE_IF_YOU_ATTACK_REVIL_KOST_DESCRIPTION]],
							sourceQuest = 40986,	-- The Dark Riders (Bad)
							provider = { "n", 101282 },	-- Revil Kost
							coord = { 68.4, 27.0, 46 },	-- Karazhan Catacombs
							isBreadcrumb = true,
							groups = {
								objective(2, {	-- 0/1 Obtain the Mark of the Lich King
									provider = { "n", 102598 },	-- Mark of the Lich King
								}),
							},
						}),
					}),
					q(39757, {	-- Keeping Your Edge
						sourceQuests = {
							40740,	-- The Dead and the Damned
							38990,	-- The Call of Icecrown
							40935,	-- The Call of Vengeance (Good)
							40987,	-- The Call of Vengeance (Bad)
						},
						sourceQuestNumRequired = 1,
						provider = { "n", 97111 },	-- Illanna Dreadmoore
						coord = { 49.6, 52.6, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						timeline = { ADDED_7_0_3, REMOVED_8_0_1 },
					}),
					q(39761, {	-- Advanced Runecarving
						sourceQuest = 39757,	-- Keeping Your Edge
						provider = { "n", 97072 },	-- Grand Master Siegesmith Corvus
						coord = { 60.2, 60.0, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						timeline = { ADDED_7_0_3, REMOVED_8_0_1 },
					}),
					q(44217, {	-- Armor Fit For A Deathlord
						sourceQuest = 39761,	-- Advanced Runecarving
						provider = { "n", 93550 },	-- Quartermaster Ozorg
						coord = { 44.2, 37.5, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						groups = {
							i(139676),	-- Deathlord's Helm
						},
					}),
					-- Choose Zone
					q(39832, {	-- Plans and Preparations
						sourceQuests = {
							-- #IF BEFORE BFA
							39757,	-- Keeping Your Edge
							-- #ELSE
							40740,	-- The Dead and the Damned
							38990,	-- The Call of Icecrown
							40935,	-- The Call of Vengeance (Good)
							40987,	-- The Call of Vengeance (Bad)
							-- #ENDIF
						},
						sourceQuestNumRequired = 1,
						provider = { "n", 93437 },	-- Highlord Darion Mograine
						coord = { 51.1, 50.5, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(39799, {	-- Our Next Move
						sourceQuest = 39832,	-- Plans and Preparations
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 50.6, 51.6, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(42449, {	-- Return of the Four Horsemen
						sourceQuest = 39799,	-- Our Next Move
						provider = { "n", 93437 },	-- Highlord Darion Mograine
						coord = { 51.1, 50.5, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(42484, {	-- The Firstborn Rises
						sourceQuest = 42449,	-- Return of the Four Horsemen
						provider = { "n", 107554 },	-- Thassarian
						coord = { 47.3, 17.7, DUROTAR },
						groups = {
							objective(1, {	-- 0/1 Nazgrim raised
								provider = { "n", 107719 },	-- Nazgrim Raised
							}),
						},
					}),
					-- Learn Mission Table & Research
					q(44550, {	-- Called to Acherus
						sourceQuests = { 42484 },	-- The Firstborn Rises
						provider = { "n", 114282 },	-- Dread Commander Thalanor
						maps = { LEGION_DALARAN },
						isBreadcrumb = true,
					}),
					q(43264, {	-- Rise, Champions
						sourceQuests = { 44550 },	-- Called to Acherus
						provider = { "n", 93437 },	-- Highlord Darion Mograine
						coord = { 51.1, 50.5, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(39816, {	-- Champion: Thassarian
						sourceQuest = 43264,	-- Rise, Champions
						provider = { "n", 93456 },	-- Thassarian
						coord = { 55.9, 30.8, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							follower(584),	-- Thassarian
						},
					}),
					q(39818, {	-- Champion: Nazgrim
						sourceQuest = 43264,	-- Rise, Champions
						provider = { "n", 109890 },	-- Nazgrim
						coord = { 39.8, 68.2, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							follower(586),	-- Nazgrim
						},
					}),
					q(43265, {	-- Spread the Word
						sourceQuest = 43264,	-- Rise, Champions
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(43266, {	-- Recruiting the Troops
						sourceQuest = 43265,	-- Spread the Word
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							objective(1, {	-- 0/1 Train a Pack of Ghouls
								provider = { "n", 106388 },	-- Pack of Ghouls
								coord = { 99.2, 61.2, BROKEN_SHORE },
							}),
						},
					}),
					q(43267, {	-- Troops in the Field
						sourceQuest = 43266,	-- Recruiting the Troops
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(43268, {	-- Tech It Up A Notch
						sourceQuest = 43267,	-- Troops in the Field
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(43539, {	-- Salanar the Horseman
						sourceQuest = 43267,	-- Troops in the Field
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					-- Chap 1
					q(42533, {	-- The Ruined Kingdom
						sourceQuests = {
							43539,	-- Salanar the Horseman
							43268,	-- Tech It Up A Notch
						},
						provider = { "n", 93437 },	-- Highlord Darion Mograine
						coord = { 51.1, 50.5, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(42535, {	-- Death... and Decay
						sourceQuest = 42533,	-- The Ruined Kingdom
						provider = { "n", 107806 },	-- Prince Galen Trollbane
						coord = { 19.4, 67.3, ARATHI_HIGHLANDS },
						groups = {
							objective(1, {	-- 0/10 Witherbark Supplies defiled
								provider = { "o", 250650 },	-- Witherbark Supplies
								coord = { 17.6, 68.1, ARATHI_HIGHLANDS },
							}),
						},
					}),
					q(42534, {	-- Our Oldest Enemies
						sourceQuest = 42533,	-- The Ruined Kingdom
						provider = { "n", 107806 },	-- Prince Galen Trollbane
						coord = { 19.4, 67.3, ARATHI_HIGHLANDS },
						groups = {
							objective(1, {	-- 0/1 Head of Ojin'ba
								provider = { "i", 138142 },	-- Head of Ojin'ba
								coord = { 12.0, 69.6, ARATHI_HIGHLANDS },
								cr = 108236,	-- Ojin'ba <Witherbark Chieftess>
							}),
							objective(2, {	-- 0/15 Witherbark Trolls slain
								providers = {
									{ "n", 107792 },	-- Witherbark Witch Doctor
									{ "n", 107794 },	-- Witherbark Axe Thrower
									{ "n", 108235 },	-- Witherbark Trolls
									{ "n", 107793 },	-- Witherbark Headhunter
									{ "n", 107795 },	-- Witherbark Bloodrager
								},
							}),
						},
					}),
					q(42536, {	-- Regicide
						sourceQuests = {
							42535,	-- Death... and Decay
							42534,	-- Our Oldest Enemies
						},
						provider = { "n", 108042 },	-- Thassarian
						coord = { 19.6, 67.0, ARATHI_HIGHLANDS },
						groups = {
							objective(1, {	-- 0/1 Trol'Kalar
								provider = { "i", 138148 },	-- Trol'Kalar
								coord = { 21.6, 59.8, ARATHI_HIGHLANDS },
								cr = 108044,	-- Prince Galen Trollbane <Fallen Prince of Stromgarde>
							}),
						},
					}),
					q(42537, {	-- The King Rises
						sourceQuest = 42536,	-- Regicide
						provider = { "n", 108042 },	-- Thassarian
						coord = { 23.4, 61.4, ARATHI_HIGHLANDS },
						groups = {
							objective(2, {	-- 0/1 Trollbane raised
								provider = { "n", 108261 },	-- Trollbane raised
							}),
						},
					}),
					q(44243, {	-- Champion: Thoras Trollbane
						sourceQuest = 42537,	-- The King Rises
						provider = { "n", 113419 },	-- King Thoras Trollbane
						coord = { 59.5, 34.0, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							follower(838),	-- Thoras Trollbane
						},
					}),
					q(42708, {	-- A Personal Request
						sourceQuest = 42537,	-- The King Rises
						provider = { "n", 93456 },	-- Thassarian
						coord = { 56.0, 30.7, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						maps = { UNDERCITY },
						groups = {
							artifact(357),	-- Maw of the Damned
							artifact(376),	-- Blades of the Fallen Prince [Main Hand]
							-- artifact(376),	-- Blades of the Fallen Prince [Off Hand]
							artifact(390),	-- Apocalypse
						},
					}),
					q(44244, {	-- Champion: Koltira Deathweaver
						sourceQuest = 42708,	-- A Personal Request
						provider = { "n", 93453 },	-- Koltira Deathweaver
						coord = { 66.3, 64.6, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							follower(599),	-- Koltira Deathweaver
						},
					}),
					-- Chap 2
					q(43899, {	-- Steeds of the Damned
						sourceQuest = 42708,	-- A Personal Request
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(44082, {	-- Knights of the Ebon Blade
						sourceQuest = 42708,	-- A Personal Request
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(43571, {	-- Neltharion's Lair: Braid of the Underking
						sourceQuest = 42708,	-- A Personal Request
						provider = { "n", 111480 },	-- Salanar the Horseman
						coord = { 36.2, 56.1, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						maps = { 731 },	-- Neltharion's Lair
						groups = {
							objective(1, {	-- 0/1 Braid of the Underking
								provider = { "i", 139537 },	-- Braid of the Underking
								cr = 91007,	-- Dargrul <The Underking>
							}),
						},
					}),
					q(43572, {	-- Darkheart Thicket: The Nightmare Lash
						sourceQuest = 43571,	-- Neltharion's Lair: Braid of the Underking
						provider = { "n", 111480 },	-- Salanar the Horseman
						coord = { 36.2, 56.1, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						maps = { 733 },	-- Darkheart Thicket
						groups = {
							objective(1, {	-- 0/1 Nightmare Lash
								provider = { "i", 139538 },	-- Nightmare Lash
								cr = 99192,	-- Shade of Xavius
							}),
						},
					}),
					q(42818, {	-- The Scarlet Assault
						sourceQuests = {
							43572,	-- Darkheart Thicket: The Nightmare Lash
							44082,	-- Knights of the Ebon Blade
						},
						provider = { "n", 93437 },	-- Highlord Darion Mograine
						coord = { 51.1, 50.5, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							objective(1, {	-- 0/1 Travel to Scarlet Monastery
								provider = { "n", 114441 },	-- Travel to Scarlet Monestary
							}),
						},
					}),
					q(42821, {	-- Raising an Army
						sourceQuest = 42818,	-- The Scarlet Assault
						provider = { "n", 109221 },	-- Thassarian
						maps = { SCARLET_MONASTERY_DEATH_KNIGHT_CAMPAIGN, SCARLET_MONASTERY_DEATH_KNIGHT_CAMPAIGN_LEVEL2 },	-- Scarlet Monastery (Scenario Map)
						groups = {
							objective(1, {	-- 0/6 Mass graves raised
								provider = { "o", 251504 },	-- Mass Grave
							}),
						},
					}),
					q(42882, {	-- The Scarlet Massacre
						sourceQuest = 42818,	-- The Scarlet Assault
						provider = { "n", 109221 },	-- Thassarian
						maps = { SCARLET_MONASTERY_DEATH_KNIGHT_CAMPAIGN, SCARLET_MONASTERY_DEATH_KNIGHT_CAMPAIGN_LEVEL2 },	-- Scarlet Monastery (Scenario Map)
						groups = {
							objective(1, {	-- 0/16 Scarlet Crusaders slain
								providers = {
									{ "n", 108840 },	-- Scarlet Archer
									{ "n", 108842 },	-- Scarlet Cleric
									{ "n", 108844 },	-- Scarlet Evoker
									{ "n", 108841 },	-- Scarlet Champion
									{ "n", 108843 },	-- Scarlet Templar
									{ "n", 114253 },	-- Scarlet Champion
								},
							}),
						},
					}),
					q(42823, {	-- The Scarlet Commander
						sourceQuests = {
							42821,	-- Raising an Army
							42882,	-- The Scarlet Massacre
						},
						provider = { "n", 109221 },	-- Thassarian
						maps = { SCARLET_MONASTERY_DEATH_KNIGHT_CAMPAIGN, SCARLET_MONASTERY_DEATH_KNIGHT_CAMPAIGN_LEVEL2 },	-- Scarlet Monastery (Scenario Map)
						groups = {
							objective(1, {	-- 0/1 High Commander Goodchilde slain
								provider = { "n", 108837 },	-- High Commander Goodchilde
							}),
						},
					}),
					q(42824, {	-- The Zealot Rises
						sourceQuest = 42823,	-- The Scarlet Commander
						provider = { "n", 109221 },	-- Thassarian
						maps = { SCARLET_MONASTERY_DEATH_KNIGHT_CAMPAIGN, SCARLET_MONASTERY_DEATH_KNIGHT_CAMPAIGN_LEVEL2 },	-- Scarlet Monastery (Scenario Map)
						groups = {
							objective(1, {	-- 0/1 Whitemane raised
								provider = { "n", 109371 },	-- Whitemane raised
							}),
						},
					}),
					q(44245, {	-- Champion: High Inquisitor Whitemane
						sourceQuest = 42824,	-- The Zealot Rises
						provider = { "n", 113481 },	-- High Inquisitor Whitemane
						coord = { 44.8, 72.9, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							follower(839),	-- High Inquisitor Whitemane
						},
					}),
					-- Chap 3
					q(44286, {	-- Vault of the Wardens: A Masterpiece of Flesh
						sourceQuest = 42824,	-- The Zealot Rises
						provider = { "n", 93491 },	-- Lord Thorval
						coord = { 63.1, 69.4, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						maps = { 710, 711, 712 },	-- Vault of the Wardens
						groups = {
							objective(1, {	-- 0/1 Beating Fel-Heart
								provider = { "i", 141307 },	-- Beating Fel-Heart
								cr = 96015,	-- Inquisitor Tormentorum
							}),
							objective(2, {	-- 0/1 Demonic Entrails
								provider = { "i", 141308 },	-- Demonic Entrails
								cr = 95887,	-- Glazer
							}),
							objective(3, {	-- 0/1 Eye of the Warden
								provider = { "i", 141309 },	-- Eye of the Warden
								cr = 95888,	-- Cordana Felsong
							}),
						},
					}),
					q(44246, {	-- Champion: Rottgut
						sourceQuest = 44286,	-- Vault of the Wardens: A Masterpiece of Flesh
						provider = { "n", 108975 },	-- Rottgut
						coord = { 64.1, 69.5, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							i(139680),	-- Deathlord's Bracers
							follower(853),	-- Rottgut
						},
					}),
					q(43573, {	-- Advancing the War Effort
						sourceQuest = 42824,	-- The Zealot Rises
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(43928, {	-- Aggregates of Anguish
						sourceQuest = 42824,	-- The Zealot Rises
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(44690, {	-- A Thirst For Blood
						sourceQuest = 43573,	-- Advancing the War Effort
						provider = { "n", 93491 },	-- Lord Thorval
						coord = { 63.1, 69.4, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							objective(1, {	-- 0/3 Blood of Sargeras
								cost = {{ "i", 124124, 3 }},	-- 3x Blood of Sargeras
							}),
						},
					}),
					q(91615, {	-- A Thirst For Blood (Remix)
						sourceQuest = 43573,	-- Advancing the War Effort
						provider = { "n", 93491 },	-- Lord Thorval
						coord = { 63.1, 69.4, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						timeline = { ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END },
					}),
					q(43574, {	-- Maw of Souls: Maul of the Dead
						sourceQuests = {
							43573,	-- Advancing the War Effort
							43572,	-- Darkheart Thicket: The Nightmare Lash
						},
						provider = { "n", 111480 },	-- Salanar the Horseman
						coord = { 36.2, 56.1, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						maps = { 706, 707, 708 },	-- Maw of Souls
						groups = {
							objective(1, {	-- 0/1 Maul of the Dead
								providers = {
									{ "i", 140162 },	-- Maul of the Dead
									{ "o", 246036 },	-- Waterlogged Cache of Ancient Relics
								},
							}),
						},
					}),
					q(44282, {	-- Eye of Azshara: The Frozen Soul
						sourceQuest = 43928,	-- Aggregates of Anguish
						provider = { "n", 93555 },	-- Amal'thazad
						coord = { 58.1, 31.1, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						maps = { 713 },	-- Eye of Azshara
						groups = {
							objective(1, {	-- 0/1 Frozen Soul Pendant
								provider = { "i", 141302 },	-- Frozen Soul Pendant
								cr = 96028,	-- Wrath of Azshara
							}),
						},
					}),
					q(44247, {	-- Champion: Amal'thazad
						sourceQuest = 44282,	-- Eye of Azshara: The Frozen Soul
						provider = { "n", 93555 },	-- Amal'thazad
						coord = { 58.1, 31.1, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							follower(854),	-- Amal'thazad
						},
					}),
					q(43686, {	-- The Fourth Horseman
						sourceQuests = {
							44690,	-- A Thirst For Blood
							91615,	-- A Thirst For Blood (Remix)
							44286,	-- Vault of the Wardens: A Masterpiece of Flesh
							43574,	-- Maw of Souls: Maul of the Dead
							44282,	-- Eye of Azshara: The Frozen Soul
						},
						provider = { "n", 93437 },	-- Highlord Darion Mograine
						coord = { 51.6, 50.0, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							objective(1, {	-- 0/1 Arrive at Light's Hope Chapel
								provider = { "n", 109923 },	-- Arrive At Mograine
							}),
							objective(3, {	-- 0/1 Fourth Horseman raised
								provider = { "n", 112651 },	-- Fourth Horseman
							}),
							title(328),	-- Deathlord
							i(139673),	-- Deathlord's Chestguard
						},
					}),
					q(44248, {	-- Champion: Darion Mograine
						sourceQuest = 43686,	-- The Fourth Horseman
						provider = { "n", 113695 },	-- Highlord Darion Mograine
						coord = { 27.0, 28.9, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						groups = {
							follower(855),	-- Highlord Darion Mograine
						},
					}),
					--
					q(43407, {	-- A Hero's Weapon
						sourceQuest = 44248,	-- Champion: Darion Mograine
						provider = { "n", 93437 },	-- Highlord Darion Mograine
						coord = { 56.9, 58.5, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						groups = {
							artifact(358),	-- Maw of the Damned
							artifact(370),	-- Blades of the Fallen Prince [Main Hand]
							artifact(370),	-- Blades of the Fallen Prince [Off Hand]
							artifact(395),	-- Apocalypse
						},
					}),
					-- Interlude
					q(46030, {	-- An Urgent Warning
						sourceQuest = 43407,	-- A Hero's Weapon
						provider = { "n", 118433 },	-- Injured Ebon Knight
						coord = { 56.0, 30.7, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						timeline = { ADDED_7_1_5, REMOVED_7_2_0 },
						isBreadcrumb = true,
					}),
					q(46031, {	-- Investigate the Broken Shore
						sourceQuest = 46030,	-- An Urgent Warning
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						timeline = { ADDED_7_1_5, REMOVED_7_2_0 },
					}),
					-- 7.2.0
					q(45240, {	-- Making Preparations
						sourceQuests = {
							47137,	-- Champions of Legionfall
							-- #IF AFTER 7.2.0
							43407,	-- A Hero's Weapon
							-- #ELSE
							45998,	-- Investigate the Broken Shore
							-- #ENDIF
						},
						provider = { "n", 113695 },	-- Highlord Darion Mograine
						coord = { 27.0, 28.9, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						maps = { 823 },	-- Pit of Saron (Scenario Map)
					}),
					q(45398, {	-- Harnessing Power
						sourceQuest = 45240,	-- Making Preparations
						provider = { "n", 119539 },	-- Minerva Ravensorrow
						coord = { 47.8, 19.2, 823 },	-- Pit of Saron (Scenario Map)
						groups = {
							objective(1, {	-- 0/1 Rimefang's Harness
								provider = { "i", 143676 },	-- Rimefang's Harness
								cr = 116827,	-- Andjor Dragontamer
							}),
						},
					}),
					q(45399, {	-- Severing the Sveldrek
						sourceQuest = 45240,	-- Making Preparations
						provider = { "n", 119539 },	-- Minerva Ravensorrow
						coord = { 47.8, 19.2, 823 },	-- Pit of Saron (Scenario Map)
						groups = {
							objective(1, {	-- 0/8 Sveldrek risen
								provider = { "n", 119575 },	-- Risen Sveldrek
							}),
						},
					}),
					q(45331, {	-- Return to Acherus
						sourceQuests = {
							45398,	-- Harnessing Power
							45399,	-- Severing the Sveldrek
						},
						provider = { "n", 119539 },	-- Minerva Ravensorrow
						coord = { 47.8, 19.2, 823 },	-- Pit of Saron (Scenario Map)
					}),
					q(44775, {	-- The Peak of Bones
						sourceQuest = 45331,	-- Return to Acherus
						provider = { "n", 113695 },	-- Highlord Darion Mograine
						coord = { 27.0, 28.9, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						groups = {
							objective(1, {	-- 0/1 Teleporter slain
								provider = { "n", 116565 },	-- Teleporter
							}),
							objective(2, {	-- 0/1 Speak with Grimwing
								provider = { "n", 93465 },	-- Grimwing <Flight Master>
								coord = { 97.4, 56.0, BROKEN_SHORE },
							}),
						},
					}),
					q(46305, {	-- Thorim's Flame
						sourceQuest = 44775,	-- The Peak of Bones
						provider = { "n", 116737 },	-- Minerva Ravensorrow (mobileNPC)
						coord = { 51.3, 84.3, STORMHEIM },
						groups = {
							objective(1, {	-- 0/1 Drekirjar Shrine-Keeper convinced
								provider = { "n", 119647 },	-- Drekirjar Shrine-Keeper
								coord = { 47.8, 83.0, STORMHEIM },
							}),
						},
					}),
					q(44783, {	-- From Bones They Rise
						sourceQuest = 44775,	-- The Peak of Bones
						provider = { "n", 116737 },	-- Minerva Ravensorrow (mobileNPC)
						coord = { 51.3, 84.3, STORMHEIM },
						groups = {
							objective(1, {	-- 0/4 Deceased Thorignir revived
								provider = { "n", 115283 },	-- Deceased Thorignir
							}),
						},
					}),
					q(44787, {	-- The Bonemother
						sourceQuests = {
							44783,	-- From Bones They Rise
							46305,	-- Thorim's Flame
						},
						provider = { "n", 116737 },	-- Minerva Ravensorrow (mobileNPC)
						maps = { STORMHEIM },
						groups = {
							objective(2, {	-- 0/1 Daumyr slain
								provider = { "n", 115284 },	-- Daumyr <Broodmother of Bones>
								coord = { 50.8, 84.2, STORMHEIM },
							}),
						},
					}),
					q(45243, {	-- On Daumyr's Wings
						sourceQuest = 44787,	-- The Bonemother
						provider = { "n", 113695 },	-- Highlord Darion Mograine
						coord = { 27.0, 28.9, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						groups = {
							objective(1, {	-- 0/1 Daumyr mounted
								provider = { "n", 116130 },	-- Daumyr <Broodmother of Bones>
								coord = { 97.0, 56.2, BROKEN_SHORE },
							}),
						},
					}),
					q(45103, {	-- We Ride!
						sourceQuest = 45243,	-- On Daumyr's Wings
						provider = { "n", 116128 },	-- Highlord Darion Mograine
						coord = { 51.6, 21.8, BROKEN_SHORE },
						groups = {
							objective(2, {	-- 0/100 Demons killed
								providers = {
									{ "n", 116138 },	-- Wrathguard Soulbreaker
									{ "n", 116276 },	-- Chaosborn Champion
									{ "n", 116267 },	-- Chaosbolt Felweaver
									{ "n", 116286 },	-- Felguard Legionnaire
								},
								coords = {
									{ 56.8, 34.8, BROKEN_SHORE },
									{ 55.8, 36.4, BROKEN_SHORE },
									{ 56.6, 34.6, BROKEN_SHORE },
								},
							}),
						},
					}),
					q(46050, {	-- Champion: Minerva Ravensorrow
						sourceQuest = 45103,	-- We Ride!
						qg = 95900,	-- Minerva Ravensorrow
						coord = { 25.6, 34.2, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						groups = { follower(1003) },	-- Minerva Ravensorrow
					}),
					q(46719, {	-- Amal'thazad's Message
						sourceQuest = 46050,	-- Champion: Minerva Ravensorrow
						provider = { "n", 117573 },	-- Dread Commander Thalanor
						coord = { 43.4, 62.7, BROKEN_SHORE },
					}),
					q(46720, {	-- Frozen Memories
						sourceQuest = 46719,	-- Amal'thazad's Message
						provider = { "n", 93555 },	-- Amal'thazad
						coord = { 58.1, 31.1, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
					}),
					q(46812, {	-- Draconic Secrets
						sourceQuest = 46720,	-- Frozen Memories
						coord = { 44.7, 4.4, ICECROWN },
						maps = { 860 },	-- The Ruby Sanctum (Scenario Map)
						groups = {
							objective(1, {	-- 0/1 Trizormu interrogated
								provider = { "n", 27938 },	-- Trizormu <Trade Goods>
								coord = { 60.2, 54.8, DRAGONBLIGHT },
							}),
							objective(2, {	-- 0/1 Steward Tariolstrasz interrogated
								provider = { "n", 26443 },	-- Tariolstrasz <Steward of Wyrmrest Temple>
								coord = { 57.8, 54.2, DRAGONBLIGHT },
							}),
							objective(3, {	-- 0/1 Ruby Sanctum infiltrated
								provider = { "n", 120220 },	-- Ruby Keeper
							}),
						},
					}),
					q(46813, {	-- The Lost Glacier
						sourceQuest = 46812,	-- Draconic Secrets
						maps = {
							860,	-- The Ruby Sanctum (Scenario Map)
							871,	-- The Lost Glacier (Scenario Map)
						},
						groups = {
							mount(229387),	-- Deathlord's Vilebrood Vanquisher (MOUNT!)
						},
					}),
					-- Misc
					q(43877, {	-- Hitting the Books
						provider = { "n", 97111 },	-- Illanna Dreadmoore <Ebon Blade Archivist>
						coord = { 49.8, 56.2, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						timeline = { ADDED_7_0_3, REMOVED_7_3_0 },
					}),
					q(46108, {	-- Knowledge is Power
						sourceQuest = 43877,	-- Hitting the Books
						provider = { "n", 97111 },	-- Illanna Dreadmoore <Ebon Blade Archivist>
						coord = { 49.8, 56.2, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						timeline = { ADDED_7_1_5, REMOVED_7_3_0 },
					}),
					q(46125, {	-- Furthering Knowledge
						sourceQuest = 46108,	-- Knowledge is Power
						provider = { "n", 97111 },	-- Illanna Dreadmoore <Ebon Blade Archivist>
						coord = { 49.8, 56.2, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						timeline = { ADDED_7_1_5, REMOVED_7_3_0 },
					}),
					q(46789, {	-- Further Advancement
						sourceQuest = 45103,	-- We Ride!
						provider = { "n", 93568 },	-- Siouxsie the Banshee
						coord = { 49.7, 51.3, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						timeline = { ADDED_7_2_0 },
						groups = {
							objective(1, {	-- 0/1 Talk to Archivist Zubashi
								provider = { "n", 97485 },	-- Archivist Zubashi <Class Hall Upgrades>
								coord = { 48.2, 53.4, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
							}),
						},
					}),
				}),
				n(SPECIAL, {
					gt(433, {	-- Brothers in Arms
						q(44231, {	-- Champion Armaments
							sourceQuest = 43268,	-- Tech It Up A Notch
							provider = { "n", 110410 },	-- Dead Collector Bane
							coord = { 51.7, 32.4, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						}),
					}),
					gt(432, {	-- Unholy Reclamation / Frost Wyrm
						q(44234, {	-- Unleashing our Wrath
							sourceQuest = 43268,	-- Tech It Up A Notch
							provider = { "n", 111634 },	-- Winter Payne
							coord = { 26.3, 23.4, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
							timeline = { ADDED_7_0_3, REMOVED_8_0_1 },
						}),
					}),
					o(252395, {	-- Deathcharger Hitching Post
						questID = 43579,
						isDaily = true,
						groups = {
							i(139502),	-- Reins of the Deathcharger
						},
					}),
				}),
				n(VENDORS, {
					n(93550, {	-- Quartermaster Ozorg
						coord = { 44.2, 37.5, ACHERUS_THE_EBON_HOLD_THE_HEART_OF_ACHERUS },
						sym = { { "select", "itemID", 143727 } },	-- Champion's Salute (TOY!)
						groups = {
							i(34649),	-- Acherus Knight's Gauntlets
							i(34651),	-- Acherus Knight's Girdle
							i(34648),	-- Acherus Knight's Greaves
							i(34652),	-- Acherus Knight's Hood
							i(34656),	-- Acherus Knight's Legplates
							i(34655),	-- Acherus Knight's Pauldrons
							i(34659),	-- Acherus Knight's Shroud
							i(34650),	-- Acherus Knight's Tunic
							i(34653),	-- Acherus Knight's Wristguard
							i(250114, {	-- Acherus Worktable (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 500 } },
							}),
							i(38662),	-- Bladed Ebon Amulet
							i(38663),	-- Blood-Soaked Saronite Plated Spaulders
							i(38667),	-- Bloodbane's Gauntlets of Command
							i(140538),	-- Broadaxe of the Ebon Blade
							i(174485, { timeline = { ADDED_8_3_0 } }),	-- Burning Greatsword of the Ebon Blade
							i(174662, { timeline = { ADDED_8_3_0 } }),	-- Burning Saber of the Ebon Blade
							i(34657),	-- Choker of Damnation
							i(38147),	-- Corrupted Band
							i(174486, { timeline = { ADDED_8_3_0 } }),	-- Crimson Greatsword of the Ebon Blade
							i(174659, { timeline = { ADDED_8_3_0 } }),	-- Crimson Saber of the Ebon Blade
							i(140935, { cost = { { "c", ORDER_RESOURCES, 2000 } } }),	-- Deathlord's Armor Kit
							i(139680, {	-- Deathlord's Bracers
								cost = 5000000,	-- 500g
							}),
							i(139673, {	-- Deathlord's Chestguard
								cost = 5000000,	-- 500g
							}),
							i(139675, {	-- Deathlord's Gauntlets
								cost = 5000000,	-- 500g
							}),
							i(139679, {	-- Deathlord's Girdle
								cost = 5000000,	-- 500g
							}),
							i(139674, {	-- Deathlord's Greatboots
								cost = 5000000,	-- 500g
							}),
							i(140963, { cost = { { "c", ORDER_RESOURCES, 4000 } } }),	-- Deathlord's Greater Armor Kit
							i(139676, {	-- Deathlord's Helm
								cost = 5000000,	-- 500g
							}),
							i(139677, {	-- Deathlord's Legguards
								cost = 5000000,	-- 500g
							}),
							i(140962, { cost = { { "c", ORDER_RESOURCES, 500 } } }),	-- Deathlord's Lesser Armor Kit
							i(139678, {	-- Deathlord's Mantle
								cost = 5000000,	-- 500g
							}),
							i(250124, {	-- Ebon Blade Banner (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 1000 } },
							}),
							i(250112, {	-- Ebon Blade Planning Map (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 1500 } },
							}),
							i(250113, {	-- Ebon Blade Tome (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 500 } },
							}),
							i(250115, {	-- Ebon Blade Weapon Rack (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 1200 } },
							}),
							i(38669),	-- Engraved Saronite Legplates
							i(174488, { timeline = { ADDED_8_3_0 } }),	-- Freezing Greatsword of the Ebon Blade
							i(174660, { timeline = { ADDED_8_3_0 } }),	-- Freezing Saber of the Ebon Blade
							i(38633),	-- Greataxe of the Ebon Blade
							i(38661),	-- Greathelm of the Scourge Champion
							i(38632),	-- Greatsword of the Ebon Blade
							i(38670),	-- Greaves of the Slaughter
							i(38672),	-- Keleseth's Signet Ring
							i(34661),	-- Massacre Sword
							i(136796),	-- Necrophile Tome: Corpse Exploder (CI!)
							i(34658),	-- Plague Band
							i(38666),	-- Plated Saronite Bracers
							i(250123, {	-- Replica Acherus Soul Forge (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 2500 } },
							}),
							i(260584, {	-- Replica Libram of the Dead (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 2000 } },
							}),
							i(38707),	-- Runed Spellblade
							i(38665),	-- Saronite War Plate
							i(39322),	-- Shroud of the North Wind
							i(38675),	-- Signet of the Dark Brotherhood
							i(39320),	-- Sky Darkener's Shroud of Blood
							i(38664),	-- Sky Darkener's Shroud of the Unholy
							i(38674),	-- Soul Harvester's Charm
							i(38668),	-- The Plaguebringer's Girdle
							i(174487, { timeline = { ADDED_8_3_0 } }),	-- Unholy Greatsword of the Ebon Blade
							i(174661, { timeline = { ADDED_8_3_0 } }),	-- Unholy Saber of the Ebon Blade
							i(38671),	-- Valanar's Signet Ring
							i(140554),	-- Warsword of the Ebon Blade
							i(40775, {	-- Winged Steed of the Ebon Blade (MOUNT!)
								cost = 10000000,	-- 1,000g
							}),
						},
					}),
					n(121752, {	-- Slimy
						sourceQuest = 46813,	-- The Lost Glacier
						coord = { 54.8, 28.9, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
						groups = {
							i(147539, {	-- Bloodbrood Whelpling (PET!)
								sourceQuest = 46813,	-- The Lost Glacier
								cost = { { "c", ORDER_RESOURCES, 1000 } },
								timeline = { ADDED_7_2_0 },
							}),
							i(147540, {	-- Frostbrood Whelpling (PET!)
								sourceQuest = 46813,	-- The Lost Glacier
								cost = { { "c", ORDER_RESOURCES, 1000 } },
								timeline = { ADDED_7_2_0 },
							}),
							i(147541, {	-- Vilebrood Whelpling (PET!)
								sourceQuest = 46813,	-- The Lost Glacier
								cost = { { "c", ORDER_RESOURCES, 1000 } },
								timeline = { ADDED_7_2_0 },
							}),
						},
					}),
				}),
			},
		})),
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	n(CLASS_HALL, {
		cl(DEATHKNIGHT, bubbleDownSelf({ classes = { DEATHKNIGHT } }, {
			q(40936),	-- Tracking: Revil Convinced - triggered during "Apocalypse" (questID 40930)
			q(44587),	-- Tracking Quest: Fallen Steeds A - completed the "Fallen Steeds: Saddle of the Frozen Crown" mission
			q(44588),	-- Tracking Quest: Fallen Steeds B - completed the "Fallen Steeds: The Baron's Saddle" mission
			q(44589),	-- Tracking Quest: Fallen Steeds C - completed the "Fallen Steeds: Saddle of the Headless Horseman" mission
			q(44590),	-- Tracking Quest: Fallen Steeds D - completed the "Fallen Steeds: Saddle of the Huntsman" mission
			q(44591),	-- Tracking Quest: Fallen Steeds E - completed the "Fallen Steeds: Reins of Shadow" mission
			q(44592),	-- Tracking Quest: Unholy Attainment A - completed the "Unholy Attainment: Essence of Undeath" mission
			q(44593),	-- Tracking Quest: Unholy Attainment B - completed the "Unholy Attainment: Essence of Fear" mission
			q(44594),	-- Tracking Quest: Unholy Attainment C - completed the "Unholy Attainment: Essence of Shadow" mission
			q(44595),	-- Tracking Quest: Unholy Attainment D - completed the "Unholy Attainment: Essence of Hatred" mission
			q(44596),	-- Tracking Quest: Unholy Attainment E - completed the "Unholy Attainment: Essence of Darkness" mission
			q(44637),	-- Track Quest: 7.0 Class Hall - Death Knight - Pacing Mission 1 (Ch 1.5) - triggers when "Salanar the Horseman" mission is completed
		})),
	}),
}));
