--------------------------------------------
--     H O L I D A Y S  M O D U L E       --
--------------------------------------------

-- Descriptions used by this file.
local THE_DAILY_QUESTS_REQUIRES_THE_FOLLOWING_REAGENTS_AUTUMNAL_DESCRIPTION = createLocalizationString({
	readable = "The daily quests requires the following reagents: Autumnal Herbs - 60 (12 stacks) Honey...",
	constant = "THE_DAILY_QUESTS_REQUIRES_THE_FOLLOWING_REAGENTS_AUTUMNAL_DESCRIPTION",
	export = true,
	text = {
		en = "The daily quests requires the following reagents:\nAutumnal Herbs - 60 (12 stacks) \nHoney - 100 (20 stacks)\nWild Turkey - 20\nPumpkin - 20 (4 stacks)\nPotato - 20 (4 stacks)\nCranberry - 20 (4 stacks)\nMild Spices - 20 (4 stacks)\nSimple Flour - 20 (4 stacks)\n\nThe most effective route is to start at Stormwind/Undercity and farm the Wild Turkeys from Elwynn/Tirisfal, then get every reagent from vendor. Then move on to the two other cities for their dailies. Order does not matter, but remember to buy Cranberries and Potatoes from the respective vendors! Then return to Stormwind/Undercity for the rest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "日常任务需要以下材料：\n秋日草药 - 60（12组） \n蜂蜜 - 100（20组）\n野生火鸡 - 20\n南瓜 - 20（4组）\n土豆 - 20（4组）\n蔓越莓 - 20（4组）\n温和香料 - 20（4组）\n普通面粉 - 20（4组）\n\n最有效的路线是从暴风城/幽暗城开始，在艾尔文森林/提瑞斯法林地刷野生火鸡，然后从商人处购齐所有材料。接着前往另外两座城市完成它们的日常任务。顺序并不重要，但请记得从各自的商人那里购买蔓越莓和土豆！之后返回暴风城/幽暗城完成其余部分。",
		-- TODO: tw = "",
	},
});
local THE_FOLLOWING_ARE_REWARDS_FROM_COMPLETING_THE_DAILIES_DESCRIPTION = createLocalizationString({
	readable = "The following are rewards from completing the dailies. Turn on 'Show incomplete Things'...",
	constant = "THE_FOLLOWING_ARE_REWARDS_FROM_COMPLETING_THE_DAILIES_DESCRIPTION",
	export = true,
	text = {
		en = "The following are rewards from completing the dailies. Turn on 'Show incomplete Things' to show them.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "以下是完成日常任务后获得的奖励。开启'显示未完成的条目'即可显示它们。",
		-- TODO: tw = "",
	},
});
local THE_FOLLOWING_ARE_REWARDS_FROM_COMPLETING_THE_DAILIES_29B60_DESCRIPTION = createLocalizationString({
	readable = "The following are rewards from completing the dailies. Turn on 'Show All Trackable Thin...",
	constant = "THE_FOLLOWING_ARE_REWARDS_FROM_COMPLETING_THE_DAILIES_29B60_DESCRIPTION",
	export = true,
	text = {
		en = "The following are rewards from completing the dailies. Turn on 'Show All Trackable Things' to show them.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "以下是完成日常任务后获得的奖励。开启'显示所有可追踪的条目'即可显示它们。",
		-- TODO: tw = "",
	},
});
local GAIN_THE_BUFF_THE_SPIRIT_OF_SHARING_BY_DESCRIPTION = createLocalizationString({
	readable = "Gain the buff 'The Spirit of Sharing' by eating 5 stacks of each type of Pilgrim's Boun...",
	constant = "GAIN_THE_BUFF_THE_SPIRIT_OF_SHARING_BY_DESCRIPTION",
	export = true,
	text = {
		en = "Gain the buff 'The Spirit of Sharing' by eating 5 stacks of each type of Pilgrim's Bounty food at the tables, then continue eating various foods.\nThe item will be auto-looted randomly when leaving a chair.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在餐桌上把每种感恩节食物的增益都叠到 5 层，即可获得'分享之魂'增益，然后继续吃各种食物。\n离开椅子时，有一定几率自动拾取该物品。",
		-- TODO: tw = "",
	},
});

local PILGRIMS_BOUNTY_HEADER = createHeader({
	readable = "Pilgrim's Bounty",
	constant = "PILGRIMS_BOUNTY_HEADER",
	icon = [[~_.asset("Holiday_Pilgrim")]],
	eventID = EVENTS.PILGRIMS_BOUNTY,
	text = {
		en = WOWAPI_GetCategoryName(14981),
	},
});

