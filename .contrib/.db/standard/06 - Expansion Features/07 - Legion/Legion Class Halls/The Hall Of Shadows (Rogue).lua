-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local YOU_NEED_TO_FIRST_COLLECT_THE_TWO_BINDINGS_DESCRIPTION = createLocalizationString({
	readable = "You need to first collect the two bindings and then be in Outlaw spec to get this quest.",
	constant = "YOU_NEED_TO_FIRST_COLLECT_THE_TWO_BINDINGS_DESCRIPTION",
	export = true,
	text = {
		en = "You need to first collect the two bindings and then be in Outlaw spec to get this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你需要先收集两件束缚物，然后切换到狂徒专精才能接到此任务。",
		-- TODO: tw = "",
	},
});
local IF_THE_USER_INTERFACE_FAILS_TO_SHOW_YOU_DESCRIPTION = createLocalizationString({
	readable = "If the User Interface fails to show you where the detonator is, go to 29.7 79.5.",
	constant = "IF_THE_USER_INTERFACE_FAILS_TO_SHOW_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "If the User Interface fails to show you where the detonator is, go to 29.7 79.5.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果用户界面未能显示引爆器的位置，请前往29.7 79.5。",
		-- TODO: tw = "",
	},
});
local YOU_GET_THESE_COINS_FROM_COMPLETING_MISSIONS_WITH_DESCRIPTION = createLocalizationString({
	readable = "You get these coins from completing missions with Marin Noggenfogger or via pick-pocket...",
	constant = "YOU_GET_THESE_COINS_FROM_COMPLETING_MISSIONS_WITH_DESCRIPTION",
	export = true,
	text = {
		en = "|c808080FAYou get these coins from completing missions with Marin Noggenfogger or via pick-pocketing mobs (unique item!) from|r |cFFFFD700The Vault|r |c808080FAclass hall ability that rogues get on Tier 2.|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|c808080FA你可以通过完成马林·诺格弗格的任务获得这些硬币，也可以通过|r |cFFFFD700宝库|r |c808080FA（盗贼在第2层习得的职业大厅技能）从怪物身上偷窃（唯一物品！）。|r",
		-- TODO: tw = "",
	},
});
local THESE_ARE_COMMON_REWARDS_DESCRIPTION = createLocalizationString({
	readable = "These are common rewards",
	constant = "THESE_ARE_COMMON_REWARDS_DESCRIPTION",
	export = true,
	text = {
		en = "These are common rewards",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些是常见奖励。",
		-- TODO: tw = "",
	},
});

