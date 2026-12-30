-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local IF_YOU_DONT_SEE_QUESTGIVER_IN_THE_VEILED_DESCRIPTION = createLocalizationString({
	readable = "If you don't see questgiver in The Veiled Stair, look in the Binan Village to the north.",
	constant = "IF_YOU_DONT_SEE_QUESTGIVER_IN_THE_VEILED_DESCRIPTION",
	export = true,
	text = {
		en = "If you don't see questgiver in The Veiled Stair, look in the Binan Village to the north.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你在雾纱栈道看不到任务发布者，请到北边的彼岸村寻找。",
		-- TODO: tw = "",
	},
});
local MINI_GUIDE_TO_FARM_BOTH_BOXES_STEP_CREATE_DESCRIPTION = createLocalizationString({
	readable = "Mini Guide to farm both boxes: Step 1: Create a class-trial character. Step 2: Enter th...",
	constant = "MINI_GUIDE_TO_FARM_BOTH_BOXES_STEP_CREATE_DESCRIPTION",
	export = true,
	text = {
		en = "Mini Guide to farm both boxes:\nStep 1: Create a class-trial character.\nStep 2: Enter the portal room to travel to Jade Forest & fly to the Vale of Eternal Blossoms capital.\nStep 3: Pick up the Quest 'Heroic Deeds' in the middle of the capital.\nStep 4: Fly to the Seat of Knowledge and pick up the quest 'The King and the Council'.\nStep 5: Complete the 'Blood in the Snow' scenario on heroic.\nStep 6: Turn in the quest 'The King and the Council' and pick up the follow-up quest 'The Warchief and the Darkness'.\nStep 7: Complete the \"Dark heart of Pandaria\" scenario on either normal or heroic.\nStep 8: Turn in all quests, open all the boxes, logout & delete the trial character. Repeat Step 1-8.\nYou can create 4 trial characters per hour and 12 per week (based on realtime).\nBonus: The Trial Char can also be used to kill the World Boss on the Timless Isle. Talk to Chromie at the Seat Entrance for a free teleport.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "刷取两个宝箱的简明指南：\n第 1 步：创建一个职业试玩角色。\n第 2 步：进入传送门房间前往翡翠林，再飞到锦绣谷的主城。\n第 3 步：在主城中央接取任务“英雄事迹”。\n第 4 步：飞到知识之座，接取任务“国王与议会”。\n第 5 步：以英雄难度完成“雪中血”场景战役。\n第 6 步：交还任务“国王与议会”，并接取后续任务“大酋长与黑暗”。\n第 7 步：以普通或英雄难度完成“潘达利亚的黑暗之心”场景战役。\n第 8 步：交还所有任务，打开所有宝箱，登出并删除试玩角色。重复第 1-8 步。\n每小时可创建 4 个试玩角色，每周可创建 12 个（按现实时间计算）。\n额外提示：试玩角色还可以用来击杀永恒岛的世界首领。在知识之座入口处与克罗米交谈即可免费传送。",
		-- TODO: tw = "",
	},
});
local REWARDED_FOR_COMPLETING_A_RANDOM_SCENARIO_DESCRIPTION = createLocalizationString({
	readable = "Rewarded for completing a random scenario.",
	constant = "REWARDED_FOR_COMPLETING_A_RANDOM_SCENARIO_DESCRIPTION",
	export = true,
	text = {
		en = "Rewarded for completing a random scenario.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成随机场景战役后获得奖励。",
		-- TODO: tw = "",
	},
});
local REWARDED_FOR_COMPLETING_THE_KING_AND_THE_COUNCIL_DESCRIPTION = createLocalizationString({
	readable = "Rewarded for completing The King and the Council and The Warchief and the Darkness quests.",
	constant = "REWARDED_FOR_COMPLETING_THE_KING_AND_THE_COUNCIL_DESCRIPTION",
	export = true,
	text = {
		en = "Rewarded for completing |cFFFFD700The King and the Council|r and |cFFFFD700The Warchief and the Darkness|r quests.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成|cFFFFD700国王与议会|r和|cFFFFD700大酋长与黑暗|r任务后获得奖励。",
		-- TODO: tw = "",
	},
});
local REWARDED_FOR_COMPLETING_HEROIC_DEEDS_QUEST_DESCRIPTION = createLocalizationString({
	readable = "Rewarded for completing Heroic Deeds quest.",
	constant = "REWARDED_FOR_COMPLETING_HEROIC_DEEDS_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "Rewarded for completing |cFFFFD700Heroic Deeds|r quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成|cFFFFD700英雄事迹|r任务后获得奖励。",
		-- TODO: tw = "",
	},
});

SCENARIOS = createHeader({
	readable = "Scenarios",
	constant = "SCENARIOS",
	minilist_ignore = true,
	icon = 647976,
	text = {
		en = [[~SCENARIOS]],
	},
});

