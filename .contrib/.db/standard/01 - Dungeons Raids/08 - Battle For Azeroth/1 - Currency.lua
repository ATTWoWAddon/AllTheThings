-----------------------------------------------------
--   D U N G E O N S  &  R A I D S  M O D U L E    --
-----------------------------------------------------

-- Descriptions used by this file.
local UP_TO_PER_WEEK_OBTAINED_VIA_QUESTS_OFFERED_3BF7F_DESCRIPTION = createLocalizationString({
	readable = "Up to 2 per week obtained via quests offered in your faction's main city in Battle for...",
	constant = "UP_TO_PER_WEEK_OBTAINED_VIA_QUESTS_OFFERED_3BF7F_DESCRIPTION",
	export = true,
	text = {
		en = "Up to 2 per week obtained via quests offered in your faction's main city in Battle for Azeroth. Costs for the week increase each time you purchase a seal with the same currency.\n\n|cff3f48ccAlliance:|r Obtained from Tezran in Boralus |cffffffff(71.6, 13.6)|r.\n\n|cff880015Horde:|r Obtained from Zurvan in Dazar'alor |cffffffff(54.0, 88.4)|r.\n\nGold: 2,000 > 5,000\n\nMarks of Honor: 10 > 25\n\nWar Resources: 250 > 500\n",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在《争霸艾泽拉斯》中，每周最多可通过己方阵营主城提供的任务获得 2 个。每次使用同一种货币购买印记，本周的花费都会增加。\n\n|cff3f48cc联盟：|r可在伯拉勒斯向特兹兰获取|cffffffff(71.6, 13.6)|r。\n\n|cff880015部落：|r可在达萨罗向祖尔万获取|cffffffff(54.0, 88.4)|r。\n\n金币：2,000 > 5,000\n\n荣誉印记：10 > 25\n\n战争资源：250 > 500\n",
		-- TODO: tw = "",
	},
});

root(ROOTS.Instances, expansion(EXPANSION.BFA, {
	n(REWARDS, {
		currency(1580, {	-- Seal of Wartorn Fate
			description = UP_TO_PER_WEEK_OBTAINED_VIA_QUESTS_OFFERED_3BF7F_DESCRIPTION,
			coords = {
				{ 71.6, 13.6, BORALUS },	-- Alliance
				{ 54.0, 88.4, DAZARALOR },	-- Horde
			},
		}),
	}),
}));
