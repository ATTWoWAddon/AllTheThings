---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local PROVIDES_THE_HORDE_BATTLE_PET_QUESTLINE_THE_QUESTS_DESCRIPTION = createLocalizationString({
	readable = "Provides the Horde Battle Pet questline, the quests are given in the following order: 1...",
	constant = "PROVIDES_THE_HORDE_BATTLE_PET_QUESTLINE_THE_QUESTS_DESCRIPTION",
	export = true,
	text = {
		en = "Provides the Horde Battle Pet questline, the quests are given in the following order:\n\n1. The initial quests touring middle Kalimdor\n2. 'Battle Pet Tamers: Eastern Kingdoms' + 'Battle Pet Tamers: Kalimdor'\n3. 'Grand Master Lydia Accoste' + 'Grand Master Trixxy'\n4. 'Battle Pet Tamers: Outland'\n5. 'Grand Master Antari'\n6. 'Battle Pet Tamers: Northrend'\n7. 'Grand Master Payne'\n8. 'Battle Pet Tamers: Cataclysm'\n9. 'Grand Master Obalis'\n10. 'Battle Pet Tamers: Pandaria'\n11. 'Grand Master Aki'\n\nNew quest might not be given until daily reset.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "提供部落的战斗宠物任务线，任务按以下顺序给予：\n\n1. 游览卡利姆多中部的初始任务\n2. “战斗宠物训练师：东部王国”+“战斗宠物训练师：卡利姆多”\n3. “宗师莉迪亚·阿科斯特”+“宗师崔克茜”\n4. “战斗宠物训练师：外域”\n5. “宗师安塔里”\n6. “战斗宠物训练师：诺森德”\n7. “宗师佩恩”\n8. “战斗宠物训练师：大地的裂变”\n9. “宗师奥巴里斯”\n10. “战斗宠物训练师：潘达利亚”\n11. “宗师阿基”\n\n新任务可能要等到每日重置后才会提供。",
		-- TODO: tw = "",
	},
});
local PROVIDES_THE_HORDE_BATTLE_PET_QUESTLINE_THE_QUESTS_AD6CC_DESCRIPTION = createLocalizationString({
	readable = "Provides the Horde Battle Pet questline, the quests are given in the following order: 1...",
	constant = "PROVIDES_THE_HORDE_BATTLE_PET_QUESTLINE_THE_QUESTS_AD6CC_DESCRIPTION",
	export = true,
	text = {
		en = "Provides the Horde Battle Pet questline, the quests are given in the following order:\n\n1. The initial quests touring middle Kalimdor\n2. 'Battle Pet Tamers: Eastern Kingdoms' + 'Battle Pet Tamers: Kalimdor'\n3. 'Grand Master Lydia Accoste' + 'Grand Master Trixxy'\n4. 'Battle Pet Tamers: Outland'\n5. 'Grand Master Antari'\n6. 'Battle Pet Tamers: Northrend'\n7. 'Grand Master Payne'\n8. 'Battle Pet Tamers: Cataclysm'\n9. 'Grand Master Obalis'\n10. 'Battle Pet Tamers: Pandaria'\n11. 'Grand Master Aki'\n\nYou might have to tinker with Chromie time on low-level character to obtain these account-wide quests, and new quest might not be given until daily reset.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "提供部落的战斗宠物任务线，任务按以下顺序给予：\n\n1. 游览卡利姆多中部的初始任务\n2. “战斗宠物训练师：东部王国”+“战斗宠物训练师：卡利姆多”\n3. “宗师莉迪亚·阿科斯特”+“宗师崔克茜”\n4. “战斗宠物训练师：外域”\n5. “宗师安塔里”\n6. “战斗宠物训练师：诺森德”\n7. “宗师佩恩”\n8. “战斗宠物训练师：大地的裂变”\n9. “宗师奥巴里斯”\n10. “战斗宠物训练师：潘达利亚”\n11. “宗师阿基”\n\n你可能需要在低等级角色上调整克罗米时间，才能获得这些账号共享的任务，而且新任务可能要等到每日重置后才会提供。",
		-- TODO: tw = "",
	},
});
local BECOMES_AVAILABLE_AT_CLASSIC_BLACKSMITHING_SKILL_LEVEL_WHEN_DESCRIPTION = createLocalizationString({
	readable = "Becomes available at Classic Blacksmithing skill level 140 when character level require...",
	constant = "BECOMES_AVAILABLE_AT_CLASSIC_BLACKSMITHING_SKILL_LEVEL_WHEN_DESCRIPTION",
	export = true,
	text = {
		en = "Becomes available at Classic Blacksmithing skill level 140 when character level requirement is met.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "满足角色等级要求后，经典锻造技能达到140级时即可接取。",
		-- TODO: tw = "",
	},
});
local THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_DESCRIPTION = createLocalizationString({
	readable = "This recipe can be sold on the Auction House to Alliance Blacksmiths for a... nominal f...",
	constant = "THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_DESCRIPTION",
	export = true,
	text = {
		en = "This recipe can be sold on the Auction House to Alliance Blacksmiths for a... nominal fee.\n\nOnly naturally accessible to Horde Blacksmiths, this recipe is not soulbound and can be mailed to both Alliance and Horde alts.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这张配方可以在拍卖行卖给联盟铁匠，换取一笔……象征性的费用。\n\n只有部落铁匠才能自然获得该配方，它不绑定，可以邮寄给联盟和部落的小号。",
		-- TODO: tw = "",
	},
});
local THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_8A0C7_DESCRIPTION = createLocalizationString({
	readable = "This recipe can be sold on the Auction House to Alliance Blacksmiths for a... nominal f...",
	constant = "THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_8A0C7_DESCRIPTION",
	export = true,
	text = {
		en = "This recipe can be sold on the Auction House to Alliance Blacksmiths for a... nominal fee.\n\nOnly naturally accessible to Horde Blacksmiths, this recipe is not soulbound and can be mailed to Horde alts.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这张配方可以在拍卖行卖给联盟铁匠，换取一笔……象征性的费用。\n\n只有部落铁匠才能自然获得该配方，它不绑定，可以邮寄给部落的小号。",
		-- TODO: tw = "",
	},
});
local COMPLETE_THE_PREREQUISITE_QUEST_SWITCH_TO_ANOTHER_TIMELINE_DESCRIPTION = createLocalizationString({
	readable = "Complete the prerequisite quest, switch to another timeline, then switch back to Burnin...",
	constant = "COMPLETE_THE_PREREQUISITE_QUEST_SWITCH_TO_ANOTHER_TIMELINE_DESCRIPTION",
	export = true,
	text = {
		en = "Complete the prerequisite quest, switch to another timeline, then switch back to Burning Crusade and you will get this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成前置任务后，切换到另一条时间线，再切回“燃烧的远征”，你就会获得此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AUTOMATICALLY_OFFERED_TO_HORDE_PLAYERS_DESCRIPTION = createLocalizationString({
	readable = "This quest is automatically offered to Horde players upon reaching level 30.",
	constant = "THIS_QUEST_IS_AUTOMATICALLY_OFFERED_TO_HORDE_PLAYERS_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is automatically offered to Horde players upon reaching level 30.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "部落玩家达到30级时会自动获得此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_34321_DESCRIPTION = createLocalizationString({
	readable = "This questline begins with the quest 'Barbaric Battlements', which requires Classic Bla...",
	constant = "THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_34321_DESCRIPTION",
	export = true,
	text = {
		en = "This questline begins with the quest 'Barbaric Battlements', which requires Classic Blacksmithing skill level 140.\n\nPlans: Solid Iron Maul is a 1-in-stock recipe that can either be bought from Muuran at Ghost Walker Post in Desolace, or the Alliance-only vendor Jannos Ironwill at Refuge Pointe in Arathi Highlands.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此任务线始于任务“野人装甲”，需要经典锻造技能达到140级。\n\n设计图：结实的铁锤是一种每次库存只有1份的配方，可以从凄凉之地鬼行者岗哨的穆兰处购买，也可以从阿拉希高地避难谷地只向联盟出售商品的商人詹诺斯·铁意处购买。",
		-- TODO: tw = "",
	},
});
local THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_58F3E_DESCRIPTION = createLocalizationString({
	readable = "This questline begins with the quest 'Barbaric Battlements', which requires Classic Bla...",
	constant = "THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_58F3E_DESCRIPTION",
	export = true,
	text = {
		en = "This questline begins with the quest 'Barbaric Battlements', which requires Classic Blacksmithing skill level 140.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此任务线始于任务“野人装甲”，需要经典锻造技能达到140级。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AVAILABLE_TO_GOBLINS_UPON_REACHING_DESCRIPTION = createLocalizationString({
	readable = "This quest is available to Goblins upon reaching level 10.",
	constant = "THIS_QUEST_IS_AVAILABLE_TO_GOBLINS_UPON_REACHING_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available to Goblins upon reaching level 10.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "地精达到10级后可接取此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AVAILABLE_TO_GOBLINS_UPON_REACHING_300BF_DESCRIPTION = createLocalizationString({
	readable = "This quest is available to Goblins upon reaching level 20.",
	constant = "THIS_QUEST_IS_AVAILABLE_TO_GOBLINS_UPON_REACHING_300BF_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available to Goblins upon reaching level 20.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "地精达到20级后可接取此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AVAILABLE_TO_ORCS_UPON_REACHING_DESCRIPTION = createLocalizationString({
	readable = "This quest is available to Orcs upon reaching level 10.",
	constant = "THIS_QUEST_IS_AVAILABLE_TO_ORCS_UPON_REACHING_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available to Orcs upon reaching level 10.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "兽人达到10级后可接取此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AVAILABLE_TO_ORCS_UPON_REACHING_14835_DESCRIPTION = createLocalizationString({
	readable = "This quest is available to Orcs upon reaching level 20.",
	constant = "THIS_QUEST_IS_AVAILABLE_TO_ORCS_UPON_REACHING_14835_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available to Orcs upon reaching level 20.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "兽人达到20级后可接取此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AVAILABLE_TO_PANDAREN_UPON_REACHING_DESCRIPTION = createLocalizationString({
	readable = "This quest is available to Pandaren upon reaching level 10.",
	constant = "THIS_QUEST_IS_AVAILABLE_TO_PANDAREN_UPON_REACHING_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available to Pandaren upon reaching level 10.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "熊猫人达到10级后可接取此任务。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_AVAILABLE_TO_PANDAREN_UPON_REACHING_99290_DESCRIPTION = createLocalizationString({
	readable = "This quest is available to Pandaren upon reaching level 20.",
	constant = "THIS_QUEST_IS_AVAILABLE_TO_PANDAREN_UPON_REACHING_99290_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is available to Pandaren upon reaching level 20.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "熊猫人达到20级后可接取此任务。",
		-- TODO: tw = "",
	},
});
local THE_PAMPHLET_THAT_STARTS_THIS_QUEST_IS_SENT_7CFA0_DESCRIPTION = createLocalizationString({
	readable = "The pamphlet that starts this quest is sent to Orcs in their Mailbox upon reaching the...",
	constant = "THE_PAMPHLET_THAT_STARTS_THIS_QUEST_IS_SENT_7CFA0_DESCRIPTION",
	export = true,
	text = {
		en = "The pamphlet that starts this quest is sent to Orcs in their Mailbox upon reaching the specified level.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "兽人达到指定等级后，用于开启此任务的小册子会发送到他们的邮箱。",
		-- TODO: tw = "",
	},
});
local PROBABLY_UNDEAD_NEED_TO_COMPLETE_THE_HIDDEN_NEED_DESCRIPTION = createLocalizationString({
	readable = "Probably, Undead need to complete The Hidden Need and I Am Forsaken, while non-Undead o...",
	constant = "PROBABLY_UNDEAD_NEED_TO_COMPLETE_THE_HIDDEN_NEED_DESCRIPTION",
	export = true,
	text = {
		en = "Probably, Undead need to complete The Hidden Need and I Am Forsaken, while non-Undead only need to complete Most Loyal. Undead are offered this quest in Undercity, while non-Undead are offered this quest in Orgrimmar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "被遗忘者大概需要完成任务“隐藏的需求”和“我是被遗忘者”，而非被遗忘者只需完成任务“无比忠诚”。被遗忘者会在幽暗城接到此任务，而非被遗忘者会在奥格瑞玛接到此任务。",
		-- TODO: tw = "",
	},
});
local SAURFANG_WILL_NOT_GIVE_YOU_ANY_QUESTS_AFTER_DESCRIPTION = createLocalizationString({
	readable = "Saurfang will not give you any quests after turning in 'Warchief's Command: Twilight Hi...",
	constant = "SAURFANG_WILL_NOT_GIVE_YOU_ANY_QUESTS_AFTER_DESCRIPTION",
	export = true,
	text = {
		en = "Saurfang will not give you any quests after turning in 'Warchief's Command: Twilight Highlands!'. You can get the proper beginning of the Twilight Highland intro questline from Eitrigg in the same room, with the quest 'Machines of War'.\n\nThe same applies for the quest 'Saurfang Will be Pleased', where the continuation yet again is obtained from Eitrigg with the quest 'Traitor's Bait'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在交还任务“大酋长的命令：暮光高地！”后，萨鲁法尔不会再给你任何任务。你可以在同一个房间里从伊崔格处接到任务“战争机器”，从而正确开启暮光高地序章任务线。\n\n任务“萨鲁法尔会很满意”也是如此，其后续同样需要从伊崔格处接取任务“叛徒的诱饵”。",
		-- TODO: tw = "",
	},
});
local COMPLETE_THE_PREREQUISITE_QUEST_SWITCH_TO_ANOTHER_TIMELINE_F5965_DESCRIPTION = createLocalizationString({
	readable = "Complete the prerequisite quest, switch to another timeline, then switch back to Wrath...",
	constant = "COMPLETE_THE_PREREQUISITE_QUEST_SWITCH_TO_ANOTHER_TIMELINE_F5965_DESCRIPTION",
	export = true,
	text = {
		en = "Complete the prerequisite quest, switch to another timeline, then switch back to Wrath of the Lich King and you will get this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成前置任务后，切换到另一条时间线，再切回“巫妖王之怒”，你就会获得此任务。",
		-- TODO: tw = "",
	},
});
local THIS_NPC_IS_ONLY_VISIBLE_IF_YOU_HAVE_DESCRIPTION = createLocalizationString({
	readable = "This NPC is only visible if you have not yet unlocked the allied race Highmountain Tauren.",
	constant = "THIS_NPC_IS_ONLY_VISIBLE_IF_YOU_HAVE_DESCRIPTION",
	export = true,
	text = {
		en = "This NPC is only visible if you have not yet unlocked the allied race Highmountain Tauren.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "仅当尚未解锁同盟种族至高岭牛头人时，此非玩家角色才可见。",
		-- TODO: tw = "",
	},
});

local JEWELCRAFTING_AWARD_GROUPS = {
	currency(361),	-- Illustrious Jewelcrafter's Token
};
local PVP_MOUNT_COST = {
	-- #if AFTER 7.0.3.22248
	{ "i", 137642, 15 },	-- Mark of Honor
	-- #elseif AFTER 4.0
	{ "c", 1901, 2000 },	-- 2000 Honor Points
	-- #elseif AFTER WRATH
	{ "c", 1901, 16650 },	-- 16650 Honor Points
	-- #else
	{ "i", 20560, 30 },	-- Alterac Valley Mark of Honor
	{ "i", 20559, 30 },	-- Arathi Basin Mark of Honor
	{ "i", 20558, 30 },	-- Warsong Gulch Mark of Honor
	-- #endif
};

maproot(KALIMDOR, ORGRIMMAR, {
	lore = "Named in honor of the legendary Orgrim Doomhammer, Orgrimmar was founded as the capital city of the orcs' new homeland. Built within a huge, winding canyon in the harsh land of Durotar, Orgrimmar stands as one of the mightiest warrior cities in the world. Behind Orgrimmar's immense walls, elderly shaman pass their knowledge on to the Horde's newest generation of leaders, while warriors spar in the gladiatorial arena, honing their skills in preparation for the trials that await them in this dangerous land.",
	-- #if BEFORE WRATH
	zoneTextAreaIDs = {
		1637,	-- Orgrimmar
		2917,	-- Hall of Legends
	},
	-- #endif
	icon =
		-- #if CLASSIC_ANNIVERSARY
		135759,	-- Spell_Arcane_TeleportOrgrimmar
		-- #else
		255142,
		-- #endif
	-- #if AFTER CATA
	maps = { 86 },	-- The Drag
	-- #endif
	isRaid = true,
	groups = {
		n(ACHIEVEMENTS, {
			applyclassicphase(CATA_PHASE_ONE, ach(5477, {	-- Fish or Cut Bait: Orgrimmar
				timeline = { ADDED_4_2_0 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
			})),
			applyclassicphase(CATA_PHASE_ONE, ach(5475, {	-- Let's Do Lunch: Orgrimmar
				timeline = { ADDED_4_2_0 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
			})),
			applyclassicphase(TBC_PHASE_ONE, ach(1836, {	-- Old Crafty
				provider = { "i", 34486 },	-- Old Crafty
				requireSkill = FISHING,
			})),
		}),
		battlepets({
			sym = {{"select","speciesID",
				467,	-- Dung Beetle (PET!)
				471,	-- Robo-Chick (PET!)
				466,	-- Spiny Lizard (PET!)
				420,	-- Toad (PET!)
				418,	-- Water Snake (PET!)
			}},
		}),
		explorationHeader({
			visit_exploration(5170,{coord={48.8,83.3,ORGRIMMAR}}),	-- Valley of Strength
		}),
		n(FACTIONS, {
			faction(FACTION_BILGEWATER_CARTEL, {	-- Bilgewater Cartel
				provider = { "i", 64884 },	-- Bilgewater Cartel Tabard
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
			}),
			faction(FACTION_DARKSPEAR_TROLLS, {	-- Darkspear Trolls
				-- #if AFTER CATA
				provider = { "i", 45582 },	-- Darkspear Tabard
				-- #else
				icon = 236456,
				-- #endif
				OnTooltip = [[_.OnTooltipDB.RuneclothTurnIns]],
				races = HORDE_ONLY,
			}),
			faction(FACTION_HUOJIN_PANDAREN, {	-- Huojin Pandaren
				provider = { "i", 83080 },	-- Huojin Tabard
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
			}),
			faction(FACTION_ORGRIMMAR, {
				-- #if AFTER CATA
				provider = { "i", 45581 },	-- Orgrimmar Tabard
				-- #else
				icon =
					-- #if CLASSIC_ANNIVERSARY
					134170,	-- INV_Misc_Head_Orc_01
					-- #else
					236452,
					-- #endif
				-- #endif
				OnTooltip = [[_.OnTooltipDB.RuneclothTurnIns]],
				races = HORDE_ONLY,
			}),
		}),
		n(FLIGHT_PATHS, {
			fp(23, {	-- Orgrimmar, Durotar
				cr = 3310,	-- Doras <Wind Rider Master>
				coords = {
					-- #if AFTER CATA
					{ 49.4, 59.2, ORGRIMMAR },
					-- #else
					{ 45.2, 63.8, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
			}),
		}),
		petbattles({
			n(63626, {	-- Varzok <Battle Pet Tamer>
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
					-- #if BEFORE 9.0.3
					description = PROVIDES_THE_HORDE_BATTLE_PET_QUESTLINE_THE_QUESTS_DESCRIPTION,
					-- #else
					description = PROVIDES_THE_HORDE_BATTLE_PET_QUESTLINE_THE_QUESTS_AD6CC_DESCRIPTION,
					-- #endif
				races = HORDE_ONLY,
				groups = {
					-- #if ANYCLASSIC
					r(119467),	-- Battle Pet Training
					-- #else
					spell(119467),	-- Battle Pet Training
					-- #endif
				}
			}),
			q(31967, {	-- Battle Pet Tamers: Cataclysm (H)
				sourceQuest = 31983,	-- A Brief Reprieve (H)
				-- altQuests = { 31966 },
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				maps = { MOUNT_HYJAL, DEEPHOLM, TWILIGHT_HIGHLANDS },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Defeat Brok
						provider = { "n", 66819 },	-- Brok <Master Pet Tamer>
						coord = { 61.4, 32.8, MOUNT_HYJAL },
					}),
					objective(2, {	-- Defeat Bordin Steadyfist
						provider = { "n", 66815 },	-- Bordin Steadyfist <Master Pet Tamer>
						coord = { 49.8, 57.0, DEEPHOLM },
					}),
					objective(3, {	-- Defeat Goz Banefury
						provider = { "n", 66822 },	-- Goz Banefury <Master Pet Tamer>
						coord = { 56.6, 56.8, TWILIGHT_HIGHLANDS },
					}),
					i(89125),	-- Sack of Pet Supplies
				},
			}),
			q(31903, {	-- Battle Pet Tamers: Eastern Kingdoms (H)
				sourceQuest = 31918,	-- A Tamer's Homecoming (H)
				-- altQuests = { 31902 },	-- Battle Pet Tamers: Eastern Kingdoms (Alliance version, since only one can be completed per account and Blizz doesn't check it off, apparently)
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Defeat David Kosse
						provider = { "n", 66478 },	-- David Kosse <Master Pet Tamer>
						coord = { 62.8, 54.6, THE_HINTERLANDS },
					}),
					objective(2, {	-- Defeat Deiza Plaguehorn
						provider = { "n", 66512 },	-- Deiza Plaguehorn <Master Pet Tamer>
						coord = { 67.0, 52.4, EASTERN_PLAGUELANDS },
					}),
					objective(3, {	-- Defeat Kortas Darkhammer
						provider = { "n", 66515 },	-- Kortas Darkhammer <Master Pet Tamer>
						coord = { 35.4, 27.8, SEARING_GORGE },
					}),
					objective(4, {	-- Defeat Everessa
						provider = { "n", 66518 },	-- Everessa <Master Pet Tamer>
						coord = { 76.6, 41.6, SWAMP_OF_SORROWS },
					}),
					objective(5, {	-- Defeat Durin Darkhammer
						provider = { "n", 66520 },	-- Durin Darkhammer <Master Pet Tamer>
						coord = { 25.6, 47.6, BURNING_STEPPES },
					}),
					i(89125),	-- Sack of Pet Supplies
				},
			}),
			q(31891, {	-- Battle Pet Tamers: Kalimdor (H)
				sourceQuest = 31918,	-- A Tamer's Homecoming (H)
				-- altQuests = { 31889 },
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				maps = { FERALAS, DUSTWALLOW_MARSH, THOUSAND_NEEDLES, FELWOOD, MOONGLADE },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Defeat Traitor Gluk
						provider = { "n", 66352 },	-- Traitor Gluk <Master Pet Tamer>
						coord = { 59.6, 49.6, FERALAS },
					}),
					objective(2, {	-- Defeat Grazzle the Great
						provider = { "n", 66436 },	-- Grazzle the Great <Master Pet Tamer>
						coord = { 53.8, 74.8, DUSTWALLOW_MARSH },
					}),
					objective(3, {	-- Defeat Kela Grimtotem
						provider = { "n", 66452 },	-- Kela Grimtotem <Master Pet Tamer>
						coord = { 31.8, 32.8, THOUSAND_NEEDLES },
					}),
					objective(4, {	-- Defeat Zoltan
						provider = { "n", 66442 },	-- Zoltan <Master Pet Tamer>
						coord = { 40.0, 56.6, FELWOOD },
					}),
					objective(5, {	-- Defeat Elena Flutterfly
						provider = { "n", 66412 },	-- Elena Flutterfly <Master Pet Tamer>
						coord = { 46.0, 60.6, MOONGLADE },
					}),
					i(89125),	-- Sack of Pet Supplies
				},
			}),
			q(31929, {	-- Battle Pet Tamers: Northrend (H)
				sourceQuest = 31982,	-- Exceeding Expectations (H)
				-- altQuests = { 31927 },
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				maps = { HOWLING_FJORD, CRYSTALSONG_FOREST, DRAGONBLIGHT, ZULDRAK },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Defeat Beegle Blastfuse
						provider = { "n", 66635 },	-- Beegle Blastfuse <Master Pet Tamer>
						coord = { 28.6, 33.8, HOWLING_FJORD },
					}),
					objective(2, {	-- Defeat Nearly Headless Jacob
						provider = { "n", 66636 },	-- Nearly Headless Jacob <Master Pet Tamer>
						coord = { 50.2, 59.0, CRYSTALSONG_FOREST },
					}),
					objective(3, {	-- Defeat Okrut Dragonwaste
						provider = { "n", 66638 },	-- Okrut Dragonwaste <Master Pet Tamer>
						coord = { 59.0, 77.0, DRAGONBLIGHT },
					}),
					objective(4, {	-- Defeat Gutretch
						provider = { "n", 66639 },	-- Gutretch <Master Pet Tamer>
						coord = { 13.2, 66.8, ZULDRAK },
					}),
					i(89125),	-- Sack of Pet Supplies
				},
			}),
			q(31921, {	-- Battle Pet Tamers: Outland (H)
				sourceQuests = {
					31977,	-- The Returning Champion (H)
					31980,	-- The Returning Champion (H)
				},
				-- altQuests = { 31919 },
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				maps = { HELLFIRE_PENINSULA, ZANGARMARSH, NAGRAND, SHATTRATH_CITY },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Defeat Nicki Tinytech
						provider = { "n", 66550 },	-- Nicki Tinytech <Master Pet Tamer>
						coord = { 64.4, 49.2, HELLFIRE_PENINSULA },
					}),
					objective(2, {	-- Defeat Ras'an
						provider = { "n", 66551 },	-- Ras'an <Master Pet Tamer>
						coord = { 17.2, 50.6, ZANGARMARSH },
					}),
					objective(3, {	-- Defeat Narrok
						provider = { "n", 66552 },	-- Narrok <Master Pet Tamer>
						coord = { 61.0, 49.4, NAGRAND },
					}),
					objective(4, {	-- Defeat Morulu The Elder
						provider = { "n", 66553 },	-- Morulu The Elder <Master Pet Tamer>
						coord = { 59.0, 70.0, SHATTRATH_CITY },
					}),
					i(89125),	-- Sack of Pet Supplies
				},
			}),
			q(31952, {	-- Battle Pet Tamers: Pandaria (H)
				sourceQuest = 31986,	-- The Triumphant Return (H)
				-- altQuests = { 31930 },
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				maps = { THE_JADE_FOREST, VALLEY_OF_THE_FOUR_WINDS, KRASARANG_WILDS, KUN_LAI_SUMMIT, TOWNLONG_STEPPES, DREAD_WASTES },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Defeat Hyuna of the Shrines
						provider = { "n", 66730 },	-- Hyuna of the Shrines <Grand Master Pet Tamer>
						coord = { 48.0, 54.0, THE_JADE_FOREST },
					}),
					objective(2, {	-- Defeat Farmer Nishi
						provider = { "n", 66734 },	-- Farmer Nishi <Grand Master Pet Tamer>
						coord = { 46.0, 43.6, VALLEY_OF_THE_FOUR_WINDS },
					}),
					objective(3, {	-- Defeat Mo'ruk
						provider = { "n", 66733 },	-- Mo'ruk <Grand Master Pet Tamer>
						coord = { 65.0, 42.6, KRASARANG_WILDS },
					}),
					objective(4, {	-- Defeat Courageous Yon
						provider = { "n", 66738 },	-- Courageous Yon <Grand Master Pet Tamer>
						coord = { 35.8, 73.6, KUN_LAI_SUMMIT },
					}),
					objective(5, {	-- Defeat Seeker Zusshi
						provider = { "n", 66918 },	-- Seeker Zusshi <Grand Master Pet Tamer>
						coord = { 36.2, 52.2, TOWNLONG_STEPPES },
					}),
					objective(6, {	-- Defeat Wastewalker Shu
						provider = { "n", 66739 },	-- Wastewalker Shu <Grand Master Pet Tamer>
						coord = { 55.0, 37.6, DREAD_WASTES },
					}),
					i(89125),	-- Sack of Pet Supplies
				},
			}),
			q(31587, {	-- Got one! (Matty)
				sourceQuest = 31828,	-- Level Up!
				qg = 63086,	-- Matty
				coord = { 36.8, 77.4, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
			}),
			q(31590, {	-- Got one! (Varzok)
				sourceQuest = 31827,	-- Level Up!
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
			}),
			q(31585, {	-- Learning the Ropes (Matty)
				qg = 63086,	-- Matty
				coord = { 36.8, 77.4, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
			}),
			q(31588, {	-- Learning the Ropes (Varzok)
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
			}),
			q(31828, {	-- Level Up! (Matty)
				sourceQuest = 31586,	-- On The Mend
				qg = 63086,	-- Matty
				coord = { 36.8, 77.4, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
			}),
			q(31827, {	-- Level Up! (Varzok)
				sourceQuest = 31589,	-- On The Mend
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
			}),
			q(31586, {	-- On The Mend (Matty)
				sourceQuest = 31585,	-- Learning the Ropes
				qg = 63086,	-- Matty
				coord = { 36.8, 77.4, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Battle Pets Healed
						provider = { "n", 45789 },	-- Bezzil <Stable Master>
						coord = { 40.8, 80.6, ORGRIMMAR },
					}),
				},
			}),
			q(31589, {	-- On The Mend (Varzok)
				sourceQuest = 31588,	-- Learning the Ropes
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Battle Pets Healed
						provider = { "n", 47764 },	-- Murog <Stable Master>
						coord = { 62.6, 35.6, ORGRIMMAR },
					}),
				},
			}),
			-- Infamous Breadcrumbs, these are offered at the end of the training quests in each of the starter zones. Can't find any info on which one is appropriate to which map, so this is going to need to be something figured out on an entirely new account that has done none of the pet battle quests
			q(32009, {	-- Varzok
				description = [[~L.CFFFF0000DO_NOT_UNDER_ANY_CIRCUMSTANCES_ABANDON_THIS_QUEST_DESCRIPTION]],
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lockCriteria = {1,"questID",32008},	-- Audrey Burnhep (Will be marked completed if any Audrey Burnhep quest is completed)
				DisablePartySync = true,
			}),
			q(31882, {	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lockCriteria = {1,"questID",32008},	-- Audrey Burnhep (Will be marked completed if any Audrey Burnhep quest is completed)
				DisablePartySync = true,
			}),
			q(31883, {	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lockCriteria = {1,"questID",32008},	-- Audrey Burnhep (Will be marked completed if any Audrey Burnhep quest is completed)
				DisablePartySync = true,
			}),
			q(31884, {	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lockCriteria = {1,"questID",32008},	-- Audrey Burnhep (Will be marked completed if any Audrey Burnhep quest is completed)
				DisablePartySync = true,
			}),
			q(31885, {	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lockCriteria = {1,"questID",32008},	-- Audrey Burnhep (Will be marked completed if any Audrey Burnhep quest is completed)
				DisablePartySync = true,
			}),
			q(31812, {	-- Zunta, The Pet Tamer
				sourceQuests = { 32009, 31882, 31883, 31884, 31885 },	-- Varzok (all breadcrumbs)
				qg = 63626,	-- Varzok
				coord = { 52.6, 59.3, ORGRIMMAR },
				timeline = { ADDED_5_0_4 },
				maps = { DUROTAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Defeat Zunta
						provider = { "n", 66126 },	-- Zunta
						coord = { 43.9, 28.9, DUROTAR },
					}),
					i(89125),	-- Sack of Pet Supplies
				},
			}),
		}),
		n(PROFESSIONS, {
			prof(ALCHEMY, {
				n(3347, {	-- Yelmak <Alchemy Trainer>
					coord = {
						-- #if AFTER CATA
						55.6, 46.6, ORGRIMMAR,
						-- #else
						56.4, 33.2, ORGRIMMAR,
						-- #endif
					},
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_ALCHEMY,
				}),
			}),
			prof(BLACKSMITHING, {
				n(11178, {	-- Borgosh Corebender <Weaponsmith>
					coord = { 79.6, 23.6, ORGRIMMAR },
					races = HORDE_ONLY,
					groups = CLASSIC_WEAPONSMITHING,
				}),
				n(11177, {	-- Okothos Ironrager <Armorsmith>
					coord = { 79.8, 23.8, ORGRIMMAR },
					races = HORDE_ONLY,
					groups = CLASSIC_ARMORSMITHING,
				}),
				n(3355, {	-- Saru Steelfury <Blacksmithing Trainer>
					coord = {
						-- #if AFTER CATA
						76.4, 34.4, ORGRIMMAR,
						-- #else
						82.2, 23.0, ORGRIMMAR,
						-- #endif
					},
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_BLACKSMITHING,
				}),
			}),
			prof(COOKING, {
				n(3399, {	-- Zamja <Cooking Trainer>
					coord = { 32.2, 69.6, ORGRIMMAR },
					timeline = { ADDED_1_11_1 },
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_COOKING,
				}),
			}),
			prof(ENCHANTING, {
				n(3345, {	-- Godan <Enchanting Trainer>
					coord = { 53.4, 49.4, ORGRIMMAR },
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_ENCHANTING,
				}),
			}),
			prof(ENGINEERING, {
				n(11017, {	-- Roxxik <Engineering Trainer>
					coord = { 56.8, 56.4, ORGRIMMAR },
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_ENGINEERING,
				}),
			}),
			prof(FIRST_AID, {
				n(3373, {	-- Arnok <First Aid Trainer>
					coord = { 34.0, 84.4, ORGRIMMAR },
					timeline = { REMOVED_4_0_3 },
					races = HORDE_ONLY,
					groups = CLASSIC_FIRST_AID,
				}),
				n(45540, {	-- Krenk Choplimb <Bandage Trainer>
					coord = { 37.6, 87.2, ORGRIMMAR },
					timeline = { ADDED_4_0_3, REMOVED_7_3_5 },
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_FIRST_AID
				}),
				n(133109, {	-- Mender Jessara <Bandage Trainer>
					coord = { 38.2, 86.6, ORGRIMMAR },
					timeline = { ADDED_7_3_5 },
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_FIRST_AID,
				}),
			}),
			prof(FISHING, {
				n(3332, {	-- Lumak <Fishing Trainer>
					coord = {
						-- #if AFTER CATA
						66.6, 41.6, ORGRIMMAR,
						-- #else
						69.8, 29.6, ORGRIMMAR,
						-- #endif
					},
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_FISHING,
				}),
				i(34864, {	-- Baby Crocolisk
					timeline = { ADDED_2_4_0 },
				}),
				i(34486, {	-- Old Crafty
						-- #if BEFORE WRATH
						description = [[~L.KEEP_THIS_IN_YOUR_BANK_UNTIL_ACHIEVEMENTS_ARE_DESCRIPTION]],
						-- #elseif BEFORE LEGION
						description = [[~L.KEEP_THIS_IN_YOUR_BANK_UNTIL_TRANSMOG_IS_DESCRIPTION]],
						-- #elseif AFTER TWW
						description = [[~L.KEEP_THIS_IN_YOUR_BANK_UNTIL_THE_APPEARANCE_DESCRIPTION]],
						-- #else
						description = nil,
						-- #endif
					timeline = { ADDED_2_3_0 },
					-- #if AFTER TWW
					collectible = false,	-- remove when Blizzard fix fish collection
					-- #endif
				}),
			}),
			prof(HERBALISM, {
				n(3404, {	-- Jandi <Herbalism Trainer>
					coords = {
						-- #if AFTER CATA
						{ 34.6, 63.2, ORGRIMMAR },
						-- #else
						{ 55.6, 39.6, ORGRIMMAR },
						-- #endif
					},
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_HERBALISM,
				}),
			}),
			-- #if AFTER WRATH
			prof(INSCRIPTION, {
				n(30706, {	-- Jo'mah <Inscription Trainer>
					coord = { 35.6, 69.2, ORGRIMMAR },
					races = HORDE_ONLY,
					timeline = { ADDED_3_0_2 },
					groups = CLASSIC_WRATH_CATA_INSCRIPTION,
				}),
			}),
			-- #endif
			-- #if AFTER CATA
			prof(JEWELCRAFTING, {
				n(46675, {	-- Lugrah <Jewelcrafting Trainer>
					coord = { 72.5, 34.3, ORGRIMMAR },
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					groups = appendGroups(CLASSIC_CATA_JEWELCRAFTING,
						-- #if BEFORE BFA
						TBC_JEWELCRAFTING,
						WRATH_JEWELCRAFTING,
						MOP_JEWELCRAFTING
						-- #else
							{}
						-- #endif
					),
				}),
				n(50482, {	-- Marith Lazuria <Jewelcrafting Supplies>
					coord = { 72.4, 34.6, ORGRIMMAR },
					timeline = { ADDED_4_0_3 },
					races = HORDE_ONLY,
					groups = COMMON_CATACLYSM_JEWELCRAFTING_RECIPES,
				}),
				applyclassicphase(CATA_PHASE_HOUR_OF_TWILIGHT, n(57922, {	-- Taryssa Lazuria <Jewelcrafting Supplies>
					coord = { 72.4, 34.6, ORGRIMMAR },
					timeline = { ADDED_4_3_0 },
					races = HORDE_ONLY,
					groups = appendGroups(COMMON_CATACLYSM_EPIC_JEWELCRAFTING_RECIPES, {
						i(71949, {	-- Tome of Burning Jewels
							cost = { { "c", 361, 4 } },	-- 4x Illustrious Jewelcrafter's Token
							filterID = CONSUMABLES,
							sym = {
								{"select","npcID",57922},{"pop"},	-- this NPC
								{"not","itemID",71949},				-- not this item
								{"isnt","currencyID"},	-- no currencies
							},
						}),
					}),
				})),
			}),
			-- #endif
			prof(LEATHERWORKING, {
				n(3365, {	-- Karolek <Leatherworking Trainer>
					coords = {
						-- #if BEFORE CATA
						{ 62.8, 44.6, ORGRIMMAR },
						-- #else
						{ 60.8, 54.8, ORGRIMMAR },
						-- #endif
					},
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_LEGION_LEATHERWORKING,
				}),
			}),
			prof(MINING, {
				n(3357, {	-- Makaru <Mining Trainer>
					coords = {
						-- #if AFTER CATA
						{ 72.4, 35.6, ORGRIMMAR },
						-- #else
						{ 73.0, 27.0, ORGRIMMAR },
						-- #endif
					},
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_MINING,
				}),
			}),
			prof(POISONS, {
				n(3328, {	-- Ormok <Rogue Trainer>
					coord = {
						-- #if AFTER CATA
						32.2, 65.4, ORGRIMMAR,
						-- #else
						44.0, 54.6, ORGRIMMAR,
						-- #endif
					},
					races = HORDE_ONLY,
					groups = appendGroups(CLASSIC_POISONS,
						-- #if AFTER TBC
						TBC_POISONS
						-- #else
						{}
						-- #endif
					),
				}),
			}),
			prof(SKINNING, {
				n(7088, {	-- Thuwd <Skinning Trainer>
					coords = {
						-- #if AFTER CATA
						{ 61.0, 54.6, ORGRIMMAR },
						-- #else
						{ 63.2, 45.2, ORGRIMMAR },
						-- #endif
					},
					races = HORDE_ONLY,
					groups = CLASSIC_CATA_SKINNING,
				}),
			}),
			prof(TAILORING, {
				-- #if AFTER BFA
				n(133109, {	-- Mender Jessara <Bandage Trainer>
					coord = { 38.2, 86.6, ORGRIMMAR },
					timeline = { ADDED_7_3_5 },
					races = HORDE_ONLY,
					groups = RETAIL_BANDAGE_TRAINER,
				}),
				-- #endif
				n(3363, {	-- Magar <Tailoring Trainer>
					coords = {
						-- #if AFTER CATA
						{ 60.6, 59.0, ORGRIMMAR },
						-- #else
						{ 63.6, 50.0, ORGRIMMAR },
						-- #endif
					},
					races = HORDE_ONLY,
					groups = appendGroups(CLASSIC_TAILORING,
						-- #if AFTER CATA
						CATA_TAILORING
						-- #else
						{}
						-- #endif
					),
				}),
			}),
		}),
		n(QUESTS, {
			q(7831, {	-- A Donation of Mageweave
				qg = 14726,	-- Rashona Straglash <Horde Cloth Quartermaster>
				coord = { 63.4, 51.0, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/60 Mageweave Cloth
						cost = {{ "i", 4338, 60 }},	-- 60x Mageweave Cloth
					}),
				},
			}),
			q(7835, {	-- A Donation of Mageweave
				qg = 14727,	-- Vehena <Horde Cloth Quartermaster>
				coord = { 37.8, 87.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/60 Mageweave Cloth
						cost = {{ "i", 4338, 60 }},	-- 60x Mageweave Cloth
					}),
				},
			}),
			q(7824, {	-- A Donation of Runecloth
				qg = 14726,	-- Rashona Straglash <Horde Cloth Quartermaster>
				coord = { 63.4, 51.0, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/60 Runecloth
						cost = {{ "i", 14047, 60 }},	-- 60x Runecloth
					}),
				},
			}),
			q(7836, {	-- A Donation of Runecloth
				qg = 14727,	-- Vehena <Horde Cloth Quartermaster>
				coord = { 37.8, 87.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/60 Runecloth
						cost = {{ "i", 14047, 60 }},	-- 60x Runecloth
					}),
				},
			}),
			q(7827, {	-- A Donation of Silk
				qg = 14726,	-- Rashona Straglash <Horde Cloth Quartermaster>
				coord = { 63.4, 51.0, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/60 Silk Cloth
						cost = {{ "i", 4306, 60 }},	-- 60x Silk Cloth
					}),
				},
			}),
			q(7834, {	-- A Donation of Silk
				qg = 14727,	-- Vehena <Horde Cloth Quartermaster>
				coord = { 37.8, 87.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 26,
				groups = {
					objective(1, {	-- 0/60 Silk Cloth
						cost = {{ "i", 4306, 60 }},	-- 60x Silk Cloth
					}),
				},
			}),
			q(7826, {	-- A Donation of Wool
				qg = 14726,	-- Rashona Straglash <Horde Cloth Quartermaster>
				coord = { 63.4, 51.0, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/60 Wool Cloth
						cost = {{ "i", 2592, 60 }},	-- 60x Wool Cloth
					}),
				},
			}),
			q(7833, {	-- A Donation of Wool
				qg = 14727,	-- Vehena <Horde Cloth Quartermaster>
				coord = { 37.8, 87.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 12,
				groups = {
					objective(1, {	-- 0/60 Wool Cloth
						cost = {{ "i", 2592, 60 }},	-- 60x Wool Cloth
					}),
				},
			}),
			q(7341, {	-- A Fair Trade
				qg = 14182,	-- Bounty Hunter Kolark
				coord = { 74.4, 26.4, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 52,
				groups = {
					-- #if BEFORE 4.0.1
					objective(1, {	-- 0/200 Thorium Shells
						cost = {{ "i", 15997, 200 }},	-- 200x Thorium Shells
					}),
					i(18042),	-- Thorium Headed Arrow
					-- #endif
				},
			}),
			q(26588, {	-- A Furious Catch
				qg = 43239,	-- Razgar
				coord = { 65.7, 41.1, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Giant Furious Pike
						provider = { "i", 58951 },	-- Giant Furious Pike
					}),
					i(67414),	-- Bag of Shiny Things
				},
			}),
			q(26572, {	-- A Golden Opportunity
				qg = 43239,	-- Razgar
				coord = { 65.7, 41.1, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				qi = 58955,	-- Razgar's Fillet Knife (PQI!)
				groups = {
					objective(1, {	-- 0/3 Golden Stonefish
						provider = { "i", 58960 },	-- Golden Stonefish
						coord = { 41.0, 24.2, DUROTAR },
						cr = 43331,	-- Golden Stonefish
					}),
					objective(2, {	-- 0/1 Drowned Thunder Lizard Tail
						provider = { "i", 58958 },	-- Drowned Thunder Lizard Tail
					}),
					i(67414),	-- Bag of Shiny Things
				},
			}),
			q(62265, {	-- A New Adventure Awaits
				description = [[~L.THIS_QUEST_IS_AUTOMATICALLY_OFFERED_UPON_REACHING_THE_DESCRIPTION]],
				timeline = { CREATED_9_0_2, ADDED_10_0_2 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "lvl", 61 },	-- either level or some HQT probably locks this... good luck
				groups = {
					objective(1, {	-- 0/1 Return to Orgrimmar
						provider = { "i", 183188 },	-- Chromie's Scroll
					}),
				},
			}),
			warchiefscommand(q(28790, {	-- A Personal Summons (Vashj'ir Starter Quest)
				qg = 45244,	-- Farseer Krogar
				coord = { 50.4, 38.2, ORGRIMMAR },
				timeline = { ADDED_4_0_1, REMOVED_8_3_0 },
				isBreadcrumb = true,
				lvl = lvlsquish(80, 80, 30),
			})),
			q(25160, {	-- A Present for Lila
				qg = 50482,	-- Marith Lazuria
				coord = { 72.4, 34.6, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = JEWELCRAFTING,
				races = HORDE_ONLY,
				isDaily = true,
				groups = appendGroups(JEWELCRAFTING_AWARD_GROUPS, {
					objective(2, {	-- 0/3 Timeless Nightstone
						provider = { "i", 52098 },	-- Timeless Nightstone
					}),
				}),
			}),
			q(50341, {	-- A Recent Discovery
				sourceQuest = 49977,	-- Summons to Orgrimmar
				qg = 132254,	-- Nathanos Blightcaller
				coord = { 49.8, 75.6, ORGRIMMAR },
				timeline = { ADDED_7_3_5, REMOVED_8_0_1 },
				races = HORDE_ONLY,
			}),
			q(26557, {	-- A Staggering Effort
				qg = 43239,	-- Razgar
				coord = { 65.7, 41.1, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Sandy Carp
						provider = { "i", 58946 },	-- Sandy Carp
					}),
					objective(2, {	-- 0/1 Stag Eye
						provider = { "i", 58949 },	-- Stag Eye
						crs = {
							35096,	-- Weakened Mosshoof Stag
							99119,	-- Weakened Mosshoof Stag
						},
					}),
					i(67414),	-- Bag of Shiny Things
				},
			}),
			q(7832, {	-- Additional Runecloth [Darkspear Trolls]
				sourceQuest = 7824,	-- A Donation of Runecloth
				qg = 14726,	-- Rashona Straglash <Horde Cloth Quartermaster>
				coord = { 63.4, 51.0, ORGRIMMAR },
				maxReputation = { FACTION_DARKSPEAR_TROLLS, EXALTED },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/20 Runecloth
						cost = {{ "i", 14047, 20 }},	-- 20x Runecloth
					}),
				},
			}),
			q(7837, {	-- Additional Runecloth [Orgrimmar]
				sourceQuest = 7836,	-- A Donation of Runecloth
				qg = 14727,	-- Vehena <Horde Cloth Quartermaster>
				coord = { 37.8, 87.6, ORGRIMMAR },
				maxReputation = { FACTION_ORGRIMMAR, EXALTED },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				repeatable = true,
				lvl = 50,
				groups = {
					objective(1, {	-- 0/20 Runecloth
						cost = {{ "i", 14047, 20 }},	-- 20x Runecloth
					}),
				},
			}),
			q(62568, {	-- Adventurers Wanted: Chromie's Call
				qg = 168431,	-- Warlord Breka Grimaxe
				coord = { 48.3, 71.4, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "lvl", LEVEL_CHROMIETIME_MAX },
				isBreadcrumb = true,
			}),
			q(25264, {	-- Ak'Zeloth
				sourceQuest = 25263,	-- Arnak Fireblade
				qg = 3216,	-- Arnak Fireblade
				coord = { 58.5, 53.6, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
			}),

			q(27277, {	-- An Audience with Ureda
				qgs = {
					3047,	-- Archmage Shymm <Mage Trainer>
					4566,	-- Kaelystia Hatebringer <Mage Trainer>
					16653,	-- Inethven <Mage Trainer>
				},
				coords = {
					{ 22.8, 14.5, THUNDER_BLUFF },	-- Archmage Shymm <Mage Trainer>
					{ 85.0, 14.0, UNDERCITY },	-- Kaelystia Hatebringer <Mage Trainer>
					{ 59.2, 19.7, SILVERMOON_CITY },	-- Inethven <Mage Trainer>
				},
				timeline = { ADDED_4_0_3 },
				classes = { MAGE },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = lvlsquish(20, 20, 8),
			}),
			q(40976, {	-- Audience with the Warchief
				qg = 97296,	-- Archmage Khadgar
				coord = { 52.6, 88.2, ORGRIMMAR },
				timeline = { ADDED_7_0_3 },
				classes = { DEMONHUNTER },
				races = { BLOODELF },
			}),
			q(2751, {	-- Barbaric Battlements
					-- #if AFTER CATA
					description = BECOMES_AVAILABLE_AT_CLASSIC_BLACKSMITHING_SKILL_LEVEL_WHEN_DESCRIPTION,
					-- #else
					description = [[~L.BECOMES_AVAILABLE_AT_BLACKSMITHING_SKILL_LEVEL_WHEN_CHARACTER_DESCRIPTION]],
					-- #endif
				qg = 7790,	-- Orokk Omosh
				coords = {
					-- #if AFTER CATA
					{ 76.2, 37.4, ORGRIMMAR },
					-- #else
					{ 79.4, 22.4, ORGRIMMAR },
					-- #endif
				},
				requireSkill = BLACKSMITHING,
				learnedAt = 140,
				races = HORDE_ONLY,
				lvl = lvlsquish(32, 32, 15),
				groups = {
					objective(1, {	-- 0/2 Patterned Bronze Bracers
						cost = {{ "i", 2868, 2 }},	-- 2x Patterned Bronze Bracers
					}),
					objective(2, {	-- 0/2 Bronze Greatsword
						cost = {{ "i", 7957, 2 }},	-- 2x Bronze Greatsword
					}),
					objective(3, {	-- 0/2 Sharp Claw
						cost = {{ "i", 5635, 2 }},	-- 2x Sharp Claw
					}),
					i(7979, {	-- Plans: Barbaric Iron Breastplate (RECIPE!)
							-- #if AFTER 9.2.5
							description = THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_DESCRIPTION,
							-- #elseif BEFORE 6.0.2
							description = [[~L.THIS_RECIPE_CAN_BE_SOLD_ON_THE_NEUTRAL_DESCRIPTION]],
							-- #else
							description = THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_8A0C7_DESCRIPTION,
							-- #endif
					}),
				},
			}),
			q(51443, {	-- Battle For Azeroth: Mission Statement (BfA version)
				--[[
				-- available to a level 47, pre-9.0 character during patch 9.0
				-- these SQs are no longer required, because the heart of azeroth is not mandatory to start bfa content. you can pick 51443 up immediately
				sourceQuests = {
					-- This quest was not completed for me, but 52428 was completed... maybe it's a breadcrumb technically?
					53031,	-- The Speaker's Imperative
					52428,	-- Infusing the Heart
				},
				]]--
				qgs = {
					121210,	-- Nathanos Blightcaller
					140176,	-- Nathanos Blightcaller
					49750,	-- Warchief's Herald
				},
				coords = {
					{ 58.0, 62.8, ZULDAZAR },	-- Nathanos Blightcaller
					{ 48.9, 91.4, ORGRIMMAR },	-- Nathanos Blightcaller
					{ 49.4, 76.6, ORGRIMMAR },	-- Warchief's Herald
					{ 62.5, 60.8, SILVERMOON_CITY },
				},
				timeline = { ADDED_8_0_1 },
				races = HORDE_ONLY,
			}),
			q(1508, {	-- Blind Cazul
				sourceQuests = {
					1507,	-- Devourer of Souls [Orgrimmar]
					1472,	-- Devourer of Souls [Undercity]
				},
				qg = 5909,	-- Cazul
				coord = { 47.2, 46.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				classes = { WARLOCK },
				races = { ORC, UNDEAD },
				lvl = 20,
			}),
			q(29401, {	-- Blown Away
				qg = 54004,	-- Jaga
				coord = { 48.1, 46.8, ORGRIMMAR },
				timeline = { ADDED_4_2_0 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Windswept Balloon
						providers = {
							{ "i",  71034 },	-- Windswept Balloon
							{ "o", 209058 },	-- Windswept Balloon
						},
					}),
					i(72045),	-- Horde Balloon (PET!)
				},
			}),
			q(4300, {	-- Bone-Bladed Weapons
				qg = 8659,	-- Jes'rimon
				coord = { 55.6, 34.2, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				maps = { UNGORO_CRATER },
				races = HORDE_ONLY,
				lvl = 48,
				groups = {
					objective(1, {	-- 0/1 White Ravasaur Claw
						provider = { "i", 11477 },	-- White Ravasaur Claw
						crs = {
							9683,	-- Lar'korwi Mate
							6505,	-- Ravasaur
							6507,	-- Ravasaur Hunter
							6581,	-- Ravasaur Matriarch
							6506,	-- Ravasaur Runner
							6508,	-- Venomhide Ravasaur
						},
					}),
					i(11862),	-- White Bone Band
					i(11863),	-- White Bone Shredder
					i(11864),	-- White Bone Spear
				},
			}),
			q(2757, {	-- Booty Bay or Bust!
				sourceQuest = 2756,	-- The Old Ways
				qg = 7793,	-- Ox
				qi = 8663,	-- Mithril Insignia
				coord = { 80.4, 23.2, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				requireSkill = BLACKSMITHING,
				learnedAt = 210,
				races = HORDE_ONLY,
				lvl = 40,
			}),
			q(60961, {	-- Burning Crusade: Onward to Adventure in Outland
				description = COMPLETE_THE_PREREQUISITE_QUEST_SWITCH_TO_ANOTHER_TIMELINE_DESCRIPTION,
				sourceQuest = 60123,	-- Burning Crusade: To Outland!
				qg = 167032,	-- Chromie <Emissary of the Bronze Dragonflight>
				coord = { 40.8, 79.9, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "lvl", LEVEL_CHROMIETIME_MAX },
				repeatable = true,
			}),
			q(60123, {	-- Burning Crusade: To Outland!
				qg = 167032,	-- Chromie <Emissary of the Bronze Dragonflight>
				coord = { 40.8, 79.9, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "lvl", LEVEL_CHROMIETIME_MAX },
				isBreadcrumb = true,
			}),
			q(4511, {	-- Calm Before the Storm (2/2)
				sourceQuest = 4509,	-- Calm Before the Storm (1/2)
				qg = 7010,	-- Zilzibin Drumlore
				coord = { 56.4, 46.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 50,
				qi = 11843,	-- Bank Voucher (PQI!)
				groups = {
					i(11870),	-- Oblivion Orb
					i(11871),	-- Snarkshaw Spaulders
					i(11872),	-- Eschewal Greaves
				},
			}),
			q(60887, {	-- Cataclysm: Onward to Adventure in Kalimdor
				qg = 167032,	-- Chromie <Emissary of the Bronze Dragonflight>
				coord = { 40.8, 79.9, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "lvl", LEVEL_CHROMIETIME_MAX },
				repeatable = true,
			}),
			q(26227, {	-- Careful, This Fruit Bites Back
				qg = 42506,	-- Marogg
				coord = { 56.5, 62.5, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/8 Prickly Pear Fruit
						providers = {
							{ "i", 57766 },	-- Prickly Pear Fruit
							{ "o", 203969 },	-- Prickly Pear Fruit
						},
					}),
					COOKING_AWARD,
				},
			}),
			q(26543, {	-- Clammy Hands
				qg = 43239,	-- Razgar
				coord = { 65.7, 41.1, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/10 Monstrous Clam Meat
						providers = {
							{ "i", 58934 },	-- Monstrous Clam Meat
							{ "o", 204360 },	-- Monstrous Clam
						},
					}),
					i(67414),	-- Bag of Shiny Things
				},
			}),
			q(26226, {	-- Crawfish Creole
				qg = 42506,	-- Marogg
				coord = { 56.5, 62.5, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/10 Muddy Crawfish
						provider = { "i", 57765 },	-- Muddy Crawfish
					}),
					COOKING_AWARD,
				},
			}),
			q(1501, {	-- Creature of the Void [Orgrimmar]
				sourceQuest = 1506,	-- Gan'rul's Summons
				altQuests = { 1473 },	-- Creature of the Void [Undercity]
				qg = 5875,	-- Gan'rul Bloodeye
				coord = { 48.2, 45.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				maps = { DUROTAR },
				races = { ORC, TROLL, UNDEAD },
				classes = { WARLOCK },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Tablet of Verga
						providers = {
							{ "i", 6535 },	-- Tablet of Verga
							{ "o", 58595 },	-- Burning Blade Stash
						},
						coord = { 51.6, 9.7, DUROTAR },
					}),
				},
			}),
			q(32468, {	-- Crystal Clarity (H)
				sourceQuest = 32471,	-- Light Camera Action (H)
				qg = 16926,	-- Vivica Starshot
				coord = { 34.5, 70.8, ORGRIMMAR },
				timeline = { ADDED_7_3_5 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "toyID", 122674 },	-- S.E.L.F.I.E. Camera MkII
				groups = {
					objective(1, {	-- 0/1 Pristine Crystal Shard
						provider = { "i", 155832 },	-- Pristine Crystal Shard
						coord = { 12.0, 30.4, NORTHERN_STRANGLETHORN },
						cr = 130598,	-- Crystal Spine Matriarch
					}),
					i(122661, {	-- S.E.L.F.I.E. Lens Upgrade Kit
						timeline = { ADDED_6_1_0 },
						groups = {
							i(122674),	-- S.E.L.F.I.E. Camera MkII
						},
					}),
				},
			}),
			q(2458, {	-- Deep Cover
				sourceQuest = 2460,	-- The Shattered Salute
				qg = 3401,	-- Shenthul
				qi = 8051,	-- Flare Gun
				coord = { 43.0, 53.4, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				classes = { ROGUE },
				races = HORDE_ONLY,
				lvl = 20,
			}),
			q(5646, {	-- Devouring Plague [Orgrimmar]
				altQuests = {
					5679,	-- Devouring Plague [Undercity]
					5644,	-- Devouring Plague [Thunder Bluff]
				},
				qg = 6018,	-- Ur'kyo <Priest Trainer>
				coord = { 35.6, 87.6, ORGRIMMAR },
				timeline = { REMOVED_3_0_2 },
				classes = { PRIEST },
				races = { UNDEAD },
				lvl = 20,
				-- #if BEFORE 3.0.2
				groups = {
					{
						recipeID = 2944,	-- Devouring Plague (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(49855, {	-- Disaster at Mount Hyjal
				sourceQuest = 28805,	-- The Eye of the Storm
				qg = 45244,	-- Farseer Krogar
				coord = { 50.4, 38.2, ORGRIMMAR },
				timeline = { ADDED_7_3_5 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				groups = {
					objective(1, {	-- 0/1 Speak with Cenarion Emissary Blackhoof
						provider = { "n", 15188 },	-- Cenarion Emissary Blackhoof
						coord = { 39.8, 50.6, ORGRIMMAR },
					}),
				},
			}),
			q(13842, {	-- Dread Head Redemption
				sourceQuest = 13841,	-- All Apologies
				qg = 3144,	-- Eitrigg
				coord = { 49.2, 72.3, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Durak Persuaded
						provider = { "n", 44416 },	-- Durak
					}),
					objective(2, {	-- 0/1 Durak slain
						provider = { "n", 44414 },	-- Durak
						coord = { 72.2, 57.6, ASHENVALE },
					}),
					i(56708, {	-- Bow of Ire (old version)
						timeline = { REMOVED_6_0_2 },
					}),
					i(56710, {	-- Unbountied Cloak (Replaced by Durak's Downfall in WoD)
						timeline = { REMOVED_6_0_2 },
					}),
					i(119325, {	-- Bow of Ire
						timeline = { ADDED_6_0_2 },
					}),
					i(119326, {	-- Ring of Pardons
						timeline = { ADDED_6_0_2 },
					}),
					i(119327, {	-- Durak's Downfall
						timeline = { ADDED_6_0_2 },
					}),
				},
			}),
			q(2378, {	-- Find the Shattered Hand
				altQuests = { 2380 },	-- To Orgrimmar!
				qg = 6467,	-- Mennet Carkad
				coord = { 83.2, 69.0, UNDERCITY },
				timeline = { REMOVED_4_0_3 },
				classes = { ROGUE },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 16,
			}),
			q(26804, {	-- Flight to Razor Hill
				sourceQuest = 26803,	-- Missing Reports
				qg = 3310,	-- Doras
				coord = { 49.4, 59.2, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = { GOBLIN },
			}),
			q(27686, {	-- Forged Documents
				description = [[~L.AFTER_CREATING_FORGED_DOCUMENTS_WITH_INSCRIPTION_SEARCH_THE_DESCRIPTION]],
				qs = 63276,	-- Forged Documents (QS!)
				timeline = { ADDED_4_0_3 },
				requireSkill = INSCRIPTION,
				races = HORDE_ONLY,
				isDaily = true,
			}),
			q(25162, {	-- Elemental Goo
				qg = 50482,	-- Marith Lazuria
				coord = { 72.4, 34.4, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = JEWELCRAFTING,
				races = HORDE_ONLY,
				isDaily = true,
				groups = appendGroups(JEWELCRAFTING_AWARD_GROUPS, {
					objective(1, {	-- 0/10 Elemental Goo
						provider = { "i", 52506 },	-- Elemental Goo
					}),
				}),
			}),
			q(26235, {	-- Even Thieves Get Hungry
				qg = 42506,	-- Marogg
				coord = { 56.5, 62.5, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/3 Horde Infantry Rations
						provider = { "i", 57879 },	-- Horde Infantry Rations
						coord = { 58.4, 64.0, ORGRIMMAR },
						cr = 42594,	-- Orgrimmar Thief
					}),
					COOKING_AWARD,
				},
			}),
			q(26220, {	-- Everything Is Better with Bacon
				qg = 42506,	-- Marogg
				coord = { 56.5, 62.5, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = COOKING,
				races = HORDE_ONLY,
				isDaily = true,
				groups = {
					objective(1, {	-- 0/6 Swine Belly
						provider = { "i", 57758 },	-- Swine Belly
						crs = {
							42504,	-- Mature Swine
							42859,	-- Wild Mature Swine
						},
					}),
					COOKING_AWARD,
				},
			}),
			q(5652, {	-- Hex of Weakness [Orgrimmar]
				altQuests = {
					5654,	-- Hex of Weakness [Durotar]
					5655,	-- Hex of Weakness [Mulgore]
					5656,	-- Hex of Weakness [Thunder Bluff]
					5657,	-- Hex of Weakness [Undercity]
				},
				qg = 6018,	-- Ur'kyo <Priest Trainer>
				coord = { 35.6, 87.6, ORGRIMMAR },
				timeline = { REMOVED_2_4_1 },
				classes = { PRIEST },
				races = { TROLL },
				lvl = 10,
				-- #if BEFORE 3.0.2
				groups = {
					{
						recipeID = 9035,	-- Hex of Weakness (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(5726, {	-- Hidden Enemies (1/5)
				qg = 4949,	-- Thrall <Warchief>
				coord = { 32.0, 37.8, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				maps = { DUROTAR },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Lieutenant's Insignia
						provider = { "i", 14544 },	-- Lieutenant's Insignia
						crs = {
							3198,	-- Burning Blade Apprentice
							3197,	-- Burning Blade Fanatic
						},
					}),
				},
			}),
			q(5727, {	-- Hidden Enemies (2/5)
				sourceQuest = 5726,	-- Hidden Enemies (1/5)
				qg = 4949,	-- Thrall <Warchief>
				qi = 14544,	-- Lieutenant's Insignia
				coord = { 32.0, 37.8, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				lvl = 9,
				groups = {
					objective(1, {	-- 0/1 Gauge Neeru Fireblade's reaction to you being a member of the Burning Blade
						provider = { "n", 3216 },	-- Neeru Fireblade
						coord = { 49.5, 50.6, ORGRIMMAR },
					}),
				},
			}),
			q(2479, {	-- Hinott's Assistance (1/2)
				sourceQuest = 2478,	-- Mission: Possible But Not Probable
				qg = 3401,	-- Shenthul
				qi = 8087,	-- Sample of Zanzil's Altered Mixture
				coord = { 43.0, 53.4, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				classes = { ROGUE },
				races = HORDE_ONLY,
				lvl = 20,
			}),
			q(53372, {	-- Battle for Azeroth: Hour of Reckoning
				-- description = "This quest is automatically offered to Horde players upon reaching level 110.",
				qg = 14720,	-- High Overlord Saurfang
				coord = { 48.6, 71.0, ORGRIMMAR },
				timeline = { ADDED_8_0_1, REMOVED_9_0_1 },
				races = HORDE_ONLY,
				-- TODO: level is obviously incorrect. whether this quest is still available is disputed. potential ways to get, per wowhead comments:
				-- "If you are looking for how to get your Heart of Azeroth, post Shadowlands pre-patch (9.0) you can only get it once you have hit level 50, it will then be automatically pushed through as soon as you ding to go visit Magni in Silithus."
				-- "This is incorrect. All you have to do is loot an Azerite item from a BfA Dungeon Level 45-49 and it starts the Quest when you Zone to Org/SW."
				-- figure out which of these is correct (if either) and adjust description accordingly
				groups = {
					i(163528),	-- Deathguard's Gladius
					i(163525),	-- Grunt's Boot Knife
					i(163531),	-- Grunt's Cleaver
					i(163543),	-- Grunt's Handaxe
					i(163523),	-- Grunt's Warmace
					i(163527),	-- Headhunter's Spear
					i(163524),	-- Shadow Hunter's Bow
					i(163529),	-- War-Caller's Spellhammer
					i(163532),	-- Warmage's Spellblade
					i(163530),	-- Warmage's Spire
				},
			}),
			q(32674, {	-- I Believe You Can Fly
				description = THIS_QUEST_IS_AUTOMATICALLY_OFFERED_TO_HORDE_PLAYERS_DESCRIPTION,
				timeline = { ADDED_5_2_0, REMOVED_10_1_5 },
				races = HORDE_ONLY,
				lockCriteria = { 1,
					"spellID", 34090,	-- Expert Riding
					"spellID", 34091,	-- Artisan Riding
					"spellID", 90265,	-- Master Riding
				},
				isBreadcrumb = true,
				DisablePartySync = true,
			}),
			q(66323, {	-- Idling Pie
				sourceQuest = 66253,	-- Stolen Shipments
				qg = 187758,	-- Zaa'je
				coord = { 48.5, 75.9, ORGRIMMAR },
				timeline = { ADDED_9_2_5, REMOVED_10_0_5 },
				races = HORDE_ONLY,
				qi = 191682,	-- Explosive Pie (QI!)
			}),
			q(2754, {	-- Horns of Frenzy
					-- #if AFTER CATA
					description = THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_34321_DESCRIPTION,
					-- #else
					description = [[~L.THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_DESCRIPTION]],
					-- #endif
				sourceQuest = 2753,	-- Trampled Under Foot
				qg = 7790,	-- Orokk Omosh
				coords = {
					-- #if AFTER CATA
					{ 76.2, 37.4, ORGRIMMAR },
					-- #else
					{ 79.4, 22.4, ORGRIMMAR },
					-- #endif
				},
				requireSkill = BLACKSMITHING,
				learnedAt = 140,
				races = HORDE_ONLY,
				lvl = lvlsquish(32, 32, 15),
				groups = {
					objective(1, {	-- 0/2 Solid Iron Maul
						cost = {{ "i", 3851, 2 }},	-- 2x Solid Iron Maul
					}),
					objective(2, {	-- 0/2 Silvered Bronze Boots
						cost = {{ "i", 3482, 2 }},	-- 2x Silvered Bronze Boots
					}),
					objective(3, {	-- 0/2 Silvered Bronze Gauntlets
						cost = {{ "i", 3483, 2 }},	-- 2x Silvered Bronze Gauntlets
					}),
					i(7980, {	-- Plans: Barbaric Iron Helm (RECIPE!)
							-- #if AFTER 9.2.5
							description = THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_DESCRIPTION,
							-- #elseif BEFORE 6.0.2
							description = [[~L.THIS_RECIPE_CAN_BE_SOLD_ON_THE_NEUTRAL_DESCRIPTION]],
							-- #else
							description = THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_8A0C7_DESCRIPTION,
							-- #endif
					}),
				},
			}),
			q(2755, {	-- Joys of Omosh
					-- #if AFTER CATA
					description = THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_58F3E_DESCRIPTION,
					-- #else
					description = [[~L.THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_73DC2_DESCRIPTION]],
					-- #endif
				sourceQuest = 2754,	-- Horns of Frenzy
				qg = 7790,	-- Orokk Omosh
				coords = {
					-- #if AFTER CATA
					{ 76.2, 37.4, ORGRIMMAR },
					-- #else
					{ 79.4, 22.4, ORGRIMMAR },
					-- #endif
				},
				requireSkill = BLACKSMITHING,
				learnedAt = 140,
				races = HORDE_ONLY,
				lvl = lvlsquish(32, 32, 15),
				groups = {
					i(7982, {	-- Plans: Barbaric Iron Gloves (RECIPE!)
							-- #if AFTER 9.2.5
							description = THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_DESCRIPTION,
							-- #elseif BEFORE 6.0.2
							description = [[~L.THIS_RECIPE_CAN_BE_SOLD_ON_THE_NEUTRAL_DESCRIPTION]],
							-- #else
							description = THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_8A0C7_DESCRIPTION,
							-- #endif
					}),
				},
			}),
			q(1945, {	-- Laughing Sisters
				sourceQuest = 1944,	-- Waters of Xavian
				qg = 5885,	-- Deino <Mage Trainer>
				coord = { 38.6, 86.0, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				maps = { ASHENVALE },
				classes = { MAGE },
				races = { UNDEAD, TROLL },
				lvl = 26,
				groups = {
					objective(1, {	-- 0/12 Laughing Sister's Hair
						provider = { "i", 7270 },	-- Laughing Sister's Hair
						cr = 4054,	-- Laughing Sister
					}),
				},
			}),
			q(32673, {	-- Learn To Ride (Goblin)
				-- #if BEFORE 10.1.5
					-- #if AFTER SL
					description = THIS_QUEST_IS_AVAILABLE_TO_GOBLINS_UPON_REACHING_DESCRIPTION,
					-- #else
					description = THIS_QUEST_IS_AVAILABLE_TO_GOBLINS_UPON_REACHING_300BF_DESCRIPTION,
					-- #endif
				-- #endif
				timeline = { ADDED_5_2_0, REMOVED_10_1_5 },
				races = { GOBLIN },
				lockCriteria = { 1,
					"spellID", 33388,	-- Apprentice Riding
					"spellID", 33391,	-- Journeyman Riding
					"spellID", 34090,	-- Expert Riding
					"spellID", 34091,	-- Artisan Riding
					"spellID", 90265,	-- Master Riding
				},
				isBreadcrumb = true,
				DisablePartySync = true,
			}),
			q(32669, {	-- Learn To Ride (Orc)
				-- #if BEFORE 10.1.5
					-- #if AFTER SL
					description = THIS_QUEST_IS_AVAILABLE_TO_ORCS_UPON_REACHING_DESCRIPTION,
					-- #else
					description = THIS_QUEST_IS_AVAILABLE_TO_ORCS_UPON_REACHING_14835_DESCRIPTION,
					-- #endif
				-- #endif
				timeline = { ADDED_5_2_0, REMOVED_10_1_5 },
				races = { ORC },
				lockCriteria = { 1,
					"spellID", 33388,	-- Apprentice Riding
					"spellID", 33391,	-- Journeyman Riding
					"spellID", 34090,	-- Expert Riding
					"spellID", 34091,	-- Artisan Riding
					"spellID", 90265,	-- Master Riding
				},
				isBreadcrumb = true,
				DisablePartySync = true,
			}),
			q(32667, {	-- Learn To Ride (Pandaren)
				-- #if BEFORE 10.1.5
					-- #if AFTER SL
					description = THIS_QUEST_IS_AVAILABLE_TO_PANDAREN_UPON_REACHING_DESCRIPTION,
					-- #else
					description = THIS_QUEST_IS_AVAILABLE_TO_PANDAREN_UPON_REACHING_99290_DESCRIPTION,
					-- #endif
				-- #endif
				timeline = { ADDED_5_2_0, REMOVED_10_1_5 },
				races = { PANDAREN_HORDE },
				lockCriteria = { 1,
					"spellID", 33388,	-- Apprentice Riding
					"spellID", 33391,	-- Journeyman Riding
					"spellID", 34090,	-- Expert Riding
					"spellID", 34091,	-- Artisan Riding
					"spellID", 90265,	-- Master Riding
				},
				isBreadcrumb = true,
				DisablePartySync = true,
			}),
			q(14086, {	-- Learn to Ride in Orgrimmar
				description = THE_PAMPHLET_THAT_STARTS_THIS_QUEST_IS_SENT_7CFA0_DESCRIPTION,
				qs = 46880,	-- Riding Training Pamphlet (QS!)
				timeline = { ADDED_3_3_0, REMOVED_4_0_3 },
				races = { ORC },
				lockCriteria = { 1,
					"spellID", 33388,	-- Apprentice Riding
					"spellID", 33391,	-- Journeyman Riding
					"spellID", 34090,	-- Expert Riding
					"spellID", 34091,	-- Artisan Riding
					"spellID", 90265,	-- Master Riding
				},
				lvl = lvlsquish(20, 20, 10),
			}),
			q(60970, {	-- Legion: Onward to Adventure in the Broken Isles
				qg = 167032,	-- Chromie <Emissary of the Bronze Dragonflight>
				coord = { 40.8, 79.9, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "lvl", LEVEL_CHROMIETIME_MAX },
				repeatable = true,
			}),
			q(32471, {	-- Light Camera Action (H)
				qg = 16926,	-- Vivica Starshot
				coord = { 34.5, 70.8, ORGRIMMAR },
				timeline = { ADDED_7_3_5 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "toyID", 122674 },	-- S.E.L.F.I.E. Camera MkII
				groups = {
					objective(1, {	-- 0/1 Iron Box
						provider = { "i", 155856 },	-- Iron Box
						coord = { 63.9, 19.7, ORGRIMMAR },
					}),
					objective(2, {	-- 0/1 Standard Scope
						cost = {{ "i", 4406, 1 }},	-- Standard Scope
					}),
					objective(3, {	-- 0/1 Russet Belt
						provider = { "i", 3593 },	-- Russet Belt
						coord = { 60.8, 54.0, ORGRIMMAR },
					}),
					i(122637, {	-- S.E.L.F.I.E. Camera
						timeline = { ADDED_6_1_0 },
					}),
				},
			}),
			-- #if ANYCLASSIC
			q(65601, {	-- Love Hurts
				qg = 5909,	-- Cazul
				coord = { 47.2, 46.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				lvl = 20,
			}),
			-- #endif
			q(26293, {	-- Machines of War
				sourceQuest = 28717,	-- Warchief's Command: Twilight Highlands!
				qg = 3144,	-- Eitrigg
				coords = {
					{ 48.6, 71.0, ORGRIMMAR },
					{ 49.1, 72.4, ORGRIMMAR },
				},
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
			}),
			q(4494, {	-- March of the Silithid (H)
				sourceQuest = 32,	-- Rise of the Silithid (H)
				qg = 7010,	-- Zilzibin Drumlore
				coord = { 55.2, 55.8, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				maps = { TANARIS },
				races = HORDE_ONLY,
				lvl = 50,
			}),
			q(26803, {	-- Missing Reports
				qg = 3144,	-- Eitrigg
				coord = { 48.6, 71.0, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = { GOBLIN },
			}),
			q(60964, {	-- Mists of Pandaria: Onward to Adventure in Pandaria
				qg = 167032,	-- Chromie <Emissary of the Bronze Dragonflight>
				coord = { 40.8, 79.9, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "lvl", LEVEL_CHROMIETIME_MAX },
				repeatable = true,
			}),
			q(60126, {	-- Mists of Pandaria: To Pandaria!
				qg = 167032,	-- Chromie <Emissary of the Bronze Dragonflight>
				coord = { 40.8, 79.9, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "lvl", LEVEL_CHROMIETIME_MAX },
				isBreadcrumb = true,
			}),
			q(1509, {	-- News of Dogran (1/2)
				sourceQuest = 1508,	-- Blind Cazul
				qg = 5910,	-- Zankaja
				coord = { 37.0, 59.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				classes = { WARLOCK },
				races = { ORC, UNDEAD },
				lvl = 20,
			}),
			q(25158, {	-- Nibbler! No!
				qg = 50482,	-- Marith Lazuria
				coord = { 72.4, 34.4, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = JEWELCRAFTING,
				races = HORDE_ONLY,
				isDaily = true,
				groups = appendGroups(JEWELCRAFTING_AWARD_GROUPS, {
					objective(2, {	-- 0/3 Solid Zephyrite
						provider = { "i", 52086 },	-- Solid Zephyrite
					}),
				}),
			}),
			q(26556, {	-- No Dumping Allowed
				qg = 43239,	-- Razgar
				coord = { 65.7, 41.1, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				requireSkill = FISHING,
				races = HORDE_ONLY,
				isDaily = true,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/6 Toxic Puddlefish
						provider = { "i", 58945 },	-- Toxic Puddlefish
					}),
					i(67414),	-- Bag of Shiny Things
				},
			}),
			q(25161, {	-- Ogrezonians in the Mood
				qg = 50482,	-- Marith Lazuria
				coord = { 72.4, 34.4, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = JEWELCRAFTING,
				races = HORDE_ONLY,
				isDaily = true,
				groups = appendGroups(JEWELCRAFTING_AWARD_GROUPS, {
					objective(2, {	-- 0/3 Jagged Jasper
						provider = { "i", 52121 },	-- Jagged Jasper
					}),
				}),
			}),
			q(2752, {	-- On Iron Pauldrons
					-- #if AFTER CATA
					description = THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_58F3E_DESCRIPTION,
					-- #else
					description = [[~L.THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_73DC2_DESCRIPTION]],
					-- #endif
				sourceQuest = 2751,	-- Barbaric Battlements
				qg = 7790,	-- Orokk Omosh
				coords = {
					-- #if AFTER CATA
					{ 76.2, 37.4, ORGRIMMAR },
					-- #else
					{ 79.4, 22.4, ORGRIMMAR },
					-- #endif
				},
				requireSkill = BLACKSMITHING,
				learnedAt = 140,
				races = HORDE_ONLY,
				lvl = lvlsquish(32, 32, 15),
				groups = {
					objective(1, {	-- 0/4 Bronze Battle Axe
						cost = {{ "i", 7958, 4 }},	-- 4x Bronze Battle Axe
					}),
					objective(2, {	-- 0/4 Bronze Warhammer
						cost = {{ "i", 7956, 4 }},	-- 4x Bronze Warhammer
					}),
					i(7978, {	-- Plans: Barbaric Iron Shoulders (RECIPE!)
						-- #if AFTER 9.2.5
						description = THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_DESCRIPTION,
						-- #elseif BEFORE 6.0.2
						description = [[~L.THIS_RECIPE_CAN_BE_SOLD_ON_THE_NEUTRAL_DESCRIPTION]],
						-- #else
						description = THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_8A0C7_DESCRIPTION,
						-- #endif
					}),
				},
			}),
			q(25275, {	-- Report to the Labor Captain
				sourceQuest = 25267, -- Message for Garrosh (Cata) / Vol'jin (WoD) / Saurfang (Legion)
				qg = 3144,	-- Eitrigg
				coord = { 48.6, 71.0, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = { GOBLIN },
			}),
			q(26840, {	-- Return to the Highlands
				sourceQuest = 26830,	-- Traitor's Bait
				qg = 3144,	-- Eitrigg
				coord = { 48.6, 71.0, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
			}),
			q(10794, {	-- Rogues of the Shattered Hand
				qg = 16684,	-- Zelanis <Rogue Trainer>
				coord = { 79.4, 52.0, SILVERMOON_CITY },
				timeline = { ADDED_2_0_3, REMOVED_4_0_3 },
				classes = { ROGUE },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Iron Joker
						provider = { "i", 113135 },	-- Iron Joker
					}),
				},
			}),
			q(28909, {	-- Sauranok Will Point the Way
				sourceQuest = 26294,	-- Weapons of Mass Dysfunction
				qg = 3144,	-- Eitrigg
				coord = { 48.6, 71.0, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(5680, {	-- Shadowguard [Orgrimmar]
				altQuests = {
					5643,	-- Shadowguard [Undercity]
					5642,	-- Shadowguard [Thunder Bluff]
				},
				qg = 6018,	-- Ur'kyo <Priest Trainer>
				coord = { 35.6, 87.6, ORGRIMMAR },
				timeline = { REMOVED_2_4_1 },
				classes = { PRIEST },
				races = { TROLL },
				lvl = 20,
				-- #if BEFORE 2.4.1
				groups = {
					{
						recipeID = 18137,	-- Shadowguard (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(1943, {	-- Speak with Deino
				qg = 4568,	-- Anastasia Hartwell <Mage Trainer>
				coord = { 85.0, 10.2, UNDERCITY },
				timeline = { REMOVED_4_0_3 },
				races = { UNDEAD, TROLL },
				classes = { MAGE },
				isBreadcrumb = true,
				lvl = 26,
			}),
			q(26233, {	-- Stealing From Our Own (Non-Troll)
				qg = 42506,	-- Marogg
				coord = { 56.5, 62.5, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = COOKING,
				races = exclude(TROLL, HORDE_ONLY),
				isDaily = true,
				groups = {
					objective(1, {	-- 0/6 Barrel of Darkspear Rice
						providers = {
							{ "i", 57877 },	-- Barrel of Darkspear Rice
							{ "o", 203977 },	-- Barrel of Darkspear Rice
						},
						coords = {
							{ 27.4, 65.4, ORGRIMMAR },
							{ 27.7, 60.4, ORGRIMMAR },
							{ 32.3, 69.1, ORGRIMMAR },
							{ 32.4, 64.4, ORGRIMMAR },
							{ 33.4, 65.5, ORGRIMMAR },
							{ 34.4, 64.4, ORGRIMMAR },
							{ 34.9, 69.4, ORGRIMMAR },
							{ 35.0, 67.4, ORGRIMMAR },
							{ 35.4, 65.2, ORGRIMMAR },
							{ 36.3, 73.0, ORGRIMMAR },
						},
					}),
					COOKING_AWARD,
				},
			}),
			q(26234, {	-- Stealing From Our Own (Troll)
				qg = 42506,	-- Marogg
				coord = { 56.5, 62.5, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = COOKING,
				races = { TROLL },
				isDaily = true,
				groups = {
					objective(1, {	-- 0/6 Barrel of Kezan Rice
						providers = {
							{ "i", 57878 },	-- Barrel of Kezan Rice
							{ "o", 203979 },	-- Barrel of Kezan Rice
						},
						coords = {
							{ 35.4, 82.4, ORGRIMMAR },
							{ 35.8, 86.1, ORGRIMMAR },
							{ 36.1, 85.0, ORGRIMMAR },
							{ 36.6, 87.2, ORGRIMMAR },
							{ 36.9, 78.8, ORGRIMMAR },
							{ 38.4, 87.1, ORGRIMMAR },
							{ 39.3, 80.4, ORGRIMMAR },
							{ 39.3, 84.7, ORGRIMMAR },
							{ 40.7, 78.4, ORGRIMMAR },
						},
					}),
					COOKING_AWARD,
				},
			}),
			q(66253, {	-- Stolen Shipments
				qg = 187758,	-- Zaa'je
				coord = { 48.5, 75.9, ORGRIMMAR },
				timeline = { ADDED_9_2_5, REMOVED_10_0_5 },
				races = HORDE_ONLY,
				groups = {
					i(191408),	-- Explosive Pie
				},
			}),
			q(49977, {	-- Summons to Orgrimmar
				timeline = { ADDED_7_3_5, REMOVED_8_0_1 },
				races = HORDE_ONLY,
			}),
			q(51796, {	-- The Battle for Lordaeron
				sourceQuest = 53372,	-- Hour of Reckoning
				qgs = {
					14720,	-- High Overlord Saurfang
					140176,	-- Nathanos Blightcaller
				},
				coords = {
					{ 48.5, 70.7, ORGRIMMAR },
					{ 49.0, 91.6, ORGRIMMAR },
				},
				timeline = { ADDED_8_0_1, REMOVED_9_0_1 },
				races = HORDE_ONLY,
			}),
			-- #if ANYCLASSIC
			q(65604, {	-- The Binding (Incubus) [Orgrimmar]
				sourceQuest = 65610,	-- Wish You Were Here
				altQuests = { 65597 },	-- The Binding (Incubus) [Undercity]
				qg = 5875,	-- Gan'rul Bloodeye
				coord = { 48.2, 45.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Summoned Incubus slain
						providers = {
							{ "n", 185335 },	-- Summoned Incubus
							{ "i", 190187 },	-- Withered Scarf
						},
					}),
					-- #if BEFORE 4.0.3
					recipe(713),	-- Summon Incubus
					-- #endif
					i(22243),	-- Small Soul Pouch
				},
			}),
			-- #endif
			q(1513, {	-- The Binding (Succubus) [Orgrimmar]
				sourceQuest = 1512,	-- Love's Gift
				altQuests = { 1474 },	-- The Binding (Succubus) [Undercity]
				qg = 5875,	-- Gan'rul Bloodeye
				coord = { 48.2, 45.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Summoned Succubus slain
						providers = {
							{ "n", 5677 },	-- Summoned Succubus
							{ "i", 6626 },	-- Dogran's Pendant
						},
					}),
					-- #if BEFORE 4.0.3
					recipe(712),	-- Summon Succubus
					-- #endif
					i(22243),	-- Small Soul Pouch
				},
			}),
			q(1504, {	-- The Binding (Voidwalker) [Orgrimmar]
				sourceQuest = 1501,	-- Creature of the Void [Orgrimmar]
				altQuests = { 1471 },	-- The Binding (Voidwalker) [Undercity]
				qg = 5875,	-- Gan'rul Bloodeye
				coord = { 48.2, 45.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = { ORC, TROLL, UNDEAD },
				classes = { WARLOCK },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Summoned Voidwalker slain
						providers = {
							{ "n", 5676 },	-- Summoned Voidwalker
							{ "i", 7464 },	-- Glyphs of Summoning
						},
					}),
					-- #if BEFORE 4.0.3
					recipe(697),	-- Summon Voidwalker
					-- #endif
				},
			}),
			q(28805, {	-- The Eye of the Storm
				sourceQuest = 28790,	-- A Personal Summons
				qg = 45244,	-- Farseer Krogar
				coord = { 50.4, 38.2, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- Peered into the Waters of Farseeing
						provider = { "o", 207416 },	-- Waters of Farseeing
						coord = { 50.9, 37.8, ORGRIMMAR },
					}),
				},
			}),
			q(25159, {	-- The Latest Fashion!
				qg = 50482,	-- Marith Lazuria
				coord = { 72.4, 34.4, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				requireSkill = JEWELCRAFTING,
				races = HORDE_ONLY,
				isDaily = true,
				groups = appendGroups(JEWELCRAFTING_AWARD_GROUPS, {
					objective(1, {	-- 0/10 Stardust No. 2 Tested
						provider = { "i", 52507 },	-- Stardust No. 2
					}),
				}),
			}),
			q(53779, {	-- The Lies of a Loa
				sourceQuest = 53777,	-- Where He Died
				qg = 146630,	-- Restless Spirit
				coord = { 48.4, 71.4, ORGRIMMAR },
				timeline = { ADDED_8_1_0 },
				races = HORDE_ONLY,
				lvl = lvlsquish(120, 120, 50),
			}),
			q(75519, {	-- The Long Hunt
				description = PROBABLY_UNDEAD_NEED_TO_COMPLETE_THE_HIDDEN_NEED_DESCRIPTION,
				sourceQuests = {
					57376,	-- The Hidden Need
					72867,	-- I Am Forsaken
					57152,	-- Most Loyal
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 204250 },	-- Lilian Voss / Dori'thur
				coords = {
					{ 63.0, 68.4, TIRISFAL_GLADES },
					{ 48.6, 48.6, ORGRIMMAR },
				},
				timeline = { ADDED_10_1_7 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "questID", 54107 },	-- Grim Tidings (non-loyalist split quest)
			}),
			q(2756, {	-- The Old Ways
				qg = 7792,	-- Aturk the Anvil
				coord = { 80.6, 23.2, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				requireSkill = BLACKSMITHING,
				learnedAt = 210,
				races = HORDE_ONLY,
				lvl = 40,
				groups = {
					objective(1, {	-- 0/4 Steel Breastplate
						cost = {{ "i", 7963, 4 }},	-- 4x Steel Breastplate
					}),
					objective(2, {	-- 0/4 Steel Plate Helm
						cost = {{ "i", 7922, 4 }},	-- 4x Steel Plate Helm
					}),
					recipe(9957),	-- Orcish War Leggings
				},
			}),
			q(1963, {	-- The Shattered Hand (1/2)
				sourceQuest = 1859,	-- Therzok
				qg = 6446,	-- Therzok
				coord = { 42.74, 53.52, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				maps = { THE_BARRENS },
				races = { ORC, TROLL },
				classes = { ROGUE },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Tazan's Satchel
						provider = { "i", 7209 },	-- Tazan's Satchel
						coord = { 63.8, 44.6, THE_BARRENS },
						cr = 6494,	-- Tazan
					}),
				},
			}),
			q(1858, {	-- The Shattered Hand (2/2)
				sourceQuest = 1963,	-- The Shattered Hand (1/2)
				qg = 6446,	-- Therzok
				coord = { 42.74, 53.52, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = { ORC, TROLL },
				classes = { ROGUE },
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Tazan's Logbook
						providers = {
							{ "i", 7295 },	-- Tazan's Logbook
							{ "i", 7208 },	-- Tazan's Key
							{ "i", 7209 },	-- Tazan's Satchel
						},
						coord = { 54.2, 68.2, ORGRIMMAR },
						cr = 6466,	-- Gamon
					}),
					i(7298),	-- Blade of Cunning
				},
			}),
			q(2460, {	-- The Shattered Salute
				sourceQuests = {
					-- #if AFTER TBC
					10794,	-- Rogues of the Shattered Hand
					-- #endif
					2380,	-- To Orgrimmar!
				},
				qg = 3401,	-- Shenthul
				coord = { 43.0, 53.4, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				classes = { ROGUE },
				races = HORDE_ONLY,
				lvl = 20,
			}),
			q(50769, {	-- The Stormwind Extraction
				sourceQuest = 51443,	-- Mission Statement
				qg = 135205,	-- Nathanos Blightcaller
				coord = { 54.4, 78.4, ORGRIMMAR },
				timeline = { ADDED_8_0_1 },
				maps = {
					DAZARALOR,
					1012,	-- Stormwind City (Scenario)
					1013,	-- The Stockade (Scenario)
				},
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Blightcaller's Easy Death
						providers = {
							{ "i", 160251 },	-- Blightcaller's Easy Death
							{ "o", 289645 },	-- Blightcaller's Easy Death
						},
						coord = { 54.4, 78.3, ORGRIMMAR },
					}),
					objective(2, {	-- 0/1 Skyhorn Eagle taken
						provider = { "n", 135211 },	-- Skyhorn Eagle
						coord = { 49.2, 93.6, ORGRIMMAR },
					}),
				},
			}),
			q(6611, {	-- To Gadgetzan You Go!
				coords = {
					-- #if AFTER CATA
					{ 32.2, 69.4, ORGRIMMAR },
					-- #else
					{ 57.4, 53.6, ORGRIMMAR },
					-- #endif
				},
				qg = 3399,	-- Zamja
				requireSkill = COOKING,
				learnedAt = 225,
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = lvlsquish(35, 35, 15),
			}),
			q(2380, {	-- To Orgrimmar!
				altQuests = { 2378 },	-- Find the Shattered Hand
				qg = 3170,	-- Kaplak
				coord = { 51.98, 43.70, DUROTAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				classes = { ROGUE },
				isBreadcrumb = true,
				lvl = 16,
			}),
			q(5662, {	-- Touch of Weakness [Orgrimmar]
				altQuests = {
					5658,	-- Touch of Weakness [Undercity]
					5660,	-- Touch of Weakness [Durotar]
					5661,	-- Touch of Weakness [Mulgore]
					5663,	-- Touch of Weakness [Thunder Bluff]
				},
				qg = 6018,	-- Ur'kyo <Priest Trainer>
				coord = { 35.6, 87.6, ORGRIMMAR },
				timeline = { REMOVED_3_0_2 },
				classes = { PRIEST },
				races = { UNDEAD },
				lvl = 10,
				-- #if BEFORE 3.0.2
				groups = {
					{
						recipeID = 2652,	-- Touch of Weakness (Rank 1)
						rank = 1,
					},
				},
				-- #endif
			}),
			q(26830, {	-- Traitor's Bait
				sourceQuest = 26798,	-- Saurfang Will be Pleased
				qg = 3144,	-- Eitrigg
				coord = { 48.6, 71.0, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Sauranok the Mystic slain
						provider = { "n", 44120 },	-- Sauranok the Mystic
						coord = { 43.8, 63.6, ORGRIMMAR },
					}),
					i(63916),	-- Belt of Mystical Betrayal
					i(63914),	-- Mindsliced Chestguard
					i(63913),	-- Twilight-Heart Shoulderplates
					i(63912),	-- Twilight Mirrorshield
					i(63915),	-- Vision-Tainted Treads
					-- #if BEFORE 9.1.0
					i(63917, {	-- Truthbreaker Shield [Not listed, but awards on completing quest] [9.1: was NOT received when completed. 2021-09-25]
						timeline = { REMOVED_9_1_0 },
						-- Crieve NOTE: This appears to have been an Alliance quest reward in SW.
					}),
					-- #endif
				},
			}),
			q(2753, {	-- Trampled Under Foot
					-- #if AFTER CATA
					description = THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_58F3E_DESCRIPTION,
					-- #else
					description = [[~L.THIS_QUESTLINE_BEGINS_WITH_THE_QUEST_BARBARIC_BATTLEMENTS_73DC2_DESCRIPTION]],
					-- #endif
				sourceQuest = 2752,	-- On Iron Pauldrons
				qg = 7790,	-- Orokk Omosh
				coords = {
					-- #if AFTER CATA
					{ 76.2, 37.4, ORGRIMMAR },
					-- #else
					{ 79.4, 22.4, ORGRIMMAR },
					-- #endif
				},
				requireSkill = BLACKSMITHING,
				learnedAt = 140,
				races = HORDE_ONLY,
				lvl = 32,
				groups = {
					objective(1, {	-- 0/4 Green Iron Helm
						cost = {{ "i", 3836, 4 }},	-- 4x Green Iron Helm
					}),
					objective(2, {	-- 0/4 Green Iron Bracers
						cost = {{ "i", 3835, 4 }},	-- 4x Green Iron Bracers
					}),
					objective(3, {	-- 0/2 Green Iron Leggings
						cost = {{ "i", 3842, 2 }},	-- 2x Green Iron Leggings
					}),
					i(7981, {	-- Plans: Barbaric Iron Boots (RECIPE!)
						-- #if AFTER 9.2.5
						description = THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_DESCRIPTION,
						-- #elseif BEFORE 6.0.2
						description = [[~L.THIS_RECIPE_CAN_BE_SOLD_ON_THE_NEUTRAL_DESCRIPTION]],
						-- #else
						description = THIS_RECIPE_CAN_BE_SOLD_ON_THE_AUCTION_8A0C7_DESCRIPTION,
						-- #endif
					}),
				},
			}),
			q(26311, {	-- Unfamiliar Waters
				sourceQuest = 28909,	-- Sauranok Will Point the Way
				qg = 42637,	-- Sauranok the Mystic
				coord = { 48.0, 71.0, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Twilight Highlands Coastal Chart
						provider = { "i", 58141 },	-- Twilight Highlands Coastal Chart
					}),
					i(63922, {	-- Awestruck Bracers
						timeline = { ADDED_4_0_3 },
					}),
					i(63924, {	-- Blade-Dodging Girdle
						timeline = { ADDED_4_0_3 },
					}),
					i(63923, {	-- Hauberk of Shock
						timeline = { ADDED_4_0_3 },
					}),
				},
			}),
			q(58673, {	-- Warchief of the Horde
				sourceQuest = 58672,	-- A Gathering of Champions
				qg = 162190,	-- Valeera Sanguinar
				coord = { 39.4, 79.6, ORGRIMMAR },
				timeline = { ADDED_8_3_0 },
				races = HORDE_ONLY,
			}),
			warchiefscommand(q(28717, {	-- Warchief's Command: Twilight Highlands!
				timeline = { ADDED_4_0_3 },
				maps = { --[[ORGRIMMAR,]] THUNDER_BLUFF, UNDERCITY },	-- Only found in Orgrimmar, Thunder Bluff, & Undercity in Cataclysm.
				isBreadcrumb = true,
				-- #if BEFORE 7.3.5
				-- Cataclysm: Minimum is level 84. (TODO: Confirm this.)
				lvl = 84,
				-- #elseif AFTER 9.0.3
				groups = {
					n(14720, {	-- High Overlord Saurfang
						description = SAURFANG_WILL_NOT_GIVE_YOU_ANY_QUESTS_AFTER_DESCRIPTION,
					}),
				},
				-- #endif
			})),
			q(60968, {	-- Warlords of Draenor: Onward to Adventure in Draenor
				qg = 167032,	-- Chromie <Emissary of the Bronze Dragonflight>
				coord = { 40.8, 79.9, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				lockCriteria = { 1, "lvl", LEVEL_CHROMIETIME_MAX },
				repeatable = true,
			}),
			q(1944, {	-- Waters of Xavian
				sourceQuest = 1943,	-- Speak with Deino
				qg = 5885,	-- Deino <Mage Trainer>
				coord = { 38.6, 86.0, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				maps = { ASHENVALE },
				races = { UNDEAD, TROLL },
				classes = { MAGE },
				lvl = 26,
				groups = {
					objective(1, {	-- 0/1 Xavian Water Sample
						providers = {
							{ "i", 7268 },	-- Xavian Water Sample
							{ "i", 7269 },	-- Deino's Flask
						},
						coord = { 76.0, 41.0, ASHENVALE },
					}),
				},
			}),
			q(26324, {	-- Where Is My Warfleet?
				sourceQuest = 26311,	-- Unfamiliar Waters
				qgs = {
					-- #IF AFTER BFA
					3144,	-- Eitrigg
					-- #ELSE
					14720,	-- High Overlord Saurfang
					-- #ENDIF
				},
				coords = {
					-- #IF AFTER BFA
					{ 49.2, 72.3, ORGRIMMAR },
					-- #ELSE
					{ 48.6, 71.0, ORGRIMMAR },
					-- #ENDIF
				},
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
			}),
			-- #if ANYCLASSIC
			q(65610, {	-- Wish You Were Here
				sourceQuest = 65601,	-- Love Hurts
				altQuests = { 65593 },	-- Hearts of the Lovers
				qg = 3363,	-- Magar <Tailoring Trainer>
				coord = { 63.6, 50.0, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				maps = { ASHENVALE },
				classes = { WARLOCK },
				races = HORDE_ONLY,
				lvl = 20,
				groups = {
					objective(1, {	-- 0/1 Withered Scarf
						provider = { "i", 190232 },	-- Withered Scarf
						crs = {
							3782,	-- Shadethicket Stone Mover
							3784,	-- Shadethicket Bark Ripper
							3931,	-- Shadethicket Oracle
						},
					}),
				},
			}),
			-- #endif
			q(7660, {	-- Wolf Swapping - Arctic Wolf
				description = [[~L.IF_YOU_ARE_ONE_OF_THE_POOR_UNFORTUNATE_DESCRIPTION]],
				qg = 3362,	-- Ogunaro Wolfrunner
				coords = {
					-- #if AFTER CATA
					{ 61.6, 35.6, ORGRIMMAR },
					-- #else
					{ 69.4, 12.4, ORGRIMMAR },
					-- #endif
				},
				timeline = { REMOVED_1_4_0 },
				races = HORDE_ONLY,
				repeatable = true,
				_drop = { "g" },
				sym = { { "select", "itemID", 18796, 18798, 18797 } },
				groups = {
					objective(1, {	-- 0/1 Arctic Wolf
						cost = {{ "i", 12351, 1 }},	-- Arctic Wolf
					}),
				},
			}),
			q(7661, {	-- Wolf Swapping - Red Wolf
				description = [[~L.IF_YOU_ARE_ONE_OF_THE_POOR_UNFORTUNATE_DESCRIPTION]],
				qg = 3362,	-- Ogunaro Wolfrunner
				coords = {
					-- #if AFTER CATA
					{ 61.6, 35.6, ORGRIMMAR },
					-- #else
					{ 69.4, 12.4, ORGRIMMAR },
					-- #endif
				},
				timeline = { REMOVED_1_4_0 },
				races = HORDE_ONLY,
				repeatable = true,
				_drop = { "g" },
				sym = { { "select", "itemID", 18796, 18798, 18797 } },
				groups = {
					objective(1, {	-- 0/1 Red Wolf (MOUNT!)
						cost = {{ "i", 12330, 1 }},	-- Red Wolf (MOUNT!)
					}),
				},
			}),
			q(60963, {	-- Wrath of the Lich King: Onward to Adventure in Northrend
				description = COMPLETE_THE_PREREQUISITE_QUEST_SWITCH_TO_ANOTHER_TIMELINE_F5965_DESCRIPTION,
				sourceQuest = 60097,	-- Wrath of the Lich King: To Northrend!
				qg = 167032,	-- Chromie <Emissary of the Bronze Dragonflight>
				coord = { 40.8, 79.9, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				lockCriteria = { 1, "lvl", LEVEL_CHROMIETIME_MAX },
				repeatable = true,
			}),
			q(60097, {	-- Wrath of the Lich King: To Northrend!
				qg = 167032,	-- Chromie <Emissary of the Bronze Dragonflight>
				coord = { 40.8, 79.9, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				lockCriteria = { 1, "lvl", LEVEL_CHROMIETIME_MAX },
				isBreadcrumb = true,
			}),
			q(2382, {	-- Wrenix of Ratchet
				sourceQuest = 2379,	-- Zando'zan
				qg = 3402,	-- Zando'zan
				coord = { 42.8, 53.0, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				classes = { ROGUE },
				races = HORDE_ONLY,
				lvl = 16,
			}),
			q(6608, {	-- You Too Good.
				qg = 3332,	-- Lumak <Fishing Trainer>
				coords = {
					-- #if AFTER CATA
					{ 66.6, 41.6, ORGRIMMAR },
					-- #else
					{ 69.8, 29.6, ORGRIMMAR },
					-- #endif
				},
				requireSkill = FISHING,
				learnedAt = 225,
				races = HORDE_ONLY,
				isBreadcrumb = true,
				lvl = lvlsquish(35, 35, 15),
			}),
			q(2379, {	-- Zando'zan
				sourceQuest = 2378,	-- Find the Shattered Hand
				-- #if AFTER TBC
				altQuests = { 10372 },	-- A Discreet Inquiry
				-- #endif
				qg = 3401,	-- Shenthul
				coord = { 43.0, 53.4, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				classes = { ROGUE },
				races = HORDE_ONLY,
				lvl = 16,
			}),
		}),
		n(SPECIAL, {
			n(130911, {	-- Charles Gastly
				coord = { 50.8, 55.1, ORGRIMMAR },
				timeline = { ADDED_7_3_5 },
				races = HORDE_ONLY,
				groups = {
					i(155909),	-- Bottled Stillwater
					i(134831, {	-- Doomsayer's Robes (TOY!)
						races = ALLIANCE_ONLY,
					}),
					i(155907),	-- Undercity "Skull Shocker"
					i(155910),	-- Tirisfal Sourdough
				},
			}),
		}),
		-- #if BEFORE TBC
		n(RIDING_TRAINER, {
			n(4752, {	-- Kildar <Wolf Riding Instructor>
				coord = { 69.2, 13.0, ORGRIMMAR },
				races = HORDE_ONLY,

				-- Available to Orcs without faction requirements.
				minReputation = { FACTION_ORGRIMMAR, EXALTED },
				OnInit = [[function(t)
					if _.RaceIndex == ]] .. ORC .. [[ then
						t.minReputation = nil;
					end
					return t;
				end]],
				groups = {
					recipe(825, {	-- Wolf Riding
						cost = 200000,
						lvl = 40,
					}),
				},
			}),
		}),
		-- #endif
		n(VENDORS, {
			n(171691, {	-- Alpheus Cain <Shady Dealer>
				coord = { 75.35, 45.8, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				sym = {{"select","npcID",99863},{"pop"}},	-- Jenri <Spymaster>
			}),
			n(149806, {	-- A. Shady
				coord = { 76.7, 35.6, ORGRIMMAR },
				timeline = { ADDED_8_1_5 },
				races = HORDE_ONLY,
				groups = {
					i(166805),	-- Blood-Soaked Invitation (QS!)
				},
			}),
			n(5611, {	-- Barkeep Morag
				coords = {
					-- #if AFTER CATA
					{ 55.1, 77.9, ORGRIMMAR },	-- The Broken Tusk
					-- #else
					{ 54.0, 67.0, ORGRIMMAR },	-- The Broken Tusk
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {{ "select", "itemID",
					1179,	-- Ice Cold Milk
					1205,	-- Melon Juice
					8766,	-- Morning Glory Dew
					159,	-- Refreshing Spring Water
					1708,	-- Sweet Nectar
				}},
				groups = {
					-- #if AFTER CATA
					i(44571),	-- Bottle of Silvermoon Port
					i(44573),	-- Cup of Frog Venom Brew
					i(44575),	-- Flask of Bitter Cactus Cider
					i(44570),	-- Glass of Eversong Wine
					i(44574),	-- Skin of Mulgore Firewater
					-- #else
					i(2723),	-- Bottle of Dalaran Noir
					i(2594),	-- Flagon of Dwarven Honeymead/Mead
					i(2593),	-- Flask of Stormwind Tawny
					i(2595),	-- Jug of Badlands Bourbon
					i(2596),	-- Skin of Dwarven Stout
					-- #endif
				},
			}),
			n(52809, {	-- Blax Bottlerocket <Toys and Novelties>
				coords = {
					{ 58.2, 62.6, ORGRIMMAR },
					{ 58.8, 61.2, ORGRIMMAR },
					{ 58.6, 57.8, ORGRIMMAR },
					{ 58.6, 55.2, ORGRIMMAR },
					{ 57.8, 51.0, ORGRIMMAR },
				},
				timeline = { ADDED_4_1_0 },
				races = HORDE_ONLY,
				groups = {
					i(54436, {	-- Blue Clockwork Rocket Bot (PET!)
						timeline = { ADDED_3_3_3 },
					}),
					i(95621, {	-- Warbot (PET!)
						timeline = { ADDED_5_2_0 },
					}),
					i(54343, {	-- Blue Crashin' Thrashin' Racer Controller (TOY!)
						timeline = { ADDED_3_3_3 },
					}),
					i(104324, {	-- Foot Ball (TOY!)
						timeline = { ADDED_5_4_0 },
					}),
					applyevent(EVENTS.CHILDRENS_WEEK, i(69895)),	-- Green Balloon Toy (TOY!)
					i(48601, {	-- Red Rider Air Rifle Ammo
						timeline = { ADDED_4_0_3 },
					}),
					i(137663, {	-- Soft Foam Sword (TOY!)
						timeline = { ADDED_7_0_3 },
					}),
					i(104323, {	-- The Swineskin (TOY!)
						timeline = { ADDED_5_4_0 },
					}),
					i(54438, {	-- Tiny Blue Ragdoll (TOY!)
						timeline = { ADDED_3_3_3 },
					}),
					i(54437, {	-- Tiny Green Ragdoll (TOY!)
						timeline = { ADDED_3_3_3 },
					}),
					i(44606, {	-- Toy Train Set Toy (TOY!)
						timeline = { ADDED_3_0_2 },
					}),
					i(45057, {	-- Wind-Up Train Wrecker Toy (TOY!)
						timeline = { ADDED_3_1_0 },
					}),
					applyevent(EVENTS.CHILDRENS_WEEK, i(69896)),	-- Yellow Balloon Toy (TOY!)
					i(44481),	-- Grindgear Toy Gorilla
					i(44601),	-- Heavy Copper Racer
					i(34498),	-- Paper Zeppelin Kit (3.0.2.8962)
					i(44482),	-- Trusty Copper Racer (3.0.2.8970)
					i(44599),	-- Zippy Copper Racer
				},
			}),
			n(69977, {	-- Blood Guard Zar'shi <Ruthless Gladiator>
				coord = { 38.6, 70.0, ORGRIMMAR },
				timeline = { ADDED_5_2_0 },
				races = HORDE_ONLY,
				sym = {
					{"sub", "pvp_gear_base", EXPANSION.CATA, SEASON_RUTHLESS, PVP_GLADIATOR },
					{"merge"},	-- Subroutines are automatically finalized, so merge back for further processing
					{"pop"},	-- Discard the Set header and acquire the children.
					{"exclude", "headerID", NECK, FINGER, TRINKET },	-- Exclude Neck, Finger and Trinkets
				},
			}),
			n(54659, {	-- Blood Guard Zar'shi Original CATA S10 ELITE VENDOR
				coord = { 38.2, 71.0, ORGRIMMAR },
				timeline = { ADDED_4_3_0 },
				races = HORDE_ONLY,
				u = REMOVED_FROM_GAME,
			}),
			n(3364, {	-- Borya <Tailoring Supplies>
				coords = {
					-- #if AFTER CATA
					{ 60.6, 58.6, ORGRIMMAR },
					-- #else
					{ 63.0, 51.2, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				-- #if AFTER CATA
				sym = {{ "sub", "common_vendor", 5154 }},	-- Poranna Snowbraid <Tailoring Supplies>
				-- #endif
				groups = {
					i(6270, {	-- Pattern: Blue Linen Vest (RECIPE!)
						isLimited = true,
					}),
					i(6274, {	-- Pattern: Blue Overalls (RECIPE!)
						isLimited = true,
					}),
					i(10314, {	-- Pattern: Lavender Mageweave Shirt (RECIPE!)
						isLimited = true,
					}),
					i(10317, {	-- Pattern: Pink Mageweave Shirt (RECIPE!)
						isLimited = true,
					}),
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			-- #if NOT ANYCLASSIC
			-- TODO: Finish this part.
			n(12793, {	-- Brave Stonehide <Accessories Quartermaster>
				coord = { 38.2, 72.6, ORGRIMMAR },
				races = HORDE_ONLY,
				groups = {
					moh(1, i(15199)),	-- Stone Guard's Herald
					moh(1, i(15197)),	-- Scout's Tabard
					un(REMOVED_FROM_GAME, i(18834)),	-- Insignia of the Horde (Warrior)
					un(REMOVED_FROM_GAME, i(18845)),	-- Insignia of the Horde (Shaman)
					un(REMOVED_FROM_GAME, i(18846)),	-- Insignia of the Horde (Hunter)
					un(REMOVED_FROM_GAME, i(18849)),	-- Insignia of the Horde (Rogue)
					un(REMOVED_FROM_GAME, i(18850)),	-- Insignia of the Horde (Mage)
					un(REMOVED_FROM_GAME, i(18851)),	-- Insignia of the Horde (Priest)
					un(REMOVED_FROM_GAME, i(18852)),	-- Insignia of the Horde (Warlock)
					un(REMOVED_FROM_GAME, i(18853)),	-- Insignia of the Horde (Druid)
					un(REMOVED_FROM_GAME, i(15200)),	-- Senior Sergeant's Insignia
					un(REMOVED_FROM_GAME, i(18428)),	-- Senior Sergeant's Insignia
					un(REMOVED_FROM_GAME, i(16335)),	-- Senior Sergeant's Insignia
					un(REMOVED_FROM_GAME, i(44957)),	-- Greater Inscription of the Gladiator
				},
			}),
			-- #else
			n(12793, {	-- Brave Stonehide <Officer Accessories Quartermaster>
				-- #if BEFORE TBC
				description = [[~L.FOUND_WITHIN_THE_HALL_OF_LEGENDS_DESCRIPTION]],
				maps = { ORGRIMMAR },
				-- #endif
				coords = {
					-- #if AFTER CATA
					{ 37.8, 72.1, ORGRIMMAR },
					-- #else
					{ 40.6, 69.5, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(18607),	-- Horde Battle Standard
					i(15199),	-- Stone Guard's Herald
					i(18839),	-- Combat Healing Potion
					i(18841),	-- Combat Mana Potion
				},
			}),
			-- #endif
			n(46742, {	-- Brunda
				coord = { 54.6, 50.6, ORGRIMMAR },
				races = HORDE_ONLY,
				timeline = { ADDED_4_0_1 },
				sym = {{ "sub", "common_vendor", 4615 }},	-- Katrina Alliestar <Herbalism Supplies> [TBC+] / <Herbalism Supplier>
				groups = {
					i(3422),	-- Beautiful Wildflowers
					i(3420),	-- Black Rose
					i(3424),	-- Bouquet of Black Roses
					i(3423),	-- Bouquet of White Roses
					i(3419),	-- Red Rose
					i(3421),	-- Simple Wildflowers
				},
			}),
			n(179897, {	-- Ca'nees
				coord = { 40.0, 61.0, ORGRIMMAR },
				timeline = { ADDED_9_1_0 },
				races = HORDE_ONLY,
				groups = {
					i(187009),	-- Dazzling Spectacles
					i(186092),	-- Historical Perspective Shifters
					i(186091),	-- Onyx Glare-Reducers
					i(186090),	-- Simple Glasses
					i(187010),	-- Tasteful Eyeglasses
				},
			}),
			n(50477, {	-- Champion Uru'zin <Darkspear Quartermaster>
				coord = { 49.9, 58.1, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = {
					i(64912, { minReputation = { FACTION_DARKSPEAR_TROLLS, EXALTED } }),	-- Darkspear Cape
					i(64911, { minReputation = { FACTION_DARKSPEAR_TROLLS, EXALTED } }),	-- Darkspear Mantle
					i(67536, { minReputation = { FACTION_DARKSPEAR_TROLLS, REVERED } }),	-- Darkspear Satchel
					i(64913, { minReputation = { FACTION_DARKSPEAR_TROLLS, EXALTED } }),	-- Darkspear Shroud
					i(45582, { timeline = { ADDED_3_1_0 } }),	-- Darkspear Tabard
				},
			}),
			n(69333, {	-- Disciple Jusi <Huojin Quartermaster>
				coord = { 68.6, 40.2, ORGRIMMAR },
				timeline = { ADDED_5_2_0 },
				races = HORDE_ONLY,
				groups = {
					i(83080, {	-- Huojin Tabard
						timeline = { ADDED_5_0_4 },
					}),
					i(92070, {	-- Huojin Satchel
						minReputation = { FACTION_HUOJIN_PANDAREN, REVERED },
						timeline = { ADDED_5_1_0 },
					}),
				},
			}),
			n(24520, {	-- Doris Volanthius <Armor Quartermaster>	-- BC Vendor for Trinkets
				-- The NPC ID got reused many times. This is the BC Version, items listed under PvP>BC
				coord = { 38.8, 69.8, ORGRIMMAR },
				timeline = { ADDED_2_3_0 },
				races = HORDE_ONLY,
				u = REMOVED_FROM_GAME,
			}),
			n(46593, {	-- Doris Volanthius Original CATA S9 ELITE VENDOR Horde
				coord = { 38.8, 69.8, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				u = REMOVED_FROM_GAME,
			}),
			n(54657, {	-- Doris Volanthius <Vicious Gladiator>
				coord = { 38.8, 69.8, ORGRIMMAR },
				timeline = { ADDED_4_3_0 },
				races = HORDE_ONLY,
				sym = {
					{"sub", "pvp_gear_base", EXPANSION.CATA, SEASON_VICIOUS, PVP_GLADIATOR },
					{"merge"},	-- Subroutines are automatically finalized, so merge back for further processing
					{"pop"},	-- Discard the Set header and acquire the children.
					{"exclude", "headerID", NECK, FINGER, TRINKET },	-- Exclude Neck, Finger and Trinkets
				},
			}),
			n(44918, {	-- Drakma <Wind Rider Keeper>
				coord = { 48.0, 58.6, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
				groups = {
					i(25477),	-- Swift Red Wind Rider (MOUNT!)
					i(25531),	-- Swift Green Wind Rider (MOUNT!)
					i(25532),	-- Swift Yellow Wind Rider (MOUNT!)
					i(25533),	-- Swift Purple Wind Rider (MOUNT!)
					i(25474),	-- Tawny Wind Rider (MOUNT!)
					i(25475),	-- Blue Wind Rider (MOUNT!)
					i(25476),	-- Green Wind Rider (MOUNT!)
				},
			}),
			n(3367, {	-- Felika <Trade Supplies>
				description = [[~L.THIS_NPC_WALKS_BETWEEN_THE_VALLEY_OF_WISDOM_DESCRIPTION]],
				coords = {
					-- #if AFTER CATA
					{ 48.4, 47.8, ORGRIMMAR },
					{ 52.6, 64.6, ORGRIMMAR },
					-- #else
					{ 46.5, 36.6, ORGRIMMAR },
					{ 50.8, 58.7, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					applyclassicphase(TBC_PHASE_ONE, i(20856, {	-- Design: Heavy Golden Necklace of Battle (RECIPE!)
						timeline = { ADDED_2_0_5 },
						isLimited = true,
					})),
				},
			}),
			n(133261, {	-- Feng Su <Cooking Trainer>
				coord = { 41.0, 79.4, ORGRIMMAR },
				timeline = { ADDED_7_3_5 },
				races = HORDE_ONLY,
				groups = {
					i(21219),	-- Recipe: Sagefish Delight (RECIPE!)
					i(21099),	-- Recipe: Smoked Sagefish (RECIPE!)
				},
			}),
			-- #if NOT ANYCLASSIC
			n(12795, {	-- First Sergeant Hola'mahi <Legacy Armor Quartermaster>
				coord = { 38.2, 72.6, ORGRIMMAR },
				races = HORDE_ONLY,
				sym = {	-- High Warlord Armor
					SymSelector.select("CLASSIC_PVP_HORDE"),
					{ "pop" },
					{ "exclude", "headerID", WEAPONS },
					-- #if BEFORE WRATH
					{ "exclude", "f", TRINKET_F, NECK_F },
					-- #endif
				},
			}),
			-- #endif
			n(50323, {	-- Frizzo Villamar <Bilgewater Cartel Quartermaster>
				coord = { 50.0, 58.6, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = {
					i(64906, { minReputation = { FACTION_BILGEWATER_CARTEL, EXALTED } }),	-- Bilgewater Cape
					i(64884),	-- Bilgewater Cartel Tabard
					i(64907, { minReputation = { FACTION_BILGEWATER_CARTEL, EXALTED } }),	-- Bilgewater Mantle
					i(67525, { minReputation = { FACTION_BILGEWATER_CARTEL, REVERED } }),	-- Bilgewater Satchel
					i(64905, { minReputation = { FACTION_BILGEWATER_CARTEL, EXALTED } }),	-- Bilgewater Shroud
				},
			}),
			n(261262, {	-- Gabbi <Promotional Decor Resupply>
				description = [[~L.THIS_VENDOR_SELLS_ADDITIONAL_COPIES_OF_THE_PROMOTIONAL_DESCRIPTION]],
				coord = { 48.4, 81.0, ORGRIMMAR },
				races = HORDE_ONLY,
				timeline = { ADDED_12_0_0 },
			}),
			n(52036, pvp({	-- Galra <Honor Heirlooms>
				coord = { 38.0, 70.8, ORGRIMMAR },
				timeline = { ADDED_4_0_6 },
				races = HORDE_ONLY,
				groups = {
					moh(8, i(122375, {	-- Aged Pauldrons of The Five Thunders
						timeline = { ADDED_6_1_0 },
					})),
					moh(12, i(122338, {	-- Ancient Heirloom Armor Casing
						timeline = { ADDED_6_1_0 },
					})),
					moh(14, i(122339, {	-- Ancient Heirloom Scabbard
						timeline = { ADDED_6_1_0 },
					})),
					moh(10, i(122369, {	-- Battleworn Thrash Blade
						timeline = { ADDED_6_1_0 },
					})),
					moh(8, i(122376, {	-- Exceptional Stormshroud Shoulders
						timeline = { ADDED_6_1_0 },
					})),
					moh(8, i(122378, {	-- Exquisite Sunderseer Mantle
						timeline = { ADDED_6_1_0 },
					})),
					moh(4, i(122370, {	-- Inherited Insignia of the Horde
						timeline = { ADDED_6_1_0 },
					})),
					moh(4, i(122530, {	-- Inherited Mark of Tyranny
						timeline = { ADDED_6_1_0 },
					})),
					moh(10, i(122368, {	-- Grand Staff of Jordan
						timeline = { ADDED_6_1_0 },
					})),
					moh(8, i(122377, {	-- Lasting Feralheart Spaulders
						timeline = { ADDED_6_1_0 },
					})),
					moh(8, i(122373, {	-- Pristine Lightforge Spaulders
						timeline = { ADDED_6_1_0 },
					})),
					moh(8, i(122374, {	-- Prized Beastmaster's Mantle
						timeline = { ADDED_6_1_0 },
					})),
					moh(10, i(122365, {	-- Reforged Truesilver Champion
						timeline = { ADDED_6_1_0 },
					})),
					moh(10, i(122364, {	-- Sharpened Scarlet Kris
						timeline = { ADDED_6_1_0 },
					})),
					moh(8, i(122372, {	-- Strengthened Stockade Pauldrons
						timeline = { ADDED_6_1_0 },
					})),
					moh(10, i(122367, {	-- The Blessed Hammer of Grace
						timeline = { ADDED_6_1_0 },
					})),
					moh(10, i(122366, {	-- Upgraded Dwarven Hand Cannon
						timeline = { ADDED_6_1_0 },
					})),

					-- Old Heirlooms
					i(93886, {	-- Adorned Beastmaster's Mantle
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(44102, {	-- Aged Pauldrons of The Five Thunders
						timeline = { REMOVED_6_1_0 },
					}),
					i(93851, {	-- Battle-Forged Truesilver Champion
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(93848, {	-- Battle-Hardened Thrash Blade
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(44096, {	-- Battleworn Thrash Blade
						timeline = { REMOVED_6_1_0 },
					}),
					i(93899, {	-- Bequeathed Insignia of the Alliance
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(93898, {	-- Bequeathed Insignia of the Horde
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(93852, {	-- Deadly Scarlet Kris
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(93849, {	-- Elder Staff of Jordan
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(44103, {	-- Exceptional Stormshroud Shoulders
						timeline = { REMOVED_6_1_0 },
					}),
					i(44107, {	-- Exquisite Sunderseer Mantle
						timeline = { REMOVED_6_1_0 },
					}),
					i(93894, {	-- Immaculate Lightforge Spaulders
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(44098, {	-- Inherited Insignia of the Alliance
						timeline = { REMOVED_6_1_0 },
					}),
					i(44097, {	-- Inherited Insignia of the Horde
						timeline = { REMOVED_6_1_0 },
					}),
					i(93900, {	-- Inherited Mark of Tyranny
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(44095, {	-- Grand Staff of Jordan
						timeline = { REMOVED_6_1_0 },
					}),
					i(44105, {	-- Lasting Feralheart Spaulders
						timeline = { REMOVED_6_1_0 },
					}),
					i(93861, {	-- Prestigious Sunderseer Mantle
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(44100, {	-- Pristine Lightforge Spaulders
						timeline = { REMOVED_6_1_0 },
					}),
					i(44101, {	-- Prized Beastmaster's Mantle
						timeline = { REMOVED_6_1_0 },
					}),
					i(44092, {	-- Reforged Truesilver Champion
						timeline = { REMOVED_6_1_0 },
					}),
					i(93895, {	-- Reinforced Stockade Pauldrons
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(44091, {	-- Sharpened Scarlet Kris
						timeline = { REMOVED_6_1_0 },
					}),
					i(93841, {	-- Smoothbore Dwarven Hand Cannon
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(44099, {	-- Strengthened Stockade Pauldrons
						timeline = { REMOVED_6_1_0 },
					}),
					i(93867, {	-- Superior Stormshroud Shoulders
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(44094, {	-- The Blessed Hammer of Grace
						timeline = { REMOVED_6_1_0 },
					}),
					i(93850, {	-- The Sanctified Hammer of Grace
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(44093, {	-- Upgraded Dwarven Hand Cannon
						timeline = { REMOVED_6_1_0 },
					}),
					i(93889, {	-- Venerated Pauldrons of The Five Thunders
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
					i(93866, {	-- Wild Feralheart Spaulders
						timeline = { ADDED_5_2_0, REMOVED_6_1_0 },
					}),
				},
			})),
			n(4043, {	-- Galthuk <Two-Handed Weapons Merchant>
				coord = {
					-- #if AFTER CATA
					76.0, 37.2, ORGRIMMAR,
					-- #else
					82.0, 18.6, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(2361, {	-- Battleworn Bludgeon
						timeline = { ADDED_11_0_5 },
					}),
					i(23346, {	-- Battleworn Claymore
						timeline = { ADDED_10_1_7 },
					}),
					i(52557, {	-- Battleworn Hammer
						timeline = { ADDED_10_1_7 },
					}),
					i(2523),	-- Bullova
					i(2521),	-- Flamberge
					i(2531),	-- Great Axe
					i(73210, {	-- Trainee's Sword
						timeline = { ADDED_10_0_7 },
					}),
					i(2525),	-- War Hammer
					i(2533),	-- War Maul
					i(57244, {	-- Warder's Spear
						timeline = { ADDED_10_1_7 },
					}),
					i(12282, {	-- Worn Battleaxe
						timeline = { ADDED_10_1_7 },
					}),
					i(49778, {	-- Worn Greatsword
						timeline = { ADDED_10_1_7 },
					}),
					i(57243, {	-- Worn Spear
						timeline = { ADDED_10_1_7 },
					}),
					i(52532, {	-- Worn Wood Chopper
						timeline = { ADDED_10_1_7 },
					}),
					i(2529),	-- Zweihander
				},
			}),
			n(5188, {	-- Garyl <Tabard Vendor>
				coord =
				-- #if AFTER 10.0.5
				{ 46.4, 79.4, ORGRIMMAR },	-- moved due to Trading Post
				-- #elseif AFTER CATA
				{ 47.6, 75.6, ORGRIMMAR },
				-- #else
				{ 43.8, 74.6, ORGRIMMAR },
				-- #endif
				races = HORDE_ONLY,
				sym = {
					{"select", "itemID",
					31779,	-- Aldor Tabard
					31804,	-- Cenarion Expedition Tabard
					36941,	-- Competitor's Tabard
					31776,	-- Consortium Tabard
					19031,	-- Frostwolf Battle Tabard
					31404,	-- Green Trophy Tabard of the Illidari
					31777,	-- Keepers of Time Tabard
					31778,	-- Lower City Tabard
					31773,	-- Mag'har Tabard
					43300,	-- Loremaster's Colors
					32828,	-- Ogri'la Tabard
					31405,	-- Purple Trophy Tabard of the Illidari
					15197,	-- Scout's Tabard
					31780,	-- Scryers Tabard
					31781,	-- Sha'tar Tabard
					32445,	-- Skyguard Tabard
					31775,	-- Sporeggar Tabard
					15199,	-- Stone Guard's Herald
					43349,	-- Tabard of Brute Force
					49054,	-- Tabard of Conquest (H)
					35280,	-- Tabard of Summer Flames
					35279,	-- Tabard of Summer Skies
					40643,	-- Tabard of the Achiever
					43348,	-- Tabard of the Explorer
					35221,	-- Tabard of the Shattered Sun
					24004,	-- Thrallmar Tabard (H)
					19505,	-- Warsong Battle Tabard (H)
					},
				},
				groups = {
					i(5976),	-- Guild Tabard
				},
			}),
			n(3358, {	-- Gorina <Mining Supplies>
				coords = {
					-- #if AFTER CATA
					{ 72.67, 35.78, ORGRIMMAR },
					-- #else
					{ 73.2, 26.6, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {{ "sub", "common_vendor", 4599 }},	-- Sarah Killan <Mining Supplies>
			}),
			n(46555, {	-- Gunra <Justice Quartermaster>
				coord = { 48.4, 71.6, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
				groups = TIER_TWELVE_GROUPS,
				-- #if AFTER 4.2.0
				description = [[~L.SELLS_GEAR_RELATED_TO_CATACLYSM_RAID_TIER_FIRELANDS_DESCRIPTION]],
				-- #endif
			}),
			n(3335, {	-- Hagrus <Reagents>
				coords = {
					-- #if AFTER CATA
					{ 45.6, 39.0, 86 },	-- The Drag
					-- #else
					{ 46.2, 46.6, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(5643, {	-- Recipe: Great Rage Potion (RECIPE!)
						isLimited = true,
					}),
					i(5640, {	-- Recipe: Rage Potion (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3316, {	-- Handor <Cloth & Leather Armor Merchant>
				coords = {
					-- #if AFTER CATA
					{ 60.8, 54.0, ORGRIMMAR },
					-- #else
					{ 62.8, 44.8, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CUIRBOULLI,	-- Cuirboulli
						SymSelector.VENDOR_EMBROIDERED,	-- Embroidered
						SymSelector.VENDOR_PADDED,	-- Padded
						SymSelector.VENDOR_REINFORCED_LEATHER,	-- Reinforced Leather
						SymSelector.VENDOR_RUSSET,	-- Russet
						SymSelector.VENDOR_STUDDED,	-- Studded
					},
					{ "pop" },
					{ "select", "itemID",
						2463,	-- Studded Doublet
					},
				},
				groups = {
					i(12256, {	-- Cindercloth Leggings
						isLimited = true,
					}),
				},
			}),
			applyevent(EVENTS.WOW_ANNIVERSARY, n(110035, {	-- Historian Ju'pa
				coord = { 36.6, 74.6, ORGRIMMAR },
				timeline = { ADDED_7_1_0 },
				races = HORDE_ONLY,
			})),
			n(95057, {	-- Illidari Darkdealer
				coord = { 53.0, 56.5, ORGRIMMAR },
				timeline = { ADDED_7_0_3 },
				races = HORDE_ONLY,
				groups = {
					i(129096),	-- Battle-Mender's Dressing
					i(124069),	-- Felstone
					i(128805),	-- Potion of Fel Protection
				},
			}),
			n(46556, {	-- Jamus'Vaz <Valor Quartermaster>
				coord = { 48.6, 71.4, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
				groups = TIER_THIRTEEN_GROUPS,
				-- #if AFTER 4.3.0
				description = [[~L.SELLS_GEAR_RELATED_TO_CATACLYSM_RAID_TIER_DRAGON_DESCRIPTION]],
				-- #endif
			}),
			n(3410, {	-- Jin'sora <Bow Merchant>
				coord = { 77.8, 38.6, ORGRIMMAR },
				timeline = { REMOVED_4_0_3 },
				races = HORDE_ONLY,
				groups = {
					i(11303, {	-- Fine Shortbow
						isLimited = true,
					}),
					i(11307, {	-- Massive Longbow
						isLimited = true,
					}),
					i(11306, {	-- Sturdy Recurve
						isLimited = true,
					}),
				},
			}),
			n(254606, {	-- Joruh <Battleground Decor Specialist>
				coord = { 38.8, 72.0, ORGRIMMAR },
				timeline = { ADDED_11_2_7 },
				races = HORDE_ONLY,
				groups = pvp({
					-- Honor
					honor(1000, i(247756)),	-- Challenger's Dueling Flag (DECOR!)
					honor(2500, i(247750)),	-- Deephaul Crystal (DECOR!)
					honor(750, i(253170)),	-- Earthen Contender's Target (DECOR!)
					honor(1200, i(247760)),	-- Fortified Horde Banner (DECOR!)
					honor(600, i(247759)),	-- Horde Battlefield Banner (DECOR!)
					honor(1000, i(247745)),	-- Horde Dueling Flag (DECOR!)
					honor(5000, i(247727)),	-- Iron Dragonmaw Gate (DECOR!)
					honor(1000, i(247741)),	-- Kotmogu Orb of Power (DECOR!)
					honor(2000, i(247740)),	-- Kotmogu Pedestal (DECOR!)
					honor(300, i(247762)),	-- Netherstorm Battlefield Flag (DECOR!)
					honor(450, i(256896)),	-- Smoke Lamppost (DECOR!)
					honor(400, i(247761)),	-- Uncontested Battlefield Banner (DECOR!)
					honor(800, i(247747)),	-- Warsong Outriders Flag (DECOR!)
					-- Mark of Honor
					moh(5, i(247763)),	-- Berserker's Empowerment (DECOR!)
					moh(5, i(247769)),	-- Chaotic Empowerment (DECOR!)
					moh(5, i(247768)),	-- Guardian's Empowerment (DECOR!)
					moh(5, i(247765)),	-- Healer's Empowerment (DECOR!)
					moh(2, i(247770)),	-- Mysterious Empowerment (DECOR!)
					moh(5, i(247766)),	-- Runner's Empowerment (DECOR!)
				}),
			}),
			n(3322, {	-- Kaja <Bow & Rifle Vendor>
				coord = {
					-- #if AFTER CATA
					40.8, 49.6, ORGRIMMAR,
					-- #else
					52.2, 62.6, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(3024),	-- Bkp 2700 Enforcer
					i(3025),	-- Bkp 42 Ultra
					i(3027),	-- Heavy Recurve Bow
					i(2511),	-- Hunter's Boomstick
					i(3023),	-- Large Bore Blunderbuss
					i(2509),	-- Ornate Blunderbuss
					i(3026),	-- Reinforced Bow
					-- #if AFTER CATA
					i(11303, {	-- Fine Shortbow
						isLimited = true,
					}),
					i(11307, {	-- Massive Longbow
						isLimited = true,
					}),
					i(11306, {	-- Sturdy Recurve
						isLimited = true,
					}),
					-- #endif
				},
			}),
			n(48510, {	-- Kall Worthaton <Trike Dealer>
				coord = { 36.2, 86.6, ORGRIMMAR },
				-- Available to Goblins without faction requirements.
				minReputation = { FACTION_BILGEWATER_CARTEL, EXALTED },
				OnInit = [[function(t)
					if _.RaceIndex == ]] .. GOBLIN .. [[ then
						t.minReputation = nil;
					end
					return t;
				end]],
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
				groups = {
					i(62462, {	-- Goblin Turbo-Trike (MOUNT!)
						timeline = { ADDED_4_0_3 },
					}),
					i(62461, {	-- Goblin Trike (MOUNT!)
						timeline = { ADDED_4_0_3 },
					}),
				},
			}),
			n(3331, {	-- Kareth
				coord = {
					-- #if AFTER CATA
					41.4, 72.6, ORGRIMMAR,
					-- #else
					45.4, 55.6, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					2520,	-- Broadsword
					1198,	-- Claymore
					851,	-- Cutlass
					922,	-- Dacian Falx
					2024,	-- Espadon
					2528,	-- Falchion
					2207,	-- Jambiya
					2209,	-- Kris
					923,	-- Longsword
					2526,	-- Main Gauche
					2208,	-- Poniard
					2534,	-- Rondel
					2027,	-- Scimitar
				}},
			}),
			n(45551, {	-- Karizi Porkpatty <Cooking Supplies>
				coord = { 39.0, 85.6, ORGRIMMAR },
				timeline = { ADDED_4_0_1, REMOVED_7_3_5 },
				races = HORDE_ONLY,
				groups = {
					i(21219),	-- Recipe: Sagefish Delight (RECIPE!)
					i(21099),	-- Recipe: Smoked Sagefish (RECIPE!)
				},
			}),
			n(5816, {	-- Katis <Wand Merchant>
				coord = {
					-- #if AFTER CATA
					38.6, 46.4, ORGRIMMAR,
					-- #else
					44.4, 48.4, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(5239),	-- Blackbone Wand
					i(5210),	-- Burning Wand
					i(5236),	-- Combustible Wand
					i(5211),	-- Dusk Wand
					i(5209),	-- Gloom Wand
					i(5347),	-- Pestilent Wand
					i(5238),	-- Pitchwood Wand
					i(5208),	-- Smoldering Wand
				},
			}),
			n(168623, {	-- Kazak Darkscream <Warlock Trainer>
				coord = { 74.6, 47.2, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				groups = {
					i(189719, {	-- Tattered Collar of the Incubus
						timeline = { ADDED_9_2_0, REMOVED_10_0_5 },
					}),
					i(189720, {	-- Tattered Collar of the Succubus
						timeline = { ADDED_9_2_0, REMOVED_10_0_5 },
					}),
				},
			}),
			n(3359, {	-- Kiro <War Harness Maker>
				coord = {
					-- #if AFTER CATA
					66.8, 50.6, ORGRIMMAR,
					-- #else
					73.0, 42.0, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(6526),	-- Battle Harness
					i(6523),	-- Buckled Harness
					i(6525),	-- Grunt's Harness
					i(6524),	-- Studded Leather Harness
				},
			}),
			n(3346, {	-- Kithas <Enchanting Supplies>
				coords = {
					-- #if AFTER CATA
					{ 53.2, 48.8, ORGRIMMAR },
					-- #else
					{ 53.6, 38.0, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {
					{ "select","itemID",
						20753,	-- Formula: Lesser Wizard Oil (RECIPE!)
						20752,	-- Formula: Minor Mana Oil (RECIPE!)
						20758,	-- Formula: Minor Wizard Oil (RECIPE!)
						-- #if BEFORE CATA
						6342,	-- Formula: Enchant Chest - Minor Mana (RECIPE!)
						-- #endif
						22307,	-- Pattern: Enchanted Mageweave Pouch (RECIPE!)
					},
				},
				groups = appendGroups(COMMON_CATACLYSM_ENCHANTING_RECIPES, {
					i(67308, {	-- Formula: Enchanted Lantern (RECIPE!)
						timeline = { ADDED_4_0_3 },
						cost = { { "i", 52555, 20 }, },	-- 20x Hypnotic Dust
						races = HORDE_ONLY,
					}),
					i(6349, {	-- Formula: Enchant 2H Weapon - Lesser Intellect (RECIPE!)
						isLimited = true,
					}),
					i(6346, {	-- Formula: Enchant Chest - Lesser Mana (RECIPE!)
						isLimited = true,
					}),
				}),
			}),
			n(8122, {	-- Kizzak Sparks
				coord = {
					-- #if AFTER CATA
					57.8, 56.6, ORGRIMMAR,
					-- #else
					74.4, 27.2, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
					-- #if AFTER 10.1
					description = [[~L.THIS_NPC_IS_ONLY_AVAILABLE_ON_JULY_4TH_DESCRIPTION]],
					-- #else
					description = [[~L.THIS_NPC_IS_ONLY_AVAILABLE_ON_JULY_4TH_136FA_DESCRIPTION]],
					-- #endif
				groups = {
					i(8626),	-- Blue Sparkler
					i(8625),	-- White Sparkler
					i(8624),	-- Red Sparkler
				},
			}),
			n(3348, {	-- Kor'geld <Alchemy Supplies>
				coords = {
					-- #if AFTER CATA
					{ 55.6, 45.4, ORGRIMMAR },
					-- #else
					{ 56.2, 34.2, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(13478, {	-- Recipe: Elixir of Superior Defense (RECIPE!)
						isLimited = true,
					}),
					i(5642, {	-- Recipe: Free Action Potion (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3360, {	-- Koru
				coord = {
					-- #if AFTER CATA
					76.2, 37.6, ORGRIMMAR,
					-- #else
					81.4, 18.8, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					1197,	-- Giant Mace
					2030,	-- Gnarled Staff
					928,	-- Long Staff
					852,	-- Mace
					854,	-- Quarter Staff
				}},
				groups = {
					i(925),	-- Flail
					i(2028),	-- Hammer
					i(924),	-- Maul
					i(20981, {	-- Neophyte's Mace
						timeline = { ADDED_10_1_7 },
					}),
					i(2026),	-- Rock Hammer
				},
			}),
			n(34043, {	-- Lady Palanseer <Jewelcrafting Quartermaster>
				timeline = { ADDED_3_0_2, REMOVED_4_0_3 },
				races = HORDE_ONLY,
				groups = pvp({
					moh(1, i(28118, {	-- Brilliant Ornate Ruby
						timeline = { ADDED_2_0_1 },
					})),
					moh(1, i(28119, {	-- Smooth Ornate Dawnstone
						timeline = { ADDED_2_0_1 },
					})),
					moh(1, i(28120, {	-- Gleaming Ornate Dawnstone
						timeline = { ADDED_2_0_1, REMOVED_4_0_1 },
					})),
					moh(1, i(28123, {	-- Potent Ornate Topaz
						timeline = { ADDED_2_0_1 },
					})),
					moh(1, i(28362, {	-- Delicate Ornate Ruby
						timeline = { ADDED_2_0_1 },
					})),
					moh(1, i(28363, {	-- Deadly Ornate Topaz
						timeline = { ADDED_2_0_1 },
					})),
				}),
			}),
			-- #if NOT ANYCLASSIC
			-- TODO: Finish this part.
			n(12792, {	-- Lady Palanseer <Armor Quartermaster>
				timeline = { REMOVED_3_0_2 },
				races = HORDE_ONLY,
				groups = {
					un(REMOVED_FROM_GAME, i(28807)),	-- High Warlord's Chain Helm
					un(REMOVED_FROM_GAME, i(31646)),	-- High Warlord Ringmail Chestguard
					un(REMOVED_FROM_GAME, i(31647)),	-- High Warlord Ringmail Gloves
					un(REMOVED_FROM_GAME, i(31648)),	-- High Warlord Ringmail Headpiece
					un(REMOVED_FROM_GAME, i(31649)),	-- High Warlord Ringmail Legguards
					un(REMOVED_FROM_GAME, i(31650)),	-- High Warlord Ringmail Shoulders
					un(REMOVED_FROM_GAME, i(28846)),	-- High Warlord Mail Armor
					un(REMOVED_FROM_GAME, i(28847)),	-- High Warlord Mail Gauntlets
					un(REMOVED_FROM_GAME, i(28848)),	-- High Warlord Mail Helm
					un(REMOVED_FROM_GAME, i(28849)),	-- High Warlord Mail Leggings
					un(REMOVED_FROM_GAME, i(28850)),	-- High Warlord Mail Spaulders
					un(REMOVED_FROM_GAME, i(28805)),	-- High Warlord Chain Armor
					un(REMOVED_FROM_GAME, i(28806)),	-- High Warlord Chain Gauntlets
					un(REMOVED_FROM_GAME, i(28808)),	-- High Warlord Chain Leggings
					un(REMOVED_FROM_GAME, i(28809)),	-- High Warlord Chain Spaulders
					un(REMOVED_FROM_GAME, i(28841)),	-- High Warlord Linked Armor
					un(REMOVED_FROM_GAME, i(28842)),	-- High Warlord Linked Gauntlets
					un(REMOVED_FROM_GAME, i(28843)),	-- High Warlord Linked Helm
					un(REMOVED_FROM_GAME, i(28844)),	-- High Warlord Linked Leggings
					un(REMOVED_FROM_GAME, i(28845)),	-- High Warlord Linked Spaulders
					un(REMOVED_FROM_GAME, i(16518)),	-- Blood Guard's Mail Walker (1.4 till 1.11)
					un(REMOVED_FROM_GAME, i(16519)),	-- Blood Guard's Mail Grips(1.4 till 1.11)
					un(REMOVED_FROM_GAME, i(16521)),	-- Champion's Mail Helm(1.4 till 1.11)
					un(REMOVED_FROM_GAME, i(16522)),	-- Legionnaire's Mail Chestpiece (1.4 till 1.11)
					un(REMOVED_FROM_GAME, i(16523)),	-- Legionnaire's Mail Leggings (1.4 till 1.11)
					un(REMOVED_FROM_GAME, i(16524)),	-- Champion's Mail Shoulders(1.4 till 1.11)
					un(REMOVED_FROM_GAME, i(16494)),	-- Blood Guard's Dragonhide Boots
					un(REMOVED_FROM_GAME, i(16496)),	-- Blood Guard's Dragonhide Gauntlets
					un(REMOVED_FROM_GAME, i(16498)),	-- Blood Guard's Leather Treads
					un(REMOVED_FROM_GAME, i(16499)),	-- Blood Guard's Leather Vices
					un(REMOVED_FROM_GAME, i(16506)),	-- Champion's Leather Headguard
					un(REMOVED_FROM_GAME, i(16507)),	-- Champion's Leather Mantle
					un(REMOVED_FROM_GAME, i(16505)),	-- Legionnaire's Leather Hauberk
					un(REMOVED_FROM_GAME, i(16508)),	-- Legionnaire's Leather Leggings
					-- Champion's Regalia [Mage]
					un(REMOVED_FROM_GAME, i(16489)),	-- Champion's Silk Hood
					un(REMOVED_FROM_GAME, i(16492)),	-- Champion's Silk Shoulderpads
					un(REMOVED_FROM_GAME, i(16491)),	-- Legionnaire's Silk Robes
					un(REMOVED_FROM_GAME, i(16487)),	-- Blood Guard's Silk Gloves
					un(REMOVED_FROM_GAME, i(16490)),	-- Legionnaire's Silk Pants
					un(REMOVED_FROM_GAME, i(16485)),	-- Blood Guard's Silk Footwraps
					-- Champion's Threads [Warlock]
					un(REMOVED_FROM_GAME, i(17570)),	-- Champion's Dreadweave Hood
					un(REMOVED_FROM_GAME, i(17573)),	-- Champion's Dreadweave Shoulders
					un(REMOVED_FROM_GAME, i(17572)),	-- Legionnaire's Dreadweave Robe
					un(REMOVED_FROM_GAME, i(17577)),	-- Blood Guard's Dreadweave Gloves
					un(REMOVED_FROM_GAME, i(17571)),	-- Legionnaire's Dreadweave Leggings
					un(REMOVED_FROM_GAME, i(17576)),	-- Blood Guard's Dreadweave Boots
					-- Champion's Raiment [Priest]
					un(REMOVED_FROM_GAME, i(17610)),	-- Champion's Satin Cowl
					un(REMOVED_FROM_GAME, i(17613)),	-- Champion's Satin Shoulderpads
					un(REMOVED_FROM_GAME, i(17612)),	-- Legionnaire's Satin Vestments
					un(REMOVED_FROM_GAME, i(17617)),	-- Blood Guard's Satin Gloves
					un(REMOVED_FROM_GAME, i(17611)),	-- Legionnaire's Satin Trousers
					un(REMOVED_FROM_GAME, i(17616)),	-- Blood Guard's Satin Boots
					-- Champion's Sanctuary [Rogue]
					un(REMOVED_FROM_GAME, i(16503)),	-- Champion's Dragonhide Helm
					un(REMOVED_FROM_GAME, i(16501)),	-- Champion's Dragonhide Spaulders
					un(REMOVED_FROM_GAME, i(16504)),	-- Legionnaire's Dragonhide Breastplate
					un(REMOVED_FROM_GAME, i(16496)),	-- Blood Guard's Dragonhide Gauntlets
					un(REMOVED_FROM_GAME, i(16502)),	-- Legionnaire's Dragonhide Trousers
					un(REMOVED_FROM_GAME, i(16494)),	-- Blood Guard's Dragonhide Boots
					-- Champion's Battlegear [Warrior]
					un(REMOVED_FROM_GAME, i(16514)),	-- Champion's Plate Headguard
					un(REMOVED_FROM_GAME, i(16516)),	-- Champion's Plate Pauldrons
					un(REMOVED_FROM_GAME, i(16513)),	-- Legionnaire's Plate Armor
					un(REMOVED_FROM_GAME, i(16510)),	-- Blood Guard's Plate Gloves
					un(REMOVED_FROM_GAME, i(16515)),	-- Legionnaire's Plate Legguards
					un(REMOVED_FROM_GAME, i(16509)),	-- Blood Guard's Plate Boots
					-- Champion's Pursuit [Hunter]
					un(REMOVED_FROM_GAME, i(16526)),	-- Champion's Chain Headguard
					un(REMOVED_FROM_GAME, i(16528)),	-- Champion's Chain Pauldrons
					un(REMOVED_FROM_GAME, i(16525)),	-- Legionnaire's Chain Breastplate
					un(REMOVED_FROM_GAME, i(16530)),	-- Blood Guard's Chain Gauntlets
					un(REMOVED_FROM_GAME, i(16527)),	-- Legionnaire's Chain Leggings
					un(REMOVED_FROM_GAME, i(16531)),	-- Blood Guard's Chain Boots
				},
			}),
			-- #else
			n(12792, {	-- Lady Palanseer <Armor Quartermaster>
				description = [[~L.FOUND_WITHIN_THE_HALL_OF_LEGENDS_DESCRIPTION]],
				timeline = { REMOVED_3_0_2 },
				races = HORDE_ONLY,
				groups = {
					i(22860, {	-- Blood Guard's Silk Walkers (60)
						classes = { MAGE },
					}),
					i(22858, {	-- Blood Guard's Plate Greaves (60)
						classes = { WARRIOR },
					}),
					i(22857, {	-- Blood Guard's Mail Greaves (60)
						classes = { SHAMAN },
					}),
					i(22855, {	-- Blood Guard's Dreadweave Walkers (60)
						classes = { WARLOCK },
					}),
					i(22859, {	-- Blood Guard's Satin Walkers (60)
						classes = { PRIEST },
					}),
					i(22852, {	-- Blood Guard's Dragonhide Treads (60)
						classes = { DRUID },
					}),
					i(22856, {	-- Blood Guard's Leather Walkers (60)
						classes = { ROGUE },
					}),
					i(22843, {	-- Blood Guard's Chain Greaves (60)
						classes = { HUNTER },
					}),
					i(16485, {	-- Blood Guard's Silk Footwraps (58)
						classes = { MAGE },
					}),
					i(17576, {	-- Blood Guard's Dreadweave Boots (58)
						classes = { WARLOCK },
					}),
					i(16509, {	-- Blood Guard's Plate Boots (58)
						classes = { WARRIOR },
					}),
					i(16531, {	-- Blood Guard's Chain Boots (58)
						classes = { HUNTER },
					}),
					i(17616, {	-- Blood Guard's Satin Boots (58)
						classes = { PRIEST },
					}),
					i(16518, {	-- Blood Guard's Mail Walkers (58)
						classes = { SHAMAN },
					}),
					i(16498, {	-- Blood Guard's Leather Treads (58)
						classes = { ROGUE },
					}),
					i(16494, {	-- Blood Guard's Dragonhide Boots (58)
						classes = { DRUID },
					}),
					i(16530, {	-- Blood Guard's Chain Gauntlets
						classes = { HUNTER },
					}),
					i(22862, {	-- Blood Guard's Chain Vices
						classes = { HUNTER },
					}),
					i(16496, {	-- Blood Guard's Dragonhide Gauntlets
						classes = { DRUID },
					}),
					i(22863, {	-- Blood Guard's Dragonhide Grips
						classes = { DRUID },
					}),
					i(17577, {	-- Blood Guard's Dreadweave Gloves
						classes = { WARLOCK },
					}),
					i(22865, {	-- Blood Guard's Dreadweave Handwraps
						classes = { WARLOCK },
					}),
					i(22864, {	-- Blood Guard's Leather Grips
						classes = { ROGUE },
					}),
					i(16499, {	-- Blood Guard's Leather Vices
						classes = { ROGUE },
					}),
					i(16519, {	-- Blood Guard's Mail Grips
						classes = { SHAMAN },
					}),
					i(22867, {	-- Blood Guard's Mail Vices
						classes = { SHAMAN },
					}),
					i(22868, {	-- Blood Guard's Plate Gauntlets
						classes = { WARRIOR },
					}),
					i(16510, {	-- Blood Guard's Plate Gloves
						classes = { WARRIOR },
					}),
					i(17617, {	-- Blood Guard's Satin Gloves
						classes = { PRIEST },
					}),
					i(22869, {	-- Blood Guard's Satin Handwraps
						classes = { PRIEST },
					}),
					i(16487, {	-- Blood Guard's Silk Gloves
						classes = { MAGE },
					}),
					i(22870, {	-- Blood Guard's Silk Handwraps
						classes = { MAGE },
					}),
					i(16525, {	-- Legionnaire's Chain Breastplate
						classes = { HUNTER },
					}),
					i(22874, {	-- Legionnaire's Chain Hauberk
						classes = { HUNTER },
					}),
					i(16504, {	-- Legionnaire's Dragonhide Breastplate
						classes = { DRUID },
					}),
					i(22877, {	-- Legionnaire's Dragonhide Chestpiece
						classes = { DRUID },
					}),
					i(17572, {	-- Legionnaire's Dreadweave Robe
						classes = { WARLOCK },
					}),
					i(22884, {	-- Legionnaire's Dreadweave Tunic
						classes = { WARLOCK },
					}),
					i(22879, {	-- Legionnaire's Leather Chestpiece
						classes = { ROGUE },
					}),
					i(16505, {	-- Legionnaire's Leather Hauberk
						classes = { ROGUE },
					}),
					i(16522, {	-- Legionnaire's Mail Chestpiece
						classes = { SHAMAN },
					}),
					i(22876, {	-- Legionnaire's Mail Hauberk
						classes = { SHAMAN },
					}),
					i(16513, {	-- Legionnaire's Plate Armor
						classes = { WARRIOR },
					}),
					i(22872, {	-- Legionnaire's Plate Hauberk
						classes = { WARRIOR },
					}),
					i(22885, {	-- Legionnaire's Satin Tunic
						classes = { PRIEST },
					}),
					i(17612, {	-- Legionnaire's Satin Vestments
						classes = { PRIEST },
					}),
					i(16491, {	-- Legionnaire's Silk Robes
						classes = { MAGE },
					}),
					i(22886, {	-- Legionnaire's Silk Tunic
						classes = { MAGE },
					}),
					i(16527, {	-- Legionnaire's Chain Leggings
						classes = { HUNTER },
					}),
					i(22875, {	-- Legionnaire's Chain Legguards
						classes = { HUNTER },
					}),
					i(22878, {	-- Legionnaire's Dragonhide Leggings
						classes = { DRUID },
					}),
					i(16502, {	-- Legionnaire's Dragonhide Trousers
						classes = { DRUID },
					}),
					i(17571, {	-- Legionnaire's Dreadweave Leggings
						classes = { WARLOCK },
					}),
					i(22881, {	-- Legionnaire's Dreadweave Legguards
						classes = { WARLOCK },
					}),
					i(16508, {	-- Legionnaire's Leather Leggings
						classes = { ROGUE },
					}),
					i(22880, {	-- Legionnaire's Leather Legguards
						classes = { ROGUE },
					}),
					i(16523, {	-- Legionnaire's Mail Leggings
						classes = { SHAMAN },
					}),
					i(22887, {	-- Legionnaire's Mail Legguards
						classes = { SHAMAN },
					}),
					i(22873, {	-- Legionnaire's Plate Leggings
						classes = { WARRIOR },
					}),
					i(16515, {	-- Legionnaire's Plate Legguards
						classes = { WARRIOR },
					}),
					i(22882, {	-- Legionnaire's Satin Legguards
						classes = { PRIEST },
					}),
					i(17611, {	-- Legionnaire's Satin Trousers
						classes = { PRIEST },
					}),
					i(22883, {	-- Legionnaire's Silk Legguards
						classes = { MAGE },
					}),
					i(16490, {	-- Legionnaire's Silk Pants
						classes = { MAGE },
					}),
					i(16526, {	-- Champion's Chain Headguard
						classes = { HUNTER },
					}),
					i(23251, {	-- Champion's Chain Helm
						classes = { HUNTER },
					}),
					i(23253, {	-- Champion's Dragonhide Headguard
						classes = { DRUID },
					}),
					i(16503, {	-- Champion's Dragonhide Helm
						classes = { DRUID },
					}),
					i(23255, {	-- Champion's Dreadweave Cowl
						classes = { WARLOCK },
					}),
					i(17570, {	-- Champion's Dreadweave Hood
						classes = { WARLOCK },
					}),
					i(16506, {	-- Champion's Leather Headguard
						classes = { ROGUE },
					}),
					i(23257, {	-- Champion's Leather Helm
						classes = { ROGUE },
					}),
					i(23259, {	-- Champion's Mail Headguard
						classes = { SHAMAN },
					}),
					i(16521, {	-- Champion's Mail Helm
						classes = { SHAMAN },
					}),
					i(16514, {	-- Champion's Plate Headguard
						classes = { WARRIOR },
					}),
					i(23244, {	-- Champion's Plate Helm
						classes = { WARRIOR },
					}),
					i(17610, {	-- Champion's Satin Cowl
						classes = { PRIEST },
					}),
					i(23261, {	-- Champion's Satin Hood
						classes = { PRIEST },
					}),
					i(23263, {	-- Champion's Silk Cowl
						classes = { MAGE },
					}),
					i(16489, {	-- Champion's Silk Hood
						classes = { MAGE },
					}),
					i(23264, {	-- Champion's Silk Mantle
						classes = { MAGE },
					}),
					i(23256, {	-- Champion's Dreadweave Spaulders
						classes = { WARLOCK },
					}),
					i(23243, {	-- Champion's Plate Shoulders
						classes = { WARRIOR },
					}),
					i(23258, {	-- Champion's Leather Shoulders
						classes = { ROGUE },
					}),
					i(17573, {	-- Champion's Dreadweave Shoulders
						classes = { WARLOCK },
					}),
					i(16516, {	-- Champion's Plate Pauldrons
						classes = { WARRIOR },
					}),
					i(16492, {	-- Champion's Silk Shoulderpads
						classes = { MAGE },
					}),
					i(23260, {	-- Champion's Mail Pauldrons
						classes = { SHAMAN },
					}),
					i(16528, {	-- Champion's Chain Pauldrons
						classes = { HUNTER },
					}),
					i(23254, {	-- Champion's Dragonhide Shoulders
						classes = { DRUID },
					}),
					i(17613, {	-- Champion's Satin Shoulderpads
						classes = { PRIEST },
					}),
					i(16524, {	-- Champion's Mail Shoulders
						classes = { SHAMAN },
					}),
					i(16507, {	-- Champion's Leather Mantle
						classes = { ROGUE },
					}),
					i(16501, {	-- Champion's Dragonhide Spaulders
						classes = { DRUID },
					}),
					i(23262, {	-- Champion's Satin Mantle
						classes = { PRIEST },
					}),
					i(23252, {	-- Champion's Chain Shoulders
						classes = { HUNTER },
					}),
					i(16571, {	-- General's Chain Gloves
						classes = { HUNTER },
					}),
					i(16555, {	-- General's Dragonhide Gloves
						classes = { DRUID },
					}),
					i(17588, {	-- General's Dreadweave Gloves
						classes = { WARLOCK },
					}),
					i(16560, {	-- General's Leather Mitts
						classes = { ROGUE },
					}),
					i(16574, {	-- General's Mail Gauntlets
						classes = { SHAMAN },
					}),
					i(16548, {	-- General's Plate Gauntlets
						classes = { WARRIOR },
					}),
					i(17620, {	-- General's Satin Gloves
						classes = { PRIEST },
					}),
					i(16540, {	-- General's Silk Handguards
						classes = { MAGE },
					}),
					i(16567, {	-- General's Chain Legguards
						classes = { HUNTER },
					}),
					i(16552, {	-- General's Dragonhide Leggings
						classes = { DRUID },
					}),
					i(17593, {	-- General's Dreadweave Pants
						classes = { WARLOCK },
					}),
					i(16564, {	-- General's Leather Legguards
						classes = { ROGUE },
					}),
					i(16579, {	-- General's Mail Leggings
						classes = { SHAMAN },
					}),
					i(16543, {	-- General's Plate Leggings
						classes = { WARRIOR },
					}),
					i(17625, {	-- General's Satin Leggings
						classes = { PRIEST },
					}),
					i(16534, {	-- General's Silk Trousers
						classes = { MAGE },
					}),
					i(16569, {	-- General's Chain Boots
						classes = { HUNTER },
					}),
					i(16554, {	-- General's Dragonhide Boots
						classes = { DRUID },
					}),
					i(17586, {	-- General's Dreadweave Boots
						classes = { WARLOCK },
					}),
					i(16558, {	-- General's Leather Treads
						classes = { ROGUE },
					}),
					i(16573, {	-- General's Mail Boots
						classes = { SHAMAN },
					}),
					i(16545, {	-- General's Plate Boots
						classes = { WARRIOR },
					}),
					i(17618, {	-- General's Satin Boots
						classes = { PRIEST },
					}),
					i(16539, {	-- General's Silk Boots
						classes = { MAGE },
					}),
					i(16566, {	-- Warlord's Chain Helmet
						classes = { HUNTER },
					}),
					i(16550, {	-- Warlord's Dragonhide Helmet
						classes = { DRUID },
					}),
					i(17591, {	-- Warlord's Dreadweave Hood
						classes = { WARLOCK },
					}),
					i(16561, {	-- Warlord's Leather Helm
						classes = { ROGUE },
					}),
					i(16578, {	-- Warlord's Mail Helm
						classes = { SHAMAN },
					}),
					i(16542, {	-- Warlord's Plate Headpiece
						classes = { WARRIOR },
					}),
					i(17623, {	-- Warlord's Satin Cowl
						classes = { PRIEST },
					}),
					i(16533, {	-- Warlord's Silk Cowl
						classes = { MAGE },
					}),
					i(16565, {	-- Warlord's Chain Chestpiece
						classes = { HUNTER },
					}),
					i(16549, {	-- Warlord's Dragonhide Hauberk
						classes = { DRUID },
					}),
					i(17592, {	-- Warlord's Dreadweave Robe
						classes = { WARLOCK },
					}),
					i(16563, {	-- Warlord's Leather Breastplate
						classes = { ROGUE },
					}),
					i(16577, {	-- Warlord's Mail Armor
						classes = { SHAMAN },
					}),
					i(16541, {	-- Warlord's Plate Armor
						classes = { WARRIOR },
					}),
					i(17624, {	-- Warlord's Satin Robes
						classes = { PRIEST },
					}),
					i(16535, {	-- Warlord's Silk Raiment
						classes = { MAGE },
					}),
					i(16568, {	-- Warlord's Chain Shoulders
						classes = { HUNTER },
					}),
					i(16551, {	-- Warlord's Dragonhide Epaulets
						classes = { DRUID },
					}),
					i(17590, {	-- Warlord's Dreadweave Mantle
						classes = { WARLOCK },
					}),
					i(16562, {	-- Warlord's Leather Spaulders
						classes = { ROGUE },
					}),
					i(16580, {	-- Warlord's Mail Spaulders
						classes = { SHAMAN },
					}),
					i(16544, {	-- Warlord's Plate Shoulders
						classes = { WARRIOR },
					}),
					i(17622, {	-- Warlord's Satin Mantle
						classes = { PRIEST },
					}),
					i(16536, {	-- Warlord's Silk Amice
						classes = { MAGE },
					}),
				},
			}),
			-- #endif
			n(34043, {	-- Lady Palanseer <Jewelcrafting Quartermaster>
				timeline = { ADDED_3_0_3, REMOVED_4_0_3 },
				races = HORDE_ONLY,
				groups = pvp({
					-- #if BEFORE CATA
					i(41563),	-- Design: Durable Huge Citrine (RECIPE!)
					i(41564),	-- Design: Empowered Huge Citrine (RECIPE!)
					i(41565),	-- Design: Lucent Huge Citrine (RECIPE!)
					i(41575),	-- Design: Mysterious Shadow Crystal (RECIPE!)
					i(41559),	-- Design: Mystic Sun Crystal (RECIPE!)
					i(41573),	-- Design: Opaque Dark Jade (RECIPE!)
					i(41566),	-- Design: Resplendent Huge Citrine (RECIPE!)
					i(41569),	-- Design: Shattered Dark Jade (RECIPE!)
					i(41572),	-- Design: Steady Dark Jade (RECIPE!)
					i(41560),	-- Design: Stormy Chalcedony (RECIPE!)
					i(41570),	-- Design: Tense Dark Jade (RECIPE!)
					i(41571),	-- Design: Turbid Dark Jade (RECIPE!)
					-- #else
					i(41564),	-- Design: Lucent Huge Citrine (RECIPE!)
					i(41565),	-- Design: Lucent Huge Citrine (RECIPE!)
					i(41575),	-- Design: Mysterious Shadow Crystal (RECIPE!)
					i(41559),	-- Design: Mystic Sun Crystal (RECIPE!)
					i(41570),	-- Design: Radiant Dark Jade (RECIPE!)
					i(41566),	-- Design: Resplendent Huge Citrine (RECIPE!)
					i(41569),	-- Design: Shattered Dark Jade (RECIPE!)
					i(41572),	-- Design: Steady Dark Jade (RECIPE!)
					i(41560),	-- Design: Stormy Chalcedony (RECIPE!)
					i(41571),	-- Design: Turbid Dark Jade (RECIPE!)
					i(41573),	-- Design: Turbid Dark Jade (RECIPE!)
					i(41563),	-- Design: Willful Huge Citrine (RECIPE!)
					-- #endif
				}),
			}),
			n(133239, {	-- Leyweaver Aurielle
				coord = { 38.2, 86.8, ORGRIMMAR },
				timeline = { ADDED_7_3_5 },
				races = HORDE_ONLY,
				sym = {
					{"sub", "common_recipes_vendor", 3364},	-- Borya <Tailoring Supplies>
				},
				groups = {
					i(6270, {	-- Pattern: Blue Linen Vest (RECIPE!)
						isLimited = true,
					}),
					i(6274, {	-- Pattern: Blue Overalls (RECIPE!)
						isLimited = true,
					}),
					i(10314, {	-- Pattern: Lavender Mageweave Shirt (RECIPE!)
						isLimited = true,
					}),
					i(10317, {	-- Pattern: Pink Mageweave Shirt (RECIPE!)
						isLimited = true,
					}),
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(45558, {	-- Lizna Goldweaver <Tailoring Supplies> (removed 7.3.5? when embassy took over)
				coord = { 41.0, 79.8, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				-- #if AFTER 7.3.5.25961
				description = THIS_NPC_IS_ONLY_VISIBLE_IF_YOU_HAVE_DESCRIPTION,
				OnUpdate = [[function(t,parent,defaultUpdate)
					if _.MODE_DEBUG or (defaultUpdate(t,parent) and not ATTAccountWideData.Achievements[12452]) then
						t.visible = true;
					else
						t.visible = false;
					end
					return true;
				end]],
				-- #endif
				races = HORDE_ONLY,
				sym = {
					{"sub", "common_recipes_vendor", 3364},	-- Borya <Tailoring Supplies>
				},
				groups = {
					i(6270, {	-- Pattern: Blue Linen Vest (RECIPE!)
						isLimited = true,
					}),
					i(6274, {	-- Pattern: Blue Overalls (RECIPE!)
						isLimited = true,
					}),
					i(10314, {	-- Pattern: Lavender Mageweave Shirt (RECIPE!)
						isLimited = true,
					}),
					i(10317, {	-- Pattern: Pink Mageweave Shirt (RECIPE!)
						isLimited = true,
					}),
					i(5772, {	-- Pattern: Red Woolen Bag (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			-- #if AFTER MOP
			-- Danny Donkey: The staves are added to Inscription Suppliers in 5.0.1.
			n(46718, {	-- Moraka <Inscription Supplies>
				coord = { 55.3, 56.0, ORGRIMMAR },
				races = HORDE_ONLY,
				timeline = { ADDED_4_0_1 },
				groups = {
					i(79740),	-- Plain Wooden Staff
					i(1515),	-- Rough Wooden Staff
				},
			}),
			-- #endif
			n(256119, {	-- Lonalo <Traveling Book Shop>
				description = [[~L.NOT_ALL_ITEMS_ARE_SOLD_EACH_DAY_DESCRIPTION]],
				coord = { 58.6, 50.3, ORGRIMMAR },
				timeline = { ADDED_11_2_7 },
				races = HORDE_ONLY,
				groups = {
					i(239177, {	-- Open Tome of Twilight Nihilism (DECOR!)
						cost = 20000000,	-- 2000g
					}),
					i(246848, {	-- Scribe's Working Notes (DECOR!)
						cost = 20000000,	-- 20000g
					}),
					i(246847, {	-- Tome of Draenei Faith (DECOR!)
						cost = 20000000,	-- 2000g
					}),
					i(246860, {	-- Tome of Forsaken Resilience (DECOR!)
						cost = 20000000,	-- 2000g
					}),
					i(246845, {	-- Tome of Shadowforge Cunning (DECOR!)
						cost = 20000000,	-- 2000g
					}),
					i(239179, {	-- Tome of Twilight Nihilism (DECOR!)
						cost = 20000000,	-- 2000g
					}),
				},
			}),
			n(3321, {	-- Morgum <Leather Armor Merchant>
				coords = {
					-- #if AFTER CATA
					{ 60.0, 55.6, ORGRIMMAR },
					-- #else
					{ 56.0, 73.2, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_BATTERED_LEATHER,	-- Battered Leather
						SymSelector.VENDOR_CURED_LEATHER,	-- Cured Leather
						SymSelector.VENDOR_TANNED_LEATHER,	-- Tanned Leather
					},
					{ "pop" },
				},
				groups = {
					i(2370),	-- Battered Leather Harness
					-- #if AFTER 10.0.5
					i(20896, {	-- Lookouts Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(20898, {	-- Lookouts Shoes
						timeline = { ADDED_10_0_5 },
					}),
					i(58238, {	-- Lookouts Vest
						timeline = { ADDED_10_0_5 },
					}),
					i(6124, {	-- Novices Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(6139, {	-- Novices Robe
						timeline = { ADDED_10_0_5 },
					}),
					i(153, {	-- Primitive Kilt
						timeline = { ADDED_10_0_5 },
					}),
					i(6135, {	-- Primitive Kilt
						timeline = { ADDED_10_0_5 },
					}),
					-- #endif
					-- #if AFTER 10.0.5
					i(121, {	-- Thug Boots
						timeline = { ADDED_10_0_5 },
					}),
					i(120, {	-- Thug Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(58246, {	-- Thug Vest
						timeline = { ADDED_10_0_5 },
					}),
					-- #endif
				},
			}),
			n(46718, {	-- Moraka
				coord = { 55.3, 56.0, ORGRIMMAR },
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					79740,	-- Plain Wooden Staff
				}},
			}),
			n(3330, {	-- Muragus <Staff Merchant>
				coord = {
					-- #if AFTER CATA
					39.4, 46.8, ORGRIMMAR,
					-- #else
					44.4, 48.4, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(2527),	-- Battle Staff
					i(2535),	-- War Staff
				},
			}),
			n(46512, {	-- Naros <Plate Armor Merchant>
				coord = { 45.0, 77.6, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_GRUNTS_CHAIN,	-- Grunts Chain
						SymSelector.VENDOR_GRUNTS_PLATE,	-- Grunts Plate
					},
					{ "pop" },
					{ "select", "itemID",
						2451,	-- Crested Heater Shield
						17190,	-- Ornate Buckler
					},
				},
				groups = {
					-- #if AFTER 10.0.5
					-- Now any class and race can buy this
					-- PALADIN --
					i(24146, {	-- Initiate's Boots
						timeline = { ADDED_10_0_5 },
					}),
					i(52549, {	-- Initiate's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(24145, {	-- Initiate's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(58248, {	-- Initiate's Vest
						timeline = { ADDED_10_0_5 },
					}),
					i(58237, {	-- Initiate's Vest
						timeline = { ADDED_10_0_5 },
					}),

					-- WARRIOR --
					i(140, {	-- Brawler's Boots
						timeline = { ADDED_10_0_5 },
					}),
					i(139, {	-- Brawler's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(58245, {	-- Brawler's Vest
						timeline = { ADDED_10_0_5 },
					}),
					i(40, {	-- Recruit's Boots
						timeline = { ADDED_10_0_5 },
					}),
					i(20903, {	-- Recruit's Boots
						timeline = { ADDED_10_0_5 },
					}),
					i(39, {	-- Recruit's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(20902, {	-- Recruit's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(20904, {	-- Recruit's Tunic
						timeline = { ADDED_10_0_5 },
					}),
					i(58231, {	-- Recruit's Vest
						timeline = { ADDED_10_0_5 },
					}),
					-- #endif
				},
			}),
			n(46716, {	-- Nerog <Inscription Trainer>
				coord = { 55.2, 55.8, ORGRIMMAR },
				races = HORDE_ONLY,
				timeline = { ADDED_4_0_1 },
				groups = {
					i(140565, {	-- Technique: Songs of the Horde (RECIPE!)
						timeline = { ADDED_7_0_3 },
					}),
				},
			}),
			n(3362, {	-- Ogunaro Wolfrunner <Kennel Master>
				coords = {
					-- #if AFTER CATA
					{ 61.6, 35.6, ORGRIMMAR },
					-- #else
					{ 69.4, 12.4, ORGRIMMAR },
					-- #endif
				},
				-- Available to Orcs without faction requirements.
				minReputation = { FACTION_ORGRIMMAR, EXALTED },
				OnInit = [[function(t)
					if _.RaceIndex == ]] .. ORC .. [[ then
						t.minReputation = nil;
					end
					return t;
				end]],
				races = HORDE_ONLY,
				groups = {
					i(46099, {	-- Black Wolf (MOUNT!)
						timeline = { ADDED_3_1_0 },
					}),
					i(5668),	-- Brown Wolf (MOUNT!)
					i(5665),	-- Dire Wolf (MOUNT!)
					i(18796),	-- Swift Brown Wolf (MOUNT!)
					i(18797),	-- Swift Timber Wolf (MOUNT!)
					i(18798),	-- Swift Gray Wolf (MOUNT!)
					i(1132),	-- Timber Wolf (MOUNT!)
					i(12351, {	-- Arctic Wolf (MOUNT!)
						timeline = { REMOVED_1_4_0 },
					}),
					i(12330, {	-- Red Wolf (MOUNT!)
						timeline = { REMOVED_1_4_0 },
					}),
				},
			}),
			n(44975, {	-- Old Umbehto
				coord = { 35.0, 67.6, ORGRIMMAR },
				races = HORDE_ONLY,
				timeline = { ADDED_4_0_3 },
				sym = {{"select","itemID",
					6365,	-- Strong Fishing Pole
				}},
			}),
			n(3317, {	-- Ollanus <Cloth Armor Merchant>
				coord = {
					-- #if AFTER CATA
					60.6, 58.6, ORGRIMMAR,
					-- #else
					56.2, 73.4, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_HEAVY_WEAVE,	-- Heavy Weave
						SymSelector.VENDOR_THICK_CLOTH,	-- Thick Cloth
						SymSelector.VENDOR_WOVEN,	-- Woven
					},
					{ "pop" },
				},
				groups = {
					i(3428),	-- Common Gray Shirt
					i(16059),	-- Common Brown Shirt
					i(16060),	-- Common White Shirt
					-- #if AFTER 10.0.5
					-- Now any class and race can buy this
					-- MAGE --
					i(55, {	-- Apprentice's Boots
						timeline = { ADDED_10_0_5 },
					}),
					i(20895, {	-- Apprentice's Boots
						timeline = { ADDED_10_0_5 },
					}),
					i(1395, {	-- Apprentice's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(52681, {	-- Apprentice's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(20894, {	-- Apprentice's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(52546, {	-- Apprentice's Robe
						timeline = { ADDED_10_0_5 },
					}),
					i(6140, {	-- Apprentice's Robe
						timeline = { ADDED_10_0_5 },
					}),
					i(20893, {	-- Apprentice's Robe
						timeline = { ADDED_10_0_5 },
					}),

					-- PRIEST --
					i(1396, {	-- Acolyte's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(51, {	-- Neophyte's Boots
						timeline = { ADDED_10_0_5 },
					}),
					i(52, {	-- Neophyte's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(52680, {	-- Neophyte's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(6144, {	-- Neophyte's Robe
						timeline = { ADDED_10_0_5 },
					}),
					i(52547, {	-- Neophyte's Robe
						timeline = { ADDED_10_0_5 },
					}),
					i(20891, {	-- Neophyte's Robe
						timeline = { ADDED_10_0_5 },
					}),
					-- WARLOCK --
					i(1396, {	-- Acolyte's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(52679, {	-- Acolyte's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(52543, {	-- Acolyte's Robe
						timeline = { ADDED_10_0_5 },
					}),
					i(6129, {	-- Acolyte's Robe
						timeline = { ADDED_10_0_5 },
					}),
					i(20892, {	-- Acolyte's Robe
						timeline = { ADDED_10_0_5 },
					}),
					i(59, {	-- Acolyte's Shoes
						timeline = { ADDED_10_0_5 },
					}),

					-- ??? --
					i(52556, {	-- Initiate's Boots
						timeline = { ADDED_10_0_5 },
					}),
					i(6126, {	-- Trapper's Pants
						timeline = { ADDED_10_0_5 },
					}),
					i(6127, {	-- Trapper's Boots
						timeline = { ADDED_10_0_5 },
					}),
					-- #endif
				},
			}),
			n(169166, {	-- Provisioner Jin'hake
				description = [[~L.ONLY_SELLS_ITEMS_ONCE_THE_ACHIEVEMENT_EXILES_REACH_DESCRIPTION]],
				coord = { 72.6, 44.6, ORGRIMMAR },
				timeline = { ADDED_9_0_1 },
				races = HORDE_ONLY,
				groups = {
					i(175161),	-- Expeditionary Axe
					i(175174),	-- Expeditionary Cudgel
					i(175171),	-- Expeditionary Dagger
					i(175165),	-- Expeditionary Greataxe
					i(175169),	-- Expeditionary Longbow
					i(175163),	-- Expeditionary Quarterstaff
					i(175164),	-- Expeditionary Staff
				},
			}),
			n(46359, {	-- Punra <Blacksmithing Supplies>
				coord = { 45.0, 77.6, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
				groups = appendGroups(COMMON_CATACLYSM_BLACKSMITHING_RECIPES, {
					i(12162, {	-- Plans: Hardened Iron Shortsword (RECIPE!)
						isLimited = true,
					}),
				}),
			}),
			n(12796, {	-- Raider Bork <War Mount Quartermaster> [WRATH+] / Raider Bork <Mount Quartermaster>
					-- #if BEFORE WRATH
					description = [[~L.FOUND_WITHIN_THE_HALL_OF_LEGENDS_DESCRIPTION]],
					-- #else
					coord = { 41.8, 72.6, ORGRIMMAR },
					-- #endif
				races = HORDE_ONLY,
				groups = pvp({
					i(29466, {	-- Black War Kodo (MOUNT!)
						timeline = { ADDED_2_0_1 },
						cost = PVP_MOUNT_COST,
					}),
					i(18247, {	-- Black War Kodo (MOUNT!)
						timeline = { REMOVED_2_0_1 },
					}),
					i(29472, {	-- Black War Raptor (MOUNT!)
						timeline = { ADDED_2_0_1 },
						cost = PVP_MOUNT_COST,
					}),
					i(18246, {	-- Black War Raptor (MOUNT!)
						timeline = { REMOVED_2_0_1 },
					}),
					i(29469, {	-- Black War Wolf (MOUNT!)
						timeline = { ADDED_2_0_1 },
						cost = PVP_MOUNT_COST,
					}),
					i(18245, {	-- Black War Wolf (MOUNT!)
						timeline = { REMOVED_2_0_1 },
					}),
					i(29470, {	-- Red Skeletal Warhorse (MOUNT!)
						timeline = { ADDED_2_0_1 },
						cost = PVP_MOUNT_COST,
					}),
					i(18248, {	-- Red Skeletal Warhorse (MOUNT!)
						timeline = { REMOVED_2_0_1 },
					}),
					i(34129, {	-- Swift Warstrider (MOUNT!)
						timeline = { ADDED_2_3_0 },
						cost = PVP_MOUNT_COST,
					}),
				}),
			}),
			n(3334, {	-- Rekkul
				coord = {
					-- #if AFTER CATA
					30.4, 51.4, ORGRIMMAR,
					-- #else
					42.2, 49.6, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				-- #if AFTER MOP
				sym = {{"select","itemID",
					4565,	-- Simple Dagger
				}},
				-- #endif
				groups = {
					i(21835, {	-- Anesthetic Poison
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(43237, {	-- Anesthetic Poison II
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(3775, {	-- Crippling Poison
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(2892, {	-- Deadly Poison
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(2893, {	-- Deadly Poison II
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(8984, {	-- Deadly Poison III
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(8985, {	-- Deadly Poison IV
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(20844, {	-- Deadly Poison V
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(22053, {	-- Deadly Poison VI
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(22054, {	-- Deadly Poison VII
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(43232, {	-- Deadly Poison VIII
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(43233, {	-- Deadly Poison IX
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(6947, {	-- Instant Poison
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(6949, {	-- Instant Poison II
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(6950, {	-- Instant Poison III
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(8926, {	-- Instant Poison IV
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(8927, {	-- Instant Poison V
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(8928, {	-- Instant Poison VI
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(21927, {	-- Instant Poison VII
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(43230, {	-- Instant Poison VIII
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(43231, {	-- Instant Poison IX
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(5237, {	-- Mind-Numbing Poison
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(10918, {	-- Wound Poison
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(10920, {	-- Wound Poison II
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(10921, {	-- Wound Poison III
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(10922, {	-- Wound Poison IV
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(22055, {	-- Wound Poison V
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(43234, {	-- Wound Poison VI
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
					i(43235, {	-- Wound Poison VII
						timeline = { ADDED_3_0_2, REMOVED_5_0_4 },
					}),
				},
			}),
			n(52033, {	-- Rogoc <Bloodthirsty Gladiator>
				coord = { 37.8, 71.6, ORGRIMMAR },
				timeline = { ADDED_4_0_6 },
				races = HORDE_ONLY,
				sym = {
					{"sub", "pvp_gear_base", EXPANSION.CATA, SEASON_VICIOUS, PVP_HONOR },
					{"merge"},	-- Subroutines are automatically finalized, so merge back for further processing
					{"pop"},	-- Discard the Set header and acquire the children.
				},
			}),
			n(58155, {	-- Rugok <Legacy Justice Quartermaster>
				coord = { 48.2, 71.6, ORGRIMMAR },
				timeline = { ADDED_4_3_0 },
				races = HORDE_ONLY,
				groups = TIER_ELEVEN_GROUPS,
				description = [[~L.SELLS_GEAR_RELATED_TO_CATACLYSM_RAID_TIER_THRONE_DESCRIPTION]],
			}),
			-- #if AFTER CATA
			n(3319, {	-- Sana <Mail Armor Merchant>
				coord = { 45.6, 77.8, ORGRIMMAR },
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CHAINMAIL,	-- Chainmail
						SymSelector.VENDOR_LIGHT_CHAIN,	-- Light Chain
						SymSelector.VENDOR_SCALEMAIL,	-- Scalemail
					},
					{ "pop" },
					{ "select", "itemID",
						17187,	-- Banded Buckler
						2445,	-- Large Metal Shield
						17185,	-- Round Buckler
						17188,	-- Ringed Buckler
						1202,	-- Wall Shield
						2376,	-- Worn Heater Shield
					},
				},
				groups = sharedData({ timeline = { ADDED_10_0_5 } }, {
					-- Now any class and race can buy this
					-- HUNTER --
					i(129),	-- Rugged Trapper's Boots
					i(147),	-- Rugged Trapper's Pants
					i(58232),	-- Rugged Trapper's Vest
					i(6137),	-- Thug Pants
					i(6138),	-- Trapper's Boots
					i(58247),	-- Trapper's Vest
					i(20900),	-- Warder's Boots
					i(20899),	-- Warder's Pants
					i(58235),	-- Warder's Vest

					-- SHAMAN --
					i(52545),	-- Primal Pants
					i(52544),	-- Primal Robe
				}),
			}),
			-- #endif
			-- #if ANYCLASSIC
			-- TODO: Finish this part.
			n(12799, {	-- Sergeant Ba'sha <Accessories Quartermaster>
				coord = { 41.6, 68.6, ORGRIMMAR },
				races = HORDE_ONLY,
				groups = {
					i(15197),	-- Scout's Tabard
					i(18834, {	-- Insignia of the Horde
						classes = { WARRIOR },
					}),
					i(18849, {	-- Insignia of the Horde
						classes = { ROGUE },
					}),
					i(18846, {	-- Insignia of the Horde
						classes = { HUNTER },
					}),
					i(18851, {	-- Insignia of the Horde
						classes = { PRIEST },
					}),
					i(18853, {	-- Insignia of the Horde
						classes = { DRUID },
					}),
					i(18850, {	-- Insignia of the Horde
						classes = { MAGE },
					}),
					i(18852, {	-- Insignia of the Horde
						classes = { WARLOCK },
					}),
					i(18845, {	-- Insignia of the Horde
						classes = { SHAMAN },
					}),
					i(18461),	-- Sergeant's Cloak (58)
					i(16341),	-- Sergeant's Cloak (45)
					i(18427),	-- Sergeant's Cloak (30)
					i(16335),	-- Senior Sergeant's Insignia (58)
					i(18428),	-- Senior Sergeant's Insignia (45)
					i(15200),	-- Senior Sergeant's Insignia (30)
					i(16486, {	-- First Sergeant's Silk Cuffs (58)
						classes = CLOTH_CLASSES,
					}),
					i(18434, {	-- First Sergeant's Dragonhide Armguards (58)
						classes = { DRUID },
					}),
					i(18429, {	-- First Sergeant's Plate Bracers (58)
						classes = { WARRIOR },
					}),
					i(16532, {	-- First Sergeant's Mail Wristguards (58)
						classes = MAIL_CLASSES,
					}),
					i(16497, {	-- First Sergeant's Leather Armguards (58)
						classes = { ROGUE },
					}),
					i(18437, {	-- First Sergeant's Silk Cuffs (45)
						classes = CLOTH_CLASSES,
					}),
					i(18430, {	-- First Sergeant's Plate Bracers (45)
						classes = { WARRIOR },
					}),
					i(18432, {	-- First Sergeant's Mail Wristguards (45)
						classes = MAIL_CLASSES,
					}),
					i(18436, {	-- First Sergeant's Dragonhide Armguards (45)
						classes = { DRUID },
					}),
					i(18435, {	-- First Sergeant's Leather Armguards (45)
						classes = { ROGUE },
					}),
				},
			}),
			-- #if BEFORE CATA
			n(14581, {	-- Sergeant Thunderhorn <Weapons Quartermaster>
				description = [[~L.FOUND_WITHIN_THE_HALL_OF_LEGENDS_DESCRIPTION]],
				races = HORDE_ONLY,
				groups = {
					i(18831),	-- High Warlord's Battle Axe
					i(23464),	-- High Warlord's Battle Mace
					i(16345),	-- High Warlord's Blade
					i(18866),	-- High Warlord's Bludgeon
					i(18828),	-- High Warlord's Cleaver
					i(18837),	-- High Warlord's Crossbow
					i(23465),	-- High Warlord's Destroyer
					i(18877),	-- High Warlord's Greatsword
					i(18848),	-- High Warlord's Left Claw
					i(18871),	-- High Warlord's Pig Sticker
					i(18868),	-- High Warlord's Pulverizer
					i(23467),	-- High Warlord's Quickblade
					i(18840),	-- High Warlord's Razor
					i(18835),	-- High Warlord's Recurve
					i(18844),	-- High Warlord's Right Claw
					i(18826),	-- High Warlord's Shield Wall
					i(23466),	-- High Warlord's Spellblade
					i(18860),	-- High Warlord's Street Sweeper
					i(23468),	-- High Warlord's Tome of Destruction
					i(23469),	-- High Warlord's Tome of Mending
					i(18874),	-- High Warlord's War Staff
				},
			}),
			-- #else
			n(52549, {	-- Sergeant Thunderhorn <Conquest Quartermaster>
				coord = { 38.8, 70.0, ORGRIMMAR },
				timeline = { ADDED_4_2_0 },
				races = HORDE_ONLY,
				sym = {
					{"sub", "pvp_gear_base", EXPANSION.CATA, SEASON_RUTHLESS, PVP_GLADIATOR },{"merge"},	-- Subroutines are automatically finalized
					{"pop"},	-- Discard the Set header and acquire the children.
				},
			}),
			-- #endif
			-- #endif
			n(26396, {	-- Sergeant Thunderhorn Warlord Vendor Edition
				timeline = { ADDED_2_4_2 },
				races = HORDE_ONLY,
				u = REMOVED_FROM_GAME,
				groups = {
					un(REMOVED_FROM_GAME, i(28926)),	-- High Warlord's Quickblade
					un(REMOVED_FROM_GAME, i(28937)),	-- High Warlord's Slicer
					un(REMOVED_FROM_GAME, i(28929)),	-- High Warlord's Shanker
					un(REMOVED_FROM_GAME, i(28930)),	-- High Warlord's Shiv
					un(REMOVED_FROM_GAME, i(28917)),	-- High Warlord's Bonegrinder
					un(REMOVED_FROM_GAME, i(28919)),	-- High Warlord's Maul
					un(REMOVED_FROM_GAME, i(28924)),	-- High Warlord's Bonecracker
					un(REMOVED_FROM_GAME, i(28925)),	-- High Warlord's Pummeler
					un(REMOVED_FROM_GAME, i(28939)),	-- High Warlord's Barricade
					un(REMOVED_FROM_GAME, i(28931)),	-- High Warlord's Spellblade
					un(REMOVED_FROM_GAME, i(28293)),	-- High Warlord's Claymore
					un(REMOVED_FROM_GAME, i(28918)),	-- High Warlord's Decapitator
					un(REMOVED_FROM_GAME, i(28920)),	-- High Warlord's Cleaver
					un(REMOVED_FROM_GAME, i(28921)),	-- High Warlord's Hacker
					un(REMOVED_FROM_GAME, i(28922)),	-- High Warlord's Fleshslicer
					un(REMOVED_FROM_GAME, i(28928)),	-- High Warlord's Ripper
					un(REMOVED_FROM_GAME, i(28923)),	-- High Warlord's Painsaw
					un(REMOVED_FROM_GAME, i(28933)),	-- High Warlord's Crossbow
					un(REMOVED_FROM_GAME, i(28935)),	-- High Warlord's War Staff
					un(REMOVED_FROM_GAME, i(28938)),	-- High Warlord's Battletome
				},
			}),
			n(69978, {	-- Sergeant Thunderhorn <Cataclysmic Gladiator>
				coord = { 38.8, 70.0, ORGRIMMAR },
				timeline = { ADDED_5_2_0 },
				races = HORDE_ONLY,
				sym = {
					{"sub", "pvp_gear_base", EXPANSION.CATA, SEASON_CATACLYSMIC, PVP_GLADIATOR },{"merge"},	-- Subroutines are automatically finalized
					{"pop"},	-- Discard the Set header and acquire the children.
					{"exclude", "headerID", NECK, FINGER, TRINKET },	-- Exclude Neck, Finger and Trinkets
				},
			}),
			n(3333, {	-- Shankys <Fishing Supplies>
				coords = {
					-- #if AFTER CATA
					{ 66.6, 41.6, ORGRIMMAR },
					-- #else
					{ 70.0, 29.4, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(17062),	-- Recipe: Mithril Head Trout (RECIPE!)
					i(6368),	-- Recipe: Rainbow Fin Albacore (RECIPE!)
					i(6369),	-- Recipe: Rockscale Cod (RECIPE!)
				},
			}),
			n(49737, {	-- Shazdar <Sous Chef>
				coord = { 56.8, 62.6, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = CATA_COOKING_SUPPLIES,
			}),
			n(5817, {	-- Shimra <Trade Supplies>
				coords = {
					-- #if AFTER CATA
					{ 54.0, 81.87, ORGRIMMAR },
					-- #else
					{ 47.8, 80.5, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {{ "sub", "common_vendor", 3010 }},	-- Mani Winterhoof <Alchemy Supplies>
			}),
			n(3361, {	-- Shoma <Weapon Vendor>
				coord = {
					-- #if AFTER CATA
					76.0, 37.8, ORGRIMMAR,
					-- #else
					81.4, 19.0, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(15905),	-- Brass Knuckles
					i(2520),	-- Broadsword
					i(1198),	-- Claymore
					i(851),	-- Cutlass
					i(922),	-- Dacian Falx
					i(15904),	-- Deadly Fist Blades
					i(2024),	-- Espadon
					i(2528),	-- Falchion
					i(2207),	-- Jambiya
					i(2209),	-- Kris
					i(15906, {	-- Left-Handed Brass Knuckles
						timeline = { REMOVED_6_0_2 },
					}),
					i(15909, {	-- Left-Handed Blades
						timeline = { REMOVED_6_0_2 },
					}),
					i(15907, {	-- Left-Handed Claw
						timeline = { REMOVED_6_0_2 },
					}),
					i(923),	-- Longsword
					i(2526),	-- Main Gauche
					i(2208),	-- Poniard
					i(20977, {	-- Recruit's Shortsword
						timeline = { ADDED_10_1_7 },
					}),
					i(2534),	-- Rondel
					i(2027),	-- Scimitar
					i(20982, {	-- Sharp Dagger
						timeline = { ADDED_10_1_7 },
					}),
					i(15903),	-- Slicing Claw
				},
			}),
			n(3413, {	-- Sovik <Engineering Supplies>
				coords = {
					-- #if AFTER CATA
					{ 56.0, 56.0, ORGRIMMAR },
					-- #else
					{ 75.6, 25.2, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(18647, {	-- Schematic: Red Firework (RECIPE!)
						isLimited = true,
					}),
					i(16041, {	-- Schematic: Thorium Grenade (RECIPE!)
						timeline = { REMOVED_3_0_2 },	-- Now taught by trainer, schematic removed from the game.
						-- #if BEFORE 3.0.2
						isLimited = true,
						-- #endif
					}),
					i(16042, {	-- Schematic: Thorium Widget (RECIPE!)
						timeline = { REMOVED_3_0_2 },	-- Now taught by trainer, schematic removed from the game.
						-- #if BEFORE 3.0.2
						isLimited = true,
						-- #endif
					}),
					i(22729, {	-- Schematic: Steam Tonk Controller (RECIPE!)
						timeline = { CREATED_1_12_1, ADDED_2_3_0 },
						isLimited = true,
					}),
				},
			}),
			n(50488, {	-- Stone Guard Nargol <Orgrimmar Quartermaster>
				coord = { 50.4, 58.4, ORGRIMMAR },
				timeline = { ADDED_4_0_3 },
				races = HORDE_ONLY,
				groups = bubbleDownClassicRep(FACTION_ORGRIMMAR, {
					{		-- Neutral
					}, {	-- Friendly
						i(253168, {timeline = { ADDED_11_2_7 }}),	-- Earthen Storage Crate (DECOR!)
						i(45581, {timeline = { ADDED_3_1_0 }}),	-- Orgrimmar Tabard
					}, {	-- Honored
					}, {	-- Revered
						i(67533, {timeline = { ADDED_4_0_3 }}),	-- Orgrimmar Satchel
					}, {	-- Exalted
						i(64909, {timeline = { ADDED_4_0_3 }}),	-- Cape of Orgrimmar
						i(64910, {timeline = { ADDED_4_0_3 }}),	-- Mantle of Orgrimmar
						i(64908, {timeline = { ADDED_4_0_3 }}),	-- Shroud of Orgrimmar
					},
				}),
			}),
			-- #if NOT ANYCLASSIC
			n(12794, {	-- Stone Guard Zarg <Legacy Weapon Quartermaster>
				coord = { 38.6, 72.8, ORGRIMMAR },
				races = HORDE_ONLY,
				sym = {
					SymSelector.select("CLASSIC_PVP_HORDE"),
					{"find","headerID",WEAPONS},	-- Grand Marshal Weapons
					{"pop"},
				},
			}),
			-- #endif
			n(46708, {	-- Suja <Cooking Supplies>
				coord = { 56.6, 61.2, ORGRIMMAR },
				timeline = { ADDED_4_0_1 },
				races = HORDE_ONLY,
				groups = {
					i(21219),	-- Recipe: Sagefish Delight (RECIPE!)
					i(21099),	-- Recipe: Smoked Sagefish (RECIPE!)
				},
			}),
			n(3356, {	-- Sumi <Blacksmithing Supplies>
				coords = {
					-- #if AFTER CATA
					{ 75.8, 35.2, ORGRIMMAR },
					-- #else
					{ 82.4, 23.8, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				-- #if AFTER CATA
				sym = {{"sub", "common_recipes_vendor", 46359}},	-- Punra <Blacksmithing Supplies>
				-- #endif
				groups = {
					i(12162, {	-- Plans: Hardened Iron Shortsword (RECIPE!)
						isLimited = true,
					}),
				},
			}),
			n(3366, {	-- Tamar <Leatherworking Supplies>
				coords = {
					-- #if AFTER CATA
					{ 60.6, 54.4, ORGRIMMAR },
					-- #else
					{ 63.0, 45.2, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = appendGroups(COMMON_CATACLYSM_LEATHERWORKING_RECIPES, {
					i(18731, {	-- Pattern: Heavy Leather Ball (RECIPE!)
						isLimited = true,
					}),
				}),
			}),
			n(133127, {	-- Thaluriel <Engineering Supplies>
				coord = { 36.8, 84.6, ORGRIMMAR },
				timeline = { ADDED_7_3_5 },
				races = HORDE_ONLY,
				groups = {
					i(18647, {	-- Schematic: Red Firework (RECIPE!)
						isLimited = true,
					}),
					i(22729, {	-- Schematic: Steam Tonk Controller (RECIPE!)
						timeline = { CREATED_1_12_1, ADDED_2_3_0 },
						isLimited = true,
					}),
				},
			}),
			n(3315, {	-- Tor'phan <Cloth & Leather Armor Merchant>
				coords = {
					-- #if AFTER CATA
					{ 60.8, 59.6, ORGRIMMAR },
					-- #else
					{ 62.6, 50.6, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_CUIRBOULLI,	-- Cuirboulli
						SymSelector.VENDOR_EMBROIDERED,	-- Embroidered
						SymSelector.VENDOR_PADDED,	-- Padded
						SymSelector.VENDOR_REINFORCED_LEATHER,	-- Reinforced Leather
						SymSelector.VENDOR_ROBES,	-- Robes
						SymSelector.VENDOR_RUSSET,	-- Russet
						SymSelector.VENDOR_STUDDED,	-- Studded
					},
					{ "pop" },
				},
				groups = {
					i(12255, {	-- Pale Leggings
						isLimited = true,
					}),
					i(2463),	-- Studded Doublet
				},
			}),
			n(5812, {	-- Tumi <Heavy Armor Merchant>
				coords = {
					-- #if AFTER CATA
					{ 75.8, 35.2, ORGRIMMAR },
					-- #else
					{ 82.4, 23.6, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {
					{ "select", "symselector",
						SymSelector.VENDOR_AUGMENTED_CHAIN,	-- Augmented Chain
						SymSelector.VENDOR_CHAINMAIL,	-- Chainmail
						SymSelector.VENDOR_GRUNTS_CHAIN,	-- Grunts Chain
						SymSelector.VENDOR_GRUNTS_PLATE,	-- Grunts Plate
						SymSelector.VENDOR_LIGHT_MAIL,	-- Light Mail
						SymSelector.VENDOR_POLISHED_SCALE,	-- Polished Scale
						SymSelector.VENDOR_SCALEMAIL,	-- Scalemail
					},
					{ "pop" },
				},
				groups = {
					i(2451),	-- Crested Heater Shield
					i(2448),	-- Heavy Pavise
					i(2446),	-- Kite Shield
					i(17189),	-- Metal Buckler
					i(17190),	-- Ornate Buckler
					i(17192),	-- Reinforced Targe
				},
			}),
			n(66022, {	-- Turtlemaster Odai <Dragon Turtle Breeder>
				coord = { 69.8, 41.0, ORGRIMMAR },
				-- Available to Huojin Pandaren without faction requirements.
				minReputation = { FACTION_HUOJIN_PANDAREN, EXALTED },
				OnInit = [[function(t)
					if _.RaceIndex == ]] .. PANDAREN_HORDE .. [[ then
						t.minReputation = nil;
					end
					return t;
				end]],
				timeline = { ADDED_5_0_4 },
				races = HORDE_ONLY,
				groups = {
					i(91008, {	-- Black Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(87795, {	-- Black Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91009, {	-- Blue Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(87796, {	-- Blue Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91005, {	-- Brown Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(87797, {	-- Brown Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91011, {	-- Great Black Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(87802, {	-- Great Black Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91013, {	-- Great Blue Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(87803, {	-- Great Blue Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91014, {	-- Great Brown Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(87804, {	-- Great Brown Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91012, {	-- Great Green Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(87801, {	-- Great Green Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91015, {	-- Great Purple Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(87805, {	-- Great Purple Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91010, {	-- Great Red Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(82811, {	-- Great Red Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91004, {	-- Green Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(82765, {	-- Green Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91006, {	-- Purple Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(87799, {	-- Purple Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
					i(91007, {	-- Red Dragon Turtle (MOUNT!) (PANDA)
						races = { PANDAREN_ALLIANCE, PANDAREN_HORDE },
					}),
					i(87800, {	-- Red Dragon Turtle (MOUNT!) (NON-P)
						races = exclude({ PANDAREN_NEUTRAL, PANDAREN_ALLIANCE, PANDAREN_HORDE }, ALL_RACES),
					}),
				},
			}),
			n(3314, {	-- Urtharo <Weapon Merchant>
				coords = {
					-- #if AFTER CATA
					{ 46.6, 73.1, ORGRIMMAR },
					-- #else
					{ 47.4, 68.6, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					1198,	-- Claymore
					851,	-- Cutlass
					2207,	-- Jambiya
				}},
				groups = {
					i(1194),	-- Bastard Sword
					i(2479),	-- Broad Axe
					i(2130),	-- Club
					i(2492),	-- Cudgel
					i(2139),	-- Dirk
					i(1197),	-- Giant Mace
					i(2134),	-- Hand Axe
					i(2488),	-- Gladius
					i(853),	-- Hatchet
					i(2491),	-- Large Axe
					i(2480),	-- Large Club
					i(852),	-- Mace
					i(854),	-- Quarter Staff
					i(2131),	-- Shortsword
					i(2132),	-- Short Staff
					i(2494),	-- Stiletto
					i(1196),	-- Tabar
					i(2490),	-- Tomahawk
					i(2489),	-- Two-handed Sword
					i(2495),	-- Walking Stick
					i(2493),	-- Wooden Mallet
				},
			}),
			n(45546, {	-- Vizna Bangwrench <Engineering Supplies>
				coord = { 36.6, 86.8, ORGRIMMAR },
				timeline = { ADDED_4_0_1, REMOVED_7_3_5 },
				races = HORDE_ONLY,
				groups = {
					i(18647, {	-- Schematic: Red Firework (RECIPE!)
						isLimited = true,
					}),
					i(22729, {	-- Schematic: Steam Tonk Controller (RECIPE!)
						timeline = { CREATED_1_12_1, ADDED_2_3_0 },
						isLimited = true,
					}),
				},
			}),
			n(8404, {	-- Xan'tish <Snake Vendor>
				description = [[~L.THIS_NPC_WALKS_AROUND_IN_A_CIRCLE_IN_DESCRIPTION]],
				coords = {
					-- #if AFTER CATA
					{ 34.0, 67.6, ORGRIMMAR },
					-- #else
					{ 37.6, 75.8, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(10360),	-- Black Kingsnake (PET!)
					i(10361),	-- Brown Snake (PET!)
					i(10392),	-- Crimson Snake (PET!)
				},
			}),
			n(3400, {	-- Xen'to <Cooking Supplies>
				coords = {
					-- #if AFTER CATA
					{ 32.6, 68.6, ORGRIMMAR },
					-- #else
					{ 57.6, 53.2, ORGRIMMAR },
					-- #endif
				},
				races = HORDE_ONLY,
				groups = {
					i(21219),	-- Recipe: Sagefish Delight (RECIPE!)
					i(21099),	-- Recipe: Smoked Sagefish (RECIPE!)
				},
			}),
			n(3405, {	-- Zeal'aya <Herbalism Supplies>
				coord = { 55.0, 39.6, ORGRIMMAR },
				races = HORDE_ONLY,
				sym = {
					{ "sub", "common_vendor", 4615 },	-- Katrina Alliestar <Herbalism Supplies> [TBC+] / <Herbalism Supplier>
					-- #if AFTER MOP
					{ "select","itemID", 4565},	-- Simple Dagger
					-- #endif
				},
			}),
			n(3409, {	-- Zendo'jian <Weapon Vendor>
				coord = {
					-- #if AFTER CATA
					75.0, 36.6, ORGRIMMAR,
					-- #else
					81.2, 18.8, ORGRIMMAR,
					-- #endif
				},
				races = HORDE_ONLY,
				sym = {{"select","itemID",
					853,	-- Hatchet
					2507,	-- Laminated Recurve Bow
					854,	-- Quarter Staff
					3026,	-- Reinforced Bow
					1196,	-- Tabar
					2495,	-- Walking Stick
				}},
				groups = {
					i(926),	-- Battle Axe
					i(2025),	-- Bearded Axe
					i(2029),	-- Cleaver
					i(927),	-- Double Axe
					i(2030),	-- Gnarled Staff
					i(2507),	-- Laminated Recurve Bow
					i(928),	-- Long Staff
					i(37, {	-- Worn Axe
						timeline = { ADDED_10_1_7 },
					}),
				},
			}),
			n(45549, {	-- Zido Helmbreaker <Blacksmithing Supplies>
				coord = { 36.2, 83.2, ORGRIMMAR },
				timeline = { ADDED_4_0_1, REMOVED_9_0_1 },
				sym = {
					{"sub", "common_recipes_vendor", 3356},	-- Sumi <Blacksmithing Supplies>
				},
				races = HORDE_ONLY,
				groups = {
					i(12162, {	-- Plans: Hardened Iron Shortsword (RECIPE!)
						isLimited = true,
					}),
				},
			}),
		}),
		n(52037, {	-- Zulna <Justice Heirlooms>
			coord = { 48.7, 71.4, ORGRIMMAR },
			races = HORDE_ONLY,
			timeline = { ADDED_4_0_6, REMOVED_6_0_2 },
			sym = {
				{ "select", "npcID", 32509 },	-- Brammold Deepmine <Antiques & Heirlooms>
				{ "pop" },						-- Pop the Headers
			},
		}),
		-- #if NOT ANYCLASSIC
		-- CRIEVE NOTE: I'm going to solve this a different way eventually.
		o(206109, {	-- Warchief's Command Board
			provider = { "o", 206116 },	-- Warchief's Command Board
			coords = {
				-- Locations for 206109
				{ 49.8, 76.4, ORGRIMMAR },
				{ 58.3, 45.7, ORGRIMMAR },
				{ 45.6, 5.9, ORGRIMMAR },
				-- Locations for 206116
				{ 23.4, 94.2, ORGRIMMAR },
				{ 59.0, 44.4, ORGRIMMAR },
				{ 66.7, 49.5, ORGRIMMAR },
			},
			timeline = { ADDED_4_0_1 },
			sym = WARCHIEFS_COMMAND_BOARD_SYMLINK,
			races = HORDE_ONLY,
			skipFill = true,
		}),
		-- #endif
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(KALIMDOR, {
		m(ORGRIMMAR, {
			q(51766),	-- cinematic during Horde BFA intro scenario quest
			q(54948, {	-- something in orgrimmar on lvl 60 necrolord goblin warlock
				timeline = { ADDED_8_2_0 },
			}),
		}),
	}),
}));
