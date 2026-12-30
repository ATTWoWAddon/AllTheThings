-----------------------------------------------------
--     W O R L D   E V E N T S   M O D U L E       --
-----------------------------------------------------

-- Descriptions used by this file.
local BEFORE_PHASE_YOU_CAN_ONLY_REACH_RANK_DESCRIPTION = createLocalizationString({
	readable = "Before Phase 4, you can only reach Rank 8.",
	constant = "BEFORE_PHASE_YOU_CAN_ONLY_REACH_RANK_DESCRIPTION",
	export = true,
	text = {
		en = "Before Phase 4, you can only reach Rank 8.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在第 4 阶段之前，你只能达到 8 级。",
		-- TODO: tw = "",
	},
});
local REACH_RANK_IN_THE_ARENA_DESCRIPTION = createLocalizationString({
	readable = "Reach Rank 5 in the arena.",
	constant = "REACH_RANK_IN_THE_ARENA_DESCRIPTION",
	export = true,
	text = {
		en = "Reach Rank 5 in the arena.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在竞技场中达到 5 级。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_CAN_BE_ACCEPTED_AFTER_YOU_SUCCESSFULLY_DESCRIPTION = createLocalizationString({
	readable = "This quest can be accepted after you successfully complete any (or your first) Brawl.",
	constant = "THIS_QUEST_CAN_BE_ACCEPTED_AFTER_YOU_SUCCESSFULLY_DESCRIPTION",
	export = true,
	text = {
		en = "This quest can be accepted after you successfully complete any (or your first) Brawl.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "成功完成任意一场（或你的第一场）搏击后，即可接受此任务。",
		-- TODO: tw = "",
	},
});
local YOU_CAN_SAVE_PREVIOUSLY_EARNED_BRAWLERS_PURSES_AND_DESCRIPTION = createLocalizationString({
	readable = "You can save previously earned Brawler's Purses and open them while on this quest - Eac...",
	constant = "YOU_CAN_SAVE_PREVIOUSLY_EARNED_BRAWLERS_PURSES_AND_DESCRIPTION",
	export = true,
	text = {
		en = "You can save previously earned Brawler's Purses and open them while on this quest - Each Brawler's Purse gives 10 - 12 Soul Splinters, so you will need 9 - 10 Brawler's Purses to complete this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你可以保留之前获得的搏击者的钱袋，并在进行此任务时打开它们——每个搏击者的钱袋可获得 10 - 12 个灵魂裂片，因此你需要 9 - 10 个搏击者的钱袋才能完成此任务。",
		-- TODO: tw = "",
	},
});
local YOU_CAN_SAVE_PREVIOUSLY_EARNED_RUMBLERS_PURSES_AND_DESCRIPTION = createLocalizationString({
	readable = "You can save previously earned Rumbler's Purses and open them while on this quest - Eac...",
	constant = "YOU_CAN_SAVE_PREVIOUSLY_EARNED_RUMBLERS_PURSES_AND_DESCRIPTION",
	export = true,
	text = {
		en = "You can save previously earned Rumbler's Purses and open them while on this quest - Each Rumbler's Purse gives 1 Super Soul Splinter, so you will need 3 Rumbler's Purses to complete this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你可以保留之前获得的乱斗者的钱袋，并在进行此任务时打开它们——每个乱斗者的钱袋可获得 1 个超级灵魂裂片，因此你需要 3 个乱斗者的钱袋才能完成此任务。",
		-- TODO: tw = "",
	},
});
local AWARDED_FOR_WINNING_A_BRAWL_IF_YOU_HAVENT_DESCRIPTION = createLocalizationString({
	readable = "Awarded for winning a Brawl. If you haven't already finished the quest chain for Bruce,...",
	constant = "AWARDED_FOR_WINNING_A_BRAWL_IF_YOU_HAVENT_DESCRIPTION",
	export = true,
	text = {
		en = "Awarded for winning a Brawl. If you haven't already finished the quest chain for Bruce, save these for the 'Soul Splinters' quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "赢得一场搏击后奖励。如果你尚未完成布鲁斯的任务链，请保留它们用于“灵魂裂片”任务。",
		-- TODO: tw = "",
	},
});
local AWARDED_FOR_WINNING_A_BRAWL_DESCRIPTION = createLocalizationString({
	readable = "Awarded for winning a Brawl.",
	constant = "AWARDED_FOR_WINNING_A_BRAWL_DESCRIPTION",
	export = true,
	text = {
		en = "Awarded for winning a Brawl.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "赢得一场搏击后奖励。",
		-- TODO: tw = "",
	},
});
local AWARDED_FOR_WINNING_A_RANDOM_BRAWL_DESCRIPTION = createLocalizationString({
	readable = "Awarded for winning a Random Brawl.",
	constant = "AWARDED_FOR_WINNING_A_RANDOM_BRAWL_DESCRIPTION",
	export = true,
	text = {
		en = "Awarded for winning a Random Brawl.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "赢得一场随机搏击后奖励。",
		-- TODO: tw = "",
	},
});
local AWARDED_FOR_BEATING_THE_G_G_ENGINEERING_CHALLENGE_DESCRIPTION = createLocalizationString({
	readable = "Awarded for beating the G.G. Engineering Challenge Card encounter. You need this to com...",
	constant = "AWARDED_FOR_BEATING_THE_G_G_ENGINEERING_CHALLENGE_DESCRIPTION",
	export = true,
	text = {
		en = "Awarded for beating the G.G. Engineering Challenge Card encounter. You need this to complete the 'The Precious 13-Tooth Gogglegear' quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "击败 G.G. 工程学挑战卡遭遇战后奖励。你需要用它来完成“珍贵的 13 齿护目镜装备”任务。",
		-- TODO: tw = "",
	},
});
local AWARDED_FOR_BEATING_THE_G_G_ENGINEERING_CHALLENGE_86B7B_DESCRIPTION = createLocalizationString({
	readable = "Awarded for beating the G.G. Engineering Challenge Card encounter.",
	constant = "AWARDED_FOR_BEATING_THE_G_G_ENGINEERING_CHALLENGE_86B7B_DESCRIPTION",
	export = true,
	text = {
		en = "Awarded for beating the G.G. Engineering Challenge Card encounter.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "击败 G.G. 工程学挑战卡遭遇战后奖励。",
		-- TODO: tw = "",
	},
});
local AWARDED_FOR_WINNING_A_RUMBLE_IF_YOU_HAVENT_DESCRIPTION = createLocalizationString({
	readable = "Awarded for winning a Rumble. If you haven't already finished the quest chain for Bruce...",
	constant = "AWARDED_FOR_WINNING_A_RUMBLE_IF_YOU_HAVENT_DESCRIPTION",
	export = true,
	text = {
		en = "Awarded for winning a Rumble. If you haven't already finished the quest chain for Bruce, save these for the 'Super Soul Splinters' quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "赢得一场乱斗后奖励。如果你尚未完成布鲁斯的任务链，请保留它们用于“超级灵魂裂片”任务。",
		-- TODO: tw = "",
	},
});
local AWARDED_FOR_WINNING_A_RUMBLE_DESCRIPTION = createLocalizationString({
	readable = "Awarded for winning a Rumble.",
	constant = "AWARDED_FOR_WINNING_A_RUMBLE_DESCRIPTION",
	export = true,
	text = {
		en = "Awarded for winning a Rumble.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "赢得一场乱斗后奖励。",
		-- TODO: tw = "",
	},
});
local IF_YOU_FAIL_TO_KILL_XAN_SALLISH_FOR_DESCRIPTION = createLocalizationString({
	readable = "If you fail to kill Xan-Sallish for the 'Solving the Mystery' quest, you can buy this c...",
	constant = "IF_YOU_FAIL_TO_KILL_XAN_SALLISH_FOR_DESCRIPTION",
	export = true,
	text = {
		en = "If you fail to kill Xan-Sallish for the 'Solving the Mystery' quest, you can buy this card again from this vendor.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你在执行“解开谜团”任务时未能击杀赞-萨利什，可以再次从该商人处购买这张卡牌。",
		-- TODO: tw = "",
	},
});
local THROW_THIS_AT_BRAWLERS_WHILE_ON_THE_FLAUNT_DESCRIPTION = createLocalizationString({
	readable = "Throw this at Brawlers while on the 'Flaunt It If You Got It' quest.",
	constant = "THROW_THIS_AT_BRAWLERS_WHILE_ON_THE_FLAUNT_DESCRIPTION",
	export = true,
	text = {
		en = "Throw this at Brawlers while on the 'Flaunt It If You Got It' quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在进行“有本事就炫耀吧”任务时，将此物品扔向搏击者。",
		-- TODO: tw = "",
	},
});
local ON_A_ZEPPELIN_FLYING_ABOVE_AND_AROUND_THE_DESCRIPTION = createLocalizationString({
	readable = "On a Zeppelin, flying above and around the Arena.",
	constant = "ON_A_ZEPPELIN_FLYING_ABOVE_AND_AROUND_THE_DESCRIPTION",
	export = true,
	text = {
		en = "On a Zeppelin, flying above and around the Arena.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于一艘飞艇上，在竞技场上空及周围飞行。",
		-- TODO: tw = "",
	},
});
local DRINK_THIS_WHILE_ON_THE_FLAUNT_IT_IF_DESCRIPTION = createLocalizationString({
	readable = "Drink this while on the 'Flaunt It If You Got It' quest.",
	constant = "DRINK_THIS_WHILE_ON_THE_FLAUNT_IT_IF_DESCRIPTION",
	export = true,
	text = {
		en = "Drink this while on the 'Flaunt It If You Got It' quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在进行“有本事就炫耀吧”任务时饮用此物品。",
		-- TODO: tw = "",
	},
});
local EVEN_THOUGH_THE_BRAWLERS_GUILD_HAS_CLOSED_THIS_DESCRIPTION = createLocalizationString({
	readable = "Even though the Brawler's Guild has closed, this vendor remains available to players. S...",
	constant = "EVEN_THOUGH_THE_BRAWLERS_GUILD_HAS_CLOSED_THIS_DESCRIPTION",
	export = true,
	text = {
		en = "Even though the Brawler's Guild has closed, this vendor remains available to players.\nShirts are only available to those who have already earned them.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "尽管搏击俱乐部已经关闭，该商人仍可为玩家提供服务。\n衬衣仅向已经获得它们的玩家出售。",
		-- TODO: tw = "",
	},
});
local SHIRTS_ARE_AVAILABLE_TO_THOSE_WHO_HAVE_ALREADY_DESCRIPTION = createLocalizationString({
	readable = "Shirts are available to those who have already earned them through the quests.",
	constant = "SHIRTS_ARE_AVAILABLE_TO_THOSE_WHO_HAVE_ALREADY_DESCRIPTION",
	export = true,
	text = {
		en = "Shirts are available to those who have already earned them through the quests.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "只有已经通过任务获得这些衬衣的玩家才能购买。",
		-- TODO: tw = "",
	},
});
local WHILE_THIS_IS_ALREADY_IN_THE_SHOP_YOU_DESCRIPTION = createLocalizationString({
	readable = "While this is already in the shop, you cannot get Rank 10 until Phase 4.",
	constant = "WHILE_THIS_IS_ALREADY_IN_THE_SHOP_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "While this is already in the shop, you cannot get Rank 10 until Phase 4.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "虽然这件商品已经上架，但在第 4 阶段之前你无法达到 10 级。",
		-- TODO: tw = "",
	},
});
local AVAILABLE_AFTER_REACHING_RANK_DESCRIPTION = createLocalizationString({
	readable = "Available after reaching Rank 10.",
	constant = "AVAILABLE_AFTER_REACHING_RANK_DESCRIPTION",
	export = true,
	text = {
		en = "Available after reaching Rank 10.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "达到 10 级后可用。",
		-- TODO: tw = "",
	},
});
local ONLY_AVAILABLE_TO_THOSE_WHO_HAD_REACHED_RANK_DESCRIPTION = createLocalizationString({
	readable = "Only available to those who had reached Rank 8 in Season 1 or Season 2.",
	constant = "ONLY_AVAILABLE_TO_THOSE_WHO_HAD_REACHED_RANK_DESCRIPTION",
	export = true,
	text = {
		en = "Only available to those who had reached Rank 8 in Season 1 or Season 2.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "仅向在第 1 赛季或第 2 赛季达到过 8 级的玩家提供。",
		-- TODO: tw = "",
	},
});
local AVAILABLE_AFTER_REACHING_RANK_8E19B_DESCRIPTION = createLocalizationString({
	readable = "Available after reaching Rank 4.",
	constant = "AVAILABLE_AFTER_REACHING_RANK_8E19B_DESCRIPTION",
	export = true,
	text = {
		en = "Available after reaching Rank 4.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "达到 4 级后可用。",
		-- TODO: tw = "",
	},
});
local AVAILABLE_AFTER_REACHING_RANK_692D7_DESCRIPTION = createLocalizationString({
	readable = "Available after reaching Rank 8.",
	constant = "AVAILABLE_AFTER_REACHING_RANK_692D7_DESCRIPTION",
	export = true,
	text = {
		en = "Available after reaching Rank 8.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "达到 8 级后可用。",
		-- TODO: tw = "",
	},
});
local ONLY_AVAILABLE_AFTER_REACHING_RANK_DESCRIPTION = createLocalizationString({
	readable = "Only available after reaching Rank 4.",
	constant = "ONLY_AVAILABLE_AFTER_REACHING_RANK_DESCRIPTION",
	export = true,
	text = {
		en = "Only available after reaching Rank 4.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "仅在达到 4 级后可用。",
		-- TODO: tw = "",
	},
});
local USE_THIS_WHILE_ON_THE_FLAUNT_IT_IF_DESCRIPTION = createLocalizationString({
	readable = "Use this while on the 'Flaunt It If You Got It' quest.",
	constant = "USE_THIS_WHILE_ON_THE_FLAUNT_IT_IF_DESCRIPTION",
	export = true,
	text = {
		en = "Use this while on the 'Flaunt It If You Got It' quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在进行“有本事就炫耀吧”任务时使用此物品。",
		-- TODO: tw = "",
	},
});
local USE_THIS_WHILE_ON_THE_THE_FINANCIAL_PARTICIPATION_DESCRIPTION = createLocalizationString({
	readable = "Use this while on the 'The Financial Participation Incentive' quest.",
	constant = "USE_THIS_WHILE_ON_THE_THE_FINANCIAL_PARTICIPATION_DESCRIPTION",
	export = true,
	text = {
		en = "Use this while on the 'The Financial Participation Incentive' quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在进行“财政参与激励”任务时使用此物品。",
		-- TODO: tw = "",
	},
});
local USE_THIS_WHILE_ON_THE_UNDERCOVER_AGENT_NUGG_DESCRIPTION = createLocalizationString({
	readable = "Use this while on the 'Undercover Agent: Nugg Lumbo' quest if you do not have Rank 6 by...",
	constant = "USE_THIS_WHILE_ON_THE_UNDERCOVER_AGENT_NUGG_DESCRIPTION",
	export = true,
	text = {
		en = "Use this while on the 'Undercover Agent: Nugg Lumbo' quest if you do not have Rank 6 by this point.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果到此时你尚未达到 6 级，请在进行“卧底探员：纳格·伦博”任务时使用此物品。",
		-- TODO: tw = "",
	},
});
local USE_THIS_WHILE_ON_THE_UNDERCOVER_AGENT_SILENT_DESCRIPTION = createLocalizationString({
	readable = "Use this while on the 'Undercover Agent: Silent Jussho' quest if you do not have Rank 6...",
	constant = "USE_THIS_WHILE_ON_THE_UNDERCOVER_AGENT_SILENT_DESCRIPTION",
	export = true,
	text = {
		en = "Use this while on the 'Undercover Agent: Silent Jussho' quest if you do not have Rank 6 by this point.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果到此时你尚未达到 6 级，请在进行“卧底探员：沉默的朱肖”任务时使用此物品。",
		-- TODO: tw = "",
	},
});

