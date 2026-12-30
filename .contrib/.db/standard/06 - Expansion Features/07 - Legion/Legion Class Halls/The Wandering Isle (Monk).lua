-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local CLICK_THIS_ONCE_PER_DAY_DESCRIPTION = createLocalizationString({
	readable = "Click this once per day.",
	constant = "CLICK_THIS_ONCE_PER_DAY_DESCRIPTION",
	export = true,
	text = {
		en = "Click this once per day.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "每天点击一次。",
		-- TODO: tw = "",
	},
});
local YOU_CAN_GET_THIS_QUEST_AFTER_TAKING_THE_DESCRIPTION = createLocalizationString({
	readable = "You can get this quest after taking the flight to Tian Monastery during The Defense of...",
	constant = "YOU_CAN_GET_THIS_QUEST_AFTER_TAKING_THE_DESCRIPTION",
	export = true,
	text = {
		en = "You can get this quest after taking the flight to Tian Monastery during |cffffff00The Defense of Tian Monastery|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在|cffffff00保卫天禅寺|r期间搭乘飞往天禅寺的飞行坐骑后，你可以获得此任务。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.LEGION, {
	n(CLASS_HALL, {
		timeline = { ADDED_7_0_3 },
		groups = {
			cl(MONK, bubbleDownSelf({ classes = { MONK } }, {
				maps = { THE_WANDERING_ISLE },
				groups = {
					n(ACHIEVEMENTS, {
						timeline = { ADDED_11_2_7 },
						groups = {
							ach(42292, {	-- Hidden Potential of the Grandmaster
								i(262619),	-- Replica Forge of the Roaring Mountain (DECOR!)
							}),
							ach(60967, {	-- Legendary Research of Five Dawns
								i(256679),	-- Replica Chronicle of Ages (DECOR!)
							}),
							ach(60986, {	-- Raise an Army for the Temple of Five Dawns
								i(248942),	-- Five Dawns Planning Table (DECOR!)
							}),
							ach(42275, {	-- The Grandmaster's Campaign
								i(248958),	-- Monastery Gong (DECOR!)
							}),
						},
					}),
					n(ARTIFACTS, {
						cl(MONK, BREWMASTER, {
							gt(254, {	-- Brewhouse
								description = CLICK_THIS_ONCE_PER_DAY_DESCRIPTION,
								questID = 43974,
								isDaily = true,
								coord = { 55.0, 56.5, THE_WANDERING_ISLE },
								groups = {
									i(139561, {	-- Legend of the Monkey King
										artifact(959),	-- Fu Zan, the Wanderer's Companion
									}),
									i(140295),	-- Badgercharm Brew
									i(140288),	-- Bubblebelly Brew
									i(140293),	-- Exploding Cask
									i(140291),	-- Featherfoot Brew
									i(140289),	-- Lungfiller Brew
									i(140290),	-- Seastrider Brew
									i(140256),	-- Skysinger Brew
									i(140287),	-- Stoutheart Brew
									i(140253),	-- Swiftpad Brew
									i(140292),	-- Tumblerun Brew
								},
							}),
						}),
					}),
					n_TrainingFollowers({
						follower(702),	-- Echo of Chi-Ji
						follower(701),	-- Echo of Niuzao
						follower(703),	-- Echo of Xuen
						follower(1051),	-- Masters of Serenity
						follower(1052),	-- Masters of Serenity
						follower(1053),	-- Masters of Serenity
						follower(1054),	-- Masters of Serenity
						follower(627),	-- Ox Adepts
						follower(689),	-- Ox Adepts
						follower(690),	-- Ox Adepts
						follower(772),	-- Ox Adepts
						follower(622),	-- Ox Initiates
						follower(625),	-- Ox Initiates
						follower(626),	-- Ox Initiates
						follower(773),	-- Ox Initiates
						follower(628),	-- Ox Masters
						follower(695),	-- Ox Masters
						follower(696),	-- Ox Masters
						follower(774),	-- Ox Masters
						follower(630),	-- Tiger Adepts
						follower(691),	-- Tiger Adepts
						follower(692),	-- Tiger Adepts
						follower(776),	-- Tiger Adepts
						follower(629),	-- Tiger Initates
						follower(655),	-- Tiger Initates
						follower(656),	-- Tiger Initates
						follower(775),	-- Tiger Initates
						follower(631),	-- Tiger Masters
						follower(693),	-- Tiger Masters
						follower(694),	-- Tiger Masters
						follower(777),	-- Tiger Masters
					}),
					n(QUESTS, {
						-- Intro
						q(12103, {	-- Before the Storm
							provider = { "n", 98519 },	-- Initiate Da-Nel
							maps = { LEGION_DALARAN },
							-- Available, last check: 8.3
							groups = {
								objective(2, {	-- 0/1 Travel to Peak of Serenity by Zen Pilgrimage or Dalaran portal
									provider = { "n", 98514 },	-- Pilgrimage
								}),
								objective(3, {	-- 0/1 Speak with Master Hight
									provider = { "n", 97778 },	-- Master Hight <Grand Master>
									coord = { 48.6, 43.2, KUN_LAI_SUMMIT },
								}),
							},
						}),
						q(40236, {	-- The Dawning Light
							sourceQuests = { 12103 },	-- Before The Storm
							provider = { "n", 99181 },	-- Fearsome Jang
							coord = { 51.3, 54.4, THE_WANDERING_ISLE },
							groups = {
								objective(1, {	-- 0/1 Accompany Fearsome Jang
									provider = { "n", 99181 },	-- Fearsome Jang <Senior Master Tiger>
									coord = { 51.2, 54.4, THE_WANDERING_ISLE_STARTING_ZONE },
								}),
							},
						}),
						-- Artifact
						q(40636, {	-- Prepare To Strike
							sourceQuests = { 40236 },	-- The Dawning Light
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.4, THE_WANDERING_ISLE },
						}),
						q(43973, {	-- Two Paths, Two Weapons
							sourceQuests = { 40636 },	-- Prepare to Strike
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.5, THE_WANDERING_ISLE },
						}),
						q(44424, {	-- Three Paths, Three Weapons
							sourceQuests = { 43973 },	-- Two Paths, Two Weapons
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.4, THE_WANDERING_ISLE },
						}),
						cl(MONK, BREWMASTER, {
							q(42762, {	-- The Wanderer's Companion
								sourceQuests = {
									40636,	-- Prepare To Strike
									43973,	-- Two Paths, Two Weapons
									44424,	-- Three Paths, Three Weapons
								},
								sourceQuestNumRequired = 1,
								provider = { "n", 100438 },	-- Iron-Body Ponshu
								coord = { 51.4, 48.5, THE_WANDERING_ISLE },
								groups = {
									objective(1, {	-- 0/1 Speak with Tak-Tak
										provider = { "n", 101880 },	-- Tak-Tak
										coord = { 45.0, 25.0, THE_JADE_FOREST },
									}),
								},
							}),
							q(42768, {	-- The Riddle of Purity
								sourceQuests = { 42762 },	-- The Wanderer's Companion
								provider = { "n", 108700 },	-- The Monkey King
								coord = { 41.6, 27.4, THE_JADE_FOREST },
								qi = 173703,	-- Purity Jug (PQI!)
								groups = {
									objective(1, {	-- 0/1 Pure Water Core
										provider = { "i", 138477 },	-- Pure Water Core
										coord = { 63.0, 26.0, VALLEY_OF_THE_FOUR_WINDS },
										cr = 108848,	-- Water Spirit
									}),
								},
							}),
							q(42766, {	-- The Riddle of the Barrel
								sourceQuests = { 42762 },	-- The Wanderer's Companion
								provider = { "n", 108700 },	-- The Monkey King
								coord = { 41.6, 27.4, THE_JADE_FOREST },
								groups = {
									objective(1, {	-- 0/1 Odd Smelling Brew
										providers = {
											{ "i", 138624 },	-- Odd Smelling Brew
											{ "o", 251337 },	-- Barrel of Odd Smelling Brew
										},
										coord = { 51.5, 64.5, VALLEY_OF_THE_FOUR_WINDS },
									}),
								},
							}),
							q(42767, {	-- The Riddle of the Land
								sourceQuests = { 42762 },	-- The Wanderer's Companion
								provider = { "n", 108700 },	-- The Monkey King
								coord = { 41.6, 27.4, THE_JADE_FOREST },
								qi = 173704,	-- Granary Jug (PQI!)
								groups = {
									objective(1, {	-- 0/5 Sack of Roasted Grain
										providers = {
											{ "i", 138623 },	-- Sack of Roasted Grain
											{ "o", 251422 },	-- Sack of Roasted Grain
											{ "o", 251424 },	-- Sack of Roasted Grain
										},
										coords = {
											{ 51.1, 60.8, VALLEY_OF_THE_FOUR_WINDS },
											{ 51.3, 63.3, VALLEY_OF_THE_FOUR_WINDS },
											{ 51.3, 64.9, VALLEY_OF_THE_FOUR_WINDS },
											{ 51.7, 62.5, VALLEY_OF_THE_FOUR_WINDS },
											{ 52.3, 64.8, VALLEY_OF_THE_FOUR_WINDS },
											{ 52.6, 63.5, VALLEY_OF_THE_FOUR_WINDS },
											{ 53.1, 60.8, VALLEY_OF_THE_FOUR_WINDS },
										},
									}),
									i(173704, {	-- Granary Jug (QI!)
										timeline = { ADDED_9_0_1 },
									}),
								},
							}),
							q(42957, {	-- Journey to the East
								sourceQuests = {
									42766,	-- The Riddle of the Barrel
									42767,	-- The Riddle of the Land
									42768,	-- The Riddle of Purity
								},
								provider = { "n", 109049 },	-- The Monkey King
								maps = { VALLEY_OF_THE_FOUR_WINDS },
								groups = {
									i(173706, {	-- Jade Jug (QI!)
										timeline = { ADDED_9_0_1 },
									}),
								},
							}),
							q(42868, {	-- The Monkey King's Challenge
								sourceQuests = { 42957 },	-- Journey to the East
								provider = { "n", 109187 },	-- The Monkey King
								coord = { 55.3, 58.1, THE_JADE_FOREST },
								groups = {
									objective(1, {	-- 0/1 Brewpot Set
										provider = { "o", 251490 },	-- Campfire
										coord = { 55.3, 58.4, THE_JADE_FOREST },
									}),
								},
							}),
							q(42765, {	-- The Trial at the Temple
								sourceQuests = { 42868 },	-- The Monkey King's Challenge
								provider = { "n", 109187 },	-- The Monkey King
								coord = { 55.4, 58.3, THE_JADE_FOREST },
								maps = { 791, 792 },	-- Temple of the Jade Serpent (Scenario Map)
								groups = {
									o(251605, {	-- Fu Zan, the Wanderer's Companion
										i(128938, {	-- Fu Zan, the Wanderer's Companion
											ItemAppearanceModifierID = 9,
											groups = { artifact(289) },	-- Fu Zan, the Wanderer's Companion
										}),
									}),
								},
							}),
						}),
						cl(MONK, MISTWEAVER, {
							q(41003, {	-- The Emperor's Gift
								sourceQuests = {
									40636,	-- Prepare To Strike
									43973,	-- Two Paths, Two Weapons
									44424,	-- Three Paths, Three Weapons
								},
								sourceQuestNumRequired = 1,
								provider = { "n", 100438 },	-- Iron-Body Ponshu
								coord = { 51.4, 48.4, THE_WANDERING_ISLE },
								maps = { 728 },	-- Terrace of Endless Spring (Scenario Map)
								groups = {
									objective(1, {	-- 0/1 Speak with Tak-Tak
										provider = { "n", 101880 },	-- Tak-Tak
										coord = { 45.0, 25.0, THE_JADE_FOREST },
									}),
									objective(2, {	-- 0/1 Acquire Sheilun
										provider = { "n", 102479 },	-- Sheilun <Staff of the Mists>
									}),
									o(256913, {
										coord = { 39.6, 48.0, 728 },	-- Terrace of Endless Spring (Scenario Map)
										groups = {
											i(128937, {	-- Sheilun, Staff of the Mists
												ItemAppearanceModifierID = 9,
												groups = { artifact(123) },	-- Sheilun, Staff of the Mists
											}),
										},
									}),
								},
							}),
						}),
						cl(MONK, WINDWALKER, {
							q(40569, {	-- The Legend of the Sands
								sourceQuests = {
									40636,	-- Prepare To Strike
									43973,	-- Two Paths, Two Weapons
									44424,	-- Three Paths, Three Weapons
								},
								sourceQuestNumRequired = 1,
								provider = { "n", 100438 },	-- Iron-Body Ponshu
								coord = { 51.4, 48.5, THE_WANDERING_ISLE },
								groups = {
									objective(1, {	-- 0/1 Speak with Li Li Stormstout
										provider = { "n", 100475 },	-- Li Li Stormstout
										coord = { 49.2, 58.6, THE_WANDERING_ISLE_STARTING_ZONE },
									}),
								},
							}),
							q(40633, {	-- Off To Adventure!
								sourceQuests = { 40569 },	-- The Legend of the Sands
								provider = { "n", 100475 },	-- Li Li Stormstout
								coord = { 49.2, 58.6, THE_WANDERING_ISLE },
								groups = {
									objective(1, {	-- 0/1 Ride Li Li's kite to Ramkahen
										provider = { "n", 102531 },	-- Li Li's Kite
										coord = { 50.6, 58.6, THE_WANDERING_ISLE_STARTING_ZONE },
									}),
								},
							}),
							q(40634, {	-- Thunder on the Sands
								sourceQuests = { 40633 },	-- Off To Adventure!
								provider = { "n", 47684 },	-- King Phaoris
								coord = { 54.9, 32.8, ULDUM },
								groups = {
									objective(1, {	-- 0/1 Essence of the Whirlwind
										provider = { "i", 132560 },	-- Essence of the Whirlwind
										coord = { 45.6, 14.4, ULDUM },
										cr = 100556,	-- Nader
									}),
								},
							}),
							q(40570, {	-- Into The Heavens
								sourceQuests = { 40634 },	-- Thunder on the Sands
								provider = { "n", 47684 },	-- King Phaoris
								coord = { 54.9, 32.8, ULDUM },
								maps = { 716 },	-- Skywall (Scenario Map)
								groups = {
									objective(1, {	-- 0/1 Use the Essence of the Whirlwind
										provider = { "n", 100668 },	-- Mystical Whirlwind
									}),
									objective(2, {	-- 0/1 Obtain the Fists of the Heavens
										provider = { "i", 132745 },	-- Essence of the Whirlwind
									}),
									o(248086, {	-- Fists of the Heavens
										coord = { 35.7, 82.9, 716 },	-- Skywall (Scenario Map)
										groups = {
											i(128940, {	-- Fists of the Heavens [Main Hand]
												ItemAppearanceModifierID = 9,
												groups = { artifact(290) },	-- Fists of the Heavens [Main Hand]
											}),
										},
									}),
									i(133948, {	-- Fists of the Heavens [Off Hand]
										ItemAppearanceModifierID = 9,
										groups = { artifact(290) },	-- Fists of the Heavens [Off Hand]
									}),
								},
							}),
						}),
						q(44249, {	-- Inner Sanctuary
							sourceQuests = {
								42765,	-- The Trial at the Temple
								41003,	-- The Emperor's Gift
								40570,	-- Into The Heavens
							},
							sourceQuestNumRequired = 1,
							provider = { "n", 112338 },	-- Caydori Brightstar
							coord = { 50.3, 59.0, THE_WANDERING_ISLE },
							groups = { i(139734) },	-- Grandmaster's Crown
						}),
						q(40793, {	-- A Matter of Planning
							sourceQuests = {
								42765,	-- The Trial at the Temple
								41003,	-- The Emperor's Gift
								40570,	-- Into The Heavens
							},
							sourceQuestNumRequired = 1,
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.5, THE_WANDERING_ISLE },
						}),
						q(40698, {	-- Purity of Form
							sourceQuests = { 40793 },	-- A Matter of Planning
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.5, THE_WANDERING_ISLE },
							timeline = { REMOVED_8_0_1 },
						}),
						-- Start Zone
						q(40795, {	-- The Fight Begins
							sourceQuests = {
								-- #if BEFORE BFA
								40698,	-- Purity of Form
								-- #else
								40793,	-- A Matter of Planning
								-- #endif
							},
							provider = { "n", 99179 },	-- Master Hsu
							coord = { 52.8, 59.7, THE_WANDERING_ISLE },
						}),
						-- Learn Mission Table & Research
						q(42186, {	-- Growing Power
							sourceQuests = { 40795 },	-- The Fight Begins
							provider = { "n", 112696 },	-- Initiate Da-Nel
							maps = { LEGION_DALARAN },
							isBreadcrumb = true,
						}),
						q(42187, {	-- Rise, Champions
							sourceQuests = { 42186 },	-- Growing Power
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.5, THE_WANDERING_ISLE },
						}),
						q(41115, {	-- Champion: Chen Stormstout
							sourceQuests = { 42187 },	-- Rise, Champions
							provider = { "n", 102820 },	-- Chen Stormstout
							coord = { 55.2, 57.1, THE_WANDERING_ISLE },
							groups = { follower(596) },	-- Chen Stormstout
						}),
						q(40704, {	-- Champion: Li Li Stormstout
							sourceQuests = { 42187 },	-- Rise, Champions
							provider = { "n", 101046 },	-- Li Li Stormstout
							coord = { 49.1, 58.6, THE_WANDERING_ISLE },
							groups = { follower(588) },	-- Li Li Stormstout
						}),
						q(41945, {	-- Tianji of the Ox
							sourceQuests = {
								40704,	-- Champion: Li Li Stormstout
								41115,	-- Champion: Chen Stormstout
							},
							provider = { "n", 99179 },	-- Master Hsu
							coord = { 52.7, 59.6, THE_WANDERING_ISLE },
						}),
						q(41946, {	-- Building our Troops
							sourceQuests = { 41945 },	-- Tianji of the Ox
							provider = { "n", 99179 },	-- Master Hsu
							coord = { 52.8, 59.6, THE_WANDERING_ISLE },
						}),
						q(42210, {	-- Scrolls of Knowledge
							sourceQuests = { 41946 },	-- Building Our Troops
							provider = { "n", 99179 },	-- Master Hsu
							coord = { 52.8, 59.7, THE_WANDERING_ISLE },
						}),
						q(42191, {	-- Tech It Up A Notch
							sourceQuests = { 42210 },	-- Scrolls of Knowledge
							provider = { "n", 99179 },	-- Master Hsu
							coord = { 52.8, 59.6, THE_WANDERING_ISLE },
						}),
						-- Chapter 1
						q(41905, {	-- Report from Tian Monastery
							sourceQuests = { 42191 },	-- Tech It Up a Notch
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.5, THE_WANDERING_ISLE },
							groups = { i(140483) },	-- Jade Fragment
						}),
						q(41728, {	-- The Defense of Tian Monastery
							sourceQuests = { 41905 },	-- Report From Tian Monastery
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.4, THE_WANDERING_ISLE },
							groups = {
								objective(1, {	-- 0/1 Speak to Tak-Tak
									provider = { "n", 104976 },	-- Tak-Tak's Kite
								}),
							},
						}),
						q(41729, {	-- Slowing the Spread
							description = YOU_CAN_GET_THIS_QUEST_AFTER_TAKING_THE_DESCRIPTION,
							sourceQuests = { 41905 },	-- Report from Tian Monastery
							provider = { "n", 104745 },	-- Instructor Myang
							coord = { 38.3, 25.8, THE_JADE_FOREST },
							groups = {
								objective(1, {	-- 0/3 Fel Spreaders destroyed
									provider = { "n", 104823 },	-- Fel Spreader
									coord = { 41.6, 23.8, THE_JADE_FOREST },
								}),
							},
						}),
						q(41730, {	-- Desperate Strike
							sourceQuests = { 41728 },	-- The Defense of Tian Monastery
							provider = { "n", 104784 },	-- Taran Zhu
							coord = { 38.9, 25.1, THE_JADE_FOREST },
							groups = {
								objective(1, {	-- 0/20 Demons slain
									providers = {
										{ "n", 104754 },	-- Felspreader Imp
										{ "n", 104758 },	-- Felguard Invader
									},
									coord = { 41.6, 23.6, THE_JADE_FOREST },
								}),
							},
						}),
						q(41731, {	-- Storm, Earth, and Fire
							sourceQuests = { 41728 },	-- The Defense of Tian Monastery
							provider = { "n", 104784 },	-- Taran Zhu
							coord = { 38.9, 25.1, THE_JADE_FOREST },
							groups = {
								objective(2, {	-- 0/5 Fel Fires put out
									provider = { "n", 104841 },	-- Fel Fire
								}),
								objective(3, {	-- 0/5 Tainted Ale barrels destroyed
									provider = { "n", 104834 },	-- Tainted Ale
									coord = { 41.6, 25.2, THE_JADE_FOREST },
								}),
							},
						}),
						q(41732, {	-- The Hand of Keletress
							sourceQuests = {
								41730,	-- Desperate Strike
								41729,	-- Slowing the Spread
								41731,	-- Storm, Earth, and Fire
							},
							provider = { "n", 104850 },	-- The Monkey King
							coord = { 42.0, 25.5, THE_JADE_FOREST },
							groups = {
								objective(1, {	-- 0/1 Skola Greatsword slain
									provider = { "n", 104756 },	-- Skola Greatsword <Tideskorn Captain>
									coord = { 44.0, 25.0, THE_JADE_FOREST },
								}),
							},
						}),
						q(41733, {	-- Rebuilding the Order
							sourceQuests = { 41732 },	-- The Hand of Keletress
							provider = { "n", 104744 },	-- High Elder Cloudfall
							coord = { 45.4, 25.0, THE_JADE_FOREST },
							groups = {
								objective(1, {	-- 0/1 Speak to Tak-Tak
									provider = { "n", 104976 },	-- Tak-Tak's Kite
								}),
								artifact(342),	-- Fu Zan, the Wanderer's Companion
								artifact(511),	-- Sheilun, Staff of the Mists
								artifact(530),	-- Fists of the Heavens [Main Hand]
								-- artifact(530),	-- Fists of the Heavens [Off Hand]
							},
						}),
						q(43319, {	-- The Way of the Tiger
							sourceQuests = { 41733 },	-- Rebuilding the Order
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.4, THE_WANDERING_ISLE },
						}),
						q(41734, {	-- Champion: Taran Zhu
							sourceQuests = { 43319 },	-- The Way of the Tiger
							provider = { "n", 104984 },	-- Taran Zhu <Lord of the Shado-Pan>
							coord = { 51.1, 49.5, THE_WANDERING_ISLE },
							groups = { follower(603) },	-- Taran Zhu
						}),
						q(41735, {	-- Champion: The Monkey King
							sourceQuests = { 43319 },	-- The Way of the Tiger
							provider = { "n", 102902 },	-- The Monkey King
							coord = { 51.1, 49.5, THE_WANDERING_ISLE },
							groups = { follower(602) },	-- The Monkey King
						}),
						-- Chapter 2
						q(43062, {	-- Further Training
							sourceQuests = { 41733 },	-- Rebuilding the Order
							provider = { "n", 104744 },	-- High Elder Cloudfall
							coord = { 52.5, 57.8, THE_WANDERING_ISLE },
						}),
						q(41907, {	-- Appropriations
							sourceQuests = { 41733 },	-- Rebuilding the Order
							provider = { "n", 104744 },	-- High Elder Cloudfall
							coord = { 52.5, 57.8, THE_WANDERING_ISLE },
						}),
						q(41909, {	-- Tracking the Tideskorn
							sourceQuests = { 41733 },	-- Rebuilding the Order
							provider = { "n", 104744 },	-- High Elder Cloudfall
							coord = { 52.5, 57.8, THE_WANDERING_ISLE },
						}),
						q(43054, {	-- An Ample Stockpile
							sourceQuests = { 41907 },	-- Appropriations
							provider = { "n", 98945 },	-- Lao Shu
							coord = { 49.0, 58.3, THE_WANDERING_ISLE },
						}),
						q(43061, {	-- Silkweave Bandages
							altQuests = { 43054 },	-- An Ample Stockpile
							provider = { "n", 98945 },	-- Lao Shu
							coord = { 49.0, 58.4, THE_WANDERING_ISLE },
							repeatable = true,	-- repeatable quest during "An Ample Stockpile"
							groups = {
								objective(1, {	-- 0/5 Silkweave Bandage
									provider = { "i", 133940 },	-- Silkweave Bandage
								}),
							},
						}),
						q(43058, {	-- Spiced Rib Roast
							altQuests = { 43054 },	-- An Ample Stockpile
							provider = { "n", 98945 },	-- Lao Shu
							coord = { 49.0, 58.4, THE_WANDERING_ISLE },
							repeatable = true,	-- repeatable quest during "An Ample Stockpile"
							groups = {
								objective(1, {	-- 0/5 Spiced Rib Roast
									provider = { "i", 133564 },	-- Spiced Rib Roast
								}),
							},
						}),
						q(43060, {	-- Highmountain Salmon
							altQuests = { 43054 },	-- An Ample Stockpile
							provider = { "n", 98945 },	-- Lao Shu
							coord = { 49.0, 58.4, THE_WANDERING_ISLE },
							repeatable = true,	-- repeatable quest during "An Ample Stockpile"
							groups = {
								objective(1, {	-- 0/5 Highmountain Salmon
									provider = { "i", 124109 },	-- Highmountain Salmon
									crs = {
										95935,	-- Ormgul the Pestilent
										97793,	-- Flamescale
									},
								}),
							},
						}),
						-- Chapter 3
						q(41849, {	-- The Iron Fist
							sourceQuests = {
								43062,	-- Further Training
								41909,	-- Tracking the Tideskorn
								43054,	-- An Ample Stockpile
							},
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.4, THE_WANDERING_ISLE },
						}),
						q(41850, {	-- The Master of Swords
							sourceQuests = { 41849 },	-- The Iron Fist
							provider = { "n", 105045 },	-- Angus Ironfist
							coord = { 62.9, 59.5, STORMHEIM },
							groups = {
								objective(1, {	-- 0/1 Free Sylara Steelsong
									provider = { "n", 105054 },	-- Sylara Steelsong
									coord = { 64.2, 57.4, STORMHEIM },
								}),
								objective(2, {	-- 0/1 Dravax's Key
									provider = { "i", 136406 },	-- Dravax's Key
									coord = { 65.4, 57.8, STORMHEIM },
									cr = 97890,	-- Dravax
								}),
							},
						}),
						q(41851, {	-- Quelling the Tide
							sourceQuests = { 41850 },	-- The Master of Swords
							provider = { "n", 105088 },	-- Sylara Steelsong
							coord = { 64.2, 57.0, STORMHEIM },
							groups = {
								objective(1, {	-- 0/16 Gates of Valor enemies slain
									providers = {
										{ "n", 95620 },	-- Servant of Skovald
										{ "n", 97825 },	-- Felskorn Cleaver
										{ "n", 97942 },	-- Ravathes
										{ "n", 105129 },	-- Soulgazer
										{ "n", 113171 },	-- Felskorn Cleaver
										{ "n", 97816 },	-- Felskorn Zealot
										{ "n", 97851 },	-- Felskorn Chosen
										{ "n", 97944 },	-- Muorg
										{ "n", 112479 },	-- Felskorn Oathbinder
										{ "n", 97821 },	-- Felskorn Oathbinder
										{ "n", 97859 },	-- Karuas
										{ "n", 112480 },	-- Servant of Skovald
									},
								}),
							},
						}),
						q(41852, {	-- No Monk Left Behind
							sourceQuests = { 41850 },	-- The Master of Swords
							provider = { "n", 105072 },	-- Angus Ironfist
							coord = { 64.2, 57.0, STORMHEIM },
							groups = {
								objective(1, {	-- 0/6 Tortured Prisoners freed
									provider = { "n", 105107 },	-- Broken Temple Prisoner
									coord = { 66.6, 68.2, STORMHEIM },
								}),
							},
						}),
						q(41853, {	-- Zero to Hiro
							sourceQuests = { 41850 },	-- The Master of Swords
							provider = { "n", 105072 },	-- Angus Ironfist
							coord = { 64.2, 57.0, STORMHEIM },
							groups = {
								objective(1, {	-- 0/1 Storm Brew stolen
									provider = { "n", 105105 },	-- Storm Brew
									coord = { 67.0, 64.0, STORMHEIM },
								}),
								objective(2, {	-- 0/1 Rescue Hiro
									provider = { "n", 105057 },	-- Hiro
									coord = { 66.6, 70.2, STORMHEIM },
								}),
								objective(3, {	-- 0/1 Soulgazer slain
									provider = { "n", 105129 },	-- Soulgazer
									coord = { 66.8, 70.2, STORMHEIM },
								}),
							},
						}),
						q(41854, {	-- Brick by Brick
							sourceQuests = {
								41851,	-- Quelling the Tide
								41852,	-- No Monk Left Behind
								41853,	-- Zero to Hiro
							},
							provider = { "n", 105152 },	-- Hiro
							maps = { STORMHEIM },
							groups = { i(139738) },	-- Grandmaster's Cuffs
						}),
						q(41737, {	-- Champion: Hiro
							sourceQuests = { 41854 },	-- Brick by Brick
							provider = { "n", 105058 },	-- Hiro
							coord = { 51.8, 49.6, THE_WANDERING_ISLE },
							groups = { follower(606) },	-- Hiro
						}),
						q(41738, {	-- Champion: Sylara Steelsong
							sourceQuests = { 41854 },	-- Brick by Brick
							provider = { "n", 105056 },	-- Sylara Steelsong
							coord = { 51.8, 49.6, THE_WANDERING_ISLE },
							groups = { follower(604) },	-- Sylara Steelsong
						}),
						q(41736, {	-- Champion: Angus Ironfist
							sourceQuests = { 41854 },	-- Brick by Brick
							provider = { "n", 105046 },	-- Angus Ironfist
							coord = { 51.8, 49.6, THE_WANDERING_ISLE },
							groups = { follower(605) },	-- Angus Ironfist
						}),
						-- Chapter 4
						q(41038, {	-- The Mead Master
							sourceQuests = {
								41736,	-- Champion: Angus Ironfist
								41737,	-- Champion: Hiro
								41738,	-- Champion: Sylara Steelsong
							},
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.4, THE_WANDERING_ISLE },
							groups = {
								objective(1, {	-- 0/1 Speak to Aegira
									provider = { "n", 102843 },	-- Aegira <Apprentice>
									coord = { 63.0, 21.2, STORMHEIM },
								}),
							},
						}),
						q(41039, {	-- Stolen Knowledge
							sourceQuests = { 41038 },	-- The Mead Master
							provider = { "n", 102843 },	-- Aegira
							coord = { 62.1, 20.2, STORMHEIM },
							groups = {
								objective(5, {	-- 0/1 Storm Brew Recipe
									provider = { "i", 133995 },	-- Storm Brew Recipe
									coord = { 44.6, 72.2, STORMHEIM },
									cr = 102852,	-- Morjirn
								}),
							},
						}),
						q(41910, {	-- Freya's Spring
							sourceQuests = { 41039 },	-- Stolen Knowledge
							qgs = {
								102843,	-- Aegira (Broken Temple Brewmaster)
								102996,	-- Aegira (Broken Temple Brewmaster)
							},
							maps = { STORMHEIM },
						}),
						q(41040, {	-- Halls of Valor: The Brewmaster
							sourceQuests = { 41039 },	-- Stolen Knowledge
							qgs = {
								102843,	-- Aegira (Broken Temple Brewmaster)
								102996,	-- Aegira (Broken Temple Brewmaster)
							},
							maps = { 703, 704, 705 },	-- Halls of Valor
						}),
						q(41911, {	-- Amaranthine Hops
							sourceQuests = { 41039 },	-- Stolen Knowledge
							provider = { "n", 102996 },	-- Aegira (Broken Temple Brewmaster)
							maps = { STORMHEIM },
							groups = {
								objective(1, {	-- 0/1 Fleuris Asterleaf spoken to
									provider = { "n", 109738 },	-- Fleuris Asterleaf <Herb Trader>
									coord = { 56.2, 73.8, VALSHARAH },
								}),
								objective(3, {	-- 0/1 Amaranthine Hops
									provider = { "i", 139033 },	-- Amaranthine Hops
								}),
							},
						}),
						q(41086, {	-- A Peaceful World
							sourceQuests = { 41911 },	-- Amaranthine Hops
							provider = { "n", 102820 },	-- Chen Stormstout
							coord = { 55.2, 57.0, THE_WANDERING_ISLE },
						}),
						q(43151, {	-- Making a Trade
							sourceQuests = { 41911 },	-- Amaranthine Hops (technically part of this quest)
							provider = { "n", 109738 },	-- Fleuris Asterleaf
							maps = { VALSHARAH },
							groups = {
								objective(1, {	-- 0/20 Stonehide Leather
									cost = {{ "i", 124113, 20 }},	-- 20x Stonehide Leather
								}),
							},
						}),
						q(41059, {	-- Halls of Valor: Odyn's Cauldron
							sourceQuests = { 41040 },	-- Halls of Valor: The Brewmaster
							provider = { "n", 103049 },	-- Melba
							maps = { 703, 704, 705 },	-- Halls of Valor
							groups = {
								objective(1, {	-- 0/1 Odyn's Cauldron
									providers = {
										{ "i", 134005 },	-- Odyn's Cauldron
										{ "o", 246953 },	-- Odyn's Cauldron
									},
								}),
							},
						}),
						q(32442, {	-- Impending Danger
							sourceQuests = {
								41059,	-- Halls of Valor: Odyn's Cauldron
								41086,	-- A Peaceful World
								41910,	-- Freya's Spring
							},
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.4, THE_WANDERING_ISLE },
						}),
						q(41087, {	-- Storm Brew
							sourceQuests = { 32442 },	-- Impending Danger
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.4, THE_WANDERING_ISLE },
							groups = {
								objective(1, {	-- 0/1 Speak to Tak-Tak
									provider = { "n", 109850 },	-- Tak-Tak's Kite
								}),
								objective(6, {	-- 0/1 Lady Keletress slain
									provider = { "n", 104755 },	-- Lady Keletress <Sister of Anguish>
									coord = { 27.2, 65.4, THE_WANDERING_ISLE_STARTING_ZONE },
								}),
								title(329),	-- Grandmaster <Name>
								i(139731),	-- Grandmaster's Tunic
								i(142056),	-- Arcanum of the Order
								i(142063),	-- Dusk of the Order
								i(142058),	-- Fel Ward of the Order
								i(142059),	-- Flame of the Order
								i(142064),	-- Gale Wind of the Order
								i(142057),	-- Heartbeat of the Order
								i(142060),	-- Icy Core of the Order
								i(142061),	-- Iron Will of the Order
								i(142055),	-- Light of the Order
								i(142062),	-- Prosperity of the Order
							},
						}),
						q(41739, {	-- Champion: Aegira
							qgs = {
								105226,	-- Aegira <Brewmaster>
								102855,	-- Aegira <Brewmaster>
							},
							coords = {
								{ 31.1, 40.5, THE_WANDERING_ISLE },	-- Next to Storm Brew turn-in
								{ 55.3, 57.3, THE_WANDERING_ISLE },	-- If you leave Storm Brew turn-in area without doing this quest
							},
							groups = { follower(607) },	-- Aegira
						}),
						q(43359, {	-- A Hero's Weapon
							sourceQuests = { 41087 },	-- Storm Brew
							provider = { "n", 100438 },	-- Iron-Body Ponshu
							coord = { 51.4, 48.5, THE_WANDERING_ISLE },
							groups = {
								artifact(337),	-- Fu Zan, the Wanderer's Companion
								artifact(512),	-- Sheilun, Staff of the Mists
								artifact(533),	-- Fists of the Heavens [Main Hand]
								-- artifact(533),	-- Fists of the Heavens [Off Hand]
							},
						}),
						-- Interlude
						q(46024, {	-- An Urgent Warning
							sourceQuest = 43359,	-- A Hero's Weapon
							provider = { "n", 118430 },	-- Injured Initiate
							coord = { 51.2, 58.8, THE_WANDERING_ISLE },
							timeline = { ADDED_7_1_5, REMOVED_7_2_0 },
							isBreadcrumb = true,
						}),
						q(46025, {	-- Investigate the Broken Shore
							sourceQuest = 46024,	-- An Urgent Warning
							provider = { "n", 99179 },	-- Master Hsu <Mission Master>
							coord = { 52.8, 59.6, THE_WANDERING_ISLE },
							timeline = { ADDED_7_1_5, REMOVED_7_2_0 },
						}),
						-- 7.2.0
						q(45440, {	-- A Brewing Situation
							sourceQuests = {
								47137,	-- Champions of Legionfall
								-- #IF AFTER 7.2.0
								43359,	-- A Hero's Weapon
								-- #ELSE
								46025,	-- Investigate the Broken Shore
								-- #ENDIF
							},
							provider = { "n", 116929 },	-- Brewmaster Blanche
							coord = { 51.4, 48.6, THE_WANDERING_ISLE },
							timeline = { ADDED_7_2_0 },
						}),
						q(45404, {	-- Panic at the Brewery
							sourceQuests = { 45440 },	-- A Brewing Situation
							qgs = {
								119664,	-- Brewer Almai
								116900,	-- Brewer Almai
							},
							coord = { 51.3, 48.5, THE_WANDERING_ISLE },
							timeline = { ADDED_7_2_0 },
							maps = { 872, 873, 874 },	-- Stormstout Brewery (Scenario Map)
							groups = {
								o(266951, {	-- Barrel of Storm Brew
									i(143731),	-- Barrel of Storm Brew (QI!)
								}),
							},
						}),
						q(45459, {	-- Storming the Legion
							sourceQuests = { 45404 },	-- Panic at the Brewery
							provider = { "n", 119765 },	-- Spirit of Brewmaster Blanche
							coord = { 51.5, 48.5, THE_WANDERING_ISLE },
							timeline = { ADDED_7_2_0 },
						}),
						q(45574, {	-- Fel Ingredients
							sourceQuests = { 45459 },	-- Storming the Legion
							provider = { "n", 117305 },	-- Brewer Almai
							coord = { 53.6, 53.3, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/5 Vial of Liquid Felflame
									providers = {
										{ "i", 146310 },	-- Vial of Liquid Felflame
										{ "o", 268448 },	-- Fel Cauldron
									},
									coords = {
										{ 57.3, 43.5, BROKEN_SHORE },
										{ 57.3, 46.6, BROKEN_SHORE },
										{ 57.3, 52.0, BROKEN_SHORE },
										{ 57.9, 44.8, BROKEN_SHORE },
										{ 59.3, 51.9, BROKEN_SHORE },
										{ 59.5, 52.3, BROKEN_SHORE },
										{ 59.7, 50.5, BROKEN_SHORE },
										{ 59.9, 44.8, BROKEN_SHORE },
										{ 59.9, 45.6, BROKEN_SHORE },
										{ 60.1, 44.4, BROKEN_SHORE },
										{ 60.5, 52.2, BROKEN_SHORE },
										{ 60.8, 48.9, BROKEN_SHORE },
										{ 60.9, 42.1, BROKEN_SHORE },
										{ 62.2, 38.4, BROKEN_SHORE },
									},
								}),
								objective(2, {	-- 0/3 Flask of Fel Blood
									provider = { "i", 146311 },	-- Flask of Fel Blood
									crs = {
										117255,	-- Felskorn Warbringer
										119837,	-- Felskorn Infuser
										120376,	-- Felskorn Initiate
										121334,	-- Felskorn Initiate
										121335,	-- Felskorn Infuser
										121338,	-- Felskorn Warbringer
									},
								}),
								objective(3, {	-- 0/3 Demonic Ash
									provider = { "i", 146312 },	-- Demonic Ash
									crs = {
										117186,	-- Vengeful Wrathguard
										117278,	-- Felfire Incinerator
										121336,	-- Felfire Incinerator
									},
								}),
							},
						}),
						q(45545, {	-- Barrel Toss
							sourceQuests = { 45459 },	-- Storming the Legion
							provider = { "n", 117305 },	-- Brewer Almai
							coord = { 53.6, 53.3, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
							qi = 146308,	-- Barrel of Storm Brew (PQI!)
							groups = {
								objective(1, {	-- 0/5 Fel Brew Spreader slain
									provider = { "n", 117201 },	-- Fel Brew Spreader
									coord = { 57.6, 49.0, BROKEN_SHORE },
								}),
							},
						}),
						q(45449, {	-- Alchemist Korlya
							sourceQuests = { 45459 },	-- Storming the Legion
							provider = { "n", 117305 },	-- Brewer Almai
							coord = { 53.6, 53.3, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/1 Alchemist Korlya slain
									provider = { "n", 117277 },	-- Alchemist Korlya
									coord = { 61.2, 42.2, BROKEN_SHORE },
								}),
							},
						}),
						q(46320, {	-- Hope For a Cure
							sourceQuests = {
								45574,	-- Fel Ingredients
								45449,	-- Alchemist Korlya
								45545,	-- Barrel Toss
							},
							provider = { "n", 117305 },	-- Brewer Almai
							coord = { 53.6, 53.4, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
						}),
						q(45442, {	-- Not Felling Well
							sourceQuests = { 46320 },	-- Hope For a Cure
							provider = { "n", 119765 },	-- Spirit of Brewmaster Blanche
							coord = { 50.5, 57.8, THE_WANDERING_ISLE },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(2, {	-- 0/1 Curative Brew
									provider = { "i", 146401 },	-- Curative Brew
								}),
							},
						}),
						q(45771, {	-- A Time for Everything
							sourceQuests = { 45442 },	-- Not Felling Well
							provider = { "n", 119765 },	-- Spirit of Brewmaster Blanche
							coord = { 50.5, 57.8, THE_WANDERING_ISLE },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/1 Iron-Body Ponshu cured
									provider = { "i", 146401 },	-- Curative Brew
								}),
							},
						}),
						q(45790, {	-- Champion: Almai
							sourceQuests = { 45771 },	-- A Time for Everything
							provider = { "n", 117504 },	-- Brewer Almai
							coord = { 51.6, 48.5, THE_WANDERING_ISLE },
							timeline = { ADDED_7_2_0 },
							groups = { follower(998) },	-- Brewer Almai
						}),
						q(46353, {	-- Master Who?
							sourceQuest = 45790,	-- Champion: Almai
							provider = { "n", 118214 },	-- Yiska
							coord = { 44.9, 62.0, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
						}),
						q(46341, {	-- The Tale of Ban-Lu
							sourceQuests = { 46353 },	-- Master Who?
							provider = { "n", 120758 },	-- Master Bu
							coord = { 32.3, 43.3, THE_WANDERING_ISLE },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/1 Listen to Master Bu's Story
									provider = { "n", 120758 },	-- Master Bu
									coord = { 32.2, 43.2, THE_WANDERING_ISLE_STARTING_ZONE },
								}),
							},
						}),
						q(46342, {	-- Return to the Broken Peak
							sourceQuests = { 46341 },	-- The Tale of Ban-Lu
							provider = { "n", 120758 },	-- Master Bu
							coord = { 32.3, 43.3, THE_WANDERING_ISLE },
							timeline = { ADDED_7_2_0 },
						}),
						q(46343, {	-- The Trail of Ban-Lu
							sourceQuests = { 46342 },	-- Return to the Broken Peak
							provider = { "n", 120722 },	-- Master Bu
							coord = { 47.3, 41.7, KUN_LAI_SUMMIT },
							timeline = { ADDED_7_2_0 },
						}),
						q(46344, {	-- Smelly's Luckydo
							sourceQuests = { 46343 },	-- The Trail of Ban-Lu
							provider = { "n", 120744 },	-- Smelly Mountaintop
							coord = { 47.9, 49.0, KUN_LAI_SUMMIT },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/3 Part of Smelly's Luckydo
									provider = { "i", 147314 },	-- Part of Smelly's Luckydo
									crs = {
										120797,	-- Dookya
										120798,	-- Hozen Crag-Leaper
										120799,	-- Hozen Snowthumper
									},
								}),
							},
						}),
						q(46346, {	-- The Shadow of Ban-Lu
							sourceQuests = { 46344 },	-- Smelly's Luckydo
							provider = { "n", 120722 },	-- Master Bu
							coord = { 47.9, 48.8, KUN_LAI_SUMMIT },
							timeline = { ADDED_7_2_0 },
						}),
						q(46347, {	-- Clean-up on Aisle Sha
							sourceQuests = { 46346 },	-- The Shadow of Ban-Lu
							provider = { "n", 120722 },	-- Master Bu
							coord = { 36.5, 48.2, KUN_LAI_SUMMIT },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/1 Speak with Commander Shen-li
									provider = { "n", 120747 },	-- Commander Shen-Li
									coord = { 36.8, 47.6, KUN_LAI_SUMMIT },
								}),
								objective(2, {	-- 0/100% Squish Sha Remnants
									provider = { "n", 120768 },	-- Manifestation of Anger
									coord = { 35.2, 43.0, KUN_LAI_SUMMIT },
								}),
							},
						}),
						q(46348, {	-- The River to Ban-Lu
							sourceQuests = { 46347 },	-- Clean-up on Aisle Sha
							provider = { "n", 120722 },	-- Master Bu
							coord = { 36.5, 48.3, KUN_LAI_SUMMIT },
							timeline = { ADDED_7_2_0 },
						}),
						q(46349, {	-- Lilies for Ryuli
							sourceQuests = { 46348 },	-- The River to Ban-Lu
							provider = { "n", 120726 },	-- Waterspeaker Ryuli
							coord = { 74.4, 88.7, KUN_LAI_SUMMIT },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/6 Moon Lily
									providers = {
										{ "i", 147313 },	-- Moon Lily
										{ "o", 268813 },	-- Moon Lily
									},
									coords = {
										{ 72.6, 43.1, KUN_LAI_SUMMIT },
										{ 72.7, 37.4, KUN_LAI_SUMMIT },
										{ 72.7, 38.9, KUN_LAI_SUMMIT },
										{ 73.0, 44.1, KUN_LAI_SUMMIT },
										{ 73.2, 37.6, KUN_LAI_SUMMIT },
										{ 73.4, 45.6, KUN_LAI_SUMMIT },
										{ 74.1, 47.2, KUN_LAI_SUMMIT },
										{ 74.3, 47.9, KUN_LAI_SUMMIT },
									},
								}),
							},
						}),
						q(46350, {	-- The Trial of Ban-Lu
							sourceQuests = { 46349 },	-- Lilies for Ryuli
							provider = { "n", 120726 },	-- Waterspeaker Ryuli
							coord = { 73.9, 88.9, KUN_LAI_SUMMIT },
							timeline = { ADDED_7_2_0 },
							groups = { mount(229385) },	-- Ban-Lu, Grandmaster's Companion (MOUNT!)
						}),
						-- Misc
						q(43881, {	-- Hitting the Books
							provider = { "n", 106942 },	-- Lorewalker Cho <Head Archivist>
							coord = { 46.8, 46.8, THE_WANDERING_ISLE },
							timeline = { REMOVED_7_3_0 },
						}),
						q(46144, {	-- Knowledge is Power
							sourceQuest = 43881,	-- Hitting the Books
							provider = { "n", 106942 },	-- Lorewalker Cho <Head Archivist>
							coord = { 46.8, 46.8, THE_WANDERING_ISLE },
							timeline = { ADDED_7_1_5, REMOVED_7_3_0 },
						}),
						q(46157, {	-- Furthering Knowledge
							sourceQuest = 46144,	-- Knowledge is Power
							provider = { "n", 106942 },	-- Lorewalker Cho <Head Archivist>
							coord = { 46.8, 46.8, THE_WANDERING_ISLE },
							timeline = { ADDED_7_1_5, REMOVED_7_3_0 },
						}),
						q(46785, {	-- Further Advancement
							sourceQuests = { 45771 },	-- A Time for Everything
							provider = { "n", 99179 },	-- Master Hsu
							coord = { 52.8, 59.6, THE_WANDERING_ISLE },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/1 Talk to Number Nine Jia
									provider = { "n", 98939 },	-- Number Nine Jia <Class Hall Upgrades>
									coord = { 53.0, 59.6, THE_WANDERING_ISLE_STARTING_ZONE },
								}),
							},
						}),
					}),
					n(SPECIAL,{
						gt(257, {	-- Celestial Favor
							q(44239, {	-- Echo of a Celestial
								sourceQuests = { 42191 },	-- Tech It Up a Notch
								provider = { "n", 106538 },	-- Tianili
								coord = { 54.4, 58.8, THE_WANDERING_ISLE },
							}),
						}),
						gt(256, {	-- One with Destiny
							q(44238, {	-- Meditations on Fate
								sourceQuests = { 42191 },	-- Tech It Up a Notch
								provider = { "n", 110817 },	-- Yushi
								coord = { 53.4, 57.8, THE_WANDERING_ISLE },
							}),
						}),
					}),
					n(VENDORS, {
						n(112338, {	-- Caydori Brightstar <Purveyor of Rare Goods>
							coord = { 50.3, 59.0, THE_WANDERING_ISLE },
							sym = {{"select","itemID",143727}},	-- Champion's Salute (TOY!)
							groups = {
								i(267372, {	-- Banner of Five Dawns (DECOR!)
									timeline = { ADDED_12_0_7 },
									cost = { { "c", ORDER_RESOURCES, 250 } },
								}),
								i(248942, {	-- Five Dawns Planning Table (DECOR!)
									sourceAchievement = 60986,	-- Raise an Army for the Temple of Five Dawns
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 2000 } },
								}),
								i(248936, {	-- Five Dawns Shrine of the Smoking Fish (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 150 } },
								}),
								i(248935, {	-- Five Dawns Weapon Rack (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 150 } },
								}),
								i(140543),	-- Fist of the Broken Temple
								i(140940, {	-- Grandmaster's Armor Kit
									cost = { { "c", ORDER_RESOURCES, 2000 } },
								}),
								i(139734, {	-- Grandmaster's Crown
									cost = 5000000,	-- 500g
								}),
								i(139738, {	-- Grandmaster's Cuffs
									cost = 5000000,	-- 500g
								}),
								i(139732, {	-- Grandmaster's Footwraps
									cost = 5000000,	-- 500g
								}),
								i(140973, {	-- Grandmaster's Greater Armor Kit
									cost = { { "c", ORDER_RESOURCES, 4000 } },
								}),
								i(139735, {	-- Grandmaster's Legguards
									cost = 5000000,	-- 500g
								}),
								i(140972, {	-- Grandmaster's Lesser Armor Kit
									cost = { { "c", ORDER_RESOURCES, 500 } },
								}),
								i(139733, {	-- Grandmaster's Palms
									cost = 5000000,	-- 500g
								}),
								i(139736, {	-- Grandmaster's Shoulderguards
									cost = 5000000,	-- 500g
								}),
								i(139731, {	-- Grandmaster's Tunic
									cost = 5000000,	-- 500g
								}),
								i(139737, {	-- Grandmaster's Waistband
									cost = 5000000,	-- 500g
								}),
								i(136800),	-- Meditation Manual: Zen Flight (CI!)
								i(248958, {	-- Monastery Gong (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 350 } },
								}),
								i(256679, {	-- Replica Chronicle of Ages (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 400 } },
								}),
								i(262619, {	-- Replica Forge of the Roaring Mountain (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 500 } },
								}),
								i(140564),	-- Rod of the Broken Temple
								i(140551),	-- Staff of the Broken Temple
							},
						}),
						n(99154, {	-- Mei Chele
							coord = { 54.9, 62.4, THE_WANDERING_ISLE },
							groups = {
								i(147542, {	-- Ban-Fu, Cub of Ban-Lu (PET!)
									sourceQuest = 46350,	-- The Trial of Ban-Lu
									timeline = { ADDED_7_2_0 },
									cost = { { "c", ORDER_RESOURCES, 1000 } },
								}),
							},
						}),
					}),
				},
			})),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	n(CLASS_HALL, {
		cl(MONK, bubbleDownSelf({ classes = { MONK } }, {
			q(40127),	-- Da-Nel's Quest - Da-Nel sends you from Dalaran to Peak of Serenity
			q(40655),	-- Li Li - hopping on kite during "Off to Adventure!" (questID 40633)
			q(40516),	-- The Dawning Bit - triggered after accepting "The Dawning Light" (questID 40236)
			q(46939, { timeline = { ADDED_7_2_0 } }),	-- Monk Finale - Ban-Lu mount cutscene
			q(44646),	-- Tracking Quest: 7.0 Class Hall - Monk - Pacing Mission 1 - Unlocks Ch 2
			q(44647),	-- Tracking Quest: 7.0 Class Hall - Monk - Pacing Mission 3A-6 - Unlocks Final Quest - completed the "Impending Danger" mission
			q(43129),	-- Tracking Quest: Freya's Spring 1 - completed the "Freya's Spring: The Mountain" mission
			q(43130),	-- Tracking Quest: Freya's Spring 2 - completed the "Freya's Spring: Snowblind Mesa" mission
			q(43131),	-- Tracking Quest: Freya's Spring 3 - completed the "Freya's Spring: The Mountain King" mission
			q(43132),	-- Tracking Quest: Freya's Spring 4 - completed the "Freya's Spring: Ice Furies" mission
			q(43133),	-- Tracking Quest: Freya's Spring 5 - completed the "Freya's Spring: Harpy Mother" mission
			q(41812),	-- Tracking Quest: Saw Boss Cinematic - cinematic during "The Hand of Keletress" (questID 41732)
			q(43065),	-- Tracking Quest: Vrykul Scouting 1 - completed the "Tracking the Tideskorn: Highlands" mission
			q(43066),	-- Tracking Quest: Vrykul Scouting 2 - completed the "Tracking the Tideskorn: Restless Dead" mission
			q(43067),	-- Tracking Quest: Vrykul Scouting 3 - completed the "Tracking the Tideskorn: Savage Beasts" mission
			q(43068),	-- Tracking Quest: Vrykul Scouting 4 - completed the "Tracking the Tideskorn: The Gates of Valor" mission
			q(43069),	-- Tracking Quest: Vrykul Scouting 5 - completed the "Tracking the Tideskorn: Storm Drakes" mission
		})),
	}),
}));