local ALLIANCE_PILGRIM_MAPS = {
	DARNASSUS,
	TELDRASSIL,
	THE_EXODAR,
	AZUREMYST_ISLE,
	IRONFORGE,
	DUN_MOROGH,
	STORMWIND_CITY,
	ELWYNN_FOREST,
};
local HORDE_PILGRIM_MAPS = {
	ORGRIMMAR,
	DUROTAR,
	SILVERMOON_CITY,
	EVERSONG_WOODS,
	THUNDER_BLUFF,
	MULGORE,
	UNDERCITY,
	TIRISFAL_GLADES,
};
local ALL_PILGIM_MAPS = appendGroups(ALLIANCE_PILGRIM_MAPS, appendGroups(HORDE_PILGRIM_MAPS, {}));

root(ROOTS.Holidays, applyevent(EVENTS.PILGRIMS_BOUNTY, n(PILGRIMS_BOUNTY_HEADER, {
	timeline = { ADDED_3_1_0 },
	groups = {
		-- #if AFTER WRATH
		n(ACHIEVEMENTS, {
			ach(3478, {	-- Pilgrim
				-- Meta Achievement should symlink the contained Achievements from Source
				sym = {
					{"meta_achievement",
						-- #if AFTER MOP
						3579,				-- "FOOD FIGHT!"
						3576,				-- Now We're Cookin' (A)
						3577,				-- Now We're Cookin' (H)
						3556,				-- Pilgrim's Paunch (A)
						3557,				-- Pilgrim's Paunch (H)
						3580,				-- Pilgrim's Peril (A)
						3581,				-- Pilgrim's Peril (H)
						3596,				-- Pilgrim's Progress (A)
						3597,				-- Pilgrim's Progress (H)
						3558,				-- Sharing is Caring
						3582,				-- Terokkar Turkey Time
						3578,				-- The Turkinator
						3559,				-- Turkey Lurkey
						-- #else
						3579,				-- "FOOD FIGHT!"
						3576,				-- Now We're Cookin' (A)
						3556,				-- Pilgrim's Paunch (A)
						3580,				-- Pilgrim's Peril (A)
						3596,				-- Pilgrim's Progress (A)
						3558,				-- Sharing is Caring
						3582,				-- Terokkar Turkey Time
						3578,				-- The Turkinator
						3559,				-- Turkey Lurkey
						-- #endif
					},
				},
				timeline = { ADDED_3_2_2 },
				-- #if BEFORE MOP
				races = ALLIANCE_ONLY,
				-- #endif
				groups = {
					title(133),	-- <Name> the Pilgrim [NOTE: WoWHead's ID is incorrect, don't look at this and freak out like I did. - Crieve]
					i(44810),	-- Plump Turkey (PET!)
				},
			}),
			ach(3656, {	-- Pilgrim
				-- Meta Achievement should symlink the contained Achievements from Source
				sym = {
					{"meta_achievement",
						3579,				-- "FOOD FIGHT!"
						3577,				-- Now We're Cookin' (H)
						3557,				-- Pilgrim's Paunch (H)
						3581,				-- Pilgrim's Peril (H)
						3597,				-- Pilgrim's Progress (H)
						3558,				-- Sharing is Caring
						3582,				-- Terokkar Turkey Time
						3578,				-- The Turkinator
						3559,				-- Turkey Lurkey
					},
				},
				timeline = { ADDED_3_2_2, REMOVED_5_0_4 },
				races = HORDE_ONLY,
				groups = {
					title(133),	-- <Name> the Pilgrim [NOTE: WoWHead's ID is incorrect, don't look at this and freak out like I did. - Crieve]
					i(44810),	-- Plump Turkey (PET!)
				},
			}),
			ach(3579, {	-- "FOOD FIGHT!"
				timeline = { ADDED_3_2_2 },
				maps = ALL_PILGIM_MAPS,
			}),
			ach(3576, {	-- Now We're Cookin' (A)
				timeline = { ADDED_3_2_2 },
				sym = {{ "achievement_criteria" }},
				maps = ALLIANCE_PILGRIM_MAPS,
				races = ALLIANCE_ONLY,
			}),
			ach(3577, {	-- Now We're Cookin' (H)
				timeline = { ADDED_3_2_2 },
				sym = {{ "achievement_criteria" }},
				maps = HORDE_PILGRIM_MAPS,
				races = HORDE_ONLY,
			}),
			ach(3556, {	-- Pilgrim's Paunch (A)
				timeline = { ADDED_3_2_2 },
				sym = {{ "achievement_criteria" }},
				maps = ALLIANCE_PILGRIM_MAPS,
				races = ALLIANCE_ONLY,
			}),
			ach(3557, {	-- Pilgrim's Paunch (H)
				timeline = { ADDED_3_2_2 },
				sym = {{ "achievement_criteria" }},
				maps = HORDE_PILGRIM_MAPS,
				races = HORDE_ONLY,
			}),
			ach(3580, {	-- Pilgrim's Peril (A)
				timeline = { ADDED_3_2_2 },
				sym = {{ "achievement_criteria" }},
				maps = HORDE_PILGRIM_MAPS,
				cost = {
					{ "i", 46800, 1 },	-- Pilgrim's Attire
					{ "i", 44785, 1 },	-- Pilgrim's Dress
					{ "i", 46824, 1 },	-- Pilgrim's Robe
				},
				races = ALLIANCE_ONLY,
			}),
			ach(3581, {	-- Pilgrim's Peril (H)
				timeline = { ADDED_3_2_2 },
				sym = {{ "achievement_criteria" }},
				maps = ALLIANCE_PILGRIM_MAPS,
				cost = {
					{ "i", 46800, 1 },	-- Pilgrim's Attire
					{ "i", 44785, 1 },	-- Pilgrim's Dress
					{ "i", 46824, 1 },	-- Pilgrim's Robe
				},
				races = HORDE_ONLY,
			}),
			ach(3596, {	-- Pilgrim's Progress (A)
				timeline = { ADDED_3_2_2 },
				maps = ALLIANCE_PILGRIM_MAPS,
				races = ALLIANCE_ONLY,
				groups = {
					crit(11201, {	-- Can't Get Enough Turkey
						_quests = { 14048 },	-- Can't Get Enough Turkey (A)
					}),
					crit(11200, {	-- Don't Forget the Stuffing!
						_quests = { 14051 },	-- Don't Forget the Stuffing! (A)
					}),
					crit(11202, {	-- Easy As Pie
						_quests = { 14054 },	-- Easy As Pie (A)
					}),
					crit(11198, {	-- She Says Potato
						_quests = { 14055 },	-- She Says Potato (A)
					}),
					crit(11199, {	-- We're Out of Cranberry Chutney Again?
						_quests = { 14053 },	-- We're Out of Cranberry Chutney Again? (A)
					}),
				},
			}),
			ach(3597, {	-- Pilgrim's Progress (H)
				timeline = { ADDED_3_2_2 },
				maps = HORDE_PILGRIM_MAPS,
				races = HORDE_ONLY,
				groups = {
					crit(11203, {	-- Can't Get Enough Turkey
						_quests = { 14061 },	-- Can't Get Enough Turkey (H)
					}),
					crit(11204, {	-- Don't Forget the Stuffing!
						_quests = { 14062 },	-- Don't Forget the Stuffing! (H)
					}),
					crit(11205, {	-- Easy As Pie
						_quests = { 14060 },	-- Easy As Pie (H)
					}),
					crit(11206, {	-- She Says Potato
						_quests = { 14058 },	-- She Says Potato (H)
					}),
					crit(11207, {	-- We're Out of Cranberry Chutney Again?
						_quests = { 14059 },	-- We're Out of Cranberry Chutney Again? (H)
					}),
				},
			}),
			ach(3558, {	-- Sharing is Caring
				timeline = { ADDED_3_2_2 },
				sym = {{ "achievement_criteria" }},
				maps = ALL_PILGIM_MAPS,
			}),
			ach(3582, {	-- Terokkar Turkey Time
				timeline = { ADDED_3_2_2 },
				maps = { AUCHINDOUN_SETHEKK_HALLS },
				cost = {
					{ "i", 46723, 1 },	-- Pilgrim's Hat
					{ "i", 46800, 1 },	-- Pilgrim's Attire
					{ "i", 44785, 1 },	-- Pilgrim's Dress
					{ "i", 46824, 1 },	-- Pilgrim's Robe
				},
				cr = 18473,	-- Talon King Ikiss
			}),
			ach(3578, {	-- The Turkinator
				timeline = { ADDED_3_2_2 },
				cr = 32820,	-- Wild Turkey
				maps = {
					ELWYNN_FOREST,
					TIRISFAL_GLADES,
				},
			}),
			ach(3559, {	-- Turkey Lurkey
				providers = {
					-- #if AFTER 6.0.1.18566
					{ "i", 116400 },	-- Silver-Plated Turkey Shooter
					-- #endif
					{ "i", 44812 },	-- Turkey Shooter
				},
				timeline = { ADDED_3_2_2 },
				sym = {{ "achievement_criteria" }},
			}),
		}),
		-- #endif
		n(QUESTS, {
			description = THE_DAILY_QUESTS_REQUIRES_THE_FOLLOWING_REAGENTS_AUTUMNAL_DESCRIPTION,
			groups = {
				q(14033, {	-- Candied Sweet Potatoes (Alliance)
					sourceQuest = 14030,	-- They're Ravenous In Darnassus (Alliance)
					qg = 34676,	-- Isaac Allerton
					coord = { 61.6, 49.1, DARNASSUS },
					races = ALLIANCE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Candied Sweet Potato
							providers = {
								{ "i", 44839 },	-- Candied Sweet Potato
								{ "i", 44855 },	-- Teldrassil Sweet Potato
							},
							cost = {
								{ "i", 44853, 5 },	-- Honey
								{ "i", 44835, 5 },	-- Autumnal Herbs
							},
						}),
					},
				}),
				q(14043, {	-- Candied Sweet Potatoes (Horde)
					sourceQuest = 14041,	-- Cranberry Chutney (Horde)
					qg = 34678,	-- Dokin Farplain
					coord = { 30.9, 63.7, THUNDER_BLUFF },
					races = HORDE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Candied Sweet Potato
							providers = {
								{ "i", 44839 },	-- Candied Sweet Potato
								{ "i", 46797 },	-- Mulgore Sweet Potato
							},
							cost = {
								{ "i", 44853, 5 },	-- Honey
								{ "i", 44835, 5 },	-- Autumnal Herbs
							},
						}),
					},
				}),
				q(14048, {	-- Can't Get Enough Turkey (Alliance)
					qg = 34708,	-- Caitrin Ironkettle
					coord = { 60.0, 34.2, DUN_MOROGH },
					races = ALLIANCE_ONLY,
					isDaily = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/20 Slow-Roasted Turkey
							cost = {{ "i", 44838, 20 }},	-- 20x Slow-Roasted Turkey
						}),
					},
				}),
				q(14061, {	-- Can't Get Enough Turkey (Horde)
					qg = 34713,	-- Ondani Greatmill
					coord = { 46.4, 13.8, DUROTAR },
					races = HORDE_ONLY,
					isDaily = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/20 Slow-Roasted Turkey
							cost = {{ "i", 44838, 20 }},	-- 20x Slow-Roasted Turkey
						}),
					},
				}),
				q(14028, {	-- Cranberry Chutney (Alliance)
					sourceQuest = 14024,	-- Pumpkin Pie (Alliance)
					qg = 34644,	-- Edward Winslow
					coord = { 59.8, 34.3, DUN_MOROGH },
					races = ALLIANCE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Cranberry Chutney
							providers = {
								{ "i", 44840 },	-- Cranberry Chutney
								{ "i", 44854 },	-- Tangy Wetland Cranberries
							},
							cost = {{ "i", 44853, 5 }},	-- 5x Honey
						}),
					},
				}),
				q(14041, {	-- Cranberry Chutney (Horde)
					sourceQuest = 14040,	-- Pumpkin Pie (Horde)
					qg = 34679,	-- Francis Eaton
					coord = { 46.6, 13.8, DUROTAR },
					races = HORDE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Cranberry Chutney
							providers = {
								{ "i", 44840 },	-- Cranberry Chutney
								{ "i", 46793 },	-- Tangy Southfury Cranberries
							},
							cost = {{ "i", 44853, 5 }},	-- 5x Honey
						}),
					},
				}),
				q(14051, {	-- Don't Forget The Stuffing! (Alliance)
					qg = 34708,	-- Caitrin Ironkettle
					coord = { 60.0, 34.2, DUN_MOROGH },
					races = ALLIANCE_ONLY,
					isDaily = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/20 Spice Bread Stuffing
							cost = {{ "i", 44837, 20 }},	-- 20x Spice Bread Stuffing
						}),
					},
				}),
				q(14062, {	-- Don't Forget The Stuffing! (Horde)
					qg = 34713,	-- Ondani Greatmill
					coord = { 46.4, 13.8, DUROTAR },
					races = HORDE_ONLY,
					isDaily = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/20 Spice Bread Stuffing
							cost = {{ "i", 44837, 20 }},	-- 20x Spice Bread Stuffing
						}),
					},
				}),
				q(14054, {	-- Easy As Pie (Alliance)
					qg = 34711,	-- Mary Allerton
					coord = { 61.8, 46.2, DARNASSUS },
					races = ALLIANCE_ONLY,
					isDaily = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/20 Pumpkin Pie
							cost = {{ "i", 44836, 20 }},	-- 20x Pumpkin Pie
						}),
					},
				}),
				q(14060, {	-- Easy As Pie (Horde)
					qg = 34714,	-- Mahara Goldwheat <Cooking Trainer>
					coord = { 31.6, 69.8, THUNDER_BLUFF },
					races = HORDE_ONLY,
					isDaily = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/20 Pumpkin Pie
							cost = {{ "i", 44836, 20 }},	-- 20x Pumpkin Pie
						}),
					},
				}),
				q(14022, {	-- Pilgrim's Bounty (Alliance)
					qgs = {
						18927,	-- Human Commoner
						19148,	-- Dwarf Commoner
						19171,	-- Draenei Commoner
						19172,	-- Gnome Commoner
						19173,	-- Night Elf Commoner
						20102,	-- Goblin Commoner
						-- #if AFTER TWW
						220870,	-- Holiday Enthusiast
						220307,	-- Holiday Enthusiast
						-- #endif
					},
					maps = {
						NORTHERN_BARRENS,
						ELWYNN_FOREST,
						TANARIS,
						WINTERSPRING,
						STORMWIND_CITY,
						IRONFORGE,
						DARNASSUS,
						THE_EXODAR,
						NETHERSTORM,
						SHATTRATH_CITY,
						THE_STORM_PEAKS,
						THE_CAPE_OF_STRANGLETHORN,
						ISLE_OF_THUNDER,
						-- #if AFTER TWW
						DORNOGAL,
						-- #endif
					},
					races = ALLIANCE_ONLY,
					isYearly = true,
				}),
				q(14036, {	-- Pilgrim's Bounty (Horde)
					qgs = {
						19169,	-- Blood Elf Commoner
						19175,	-- Orc Commoner
						19176,	-- Tauren Commoner
						19177,	-- Troll Commoner
						19178,	-- Forsaken Commoner
						20102,	-- Goblin Commoner
						-- #if AFTER TWW
						220870,	-- Holiday Enthusiast
						220307,	-- Holiday Enthusiast
						-- #endif
					},
					maps = {
						NORTHERN_BARRENS,
						TANARIS,
						WINTERSPRING,
						ORGRIMMAR,
						THUNDER_BLUFF,
						UNDERCITY,
						EVERSONG_WOODS,
						NETHERSTORM,
						SHATTRATH_CITY,
						THE_STORM_PEAKS,
						NORTHREND_DALARAN,
						THE_CAPE_OF_STRANGLETHORN,
						-- #if AFTER TWW
						DORNOGAL,
						-- #endif
					},
					races = HORDE_ONLY,
					isYearly = true,
				}),
				q(14024, {	-- Pumpkin Pie (Alliance)
					sourceQuest = 14023,	-- Spice Bread Stuffing (Alliance)
					qg = 34744,	-- Jasper Moore
					coord = { 33.9, 50.8, ELWYNN_FOREST },
					races = ALLIANCE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Pumpkin Pie
							providers = {
								{ "i", 44836 },	-- Pumpkin Pie
								{ "i", 46784 },	-- Ripe Elwynn Pumpkin
							},
							cost = {{ "i", 44853, 5 }},	-- 5x Honey
						}),
					},
				}),
				q(14040, {	-- Pumpkin Pie (Horde)
					sourceQuest = 14037,	-- Spice Bread Stuffing (Horde)
					qg = 34768,	-- William Mullins
					coord = { 65.8, 13.2, UNDERCITY },
					races = HORDE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Pumpkin Pie
							providers = {
								{ "i", 44836 },	-- Pumpkin Pie
								{ "i", 46796 },	-- Ripe Tirisfal Pumpkin
							},
							cost = {{ "i", 44853, 5 }},	-- 5x Honey
						}),
					},
				}),
				q(14064, {	-- Sharing a Bountiful Feast (Alliance)
					qg = 34653,	-- Bountiful Table Hostess
					coords = {
						{ 34.1, 51.0, ELWYNN_FOREST },
					},
					maps = {
						DARNASSUS,
						DUN_MOROGH,
						-- #if AFTER BFA
						DARKSHORE,
						-- #endif
					},
					races = ALLIANCE_ONLY,
					isYearly = true,
				}),
				q(14065, {	-- Sharing a Bountiful Feast (Horde)
					qg = 34654,	-- Bountiful Feast Hostess
					maps = {
						DUROTAR,
						TIRISFAL_GLADES,
						EVERSONG_WOODS,
						HELLFIRE_PENINSULA,
					},
					races = HORDE_ONLY,
					isYearly = true,
				}),
				q(14055, {	-- She Says Potato (Alliance)
					qg = 34744,	-- Jasper Moore
					coord = { 33.9, 50.8, ELWYNN_FOREST },
					races = ALLIANCE_ONLY,
					isDaily = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/20 Candied Sweet Potato
							cost = {{ "i", 44839, 20 }},	-- 20x Candied Sweet Potato
						}),
					},
				}),
				q(14058, {	-- She Says Potato (Horde)
					qg = 34768,	-- William Mullins
					coords = {
						{ 61.6, 68.1, TIRISFAL_GLADES },
						{ 65.8, 13.2, UNDERCITY },
					},
					races = HORDE_ONLY,
					isDaily = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/20 Candied Sweet Potato
							cost = {{ "i", 44839, 20 }},	-- 20x Candied Sweet Potato
						}),
					},
				}),
				q(14035, {	-- Slow-roasted Turkey (Alliance)
					sourceQuest = 14033,	-- Candied Sweet Potatoes (Alliance)
					qg = 34675,	-- Gregory Tabor
					coord = { 34.0, 51.4, ELWYNN_FOREST },
					races = ALLIANCE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Slow-Roasted Turkey
							provider = { "i", 44838 },	-- Slow-Roasted Turkey
							cost = {
								{ "i", 44834, 5 },	-- Wild Turkey
								{ "i", 44853, 20 },	-- Honey
								{ "i", 44835, 5 },	-- Autumnal Herbs
							},
						}),
					},
				}),
				q(14047, {	-- Slow-roasted Turkey (Horde)
					sourceQuest = 14044,	-- Undersupplied in the Undercity (Horde)
					qg = 34677,	-- Miles Standish
					coord = { 64.2, 10.3, UNDERCITY },
					races = HORDE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Slow-Roasted Turkey
							provider = { "i", 44838 },	-- Slow-Roasted Turkey
							cost = {
								{ "i", 44834, 5 },	-- Wild Turkey
								{ "i", 44853, 20 },	-- Honey
								{ "i", 44835, 5 },	-- Autumnal Herbs
							},
						}),
					},
				}),
				q(14023, {	-- Spice Bread Stuffing (Alliance)
					qg = 34675,	-- Gregory Tabor
					coord = { 34.0, 51.4, ELWYNN_FOREST },
					races = ALLIANCE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Spice Bread Stuffing
							providers = {
								{ "i", 44837 },	-- Spice Bread Stuffing
								{ "i", 30816 },	-- Spice Bread
							},
							cost = {{ "i", 44835, 5 }},	-- 5x Autumnal Herbs
						}),
					},
				}),
				q(14037, {	-- Spice Bread Stuffing (Horde)
					qg = 34677,	-- Miles Standish
					coords = {
						{ 61.4, 67.4, TIRISFAL_GLADES },
						{ 64.2, 10.3, UNDERCITY },
					},
					races = HORDE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Spice Bread Stuffing
							providers = {
								{ "i", 44837 },	-- Spice Bread Stuffing
								{ "i", 30816 },	-- Spice Bread
							},
							cost = {{ "i", 44835, 5 }},	-- 5x Autumnal Herbs
						}),
					},
				}),
				q(14030, {	-- They're Ravenous In Darnassus (Alliance)
					sourceQuest = 14028,	-- Cranberry Chutney (Alliance)
					qg = 34744,	-- Jasper Moore
					coord = { 33.9, 50.8, ELWYNN_FOREST },
					races = ALLIANCE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Spice Bread Stuffing
							cost = {{ "i", 44837, 5 }},	-- 5x Spice Bread Stuffing
						}),
						objective(2, {	-- 0/5 Pumpkin Pie
							cost = {{ "i", 44836, 5 }},	-- 5x Pumpkin Pie
						}),
					},
				}),
				q(14044, {	-- Undersupplied in the Undercity (Horde)
					sourceQuest = 14043,	-- Candied Sweet Potatoes (Horde)
					qg = 34679,	-- Francis Eaton
					coord = { 46.6, 13.8, DUROTAR },
					races = HORDE_ONLY,
					isYearly = true,
					groups = {
						objective(1, {	-- 0/5 Spice Bread Stuffing
							cost = {{ "i", 44837, 5 }},	-- 5x Spice Bread Stuffing
						}),
						objective(2, {	-- 0/5 Cranberry Chutney
							cost = {{ "i", 44840, 5 }},	-- 5x Cranberry Chutney
						}),
					},
				}),
				q(14053, {	-- We're Out of Cranberry Chutney Again? (Alliance)
					qg = 34710,	-- Ellen Moore
					coord = { 33.7, 50.6, ELWYNN_FOREST },
					races = ALLIANCE_ONLY,
					isDaily = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/20 Cranberry Chutney
							cost = {{ "i", 44840, 20 }},	-- 20x Cranberry Chutney
						}),
					},
				}),
				q(14059, {	-- We're Out of Cranberry Chutney Again? (Horde)
					qg = 34712,	-- Roberta Carter
					coords = {
						{ 61.3, 67.0, TIRISFAL_GLADES },
						{ 64.0, 9.6, UNDERCITY },
					},
					races = HORDE_ONLY,
					isDaily = true,
					_drop = { "g" },
					groups = {
						objective(1, {	-- 0/20 Cranberry Chutney
							cost = {{ "i", 44840, 20 }},	-- 20x Cranberry Chutney
						}),
					},
				}),
			},
		}),
		n(REWARDS, {
				-- #if ANYCLASSIC
				description = THE_FOLLOWING_ARE_REWARDS_FROM_COMPLETING_THE_DAILIES_DESCRIPTION,
				-- #else
				description = THE_FOLLOWING_ARE_REWARDS_FROM_COMPLETING_THE_DAILIES_29B60_DESCRIPTION,
				-- #endif
			sourceQuests = {
				14048,	-- Can't Get Enough Turkey (Alliance)
				14061,	-- Can't Get Enough Turkey (Horde)
				14051,	-- Don't Forget The Stuffing! (Alliance)
				14062,	-- Don't Forget The Stuffing! (Horde)
				14054,	-- Easy As Pie (Alliance)
				14060,	-- Easy As Pie (Horde)
				14055,	-- She Says Potato (Alliance)
				14058,	-- She Says Potato (Horde)
				14053,	-- We're Out of Cranberry Chutney Again? (Alliance)
				14059,	-- We're Out of Cranberry Chutney Again? (Horde)
			},
			maps = ALL_PILGIM_MAPS,
			groups = {
				i(46723, {	-- Pilgrim's Hat
					timeline = { ADDED_3_2_2 },
				}),
				i(46800, {	-- Pilgrim's Attire
					timeline = { ADDED_3_2_2 },
				}),
				i(44785, {	-- Pilgrim's Dress
					timeline = { ADDED_3_2_2 },
				}),
				i(46824, {	-- Pilgrim's Robe
					timeline = { ADDED_3_2_2 },
				}),
				i(44788, {	-- Pilgrim's Boots
					timeline = { ADDED_3_2_2 },
				}),
				i(116404, {	-- Pilgrim's Bounty
					timeline = { ADDED_6_0_2 },
					groups = {
						i(116401),	-- Fine Pilgrim's Hat
						i(116403),	-- Bush Chicken (PET!)
						i(116400),	-- Silver-Plated Turkey Shooter (TOY!)
						i(248716, {	-- Green Bountiful Backpack
							timeline = { ADDED_11_2_5 },
						}),
						i(248717, {	-- Orange Bountiful Backpack
							timeline = { ADDED_11_2_5 },
						}),
						i(248718, {	-- Purple Bountiful Backpack
							timeline = { ADDED_11_2_5 },
						}),
						i(248719, {	-- White Bountiful Backpack
							timeline = { ADDED_11_2_5 },
						}),
					},
				}),
			},
		}),
		n(VENDORS, {
			n(COMMON_VENDOR_ITEMS, {
				description = [[~L.THESE_ITEMS_CAN_BE_FOUND_ON_ANY_OF_DESCRIPTION]],
				maps = ALL_PILGIM_MAPS,
				crs = {
					-- Alliance Vendors
					35337,	-- Bountiful Barrel
					35338,	-- Bountiful Barrel
					35340,	-- Bountiful Barrel
					34645,	-- Elizabeth Barker Winslow
					34681,	-- Ikaneba Summerset
					34783,	-- Ranisa Whitebough
					34682,	-- Wilmina Holbeck
					-- Horde Vendors
					35341,	-- Bountiful Barrel
					35342,	-- Bountiful Barrel
					35343,	-- Bountiful Barrel
					34685,	-- Dalni Tallgrass
					34787,	-- John Rigsdale
					34684,	-- Laha Farplain
					34683,	-- Rose Standish
				},
				groups = {
					i(44835, { timeline = { ADDED_3_2_2 } }),	-- Autumnal Herbs
					i(46888, { timeline = { ADDED_3_2_2 } }),	-- Bountiful Basket
					i(46887, {	-- Bountiful Feast
						timeline = { ADDED_3_2_2 },
						cost = {
							{ "i", 46888, 1 },	-- Bountiful Basket
							{ "i", 44839, 1 },	-- Candied Sweet Potato
							{ "i", 44840, 1 },	-- Cranberry Chutney
							{ "i", 44836, 1 },	-- Pumpkin Pie
							{ "i", 44837, 1 },	-- Spice Bread Stuffing
							{ "i", 44838, 1 },	-- Slow-Roasted Turkey
						},
					}),
					i(46809, {	-- Bountiful Cookbook
						timeline = { ADDED_3_2_2 },
						races = ALLIANCE_ONLY,
						groups = {
							i(44859),	-- Recipe: Candied Sweet Potato (RECIPE!)
							i(44858),	-- Recipe: Cranberry Chutney (RECIPE!)
							i(44862),	-- Recipe: Pumpkin Pie (RECIPE!)
							i(44861),	-- Recipe: Slow-Roasted Turkey (RECIPE!)
							i(44860),	-- Recipe: Spice Bread Stuffing (RECIPE!)
						},
					}),
					i(46810, {	-- Bountiful Cookbook
						timeline = { ADDED_3_2_2 },
						races = HORDE_ONLY,
						groups = {
							i(46806),	-- Recipe: Candied Sweet Potato (RECIPE!)
							i(46805),	-- Recipe: Cranberry Chutney (RECIPE!)
							i(46804),	-- Recipe: Pumpkin Pie (RECIPE!)
							i(46807),	-- Recipe: Slow-Roasted Turkey (RECIPE!)
							i(46803),	-- Recipe: Spice Bread Stuffing (RECIPE!)
						},
					}),
					i(44853, { timeline = { ADDED_3_2_2 } }),	-- Honey
				},
			}),
			n(34685, {	-- Dalni Tallgrass <Pilgrim's Bounty Vendor>
				coord = { 46.6, 13.8, DUROTAR },
				races = HORDE_ONLY,
				cr = 35342,	-- Bountiful Barrel <Pilgrim's Bounty Supplies>
				groups = {
					i(46793),	-- Tangy Southfury Cranberries
				},
			}),
			n(34645, {	-- Elizabeth Barker Winslow <Pilgrim's Bounty Vendor>
				coord = { 59.8, 34.2, DUN_MOROGH },
				races = ALLIANCE_ONLY,
				cr = 35340,	-- Bountiful Barrel <Pilgrim's Bounty Supplies>
				groups = {
					i(44854),	-- Tangy Wetland Cranberries
				},
			}),
			n(34681, {	-- Ikaneba Summerset <Pilgrim's Bounty Vendor>
				coord = { 61.6, 49.6, DARNASSUS },
				races = ALLIANCE_ONLY,
				cr = 35338,	-- Bountiful Barrel <Pilgrim's Bounty Supplies>
				groups = {
					i(44855),	-- Teldrassil Sweet Potato
				},
			}),
			n(34684, {	-- Laha Farplain <Pilgrim's Bounty Vendor>
				coord = { 30.8, 64.6, THUNDER_BLUFF },
				maps = { MULGORE },
				races = HORDE_ONLY,
				cr = 35343,	-- Bountiful Barrel <Pilgrim's Bounty Supplies>
				groups = {
					i(46797),	-- Mulgore Sweet Potato
				},
			}),
			n(34683, {	-- Rose Standish <Pilgrim's Bounty Vendor>
				coord = { 61.4, 67.4, TIRISFAL_GLADES },
				maps = { UNDERCITY },
				races = HORDE_ONLY,
				cr = 35341,	-- Bountiful Barrel <Pilgrim's Bounty Supplies>
				groups = {
					i(46796),	-- Ripe Tirisfal Pumpkin
				},
			}),
			n(34682, {	-- Wilmina Holbeck <Pilgrim's Bounty Vendor>
				coord = { 34.0, 51.6, ELWYNN_FOREST },
				races = ALLIANCE_ONLY,
				cr = 35337,	-- Bountiful Barrel <Pilgrim's Bounty Supplies>
				groups = {
					i(46784),	-- Ripe Elwynn Pumpkin
				},
			}),
		}),
		n(ZONE_DROPS, {
			i(189705, {	-- Turkey Soul
				description = GAIN_THE_BUFF_THE_SPIRIT_OF_SHARING_BY_DESCRIPTION,
				timeline = { ADDED_9_1_5 },
				customCollect = { "SL_COV_NFA" },	-- Night Fae Covenant
				maps = ALL_PILGIM_MAPS,
				crs = {
					34812,	-- The Turkey Chair
					34819,	-- The Stuffing Chair
					34822,	-- The Pie Chair
					34823,	-- The Cranberry Chair
					34824,	-- The Sweet Potato Chair
				},
			}),
			i(44834, {	-- Wild Turkey
				maps = { ELWYNN_FOREST, TIRISFAL_GLADES },
				crs = {
					32956,	-- Lonely Turkey
					32820,	-- Wild Turkey
				},
			}),
		}),
	},
})));