local BRAWLERS_GOLD = 1299;

root(ROOTS.WorldEvents, applyclassicphase(MOP_PHASE_LANDFALL, n(BRAWLERS_GUILD, {
	timeline = {
		ADDED_5_1_0, REMOVED_6_0_2,	-- Season 1
		ADDED_6_0_3_LAUNCH, REMOVED_7_0_3_LAUNCH,	-- Season 2
		ADDED_7_1_5, REMOVED_8_0_1_LAUNCH,	-- Season 3
		ADDED_8_1_5, REMOVED_9_0_2_LAUNCH,	-- Season 4
		ADDED_11_2_7,	-- Season 5
	},
	maps = {
		DEEPRUN_TRAM,
		DEEPRUN_TRAM_BIZMOS_BRAWLPUB,
		BRAWLGAR_ARENA,
	},
	-- #if MOP
	lvl = 90,
	-- #elseif WOD
	lvl = 100,
	-- #elseif LEGION
	lvl = 110,
	-- #elseif BFA
	lvl = 120,
	-- #endif
	groups = {
		n(ACHIEVEMENTS, {
			ach(7944, {		-- Bottle Service (Season 1 & 2)
				timeline = { ADDED_5_1_0, REMOVED_7_0_3, ADDED_11_2_7 },
			}),
			ach(13191, {	-- Brawler for Azeroth (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_8_1_5, REMOVED_9_1_5 },
				groups = { title(209) },	-- Brawler <Name>
			}),
			ach(13192, {	-- Brawler for Azeroth (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_8_1_5, REMOVED_9_1_5 },
				groups = { title(209) },	-- Brawler <Name>
			}),
			ach(7941, {		-- Brawlin' and Shot Callin' (Season 1) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
				groups = { title(209) },	-- Brawler <Name>
			}),
			ach(7942, {		-- Brawlin' and Shot Callin' (Season 1) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
				groups = { title(209) },	-- Brawler <Name>
			}),
			ach(9170, {		-- Brawlin' and Shot Callin' (Season 2) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_6_0_2, REMOVED_7_0_3 },
				groups = { title(209) },	-- Brawler <Name>
			}),
			ach(9174, {		-- Brawlin' and Shot Callin' (Season 2) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_6_0_2, REMOVED_7_0_3 },
				groups = { title(209) },	-- Brawler <Name>
			}),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(8339, {		-- Collect Your Deck (Season 1 & 2) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_7_0_3 },
			})),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(8342, {		-- Collect Your Deck (Season 1 & 2) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_7_0_3 },
			})),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(8340, {		-- Deck Your Collection (Season 1) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_6_0_2 },
				groups = {
					i(98543, {	-- Wraps of the Blood-Soaked Brawler
						timeline = { ADDED_5_3_0, REMOVED_7_0_3 },
					}),
				},
			})),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(8343, {		-- Deck Your Collection (Season 1) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_6_0_2 },
				groups = {
					i(98543, {	-- Wraps of the Blood-Soaked Brawler
						timeline = { ADDED_5_3_0, REMOVED_7_0_3 },
					}),
				},
			})),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(9176, {		-- Deck Your Collection (Season 2) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_6_0_2, REMOVED_7_0_3 },
				groups = {
					i(98543, {	-- Wraps of the Blood-Soaked Brawler
						timeline = { ADDED_5_3_0, REMOVED_7_0_3 },
					}),
				},
			})),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(9177, {		-- Deck Your Collection (Season 2) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_6_0_3_LAUNCH, REMOVED_7_0_3 },
				groups = {
					i(98543, {	-- Wraps of the Blood-Soaked Brawler
						timeline = { ADDED_5_3_0, REMOVED_7_0_3 },
					}),
				},
			})),
			ach(11570, {	-- Educated Guesser
				timeline = { ADDED_7_1_5, REMOVED_8_0_1 },
			}),
			ach(7945, {		-- Haters Gonna Hate (Season 2)
				timeline = { ADDED_5_3_0, REMOVED_7_0_3, ADDED_11_2_7 },
			}),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(8335, {		-- Having a Brawl (Season 1) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_6_0_2 },
			})),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(8337, {		-- Having a Brawl (Season 1) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_6_0_2 },
			})),
			ach(11572, {	-- I Am Thrall's Complete Lack Of Surprise (Season 3)
				timeline = { ADDED_7_1_5, REMOVED_8_0_1, ADDED_11_2_7 },
			}),
			ach(13194, {	-- I Am Thrall's Complete Lack Of Surprise
				timeline = { ADDED_7_1_5, REMOVED_8_1_5, ADDED_11_2_7 },
			}),
			ach(7943, {		-- I'm Your Number One Fan (Season 1 & 2)
				timeline = { ADDED_5_1_0, REMOVED_7_0_3 },
			}),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(8336, {		-- I've Got the Biggest Brawls of Them All (Season 1) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_6_0_2 },
			})),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(8338, {		-- I've Got the Biggest Brawls of Them All (Season 1) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_6_0_2 },
			})),
			ach(11565, {	-- King of the Guild (Season 3) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_8_0_1 },
				groups = { title(209) },	-- Brawler <Name>
			}),
			ach(11566, {	-- King of the Guild (Season 3) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_8_0_1 },
			}),
			-- Wouter NOTE: idk wth Blizzard is doing but they locked people out of queuing 1 after obtaining Rank 8 (like 1 day after patch) so this isn't available yet,
			-- 				probably because Disruptron was bugged or whatever
			applyclassicphase(MOP_PHASE_ESCALATION, ach(7946, {		-- Now You're Just Showing Off (Season 1) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
			})),
			applyclassicphase(MOP_PHASE_ESCALATION, ach(8022, {		-- Now You're Just Showing Off (Season 1) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
			})),
			ach(9171, {		-- Now You're Just Showing Off (Season 2) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_6_0_2, REMOVED_7_0_3 },
			}),
			ach(9175, {		-- Now You're Just Showing Off (Season 2) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_6_0_2, REMOVED_7_0_3 },
			}),
			ach(7949, {		-- Rabble Rabble Rabble (Season 2) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_7_0_3 },
			}),
			ach(7950, {		-- Rabble Rabble Rabble (Season 2) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_7_0_3 },
			}),
			ach(11573, {	-- Rumble Club (automated)
				timeline = { ADDED_7_1_5, REMOVED_9_1_5 },
			}),
			ach(7947, {		-- The First Rule of Brawler's Guild (Season 1 or 2) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_7_0_3 },
			}),
			ach(7948, {		-- The First Rule of Brawler's Guild (Season 1 or 2) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_7_0_3 },
			}),
			ach(11558, {	-- The First Rule of Brawler's Guild (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
			}),
			ach(11559, {	-- The First Rule of Brawler's Guild (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
			}),
			ach(7940, {		-- The Second Rule of Brawler's Guild (Season 1) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
				-- #if MOP
				groups = { i(93195) },	-- Brawler's Pass
				-- #endif
			}),
			ach(7939, {		-- The Second Rule of Brawler's Guild (Season 1) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
				-- #if MOP
				groups = { i(93195) },	-- Brawler's Pass
				-- #endif
			}),
			ach(9169, {		-- The Second Rule of Brawler's Guild (Season 2) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_6_0_2, REMOVED_7_0_3 },
				-- #if WOD
				groups = { i(93195) },	-- Brawler's Pass
				-- #endif
			}),
			ach(9173, {		-- The Second Rule of Brawler's Guild (Season 2) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_6_0_2, REMOVED_7_0_3 },
				-- #if WOD
				groups = { i(93195) },	-- Brawler's Pass
				-- #endif
			}),
			ach(11563, {	-- The Second Rule of Brawler's Guild (Season 3) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_8_0_1 },
				-- #if LEGION
				groups = { i(93195) },	-- Brawler's Pass
				-- #endif
			}),
			ach(11564, {	-- The Second Rule of Brawler's Guild (Season 3) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_8_0_1 },
				-- #if LEGION
				groups = { i(93195) },	-- Brawler's Pass
				-- #endif
			}),
			ach(13189, {	-- The Second Rule of Brawler's Guild (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
				groups = { i(93195) },	-- Brawler's Pass
			}),
			ach(13190, {	-- The Second Rule of Brawler's Guild (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
				groups = { i(93195) },	-- Brawler's Pass
			}),
			ach(7937, {		-- You Are Not Your $#*@! Legplates (Season 1) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
			}),
			ach(8020, {		-- You Are Not Your $#*@! Legplates (Season 1) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
			}),
			ach(9168, {		-- You Are Not Your $#*@! Legplates (Season 2) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_6_0_2, REMOVED_7_0_3 },
			}),
			ach(9172, {		-- You Are Not Your $#*@! Legplates (Season 2) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_6_0_2, REMOVED_7_0_3 },
			}),
			ach(11560, {	-- You Are Not Your $#*@! Legplates (Season 3) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_8_0_1 },
			}),
			ach(11561, {	-- You Are Not Your $#*@! Legplates (Season 3) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_8_0_1 },
			}),
			ach(13186, {	-- You Are Not Your $#*@! Legplates (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
			}),
			ach(13188, {	-- You Are Not Your $#*@! Legplates (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
			}),
			ach(11567, {	-- You Are Not The Contents Of Your Wallet
				timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
			}),
		}),
		-- Season 4
		n(ACHIEVEMENTS, sharedData({
			timeline = { ADDED_11_2_7 },
		},{
			ach(61466, {	-- The Best There Is
				_noautomation = true,
				groups = {	-- Challenge Card and Criteria/NPC names are different. Keeping the order of the Challenge Cards.
					crit(109843, {	-- A Seagull
						providers = {
							{ "i", 143794 },	-- Challenge Card: A Seagull
							{ "n", 117207 },	-- a Seagull
						},
					}),
					crit(109816, {	-- Akama
						providers = {
							{ "i", 94184 },	-- Challenge Card: Akama
							{ "n", 67588 },	-- Akama
						},
					}),
					crit(109811, {	-- Blackmange
						providers = {
							{ "i", 142026 },	-- Challenge Card: Blackmange
							{ "n", 114902 },	-- Blackmange
						},
					}),
					crit(109813, {	-- Blind Hero
						providers = {
							{ "i", 97321 },	-- Challenge Card: Blind Hero
							{ "n", 70794 },	-- Blind Hero
						},
					}),
					crit(109834, {	-- Dark Summoner
						providers = {
							{ "i", 94179 },	-- Challenge Card: Blind Hero
							{ "n", 67678 },	-- Dark Summoner
						},
					}),
					crit(109812, {	-- Deeken
						providers = {
							{ "i", 94173 },	-- Challenge Card: Deeken
							{ "n", 67451 },	-- Deeken
						},
					}),
					crit(109810, {	-- Dominika
						providers = {
							{ "i", 94172 },	-- Challenge Card: Dominika
							{ "n", 67485 },	-- Dominika the Illusionist
						},
					}),
					crit(109870, {	-- Fjoll
						providers = {
							{ "i", 94175 },	-- Challenge Card: Fjoll
							{ "n", 67596 },	-- Fjoll
						},
					}),
					crit(109806, {	-- Fran & Riddoh
						providers = {
							{ "i", 94164 },	-- Challenge Card: Fran & Riddoh
							{ "n", 68297 },	-- Fran/Riddoh Controller
						},
					}),
					crit(109808, {	-- Ixx
						providers = {
							{ "i", 94168 },	-- Challenge Card: Ixx
							{ "n", 68253 },	-- Ixx
						},
					}),
					crit(109804, {	-- Johnny Awesome
						providers = {
							{ "i", 142032 },	-- Challenge Card: Ixx
							{ "n", 115058 },	-- Johnny Awesome
						},
					}),
					crit(109800, {	-- Kirrawk
						providers = {
							{ "i", 94163 },	-- Challenge Card: Kirrawk
							{ "n", 67269 },	-- Kirrawk
						},
					}),
					crit(109809, {	-- Leona
						providers = {
							{ "i", 94171 },	-- Challenge Card: Leona
							{ "n", 68377 },	-- Leona Earthwind
						},
					}),
					crit(109805, {	-- Mama Stormstout
						providers = {
							{ "i", 165709 },	-- Challenge Card: Mama Stormstout
							{ "n", 145594 },	-- Mama Stormstout
						},
					}),
					crit(109820, {	-- Millie Watt
						providers = {
							{ "i", 94174 },	-- Challenge Card: Millie Watt
							{ "n", 67591 },	-- Millie Watt
						},
					}),
					crit(109802, {	-- Nibbleh
						providers = {
							{ "i", 97283 },	-- Challenge Card: Nibbleh
							{ "n", 70656 },	-- Nibbleh
						},
					}),
					crit(109814, {	-- Proboskus
						providers = {
							{ "i", 94176 },	-- Challenge Card: Proboskus
							{ "n", 68252 },	-- Proboskus
						},
					}),
					crit(109835, {	-- Sanoriak
						providers = {
							{ "i", 94167 },	-- Challenge Card: Sanoriak
							{ "n", 67268 },	-- Sanoriak
						},
					}),
					crit(109831, {	-- T440 Dual-Mode Robot
						providers = {
							{ "i", 97559 },	-- Challenge Card: T440 Dual-Mode Robot
							{ "n", 70983 },	-- T440 Dual-Mode Robot
						},
					}),
					crit(109803, {	-- Thog Hammerspace
						providers = {
							{ "i", 166809 },	-- Challenge Card: Thog Hammerspace
							{ "n", 149717 },	-- Thog Hammerspace
						},
					}),
					crit(109801, {	-- Unguloxx
						providers = {
							{ "i", 94186 },	-- Challenge Card: Unguloxx
							{ "n", 68250 },	-- Unguloxx
						},
					}),
					crit(109815, {	-- Vian
						providers = {
							{ "i", 93824 },	-- Challenge Card: Vian
							{ "n", 67579 },	-- Vian the Volatile
						},
					}),
					crit(109807, {	-- Vishas
						providers = {
							{ "i", 94161 },	-- Challenge Card: Vishas
							{ "n", 67572 },	-- Dungeon Master Vishas
						},
					}),
					crit(109821, {	-- Yikkan Izu
						providers = {
							{ "i", 94183 },	-- Challenge Card: Yikkan Izu
							{ "n", 68256 },	-- Yikkan Izu
						},
					}),
				},
			}),
			ach(61413, {	-- The First Rule of Brawler's Guild
				races = ALLIANCE_ONLY,
			}),
			ach(61414, {	-- The First Rule of Brawler's Guild
				races = HORDE_ONLY,
			}),
		})),
		-- Season 4 - Challenges
		n(ACHIEVEMENTS, sharedData({
			crs = {
				254940,	-- Challenge Broker Senna
				253381,	-- Challenge Broker Guo
			},
			timeline = { ADDED_11_2_7 },
		},{
			ach(61429, {	-- Brawl Star
				groups = { title(666) },	-- Brawl Star <Name>
			}),
			ach(61421),	-- A Prime Ordeal
			ach(61422),	-- Audience Participation
			ach(61419),	-- Brawler's Chilled
			ach(61424),	-- Brawlzilla
			ach(61426),	-- Bare Knuckle Brawl
			ach(61423),	-- Featherweight Brawler
			ach(61425),	-- Hot Footed
			ach(61420),	-- Let Me Solo It
		})),
		-- #if BEFORE LEGION
		n(BOSSES, {
			n(67262, {	-- Bruce
				applyclassicphase(MOP_PHASE_ESCALATION, i(97983, {	-- Modified Chomping Apparatus
					timeline = { ADDED_5_3_0, REMOVED_7_0_3_LAUNCH },
				})),
			}),
		}),
		-- #endif
		n(FACTIONS, {
			faction(FACTION_BRAWLPUB_SEASON_1, {	-- Bizmo's Brawlpub (Season 1) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
				-- #if BEFORE 5.5.3
				description = BEFORE_PHASE_YOU_CAN_ONLY_REACH_RANK_DESCRIPTION,
				minReputation = { FACTION_BRAWLPUB_SEASON_1, 8 },	-- Rank 8
				-- #endif
			}),
			faction(FACTION_BRAWLPUB_SEASON_2, {	-- Bizmo's Brawlpub (Season 2) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_6_0_3_LAUNCH, REMOVED_7_0_3_LAUNCH },
			}),
			faction(FACTION_BRAWLPUB_SEASON_3, {	-- Bizmo's Brawlpub (Season 3) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_8_0_1_LAUNCH },
			}),
			faction(FACTION_BRAWLPUB_SEASON_4, {	-- Bizmo's Brawlpub (Season 4) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
			}),
			faction(FACTION_BRAWLPUB_SEASON_5, {	-- Bizmo's Brawlpub (Season 5) (Alliance)
				races = ALLIANCE_ONLY,
				timeline = { ADDED_11_2_7 },
			}),
			faction(FACTION_BRAWLGAR_SEASON_1, {	-- Brawl'gar Arena (Season 1) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_6_0_2 },
				-- #if BEFORE 5.5.3
				description = BEFORE_PHASE_YOU_CAN_ONLY_REACH_RANK_DESCRIPTION,
				minReputation = { FACTION_BRAWLGAR_SEASON_1, 8 },	-- Rank 8
				-- #endif
			}),
			faction(FACTION_BRAWLGAR_SEASON_2, {	-- Brawl'gar Arena (Season 2) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_6_0_3_LAUNCH, REMOVED_7_0_3_LAUNCH },
			}),
			faction(FACTION_BRAWLGAR_SEASON_3, {	-- Brawl'gar Arena (Season 3) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_8_0_1_LAUNCH },
			}),
			faction(FACTION_BRAWLGAR_SEASON_4, {	-- Brawl'gar Arena (Season 4) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
			}),
			faction(FACTION_BRAWLGAR_SEASON_5, {	-- Brawl'gar Arena (Season 5) (Horde)
				races = HORDE_ONLY,
				timeline = { ADDED_11_2_7 },
			}),
		}),
		n(QUESTS, appendGroups(
			-- MOP
			applyclassicphase(MOP_PHASE_ESCALATION, sharedData({ timeline = { ADDED_5_3_0, REMOVED_7_0_3_LAUNCH } }, {
				q(32836, {	-- A Knockoff Grumplefloot
					qs = 97978,	-- Knockoff Grumplefloot (QS!)
				}),
				q(32837, {	-- Grandpa Grumplefloot
					sourceQuest = 32836,	-- A Knockoff Grumplefloot
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Grandpa Grumplefloot defeated
							-- Wouter TODO: verify NPC ID - ID for same NPC 70736 is also used in Brawler's Guild
							provider = { "n", 70689 },	-- Grandpa Grumplefloot
						}),
						i(98079),	-- Floot-Tooter's Tunic
						i(98099),	-- Giant Sack of Coins
					},
				}),
				q(32838, {	-- A Tale of Romance and Chivalry
					qs = 97979,	-- The Bear and the Lady Fair (QS!)
				}),
				q(32839, {	-- The Bear and the Lady Fair
					sourceQuest = 32838,	-- A Tale of Romance and Chivalry
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Argh defeated
							provider = { "n", 70748 },	-- Argh
						}),
						i(98080),	-- Gorgeous Blouse
						i(98102),	-- Overflowing Sack of Coins
					},
				}),
				q(32840, {	-- Boom Boom's Fuse
					qs = 97980,	-- Hozen-Fur Fuse (QS!)
				}),
				q(32841, {	-- Master Boom Boom
					sourceQuest = 32840,	-- Boom Boom's Fuse
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Master Boom Boom defeated
							provider = { "n", 70677 },	-- Master Boom Boom
						}),
						i(98081),	-- The Boomshirt
						i(98099),	-- Giant Sack of Coins
					},
				}),
				q(32842, {	-- Teeth Like Swords
					qs = 97981,	-- Impeccably Sharp Tooth (QS!)
				}),
				q(32843, {	-- Razorgrin
					sourceQuest = 32842,	-- Teeth Like Swords
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Razorgrin defeated
							provider = { "n", 71085 },	-- Razorgrin
						}),
						i(98083),	-- Sharkskin Tunic
						i(98100),	-- Humongous Sack of Coins
					},
				}),
				q(32844, {	-- Secret of the Ooze
					qs = 97982,	-- Vial of Reddish Ooze (QS!)
				}),
				q(32845, {	-- Splat
					sourceQuest = 32844,	-- Secret of the Ooze
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Splat defeated
							-- Wouter TODO: verify NPC ID - ID for same NPC 70736 is also used in Brawler's Guild
							provider = { "n", 70737 },	-- Splat
						}),
						i(98084),	-- Ooze-Soaked Shirt
						i(98100),	-- Humongous Sack of Coins
					},
				}),
				q(32846, {	-- Modified Chomping Apparatus
					qs = 97983,	-- Modified Chomping Apparatus (QS!)
				}),
				q(32847, {	-- Mecha-Bruce
					sourceQuest = 32846,	-- Modified Chomping Apparatus
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Mecha-Bruce defeated
							provider = { "n", 71081 },	-- Mecha-Bruce
						}),
						i(98085),	-- Brucehide Jersey
						i(98101),	-- Enormous Sack of Coins
					},
				}),
				q(32848, {	-- Frost-Tipped Eggshell
					qs = 97984,	-- Frost-Tipped Eggshell (QS!)
				}),
				q(32849, {	-- Dippy and Doopy
					sourceQuest = 32848,	-- Frost-Tipped Eggshell
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Dippy & Doopy defeated
							providers = {
								{ "n", 70647 },	-- Dippy
								{ "n", 70648 },	-- Doopy
							},
						}),
						i(98086),	-- Tuxedo-Like Shirt
						i(98100),	-- Humongous Sack of Coins
					},
				}),
				q(32850, {	-- Last Year's Model
					qs = 97985,	-- Dusty Old Robot (QS!)
				}),
				q(32851, {	-- Blingtron 3000
					sourceQuest = 32850,	-- Last Year's Model
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Blingtron 3000 defeated
							provider = { "n", 70740 },	-- Blingtron 3000
						}),
						i(98091),	-- Last Season's Shirt
						i(98101),	-- Enormous Sack of Coins
					},
				}),
				q(32852, {	-- The Digmaster's Earthblade
					qs = 97986,	-- Digmaster's Earthblade (QS!)
				}),
				q(32853, {	-- Mingus Diggs
					sourceQuest = 32852,	-- The Digmaster's Earthblade
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Mingus Diggs defeated
							provider = { "n", 70616 },	-- Mingus Diggs
						}),
						i(98092),	-- Digmaster's Bodysleeve
						i(98103),	-- Gigantic Sack of Coins
					},
				}),
				q(32854, {	-- Well-Worn Blindfold
					qs = 97987,	-- Well-Worn Blindfold (QS!)
				}),
				q(32855, {	-- The Blind Hero
					sourceQuest = 32854,	-- Well-Worn Blindfold
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Blind Hero defeated
							provider = { "n", 70794 },	-- Blind Hero
						}),
						i(98093),	-- Sightless Mantle
						i(98103),	-- Gigantic Sack of Coins
					},
				}),
				q(32856, {	-- Paper-Covered Rock
					provider = { "i", 97988 },	-- Paper-Covered Rock
				}),
				q(32857, {	-- Ro-Shambo
					sourceQuest = 32856,	-- Paper-Covered Rock
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Ro-Shambo defeated
							provider = { "n", 70749 },	-- Ro-Shambo
						}),
						i(98087),	-- Paper Shirt
						i(98102),	-- Overflowing Sack of Coins
					},
				}),
				q(32858, {	-- Raptorhide Boxing Gloves
					qs = 97990,	-- Raptorhide Boxing Gloves (QS!)
				}),
				q(32859, {	-- Ty'thar
					sourceQuest = 32858,	-- Raptorhide Boxing Gloves
					aqd = {
						qg = 70752,	-- Card Trader Leila
						coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					hqd = {
						qg = 70751,	-- Card Trader Ami
						coord = { 60.4, 77.5, BRAWLGAR_ARENA },
					},
					groups = {
						objective(1, {	-- 0/1 Ty'thar defeated
							provider = { "n", 70666 },	-- Ty'thar
						}),
						i(98082),	-- Undisputed Champion's Shirt
						i(98099),	-- Giant Sack of Coins
					},
				}),
			})),
			-- WOD
			sharedData({ timeline = { ADDED_6_0_2, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 }, }, {
				q(36702, {	-- Meatball
					description = REACH_RANK_IN_THE_ARENA_DESCRIPTION,
					qg = 86272,	-- Meatball
					coords = {
						{ 56.7, 77.3, BRAWLGAR_ARENA },
						{ 61.4, 27.0, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					},
					groups = { follower(203) },	-- Meatball
				}),
			}),
			-- BFA
			sharedData({ timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH }, races = ALLIANCE_ONLY }, {
				q(55002, {	-- Murder at the Brawlpub
					description = THIS_QUEST_CAN_BE_ACCEPTED_AFTER_YOU_SUCCESSFULLY_DESCRIPTION,
					qg = 68363,	-- Quackenbush <Bizmo's Brawlpub Quartermaster>
					coord = { 54.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				}),
				q(55003, {	-- Put Up Your Dukes
					sourceQuest = 55002,	-- Murder at the Brawlpub
					qg = 150313,	-- Commander Daalo
					coord = { 72.7, 68.4, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				}),
				q(55004, {	-- Undercover Agent: Ann Dennyson
					sourceQuest = 55003,	-- Put Up Your Dukes
					qg = 150313,	-- Commander Daalo
					coord = { 72.7, 68.4, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				}),
				q(55005, {	-- The Financial Participation Incentive
					sourceQuest = 55004,	-- Undercover Agent: Ann Dennyson
					qg = 150314,	-- Ann Dennyson
					coord = { 69.7, 36.7, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					cost = { { "i", 143762, 1 } },	-- High Roller's Contract
				}),
				q(55006, {	-- A Favor for Your Old Chum Winifred
					sourceQuest = 55005,	-- The Financial Participation Incentive
					qg = 68365,	-- Lord Winifred Browne <Prediction Incentives>
					coord = { 63.2, 40.9, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				}),
				q(55007, {	-- Lord Browne's Debts
					sourceQuest = 55006,	-- A Favor for Your Old Chum Winifred
					qg = 68365,	-- Lord Winifred Browne <Prediction Incentives>
					coord = { 63.3, 40.6, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					cost = { { "i", 164935, 1 } },	-- Challenge Card: Lord Sylysthrel
					groups = {
						i(164941),	-- Huge Pile of Legitimately-Earned Brawler's Gold (QI!)
					},
				}),
				q(55008, {	-- Evidence Packet: Lord Winifred Browne
					sourceQuest = 55007,	-- Lord Browne's Debts
					qg = 150314,	-- Ann Dennyson
					coord = { 68.0, 36.6, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					groups = {
						i(167034),	-- Evidence Packet: Lord Winifred Browne (QI!)
					},
				}),
				q(55009, {	-- Undercover Agent: Saralara Fizzlesprang
					sourceQuest = 55008,	-- Evidence Packet: Lord Winifred Browne
					qg = 150313,	-- Commander Daalo
					coord = { 72.7, 68.4, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				}),
				q(55010, {	-- Soul Splinters
					description = YOU_CAN_SAVE_PREVIOUSLY_EARNED_BRAWLERS_PURSES_AND_DESCRIPTION,
					sourceQuest = 55009,	-- Undercover Agent: Saralara Fizzlesprang
					qg = 150317,	-- Shadowmaster O'Flannerty
					coord = { 68.0, 24.8, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					groups = { i(164928) },	-- Soul Splinter (QI!)
				}),
				q(55011, {	-- Super Soul Splinters
					description = YOU_CAN_SAVE_PREVIOUSLY_EARNED_RUMBLERS_PURSES_AND_DESCRIPTION,
					sourceQuest = 55010,	-- Soul Splinters
					qg = 150317,	-- Shadowmaster O'Flannerty
					coord = { 68.0, 24.8, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					groups = { i(164929) },	-- Super Soul Splinter (QI!)
				}),
				q(55012, {	-- Cause for Concern
					sourceQuest = 55011,	-- Super Soul Splinters
				}),
				q(55013, {	-- The Precious 13-Tooth Gogglegear
					sourceQuest = 55012,	-- Cause for Concern
					qg = 150315,	-- Saralara Fizzlesprang
					coord = { 44.4, 34.6, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					cost = { { "i", 94178, 1 } },	-- Challenge Card: G.G. Engineering
					groups = { i(164937) },	-- 13-Tooth Gogglegear (QI!)
				}),
				q(55014, {	-- The Fizzlesprang Goggle Experiment
					sourceQuest = 55013,	-- The Precious 13-Tooth Gogglegear
					qg = 150315,	-- Saralara Fizzlesprang
					coord = { 44.4, 34.6, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					groups = { i(167033) },	-- Saralara's Goggles (QI!)
				}),
				q(55015, {	-- Evidence Packet: Shadowmaster O'Flannerty
					sourceQuest = 55014,	-- The Fizzlesprang Goggle Experiment
					qg = 150315,	-- Saralara Fizzlesprang
					coord = { 44.4, 34.6, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					groups = { i(167035) },	-- Evidence Packet: Shadowmaster O'Flannerty (QI!)
				}),
				q(55016, {	-- Undercover Agent: Silent Jussho
					sourceQuest = 55015,	-- Evidence Packet: Shadowmaster O'Flannerty
					qg = 150313,	-- Commander Daalo
					coord = { 72.7, 68.4, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					cost = { { "i", 143759, 1 } },	-- VIP Room Rental Form
				}),
				q(55017, {	-- Flaunt It If You Got It
					sourceQuest = 55016,	-- Undercover Agent: Silent Jussho
					qg = 70722,	-- Grant Lazarby
					coord = { 33.1, 64.3, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					cost = {
						{ "i", 98121, 1 },	-- Amberseed Bun
						{ "i", 98117, 1 },	-- Moneybrau
						{ "i", 143758, 1 },	-- Free Drinks Voucher
					},
				}),
				q(55018, {	-- Simply Dying of Boredom
					sourceQuest = 55017,	-- Flaunt It If You Got It
					qg = 70722,	-- Grant Lazarby
					coord = { 33.1, 64.3, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					groups = { i(167038) },	-- Bizmo's Brawlpub Sign (QI!)
				}),
				q(55019, {	-- Evidence Packet: Grant Lazarby
					sourceQuest = 55018,	-- Simply Dying of Boredom
					qg = 150316,	-- Silent Jussho
					coord = { 30.3, 87.7, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
					groups = { i(167036) },	-- Evidence Packet: Grant Lazarby (QI!)
				}),
				q(55020, {	-- The Brawlpub Trial
					sourceQuest = 55019,	-- Evidence Packet: Grant Lazarby
					qg = 150313,	-- Commander Daalo
					coord = { 72.7, 68.4, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				}),
				q(55021, {	-- A Clue from Area 52
					sourceQuest = 55020,	-- The Brawlpub Trial
					qg = 150313,	-- Commander Daalo
					coord = { 72.7, 68.4, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				}),
				q(55022, {	-- Solving the Mystery
					sourceQuest = 55021,	-- A Clue from Area 52
					qg = 150320,	-- Bizmo
					coord = { 31.1, 66.5, NETHERSTORM },
					cost = { { "i", 164936, 1 } },	-- Mysterious Challenge Card
					groups = { i(166724) },	-- Bruce (MOUNT!)
				}),
			}),
			sharedData({ timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH }, races = HORDE_ONLY }, {
				q(53914, {	-- Murder at the Brawl'gar Arena
					description = THIS_QUEST_CAN_BE_ACCEPTED_AFTER_YOU_SUCCESSFULLY_DESCRIPTION,
					qg = 68364,	-- Paul North
					coord = { 50.8, 29.4, BRAWLGAR_ARENA },
				}),
				q(53915, {	-- Put Up Your Dukes
					sourceQuest = 53914,	-- Murder at the Brawl'gar Arena
					qg = 145581,	-- Commander Arlu Ravenhide
					coord = { 43.4, 97.0, BRAWLGAR_ARENA },
				}),
				q(53917, {	-- Undercover Agent: Sharisanda
					sourceQuest = 53915,	-- Put Up Your Dukes
					qg = 145581,	-- Commander Arlu Ravenhide
					coord = { 43.4, 97.0, BRAWLGAR_ARENA },
				}),
				q(53918, {	-- The Financial Participation Incentive
					sourceQuest = 53917,	-- Undercover Agent: Sharisanda
					qg = 145582,	-- Sharisanda
					coord = { 48.8, 79.8, BRAWLGAR_ARENA },
					cost = { { "i", 142318, 1 } },	-- High Roller's Contract
				}),
				q(53920, {	-- A Favor for Your Ol' Pal Buxdoggle
					sourceQuest = 53918,	-- The Financial Participation Incentive
					qg = 68372,	-- Pit Boss Buxdoggle
					coord = { 49.2, 68.0, BRAWLGAR_ARENA },
				}),
				q(53921, {	-- The Pit Boss's Debts
					sourceQuest = 53920,	-- A Favor for Your Ol' Pal Buxdoggle
					qg = 68372,	-- Pit Boss Buxdoggle
					coord = { 49.2, 68.0, BRAWLGAR_ARENA },
					groups = { i(164941) },	-- Huge Pile of Legitimately-Earned Brawler's Gold (QI!)
				}),
				q(53922, {	-- Evidence Packet: Pit Boss Buxdoggle
					sourceQuest = 53921,	-- The Pit Boss's Debts
					qg = 145582,	-- Sharisanda
					coord = { 48.8, 79.8, BRAWLGAR_ARENA },
					groups = { i(164962) },	-- Evidence Packet: Pit Boss Buxdoggle (QI!)
				}),
				q(53923, {	-- Undercover Agent: Stone Guard Mollivox
					sourceQuest = 53922,	-- Evidence Packet: Pit Boss Buxdoggle
					qg = 145581,	-- Commander Arlu Ravenhide
					coord = { 43.4, 97.0, BRAWLGAR_ARENA },
				}),
				q(53924, {	-- Soul Splinters
					description = YOU_CAN_SAVE_PREVIOUSLY_EARNED_BRAWLERS_PURSES_AND_DESCRIPTION,
					sourceQuest = 53923,	-- Undercover Agent: Stone Guard Mollivox
					qg = 145691,	-- Shadowmaster Skrizzik
					coord = { 37.4, 33.0, BRAWLGAR_ARENA },
					groups = { i(164928) },	-- Soul Splinter (QI!)
				}),
				q(53925, {	-- Super Soul Splinters
					sourceQuest = 53924,	-- Soul Splinters
					qg = 145691,	-- Shadowmaster Skrizzik
					coord = { 37.4, 33.0, BRAWLGAR_ARENA },
					groups = { i(164929) },	-- Super Soul Splinter (QI!)
				}),
				q(53926, {	-- Cause for Concern
					sourceQuest = 53925,	-- Super Soul Splinters
				}),
				q(53927, {	-- The Precious 13-Tooth Gogglegear
					sourceQuest = 53926,	-- Cause for Concern
					qg = 145583,	-- Stone Guard Mollivox
					coord = { 50.0, 12.4, BRAWLGAR_ARENA },
					groups = { i(164937) },	-- 13-Tooth Gogglegear (QI!)
				}),
				q(53928, {	-- The Mollivox Goggle Experiment
					sourceQuest = 53927,	-- The Precious 13-Tooth Gogglegear
					qg = 145583,	-- Stone Guard Mollivox
					coord = { 50.0, 12.4, BRAWLGAR_ARENA },
					groups = { i(164943) },	-- Mollivox's Goggles (QI!)
				}),
				q(53929, {	-- Evidence Packet: Shadowmaster Skrizzik
					sourceQuest = 53928,	-- The Mollivox Goggle Experiment
					qg = 145583,	-- Stone Guard Mollivox
					coord = { 50.0, 12.4, BRAWLGAR_ARENA },
					groups = { i(164963) },	-- Evidence Packet: Shadowmaster Skrizzik (QI!)
				}),
				q(53930, {	-- Undercover Agent: Nugg Lumbo
					sourceQuest = 53929,	-- Evidence Packet: Shadowmaster Skrizzik
					qg = 145581,	-- Commander Arlu Ravenhide
					coord = { 43.4, 97.0, BRAWLGAR_ARENA },
					cost = { { "i", 143759, 1 } },	-- VIP Room Rental Form
				}),
				q(53931, {	-- Flaunt It If You Got It
					sourceQuest = 53930,	-- Undercover Agent: Nugg Lumbo
					qg = 70716,	-- Libbiara Blightrunner
					coord = { 31.2, 54.0, BRAWLGAR_ARENA },
					cost = { { "i", 142311, 1 } },	-- Free Drinks Voucher
				}),
				q(53952, {	-- Simply Dying of Boredom
					sourceQuest = 53931,	-- Flaunt It If You Got It
					qg = 70716,	-- Libbiara Blightrunner
					coord = { 31.2, 54.0, BRAWLGAR_ARENA },
					groups = { i(164947) },	-- Brawl'gar Arena Sign (QI!)
				}),
				q(53932, {	-- Evidence Packet: Libbiara Blightrunner
					sourceQuest = 53952,	-- Simply Dying of Boredom
					qg = 145584,	-- Nugg Lumbo
					coord = { 29.8, 50.0, BRAWLGAR_ARENA },
					groups = { i(164964) },	-- Evidence Packet: Libbiara Blightrunner (QI!)
				}),
				q(53933, {	-- The Brawl'gar Trial
					sourceQuest = 53932,	-- Evidence Packet: Libbiara Blightrunner
					qg = 145581,	-- Commander Arlu Ravenhide
					coord = { 43.4, 97.0, BRAWLGAR_ARENA },
				}),
				q(53934, {	-- A Clue from Area 52
					sourceQuest = 53933,	-- The Brawl'gar Trial
					qg = 145581,	-- Commander Arlu Ravenhide
					coord = { 43.4, 97.0, BRAWLGAR_ARENA },
				}),
				q(53935, {	-- Solving the Mystery
					sourceQuest = 53934,	-- A Clue from Area 52
					qg = 149808,	-- Boss Bazzelflange
					maps = { NETHERSTORM },
					groups = { i(166724) },	-- Bruce (MOUNT!)
				}),
			}),
			-- TWW
			sharedData({ timeline = { ADDED_11_2_7 }, races = ALLIANCE_ONLY }, {
				q(92845, {	-- By Invitation Only?
					qg = 253181,	-- Babbling Brawler
					DisablePartySync = true,
					coords = {
						{ 51.2, 43.4, DORNOGAL },
						{ 66.6, 72.2, STORMWIND_CITY },
						-- #if AFTER MID
						{ 43.0, 77.0, MAP.MIDNIGHT.SILVERMOON_CITY },
						-- #endif
					},
					isBreadcrumb = true,
				}),
				q(92851, {	-- Questionable Qualifications
					sourceQuest = 92845,	-- By Invitation Only?
					qg = 253170,	-- Pick Butterworth
					lockCriteria = { 1,
						"achID", 61413,	-- The First Rule of Brawler's Guild [A]
						"achID", 61414,	-- The First Rule of Brawler's Guild [H]
					},
					DisablePartySync = true,
					coord = { 53.7, 61.6, DEEPRUN_TRAM },
					groups = { i(254690) },	-- Blood-Soaked Invitation
				}),
				q(94363, {	-- The Gloves Are Off
					sourceQuest = 92851,	-- Questionable Qualifications
					qg = 253170,	-- Pick Butterworth
					coords = {
						{ 53.7, 61.6, DEEPRUN_TRAM },
						{ 55.2, 61.4, DEEPRUN_TRAM },
					},
				}),
			}),
			sharedData({ timeline = { ADDED_11_2_7 }, races = HORDE_ONLY }, {
				q(92715, {	-- By Invitation Only?
					qg = 252857,	-- Garrulous Gladiator
					DisablePartySync = true,
					coords = {
						{ 51.4, 40.1, DORNOGAL },
						{ 46.0, 60.8, ORGRIMMAR },
					},
					isBreadcrumb = true,
				}),
				q(92740, {	-- Questionable Qualifications
					sourceQuest = 92715,	-- By Invitation Only?
					qg = 252933,	-- Alton Philips
					coord = { 73.4, 31.6, ORGRIMMAR },
					lockCriteria = { 1,
						"achID", 61413,	-- The First Rule of Brawler's Guild [A]
						"achID", 61414,	-- The First Rule of Brawler's Guild [H]
					},
					DisablePartySync = true,
					groups = { i(254690) },	-- Blood-Soaked Invitation
				}),
				q(94372, {	-- The Gloves Are Off
					sourceQuest = 92740,	-- Questionable Qualifications
					qg = 252933,	-- Alton Philips
					coord = { 73.4, 31.6, ORGRIMMAR },
				}),
			})
		)),
		n(REWARDS, {
			i(92718, {	-- Brawler's Purse
				-- #if BFA
				description = AWARDED_FOR_WINNING_A_BRAWL_IF_YOU_HAVENT_DESCRIPTION,
				-- #else
				description = AWARDED_FOR_WINNING_A_BRAWL_DESCRIPTION,
				-- #endif
			}),
			i(92719, {	-- Bulging Brawler's Purse
				-- #if BFA
				description = AWARDED_FOR_WINNING_A_BRAWL_IF_YOU_HAVENT_DESCRIPTION,
				-- #else
				description = AWARDED_FOR_WINNING_A_RANDOM_BRAWL_DESCRIPTION,
				-- #endif
			}),
			i(164938, {	-- G.G. Gearbox
				timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
				-- #if BFA
				description = AWARDED_FOR_BEATING_THE_G_G_ENGINEERING_CHALLENGE_DESCRIPTION,
				-- #else
				description = AWARDED_FOR_BEATING_THE_G_G_ENGINEERING_CHALLENGE_86B7B_DESCRIPTION,
				-- #endif
			}),
			i(164931, {	-- Rumbler's Purse
				timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
				-- #if BFA
				description = AWARDED_FOR_WINNING_A_RUMBLE_IF_YOU_HAVENT_DESCRIPTION,
				-- #else
				description = AWARDED_FOR_WINNING_A_RUMBLE_DESCRIPTION,
				-- #endif
			}),
		}),
		n(VENDORS, {
			n(145695, {	-- "Bad Luck" Symmes <Brawl'gar Arena Quartermaster>
				sourceQuest = 53914,	-- Murder at the Brawl'gar Arena
				coord = { 50.8, 29.4, BRAWLGAR_ARENA },
				races = HORDE_ONLY,
				timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
				sym = { {"sub", "common_vendor", 68364} },	-- Paul North <Brawl'gar Arena Quartermaster>
			}),
			n(70751, {	-- Card Trader Ami
				coord = { 60.4, 77.5, BRAWLGAR_ARENA },
				races = HORDE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
				groups = {
					i(143794, {	-- Challenge Card: A Seagull
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94184, {	-- Challenge Card: Akama
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142040, {	-- Challenge Card: Ash'katzuum
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142041, {	-- Challenge Card: Bill the Janitor
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142026, {	-- Challenge Card: Blackmange
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94166, {	-- Challenge Card: Blat
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97321, {	-- Challenge Card: Blind Hero
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97445, {	-- Challenge Card: Blingtron 3000
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(93823, {	-- Challenge Card: Bruce
						timeline = { ADDED_5_3_0, REMOVED_7_0_3_LAUNCH, ADDED_11_2_7 },
						groups = {
							n(67262, {	-- Bruce
								applyclassicphase(MOP_PHASE_ESCALATION, i(97983, {	-- Modified Chomping Apparatus
									timeline = { ADDED_5_3_0, REMOVED_7_0_3_LAUNCH },
								})),
							}),
						},
					}),
					i(142033, {	-- Challenge Card: Carl
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94170, {	-- Challenge Card: Crush
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94179, {	-- Challenge Card: Dark Summoner
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94173, {	-- Challenge Card: Deeken
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94162, {	-- Challenge Card: Dippy
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97280, {	-- Challenge Card: Dippy & Doopy
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94172, {	-- Challenge Card: Dominika
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142043, {	-- Challenge Card: Doomflipper
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94182, {	-- Challenge Card: Epicus Maximus
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94175, {	-- Challenge Card: Fjoll
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94164, {	-- Challenge Card: Fran & Riddoh
						timeline = { ADDED_5_2_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(94178, {	-- Challenge Card: G.G. Engineering
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					})),
					i(253515, {	-- Challenge Card: Glorp
						timeline = { ADDED_11_2_7 },
					}),
					i(94160, {	-- Challenge Card: Goredome
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94168, {	-- Challenge Card: Ixx
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142032, {	-- Challenge Card: Johnny Awesome
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94165, {	-- Challenge Card: King Kulaka
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94163, {	-- Challenge Card: Kirrawk
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(144439, {	-- Challenge Card: Klunk
						timeline = { ADDED_7_2_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94171, {	-- Challenge Card: Leona
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94177, {	-- Challenge Card: Leper Gnomes
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(164935, {	-- Challenge Card: Lord Sylysthrel
						timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
					}),
					i(165709, {	-- Challenge Card: Mama Stormstout
						timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94181, {	-- Challenge Card: Meatball
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97563, {	-- Challenge Card: Mecha-Bruce
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94174, {	-- Challenge Card: Millie Watt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97283, {	-- Challenge Card: Nibbleh
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142029, {	-- Challenge Card: Ogrewatch
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142042, {	-- Challenge Card: Ooliss
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(143899, {	-- Challenge Card: Oso the Betrayer
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94176, {	-- Challenge Card: Proboskus
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97566, {	-- Challenge Card: Razorgrin
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(253575, {	-- Challenge Card: Renegade Swabbie
						timeline = { ADDED_11_2_7 },
					}),
					i(94167, {	-- Challenge Card: Sanoriak
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142045, {	-- Challenge Card: Stitches
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(253581, {	-- Challenge Card: Sunny
						timeline = { ADDED_11_2_7 },
					}),
					i(97559, {	-- Challenge Card: T440 Dual-Mode Robot
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(253868, {	-- Challenge Card: The Quacken
						timeline = { ADDED_11_2_7 },
					}),
					i(166809, {	-- Challenge Card: Thog Hammerspace
						timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142037, {	-- Challenge Card: Topps
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94186, {	-- Challenge Card: Unguloxx
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(93824, {	-- Challenge Card: Vian
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94161, {	-- Challenge Card: Vishas
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94183, {	-- Challenge Card: Yikkan Izu
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(164936, {	-- Mysterious Challenge Card
						timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
						description = IF_YOU_FAIL_TO_KILL_XAN_SALLISH_FOR_DESCRIPTION,
						groups = {
							n(145782, {	-- Xan-Sallish <Blade of the Watcher>
								i(164940, {	-- Mysterious Satchel
									i(164942),	-- Shadowscrawled Tome
								}),
							}),
						},
					}),
				},
			}),
			n(70752, {	-- Card Trader Leila
				coord = { 52.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_1_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
				groups = {
					i(143794, {	-- Challenge Card: A Seagull
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94184, {	-- Challenge Card: Akama
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142040, {	-- Challenge Card: Ash'katzuum
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142041, {	-- Challenge Card: Bill the Janitor
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142026, {	-- Challenge Card: Blackmange
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94166, {	-- Challenge Card: Blat
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97321, {	-- Challenge Card: Blind Hero
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97445, {	-- Challenge Card: Blingtron 3000
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(93823, {	-- Challenge Card: Bruce
						timeline = { ADDED_5_3_0, REMOVED_7_0_3_LAUNCH, ADDED_11_2_7 },
						groups = {
							n(67262, {	-- Bruce
								applyclassicphase(MOP_PHASE_ESCALATION, i(97983, {	-- Modified Chomping Apparatus
									timeline = { ADDED_5_3_0, REMOVED_7_0_3_LAUNCH },
								})),
							}),
						},
					}),
					i(142033, {	-- Challenge Card: Carl
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94170, {	-- Challenge Card: Crush
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94179, {	-- Challenge Card: Dark Summoner
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94173, {	-- Challenge Card: Deeken
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94162, {	-- Challenge Card: Dippy
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97280, {	-- Challenge Card: Dippy & Doopy
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94172, {	-- Challenge Card: Dominika
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142043, {	-- Challenge Card: Doomflipper
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94182, {	-- Challenge Card: Epicus Maximus
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94175, {	-- Challenge Card: Fjoll
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94164, {	-- Challenge Card: Fran & Riddoh
						timeline = { ADDED_5_2_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(94178, {	-- Challenge Card: G.G. Engineering
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					})),
					i(253515, {	-- Challenge Card: Glorp
						timeline = { ADDED_11_2_7 },
					}),
					i(94160, {	-- Challenge Card: Goredome
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94168, {	-- Challenge Card: Ixx
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142032, {	-- Challenge Card: Johnny Awesome
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94165, {	-- Challenge Card: King Kulaka
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94163, {	-- Challenge Card: Kirrawk
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(144439, {	-- Challenge Card: Klunk
						timeline = { ADDED_7_2_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94171, {	-- Challenge Card: Leona
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94177, {	-- Challenge Card: Leper Gnomes
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(164935, {	-- Challenge Card: Lord Sylysthrel
						timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
					}),
					i(165709, {	-- Challenge Card: Mama Stormstout
						timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94181, {	-- Challenge Card: Meatball
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97563, {	-- Challenge Card: Mecha-Bruce
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94174, {	-- Challenge Card: Millie Watt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97283, {	-- Challenge Card: Nibbleh
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142029, {	-- Challenge Card: Ogrewatch
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142042, {	-- Challenge Card: Ooliss
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(143899, {	-- Challenge Card: Oso the Betrayer
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94176, {	-- Challenge Card: Proboskus
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(97566, {	-- Challenge Card: Razorgrin
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(253575, {	-- Challenge Card: Renegade Swabbie
						timeline = { ADDED_11_2_7 },
					}),
					i(94167, {	-- Challenge Card: Sanoriak
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142045, {	-- Challenge Card: Stitches
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(253581, {	-- Challenge Card: Sunny
						timeline = { ADDED_11_2_7 },
					}),
					i(97559, {	-- Challenge Card: T440 Dual-Mode Robot
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(253868, {	-- Challenge Card: The Quacken
						timeline = { ADDED_11_2_7 },
					}),
					i(166809, {	-- Challenge Card: Thog Hammerspace
						timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(142037, {	-- Challenge Card: Topps
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94186, {	-- Challenge Card: Unguloxx
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(93824, {	-- Challenge Card: Vian
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94161, {	-- Challenge Card: Vishas
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(94183, {	-- Challenge Card: Yikkan Izu
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(164936, {	-- Mysterious Challenge Card
						timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
						description = IF_YOU_FAIL_TO_KILL_XAN_SALLISH_FOR_DESCRIPTION,
						groups = {
							n(145782, {	-- Xan-Sallish <Blade of the Watcher>
								i(164940, {	-- Mysterious Satchel
									i(164942),	-- Shadowscrawled Tome
								}),
							}),
						},
					}),
				},
			}),
			n(70723, {	-- Dame Jesepha <Luxury Food Vendor>
				coord = { 22.1, 72.4, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
				-- #if BFA
				groups = {
					i(98121, {	-- Amberseed Bun
						description = THROW_THIS_AT_BRAWLERS_WHILE_ON_THE_FLAUNT_DESCRIPTION,
					}),
				},
				-- #endif
			}),
			n(151941, {	-- Dershway the Triggered <Bizmo's Brawlpub Quartermaster>
				sourceQuest = 55002,	-- Murder at the Brawlpub
				coord = { 54.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				races = ALLIANCE_ONLY,
				timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH },
				sym = { {"sub", "common_vendor", 68363} },	-- Quackenbush <Bizmo's Brawlpub Quartermaster>
			}),
			n(70714, {	-- Harr Grayhide <Luxury Food Vendor>
				description = ON_A_ZEPPELIN_FLYING_ABOVE_AND_AROUND_THE_DESCRIPTION,
				coord = { 41.5, 76.8, BRAWLGAR_ARENA },	-- Kergil Sparkwrench's Teleporter
				races = HORDE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
				-- #if BFA
				groups = {
					i(98121, {	-- Amberseed Bun
						description = THROW_THIS_AT_BRAWLERS_WHILE_ON_THE_FLAUNT_DESCRIPTION,
					}),
				},
				-- #endif
			}),
			n(70713, {	-- Haxxil Drinkmeister <Rare and Luxury Drink Vendor>
				description = ON_A_ZEPPELIN_FLYING_ABOVE_AND_AROUND_THE_DESCRIPTION,
				coord = { 41.5, 76.8, BRAWLGAR_ARENA },	-- Kergil Sparkwrench's Teleporter
				races = HORDE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
				-- #if BFA
				groups = {
					i(98117, {	-- Moneybrau
						description = DRINK_THIS_WHILE_ON_THE_FLAUNT_IT_IF_DESCRIPTION,
					}),
				},
				-- #endif
			}),
			n(70719, {	-- Mozzle Gearbeer <Rare and Luxury Drink Vendor>
				coord = { 24.7, 65.0, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
				-- #if BFA
				groups = {
					i(98117, {	-- Moneybrau
						description = DRINK_THIS_WHILE_ON_THE_FLAUNT_IT_IF_DESCRIPTION,
					}),
				},
				-- #endif
			}),
			n(68364, {	-- Paul North <Brawl'gar Arena Quartermaster>
				coord = { 50.8, 29.4, BRAWLGAR_ARENA },
				races = HORDE_ONLY,
				timeline = { ADDED_5_1_0 },
				-- #if AFTER SL
				-- #if BEFORE 11.2.7
				description = EVEN_THOUGH_THE_BRAWLERS_GUILD_HAS_CLOSED_THIS_DESCRIPTION,
				-- #else
				description = SHIRTS_ARE_AVAILABLE_TO_THOSE_WHO_HAVE_ALREADY_DESCRIPTION,
				-- #endif
				-- #endif
				groups = {
					filter(MOUNTS, {
						i(259238, {	-- Ballistic Bronco (MOUNT!)
							minReputation = { FACTION_BRAWLGAR_SEASON_5, 8 },
							timeline = { ADDED_11_2_7 },
							cost = 100000000,	-- 10000g
						}),
						i(142403, {	-- Brawler's Burly Basilisk (MOUNT!)
							timeline = { ADDED_7_1_0, REMOVED_8_0_1 },
						}),
						applyclassicphase(MOP_PHASE_ESCALATION, i(98405, {	-- Brawler's Burly Mushan Beast (MOUNT!) unobtainable unless you reached Rank 8 in either Season 1 or Season 2
							timeline = { ADDED_5_3_0, REMOVED_7_1_5 },
							-- #if MOP
								-- #if BEFORE 5.5.3
								description = WHILE_THIS_IS_ALREADY_IN_THE_SHOP_YOU_DESCRIPTION,
								-- #else
								description = AVAILABLE_AFTER_REACHING_RANK_DESCRIPTION,
								-- #endif
							-- #elseif AFTER 7.1.5
							description = ONLY_AVAILABLE_TO_THOSE_WHO_HAD_REACHED_RANK_DESCRIPTION,
							-- #endif
						})),
						i(259227, {	-- Brawlin' Bruno (MOUNT!)
							minReputation = { FACTION_BRAWLGAR_SEASON_5, 6 },
							timeline = { ADDED_11_2_7 },
							cost = 40000000,	-- 4000g
						}),
					}),
					filter(BATTLE_PETS, {
						i(93025, {	-- Clock'em (PET!)
							timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
							-- #if MOP
							description = AVAILABLE_AFTER_REACHING_RANK_8E19B_DESCRIPTION,
							-- #endif
						}),
						i(144394, {	-- Tylarr Gronnden (PET!)
							timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
						}),
					}),
					n(DECOR, {
						i(263026, {	-- Brawler's Barricade (DECOR!)
							minReputation = { FACTION_BRAWLGAR_SEASON_5, 2 },
							timeline = { ADDED_11_2_7 },
							cost = 5000000,	-- 500g
						}),
						i(259071, {	-- Brawler's Guild Punching Bag (DECOR!)
							minReputation = { FACTION_BRAWLGAR_SEASON_5, 5 },
							timeline = { ADDED_11_2_7 },
							cost = 40000000,	-- 4000g
						}),
						i(255840, {	-- Champion Brawler's Gloves (DECOR!)
							minReputation = { FACTION_BRAWLGAR_SEASON_5, 7 },
							timeline = { ADDED_11_2_7 },
							cost = 80000000,	-- 8000g
						}),
					}),
					i(93858, {	-- Brawler's Bladed Claws (Pre-WoD)
						timeline = { ADDED_5_2_0, REMOVED_6_0_2 },
						-- #if MOP
						description = AVAILABLE_AFTER_REACHING_RANK_692D7_DESCRIPTION,
						-- #endif
					}),
					i(167812, {	-- Brawler's Guild Tabard
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(92948, {	-- Brawler's Razor Claws (Pre-WoD)
						timeline = { ADDED_5_2_0, REMOVED_6_0_2 },
						-- #if MOP
						description = AVAILABLE_AFTER_REACHING_RANK_692D7_DESCRIPTION,
						-- #endif
					}),
					i(122396, {	-- Brawler's Razor Claws
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98085, {	-- Brucehide Jersey
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					i(253011, {	-- Brawler's Healing Brute Punch
						timeline = { ADDED_11_2_7 },
					}),
					i(253014, {	-- Brawler's Fight Tonic of Strength
						timeline = { ADDED_11_2_7 },
					}),
					i(253015, {	-- Brawler's Fight Tonic of Agility
						timeline = { ADDED_11_2_7 },
					}),
					i(253016, {	-- Brawler's Fight Tonic of Intellect
						timeline = { ADDED_11_2_7 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98092, {	-- Digmaster's Bodysleeve
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					iensemble(167892, {	-- Ensemble: Brawler's Garb
						races = HORDE_ONLY,
						timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98079, {	-- Floot-Tooter's Tunic
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					TempForceMisc(i(127773, {	-- Gemcutter Module: Mastery
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7  },
						description = [[~L.TAKE_THIS_RECIPE_TO_THE_APEXIS_GEMCUTTER_IN_DESCRIPTION]],
						requireSkill = JEWELCRAFTING,
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98080, {	-- Gorgeous Blouse
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98091, {	-- Last Season's Shirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98084, {	-- Ooze-Soaked Shirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98087, {	-- Paper Shirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					i(118908, {	-- Pit Fighter's Punching Ring
						races = HORDE_ONLY,
						timeline = { ADDED_6_0_2, REMOVED_9_0_2_LAUNCH },
					}),
					i(144392, {	-- Pugilist's Powerful Punching Ring
						races = HORDE_ONLY,
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98083, {	-- Sharkskin Tunic
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98093, {	-- Sightless Mantle
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98081, {	-- The Boomshirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					i(95050, {	-- The Brassiest Knuckle
						races = HORDE_ONLY,
						timeline = { ADDED_5_2_0, REMOVED_6_0_2 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98086, {	-- Tuxedo-Like Shirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98082, {	-- Undisputed Champion's Shirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98543, {	-- Wraps of the Blood-Soaked Brawler
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
				},
			}),
			n(68363, {	-- Quackenbush <Bizmo's Brawlpub Quartermaster>
				coord = { 54.3, 25.2, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				races = ALLIANCE_ONLY,
				timeline = { ADDED_5_1_0 },
				-- #if AFTER SL
				-- #if BEFORE 11.2.7
				description = EVEN_THOUGH_THE_BRAWLERS_GUILD_HAS_CLOSED_THIS_DESCRIPTION,
				-- #else
				description = SHIRTS_ARE_AVAILABLE_TO_THOSE_WHO_HAVE_ALREADY_DESCRIPTION,
				-- #endif
				-- #endif
				groups = {
					filter(MOUNTS, {
						i(259238, {	-- Ballistic Bronco (MOUNT!)
							minReputation = { FACTION_BRAWLPUB_SEASON_5, 8 },
							timeline = { ADDED_11_2_7 },
							cost = 100000000,	-- 10000g
						}),
						i(142403, {	-- Brawler's Burly Basilisk (MOUNT!)
							timeline = { ADDED_7_1_0, REMOVED_8_0_1 },
						}),
						applyclassicphase(MOP_PHASE_ESCALATION, i(98405, {	-- Brawler's Burly Mushan Beast (MOUNT!) unobtainable unless you reached Rank 8 in either Season 1 or Season 2
							timeline = { ADDED_5_3_0, REMOVED_7_1_5 },
							-- #if MOP
								-- #if BEFORE 5.5.3
								description = WHILE_THIS_IS_ALREADY_IN_THE_SHOP_YOU_DESCRIPTION,
								-- #else
								description = AVAILABLE_AFTER_REACHING_RANK_DESCRIPTION,
								-- #endif
							-- #elseif AFTER 7.1.5
							description = ONLY_AVAILABLE_TO_THOSE_WHO_HAD_REACHED_RANK_DESCRIPTION,
							-- #endif
						})),
						i(259227, {	-- Brawlin' Bruno (MOUNT!)
							minReputation = { FACTION_BRAWLPUB_SEASON_5, 6 },
							timeline = { ADDED_11_2_7 },
							cost = 40000000,	-- 4000g
						}),
					}),
					filter(BATTLE_PETS, {
						i(93025, {	-- Clock'em (PET!)
							timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
							-- #if MOP
							description = ONLY_AVAILABLE_AFTER_REACHING_RANK_DESCRIPTION,
							-- #endif
						}),
						i(144394, {	-- Tylarr Gronnden (PET!)
							timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
						}),
					}),
					n(DECOR, {
						i(263026, {	-- Brawler's Barricade (DECOR!)
							minReputation = { FACTION_BRAWLPUB_SEASON_5, 2 },
							timeline = { ADDED_11_2_7 },
							cost = 5000000,	-- 500g
						}),
						i(259071, {	-- Brawler's Guild Punching Bag (DECOR!)
							minReputation = { FACTION_BRAWLPUB_SEASON_5, 5 },
							timeline = { ADDED_11_2_7 },
							cost = 40000000,	-- 4000g
						}),
						i(255840, {	-- Champion Brawler's Gloves (DECOR!)
							minReputation = { FACTION_BRAWLPUB_SEASON_5, 7 },
							timeline = { ADDED_11_2_7 },
							cost = 80000000,	-- 8000g
						}),
					}),
					i(93858, {	-- Brawler's Bladed Claws (Pre-WoD)
						timeline = { ADDED_5_2_0, REMOVED_6_0_2 },
						-- #if MOP
						description = AVAILABLE_AFTER_REACHING_RANK_692D7_DESCRIPTION,
						-- #endif
					}),
					i(167811, {	-- Brawler's Guild Tabard
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					i(92948, {	-- Brawler's Razor Claws (Pre-WoD)
						timeline = { ADDED_5_2_0, REMOVED_6_0_2 },
						-- #if MOP
						description = AVAILABLE_AFTER_REACHING_RANK_692D7_DESCRIPTION,
						-- #endif
					}),
					i(122396, {	-- Brawler's Razor Claws
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98085, {	-- Brucehide Jersey
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					i(253011, {	-- Brawler's Healing Brute Punch
						timeline = { ADDED_11_2_7 },
					}),
					i(253014, {	-- Brawler's Fight Tonic of Strength
						timeline = { ADDED_11_2_7 },
					}),
					i(253015, {	-- Brawler's Fight Tonic of Agility
						timeline = { ADDED_11_2_7 },
					}),
					i(253016, {	-- Brawler's Fight Tonic of Intellect
						timeline = { ADDED_11_2_7 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98092, {	-- Digmaster's Bodysleeve
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					iensemble(167891, {	-- Ensemble: Brawler's Garb
						races = ALLIANCE_ONLY,
						timeline = { ADDED_8_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98079, {	-- Floot-Tooter's Tunic
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					TempForceMisc(i(127773, {	-- Gemcutter Module: Mastery
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
						description = [[~L.TAKE_THIS_RECIPE_TO_THE_APEXIS_GEMCUTTER_IN_DESCRIPTION]],
						requireSkill = JEWELCRAFTING,
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98080, {	-- Gorgeous Blouse
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98091, {	-- Last Season's Shirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98084, {	-- Ooze-Soaked Shirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98087, {	-- Paper Shirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					i(118907, {	-- Pit Fighter's Punching Ring
						races = ALLIANCE_ONLY,
						timeline = { ADDED_6_0_2, REMOVED_9_0_2_LAUNCH },
					}),
					i(144391, {	-- Pugilist's Powerful Punching Ring
						races = ALLIANCE_ONLY,
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98083, {	-- Sharkskin Tunic
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98093, {	-- Sightless Mantle
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98081, {	-- The Boomshirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					i(95051, {	-- The Brassiest Knuckle
						races = ALLIANCE_ONLY,
						timeline = { ADDED_5_2_0, REMOVED_6_0_2 },
					}),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98086, {	-- Tuxedo-Like Shirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98082, {	-- Undisputed Champion's Shirt
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
					applyclassicphase(MOP_PHASE_ESCALATION, i(98543, {	-- Wraps of the Blood-Soaked Brawler
						timeline = { ADDED_5_3_0, REMOVED_9_0_2_LAUNCH },
					})),
				},
			}),
			n(115797, {	-- Tiana Nevermorn <Gold Exchange>
				coord = { 59.6, 78.5, BRAWLGAR_ARENA },
				races = HORDE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
				groups = {
					i(142319, {	-- Bag of Chipped Dice
						-- In TWW, They changed how the dice works, you fight bosses related to the achievement "The Best There Is"
						races = HORDE_ONLY,
						cost = { { "c", BRAWLERS_GOLD, 100 } },
						groups = {
						-- #if BEFORE 11.2.7
							-- Wouter NOTE: during Seasons 3 + 4, you could use Bag of Chipped Dice to activate random brawl mode to fight Season 2 bosses and earn their achievement + shirt
							--		Source: checked a vast amount of Wowhead comments on these shirts
							ach(9177, {	-- Deck Your Collection [Season 2]
								races = HORDE_ONLY,
								groups = {
									i(98543),	-- Wraps of the Blood-Soaked Brawler
								},
							}),
							ach(13194),	-- I Am Thrall's Complete Lack Of Surprise
							n(117208, {	-- a Seagull
								i(144375, {	-- Feathered Brawler's Purse
									i(144368),	-- Felfeather Jersey
								}),
							}),
							n(70748, {	-- Argh
								i(151222, {	-- Leather Brawler's Purse
									i(98080),	-- Gorgeous Blouse
								}),
							}),
							n(116855, {	-- Ash'katzuum
								i(144373, {	-- Claw-Marked Brawler's Purse
									i(144365),	-- The Very Best Shirt
								}),
							}),
							n(115245, {	-- B3@7 B-0X
								i(144374, {	-- Groovy Brawler's Purse
									i(144366),	-- Dubvest
								}),
							}),
							n(70694, {	-- Big Badda Boom
								i(151223, {	-- Booming Brawler's Purse
									i(98081),	-- The Boomshirt
								}),
							}),
							n(70794, {	-- Blind Hero
								i(151238, {	-- Dark Brawler's Purse
									i(98093),	-- Sightless MAntle
								}),
							}),
							n(70740, {	-- Blingtron 3000
								i(151233, {	-- Blingin' Brawler's Bag
									i(98091),	-- Last Seasons Shirt
								}),
							}),
							n(67262, {	-- Bruce
								i(144377, {	-- Beginning Brawler's Purse
									i(144370),	-- Croc-Tooth Harness
								}),
							}),
							n(68255, {	-- Dippy (and Doopy, but seriously I don't care about Doopy.)
								i(151231, {	-- Brawler's Egg
									i(98086),	-- Tuxedo-Like Shirt
								}),
							}),
							n(68257, {	-- Goredome
								i(144378, {	-- Gorestained Brawler's Purse
									i(144371),	-- Gorestained Tunic
								}),
							}),
							n(70678, {	-- Grandpa Grumplefloot
								i(151229, {	-- Brawler's Music Box
									i(98079),	-- Floot-Tooter's Tunic
								}),
							}),
							n(70659, {	-- Hexos
								i(144376, {	-- Agile Brawler's Purse
									i(144367),	-- Observer's Shirt
								}),
							}),
							n(119150, {	-- Klunk
								i(151264, {	-- Clunky Brawler's Purse
									i(151263),	-- Electrified Compression Shirt
								}),
							}),
							n(71081, {	-- Mecha-Bruce
								i(151230, {	-- Croc-Skin Brawler's Purse
									i(98085),	-- Brucehide Jersey
								}),
							}),
							n(70616, {	-- Mingus Diggs
								i(151235, {	-- Filthy Brawler's Purse
									i(98092),	-- Digmaster's Bodysleeve
								}),
							}),
							n(71085, {	-- Razorgrin <Terror of the High Seas>
								i(151225, {	-- Wet Brawler's Purse
									i(98083),	-- Sharkskin Tunic
								}),
							}),
							n(70749, {	-- Ro-Shambo
								i(151232, {	-- Brawler's Package
									i(98087),	-- Paper Shirt
								}),
							}),
							n(70736, {	-- Splat
								i(151221, {	-- Gooey Brawler's Purse
									i(98084),	-- Ooze-Soaked Shirt
								}),
							}),
							n(70666, {	-- Ty'thar
								i(151224, {	-- Bitten Brawler's Purse
									i(98082),	-- Undisputed Champion's Shirt
								}),
							}),
							n(68250, {	-- Unguloxx <The Murderaffe>
								i(144379, {	-- Murderous Brawler's Purse
									i(144372),	-- Hide of the Murderaffe
								}),
							}),
						-- #else
							i(144376, {	-- Agile Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144367) },	-- Observer's Shirt
							}),
							i(144377, {	-- Beginning Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144370) },	-- Croc-Tooth Harness
							}),
							i(151224, {	-- Bitten Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98082) },	-- Undisputed Champion's Shirt
							}),
							i(151233, {	-- Blingin' Brawler's Bag
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98091) },	-- Last Seasons Shirt
							}),
							i(151223, {	-- Booming Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98081) },	-- The Boomshirt
							}),
							i(151231, {	-- Brawler's Egg
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98086) },	-- Tuxedo-Like Shirt
							}),
							i(151229, {	-- Brawler's Music Box
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98079) },	-- Floot-Tooter's Tunic
							}),
							i(151232, {	-- Brawler's Package
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98087) },	-- Paper Shirt
							}),
							i(144373, {	-- Claw-Marked Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144365) },	-- The Very Best Shirt
							}),
							i(151264, {	-- Clunky Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(151263) },	-- Electrified Compression Shirt
							}),
							i(151230, {	-- Croc-Skin Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98085) },	-- Brucehide Jersey
							}),
							i(151238, {	-- Dark Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98093) },	-- Sightless MAntle
							}),
							i(144375, {	-- Feathered Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144368) },	-- Felfeather Jersey
							}),
							i(151235, {	-- Filthy Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98092) },	-- Digmaster's Bodysleeve
							}),
							i(151221, {	-- Gooey Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98084) },	-- Ooze-Soaked Shirt
							}),
							i(144378, {	-- Gorestained Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144371) },	-- Gorestained Tunic
							}),
							i(144374, {	-- Groovy Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144366) },	-- Dubvest
							}),
							i(151222, {	-- Leather Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98080) },	-- Gorgeous Blouse
							}),
							i(144379, {	-- Murderous Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144372) },	-- Hide of the Murderaffe
							}),
							i(151225, {	-- Wet Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98083) },	-- Sharkskin Tunic
							}),
							i(98543, { timeline = { REMOVED_9_0_2_LAUNCH } }),	-- Wraps of the Blood-Soaked Brawler
						-- #endif
						},
					}),
					i(142317, {	-- Blood-Soaked Angel Figurine
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 250 } },
					}),
					i(142314, {	-- Brawler's Potion Dispenser
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142311, {	-- Free Drinks Voucher
						-- #if BEFORE SL
						description = USE_THIS_WHILE_ON_THE_FLAUNT_IT_IF_DESCRIPTION,
						-- #end
						cost = { { "c", BRAWLERS_GOLD, 1000 } },
					}),
					i(142318, {	-- High Roller's Contract
						-- #if BEFORE SL
						description = USE_THIS_WHILE_ON_THE_THE_FINANCIAL_PARTICIPATION_DESCRIPTION,
						-- #endif
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 100 } },
					}),
					i(142290, {	-- Rumble Card: Battle of the Brew
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142288, {	-- Rumble Card: Grief Warden
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142294, {	-- Rumble Card: Mazhareen
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142293, {	-- Rumble Card: Mindbreaker Gzzaj
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142289, {	-- Rumble Card: Penguin Stampede
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142291, {	-- Rumble Card: Senya
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142292, {	-- Rumble Card: Stranglethorn Streak
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142313, {	-- Zeppelin Rental Form
						-- #if BEFORE SL
						description = USE_THIS_WHILE_ON_THE_UNDERCOVER_AGENT_NUGG_DESCRIPTION,
						-- #endif
						cost = { { "c", BRAWLERS_GOLD, 1000 } },
					}),
				},
			}),
			n(118898, {	-- Ulaani <Gold Exchange>
				coord = { 61.9, 25.3, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },
				races = ALLIANCE_ONLY,
				timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH, ADDED_11_2_7 },
				groups = {
					i(143763, {	-- Bag of Chipped Dice
						-- In TWW, They changed how the dice works, you fight bosses related to the achievement "The Best There Is"
						races = ALLIANCE_ONLY,
						cost = { { "c", BRAWLERS_GOLD, 100 } },
						groups = {
						-- #if BEFORE 11.2.7
							-- Wouter NOTE: during Seasons 3 + 4, you could use Bag of Chipped Dice to activate random brawl mode to fight Season 2 bosses and earn their achievement + shirt
							--		Source: checked a vast amount of Wowhead comments on these shirts
							ach(9176, {	-- Deck Your Collection [Season 2]
								races = ALLIANCE_ONLY,
								groups = {
									i(98543),	-- Wraps of the Blood-Soaked Brawler
								},
							}),
							ach(13194),	-- I Am Thrall's Complete Lack Of Surprise
							n(117208, {	-- a Seagull
								i(144375, {	-- Feathered Brawler's Purse
									i(144368),	-- Felfeather Jersey
								}),
							}),
							n(70748, {	-- Argh
								i(151222, {	-- Leather Brawler's Purse
									i(98080),	-- Gorgeous Blouse
								}),
							}),
							n(116855, {	-- Ash'katzuum
								i(144373, {	-- Claw-Marked Brawler's Purse
									i(144365),	-- The Very Best Shirt
								}),
							}),
							n(115245, {	-- B3@7 B-0X
								i(144374, {	-- Groovy Brawler's Purse
									i(144366),	-- Dubvest
								}),
							}),
							n(70694, {	-- Big Badda Boom
								i(151223, {	-- Booming Brawler's Purse
									i(98081),	-- The Boomshirt
								}),
							}),
							n(70794, {	-- Blind Hero
								i(151238, {	-- Dark Brawler's Purse
									i(98093),	-- Sightless MAntle
								}),
							}),
							n(70740, {	-- Blingtron 3000
								i(151233, {	-- Blingin' Brawler's Bag
									i(98091),	-- Last Seasons Shirt
								}),
							}),
							n(67262, {	-- Bruce
								i(144377, {	-- Beginning Brawler's Purse
									i(144370),	-- Croc-Tooth Harness
								}),
							}),
							n(68255, {	-- Dippy (and Doopy, but seriously I don't care about Doopy.)
								i(151231, {	-- Brawler's Egg
									i(98086),	-- Tuxedo-Like Shirt
								}),
							}),
							n(68257, {	-- Goredome
								i(144378, {	-- Gorestained Brawler's Purse
									i(144371),	-- Gorestained Tunic
								}),
							}),
							n(70678, {	-- Grandpa Grumplefloot
								i(151229, {	-- Brawler's Music Box
									i(98079),	-- Floot-Tooter's Tunic
								}),
							}),
							n(70659, {	-- Hexos
								i(144376, {	-- Agile Brawler's Purse
									i(144367),	-- Observer's Shirt
								}),
							}),
							n(119150, {	-- Klunk
								i(151264, {	-- Clunky Brawler's Purse
									i(151263),	-- Electrified Compression Shirt
								}),
							}),
							n(71081, {	-- Mecha-Bruce
								i(151230, {	-- Croc-Skin Brawler's Purse
									i(98085),	-- Brucehide Jersey
								}),
							}),
							n(70616, {	-- Mingus Diggs
								i(151235, {	-- Filthy Brawler's Purse
									i(98092),	-- Digmaster's Bodysleeve
								}),
							}),
							n(71085, {	-- Razorgrin <Terror of the High Seas>
								i(151225, {	-- Wet Brawler's Purse
									i(98083),	-- Sharkskin Tunic
								}),
							}),
							n(70749, {	-- Ro-Shambo
								i(151232, {	-- Brawler's Package
									i(98087),	-- Paper Shirt
								}),
							}),
							n(70736, {	-- Splat
								i(151221, {	-- Gooey Brawler's Purse
									i(98084),	-- Ooze-Soaked Shirt
								}),
							}),
							n(70666, {	-- Ty'thar
								i(151224, {	-- Bitten Brawler's Purse
									i(98082),	-- Undisputed Champion's Shirt
								}),
							}),
							n(68250, {	-- Unguloxx <The Murderaffe>
								i(144379, {	-- Murderous Brawler's Purse
									i(144372),	-- Hide of the Murderaffe
								}),
							}),
						-- #else
							i(144376, {	-- Agile Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144367) },	-- Observer's Shirt
							}),
							i(144377, {	-- Beginning Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144370) },	-- Croc-Tooth Harness
							}),
							i(151224, {	-- Bitten Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98082) },	-- Undisputed Champion's Shirt
							}),
							i(151233, {	-- Blingin' Brawler's Bag
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98091) },	-- Last Seasons Shirt
							}),
							i(151223, {	-- Booming Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98081) },	-- The Boomshirt
							}),
							i(151231, {	-- Brawler's Egg
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98086) },	-- Tuxedo-Like Shirt
							}),
							i(151229, {	-- Brawler's Music Box
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98079) },	-- Floot-Tooter's Tunic
							}),
							i(151232, {	-- Brawler's Package
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98087) },	-- Paper Shirt
							}),
							i(144373, {	-- Claw-Marked Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144365) },	-- The Very Best Shirt
							}),
							i(151264, {	-- Clunky Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(151263) },	-- Electrified Compression Shirt
							}),
							i(151230, {	-- Croc-Skin Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98085) },	-- Brucehide Jersey
							}),
							i(151238, {	-- Dark Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98093) },	-- Sightless MAntle
							}),
							i(144375, {	-- Feathered Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144368) },	-- Felfeather Jersey
							}),
							i(151235, {	-- Filthy Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98092) },	-- Digmaster's Bodysleeve
							}),
							i(151221, {	-- Gooey Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98084) },	-- Ooze-Soaked Shirt
							}),
							i(144378, {	-- Gorestained Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144371) },	-- Gorestained Tunic
							}),
							i(144374, {	-- Groovy Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144366) },	-- Dubvest
							}),
							i(151222, {	-- Leather Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98080) },	-- Gorgeous Blouse
							}),
							i(144379, {	-- Murderous Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(144372) },	-- Hide of the Murderaffe
							}),
							i(151225, {	-- Wet Brawler's Purse
								timeline = { REMOVED_9_0_2_LAUNCH },
								groups = { i(98083) },	-- Sharkskin Tunic
							}),
							i(98543, { timeline = { REMOVED_9_0_2_LAUNCH } }),	-- Wraps of the Blood-Soaked Brawler
						-- #endif
						},
					}),
					i(143761, {	-- Blood-Soaked Angel Figurine
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 250 } },
					}),
					i(143760, {	-- Brawler's Potion Dispenser
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(143758, {	-- Free Drinks Voucher
						-- #if BEFORE SL
						description = USE_THIS_WHILE_ON_THE_FLAUNT_IT_IF_DESCRIPTION,
						-- #endif
						cost = { { "c", BRAWLERS_GOLD, 1000 } },
					}),
					i(143762, {	-- High Roller's Contract
						-- #if BEFORE SL
						description = USE_THIS_WHILE_ON_THE_THE_FINANCIAL_PARTICIPATION_DESCRIPTION,
						-- #endif
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 100 } },
					}),
					i(142290, {	-- Rumble Card: Battle of the Brew
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142288, {	-- Rumble Card: Grief Warden
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142294, {	-- Rumble Card: Mazhareen
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142293, {	-- Rumble Card: Mindbreaker Gzzaj
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142289, {	-- Rumble Card: Penguin Stampede
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142291, {	-- Rumble Card: Senya
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(142292, {	-- Rumble Card: Stranglethorn Streak
						timeline = { ADDED_7_1_5, REMOVED_9_0_2_LAUNCH },
						cost = { { "c", BRAWLERS_GOLD, 500 } },
					}),
					i(143759, {	-- VIP Room Rental Form
						-- #if BEFORE SL
						description = USE_THIS_WHILE_ON_THE_UNDERCOVER_AGENT_SILENT_DESCRIPTION,
						-- #endif
						cost = { { "c", BRAWLERS_GOLD, 1000 } },
					}),
				},
			}),
		}),
	},
})));

root(ROOTS.HiddenQuestTriggers, {
	expansion(EXPANSION.MOP, applyclassicphase(MOP_PHASE_LANDFALL, {
		n(BRAWLERS_GUILD, {
			timeline = { ADDED_5_1_0, REMOVED_9_0_2_LAUNCH },
			groups = {
				n(QUESTS, {
					q(32112),	-- FLAG - Been to Fight Club - completing first fight
					q(32113),	-- FLAG - Been to Fight Club Today
					q(32444),	-- FLAG - Earned Brawler Title (Weekly)
				}),
			},
		}),
	}));
	expansion(EXPANSION.TWW, {
		n(BRAWLERS_GUILD, {
			n(QUESTS, {
				timeline = { ADDED_11_2_7 },
				groups = {
					q(93223),	-- Triggered upon entering the arena for the first time
				},
			}),
		}),
	});
});