local COIN_OF_AIR = 1416;

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.LEGION, {
	n(CLASS_HALL, {
		timeline = { ADDED_7_0_3 },
		groups = {
			cl(ROGUE, bubbleDownSelf({ classes = { ROGUE } }, {
				maps = { THE_HALL_OF_SHADOWS },
				groups = {
					n(ACHIEVEMENTS, {
						timeline = { ADDED_11_2_7 },
						groups = {
							ach(42295, {	-- Hidden Potential of the Shadowblade
								i(250787),	-- Replica Crucible of the Uncrowned (DECOR!)
							}),
							ach(60970, {	-- Legendary Research of the Uncrowned
								i(250788),	-- Stolen Copy of the Blood Ledger (DECOR!)
							}),
							ach(60989, {	-- Raise an Army for the Hall of Shadows
								i(250786),	-- Uncrowned Planning Table (DECOR!)
							}),
							ach(42279, {	-- The Shadowblade's Campaign
								i(260776),	-- Uncrowned Market Stall (DECOR!)
							}),
						},
					}),
					n(ARTIFACTS, {
						cl(ROGUE, ASSASSINATION, {
								i(139570, {	-- The Cypher of Broken Bone
									artifact(611),	-- The Kingslayers [Main Hand]
									-- artifact(611),	-- The Kingslayers [Off-Hand]
								}),
						}),
						cl(ROGUE, OUTLAW, {
								q(43558, {	-- Bindings of the Windlord
									description = YOU_NEED_TO_FIRST_COLLECT_THE_TWO_BINDINGS_DESCRIPTION,
									sourceQuests = { 39652 },	-- Where Dragons Rule
									provider = { "n", 92218 },	-- Thrymjaris <Mother of the Thorignir>
									coord = { 40.8, 80.8, STORMHEIM },
									groups = {
										objective(1, {	-- 0/1 Bindings of the Windlord (Left)
											cost = {{ "i", 139466, 1 }},	-- Bindings of the Windlord (Left)
										}),
										objective(2, {	-- 0/1 Bindings of the Windlord (Right)
											cost = {{ "i", 139468, 1 }},	-- Bindings of the Windlord (Right)
										}),
										objective(3, {	-- 0/10 Infernal Brimstone
											cost = {{ "i", 124444, 10 }},	-- 10x Infernal Brimstone
										}),
									},
								}),
								q(94932, {	-- Bindings of the Windlord (REMIX)
									description = YOU_NEED_TO_FIRST_COLLECT_THE_TWO_BINDINGS_DESCRIPTION,
									sourceQuests = { 39652 },	-- Where Dragons Rule
									provider = { "n", 92218 },	-- Thrymjaris <Mother of the Thorignir>
									coord = { 40.8, 80.8, STORMHEIM },
									timeline = { ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END },
									groups = {
										objective(1, {	-- 0/1 Bindings of the Windlord (Left)
											cost = {{ "i", 139466, 1 }},	-- Bindings of the Windlord (Left)
										}),
										objective(2, {	-- 0/1 Bindings of the Windlord (Right)
											cost = {{ "i", 139468, 1 }},	-- Bindings of the Windlord (Right)
										}),
									},
								}),
								q(43560, {	-- Audience with the Windlord
									sourceQuests = {
										43558,	-- Bindings of the Windlord
										94932,	-- Bindings of the Windlord (REMIX)
									},
									sourceQuestNumRequired = 1,
									provider = { "n", 92218 },	-- Thrymjaris <Mother of the Thorignir>
									coord = { 40.8, 80.8, STORMHEIM },
									groups = {
										objective(1, {	-- 0/1 Audience with Thunderaan
											provider = { "n", 110990 },	-- Thunderaan <The Windlord>
											coord = { 41.0, 80.6, STORMHEIM },
										}),
										i(139536, {	-- Emanation of the Winds
											artifact(881),	-- The Dreadblades [Main Hand]
											-- artifact(881),	-- The Dreadblades [Off-Hand]
										}),
									},
								}),
						}),
						cl(ROGUE, SUBTLETY, {
							gt(441, {	-- The Vault
								n(98100, {	-- Taoshi
									coord = { 40.8, 76.8, THE_HALL_OF_SHADOWS },
									cost = { { "i", 94222, 1 } },	-- 1x Key to the Palace of Lei Shen
									sym = {{"select","questID",32296},{"pop"}},	-- Treasures of the Thunder King
								}),
							}),
						}),
					}),
					n_TrainingFollowers({
						follower(907),	-- Crew of Pirates
						follower(917),	-- Crew of Pirates
						follower(918),	-- Crew of Pirates
						follower(919),	-- Crew of Pirates
						follower(681),	-- Defias Thieves
						follower(911),	-- Defias Thieves
						follower(912),	-- Defias Thieves
						follower(913),	-- Defias Thieves
						follower(680),	-- Gang of Bandits
						follower(908),	-- Gang of Bandits
						follower(909),	-- Gang of Bandits
						follower(910),	-- Gang of Bandits
						follower(1047),	-- Ravenholdt Assassins
						follower(1048),	-- Ravenholdt Assassins
						follower(1049),	-- Ravenholdt Assassins
						follower(1050),	-- Ravenholdt Assassins
						follower(682),	-- Uncrowned Duelists
						follower(914),	-- Uncrowned Duelists
						follower(915),	-- Uncrowned Duelists
						follower(916),	-- Uncrowned Duelists
					}),
					n(QUESTS, {
						-- Intro
						q(40832, {	-- Call of The Uncrowned
							provider = { "n", 102018 },	-- Ravenholdt Courier
							maps = { LEGION_DALARAN },
							groups = { i(133558) },	-- Sealed Letter (PQI!)
						}),
						q(40839, {	-- The Final Shadow
							sourceQuest = 40832,	-- Call of the Uncrowned
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.0, THE_HALL_OF_SHADOWS },
							groups = { i(136786) },	-- Uncrowned Insignia
						}),
						-- Artifact Chosen
						q(40840, {	-- A Worthy Blade
							sourceQuest = 40839,	-- The Final Shadow
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.1, THE_HALL_OF_SHADOWS },
							groups = {
								objective(1, {	-- 0/1 Tethys' plan considered
									provider = { "n", 94159 },	-- Fleet Admiral Tethys
									coord = { 41.4, 72.8, THE_HALL_OF_SHADOWS },
								}),
								objective(2, {	-- 0/1 Valeera's plan considered
									provider = { "n", 98102 },	-- Valeera Sanguinar
									coord = { 42.2, 77.0, THE_HALL_OF_SHADOWS },
								}),
							},
						}),
						q(44034, {	-- Another Worthy Blade
							sourceQuest = 40997,	-- Lethal Efficiency
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.1, THE_HALL_OF_SHADOWS },
						}),
						q(44375, {	-- The Final Blade
							sourceQuest = 44034,	-- Another Worthy Blade
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.4, 78.0, THE_HALL_OF_SHADOWS },
						}),
						cl(ROGUE, ASSASSINATION, {
							q(42501, {	-- Finishing the Job
								sourceQuests = {
									40840,	-- A Worthy Blade
									44034,	-- Another Worthy Blade
									44375,	-- The Final Blade
								},
								sourceQuestNumRequired = 1,
								provider = { "n", 94138 },	-- Princess Tess Greymane
								coord = { 42.3, 75.9, THE_HALL_OF_SHADOWS },
								maps = { BLASTED_LANDS },
								groups = {
									objective(1, {	-- 0/1 Travel to Blasted Lands
										provider = { "i", 173531 },	-- Blasted Lands Scroll
									}),
									objective(2, {	-- 0/1 Caden Shadowgaze slain
										provider = { "n", 107683 },	-- Caden Shadowgaze
										coord = { 37.0, 29.4, BLASTED_LANDS },
									}),
									objective(3, {	-- 0/1 Coded Message
										provider = { "i", 137676 },	-- Coded Message
										coord = { 37.0, 29.4, BLASTED_LANDS },
										cr = 107683,	-- Caden Shadowgaze
									}),
									i(173531, {	-- Blasted Lands Scroll (QI!)
										timeline = { ADDED_9_0_1 },
									}),
								},
							}),
							q(42502, {	-- No Sanctuary
								sourceQuests = {
									40840,	-- A Worthy Blade
									44034,	-- Another Worthy Blade
									44375,	-- The Final Blade
								},
								sourceQuestNumRequired = 1,
								provider = { "n", 94138 },	-- Princess Tess Greymane
								coord = { 42.3, 75.9, THE_HALL_OF_SHADOWS },
								maps = { DUSKWOOD },
								groups = {
									objective(1, {	-- 0/1 Travel to Duskwood
										provider = { "i", 173530 },	-- Duskwood Scroll
									}),
									objective(2, {	-- 0/1 Felcaller Whitley slain
										provider = { "n", 107736 },	-- Felcaller Whitley
										coord = { 19.0, 54.4, DUSKWOOD },
									}),
									objective(3, {	-- 0/1 Fel Cipher
										provider = { "i", 137678 },	-- Fel Cipher
										coord = { 19.0, 54.4, DUSKWOOD },
										cr = 107736,	-- Felcaller Whitley
									}),
									i(173530, {	-- Duskwood Scroll (QI!)
										timeline = { ADDED_9_0_1 },
									}),
								},
							}),
							q(42503, {	-- Codebreaker
								sourceQuests = {
									42501,	-- Finishing the Job
									42502,	-- No Sanctuary
								},
								maps = { BLASTED_LANDS, DUSKWOOD },
								groups = {
									objective(1, {	-- 0/1 Read the Coded Message
										provider = { "i", 138102 },	-- Coded Message
									}),
								},
							}),
							q(42539, {	-- Cloak and Dagger
								sourceQuest = 42503,	-- Codebreaker
								maps = { BLASTED_LANDS, DUSKWOOD },
								qi = 173527,	-- Duskwood Scroll (PQI!)
								groups = {
									objective(1, {	-- 0/1 Skull of the Innocent
										providers = {
											{ "i", 138112 },	-- Skull of the Innocent
											{ "o", 250682 },	-- Skull of the Innocent
										},
										coord = { 73.9, 48.4, DUSKWOOD },
									}),
									objective(2, {	-- 0/1 Blood of the Innocent
										providers = {
											{ "i", 138113 },	-- Blood of the Innocent
											{ "o", 250678 },	-- Blood of the Innocent
										},
										coord = { 73.6, 43.7, DUSKWOOD },
									}),
									objective(3, {	-- 0/1 Attempt to kill Althea Ebonlocke
										provider = { "n", 107837 },	-- Commander Althea Ebonlocke <Leader of The Night Watch>
										coord = { 71.8, 46.8, DUSKWOOD },
									}),
									i(173527, {	-- Duskwood Scroll (QI!)
										timeline = { ADDED_9_0_1 },
									}),
								},
							}),
							q(42568, {	-- Preparation
								sourceQuest = 42539,	-- Cloak and Dagger
								maps = { DUSKWOOD },
								groups = { i(173532) },	-- Elwynn Forest Scroll
							}),
							q(42504, {	-- The Unseen Blade (A)
								sourceQuest = 42568,	-- Preparation
								provider = { "n", 107979 },	-- Garona Halforcen
								coord = { 36.8, 52.6, ELWYNN_FOREST },
								maps = { STORMWIND_CITY },
								races = ALLIANCE_ONLY,
								groups = {
									i(139178),	-- Coded Message (QI!)
									--
									o(251107, {	-- The Kingslayers
										coord = { 82.8, 28.0, STORMWIND_CITY },
										groups = {
											i(128870, {	-- The Kingslayers [Main Hand]
												ItemAppearanceModifierID = 9,
												groups = { artifact(228) },	-- The Kingslayers [Main Hand]
											}),
										},
									}),
									i(128869, {	-- The Kingslayers [Off Hand]
										ItemAppearanceModifierID = 9,
										groups = { artifact(228) },	-- The Kingslayers [Off Hand]
									}),
								},
							}),
							q(42627, {	-- The Unseen Blade (H)
								sourceQuest = 42568,	-- Preparation
								provider = { "n", 107979 },	-- Garona Halforcen
								coord = { 36.8, 52.6, ELWYNN_FOREST },
								maps = { STORMWIND_CITY },
								races = HORDE_ONLY,
								groups = {
									i(128870, {	-- The Kingslayers [Main Hand]
										ItemAppearanceModifierID = 9,
										groups = { artifact(228) },	-- The Kingslayers [Main Hand]
									}),
									i(128869, {	-- The Kingslayers [Off Hand]
										ItemAppearanceModifierID = 9,
										groups = { artifact(228) },	-- The Kingslayers [Off Hand]
									}),
								},
							}),
						}),
						cl(ROGUE, OUTLAW, {
							q(40847, {	-- A Friendly Accord
								sourceQuests = {
									40840,	-- A Worthy Blade
									44034,	-- Another Worthy Blade
									44375,	-- The Final Blade
								},
								sourceQuestNumRequired = 1,
								provider = { "n", 94159 },	-- Fleet Admiral Tethys
								coord = { 41.2, 74.3, THE_HALL_OF_SHADOWS },
								groups = {
									i(173528, {	-- Gilded Hearthstone (QI!)
										timeline = { ADDED_9_0_1 },
									}),
								},
							}),
							q(40849, {	-- The Dreadblades
								sourceQuest = 40847,	-- A Friendly Accord
								provider = { "n", 102120 },	-- Fleet Admiral Tethys
								coord = { 40.6, 69.2, THE_CAPE_OF_STRANGLETHORN },
								groups = {
									o(254087, {	-- The Dreadblades
										coord = { 53.5, 71.9, AZSUNA },
										groups = {
											i(128872, {	-- The Dreadblades [Main Hand]
												ItemAppearanceModifierID = 9,
												groups = { artifact(692) },	-- The Dreadblades [Main Hand]
											}),
										},
									}),
									i(134552, {	-- The Dreadblades [Off Hand]
										ItemAppearanceModifierID = 9,
										groups = { artifact(692) },	-- The Dreadblades [Off Hand]
									}),
								},
							}),
						}),
						cl(ROGUE, SUBTLETY, {
							q(41919, {	-- The Shadows Reveal
								sourceQuests = {
									40840,	-- A Worthy Blade
									44034,	-- Another Worthy Blade
									44375,	-- The Final Blade
								},
								sourceQuestNumRequired = 1,
								provider = { "n", 98102 },	-- Valeera Sanguinar
								coord = { 40.8, 75.4, THE_HALL_OF_SHADOWS },
								groups = {
									objective(1, {	-- 0/1 Desmond Gravesorrow's intel
										provider = { "n", 105332 },	-- Desmond Gravesorrow
										coord = { 27.6, 64.0, LEGION_DALARAN },
									}),
									objective(2, {	-- 0/1 Val'zuun's intel
										provider = { "n", 105333 },	-- Val'zuun
										coord = { 67.8, 62.6, LEGION_THE_UNDERBELLY },
									}),
									objective(3, {	-- 0/1 Lucian Trias' intel
										provider = { "i", 136602 },	-- Valeera's Note
									}),
								},
							}),
							q(41920, {	-- A Matter of Finesse
								sourceQuest = 41919,	-- The Shadows Reveal
								provider = { "n", 98102 },	-- Valeera Sanguinar
								coord = { 51.6, 70.4, LEGION_DALARAN },
								groups = {
									objective(2, {	-- 0/1 Encounter Archmage Celindra
										provider = { "n", 105400 },	-- Archmage Celindra <Portal Trainer>
										coord = { 54.8, 47.0, LEGION_DALARAN },
									}),
									objective(4, {	-- 0/1 Rune of Portals
										providers = {
											{ "i", 136603 },	-- Rune of Portals
											{ "o", 248876 },	-- Rune of Portals
										},
										coord = { 53.8, 47.4, LEGION_DALARAN },
									}),
								},
							}),
							q(41921, {	-- Closing In
								sourceQuest = 41920,	-- A Matter of Finesse
								provider = { "n", 98102 },	-- Valeera Sanguinar
								coord = { 67.9, 63.1, LEGION_THE_UNDERBELLY },
								groups = {
									objective(1, {	-- 0/1 Akaari confronted
										provider = { "n", 105450 },	-- Akaari Shadowgore
										coord = { 47.8, 41.0, LEGION_DALARAN },
									}),
								},
							}),
							q(41922, {	-- Traitor!
								sourceQuest = 41921,	-- Closing In
								provider = { "n", 98102 },	-- Valeera Sanguinar
								coord = { 49.4, 41.2, LEGION_DALARAN },
							}),
							q(41924, {	-- Fangs of the Devourer
								sourceQuest = 41922,	-- Traitor!
								provider = { "n", 105464 },	-- Val'zuun
								coord = { 67.9, 63.1, LEGION_THE_UNDERBELLY },
								maps = { 740, 741 },	-- Shadowgore Citadel (Scenario Map)
								groups = {
									i(136802),	-- Holding Cell Key (QI!)
									--
									o(249347, {		-- Fangs of the Devourer
										coord = { 63.8, 52.8, 740 },	-- Shadowgore Citadel (Scenario Map)
										groups = {
											i(128476, {	-- Fangs of the Devourer [Main Hand]
												ItemAppearanceModifierID = 9,
												groups = { artifact(67) },	-- Fangs of the Devourer [Main Hand]
											}),
										},
									}),
									i(128479, {	-- Fangs of the Devourer [Off Hand]
										ItemAppearanceModifierID = 9,
										groups = { artifact(67) },	-- Fangs of the Devourer [Off Hand]
									}),
								},
							}),
						}),
						q(44252, {	-- A Sheath For Every Blade
							sourceQuest = 40840,	-- A Worthy Blade
							provider = { "n", 105986 },	-- Kelsey Steelspark
							coord = { 26.9, 36.7, THE_HALL_OF_SHADOWS },
							groups = { i(139742) },	-- Mask of the Uncrowned
						}),
						q(40950, {	-- Honoring Success
							sourceQuests = {
								42504,	-- The Unseen Blade (A)
								42627,	-- The Unseen Blade (H)
								40849,	-- The Dreadblades
								41924,	-- Fangs of the Devourer
							},
							sourceQuestNumRequired = 1,
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.4, 78.0, THE_HALL_OF_SHADOWS },
							groups = {
								objective(3, {	-- 0/1 Vanessa VanCleef defeated
									provider = { "n", 102534 },	-- Vanessa VanCleef
									coord = { 42.4, 67.2, THE_HALL_OF_SHADOWS },
								}),
							},
						}),
						q(40994, {	-- Right Tools for the Job
							sourceQuest = 40950,	-- Honoring Success
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.1, THE_HALL_OF_SHADOWS },
							timeline = { REMOVED_8_0_1 },
						}),
						q(40995, {	-- Injection of Power
							sourceQuest = 40994,	-- Right Tools for the Job
							provider = { "n", 102594 },	-- Marin Noggenfogger
							coord = { 30.4, 70.4, THE_HALL_OF_SHADOWS },
							timeline = { REMOVED_8_0_1 },
							groups = {
								objective(1, {	-- 0/1 Marin Noggenfogger convinced
									provider = { "n", 102594 },	-- Marin Noggenfogger <Baron of Gadgetzan>
									coord = { 30.8, 69.4, THE_HALL_OF_SHADOWS },
								}),
							},
						}),
						-- Start Legion Zone
						q(40996, {	-- Delegation
							sourceQuests = {
								-- #IF BEFORE 8.0.1
								40995,	-- Injection of Power
								-- #ELSE
								40950,	-- Honoring Success
								-- #ENDIF
							},
							qgs = {
								101513,	-- Lord Jorach Ravenholdt
								102594,	-- Marin Noggenfogger
							},
							coords = {
								{ 31.6, 66.4, THE_HALL_OF_SHADOWS },
								{ 41.3, 78.0, THE_HALL_OF_SHADOWS },
							},
						}),
						q(40997, {	-- Lethal Efficiency
							sourceQuest = 40996,	-- Delegation
							provider = { "n", 98092 },	-- Nikki the Gossip
							coord = { 37.7, 44.8, THE_HALL_OF_SHADOWS },
						}),
						-- Learn Mission Table & Research
						q(43007, {	-- Return to the Chamber of Shadows
							sourceQuest = 40997,	-- Lethal Efficiency
							provider = { "n", 112679 },	-- Valeera Sanguinar
							maps = { LEGION_DALARAN },
							isBreadcrumb = true,
						}),
						q(42139, {	-- Rise, Champions
							sourceQuest = 43007,	-- Return to the Chamber of Shadows
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.1, THE_HALL_OF_SHADOWS },
						}),
						q(43261, {	-- Champion: Vanessa VanCleef
							sourceQuest = 42139,	-- Rise, Champions
							provider = { "n", 102636 },	-- Vanessa VanCleef
							coord = { 42.4, 68.3, THE_HALL_OF_SHADOWS },
							groups = { follower(591) },	-- Vanessa VanCleef
						}),
						q(43262, {	-- Champion: Garona Halforcen
							sourceQuest = 42139,	-- Rise, Champions
							provider = { "n", 94141 },	-- Garona Halforcen
							coord = { 42.4, 74.7, THE_HALL_OF_SHADOWS },
							groups = { follower(778) },	-- Garona Halforcen
						}),
						q(42140, {	-- A More Wretched Hive of Scum and Villainy
							sourceQuest = 42139,	-- Rise, Champions
							provider = { "n", 98092 },	-- Nikki the Gossip
							coord = { 37.7, 44.9, THE_HALL_OF_SHADOWS },
						}),
						q(43013, {	-- The School of Roguery
							sourceQuest = 42140,	-- A More Wretched Hive of Scum and Villainy
							provider = { "n", 98092 },	-- Nikki the Gossip
							coord = { 37.7, 44.9, THE_HALL_OF_SHADOWS },
							groups = {
								objective(1, {	-- 0/1 Gang of Bandits trained
									provider = { "n", 106407 },	-- Gang of Bandits
									coord = { 31.8, 27.8, THE_HALL_OF_SHADOWS },
								}),
							},
						}),
						q(43014, {	-- The Big Bad Wolfe
							sourceQuest = 43013,	-- The School of Roguery
							provider = { "n", 98092 },	-- Nikki the Gossip
							coord = { 37.8, 45.0, THE_HALL_OF_SHADOWS },
							groups = {
								objective(2, {	-- 0/1 Winstone Wolfe
									provider = { "i", 139002 },	-- Winstone Wolfe
								}),
							},
						}),
						q(43015, {	-- What Winstone Suggests
							sourceQuest = 43014,	-- The Big Bad Wolfe
							provider = { "n", 98092 },	-- Nikki the Gossip
							coord = { 37.8, 44.9, THE_HALL_OF_SHADOWS },
						}),
						-- Chapter 1
						q(43958, {	-- A Body of Evidence
							sourceQuest = 43015,	-- What Winstone Suggests
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.4, 78.0, THE_HALL_OF_SHADOWS },
							groups = {
								objective(2, {	-- 0/1 SI:7 Missive
									providers = {
										{ "i", 140278 },	-- SI:7 Missive
										{ "o", 253072 },	-- SI:7 Missive
									},
									coord = { 81.4, 70.0, THE_HALL_OF_SHADOWS },
								}),
							},
						}),
						q(43829, {	-- Spy vs. Spy
							sourceQuest = 43958,	-- A Body of Evidence
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.1, THE_HALL_OF_SHADOWS },
						}),
						q(44041, {	-- The Bloody Truth
							sourceQuest = 43829,	-- Spy vs. Spy
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.1, THE_HALL_OF_SHADOWS },
							qi = 140395,	-- Stylish Spy Glasses (QI!) [Source is learnable, so treat as Cosmetic] (PQI!)
							groups = {
								objective(2, {	-- 0/1 Blood trail followed
									provider = { "n", 112486 },	-- Blood trail followed
								}),
							},
						}),
						q(44116, {	-- Mystery at Citrine Bay
							sourceQuest = 44041,	-- The Bloody Truth
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.1, THE_HALL_OF_SHADOWS },
						}),
						q(44155, {	-- Searching For Clues
							sourceQuest = 44116,	-- Mystery at Citrine Bay
							provider = { "n", 112959 },	-- Fleet Admiral Tethys
							coord = { 77.2, 55.0, STORMHEIM },
							groups = {
								objective(1, {	-- 0/1 SI:7 Orders
									provider = { "i", 140730 },	-- SI:7 Orders
									crs = {
										108029,	-- Plundering Corsair <The Red Blade>
										108030,	-- Blood-Crazed Swashbuckler <The Red Blade>
										108032,	-- Captain Broketooth <The Red Blade>
									},
								}),
							},
						}),
						q(44117, {	-- Time Flies When Yer Havin' Rum!
							sourceQuest = 44116,	-- Mystery at Citrine Bay
							provider = { "n", 112959 },	-- Fleet Admiral Tethys
							coord = { 77.2, 55.0, STORMHEIM },
							groups = {
								objective(1, {	-- 0/10 Red Blade Rum
									providers = {
										{ "i", 140729 },	-- Red Blade Rum
										{ "o", 254077 },	-- Rum Cask
									},
									coords = {
										{ 75.1, 52.1, STORMHEIM },
										{ 75.3, 49.2, STORMHEIM },
										{ 76.6, 49.4, STORMHEIM },
									},
								}),
								o(254072, {	-- Red Blade Rum
									coords = {
										{ 74.4, 53.8, STORMHEIM },
										{ 75.0, 52.5, STORMHEIM },
										{ 75.3, 51.5, STORMHEIM },
										{ 76.1, 49.9, STORMHEIM },
										{ 76.1, 52.2, STORMHEIM },
									},
									groups = { i(140729) },	-- Red Blade Rum (QI!)
								}),
							},
						}),
						q(44177, {	-- Dark Secrets and Shady Deals
							sourceQuests = {
								44155,	-- Searching For Clues
								44117,	-- Time Flies When Yer Havin' Rum!
							},
							provider = { "n", 112959 },	-- Fleet Admiral Tethys
							coord = { 77.2, 55.0, STORMHEIM },
							groups = {
								artifact(230),	-- The Kingslayers [Main Hand]
								-- artifact(230),	-- The Kingslayers [Off-Hand]
								artifact(695),	-- The Dreadblades [Main Hand]
								-- artifact(695),	-- The Dreadblades [Off-Hand]
								artifact(70),	-- Fangs of the Devourer [Main Hand]
								-- artifact(70),	-- Fangs of the Devourer [Off-Hand]
							}
						}),
						q(44183, {	-- Champion: Lord Jorach Ravenholdt
							sourceQuest = 44177,	-- Dark Secrets and Shady Deals
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.4, 78.1, THE_HALL_OF_SHADOWS },
							groups = {
								follower(779),	-- Lord Jorach Ravenholdt
							},
						}),
						-- Chapter 2
						q(43841, {	-- Convincin' Old Yancey
							sourceQuest = 44177,	-- Dark Secrets and Shady Deals
							provider = { "n", 94159 },	-- Fleet Admiral Tethys
							coord = { 41.2, 74.3, THE_HALL_OF_SHADOWS },
						}),
						q(43852, {	-- Fancy Lads and Buccaneers
							sourceQuest = 43841,	-- Convincin' Old Yancey
							provider = { "n", 94159 },	-- Fleet Admiral Tethys
							coord = { 41.2, 74.3, THE_HALL_OF_SHADOWS },
							groups = {
								objective(1, {	-- 0/1 Speak with Yancey Grillsen
									provider = { "n", 106083 },	-- Yancey Grillsen <Bloodsail Recruiter>
									coord = { 47.4, 40.8, THE_HALL_OF_SHADOWS },
								}),
							},
						}),
						q(44181, {	-- Champion: Fleet Admiral Tethys
							sourceQuest = 43852,	-- Fancy Lads and Buccaneers
							provider = { "n", 94159 },	-- Fleet Admiral Tethys
							coord = { 41.2, 74.3, THE_HALL_OF_SHADOWS },
							groups = { follower(780) },	-- Fleet Admiral Tethys
						}),
						q(42684, {	-- Throwing SI:7 Off the Trail
							sourceQuest = 44181,	-- Champion: Fleet Admiral Tethys
							provider = { "n", 98102 },	-- Valeera Sanguinar
							coord = { 40.8, 75.3, THE_HALL_OF_SHADOWS },
						}),
						q(42730, {	-- Noggenfogger's Reasonable Request
							sourceQuest = 44181,	-- Champion: Fleet Admiral Tethys
							provider = { "n", 98102 },	-- Valeera Sanguinar
							coord = { 40.8, 75.3, THE_HALL_OF_SHADOWS },
							groups = {
								objective(1, {	-- 0/20 Aethril
									provider = { "i", 124101 },	-- Aethril
									crs = {
										98232,	-- Withered Hungerer
										118716,	-- Bilespray Lasher
									},
								}),
							},
						}),
						q(91620, {	-- Noggenfogger's Reasonable Request (Remix)
							sourceQuest = 44181,	-- Champion: Fleet Admiral Tethys
							provider = { "n", 98102 },	-- Valeera Sanguinar
							coord = { 40.8, 75.3, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END },
						}),
						q(44178, {	-- A Particularly Potent Potion
							sourceQuests = {
								42730,	-- Noggenfogger's Reasonable Request
								91620,	-- Noggenfogger's Reasonable Request (Remix)
							},
							sourceQuestNumRequired = 1,
							provider = { "n", 102594 },	-- Marin Noggenfogger
							coord = { 30.5, 70.4, THE_HALL_OF_SHADOWS },
							groups = {
								objective(3, {	-- 0/1 Gallywix's Safe Key
									providers = {
										{ "i", 140811 },	-- Gallywix's Safe Key
										{ "o", 254254 },	-- Gallywix's Key Ring
									},
									coord = { 20.1, 59.0, AZSHARA },
								}),
								objective(4, {	-- 0/1 Love Potion #6
									providers = {
										{ "i", 140814 },	-- Love Potion #6
										{ "o", 254255 },	-- Gallywix's Safe
									},
									coord = { 19.9, 56.1, AZSHARA },
								}),
							},
						}),
						q(44180, {	-- Champion: Marin Noggenfogger
							sourceQuest = 44178,	-- A Particularly Potent Potion
							provider = { "n", 102594 },	-- Marin Noggenfogger <Baron of Gadgetzan>
							coord = { 30.5, 70.4, THE_HALL_OF_SHADOWS },
							groups = { follower(890) },	-- Marin Noggenfogger
						}),
						q(43468, {	-- Blood for the Wolfe
							sourceQuest = 44181,	-- Champion: Fleet Admiral Tethys
							provider = { "n", 98102 },	-- Valeera Sanguinar
							coord = { 40.8, 75.3, THE_HALL_OF_SHADOWS },
							groups = {
								objective(1, {	-- 0/50 Fel Blood
									provider = { "i", 137677 },	-- Fel Blood
								}),
							},
						}),
						q(43253, {	-- Maw of Souls: Ancient Vrykul Legends
							sourceQuests = {
								42684,	-- Throwing SI:7 Off the Trail
								43468,	-- Blood for the Wolfe
								42730,	-- Noggenfogger's Reasonable Request
								91620,	-- Noggenfogger's Reasonable Request (Remix)
							},
							sourceQuestNumRequired = 3,
							provider = { "n", 98102 },	-- Valeera Sanguinar
							coord = { 40.9, 75.5, THE_HALL_OF_SHADOWS },
							maps = { 706, 707, 708 },	-- Maw of Souls
							groups = {
								o(251960, {	-- The Raven's Eye Tablet
									i(139302),	-- Etching from the Raven's Eye Tablet
								}),
							},
						}),
						q(43249, {	-- The Raven's Eye
							sourceQuests = { 43253 },	-- Maw of Souls: Ancient Vrykul Legends
							provider = { "n", 98102 },	-- Valeera Sanguinar
							coord = { 40.9, 75.5, THE_HALL_OF_SHADOWS },
						}),
						q(43250, {	-- Off to Court
							sourceQuests = { 43249 },	-- The Raven's Eye
							provider = { "n", 98102 },	-- Valeera Sanguinar
							coord = { 40.9, 75.5, THE_HALL_OF_SHADOWS },
						}),
						q(43252, {	-- Eternal Unrest
							sourceQuests = { 43250 },	-- Off to Court
							provider = { "n", 110164 },	-- Valeera Sanguinar
							coord = { 40.4, 52.9, VALSHARAH },
							groups = {
								objective(1, {	-- 0/1 Cesta Stargazer slain
									provider = { "n", 110399 },	-- Cesta Stargazer
									coord = { 37.6, 51.4, VALSHARAH },
								}),
								objective(2, {	-- 0/1 Mandrel Nightsbane slain
									provider = { "n", 110400 },	-- Mandrel Nightsbane
									coord = { 39.4, 54.6, VALSHARAH },
								}),
								objective(3, {	-- 0/1 T'rel Moonblade slain
									provider = { "n", 110401 },	-- T'rel Moonblade
									coord = { 38.0, 52.8, VALSHARAH },
								}),
							},
						}),
						q(43251, {	-- In Search of the Eye
							sourceQuests = { 43250 },	-- Off to Court
							provider = { "n", 110164 },	-- Valeera Sanguinar
							coord = { 40.4, 52.9, VALSHARAH },
							groups = {
								objective(1, {	-- 0/1 Ravencourt Ledger
									providers = {
										{ "i", 139290 },	-- Ravencourt Ledger
										{ "o", 251959 },	-- Ancient Elven Chest
									},
								}),
								o(251959, {	-- Ancient Elven Chest
									i(139317),	-- Broken Ancient Weapon
									i(139316),	-- Moldy Scrap of Parchment
									i(139318),	-- Torn Fragment of Cloth
								}),
							},
						}),
						q(42678, {	-- Black Rook Hold: Into Black Rook Hold
							sourceQuests = {
								43251,	-- In Search of the Eye
								43252,	-- Eternal Unrest
							},
							provider = { "n", 110164 },	-- Valeera Sanguinar
							coord = { 40.4, 52.9, VALSHARAH },
							maps = { 751, 752, 753, 754, 755, 756 },	-- Black Rook Hold
							groups = {
								objective(1, {	-- 0/1 The Raven's Eye
									provider = { "i", 139319 },	-- The Raven's Eye
									cr = 98970,	-- Latosius
								}),
							},
						}),
						q(42680, {	-- Deciphering the Letter
							sourceQuests = { 42678 },	-- Black Rook Hold: Into Black Rook Hold
							provider = { "n", 98102 },	-- Valeera Sanguinar
							coord = { 40.9, 75.5, THE_HALL_OF_SHADOWS },
							groups = { i(139746) },	-- Wristbands of the Uncrowned
						}),
						q(42800, {	-- Champion: Valeera Sanguinar
							sourceQuests = { 42680 },	-- Deciphering the Letter
							provider = { "n", 98102 },	-- Valeera Sanguinar
							coord = { 40.9, 75.5, THE_HALL_OF_SHADOWS },
							groups = { follower(891) },	-- Valeera Sanguinar
						}),
						-- Chapter 3
						q(43470, {	-- Pruning the Garden
							sourceQuests = { 42680 },	-- Deciphering the Letter
							provider = { "n", 98100 },	-- Taoshi
							coord = { 40.6, 76.7, THE_HALL_OF_SHADOWS },
						}),
						q(43469, {	-- Where In the World is Mathias?
							sourceQuests = { 42680 },	-- Deciphering the Letter
							provider = { "n", 98100 },	-- Taoshi
							coord = { 40.6, 76.7, THE_HALL_OF_SHADOWS },
						}),
						q(43479, {	-- The World is Not Enough
							sourceQuests = { 43470 },	-- Pruning the Garden
							provider = { "n", 98100 },	-- Taoshi
							coord = { 40.6, 76.7, THE_HALL_OF_SHADOWS },
						}),
						q(43485, {	-- A Burning Distraction
							description = IF_THE_USER_INTERFACE_FAILS_TO_SHOW_YOU_DESCRIPTION,
							sourceQuests = {
								43469,	-- Where In the World is Mathias?
								43479,	-- The World is Not Enough
							},
							provider = { "n", 98100 },	-- Taoshi
							coord = { 40.6, 76.7, THE_HALL_OF_SHADOWS },
						}),
						q(43508, {	-- The Captive Spymaster
							sourceQuest = 43485,	-- A Burning Distraction
							provider = { "n", 110714 },	-- Taoshi
							coord = { 29.8, 79.7, SURAMAR },
						}),
						q(37666, {	-- Picking a Fight
							sourceQuest = 43508,	-- The Captive Spymaster
							provider = { "n", 110793 },	-- Taoshi
							coord = { 27.0, 89.1, SURAMAR },
							groups = {
								objective(1, {	-- 0/1 Vaultwarden Umbra slain
									provider = { "n", 110861 },	-- Vaultwarden Umbra
									coord = { 27.2, 88.8, SURAMAR },
								}),
								objective(2, {	-- 0/1 See Right Fel Lock Bunnies
									provider = { "n", 113209 },	-- Fel Lock - Channeler Right
								}),
							},
						}),
						q(37448, {	-- A Simple Plan
							sourceQuest = 37666,	-- Picking a Fight
							provider = { "n", 110953 },	-- Master Mathias Shaw
							coord = { 40.5, 77.9, THE_HALL_OF_SHADOWS },
							groups = {
								objective(1, {	-- 0/1 Mathias Shaw's plan
									provider = { "n", 110953 },	-- Master Mathias Shaw <Leader of SI:7>
									coord = { 42.2, 77.0, THE_HALL_OF_SHADOWS },
								}),
							},
						}),
						q(37494, {	-- Under Cover of Darkness
							sourceQuests = { 37448 },	-- A Simple Plan
							provider = { "n", 98100 },	-- Taoshi
							coord = { 40.6, 77.0, THE_HALL_OF_SHADOWS },
							groups = {
								objective(2, {	-- 0/1 Fleet Admiral's rowboat in Stormwind
									provider = { "n", 111046 },	-- Fleet Admiral Tethys
									coord = { 35.6, 60.0, STORMWIND_CITY },
								}),
							},
						}),
						q(37689, {	-- The Imposter
							sourceQuests = { 37494 },	-- Under Cover of Darkness
							provider = { "n", 111049 },	-- Master Mathias Shaw
							coord = { 35.6, 60.0, STORMWIND_CITY },
							groups = {
								objective(1, {	-- 0/1 2nd Grapple Point reached
									provider = { "n", 111189 },	-- 2nd Grapple Point
								}),
								objective(3, {	-- 0/15 Hay Bales
									provider = { "n", 111249 },	-- Hay Bale
								}),
								objective(4, {	-- 0/1 Speak with Mathias Shaw
									provider = { "n", 111313 },	-- Master Mathias Shaw <Leader of SI:7>
									coord = { 81.0, 61.0, STORMWIND_CITY },
								}),
								i(139739),	-- Chestguard of the Uncrowned
								title(338),	-- Shadowblade <Name>
							},
						}),
						q(43724, {	-- Champion: Master Mathias Shaw
							sourceQuest = 37689,	-- The Imposter
							provider = { "n", 110953 },	-- Master Mathias Shaw <Leader of SI:7>
							coord = { 40.5, 77.9, THE_HALL_OF_SHADOWS },
							groups = { follower(893) },	-- Master Mathias Shaw
						}),
						q(43723, {	-- Champion: Taoshi
							sourceQuest = 37689,	-- The Imposter
							provider = { "n", 98100 },	-- Taoshi
							coord = { 40.6, 77.0, THE_HALL_OF_SHADOWS },
							groups = { follower(892) },	-- Taoshi
						}),
						q(44215, {	-- One More Thing...
							sourceQuests = {
								43724,	-- Champion: Master Mathias Shaw
								43723,	-- Champion: Taoshi
							},
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.1, THE_HALL_OF_SHADOWS },
						}),
						q(43422, {	-- A Hero's Weapon
							sourceQuest = 44215,	-- One More Thing...
							provider = { "n", 113362 },	-- Lord Jorach Ravenholdt
							coord = { 38.0, 58.0, THE_HALL_OF_SHADOWS },
							groups = {
								artifact(235),	-- The Kingslayers [Main Hand]
								-- artifact(235),	-- The Kingslayers [Off-Hand]
								artifact(698),	-- The Dreadblades [Main Hand]
								-- artifact(698),	-- The Dreadblades [Off-Hand]
								artifact(77),	-- Fangs of the Devourer [Main Hand]
								-- artifact(77),	-- Fangs of the Devourer [Off-Hand]
							},
						}),
						-- Interlude
						q(45991, {	-- An Urgent Warning
							sourceQuest = 43422,	-- A Hero's Weapon
							provider = { "n", 118424 },	-- Injured Bandit
							coord = { 44.8, 39.8, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_1_5, REMOVED_7_2_0 },
							isBreadcrumb = true,
						}),
						q(45992, {	-- Investigate the Broken Shore
							sourceQuest = 45991,	-- An Urgent Warning
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 42.2, 77.0, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_1_5, REMOVED_7_2_0 },
						}),
						-- 7.2.0
						q(45833, {	-- The Pirate's Bay (A)
							sourceQuests = {
								47137,	-- Champions of Legionfall
								-- #IF AFTER 7.2.0
								43422,	-- A Hero's Weapon
								-- #ELSE
								45998,	-- Investigate the Broken Shore
								-- #ENDIF
							},
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.0, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_0 },
							races = ALLIANCE_ONLY,
						}),
						q(46322, {	-- The Pirate's Bay (H)
							sourceQuests = {
								47137,	-- Champions of Legionfall
								-- #IF AFTER 7.2.0
								43422,	-- A Hero's Weapon
								-- #ELSE
								45998,	-- Investigate the Broken Shore
								-- #ENDIF
							},
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.3, 78.0, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_0 },
							races = HORDE_ONLY,
						}),
						q(44758, {	-- What's the Cache? (A)
							sourceQuest = 45833,	-- The Pirate's Bay
							provider = { "n", 119821 },	-- Princess Tess Greymane
							coord = { 57.7, 63.5, AZSUNA },
							timeline = { ADDED_7_2_0 },
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Fel-Infused Gunpowder Cache
									provider = { "i", 142116 },	-- Fel-Infused Gunpowder Cache
									coord = { 59.2, 78.0, AZSUNA },
									cr = 115242,	-- Master Gunner Prix
								}),
							},
						}),
						q(46323, {	-- What's the Cache? (H)
							sourceQuest = 46322,	-- The Pirate's Bay
							provider = { "n", 119822 },	-- Lilian Voss
							coord = { 57.7, 63.5, AZSUNA },
							timeline = { ADDED_7_2_0 },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Fel-Infused Gunpowder Cache
									provider = { "i", 142116 },	-- Fel-Infused Gunpowder Cache
									coord = { 59.2, 78.0, AZSUNA },
									cr = 115242,	-- Master Gunner Prix
								}),
							},
						}),
						q(45835, {	-- False Orders (A)
							sourceQuest = 45833,	-- The Pirate's Bay
							provider = { "n", 119821 },	-- Princess Tess Greymane
							coord = { 57.7, 63.5, AZSUNA },
							timeline = { ADDED_7_2_0 },
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/1 First False Orders planted
									provider = { "o", 267492 },	-- False Orders
									coord = { 61.0, 68.3, AZSUNA },
								}),
								objective(2, {	-- 0/1 Second False Orders planted
									provider = { "o", 268458 },	-- False Orders
									coord = { 59.5, 72.6, AZSUNA },
								}),
							},
						}),
						q(46324, {	-- False Orders (H)
							sourceQuest = 46322,	-- The Pirate's Bay
							provider = { "n", 119822 },	-- Lilian Voss
							coord = { 57.7, 63.5, AZSUNA },
							timeline = { ADDED_7_2_0 },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 First False Orders planted
									provider = { "o", 267492 },	-- False Orders
									coord = { 61.0, 68.3, AZSUNA },
								}),
								objective(2, {	-- 0/1 Second False Orders planted
									provider = { "o", 268458 },	-- False Orders
									coord = { 59.5, 72.6, AZSUNA },
								}),
							},
						}),
						q(45073, {	-- Loot and Plunder!
							sourceQuests = {
								45833,	-- The Pirate's Bay (A)
								46322,	-- The Pirate's Bay (H)
							},
							provider = { "n", 118125 },	-- Fleet Admiral Tethys
							coord = { 57.7, 63.6, AZSUNA },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/8 Blacksail Booty burned
									provider = { "n", 116035 },	-- Blacksail Booty
									coord = { 59.8, 70.4, AZSUNA },
								}),
							},
						}),
						q(45848, {	-- Fit For a Pirate
							sourceQuests = {
								45835,	-- False Orders (A)
								46324,	-- False Orders (H)
								45073,	-- Loot and Plunder!
								44758,	-- What's the Cache? (A)
								46323,	-- What's the Cache? (H)
							},
							provider = { "n", 118126 },	-- Crackers
							coord = { 57.7, 63.5, AZSUNA },
							timeline = { ADDED_7_2_0 },
							groups = { i(143679) },	-- Crackers (PET!)
						}),
						q(45836, {	-- Jorach's Calling (A)
							sourceQuest = 45848,	-- Fit For a Pirate
							provider = { "n", 119821 },	-- Princess Tess Greymane
							coord = { 57.6, 63.4, AZSUNA },
							timeline = { ADDED_7_2_0 },
							races = ALLIANCE_ONLY,
						}),
						q(46326, {	-- Jorach's Calling (H)
							sourceQuest = 45848,	-- Fit For a Pirate
							provider = { "n", 119822 },	-- Lilian Voss
							coord = { 57.6, 63.4, AZSUNA },
							timeline = { ADDED_7_2_0 },
							races = HORDE_ONLY,
						}),
						q(45571, {	-- A Bit of Espionage
							sourceQuests = {
								45836,	-- Jorach's Calling (A)
								46326,	-- Jorach's Calling (H)
							},
							provider = { "n", 101513 },	-- Lord Jorach Ravenholdt
							coord = { 41.4, 78.0, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/1 Speak to Aludane Whitecloud
									providers = {
										{ "n", 96813 },	-- Aludane Whitecloud <Flight Master>
										{ "n", 100559 },	-- Lassa Skymane <Flight Master>
									},
									coords = {
										{ 69.8, 50.8, LEGION_DALARAN },
										{ 59.2, 65.0, HIGHMOUNTAIN },
									},
								}),
							},
						}),
						q(45573, {	-- Rise Up (A)
							sourceQuest = 45571,	-- A Bit of Espionage
							provider = { "n", 117259 },	-- Lord Jorach Ravenholdt
							coord = { 70.1, 47.0, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/8 Demons slain
									providers = {
										{ "n", 117289 },	-- Felblade Sentry
										{ "n", 117291 },	-- Jadepyre Magus
										{ "n", 117294 },	-- Dread Warbringer
									},
									coords = {
										{ 76.0, 35.8, BROKEN_SHORE },
										{ 71.8, 40.8, BROKEN_SHORE },
										{ 72.0, 38.2, BROKEN_SHORE },
									},
								}),
							},
						}),
						q(45576, {	-- Rise Up (H)
							sourceQuest = 45571,	-- A Bit of Espionage
							provider = { "n", 117259 },	-- Lord Jorach Ravenholdt
							coord = { 70.1, 47.0, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/8 Demons slain
									providers = {
										{ "n", 117289 },	-- Felblade Sentry
										{ "n", 117291 },	-- Jadepyre Magus
										{ "n", 117294 },	-- Dread Warbringer
									},
									coords = {
										{ 76.0, 35.8, BROKEN_SHORE },
										{ 71.8, 40.8, BROKEN_SHORE },
										{ 72.0, 38.2, BROKEN_SHORE },
									},
								}),
							},
						}),
						q(45628, {	-- This Time, Leave a Trail (A)
							sourceQuest = 45573,	-- Rise Up
							provider = { "n", 117262 },	-- Princess Tess Greymane
							coord = { 71.6, 41.9, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Rappel used
									provider = { "n", 117258 },	-- Rappel Point
								}),
								objective(2, {	-- 0/1 Fel-Infused Gunpowder Cache picked up
									provider = { "o", 267041 },	-- Fel-Infused Gunpowder Cache
									coord = { 72.0, 42.2, BROKEN_SHORE },
								}),
								objective(3, {	-- 0/4 Felfire Explosives placed
									provider = { "o", 267175 },	-- Felfire Explosive
									coord = { 72.6, 40.4, BROKEN_SHORE },
								}),
							},
						}),
						q(45629, {	-- This Time, Leave a Trail (H)
							sourceQuest = 45576,	-- Rise Up
							provider = { "n", 117263 },	-- Lilian Voss
							coord = { 71.6, 41.9, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Rappel used
									provider = { "n", 117258 },	-- Rappel Point
								}),
								objective(2, {	-- 0/1 Fel-Infused Gunpowder Cache picked up
									provider = { "o", 267041 },	-- Fel-Infused Gunpowder Cache
									coord = { 72.0, 42.2, BROKEN_SHORE },
								}),
								objective(3, {	-- 0/4 Felfire Explosives placed
									provider = { "o", 267180 },	-- Felfire Explosive
									coord = { 72.6, 40.4, BROKEN_SHORE },
								}),
							},
						}),
						q(46260, {	-- Meld Into the Shadows (A)
							sourceQuest = 45628,	-- This Time, Leave a Trail
							provider = { "n", 117259 },	-- Lord Jorach Ravenholdt
							coord = { 76.9, 39.8, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
							races = ALLIANCE_ONLY,
						}),
						q(46827, {	-- Meld Into the Shadows (H)
							sourceQuest = 45629,	-- This Time, Leave a Trail
							provider = { "n", 117259 },	-- Lord Jorach Ravenholdt
							coord = { 76.9, 39.8, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
							races = HORDE_ONLY,
						}),
						q(46058, {	-- Champion: Lilian Voss
							sourceQuest = 46827,	-- Meld Into the Shadows
							provider = { "n", 98099 },	-- Lilian Voss
							coord = { 42.2, 77.0, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_0 },
							races = HORDE_ONLY,
							groups = { follower(988) },	-- Princess Tess Greymane / Lilian Voss
						}),
						q(46059, {	-- Champion: Tess Greymane
							sourceQuest = 46260,	-- Meld Into the Shadows
							provider = { "n", 94138 },	-- Princess Tess Greymane
							coord = { 42.3, 75.9, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_0 },
							races = ALLIANCE_ONLY,
							groups = { follower(988) },	-- Princess Tess Greymane / Lilian Voss
						}),
						q(46103, {	-- Dread Infiltrators
							sourceQuests = {
								46058,	-- Champion: Lilian Voss
								46059,	-- Champion: Tess Greymane
							},
							provider = { "n", 119259 },	-- Apothecary Keever
							coord = { 45.0, 64.0, BROKEN_SHORE },
							timeline = { ADDED_7_2_0 },
						}),
						q(46089, {	-- Hiding in Plain Sight (A)
							sourceQuest = 46103,	-- Dread Infiltrators
							provider = { "n", 98099 },	-- Lilian Voss
							coord = { 20.0, 21.4, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_0 },
							races = ALLIANCE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Listen to Lilian's plan
									provider = { "n", 98099 },	-- Lilian Voss
									coord = { 20.0, 21.4, THE_HALL_OF_SHADOWS },
								}),
								objective(6, {	-- 0/1 Malfunctioning Crawler Mine used
									provider = { "n", 215719 },	-- Malfunctioning Crawler Mine
								}),
								mount(231434),	-- Shadowblade's Murderous Omen (MOUNT!)
							},
						}),
						q(46178, {	-- Hiding in Plain Sight (H)
							sourceQuest = 46103,	-- Dread Infiltrators
							provider = { "n", 98099 },	-- Lilian Voss
							coord = { 20.0, 21.4, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_0 },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Listen to Lilian's plan
									provider = { "n", 98099 },	-- Lilian Voss
									coord = { 20.0, 21.4, THE_HALL_OF_SHADOWS },
								}),
								mount(231434),	-- Shadowblade's Murderous Omen (MOUNT!)
							},
						}),
						-- Side Quest
						q(47591, {	-- Wanna Buy a Lamp?
							-- TODO: Determine actual sourceQuests 3 Retail-Errors reports with these not being completed
							-- sourceQuests = {
							-- 	42504,	-- The Unseen Blade (A)
							-- 	42627,	-- The Unseen Blade (H)
							-- 	40849,	-- The Dreadblades
							-- 	41924,	-- Fangs of the Devourer
							-- },
							provider = { "n", 103792 },	-- Griftah
							coord = { 45.4, 27.6, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_5 },
							groups = {
								objective(1, {	-- 0/1 Dubious Lamp
									provider = { "i", 151749 },	-- Dubious Lamp
								}),
							},
						}),
						q(47592, {	-- Shine Bright Like a Diamond
							sourceQuest = 47591,	-- Wanna Buy a Lamp?
							provider = { "n", 103792 },	-- Griftah
							coord = { 45.4, 27.6, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_5 },
							groups = {
								objective(1, {	-- 0/1 Certified Organic Lamp Shining Kit
									provider = { "i", 151181 },	-- Certified Organic Lamp Shining Kit
								}),
							},
						}),
						q(47603, {	-- The Mysterious, Magnificent Al'Abas
							sourceQuest = 47592,	-- Shine Bright Like a Diamond
							provider = { "n", 123087 },	-- Al'Abas
							coord = { 45.0, 26.8, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_5 },
							groups = {
								objective(1, {	-- 0/1 Speak to Al'Abas
									provider = { "n", 123087 },	-- Al'Abas <The Magnificent>
									coord = { 45.8, 26.2, THE_HALL_OF_SHADOWS },
								}),
								objective(2, {	-- 0/1 Polished Lamp
									provider = { "i", 151197 },	-- Polished Lamp
								}),
							},
						}),
						q(47604, {	-- In the Land of Magic
							sourceQuest = 47603,	-- The Mysterious, Magnificent Al'Abas
							provider = { "n", 123087 },	-- Al'Abas
							coord = { 45.0, 26.8, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_5 },
							groups = {
								objective(1, {	-- 0/1 Speak to Al'Abas
									provider = { "n", 123087 },	-- Al'Abas <The Magnificent>
									coord = { 45.8, 26.2, THE_HALL_OF_SHADOWS },
								}),
							},
						}),
						q(47605, {	-- Coins of Air
							sourceQuest = 47604,	-- In the Land of Magic
							provider = { "n", 123087 },	-- Al'Abas
							coord = { 45.0, 26.8, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_5 },
							groups = { i(151131) },	-- Lamp of Al'Abas
						}),
						q(47606, {	-- Loyalty Is Its Own Reward
							sourceQuest = 47605,	-- Coins of Air
							provider = { "n", 123087 },	-- Al'Abas
							coord = { 45.0, 26.8, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_5 },
							groups = {
								objective(1, {	-- 0/1 Lamp of Al'Abas
									provider = { "i", 151131 },	-- Lamp of Al'Abas
								}),
								i(151143),	-- Shining Lamp of Al'Abas
							},
						}),
						q(47607, {	-- High Fash-Djinn
							sourceQuest = 47606,	-- Loyalty Is Its Own Reward
							provider = { "n", 123087 },	-- Al'Abas
							coord = { 45.0, 26.8, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_5 },
							groups = {
								objective(1, {	-- 0/1 Shining Lamp of Al'Abas
									provider = { "i", 151143 },	-- Shining Lamp of Al'Abas
								}),
								i(151144),	-- Gleaming Lamp of Al'Abas
							},
						}),
						q(47594, {	-- I'll Take Those, Thanks!
							sourceQuest = 47605,	-- Coins of Air
							provider = { "n", 103792 },	-- Griftah
							coord = { 45.4, 27.6, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_5 },
							isWeekly = true,
						}),
						q(47595, {	-- I Don't Need Them, But I'll Take Them
							sourceQuest = 47594,	-- I'll Take Those, Thanks!
							provider = { "n", 103792 },	-- Griftah
							coord = { 45.4, 27.6, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_5 },
							repeatable = true,
						}),
						-- Misc
						q(44202, {	-- For the Cause (A)
							provider = { "n", 113213 },	-- Master Mathias Shaw
							coord = { 40.5, 77.9, THE_HALL_OF_SHADOWS },
							races = ALLIANCE_ONLY,
							isDaily = true,
						}),
						q(44203, {	-- For the Cause (H)
							provider = { "n", 113213 },	-- Master Mathias Shaw
							coord = { 40.5, 77.9, THE_HALL_OF_SHADOWS },
							races = HORDE_ONLY,
							isDaily = true,
						}),
						q(43885, {	-- Hitting the Books
							provider = { "n", 102641 },	-- Filius Sparkstache <Archivist>
							coord = { 39.8, 70.2, THE_HALL_OF_SHADOWS },
							timeline = { REMOVED_7_3_0 },
						}),
						q(46148, {	-- Furthering Knowledge
							sourceQuest = 43885,	-- Hitting the Books
							provider = { "n", 102641 },	-- Filius Sparkstache <Archivist>
							coord = { 39.8, 70.2, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_1_5, REMOVED_7_3_0 },
						}),
						q(46129, {	-- Knowledge is Power
							sourceQuest = 46148,	-- Furthering Knowledge
							provider = { "n", 102641 },	-- Filius Sparkstache <Archivist>
							coord = { 39.8, 70.2, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_1_5, REMOVED_7_3_0 },
						}),
						q(46779, {	-- Further Advancement
							sourceQuests = {
								46058,	-- Champion: Lilian Voss
								46059,	-- Champion: Tess Greymane
							},
							provider = { "n", 98092 },	-- Nikki the Gossip
							coord = { 37.7, 44.8, THE_HALL_OF_SHADOWS },
							timeline = { ADDED_7_2_0 },
							groups = {
								objective(1, {	-- 0/1 Talk to Winstone Wolfe
									provider = { "n", 105998 },	-- Winstone Wolfe <The Wolf>
									coord = { 45.4, 70.2, THE_HALL_OF_SHADOWS },
								}),
							},
						}),
					}),
					n(SPECIAL, {
						gt(443, {	-- Plunder
							q(44204, {	-- Seal their Fates
								sourceQuest = 43015,	-- What Winstone Suggests
								provider = { "n", 110820 },	-- Scythe
								coord = { 61.6, 50.6, THE_HALL_OF_SHADOWS },
							}),
						}),
						gt(441, {	-- The Vault
							i(139781, {	-- Marin Noggenfogger's Lucky Coin
								description = YOU_GET_THESE_COINS_FROM_COMPLETING_MISSIONS_WITH_DESCRIPTION,
							}),
							q(44159, {	-- A Ticket for Marin
								sourceQuest = 44180,	-- Champion: Marin Noggenfogger
								qs = 140774,	-- Vault Ticket (QS!)
								coord = { 30.5, 70.4, THE_HALL_OF_SHADOWS },
								isWeekly = true,
							}),
							n(REWARDS, {
								description = THESE_ARE_COMMON_REWARDS_DESCRIPTION,
								groups = {
									i(130322),	-- Mask of Artful Dodging
									i(130324),	-- Boots of Artful Dodging
								},
							}),
							n(TREASURES, sharedData({
								cost = { { "i", 139781, 1 } },	-- Marin Noggenfogger's Lucky Coin
							}, {
								o(252273, {	-- Box of Throwing Daggers
									coord = { 31.7, 64.7, THE_HALL_OF_SHADOWS },
									groups = { i(139589) },	-- Poisoned Throwing Knives
								}),
								o(252267, {	-- Large Plundered Sack
									coord = { 32.9, 67.5, THE_HALL_OF_SHADOWS },
									groups = { i(141408) },	-- Uncrowned Shadowcraft Cap
								}),
								o(252270, {	-- Mysterious Crate
									i(139587),	-- Suspicious Crate (TOY!)
								}),
								o(252269, {	-- Pack of Battle Potions
									coord = { 36.7, 58.6, THE_HALL_OF_SHADOWS },
									groups = { i(139588) },	-- Pack of Battle Potions
								}),
								o(252284, {	-- Pile of Sticky Bombs
									coord = { 30.8, 59.1, THE_HALL_OF_SHADOWS },
									groups = { i(139584) },	-- Sticky Bombs
								}),
								o(252272, {	-- Smoky Boots
									coord = { 37.7, 57.6, THE_HALL_OF_SHADOWS },
									groups = { i(139592) },	-- Smoky Boots
								}),
								o(252282, {	-- Sparkling Set of Keys
									coord = { 37.3, 59.6, THE_HALL_OF_SHADOWS },
									groups = { i(94222) },	-- Key to the Palace of Lei Shen
								}),
								o(252279, {	-- Stolen Tome of Artifact Lore
									coord = { 36.9, 57.4, THE_HALL_OF_SHADOWS },
									groups = { i(139591) },	-- Stolen Tome of Artifact Lore
								}),
								o(252277, {	-- Thistle Tea
									coord = { 34.5, 63.7, THE_HALL_OF_SHADOWS },
									groups = { i(139586) },	-- Thistle Tea
								}),
								o(252289, {	-- Vanishing Powder
									coord = { 30.0, 67.6, THE_HALL_OF_SHADOWS },
									groups = { i(139585) },	-- Smoke Powder
								}),
							})),
						}),
						gt(444, {	-- Weapons Smuggler
							q(44195, {	-- Workorders for Armaments
								sourceQuest = 43015,	-- What Winstone Suggests
								provider = { "n", 110348 },	-- Mal
								coord = { 75.1, 56.4, THE_HALL_OF_SHADOWS },
							}),
						}),
					}),
					n(VENDORS, {
						n(103792, {	-- Griftah <Amazing Amulets>
							coord = { 45.4, 27.6, THE_HALL_OF_SHADOWS },
							groups = {
								i(120857, {	-- Barrel of Bandanas (TOY!)
									cost = { { "c", COIN_OF_AIR, 50000 } },
								}),
								i(151877, {	-- Barrel of Eyepatches (TOY!)
									cost = { { "c", COIN_OF_AIR, 50000 } },
									timeline = { ADDED_7_2_5 },
								}),
								i(151181, {	-- Certified Organic Lamp Shining Kit
									cost = 5000000,	-- 500g
								}),
								i(27982),	-- Charm of Potent and Powerful Passions
								i(27941),	-- Compassionate Critter's Friend
								i(120858, {	-- Crimson Shadowcap
									cost = { { "c", COIN_OF_AIR, 25000 } },
								}),
								i(151633, {	-- Dig Rat (PET!)
									cost = { { "c", COIN_OF_AIR, 10000 } },
									timeline = { ADDED_7_2_5 },
								}),
								i(151749),	-- Dubious Lamp
								i(120439, {	-- Embroidered Crimson and Gold Mask
									cost = { { "c", COIN_OF_AIR, 25000 } },
								}),
								i(120861, {	-- Fancy Crimson Shadowcap
									cost = { { "c", COIN_OF_AIR, 50000 } },
								}),
								i(120437, {	-- Forboding Black Mask
									cost = { { "c", COIN_OF_AIR, 5000 } },
								}),
								i(120433, {	-- Glamorous Purple Mask
									cost = { { "c", COIN_OF_AIR, 5000 } },
								}),
								i(151144, {	-- Gleaming Lamp of Al'Abas
									cost = 5000000,	-- 500g
								}),
								i(151180, {	-- Grimy Lamp
									cost = 5000000,	-- 500g
								}),
								i(34249),	-- Hula Girl Doll
								i(138954, {	-- Illusion: Poisoned (ILLUSION!)
									cost = { { "c", COIN_OF_AIR, 25000 } },
								}),
								i(120434, {	-- Immaculate White Mask
									cost = { { "c", COIN_OF_AIR, 5000 } },
								}),
								i(27992),	-- Infallible Tikbalang Ward
								i(151131, {	-- Lamp of Al'Abas
									cost = 5000000,	-- 500g
									timeline = { ADDED_7_2_5 },
								}),
								i(27940),	-- Marvelous Madstone of Immortality
								i(120435, {	-- Mossy Green Mask
									cost = { { "c", COIN_OF_AIR, 5000 } },
								}),
								i(27976),	-- Polished Pendant of Edible Energy
								i(74918),	-- Problem Solving Pendant
								i(120431, {	-- Rakish Orange Mask
									cost = { { "c", COIN_OF_AIR, 5000 } },
								}),
								i(27945),	-- Shark's Tooth of Bona Fide Fluidic Mobility
								i(151143, {	-- Shining Lamp of Al'Abas
									cost = 5000000,	-- 500g
									timeline = { ADDED_7_2_5 },
								}),
								i(120432, {	-- Sinister Rouge Mask
									cost = { { "c", COIN_OF_AIR, 25000 } },
								}),
								i(151569, {	-- Sneaky Marmot (PET!)
									cost = { { "c", COIN_OF_AIR, 10000 } },
									timeline = { ADDED_7_2_5 },
								}),
								i(27978),	-- Soap on a Rope
								i(27979),	-- Stone of Stupendous Springing Strides
								i(27944, {classes = IGNORED_VALUE}),	-- Talisman of True Treasure Tracking
							},
						}),
						n(99863, {	-- Jenri <Spymaster>
							coord = { 54.3, 41.0, THE_HALL_OF_SHADOWS },
							groups = {
								i(130329, {	-- Gloves of Artful Dodging
									cost = 746,	-- 7s 46c
								}),
								i(130325, {	-- Shoulder of Artful Dodging
									cost = 1093,	-- 10s 93c
								}),
								i(130323, {	-- Vest of Artful Dodging
									cost = 1450,	-- 14s 50c
								}),
								i(7676, {	-- Thistle Tea
									cost = 120,	-- 1s 20c
								}),
							},
						}),
						n(105986, {	-- Kelsey Steelspark <Quartermaster>
							coord = { 26.9, 36.9, THE_HALL_OF_SHADOWS },
							sym = {{"select","itemID",143727}},	-- Champion's Salute (TOY!)
							groups = {
								i(139745, {	-- Belt of the Uncrowned
									cost = 5000000,	-- 500g
								}),
								i(139739, {	-- Chestguard of the Uncrowned
									cost = 5000000,	-- 500g
								}),
								i(136803),	-- Dirty Tricks, Vol 1: Detection (CI!)
								i(139740, {	-- Footpads of the Uncrowned
									cost = 5000000,	-- 500g
								}),
								i(139741, {	-- Gloves of the Uncrowned
									cost = 5000000,	-- 500g
								}),
								i(139743, {	-- Leggings of the Uncrowned
									cost = 5000000,	-- 500g
								}),
								i(139742, {	-- Mask of the Uncrowned
									cost = 5000000,	-- 500g
								}),
								i(250787, {	-- Replica Crucible of the Uncrowned (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 5000 } },
								}),
								i(140943, {	-- Shadowstalker's Armor Kit
									cost = { { "c", ORDER_RESOURCES, 2000 } },
								}),
								i(140979, {	-- Shadowstalker's Greater Armor Kit
									cost = { { "c", ORDER_RESOURCES, 4000 } },
								}),
								i(140978, {	-- Shadowstalker's Lesser Armor Kit
									cost = { { "c", ORDER_RESOURCES, 500 } },
								}),
								i(140541),	-- Shiv of the Uncrowned
								i(140556),	-- Shortblade of the Uncrowned
								i(139744, {		-- Shoulderblades of the Uncrowned
									cost = 5000000,	-- 500g
								}),
								i(250788, {	-- Stolen Copy of the Blood Ledger (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 3000 } },
								}),
								i(250783, {	-- Uncrowned Apothecary's Cabinet (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 500 } },
								}),
								i(250784, {	-- Uncrowned Apothecary's Supplies (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 500 } },
								}),
								i(250785, {	-- Uncrowned Banner (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 1000 } },
								}),
								i(260776, {	-- Uncrowned Market Stall (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 1500 } },
								}),
								i(250786, {	-- Uncrowned Planning Table (DECOR!)
									timeline = { ADDED_11_2_7 },
									cost = { { "c", ORDER_RESOURCES, 2000 } },
								}),
								i(139746, {	-- Wristbands of the Uncrowned
									cost = 5000000,	-- 500g
								}),
							},
						}),
						n(105982, {	-- Smudge Thunderwood <Herbal Concoctions>
							coord = { 64.6, 44.2, THE_HALL_OF_SHADOWS },
							groups = { i(18160) }-- Recipe: Thistle Tea (RECIPE!)
						}),
						n(121282, {	-- Zan Shivsproket
							coord = { 42.5, 82.2, THE_HALL_OF_SHADOWS },
							sourceQuest = 46178,	-- Hiding In Plain Sight
							groups = {
								i(143490, {	-- Shadowblade's Crimson Omen (MOUNT!)
									sourceQuests = {
										46089,	-- Hiding in Plain Sight (A)
										46178,	-- Hiding in Plain Sight (H)
									},
									cost = { { "c", ORDER_RESOURCES, 1000 } },
									timeline = { ADDED_7_2_0 },
								}),
								i(143491, {	-- Shadowblade's Baneful Omen (MOUNT!)
									sourceQuests = {
										46089,	-- Hiding in Plain Sight (A)
										46178,	-- Hiding in Plain Sight (H)
									},
									cost = { { "c", ORDER_RESOURCES, 1000 } },
									timeline = { ADDED_7_2_0 },
								}),
								i(143492, {	-- Shadowblade's Lethal Omen (MOUNT!)
									sourceQuests = {
										46089,	-- Hiding in Plain Sight (A)
										46178,	-- Hiding in Plain Sight (H)
									},
									cost = { { "c", ORDER_RESOURCES, 1000 } },
									timeline = { ADDED_7_2_0 },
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
		cl(ROGUE, bubbleDownSelf({ classes = { ROGUE } }, {
			q(44871, { timeline = { ADDED_7_1_0 } }),	-- 7.1 World - 850 - Special - Moroes 1
			q(44872, { timeline = { ADDED_7_1_0 } }),	-- 7.1 World - 850 - Special - Moroes 2
			q(42061),	-- Charge Trigger Hit - triggered after leaving the citadel during the Fangs of the Devourer scenario
			q(43634,{isRepeatable=true}),	-- Looted Rogue Vault
			q(50804),	-- Opened the way to the order hall for the first time during "Call of The Uncrowned" (questID 40832)
			q(43716),	-- Rogue Vault Rare Triggered
			-- q(43719),	-- Rare Item One Obtained - looted the "Suspicious Crate" toy (itemID 139587)
			q(43720),	-- Rare Item Two Obtained - picking up the "Scroll of Teleport: Ravenholdt" (itemID 139590) in the Uncrowned Vault
			q(44615),	-- Tracking Quest: Mission 1 - completed the "Throwing SI:7 Off the Trail: Dalaran" mission
			q(44617),	-- Tracking Quest: Mission 2 - completed the "Throwing SI:7 Off the Trail: Stormheim" mission
			q(44618),	-- Tracking Quest: Mission 3 - completed the "Throwing SI:7 Off the Trail: Azsuna" mission
			q(44619),	-- Tracking Quest: Mission 4 - completed the "Throwing SI:7 Off the Trail: Highmountain" mission
			q(44620),	-- Tracking Quest: Mission 5 - completed the "Throwing SI:7 Off the Trail: Suramar" mission
			q(44621),	-- Tracking Quest: Mission 1 - completed the "Where In the World is Mathias?: Obvious Start" mission
			q(44622),	-- Tracking Quest: Mission 2 - completed the "Where In the World is Mathias?: Black Rook Hold" mission
			q(44623),	-- Tracking Quest: Mission 3 - completed the "Where In the World is Mathias?: Altar of End Times" mission
			q(44625),	-- Tracking Quest: Mission 4 - completed the "Where In the World is Mathias?: Gates of Valor" mission
			q(44626),	-- Tracking Quest: Mission 5 - completed the "Where In the World is Mathias?: SI:7" mission
			q(44651),	-- Tracking Quest: 7.0 Class Hall - Rogue - Chapter 1.5 - Pacing Mission - completed the "Spy Vs Spy" mission
			q(44652),	-- Tracking Quest: 7.0 Class Hall - Rogue - Chapter 2 - Troop B Recruiter Acquisition - completed the "Convincin' Old Yancey" mission
			q(45447),	-- Turned In Marin's Coin - give a Noggenfogger coin to Marin Noggenfogger
		})),
	}),
}));
