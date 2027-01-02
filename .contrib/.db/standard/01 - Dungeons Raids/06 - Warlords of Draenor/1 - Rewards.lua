-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local PURCHASED_FOR_300G_FROM_AN_NPC_AT_YOUR_DESCRIPTION = createLocalizationString({
	readable = "Purchased for 300g from an NPC at your Ashran hub in Draenor. Alliance: Purchased from...",
	constant = "PURCHASED_FOR_300G_FROM_AN_NPC_AT_YOUR_DESCRIPTION",
	export = true,
	text = {
		en = "Purchased for 300g from an NPC at your Ashran hub in Draenor.\n\n|cff3f48ccAlliance:|r Purchased from Fate-Twister Seress in Stormshield |cffffffff(51.6,  61.8)|r.\n\n|cff880015Horde:|r Purchased from Fate-Twister Tiklal in Warspear |cffffffff(64.6, 62.0)|r.\n",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在德拉诺的阿什兰营地找一名角色以 300 金币购买。\n\n|cff3f48cc联盟：|r 在暴风之盾向命运扭曲者塞瑞斯购买 |cffffffff(51.6,  61.8)|r。\n\n|cff880015部落：|r 在战争之矛向命运扭曲者提克拉尔购买 |cffffffff(64.6, 62.0)|r。\n",
		-- TODO: tw = "",
	},
});
local UP_TO_PER_WEEK_OBTAINED_VIA_QUESTS_IN_DESCRIPTION = createLocalizationString({
	readable = "Up to 3 per week obtained via quests in your faction's Ashran hub. Costs for the week i...",
	constant = "UP_TO_PER_WEEK_OBTAINED_VIA_QUESTS_IN_DESCRIPTION",
	export = true,
	text = {
		en = "Up to 3 per week obtained via quests in your faction's Ashran hub. Costs for the week increase each time you purchase a seal with the same currency.\n\n|cff3f48ccAlliance:|r Obtained from Fate-Twister Seress in Stormshield |cffffffff(51.6, 61.8)|r.\n\n|cff880015Horde:|r Obtained from Fate-Twister Tiklal in Warspear|cffffffff(64.6, 62.0)|r.\n\nApexis Crystals: 500 > 1,000 > 2,000\n\nGarrison Resources: 1,000 > 2,000 > 4,000\n\nGold: 500 > 1,000 > 2,000\n",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "每周最多可通过本阵营阿什兰营地的任务获得 3 枚。本周内每次使用同一种货币购买徽记，价格都会上涨。\n\n|cff3f48cc联盟：|r 在暴风之盾向命运扭曲者塞瑞斯获取 |cffffffff(51.6, 61.8)|r。\n\n|cff880015部落：|r 在战争之矛向命运扭曲者提克拉尔获取|cffffffff(64.6, 62.0)|r。\n\n埃匹希斯水晶：500 > 1,000 > 2,000\n\n要塞资源：1,000 > 2,000 > 4,000\n\n金币：500 > 1,000 > 2,000\n",
		-- TODO: tw = "",
	},
});
local FROM_THE_FIRST_HEROIC_DUNGEON_COMPLETED_PER_DAY_DESCRIPTION = createLocalizationString({
	readable = "From the first Heroic Dungeon completed per day while on certain quests",
	constant = "FROM_THE_FIRST_HEROIC_DUNGEON_COMPLETED_PER_DAY_DESCRIPTION",
	export = true,
	text = {
		en = "From the first Heroic Dungeon completed per day while on certain quests",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在接取特定任务期间，每天完成第一个英雄难度地下城时获得",
		-- TODO: tw = "",
	},
});

root(ROOTS.Instances, expansion(EXPANSION.WOD, {
	n(REWARDS, {
		currency(994, {		-- Seal of Tempered Fate
			description = PURCHASED_FOR_300G_FROM_AN_NPC_AT_YOUR_DESCRIPTION,
			coords = {
				{ 51.6, 61.8, STORMSHIELD },
				{ 64.6, 62.0, WARSPEAR },
			},
			cost = { { "g", 3000000 } },	-- 300g
		}),
		currency(1129, {	-- Seal of Inevitable Fate
			description = UP_TO_PER_WEEK_OBTAINED_VIA_QUESTS_IN_DESCRIPTION,
			coords = {
				{ 51.6, 61.8, STORMSHIELD },
				{ 64.6, 62.0, WARSPEAR },
			},
		}),
		i(122618, {	-- Misprinted Draenic Coin
			description = FROM_THE_FIRST_HEROIC_DUNGEON_COMPLETED_PER_DAY_DESCRIPTION,
			timeline = { ADDED_6_1_0, REMOVED_9_0_1 },
		}),
	}),
}));
