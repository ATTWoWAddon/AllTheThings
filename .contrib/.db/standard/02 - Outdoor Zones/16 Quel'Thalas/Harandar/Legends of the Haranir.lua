---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local CURRENTLY_REQUIRES_COMPLETING_ALL_LEGENDS_ON_ONE_CHARACTER_DESCRIPTION = createLocalizationString({
	readable = "Currently requires completing all 7 Legends on ONE character, and due to the account-wi...",
	constant = "CURRENTLY_REQUIRES_COMPLETING_ALL_LEGENDS_ON_ONE_CHARACTER_DESCRIPTION",
	export = true,
	text = {
		en = "Currently requires completing all 7 Legends on ONE character, and due to the account-wide lockout per week of completing 'Lost Legends' (89268) you can only get credit for one legend for one character per week! Choose wisely!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "目前需要在同一名角色上完成全部 7 个传奇，并且由于“失落的传说”（89268）的每周锁定是账号通用的，你每周只能在一个角色上获得一个传奇的进度！请谨慎选择！",
		-- TODO: tw = "",
	},
});
local THIS_BONUS_OBJECTIVE_IS_TRIGGERED_AFTER_YOU_INTERACT_DESCRIPTION = createLocalizationString({
	readable = "This 'Bonus Objective' is triggered after you interact with Ancient Visionstone and emb...",
	constant = "THIS_BONUS_OBJECTIVE_IS_TRIGGERED_AFTER_YOU_INTERACT_DESCRIPTION",
	export = true,
	text = {
		en = "This 'Bonus Objective' is triggered after you interact with Ancient Visionstone and embark on a Vision Walk.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与远古幻视石互动并开启幻视漫步后，将触发此“奖励目标”。",
		-- TODO: tw = "",
	},
});
local YOU_NEED_TO_BE_ON_THE_RESPECTIVE_LEGENDS_DESCRIPTION = createLocalizationString({
	readable = "You need to be on the respective 'Legends Never Die' Quest in order to see the lore obj...",
	constant = "YOU_NEED_TO_BE_ON_THE_RESPECTIVE_LEGENDS_DESCRIPTION",
	export = true,
	text = {
		en = "You need to be on the respective 'Legends Never Die' Quest in order to see the lore objects. You can discover 3 of them per week.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你需要正在进行“传说永不灭亡”成就对应的剧情任务，才能看到这些传说物品。每周可以发现其中 3 个。",
		-- TODO: tw = "",
	},
});