-- #if ANYCLASSIC
local REMOVED_WITH_LANDFALL_ONUPDATE = FUNCTION_TEMPLATES.GenerateOnUpdateRemovedWithPhase(MOP_PHASE_LANDFALL, 50100);
local REMOVED_WITH_ESCALATION_ONUPDATE = FUNCTION_TEMPLATES.GenerateOnUpdateRemovedWithPhase(MOP_PHASE_ESCALATION, 50300);
-- #endif

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.MOP, {
	applyclassicphase(MOP_PHASE_ONE, n(SCENARIOS, {
		-- #if AFTER 6.0.1
		crs = { 78709 },	-- Lorewalker Fu <Scenario Storyteller>
		-- #endif
		lvl = lvlsquish(90, 90, 35),
		groups = {
			n(ACHIEVEMENTS, {
				ach(7385, {	-- Pub Crawl (automated)
					i(87528),	-- Honorary Brewmaster Keg (TOY!)
				}),
				ach(6943),	-- Queuing Spree
				a(ach(6874, {	-- Scenaturday (A)
					title(206),	-- <Name> the Scenaturdist
				})),
				h(ach(7509, {	-- Scenaturday (H)
					title(206),	-- <Name> the Scenaturdist
				})),
			}),
			-- Scenario Maps
			m(447, {	-- A Brewing Storm
				-- #if AFTER 6.0.1
				crs = { 78777 },	-- Lorewalker Shin <Heroic Scenario Storyteller>
				-- #endif
				groups = {
					n(ACHIEVEMENTS, {
						ach(7252),	-- A Brewing Storm
						ach(7257),	-- Don't Shake the Keg
						applyclassicphase(MOP_PHASE_ESCALATION, ach(8310, {	-- Heroic: A Brewing Storm
							timeline = { ADDED_5_3_0 },
						})),
						ach(7261),	-- The Perfect Pour
						ach(7258),	-- Party of Six
						crit(21499, {	-- A Brewing Storm
							achievementID = 6874,	-- Scenaturday (A)
							races = ALLIANCE_ONLY,
						}),
						crit(21499, {	-- A Brewing Storm
							achievementID = 7509,	-- Scenaturday (H)
							races = HORDE_ONLY,
						}),
					}),
					n(QUESTS, {
						q(30567, {	-- Blanche's Boomer Brew
							qg = 59569,	-- Brewmaster Blanche
							coord = { 38.8, 31.1, THE_JADE_FOREST },
							lvl = lvlsquish(90, 90, 35),
							groups = {
								objective(1, {	-- 0/1 Scenario Complete
									provider = { "n", 58739 },	-- Borokhula the Destroyer
								}),
							},
						}),
						q(30442, {	-- Blanche's Boomer Brew
							qg = 59569,	-- Brewmaster Blanche
							coord = { 38.0, 30.0, THE_JADE_FOREST },
							timeline = { ADDED_5_0_4, REMOVED_6_0_2 },
							isDaily = true,
							lvl = lvlsquish(90, 90, 35),
							groups = {
								objective(3, {	-- 0/1 Borokhula the Destroyer slain
									provider = { "n", 58739 },	-- Borokhula the Destroyer
								}),
							},
						}),
					}),
				},
			}),
			m(487, {	-- A Little Patience
				n(ACHIEVEMENTS, {
					ach(7988),	-- A Little Patience
					ach(7989),	-- Bubbletrapped!
					ach(7990),	-- Cannonballer
					ach(7992),	-- I Used To Love Them
					ach(7993),	-- We've Been Dancin'
					ach(7991),	-- Which Came First?
				}),
			}),
			m(480, {	-- Arena of Annihilation
				n(ACHIEVEMENTS, {
					ach(7271),	-- Arena of Annihilation
					ach(7273),	-- Beat the Heat
					ach(7272, {	-- In the Eye of the Tiger
						crit(19342),	-- Kill Cloudbender Kobo
						crit(20432),	-- Kill Maki Waterblade
						crit(20433),	-- Kill Satay Byu
					}),
					crit(21504, {	-- Arena of Annihilation
						achievementID = 6874,	-- Scenaturday (A)
						races = ALLIANCE_ONLY,
					}),
					crit(21504, {	-- Arena of Annihilation
						achievementID = 7509,	-- Scenaturday (H)
						races = HORDE_ONLY,
					}),
				}),
				n(QUESTS, {
					q(31207, {	-- The Arena of Annihilation
						qg = 63315,	-- Gurgthock
						coord = { 68.6, 48.3, KUN_LAI_SUMMIT },
						lvl = 90,
						groups = {
							objective(1, {	-- 0/1 Complete "The Arena of Annihilation"
								providers = {
									{ "n", 63316 },	-- Cloudbender Kobo <Monkey Monk>
									{ "n", 64281 },	-- Satay Byu <Jinyu Jinja>
									{ "n", 64894 },	-- Final Challenger
									{ "n", 64280 },	-- Maki Waterblade <Saurok Samurai>
									{ "n", 64286 },	-- Satay Byu <Jinyu Jinja>
								},
							}),
							i(90466),	-- Maki's Mashing Mace
							i(90465),	-- Scar-Shell's Scintillating Staff
							i(90464),	-- Satay's Stabbing Sword
							i(90463),	-- Chagan's Cheery Chopper
							i(90462),	-- Liuyang's Lovely Longstaff
							i(90461),	-- Jol'Grum's Frozen Mace
							i(90460),	-- Cloudbender Kobo's Chilled Crossbow
							i(90459),	-- Liuyang's Light-Lit Longshank
						},
					}),
				}),
			}),
			applyclassicphase(MOP_PHASE_ONE, m(451, {	-- Assault on Zan'vess
				timeline = { ADDED_5_1_0 },
				groups = {
					n(ACHIEVEMENTS, {
						ach(8016),	-- Assault on Zan'vess
						ach(8017),	-- For the Swarm
					}),
				},
			})),
			applyclassicphase(MOP_PHASE_ESCALATION, m(524, {	-- Battle on the High Seas
				timeline = { ADDED_5_3_0 },
				-- #if AFTER 6.0.1
				crs = { 78777 },	-- Lorewalker Shin <Heroic Scenario Storyteller>
				-- #endif
				groups = {
					n(ACHIEVEMENTS, {
						a(ach(8314)),	-- Battle on the High Seas (A)
						h(ach(8315)),	-- Battle on the High Seas (H)
						a(ach(8364)),	-- Heroic: Battle on the High Seas (A)
						h(ach(8366)),	-- Heroic: Battle on the High Seas (H)
						ach(8347),	-- Keep those Bombs Away! (From Me)
					}),
				},
			})),
			m(452, {	-- Brewmoon Festival
				n(ACHIEVEMENTS, {
					ach(6931, {	-- Binan Village All-Star
						crit(21330, {	-- Briaw Shan
							provider = { "n", 63922 },	-- Briaw Shan <Champion Brew Tosser>
							coord = { 44.6, 65.8, 452 },
						}),
						crit(21331, {	-- Barrel of Fireworks
							provider = { "n", 63940 },	-- Fireworks Barrel
							coords = {
								{ 37.8, 67.6, 452 },
								{ 44.0, 63.0, 452 },
								{ 44.2, 79.6, 452 },
							},
						}),
						crit(21335, {	-- Vale Marksman
							provider = { "n", 63952 },	-- Vale Marksman
							coords = {
								{ 41.8, 58.4, 452 },
								{ 42.0, 72.4, 452 },
								{ 38.2, 73.0, 452 },
							},
						}),
						crit(21332, {	-- Krasarang Wild Brew
							provider = { "n", 63929 },	-- Krasarang Wild Brew
							coords = {
								{ 37.6, 66.6, 452 },
								{ 44.0, 62.8, 452 },
								{ 44.6, 80.0, 452 },
							},
						}),
						crit(21334, {	-- Tian Disciple
							provider = { "n", 63946 },	-- Tian Disciple
							coords = {
								{ 37.6, 66.4, 452 },
								{ 41.6, 61.0, 452 },
								{ 43.6, 76.6, 452 },
							},
						}),
						crit(21333, {	-- Derpa Derpa
							provider = { "n", 64017 },	-- Derpa Derpa
							coord = { 43.8, 68.6, 452 },
						}),
					}),
					ach(6923),	-- Brewmoon Festival
					ach(6930),	-- Yaungolian Barbecue
					crit(21502, {	-- Brewmoon Festival
						achievementID = 6874,	-- Scenaturday (A)
						races = ALLIANCE_ONLY,
					}),
					crit(21502, {	-- Brewmoon Festival
						achievementID = 7509,	-- Scenaturday (H)
						races = HORDE_ONLY,
					}),
				}),
				n(QUESTS, {
					q(31611, {	-- The Kun-Lai Kicker
						description = IF_YOU_DONT_SEE_QUESTGIVER_IN_THE_VEILED_DESCRIPTION,
						qg = 63367,	-- Brewmaster Boof
						coords = {
							{ 72.6, 93.0, KUN_LAI_SUMMIT },
							{ 51.0, 43.73, THE_VEILED_STAIR },
						},
						lvl = lvlsquish(90, 90, 20),
					}),
				}),
			}),
			applyclassicphase(MOP_PHASE_ESCALATION, m(523, {	-- Blood in the Snow
				timeline = { ADDED_5_3_0 },
				-- #if AFTER 6.0.1
				crs = { 78777 },	-- Lorewalker Shin <Heroic Scenario Storyteller>
				-- #endif
				groups = {
					n(ACHIEVEMENTS, {
						ach(8316, {	-- Blood in the Snow
							i(256425, {	-- Shadowforge Stone Chair (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
						}),
						ach(8329),	-- Heed the Weed
						ach(8330),	-- Hekima's Heal-Halter
						ach(8312),	-- Heroic: Blood in the Snow
					}),
				},
			})),
			m(481, {	-- Crypt of Forgotten Kings
				maps = { 482 },	-- Crypt of Forgotten Kings
				-- #if AFTER 6.0.1
				crs = { 78777 },	-- Lorewalker Shin <Heroic Scenario Storyteller>
				-- #endif
				groups = {
					n(ACHIEVEMENTS, {
						ach(7522),	-- Crypt of Forgotten Kings
						ach(7276),	-- Fancy Footwork
						ach(8368, {	-- Fight Anger with Anger
							timeline = { ADDED_5_3_0 },	-- CRIEVE NOTE: This was added in 5.3.0, but doable during Phase one of Classic. No Phase requirement required
						}),
						applyclassicphase(MOP_PHASE_ESCALATION, ach(8311, {	-- Heroic: Crypt of Forgotten Kings
							timeline = { ADDED_5_3_0 },
						})),
						ach(7275),	-- It's a Trap!
						crit(21503, {	-- Crypt of Forgotten Kings
							achievementID = 6874,	-- Scenaturday (A)
							races = ALLIANCE_ONLY,
						}),
						crit(21503, {	-- Crypt of Forgotten Kings
							achievementID = 7509,	-- Scenaturday (H)
							races = HORDE_ONLY,
						}),
					}),
				},
			}),
			applyclassicphase(MOP_PHASE_LANDFALL, m(488, {	-- Dagger in the Dark
				maps = { 489 },	-- Dagger in the Dark
				timeline = { ADDED_5_1_0 },
				groups = {
					n(ACHIEVEMENTS, {
						ach(8009),	-- Dagger in the Dark
						ach(7987),	-- No Egg Left Behind
						ach(7986),	-- You Mean That Wasn't a Void Zone?
						ach(7984),	-- Watery Grave
					}),
				},
			})),
			applyclassicphase(MOP_PHASE_LANDFALL, m(498, {	-- Domination Point / Lion's Landing
				timeline = { ADDED_5_1_0 },
				maps = { 486 },	-- Lion's Landing
				groups = {
					n(ACHIEVEMENTS, {
						h(ach(8013)),	-- Domination Point
						a(ach(8010)),	-- Lion's Landing
						a(ach(8011)),	-- Number Five Is Alive (A)
						h(ach(8014)),	-- Number Five Is Alive (H)
						a(ach(8012, {	-- Waste Not, Want Not (A)
							crit(22520),	-- Lever-Acton Boomstick
							crit(22521),	-- Reaver Bomb
							crit(22522),	-- Rocket Launcher
							crit(22523),	-- Armor Power-Up
							crit(22524),	-- Berserk Power-Up
							crit(22526),	-- Restoration Power-Up
							crit(22527),	-- Speed Power-Up
						})),
						h(ach(8015, {	-- Waste Not, Want Not (H)
							crit(22520),	-- Lever-Acton Boomstick
							crit(22521),	-- Reaver Bomb
							crit(22522),	-- Rocket Launcher
							crit(22523),	-- Armor Power-Up
							crit(22524),	-- Berserk Power-Up
							crit(22526),	-- Restoration Power-Up
							crit(22527),	-- Speed Power-Up
						})),
					}),
				},
			})),
			applyclassicphase(MOP_PHASE_ESCALATION, m(520, {	-- Dark Heart of Pandaria
				maps = { 521 },	-- Dark Heart of Pandaria
				-- #if AFTER 6.0.1
				crs = { 78777 },	-- Lorewalker Shin <Heroic Scenario Storyteller>
				-- #endif
				timeline = { ADDED_5_3_0 },
				groups = {
					n(ACHIEVEMENTS, {
						ach(8319),	-- Accelerated Archaeology
						ach(8317),	-- Dark Heart of Pandaria
						ach(8318),	-- Heroic: Dark Heart of Pandaria
					}),
				},
			})),
			m(448, {	-- Greenstone Village
				n(ACHIEVEMENTS, {
					ach(7265),	-- Greenstone Village
					ach(7267),	-- Perfect Delivery
					ach(7266),	-- Save it for Later
					crit(21500, {	-- Greenstone Village
						achievementID = 6874,	-- Scenaturday (A)
						races = ALLIANCE_ONLY,
					}),
					crit(21500, {	-- Greenstone Village
						achievementID = 7509,	-- Scenaturday (H)
						races = HORDE_ONLY,
					}),
				}),
				n(QUESTS, {
					q(31613, {	-- Volatile Greenstone Brew
						qg = 62321,	-- Brewmaster Tzu
						coord = { 47.4, 37.0, THE_JADE_FOREST },
						lvl = lvlsquish(90, 90, 35),
					}),
				}),
			}),
			applyclassicphase(MOP_PHASE_ESCALATION, m(522, {	-- The Secrets of Ragefire
				-- #if AFTER 6.0.1
				crs = { 78777 },	-- Lorewalker Shin <Heroic Scenario Storyteller>
				-- #endif
				timeline = { ADDED_5_3_0 },
				groups = {
					n(ACHIEVEMENTS, {
						ach(8327),	-- Heroic: The Secrets of Ragefire
						ach(8295),	-- The Few, the Proud, the Gob Squad
						ach(8294),	-- The Secrets of Ragefire
					}),
				},
			})),
			n(THERAMORES_FALL, {
				maps = { 416 },	-- Theramore's Fall scenario map is named Dustwallow Marsh
				groups = {
					n(ACHIEVEMENTS, bubbleDown({ lvl = lvlsquish(90, 90, 35) }, {
						a(ach(7526)),	-- Kite Fight (A)
						h(ach(7529)),	-- Kite Fight (H)
						a(ach(7527)),	-- No Tank You (A)
						h(ach(7530)),	-- No Tank You (H)
						a(ach(7523)),	-- Theramore's Fall (A)
						h(ach(7524)),	-- Theramore's Fall (H)
						crit(21023, {	-- Theramore's Fall
							achievementID = 6874,	-- Scenaturday (A)
							races = ALLIANCE_ONLY,
						}),
						crit(21506, {	-- Theramore's Fall
							achievementID = 7509,	-- Scenaturday (H)
							races = HORDE_ONLY,
						}),
					})),
				},
			}),
			m(450, {	-- Unga Ingoo
				n(ACHIEVEMENTS, {
					ach(7239),	-- Monkey in the Middle
					ach(7248),	-- Monkey See, Monkey Kill (automated)
					ach(7231),	-- Spill No Evil
					ach(7232),	-- The Keg Runner
					ach(7249),	-- Unga Ingoo
					crit(21501, {	-- Unga Ingoo
						achievementID = 6874,	-- Scenaturday (A)
						races = ALLIANCE_ONLY,
					}),
					crit(21501, {	-- Unga Ingoo
						achievementID = 7509,	-- Scenaturday (H)
						races = HORDE_ONLY,
					}),
				}),
				n(QUESTS, {
					q(31058, {	-- The Funky Monkey Brew
						qg = 65289,	-- Brewmaster Bo
						coord = { 54.4, 75.2, KRASARANG_WILDS },
						maps = { 450 },	-- Unga Ingoo
						lvl = lvlsquish(90, 90, 35),
						groups = {
							objective(1, {	-- 0/1 Captain Ook slain
								provider = { "n", 62465 },	-- Captain Ook
							}),
						},
					}),
				}),
				n(TREASURES, {
					o(212278),	-- Protected Unga Keg
				}),
			}),
			n(REWARDS, {
				-- #if AFTER 6.0.1
				description = MINI_GUIDE_TO_FARM_BOTH_BOXES_STEP_CREATE_DESCRIPTION,
				-- #endif
				groups = {
					-- #if MOP
					applyclassicphase(MOP_PHASE_ONE, container(89613, {	-- Cache of Treasures
						description = REWARDED_FOR_COMPLETING_A_RANDOM_SCENARIO_DESCRIPTION,
						timeline = { ADDED_5_0_4, REMOVED_5_1_0 },
						-- #if ANYCLASSIC
						OnUpdate = REMOVED_WITH_LANDFALL_ONUPDATE,
						-- #endif
						groups = {
							n(BACK, {
								i(89503),	-- Greenstone Drape
								i(89501),	-- Brewmoon Cloak
								i(89500),	-- Fireheart Cloak
								i(89502),	-- Stormbound Cloak
							}),
							filter(CLOTH, {
								------ Brewmoon ------
								i(89492),	-- Brewmoon Cord
								i(89493),	-- Brewmoon Cowl
								i(89494),	-- Brewmoon Handwraps
								i(89495),	-- Brewmoon Leggings
								i(89496),	-- Brewmoon Robe
								i(89497),	-- Brewmoon Sandals
								i(89498),	-- Brewmoon Shoulderpads
								i(89499),	-- Brewmoon Wristwraps
								------ Firewool ------
								i(89491),	-- Firewool Cord
								i(89490),	-- Firewool Cowl
								i(89489),	-- Firewool Handwraps
								i(89488),	-- Firewool Leggings
								i(89487),	-- Firewool Robe
								i(89486),	-- Firewool Sandals
								i(89485),	-- Firewool Shoulderpads
								i(89484),	-- Firewool Wristwraps
							}),
							filter(FINGER_F, {
								i(89505),	-- Greenstone Seal
								i(89507),	-- Brewmoon Signet
								i(89506),	-- Fireheart Ring
								i(89504),	-- Stormbound Ring
							}),
							filter(LEATHER, {
								------ Forgotten ------
								i(89475),	-- Forgotten Bindings
								i(89474),	-- Forgotten Boots
								i(89473),	-- Forgotten Britches
								i(89472),	-- Forgotten Gloves
								i(89471),	-- Forgotten Hood
								i(89470),	-- Forgotten Jerkin
								i(89469),	-- Forgotten Shoulders
								i(89468),	-- Forgotten Waistband
								------ Hozen-Crafted ------
								i(89476),	-- Hozen-Crafted Bindings
								i(89477),	-- Hozen-Crafted Boots
								i(89478),	-- Hozen-Crafted Britches
								i(89480),	-- Hozen-Crafted Hood
								i(89479),	-- Hozen-Crafted Gloves
								i(89481),	-- Hozen-Crafted Jerkin
								i(89482),	-- Hozen-Crafted Shoulders
								i(89483),	-- Hozen-Crafted Waistband
							}),
							filter(MAIL, {
								------ Scarshell ------
								i(89460),	-- Scarshell Belt					— 2023-08-10 Gold
								i(89461),	-- Scarshell Bracers				— 2023-08-10 Gold
								i(89462),	-- Scarshell Gauntlets				— 2023-08-10 Gold
								i(89463),	-- Scarshell Greaves
								i(89464),	-- Scarshell Helm					— 2023-08-10 Gold
								i(89465),	-- Scarshell Legguards
								i(89466),	-- Scarshell Spaulders				— 2021-11-13
								i(89467),	-- Scarshell Vest					— 2023-08-10 Gold
								------ Stormbrew ------
								i(89459),	-- Stormbrew Belt
								i(89458),	-- Stormbrew Bracers
								i(89457),	-- Stormbrew Gauntlets
								i(89456),	-- Stormbrew Greaves
								i(89455),	-- Stormbrew Helm
								i(89454),	-- Stormbrew Legguards
								i(89453),	-- Stormbrew Spaulders
								i(89452),	-- Stormbrew Vest
							}),
							filter(NECK_F, {
								i(89511),	-- Greenstone Neck
								i(89509),	-- Brewmoon Necklace
								i(89508),	-- Fireheart Collar
								i(89510),	-- Stormbound Choker
							}),
							filter(PLATE, {
								------ Greenstone ------
								i(89443),	-- Greenstone Breastplate
								i(89442),	-- Greenstone Gauntlets
								i(89441),	-- Greenstone Girdle
								i(89440),	-- Greenstone Helm
								i(89439),	-- Greenstone Legplates
								i(89438),	-- Greenstone Pauldrons
								i(89437),	-- Greenstone Sabatons
								i(89435),	-- Greenstone Vambraces
								------ Mogu-Wrought ------
								i(89444),	-- Mogu-Wrought Breastplate			— 2021-12-19
								i(89445),	-- Mogu-Wrought Gauntlets
								i(89446),	-- Mogu-Wrought Girdle				— 2021-11-12
								i(89447),	-- Mogu-Wrought Helm
								i(89448),	-- Mogu-Wrought Legplates
								i(89449),	-- Mogu-Wrought Pauldrons
								i(89450),	-- Mogu-Wrought Sabatons
								i(89451),	-- Mogu-Wrought Vambraces
							}),
						},
					})),
					applyclassicphase(MOP_PHASE_LANDFALL, container(92813, {	-- Greater Cache of Treasures
						timeline = { ADDED_5_1_0, REMOVED_5_3_0 },
						-- #if ANYCLASSIC
						OnUpdate = REMOVED_WITH_ESCALATION_ONUPDATE,
						-- #endif
						groups = {
							n(BACK, {
								i(92881),	-- Bladesnap Drape
								i(89503),	-- Greenstone Drape
								i(93048),	-- Brewcarrier Cloak
								i(93102),	-- Brewfather Cloak
								i(89501),	-- Brewmoon Cloak
								i(92879),	-- Bubblebrew Cloak
								i(93067, {	-- Firebinder Cloak						— 2019-03-05//
									timeline = { REMOVED_6_0_2 },				-- While it maybe was obtainable during MoP, I would like proof of somebody obtaining it since 11.0	-- Gold 8th May 2025
									-- description = "Extremely Rare",
								}),
								i(89500),	-- Fireheart Cloak
								i(92878),	-- Lavasoul Cloak
								i(93113, {	-- Lightning Rod Drape					— 2022-03-24
									timeline = { REMOVED_6_0_2 },				-- While it maybe was obtainable during MoP, I would like proof of somebody obtaining it since 11.0	-- Gold 8th May 2025
									-- description = "Extremely Rare",
								}),
								i(89502),	-- Stormbound Cloak
								i(92880),	-- Stormcrier Cloak
							}),
							filter(CLOTH, {
								------ Brewfather ------
								i(93109),	-- Brewfather Cord
								i(93106),	-- Brewfather Cowl
								i(93105),	-- Brewfather Handwraps
								i(93107),	-- Brewfather Leggings
								i(93103),	-- Brewfather Robe
								i(93104),	-- Brewfather Sandals
								i(93108),	-- Brewfather Shoulderpads
								i(93110),	-- Brewfather Wristwraps
								------ Brewmoon ------
								i(89492),	-- Brewmoon Cord
								i(89493),	-- Brewmoon Cowl
								i(89494),	-- Brewmoon Handwraps
								i(89495),	-- Brewmoon Leggings
								i(89496),	-- Brewmoon Robe
								i(89497),	-- Brewmoon Sandals
								i(89498),	-- Brewmoon Shoulderpads
								i(89499),	-- Brewmoon Wristwraps
								------ Bubblebrew ------
								i(92870),	-- Bubblebrew Cord
								i(92871),	-- Bubblebrew Cowl
								i(92872),	-- Bubblebrew Handwraps
								i(92873),	-- Bubblebrew Leggings
								i(92874),	-- Bubblebrew Robe
								i(92875),	-- Bubblebrew Sandals
								i(92876),	-- Bubblebrew Shoulderpads
								i(92877),	-- Bubblebrew Wristwraps
								------ Cordwoven ------
								i(92869),	-- Cordwoven Cord
								i(92868),	-- Cordwoven Cowl
								i(92867),	-- Cordwoven Handwraps
								i(92866),	-- Cordwoven Leggings
								i(92865),	-- Cordwoven Robe
								i(92864),	-- Cordwoven Sandals
								i(92863),	-- Cordwoven Shoulderpads
								i(92862),	-- Cordwoven Wristwraps
								------ Firewool ------
								i(89491),	-- Firewool Cord
								i(89490),	-- Firewool Cowl
								i(89489),	-- Firewool Handwraps
								i(89488),	-- Firewool Leggings
								i(89487),	-- Firewool Robe
								i(89486),	-- Firewool Sandals
								i(89485),	-- Firewool Shoulderpads
								i(89484),	-- Firewool Wristwraps
								------ Yak Wool ------
								i(93074),	-- Yak Wool Cord
								i(93071),	-- Yak Wool Cowl
								i(93070),	-- Yak Wool Handwraps
								i(93072),	-- Yak Wool Leggings
								i(93068),	-- Yak Wool Robe
								i(93069),	-- Yak Wool Sandals
								i(93073),	-- Yak Wool Shoulderpads
								i(93075),	-- Yak Wool Wristwraps
							}),
							filter(FINGER_F, {
								i(92883),	-- Bladesnap Seal
								i(89505),	-- Greenstone Seal
								i(93066),	-- Brewcarrier Ring
								i(89507),	-- Brewmoon Signet
								i(93112),	-- Brewfather Signet
								i(92885),	-- Bubblebrew Signet
								i(93077),	-- Firebinder Ring
								i(89506),	-- Fireheart Ring
								i(92884),	-- Lavasoul Ring
								i(89504),	-- Stormbound Ring
								i(92882),	-- Stormcrier Ring
							}),
							filter(LEATHER, {
								------ Forgotten ------
								i(89475),	-- Forgotten Bindings
								i(89474),	-- Forgotten Boots
								i(89473),	-- Forgotten Britches
								i(89472),	-- Forgotten Gloves
								i(89471),	-- Forgotten Hood
								i(89470),	-- Forgotten Jerkin
								i(89469),	-- Forgotten Shoulders
								i(89468),	-- Forgotten Waistband
								------ Hozen-Crafted ------
								i(89476),	-- Hozen-Crafted Bindings
								i(89477),	-- Hozen-Crafted Boots
								i(89478),	-- Hozen-Crafted Britches
								i(89480),	-- Hozen-Crafted Hood
								i(89479),	-- Hozen-Crafted Gloves
								i(89481),	-- Hozen-Crafted Jerkin
								i(89482),	-- Hozen-Crafted Shoulders
								i(89483),	-- Hozen-Crafted Waistband
								------ Hozen-Speed ------
								i(92853),	-- Hozen-Speed Bindings
								i(92852),	-- Hozen-Speed Boots
								i(92851),	-- Hozen-Speed Britches
								i(92850),	-- Hozen-Speed Gloves
								i(92849),	-- Hozen-Speed Hood
								i(92848),	-- Hozen-Speed Jerkin
								i(92847),	-- Hozen-Speed Shoulders
								i(92846),	-- Hozen-Speed Waistband
								------ Hozen-Stitched ------
								i(93085),	-- Hozen-Stitched Bindings			— 2019-10-25
								i(93079),	-- Hozen-Stitched Boots
								i(93082),	-- Hozen-Stitched Britches
								i(93080),	-- Hozen-Stitched Gloves
								i(93081),	-- Hozen-Stitched Hood
								i(93078),	-- Hozen-Stitched Jerkin
								i(93083),	-- Hozen-Stitched Shoulders
								i(93084),	-- Hozen-Stitched Waistband
								------ Jinyu-Polished ------
								i(92854),	-- Jinyu-Polished Bindings
								i(92855),	-- Jinyu-Polished Boots
								i(92856),	-- Jinyu-Polished Britches
								i(92857),	-- Jinyu-Polished Gloves
								i(92858),	-- Jinyu-Polished Hood
								i(92859),	-- Jinyu-Polished Jerkin
								i(92860),	-- Jinyu-Polished Shoulders
								i(92861),	-- Jinyu-Polished Waistband
								------ Mogubreaker ------
								i(93056),	-- Mogubreaker Bindings
								i(93050),	-- Mogubreaker Boots
								i(93053),	-- Mogubreaker Britches				— 2021-12-12
								i(93051),	-- Mogubreaker Gloves
								i(93052),	-- Mogubreaker Hood					— 2019-05-16
								i(93049),	-- Mogubreaker Jerkin
								i(93054),	-- Mogubreaker Shoulders
								i(93055),	-- Mogubreaker Waistband
							}),
							filter(MAIL, {
								------ Danio-Scale ------
								i(92838),	-- Danio-Scale Belt
								i(92839),	-- Danio-Scale Bracers
								i(92840),	-- Danio-Scale Gauntlets			— 2021-10-22
								i(92841),	-- Danio-Scale Greaves
								i(92842),	-- Danio-Scale Helm
								i(92843),	-- Danio-Scale Legguards
								i(92844),	-- Danio-Scale Spaulders			— 2021-11-13
								i(92845),	-- Danio-Scale Vest
								------ Earthstriker ------
								i(92837),	-- Earthstriker Belt
								i(92836),	-- Earthstriker Bracers
								i(92835),	-- Earthstriker Gauntlets
								i(92834),	-- Earthstriker Greaves
								i(92833),	-- Earthstriker Helm
								i(92832),	-- Earthstriker Legguards
								i(92831),	-- Earthstriker Spaulders
								i(92830),	-- Earthstriker Vest
								------ Scarshell ------
								i(89460),	-- Scarshell Belt					— 2023-08-10 Gold
								i(89461),	-- Scarshell Bracers				— 2023-08-10 Gold
								i(89462),	-- Scarshell Gauntlets				— 2023-08-10 Gold
								i(89463),	-- Scarshell Greaves
								i(89464),	-- Scarshell Helm					— 2023-08-10 Gold
								i(89465),	-- Scarshell Legguards
								i(89466),	-- Scarshell Spaulders				— 2021-11-13
								i(89467),	-- Scarshell Vest					— 2023-08-10 Gold
								------ Stormbrew ------
								i(89459),	-- Stormbrew Belt
								i(89458),	-- Stormbrew Bracers
								i(89457),	-- Stormbrew Gauntlets
								i(89456),	-- Stormbrew Greaves
								i(89455),	-- Stormbrew Helm
								i(89454),	-- Stormbrew Legguards
								i(89453),	-- Stormbrew Spaulders
								i(89452),	-- Stormbrew Vest
								------ Stormshaper ------
								i(93063),	-- Stormshaper Belt
								i(93064),	-- Stormshaper Bracers				— 2022-01-25
								i(93059),	-- Stormshaper Gauntlets
								i(93058),	-- Stormshaper Greaves
								i(93060),	-- Stormshaper Helm					— 2019-10-25
								i(93061),	-- Stormshaper Legguards			— 2022-09-11
								i(93062),	-- Stormshaper Spaulders
								i(93057),	-- Stormshaper Vest
								------ Swashbuckling ------
								i(93092),	-- Swashbuckling Belt
								i(93093),	-- Swashbuckling Bracers
								i(93088),	-- Swashbuckling Gauntlets
								i(93087),	-- Swashbuckling Greaves
								i(93089),	-- Swashbuckling Helm
								i(93090),	-- Swashbuckling Legguards
								i(93091),	-- Swashbuckling Spaulders
								i(93086),	-- Swashbuckling Vest
							}),
							filter(NECK_F, {
								i(92889),	-- Bladesnap Neck
								i(89511),	-- Greenstone Neck
								i(93065),	-- Brewcarrier Choker
								i(93111),	-- Brewfather Necklace
								i(89509),	-- Brewmoon Necklace
								i(92887),	-- Bubblebrew Necklace					— 2019-11-15
								i(93076),	-- Firebinder Collar
								i(89508),	-- Fireheart Collar
								i(92886),	-- Lavasoul Collar
								i(89510),	-- Stormbound Choker
								i(92888),	-- Stormcrier Choker
							}),
							filter(PLATE, {
								------ Bladesnap ------
								i(92821),	-- Bladesnap Breastplate
								i(92820),	-- Bladesnap Gauntlets
								i(92819),	-- Bladesnap Girdle
								i(92818),	-- Bladesnap Helm					— 2019-03-05
								i(92817),	-- Bladesnap Legplates
								i(92816),	-- Bladesnap Pauldrons
								i(92815),	-- Bladesnap Sabatons
								i(92814),	-- Bladesnap Vambraces
								------ Greenstone ------
								i(89443),	-- Greenstone Breastplate
								i(89442),	-- Greenstone Gauntlets
								i(89441),	-- Greenstone Girdle
								i(89440),	-- Greenstone Helm
								i(89439),	-- Greenstone Legplates
								i(89438),	-- Greenstone Pauldrons
								i(89437),	-- Greenstone Sabatons
								i(89435),	-- Greenstone Vambraces
								------ Jinyu-Forged ------
								i(92822),	-- Jinyu-Forged Breastplate
								i(92823),	-- Jinyu-Forged Gauntlets
								i(92824),	-- Jinyu-Forged Girdle
								i(92825),	-- Jinyu-Forged Helm
								i(92826),	-- Jinyu-Forged Legplates			— 2022-03-08
								i(92827),	-- Jinyu-Forged Pauldrons
								i(92828),	-- Jinyu-Forged Sabatons
								i(92829),	-- Jinyu-Forged Vambraces
								------ Lightning Rod ------
								i(93115),	-- Lightning Rod Breastplate		— 2021-12-10
								i(93117),	-- Lightning Rod Gauntlets
								i(93121),	-- Lightning Rod Girdle
								i(93118),	-- Lightning Rod Helm
								i(93119),	-- Lightning Rod Legplates
								i(93120),	-- Lightning Rod Pauldrons			— 2022-01-18
								i(93116),	-- Lightning Rod Sabatons
								i(93122),	-- Lightning Rod Vambraces
								------ Mogu-Wrought ------
								i(89444),	-- Mogu-Wrought Breastplate			— 2021-12-19
								i(89445),	-- Mogu-Wrought Gauntlets
								i(89446),	-- Mogu-Wrought Girdle				— 2021-11-12
								i(89447),	-- Mogu-Wrought Helm
								i(89448),	-- Mogu-Wrought Legplates
								i(89449),	-- Mogu-Wrought Pauldrons
								i(89450),	-- Mogu-Wrought Sabatons
								i(89451),	-- Mogu-Wrought Vambraces
								------ Yaungolian ------
								i(93094),	-- Yaungolian Breastplate
								i(93096),	-- Yaungolian Gauntlets
								i(93100),	-- Yaungolian Girdle
								i(93097),	-- Yaungolian Helm
								i(93098),	-- Yaungolian Legplates
								i(93099),	-- Yaungolian Pauldrons
								i(93095),	-- Yaungolian Sabatons
								i(93101),	-- Yaungolian Vambraces
							}),
							n(WEAPONS, {
								i(93140),	-- Scavenged Pandaren Axe
								i(93142),	-- Scavenged Pandaren Axe
								i(93130),	-- Scavenged Pandaren Broadaxe
								i(93135),	-- Scavenged Pandaren Crossbow
								i(93138),	-- Scavenged Pandaren Dagger
								i(93127),	-- Scavenged Pandaren Greatsword
								i(93134),	-- Scavenged Pandaren Gun
								i(93128),	-- Scavenged Pandaren Hammer
								i(93139),	-- Scavenged Pandaren Knuckles
								i(93143),	-- Scavenged Pandaren Knuckles
								i(93137),	-- Scavenged Pandaren Mace
								i(93144),	-- Scavenged Pandaren Mace
								i(93132),	-- Scavenged Pandaren Scepter
								i(93125),	-- Scavenged Pandaren Spear
								i(93141),	-- Scavenged Pandaren Spear
								i(93131),	-- Scavenged Pandaren Spellblade
								i(93126),	-- Scavenged Pandaren Staff
								i(93129),	-- Scavenged Pandaren Staff
								i(93136),	-- Scavenged Pandaren Sword
								-- i(93145),	-- Scavenged Pandaren Sword (Nobody has it, not even with Quantum	-- Gold 8th May 2025)
								i(93133),	-- Scavenged Pandaren Wand
							}),
						},
					})),
					-- #endif
					applyclassicphase(MOP_PHASE_ESCALATION, container(98133, {	-- Greater Cache of Treasures
						description = REWARDED_FOR_COMPLETING_THE_KING_AND_THE_COUNCIL_DESCRIPTION,
						-- #if AFTER WOD
						providers = {
							{ "i", 92813 },	-- Greater Cache of Treasures
							{ "i", 89613 },	-- Cache of Treasures
						},
						-- #endif
						timeline = { ADDED_5_3_0 },
						-- no longer available to queue random scenarios post 9.0 squish
						groups = {
							n(QUESTS, {
								i(97979, {	-- The Bear and the Lady Fair (QS!)
									timeline = { REMOVED_7_0_3_LAUNCH },
									-- Wouter NOTE: in MoP Classic, this started dropping in Phase 2 (Landfall) already
									-- #if BEFORE 5.5.3
									description = [[~L.THIS_IS_NOT_SUPPOSED_TO_BE_IN_THE_DESCRIPTION]],
									-- #endif
								}),
								i(97982, {	-- Vial of Reddish Ooze (QS!)
									timeline = { REMOVED_7_0_3_LAUNCH },
									-- Wouter NOTE: in MoP Classic, this started dropping in Phase 2 (Landfall) already
									-- #if BEFORE 5.5.3
									description = [[~L.THIS_IS_NOT_SUPPOSED_TO_BE_IN_THE_DESCRIPTION]],
									-- #endif
								}),
							}),
							n(BACK, {
								i(92881),	-- Bladesnap Drape
								i(89503),	-- Greenstone Drape
								i(93048),	-- Brewcarrier Cloak
								i(93102),	-- Brewfather Cloak
								i(89501),	-- Brewmoon Cloak
								i(92879),	-- Bubblebrew Cloak
								i(93067, {	-- Firebinder Cloak						— 2019-03-05//
									timeline = { REMOVED_6_0_2 },				-- While it maybe was obtainable during MoP, I would like proof of somebody obtaining it since 11.0	-- Gold 8th May 2025
									-- description = "Extremely Rare",
								}),
								i(89500),	-- Fireheart Cloak
								i(92878),	-- Lavasoul Cloak
								i(93113, {	-- Lightning Rod Drape					— 2022-03-24
									timeline = { REMOVED_6_0_2 },				-- While it maybe was obtainable during MoP, I would like proof of somebody obtaining it since 11.0	-- Gold 8th May 2025
									-- description = "Extremely Rare",
								}),
								i(89502),	-- Stormbound Cloak
								i(92880),	-- Stormcrier Cloak
							}),
							filter(CLOTH, {
								------ Brewfather ------
								i(93109),	-- Brewfather Cord
								i(93106),	-- Brewfather Cowl
								i(93105),	-- Brewfather Handwraps
								i(93107),	-- Brewfather Leggings
								i(93103),	-- Brewfather Robe
								i(93104),	-- Brewfather Sandals
								i(93108),	-- Brewfather Shoulderpads
								i(93110),	-- Brewfather Wristwraps
								------ Brewmoon ------
								i(89492),	-- Brewmoon Cord
								i(89493),	-- Brewmoon Cowl
								i(89494),	-- Brewmoon Handwraps
								i(89495),	-- Brewmoon Leggings
								i(89496),	-- Brewmoon Robe
								i(89497),	-- Brewmoon Sandals
								i(89498),	-- Brewmoon Shoulderpads
								i(89499),	-- Brewmoon Wristwraps
								------ Bubblebrew ------
								i(92870),	-- Bubblebrew Cord
								i(92871),	-- Bubblebrew Cowl
								i(92872),	-- Bubblebrew Handwraps
								i(92873),	-- Bubblebrew Leggings
								i(92874),	-- Bubblebrew Robe
								i(92875),	-- Bubblebrew Sandals
								i(92876),	-- Bubblebrew Shoulderpads
								i(92877),	-- Bubblebrew Wristwraps
								------ Cordwoven ------
								i(92869),	-- Cordwoven Cord
								i(92868),	-- Cordwoven Cowl
								i(92867),	-- Cordwoven Handwraps
								i(92866),	-- Cordwoven Leggings
								i(92865),	-- Cordwoven Robe
								i(92864),	-- Cordwoven Sandals
								i(92863),	-- Cordwoven Shoulderpads
								i(92862),	-- Cordwoven Wristwraps
								------ Firewool ------
								i(89491),	-- Firewool Cord
								i(89490),	-- Firewool Cowl
								i(89489),	-- Firewool Handwraps
								i(89488),	-- Firewool Leggings
								i(89487),	-- Firewool Robe
								i(89486),	-- Firewool Sandals
								i(89485),	-- Firewool Shoulderpads
								i(89484),	-- Firewool Wristwraps
								------ Yak Wool ------
								i(93074),	-- Yak Wool Cord
								i(93071),	-- Yak Wool Cowl
								i(93070),	-- Yak Wool Handwraps
								i(93072),	-- Yak Wool Leggings
								i(93068),	-- Yak Wool Robe
								i(93069),	-- Yak Wool Sandals
								i(93073),	-- Yak Wool Shoulderpads
								i(93075),	-- Yak Wool Wristwraps
							}),
							filter(FINGER_F, {
								i(92883),	-- Bladesnap Seal
								i(89505),	-- Greenstone Seal
								i(93066),	-- Brewcarrier Ring
								i(89507),	-- Brewmoon Signet
								i(93112),	-- Brewfather Signet
								i(92885),	-- Bubblebrew Signet
								i(93077),	-- Firebinder Ring
								i(89506),	-- Fireheart Ring
								i(92884),	-- Lavasoul Ring
								i(89504),	-- Stormbound Ring
								i(92882),	-- Stormcrier Ring
							}),
							filter(LEATHER, {
								------ Forgotten ------
								i(89475),	-- Forgotten Bindings
								i(89474),	-- Forgotten Boots
								i(89473),	-- Forgotten Britches
								i(89472),	-- Forgotten Gloves
								i(89471),	-- Forgotten Hood
								i(89470),	-- Forgotten Jerkin
								i(89469),	-- Forgotten Shoulders
								i(89468),	-- Forgotten Waistband
								------ Hozen-Crafted ------
								i(89476),	-- Hozen-Crafted Bindings
								i(89477),	-- Hozen-Crafted Boots
								i(89478),	-- Hozen-Crafted Britches
								i(89480),	-- Hozen-Crafted Hood
								i(89479),	-- Hozen-Crafted Gloves
								i(89481),	-- Hozen-Crafted Jerkin
								i(89482),	-- Hozen-Crafted Shoulders
								i(89483),	-- Hozen-Crafted Waistband
								------ Hozen-Speed ------
								i(92853),	-- Hozen-Speed Bindings
								i(92852),	-- Hozen-Speed Boots
								i(92851),	-- Hozen-Speed Britches
								i(92850),	-- Hozen-Speed Gloves
								i(92849),	-- Hozen-Speed Hood
								i(92848),	-- Hozen-Speed Jerkin
								i(92847),	-- Hozen-Speed Shoulders
								i(92846),	-- Hozen-Speed Waistband
								------ Hozen-Stitched ------
								i(93085),	-- Hozen-Stitched Bindings			— 2019-10-25
								i(93079),	-- Hozen-Stitched Boots
								i(93082),	-- Hozen-Stitched Britches
								i(93080),	-- Hozen-Stitched Gloves
								i(93081),	-- Hozen-Stitched Hood
								i(93078),	-- Hozen-Stitched Jerkin
								i(93083),	-- Hozen-Stitched Shoulders
								i(93084),	-- Hozen-Stitched Waistband
								------ Jinyu-Polished ------
								i(92854),	-- Jinyu-Polished Bindings
								i(92855),	-- Jinyu-Polished Boots
								i(92856),	-- Jinyu-Polished Britches
								i(92857),	-- Jinyu-Polished Gloves
								i(92858),	-- Jinyu-Polished Hood
								i(92859),	-- Jinyu-Polished Jerkin
								i(92860),	-- Jinyu-Polished Shoulders
								i(92861),	-- Jinyu-Polished Waistband
								------ Mogubreaker ------
								i(93056),	-- Mogubreaker Bindings
								i(93050),	-- Mogubreaker Boots
								i(93053),	-- Mogubreaker Britches				— 2021-12-12
								i(93051),	-- Mogubreaker Gloves
								i(93052),	-- Mogubreaker Hood					— 2019-05-16
								i(93049),	-- Mogubreaker Jerkin
								i(93054),	-- Mogubreaker Shoulders
								i(93055),	-- Mogubreaker Waistband
							}),
							filter(MAIL, {
								------ Danio-Scale ------
								i(92838),	-- Danio-Scale Belt
								i(92839),	-- Danio-Scale Bracers
								i(92840),	-- Danio-Scale Gauntlets			— 2021-10-22
								i(92841),	-- Danio-Scale Greaves
								i(92842),	-- Danio-Scale Helm
								i(92843),	-- Danio-Scale Legguards
								i(92844),	-- Danio-Scale Spaulders			— 2021-11-13
								i(92845),	-- Danio-Scale Vest
								------ Earthstriker ------
								i(92837),	-- Earthstriker Belt
								i(92836),	-- Earthstriker Bracers
								i(92835),	-- Earthstriker Gauntlets
								i(92834),	-- Earthstriker Greaves
								i(92833),	-- Earthstriker Helm
								i(92832),	-- Earthstriker Legguards
								i(92831),	-- Earthstriker Spaulders
								i(92830),	-- Earthstriker Vest
								------ Scarshell ------
								i(89460),	-- Scarshell Belt					— 2023-08-10 Gold
								i(89461),	-- Scarshell Bracers				— 2023-08-10 Gold
								i(89462),	-- Scarshell Gauntlets				— 2023-08-10 Gold
								i(89463),	-- Scarshell Greaves
								i(89464),	-- Scarshell Helm					— 2023-08-10 Gold
								i(89465),	-- Scarshell Legguards
								i(89466),	-- Scarshell Spaulders				— 2021-11-13
								i(89467),	-- Scarshell Vest					— 2023-08-10 Gold
								------ Stormbrew ------
								i(89459),	-- Stormbrew Belt
								i(89458),	-- Stormbrew Bracers
								i(89457),	-- Stormbrew Gauntlets
								i(89456),	-- Stormbrew Greaves
								i(89455),	-- Stormbrew Helm
								i(89454),	-- Stormbrew Legguards
								i(89453),	-- Stormbrew Spaulders
								i(89452),	-- Stormbrew Vest
								------ Stormshaper ------
								i(93063),	-- Stormshaper Belt
								i(93064),	-- Stormshaper Bracers				— 2022-01-25
								i(93059),	-- Stormshaper Gauntlets
								i(93058),	-- Stormshaper Greaves
								i(93060),	-- Stormshaper Helm					— 2019-10-25
								i(93061),	-- Stormshaper Legguards			— 2022-09-11
								i(93062),	-- Stormshaper Spaulders
								i(93057),	-- Stormshaper Vest
								------ Swashbuckling ------
								i(93092),	-- Swashbuckling Belt
								i(93093),	-- Swashbuckling Bracers
								i(93088),	-- Swashbuckling Gauntlets
								i(93087),	-- Swashbuckling Greaves
								i(93089),	-- Swashbuckling Helm
								i(93090),	-- Swashbuckling Legguards
								i(93091),	-- Swashbuckling Spaulders
								i(93086),	-- Swashbuckling Vest
							}),
							filter(NECK_F, {
								i(92889),	-- Bladesnap Neck
								i(89511),	-- Greenstone Neck
								i(93065),	-- Brewcarrier Choker
								i(93111),	-- Brewfather Necklace
								i(89509),	-- Brewmoon Necklace
								i(92887),	-- Bubblebrew Necklace					— 2019-11-15
								i(93076),	-- Firebinder Collar
								i(89508),	-- Fireheart Collar
								i(92886),	-- Lavasoul Collar
								i(89510),	-- Stormbound Choker
								i(92888),	-- Stormcrier Choker
							}),
							filter(PLATE, {
								------ Bladesnap ------
								i(92821),	-- Bladesnap Breastplate
								i(92820),	-- Bladesnap Gauntlets
								i(92819),	-- Bladesnap Girdle
								i(92818),	-- Bladesnap Helm					— 2019-03-05
								i(92817),	-- Bladesnap Legplates
								i(92816),	-- Bladesnap Pauldrons
								i(92815),	-- Bladesnap Sabatons
								i(92814),	-- Bladesnap Vambraces
								------ Greenstone ------
								i(89443),	-- Greenstone Breastplate
								i(89442),	-- Greenstone Gauntlets
								i(89441),	-- Greenstone Girdle
								i(89440),	-- Greenstone Helm
								i(89439),	-- Greenstone Legplates
								i(89438),	-- Greenstone Pauldrons
								i(89437),	-- Greenstone Sabatons
								i(89435),	-- Greenstone Vambraces
								------ Jinyu-Forged ------
								i(92822),	-- Jinyu-Forged Breastplate
								i(92823),	-- Jinyu-Forged Gauntlets
								i(92824),	-- Jinyu-Forged Girdle
								i(92825),	-- Jinyu-Forged Helm
								i(92826),	-- Jinyu-Forged Legplates			— 2022-03-08
								i(92827),	-- Jinyu-Forged Pauldrons
								i(92828),	-- Jinyu-Forged Sabatons
								i(92829),	-- Jinyu-Forged Vambraces
								------ Lightning Rod ------
								i(93115),	-- Lightning Rod Breastplate		— 2021-12-10
								i(93117),	-- Lightning Rod Gauntlets
								i(93121),	-- Lightning Rod Girdle
								i(93118),	-- Lightning Rod Helm
								i(93119),	-- Lightning Rod Legplates
								i(93120),	-- Lightning Rod Pauldrons			— 2022-01-18
								i(93116),	-- Lightning Rod Sabatons
								i(93122),	-- Lightning Rod Vambraces
								------ Mogu-Wrought ------
								i(89444),	-- Mogu-Wrought Breastplate			— 2021-12-19
								i(89445),	-- Mogu-Wrought Gauntlets
								i(89446),	-- Mogu-Wrought Girdle				— 2021-11-12
								i(89447),	-- Mogu-Wrought Helm
								i(89448),	-- Mogu-Wrought Legplates
								i(89449),	-- Mogu-Wrought Pauldrons
								i(89450),	-- Mogu-Wrought Sabatons
								i(89451),	-- Mogu-Wrought Vambraces
								------ Yaungolian ------
								i(93094),	-- Yaungolian Breastplate
								i(93096),	-- Yaungolian Gauntlets
								i(93100),	-- Yaungolian Girdle
								i(93097),	-- Yaungolian Helm
								i(93098),	-- Yaungolian Legplates
								i(93099),	-- Yaungolian Pauldrons
								i(93095),	-- Yaungolian Sabatons
								i(93101),	-- Yaungolian Vambraces
							}),
							n(WEAPONS, {
								i(93140),	-- Scavenged Pandaren Axe
								i(93142),	-- Scavenged Pandaren Axe
								i(93130),	-- Scavenged Pandaren Broadaxe
								i(93135),	-- Scavenged Pandaren Crossbow
								i(93138),	-- Scavenged Pandaren Dagger
								i(93127),	-- Scavenged Pandaren Greatsword
								i(93134),	-- Scavenged Pandaren Gun
								i(93128),	-- Scavenged Pandaren Hammer
								i(93139),	-- Scavenged Pandaren Knuckles
								i(93143),	-- Scavenged Pandaren Knuckles
								i(93137),	-- Scavenged Pandaren Mace
								i(93144),	-- Scavenged Pandaren Mace
								i(93132),	-- Scavenged Pandaren Scepter
								i(93125),	-- Scavenged Pandaren Spear
								i(93141),	-- Scavenged Pandaren Spear
								i(93131),	-- Scavenged Pandaren Spellblade
								i(93126),	-- Scavenged Pandaren Staff
								i(93129),	-- Scavenged Pandaren Staff
								i(93136),	-- Scavenged Pandaren Sword
								-- i(93145),	-- Scavenged Pandaren Sword (Nobody has it, not even with Quantum	-- Gold 8th May 2025)
								i(93133),	-- Scavenged Pandaren Wand
							}),
						},
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, container(98546, {	-- Bulging Heroic Cache of Treasures
						description = REWARDED_FOR_COMPLETING_HEROIC_DEEDS_QUEST_DESCRIPTION,
						timeline = { ADDED_5_3_0 },
						-- no longer available to queue random scenarios post 9.0 squish
						groups = {
							n(BACK, {
								i(98237),	-- Doubtcrusher Drape
								i(98226),	-- Heartlander's Cloak
								i(98172),	-- Mist Splitter's Cloak
								i(98191),	-- Sha-Seeker Cloak
								i(98248),	-- Thunder Bastion Drape
							}),
							filter(CLOTH, {
								------ Heartlander's ------
								i(98233),	-- Heartlander's Cord
								i(98230),	-- Heartlander's Cowl
								i(98229),	-- Heartlander's Handwraps
								i(98231),	-- Heartlander's Leggings
								i(98227),	-- Heartlander's Robe
								i(98228),	-- Heartlander's Sandals
								i(98232),	-- Heartlander's Shoulderpads
								i(98234),	-- Heartlander's Wristwraps
								------ Jinyu Seer's ------
								i(98198),	-- Jinyu Seer's Cord
								i(98195),	-- Jinyu Seer's Cowl
								i(98194),	-- Jinyu Seer's Handwraps
								i(98196),	-- Jinyu Seer's Leggings
								i(98192),	-- Jinyu Seer's Robe
								i(98193),	-- Jinyu Seer's Sandals
								i(98197),	-- Jinyu Seer's Shoulderpads
								i(98199),	-- Jinyu Seer's Wristwraps
							}),
							filter(FINGER_F, {
								i(98247),	-- Doubtcrusher Seal
								i(98236),	-- Heartlander's Signet
								i(98190),	-- Mist Splitter's Ring
								i(98201),	-- Sha-Seeker Ring
								i(98258),	-- Thunder Bastion Seal
							}),
							filter(LEATHER, {
								------ Ale-Boiled ------
								i(98209),	-- Ale-Boiled Bindings
								i(98203),	-- Ale-Boiled Boots
								i(98206),	-- Ale-Boiled Britches
								i(98204),	-- Ale-Boiled Gloves
								i(98205),	-- Ale-Boiled Hood
								i(98202),	-- Ale-Boiled Jerkin
								i(98207),	-- Ale-Boiled Shoulders
								i(98208),	-- Ale-Boiled Waistband
								------ Tidesplitter ------
								i(98180),	-- Tidesplitter Bindings
								i(98174),	-- Tidesplitter Boots
								i(98177),	-- Tidesplitter Britches
								i(98175),	-- Tidesplitter Gloves
								i(98176),	-- Tidesplitter Hood
								i(98173),	-- Tidesplitter Jerkin
								i(98178),	-- Tidesplitter Shoulders
								i(98179),	-- Tidesplitter Waistband
							}),
							filter(MAIL, {
								------ Mountaineer's ------
								i(98216),	-- Mountaineer's Belt
								i(98217),	-- Mountaineer's Bracers
								i(98212),	-- Mountaineer's Gauntlets
								i(98211),	-- Mountaineer's Greaves
								i(98213),	-- Mountaineer's Helm
								i(98214),	-- Mountaineer's Legguards
								i(98215),	-- Mountaineer's Spaulders
								i(98210),	-- Mountaineer's Vest
								------ Perpetual Static ------
								i(98187),	-- Perpetual Static Belt
								i(98188),	-- Perpetual Static Bracers
								i(98183),	-- Perpetual Static Gauntlets
								i(98182),	-- Perpetual Static Greaves
								i(98184),	-- Perpetual Static Helm
								i(98185),	-- Perpetual Static Legguards
								i(98186),	-- Perpetual Static Spaulders
								i(98181),	-- Perpetual Static Vest
							}),
							filter(NECK_F, {
								i(98238),	-- Doubtcrusher Neck
								i(98235),	-- Heartlander's Necklace
								i(98189),	-- Mist Splitter's Choker
								i(98200),	-- Sha-Seeker Collar
								i(98249),	-- Thunder Bastion Neck
							}),
							filter(PLATE, {
								------ Doubtcrusher ------
								i(98239),	-- Doubtcrusher Breastplate
								i(98241),	-- Doubtcrusher Gauntlets
								i(98245),	-- Doubtcrusher Girdle
								i(98242),	-- Doubtcrusher Helm
								i(98243),	-- Doubtcrusher Legplates
								i(98244),	-- Doubtcrusher Pauldrons
								i(98240),	-- Doubtcrusher Sabatons			— 2019-05-03
								i(98246),	-- Doubtcrusher Vambraces
								------ Lightning Pillar ------
								i(98218),	-- Lightning Pillar Breastplate
								i(98220),	-- Lightning Pillar Gauntlets
								i(98224),	-- Lightning Pillar Girdle
								i(98221),	-- Lightning Pillar Helm
								i(98222),	-- Lightning Pillar Legplates
								i(98223),	-- Lightning Pillar Pauldrons
								i(98219),	-- Lightning Pillar Sabatons
								i(98225),	-- Lightning Pillar Vambraces
								------ Thunder Bastion ------
								i(98250),	-- Thunder Bastion Breastplate
								i(98252),	-- Thunder Bastion Gauntlets
								i(98256),	-- Thunder Bastion Girdle
								i(98253),	-- Thunder Bastion Helm
								i(98254),	-- Thunder Bastion Legplates
								i(98255),	-- Thunder Bastion Pauldrons
								i(98251),	-- Thunder Bastion Sabatons
								i(98257),	-- Thunder Bastion Vambraces
							}),
							n(WEAPONS, {
								i(98278),	-- Immaculate Pandaren Axe
								i(98279),	-- Immaculate Pandaren Axe
								i(98318),	-- Immaculate Pandaren Axe
								i(98265),	-- Immaculate Pandaren Broadaxe
								i(98314),	-- Immaculate Pandaren Broadaxe
								i(98324),	-- Immaculate Pandaren Cane
								i(98267),	-- Immaculate Pandaren Crossbow
								i(98275),	-- Immaculate Pandaren Dagger
								i(98262),	-- Immaculate Pandaren Greatsword
								i(98312),	-- Immaculate Pandaren Greatsword
								i(98269),	-- Immaculate Pandaren Gun
								i(98263),	-- Immaculate Pandaren Hammer
								i(98313),	-- Immaculate Pandaren Hammer
								i(98277),	-- Immaculate Pandaren Knuckles
								i(98280),	-- Immaculate Pandaren Knuckles
								i(98317),	-- Immaculate Pandaren Knuckles
								i(98271),	-- Immaculate Pandaren Mace
								i(98274),	-- Immaculate Pandaren Mace
								i(98323),	-- Immaculate Pandaren Protector
								i(98325),	-- Immaculate Pandaren Rod
								i(98276),	-- Immaculate Pandaren Scepter
								i(98322),	-- Immaculate Pandaren Shield
								i(98260),	-- Immaculate Pandaren Spear
								i(98266),	-- Immaculate Pandaren Spear
								i(98315),	-- Immaculate Pandaren Spear
								i(98270),	-- Immaculate Pandaren Spellblade
								i(98321),	-- Immaculate Pandaren Spellblade
								i(98261),	-- Immaculate Pandaren Staff
								i(98264),	-- Immaculate Pandaren Staff
								i(98319),	-- Immaculate Pandaren Staff
								i(98272),	-- Immaculate Pandaren Sword
								i(98273),	-- Immaculate Pandaren Sword
								i(98316),	-- Immaculate Pandaren Sword
								i(98268),	-- Immaculate Pandaren Wand
								i(98320),	-- Immaculate Pandaren Wand
							}),
						},
					})),
				},
			}),
			n(SCENARIO_COMPLETION, {
				applyclassicphase(MOP_PHASE_ONE, i(89613, {	-- Cache of Treasures [Looks like this was deprecated in favor of #92813)
					timeline = { ADDED_5_0_4, REMOVED_5_1_0 },
					-- #if ANYCLASSIC
					OnUpdate = REMOVED_WITH_LANDFALL_ONUPDATE,
					-- #endif
				})),
				applyclassicphase(MOP_PHASE_LANDFALL, i(92813, {	-- Greater Cache of Treasures [Looks like this was deprecated in favor of #98133)
					timeline = { ADDED_5_1_0, REMOVED_5_3_0 },
					-- #if ANYCLASSIC
					OnUpdate = REMOVED_WITH_ESCALATION_ONUPDATE,
					-- #endif
				})),
				applyclassicphase(MOP_PHASE_ESCALATION, i(98133, {	-- Greater Cache of Treasures
					timeline = { ADDED_5_3_0, REMOVED_9_0_1 },
					-- no longer available to queue random scenarios post 9.0 squish
				})),
				applyclassicphase(MOP_PHASE_ESCALATION, i(98134, {	-- Heroic Cache of Treasures
					timeline = { ADDED_5_3_0, REMOVED_9_0_1 },
					sym = {{"select","itemID",98546},{"groupfill"}},
					-- no longer available to queue random scenarios post 9.0 squish
				})),
			}),
			filter(TITLES, sharedData({ collectible = false }, {
				title(224),	-- Gob Squad Recruit <Name>
				title(226),	-- Gob Squad Commando <Name>
			})),
		},
	})),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MOP, {
	n(SCENARIOS, {
		timeline = { ADDED_5_3_0 },
		groups = {
			q(31987, { timeline = { ADDED_5_0_4 } }),	-- LFGDungeons - Theramore Launch Event
			q(32817),	-- Complete "Loyalty" Scenario - triggers when turning in "The King and the Council"
			q(32818),	-- Complete "The Dark Heart of Pandaria" Scenario - triggers when turning in "The Warchief and the Darkness"
			q(32898),	-- Daily Scenario Random (1st) (Mists)
			q(32899),	-- Daily Scenario Random (Nth) (Mists)
			q(32897),	-- LFGDungeons - Mists - Scenario - Heroic Daily - 1st/Nth
			q(32873),	-- LFGDungeons - Mists - Scenario - Heroic Random - 1st
			q(32874),	-- LFGDungeons - Mists - Scenario - Heroic Random - Nth
			q(32893),	-- LFGDungeons - Mists - Scenario - Heroic Random - 1st Bonus
			q(32894),	-- LFGDungeons - Mists - Scenario - Heroic Random - Nth Bonus
			q(31616),	-- LFGDungeons - Mists - Scenario - Normal Random - 1st
			q(31617),	-- LFGDungeons - Mists - Scenario - Normal Random - Nth
		},
	}),
}));