local LEGENDS_OF_THE_HARANIR = createHeader({
	readable = "Legends of the Haranir",
	icon = 7491037,
	text = {
		en = "Legends of the Haranir",
		de = "Legenden der Haranir",
		es = "Leyendas de los haranir",
		mx = "Leyendas de los haranir",
		fr = "Légendes des Haranir",
		it = "Leggende degli Haranir",
		ko = "하라니르의 전설",
		pt = "Lendas dos Haranir",
		ru = "Легенды хараниров",
		cn = "哈籁尼尔的传说",
		tw = "哈拉尼爾的傳說",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.HARANDAR, {
	n(LEGENDS_OF_THE_HARANIR, {
		n(ACHIEVEMENTS, {
			ach(61344, {	-- Chronicler of the Haranir
				title(680),	-- <Name>, Chronicler of the Haranir
			}),
			ach(61574, {	-- Legends Never Die
				i(264259),	-- On'ohia's Call (DECOR!)
			}),
			ach(42278, {	-- The Empty Cradle
				description = CURRENTLY_REQUIRES_COMPLETING_ALL_LEGENDS_ON_ONE_CHARACTER_DESCRIPTION,
			}),
		}),
		n(EVENT_COMPLETION, {
			i(269703, {	-- Avid Learner's Supply Pack
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(268487, {	-- Avid Learner's Supply Pack (Pre-Season)
				timeline = { ADDED_12_0_1_LAUNCH, REMOVED_12_0_1_SEASONSTART },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(263467, {	-- Avid Learner's Supply Pack (Season 1)
				timeline = { ADDED_12_0_1_SEASONSTART, REMOVED_12_1_0 },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(279525, {	-- Avid Learner's Supply Pack (Season 2)
				timeline = { ADDED_12_1_0, REMOVED_12_2_0 },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
			i(288934, {	-- Avid Learner's Supply Pack (Season 3)
				timeline = { ADDED_12_2_0, REMOVED_13_0_0 },
				sym = SYM.MIDNIGHT.QUELTHALAS_ZONE_REWARDS,
			}),
		}),
		n(QUESTS, {	-- Legends Never Die
			header(HEADERS.AchCriteria, 61574.01, {	-- Wey'nan's Ward
				q(88993, {	-- Wey'nan's Ward
					sourceQuest = 89268,	-- Lost Legends
					provider = { "n", 238170 },	-- Zur'ashar Kassameh
					coord = { 54.2, 53.1, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/1 Meditate at the Ancient Visionstone
							provider = { "n", 241117 },	-- Ancient Visionstone
						}),
						i(263037),	-- Replica Wey'nan's Ward (DECOR!)
					},
					lockCriteria = { 1, "achID", 61574 },	-- Legends Never Die
				}),
			}),
			header(HEADERS.AchCriteria, 61574.02, {	-- The Cauldron of Echoes
				q(88994, {	-- The Cauldron of Echoes
					sourceQuest = 89268,	-- Lost Legends
					provider = { "n", 238170 },	-- Zur'ashar Kassameh
					coord = { 54.2, 53.1, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/1 Meditate at the Ancient Visionstone
							provider = { "n", 245531 },	-- Ancient Visionstone
						}),
						i(263315),	-- Bubbling Haranir Cauldron (DECOR!)
					},
					lockCriteria = { 1, "achID", 61574 },	-- Legends Never Die
				}),
			}),
			header(HEADERS.AchCriteria, 61574.03, {	-- Aln'hara's Bloom
				q(88995, {	-- Aln'hara's Bloom
					sourceQuest = 89268,	-- Lost Legends
					provider = { "n", 238170 },	-- Zur'ashar Kassameh
					coord = { 54.2, 53.1, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/1 Meditate at the Ancient Visionstone
							provider = { "n", 241541 },	-- Ancient Visionstone
						}),
						i(263196),	-- Harandar Glowvine Lantern (DECOR!)
					},
					lockCriteria = { 1, "achID", 61574 },	-- Legends Never Die
				}),
			}),
			header(HEADERS.AchCriteria, 61574.04, {	-- The Echoless Flame
				q(88996, {	-- The Echoless Flame
					sourceQuest = 89268,	-- Lost Legends
					provider = { "n", 238170 },	-- Zur'ashar Kassameh
					coord = { 54.2, 53.1, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/1 Meditate at the Ancient Visionstone
							provider = { "n", 241836 },	-- Ancient Visionstone
						}),
						i(264262),	-- Haranir Whistling Arrow (DECOR!)
					},
					lockCriteria = { 1, "achID", 61574 },	-- Legends Never Die
				}),
			}),
			header(HEADERS.AchCriteria, 61574.05, {	-- Russula's Outreach
				q(88997, {	-- Russula's Outreach
					sourceQuest = 89268,	-- Lost Legends
					provider = { "n", 238170 },	-- Zur'ashar Kassameh
					coord = { 54.2, 53.1, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/1 Meditate at the Ancient Visionstone
							provider = { "n", 241836 },	-- Ancient Visionstone
						}),
						i(262906),	-- Harandar Anvil (DECOR!)
					},
					lockCriteria = { 1, "achID", 61574 },	-- Legends Never Die
				}),
			}),
			header(HEADERS.AchCriteria, 61574.06, {	-- Root of the World
				q(88998, {	-- Root of the World
					sourceQuest = 89268,	-- Lost Legends
					provider = { "n", 238170 },	-- Zur'ashar Kassameh
					coord = { 54.2, 53.1, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/1 Meditate at the Ancient Visionstone
							provider = { "n", 241117 },	-- Ancient Visionstone
						}),
						i(263041),	-- Replica Root of the World (DECOR!)
					},
					lockCriteria = { 1, "achID", 61574 },	-- Legends Never Die
				}),
			}),
			header(HEADERS.AchCriteria, 61574.07, {	-- Sky's Hope
				q(88999, {	-- Sky's Hope
					sourceQuest = 90743,	-- Ritual Reinforcement
					provider = { "n", 238170 },	-- Zur'ashar Kassameh
					coord = { 54.2, 53.1, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/1 Meditate at the Ancient Visionstone
							provider = { "n", 249257 },	-- Ancient Visionstone
						}),
						i(253443),	-- Replica Sky's Hope (DECOR!)
					},
					lockCriteria = { 1, "achID", 61574 },	-- Legends Never Die
				}),
			}),
		}),
		n(QUESTS, sharedData({
			provider = { "n", 238170 },	-- Zur'ashar Kassameh
			coord = { 54.2, 53.1, MAP.MIDNIGHT.HARANDAR },
			maxReputation = { FACTION_HARATI, 20 },
			isWeekly = true
		}, {
			q(92713),	-- Echoes Rekindled
			q(89268),	-- Lost Legends
			q(92720),	-- The Story of Aln'hara's Bloom
			q(91492, {	-- The Tale of Aln'hara's Bloom
				description = THIS_BONUS_OBJECTIVE_IS_TRIGGERED_AFTER_YOU_INTERACT_DESCRIPTION,
				sourceQuest = 88995,	-- Aln'hara's Bloom
				provider = { "n", 241541 },	-- Ancient Visionstone
				coord = { 54.7, 65.1, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/4 Strange wildlife observed
						providers = {
							{ "n", 255206 },	-- Rutaani Sapling
							{ "n", 248227 },	-- Rancidbloom Potatoad
							{ "n", 248226 },	-- Whispering Petalwing
							{ "n", 248205 },	-- Auralight Moth
						},
						coords = {
							{ 54.6, 64.2, MAP.MIDNIGHT.HARANDAR },
							{ 53.6, 66.0, MAP.MIDNIGHT.HARANDAR },
							{ 53.4, 65.4, MAP.MIDNIGHT.HARANDAR },
							{ 54.0, 65.0, MAP.MIDNIGHT.HARANDAR },
						},
					}),
					objective(4, {	-- 0/1 Aln'hara's Bloom
						providers = {
							{ "i", 248139 },	-- Aln'hara's Bloom
							{ "o", 564560 },	-- Aln'hara's Bloom
						},
						coord = { 55.8, 67.0, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(92722),	-- The Story of Russula's Outreach
			q(91507, {	-- The Tale of Russula
				description = THIS_BONUS_OBJECTIVE_IS_TRIGGERED_AFTER_YOU_INTERACT_DESCRIPTION,
				sourceQuest = 88997,	-- Russula's Outreach
				provider = { "n", 241836 },	-- Ancient Visionstone
				coord = { 64.6, 38.6, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/8 Combatants slain
						providers = {
							{ "n", 249703 },	-- Rutaani Skirmisher
							{ "n", 249704 },	-- Fungarian Brawler
						},
						coords = {
							{ 63.8, 38.1, MAP.MIDNIGHT.HARANDAR },
							{ 63.9, 37.3, MAP.MIDNIGHT.HARANDAR },
						},
					}),
					objective(3, {	-- 0/1 Speak with Roonek
						provider = { "n", 250551 },	-- Roonek <Grove Chief>
						coord = { 63.4, 37.4, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(4, {	-- 0/1 Speak with Pustulehelm
						provider = { "n", 250537 },	-- Pustulehelm <Capwarden>
						coord = { 62.4, 39.4, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(5, {	-- 0/1 Speak with Russula
						provider = { "n", 250640 },	-- Russula
						coord = { 62.4, 38.0, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(6, {	-- 0/3 Consume Rich Soil
						provider = { "n", 250679 },	-- Rich Soil
						coord = { 61.6, 38.8, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(7, {	-- 0/8 Warbound combatants subdued
						providers = {
							{ "n", 250862 },	-- Warbound Fungarian
							{ "n", 250863 },	-- Warbound Rutaani
						},
						coord = { 61.4, 36.2, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(92725),	-- The Story of Sky's Hope
			q(91509, {	-- The Tale of a Stone Falls from the Sky
				description = THIS_BONUS_OBJECTIVE_IS_TRIGGERED_AFTER_YOU_INTERACT_DESCRIPTION,
				sourceQuest = 88999,	-- Sky's Hope
				provider = { "n", 241836 },	-- Ancient Visionstone
				coord = { 72.3, 55.7, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(3, {	-- 0/1 &lt;Speak with Tarati&gt;
						provider = { "n", 249307 },	-- Tarati <Rutaani Elder>
						coord = { 73.6, 58.4, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(4, {	-- 0/1 &lt;Speak with Thornhat&gt;
						provider = { "n", 249308 },	-- Thornhat <Fungarian Elder>
						coord = { 73.4, 57.4, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(5, {	-- 0/1 Commune with Awe'ohna
						provider = { "n", 249403 },	-- Awe'ohna
						coord = { 72.6, 57.6, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(6, {	-- 0/100% Fly along Awe'ohna's path and try to reach the Cradle
						provider = { "n", 249567 },	-- Ring
					}),
					objective(7, {	-- 0/1 Blessing ceremony begun
						provider = { "o", 568428 },	-- Sky's Hope
						coord = { 71.9, 57.0, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(92719),	-- The Story of the Cauldron of Echoes
			q(90889, {	-- Tale of the Echoes of Sai'alyo
				description = THIS_BONUS_OBJECTIVE_IS_TRIGGERED_AFTER_YOU_INTERACT_DESCRIPTION,
				sourceQuest = 88994,	-- The Cauldron of Echoes
				provider = { "n", 245531 },	-- Ancient Visionstone
				coord = { 61.6, 20.6, MAP.MIDNIGHT.HARANDAR },
				qis = {
					243589,	-- Alndust (QI!)
					243584,	-- Amethryl Petals (QI!)
					243583,	-- Iridescent Carapace (QI!)
				},
				groups = {
					objective(3, {	-- 0/10 Animated Paint squished
						providers = {
							{ "n", 245755 },	-- Animated Paint
							{ "n", 245777 },	-- Animated Paint
						},
						coords = {
							{ 60.4, 17.0, MAP.MIDNIGHT.HARANDAR },
							{ 60.6, 16.4, MAP.MIDNIGHT.HARANDAR },
						},
					}),
				},
			}),
			q(92724),	-- The Story of the Root of the World
			q(91508, {	-- Tale of Rootways and Wardens
				description = THIS_BONUS_OBJECTIVE_IS_TRIGGERED_AFTER_YOU_INTERACT_DESCRIPTION,
				sourceQuest = 88998,	-- Root of the World
				provider = { "n", 241836 },	-- Ancient Visionstone
				coord = { 44.3, 38.3, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/1 Dying Root inspected
						provider = { "o", 565735 },	-- Dying Root
						coord = { 43.1, 37.7, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(2, {	-- 0/1 Bend Roots to Ruilla's Will
						provider = { "n", 248749 },	-- Bend Roots to Ruilla's Will
					}),
					objective(4, {	-- 0/1 Rootway to Azeroth revealed
						provider = { "n", 248839 },	-- Rootway to Azeroth
					}),
				},
			}),
			q(92721),	-- The Story of the Echoless Flame
			q(91506, {	-- Tale of the First Shul'ka and the Flame
				description = THIS_BONUS_OBJECTIVE_IS_TRIGGERED_AFTER_YOU_INTERACT_DESCRIPTION,
				sourceQuest = 88996,	-- The Echoless Flame
				provider = { "n", 241836 },	-- Ancient Visionstone
				coord = { 64.6, 38.6, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(2, {	-- 0/100% Attune to the Echoless Flame
						provider = { "o", 563492 },	-- Containment Ward
						coord = { 62.2, 38.6, MAP.MIDNIGHT.HARANDAR },
					}),
				},
			}),
			q(92716),	-- The Story of Wey'nan's Ward
			q(90536, {	-- The Tale of Wey'nan's Ward
				description = THIS_BONUS_OBJECTIVE_IS_TRIGGERED_AFTER_YOU_INTERACT_DESCRIPTION,
				sourceQuest = 88993,	-- Wey'nan's Ward
				provider = { "n", 241117 },	-- Ancient Visionstone
				coord = { 44.3, 38.3, MAP.MIDNIGHT.HARANDAR },
				groups = {
					objective(1, {	-- 0/6 Zaratti forces slain
						providers = {
							{ "n", 237046 },	-- Zaratti Bloodpetal
							{ "n", 240970 },	-- Zaratti Fanatic
							{ "n", 240997 },	-- Zaratti Bloombinder
						},
						coords = {
							{ 43.2, 37.4, MAP.MIDNIGHT.HARANDAR },
							{ 43.4, 38.2, MAP.MIDNIGHT.HARANDAR },
							{ 47.2, 50.0, MAP.MIDNIGHT.HARANDAR },
						},
					}),
					objective(3, {	-- 0/1 Fragrant Mushroom Cap
						providers = {
							{ "i", 241349 },	-- Fragrant Mushroom Cap
							{ "o", 531174 },	-- Fragrant Mushroom
						},
						coords = {
							{ 41.1, 35.9, MAP.MIDNIGHT.HARANDAR },
							{ 41.3, 34.9, MAP.MIDNIGHT.HARANDAR },
							{ 41.4, 36.2, MAP.MIDNIGHT.HARANDAR },
							{ 41.5, 35.4, MAP.MIDNIGHT.HARANDAR },
							{ 41.7, 36.3, MAP.MIDNIGHT.HARANDAR },
							{ 41.8, 36.5, MAP.MIDNIGHT.HARANDAR },
						},
					}),
					objective(4, {	-- 0/1 Wey'nan slain
						provider = { "n", 241560 },	-- Wey'nan
						coord = { 41.2, 35.2, MAP.MIDNIGHT.HARANDAR },
					}),
					objective(5, {	-- 0/1 Zarat's Head
						provider = { "i", 241611 },	-- Zarat's Head
					}),
					objective(6, {	-- 0/1 Wey'nan's Ward slain
						provider = { "n", 241831 },	-- Wey'nan's Ward
					}),
				},
			}),
		})),
		n(QUESTS, {
			header(HEADERS.Achievement, 42278, sharedData({	-- The Empty Cradle
				provider = { "n", 238170 },	-- Zur'ashar Kassameh
				coord = { 54.2, 53.1, MAP.MIDNIGHT.HARANDAR },
				sourceQuests = {
					91456,	-- Aln'hara's Bloom
					88998,	-- Root of the World
					91512,	-- Russula's Outreach
					88999,	-- Sky's Hope
					91054,	-- The Cauldron of Echoes
					91511,	-- The Echoless Flame
					91053,	-- Wey'nan's Ward
				},
			},{
				-- Exo Note: Achievement has 4 criteria, hence I suspect it has 4 quests that need to be completed on the same character. They unlock by Completing the Relic quests from 'Legends Never Die'
				q(90733, {	-- The Listener
					sourceQuestNumRequired = 1,
				}),
				q(90734, {	-- In the Name of the Goddess
					sourceQuestNumRequired = 3,
				}),
				q(90735, {	-- The Stolen Staff
					sourceQuestNumRequired = 5,
				}),
			})),
			header(HEADERS.Achievement, 42278, {	-- The Empty Cradle
				q(90738, {	-- To the Blossoming Terrace
					qg = 243759,	-- Aksem
					sourceQuest =  90735,	-- The Stolen Staff
					coord = { 53.4, 49.5, MAP.MIDNIGHT.HARANDAR },
				}),
				q(90736, {	-- That's Not Yours
					qg = 243762,	-- Shul'ka Seila
					sourceQuest =  90738,	-- To the Blossoming Terrace
					coord = { 58.8, 47.7, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/8 Stolen Belongings
							providers = {
								{ "i", 246221 },	-- Stolen Belongings
								{ "o", 536214 },	-- Blossom-Bound Nest
							},
							coords = {
								{ 59.3, 45.6, MAP.MIDNIGHT.HARANDAR },
								{ 59.3, 47.4, MAP.MIDNIGHT.HARANDAR },
								{ 59.4, 44.6, MAP.MIDNIGHT.HARANDAR },
								{ 59.6, 44.7, MAP.MIDNIGHT.HARANDAR },
								{ 60.3, 43.8, MAP.MIDNIGHT.HARANDAR },
								{ 60.7, 43.5, MAP.MIDNIGHT.HARANDAR },
							},
						}),
					}
				}),
				q(90737, {	-- Nested Clues
					qg = 243762,	-- Shul'ka Seila
					sourceQuest =  90738,	-- To the Blossoming Terrace
					coord = { 58.8, 47.7, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/1 First Thiever's Nest searched
							provider = { "n", 246443 },	-- Thiever's Nest
							coord = { 59.6, 44.4, MAP.MIDNIGHT.HARANDAR },
						}),
						objective(2, {	-- 0/1 Second Thiever's Nest searched
							provider = { "n", 246889 },	-- Thiever's Nest
							coord = { 60.8, 45.4, MAP.MIDNIGHT.HARANDAR },
						}),
						objective(3, {	-- 0/1 Third Thiever's Nest searched
							provider = { "n", 246442 },	-- Thiever's Nest
							coord = { 61.8, 44.8, MAP.MIDNIGHT.HARANDAR },
						}),
					},
				}),
				q(90739, {	-- The Root of Things
					qg = 243762,	-- Shul'ka Seila
					sourceQuests = {
						90736,	-- That's Not Yours
						90737,	-- Nested Clues
					},
					coord = { 58.8, 47.7, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(2, {	-- 0/1 Seila confronted
							provider = { "n", 243763 },	-- Shul'ka Seila
							coord = { 60.8, 45.4, MAP.MIDNIGHT.HARANDAR },
						}),
					},
				}),
				q(90740, {	-- A Legend to Know
					sourceQuests = { 90739 },	-- The Root of Things
					provider = { "n", 243759 },	-- Aksem
					coord = { 53.4, 49.4, MAP.MIDNIGHT.HARANDAR },
				}),
				q(90741, {	-- Once More Into the Rift
					sourceQuest = 90740,	-- A Legend to Know
					qg = 238170,	-- Zur'ashar Kassameh
					coord = { 54.2, 53.1, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/1 Speak to Aksem
							provider = { "n", 243759 },	-- Aksem <High Priest of the Cradle>
							coord = { 53.4, 49.4, MAP.MIDNIGHT.HARANDAR },
						}),
					},
				}),
				q(90742, {	-- Shrouded by Aln'hara
					sourceQuest = 90741,	-- Once More Into the Rift
					qg = 243795,	-- Orweyna
					coord = { 61.8, 62.2, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(3, {	-- 0/100% Water Infused with Aln'hara Essence
							providers = {
								{ "n", 241646 },	-- Rift Shade
								{ "n", 237658 },	-- Lured Manifestation
								{ "n", 237681 },	-- Decaying Essence
								{ "n", 237682 },	-- Putrefying Wraith
								{ "n", 237684 },	-- Coalesced Spirit
								{ "n", 237683 },	-- Aln Oozeling
							},
						}),
					},
				}),
				q(90743, {	-- Ritual Reinforcement
					sourceQuest = 90741,	-- Once More Into the Rift
					qg = 243794,	-- Shul'ka Seila
					coord = { 61.8, 62.2, MAP.MIDNIGHT.HARANDAR },
					groups = {
						objective(1, {	-- 0/3 Ritual Offerings made
							providers = {
								{ "n", 243799 },	-- Ritual Offering
								{ "n", 246718 },	-- Ritual Offering
								{ "n", 246719 },	-- Ritual Offering
							},
						}),
					},
				}),
				q(90744, {	-- The Dreamrift: Malformed Mystery
					sourceQuest = 90743,	-- Ritual Reinforcement
					qg = 243795,	-- Orweyna
					coord = { 61.8, 62.2, MAP.MIDNIGHT.HARANDAR },
				}),
				q(90745, {	-- The Empty Cradle
					sourceQuests = { 90744 },	-- The Dreamrift: Malformed Mystery
					provider = { "n", 243759 },	-- Aksem
					coord = { 53.4, 49.4, MAP.MIDNIGHT.HARANDAR },
					groups = { i(260306) },	-- Distorted Memory (PET!)
				}),
			}),
		}),
		n(TREASURES, {
			lore = "Discover all of the lore objects found within the Legends of the Haranir relic stories.",
			description = YOU_NEED_TO_BE_ON_THE_RESPECTIVE_LEGENDS_DESCRIPTION,
			groups = {
				o(579236, {	-- Echoes of Our Past--Part 1: Fading History
					sourceQuest = 88994,	-- The Cauldron of Echoes
					coord = { 60.0, 20.9, MAP.MIDNIGHT.HARANDAR },
					questID = 93475,
				}),
				o(579237, {	-- Echoes of Our Past--Part 2: Alndust
					sourceQuest = 88994,	-- The Cauldron of Echoes
					coord = { 59.7, 18.5, MAP.MIDNIGHT.HARANDAR },
					questID = 93474,
				}),
				o(579238, {	-- Echoes of Our Past--Part 3: Dangerous Memories
					sourceQuest = 88994,	-- The Cauldron of Echoes
					coord = { 61.1, 16.0, MAP.MIDNIGHT.HARANDAR },
					questID = 93473,
				}),
				o(579233, {	-- Laments of Wey'nan--Part 1: Finding Hope
					sourceQuest = 88993,	-- Wey'nan's Ward
					coord = { 43.2, 37.3, MAP.MIDNIGHT.HARANDAR },
					questID = 93470,
				}),
				o(579234, {	-- Lament of Wey'nan--Part 2: Hunting Purpose
					sourceQuest = 88993,	-- Wey'nan's Ward
					coord = { 41.6, 35.9, MAP.MIDNIGHT.HARANDAR },
					questID = 93471,
				}),
				o(579235, {	-- Laments of Wey'nan--Part 3: There Must Be More
					sourceQuest = 88993,	-- Wey'nan's Ward
					coord = { 42.3, 35.5, MAP.MIDNIGHT.HARANDAR },
					questID = 93472,
				}),
				o(579239, {	-- Seeker's Trail--Part 1: Call of Aln'hara
					sourceQuest = 88995,	-- Aln'hara's Bloom
					coord = { 53.7, 67.0, MAP.MIDNIGHT.HARANDAR },
					questID = 93479,
				}),
				o(579240, {	-- Seeker's Trail--Part 2: Seeking Peace
					sourceQuest = 88995,	-- Aln'hara's Bloom
					coord = { 55.0, 66.3, MAP.MIDNIGHT.HARANDAR },
					questID = 93478,
				}),
				o(579241, {	-- Seeker's Trail--Part 3: Unending Mission
					sourceQuest = 88995,	-- Aln'hara's Bloom
					coord = { 55.9, 66.9, MAP.MIDNIGHT.HARANDAR },
					questID = 93476,
				}),
				o(579242, {	-- Tending the Lands--Part 1: The Conflict
					sourceQuest = 88997,	-- Russula's Outreach
					coord = { 63.4, 40.1, MAP.MIDNIGHT.HARANDAR },
					questID = 93485,
				}),
				o(579243, {	-- Tending the Lands--Part 2: The Plan
					sourceQuest = 88997,	-- Russula's Outreach
					coord = { 61.0, 39.0, MAP.MIDNIGHT.HARANDAR },
					questID = 93484,
				}),
				o(579244, {	-- Tending the Lands--Part 3: The Cycle
					sourceQuest = 88997,	-- Russula's Outreach
					coord = { 61.4, 37.2, MAP.MIDNIGHT.HARANDAR },
					questID = 93483,
				}),
				o(579123, {	-- Words of Obayo--Part 1: The Flame
					sourceQuest = 88996,	-- The Echoless Flame
					coord = { 64.9, 38.5, MAP.MIDNIGHT.HARANDAR },
					questID = 93482,
				}),
				o(579130, {	-- Words of Obayo--Part 2: The Rift
					sourceQuest = 88996,	-- The Echoless Flame
					coord = { 61.4, 35.0, MAP.MIDNIGHT.HARANDAR },
					questID = 93481,
				}),
				o(579131, {	-- Words of Obayo--Part 3: The Silence
					sourceQuest = 88996,	-- The Echoless Flame
					coord = { 62.6, 35.7, MAP.MIDNIGHT.HARANDAR },
					questID = 93480,
				}),
				o(579180, {	-- Ways of the Roots--Part 1: Serving
					sourceQuest = 88998,	-- Root of the World
					questID = 93488,
					coord = { 40.8, 36.3, MAP.MIDNIGHT.HARANDAR },
				}),
				o(579182, {	-- Ways of the Roots--Part 2: Growing
					sourceQuest = 88998,	-- Root of the World
					questID = 93487,
					coord = { 41.5, 34.1, MAP.MIDNIGHT.HARANDAR },
				}),
				o(579183, {	-- Ways of the Roots--Part 3: Pruning
					sourceQuest = 88998,	-- Root of the World
					questID = 93486,
					coord = { 40.5, 34.7, MAP.MIDNIGHT.HARANDAR },
				}),
				o(579201, {	-- Awe'ohna's Path--Part 1: Questions
					sourceQuest = 88999,	-- Sky's Hope
					questID = 93491,
					coord = { 71.9, 59.0, MAP.MIDNIGHT.HARANDAR },
				}),
				o(579202, {	-- Awe'ohna's Path--Part 2: Answers
					sourceQuest = 88999,	-- Sky's Hope
					questID = 93490,
					coord = { 73.5, 58.2, MAP.MIDNIGHT.HARANDAR },
				}),
				o(579203, {	-- Awe'ohna's Path--Part 3: The Cradle
					sourceQuest = 88999,	-- Sky's Hope
					questID = 93489,
					coord = { 73.5, 57.5, MAP.MIDNIGHT.HARANDAR },
				}),
			},
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.HARANDAR, {
			n(LEGENDS_OF_THE_HARANIR, {
				-- weekly account-wide lockout
				q(89284, name(HEADERS.Quest,89268,{isWeekly=true})),	-- Lost Legends (weekly AW lockout)
				q(97163, name(HEADERS.Quest,89268,{isWeekly=true})),	-- After turning in the weekly -- TODO: Confirm accountwide
				-- weekly per character choice
				q(89266, name(HEADERS.NPC,241213,{isWeekly=true})),	-- Triggered after choosing 'Wey'nan's Ward' during 'Lost Legends' (89268)
				q(91049, name(HEADERS.NPC,243491,{isWeekly=true})),	-- Triggered after choosing 'Cauldron of Echoes' during 'Lost Legends' (89268)
				q(91516, name(HEADERS.NPC,243540,{isWeekly=true})),	-- Triggered after choosing 'The Echoless Flame' during 'Lost Legends' (89268)
				q(91517, name(HEADERS.NPC,243542,{isWeekly=true})),	-- Triggered after choosing 'Russula's Outreach' during 'Lost Legends' (89268)
				q(91455, name(HEADERS.NPC,243514,{isWeekly=true})),	-- Triggered after choosing 'Aln'hara's Bloom' during 'Lost Legends' (89268)
				q(91518, name(HEADERS.NPC,243544,{isWeekly=true})),	-- Triggered after choosing 'Root of the World' during 'Lost Legends' (89268)
				q(91519, name(HEADERS.NPC,244728,{isWeekly=true})),	-- Triggered after choosing 'Sky's Hope' during 'Lost Legends' (89268)
				-- one-time per character completions
				q(91053, name(HEADERS.Quest,88993)),	-- Triggered after turning in 'Lost Legends' (89268), after choosing 'Wey'nan's Ward'
				q(91054, name(HEADERS.Quest,88994)),	-- Triggered after turning in 'Lost Legends' (89268), after choosing 'Bubbling Haranir Cauldron'
				q(91511, name(HEADERS.Quest,88996)),	-- The Echoless Flame completed
				q(91512, name(HEADERS.Quest,88997)),	-- Russula's Outreach completed
				q(91456, name(HEADERS.Quest,88995)),	-- Aln'hara's Bloom completed
				q(91513, name(HEADERS.Quest,88998)),	-- Root of the World completed
				q(91515, name(HEADERS.Quest,88999)),	-- Sky's Hope completed
				q(94966),	-- during 90745 [The Empty Cradle]
			}),
		}),
	}),
}));
