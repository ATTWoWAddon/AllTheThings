-----------------------------------------------------
--        P R O M O T I O N S   M O D U L E        --
-----------------------------------------------------

-- Descriptions used by this file.
local OBTAINED_THROUGH_WATCHING_ANY_ELIGIBLE_WORLD_OF_WARCRAFT_DESCRIPTION = createLocalizationString({
	readable = "Obtained through watching any eligible World of Warcraft stream on Twitch with Drops en...",
	constant = "OBTAINED_THROUGH_WATCHING_ANY_ELIGIBLE_WORLD_OF_WARCRAFT_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained through watching any eligible World of Warcraft stream on Twitch with Drops enabled for at least 4 hours between November 4th, 4:30 p.m. & November 12th, 4:29 a.m. PST. It first appeared as a surprise drop at the end of the launch-day Legendary crafting stream.\n\nYour Twitch account has to be connected with your Battle.net Account & you have to redeem the drop on Twitch before receiving it in your in-game collection as gift.\n\nThis toy was ephemeral: it only worked during the WoW: Forever Launch Celebration, and it was removed from the game when that event ended in early December. A week-long, Twitch-only window for an item that was taken away a month later is exactly the kind of FOMO that disheartens collectors: it couldn't be earned by playing the game at all, and even those who got it didn't get to keep it.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在太平洋标准时间 11 月 4 日下午 4:30 至 11 月 12 日上午 4:29 期间，在 Twitch 上观看任意已开启掉宝功能的符合条件的《魔兽世界》直播至少 4 小时即可获得。它最初是作为上线日传奇制作直播结尾的惊喜掉宝出现的。\n\n你的 Twitch 账号必须与你的战网账号绑定，并且你必须在 Twitch 上兑换该掉宝，之后它才会作为礼物发放到你的游戏内收藏中。\n\n这个玩具只是昙花一现：它仅在《魔兽世界：无限》上线庆典期间生效，并在该活动于 12 月初结束后从游戏中移除。一个仅限 Twitch、为期一周的获取窗口，对应的却是一件一个月后就被收回的物品，这正是那种让收藏者倍感沮丧的错失恐惧：它完全无法通过玩游戏获得，而且即使得到了也无法保留。",
		-- TODO: tw = "",
	},
});
local REWARD_FROM_THE_WOW_FOREVER_LAUNCH_EVENT_ON_DESCRIPTION = createLocalizationString({
	readable = "Reward from the WoW: Forever launch event on the Chinese World of Warcraft site (wow.bl...",
	constant = "REWARD_FROM_THE_WOW_FOREVER_LAUNCH_EVENT_ON_DESCRIPTION",
	export = true,
	text = {
		en = "Reward from the WoW: Forever launch event on the Chinese World of Warcraft site (wow.blizzard.cn/h5/20261103/foreverup).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这是来自中国《魔兽世界》官网（wow.blizzard.cn/h5/20261103/foreverup）《魔兽世界：无限》上线活动的奖励。",
		-- TODO: tw = "",
	},
});

local FOREVER_SEASONAL_PROMOTIONS = createHeader({
	readable = "Forever Seasonal Promotions",
	icon = 1120721,
	text = {
		en = "Forever Seasonal Promotions",
		-- TODO: de = "",
		es = "Promociones de temporada de Forever",
		mx = "Promociones de temporada de Forever",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "无限季节促销活动",
		tw = "《永恆》季節性促銷",
	},
	description = {
		en = "These promotions happened during World of Warcraft: Forever.\n\nThey are listed in the order of their first appearance.",
		-- TODO: de = "",
		es = "Estas promociones tuvieron lugar durante World of Warcraft: Forever. \n\nEstán enumeradas en el orden en que aparecieron por primera vez.",
		mx = "Estas promociones tuvieron lugar durante World of Warcraft: Forever. \n\nEstán enumeradas en el orden en que aparecieron por primera vez.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些促销活动发生于《魔兽世界：无限》期间。\n\n它们按照首次出现的顺序排列。",
		tw = "這些促銷活動在《魔獸世界：永恆》期間舉辦。\n\n以下按活動首次出現的時間順序列出。",
	},
});
root(ROOTS.Promotions, n(FOREVER_SEASONAL_PROMOTIONS, {
	-- Launch Celebration
	i(289439, {	-- Pouch of Violet Dust (TOY!)
		description = OBTAINED_THROUGH_WATCHING_ANY_ELIGIBLE_WORLD_OF_WARCRAFT_DESCRIPTION,
		timeline = { TIMELINE.ADDED_1_60_1, TIMELINE.REMOVED_1_60_1_71309 },	-- Twitch drop ended November 12th, 4:29 a.m. PST; removed when the Launch Celebration ended (early December)
		collectible = false,	-- taken away from every collection, so nobody can keep it
	}),
	-- China Launch Event
	cnONLY(i(287960, {	-- Portable Wormhole Generator
		description = REWARD_FROM_THE_WOW_FOREVER_LAUNCH_EVENT_ON_DESCRIPTION,
		timeline = { TIMELINE.ADDED_1_60_1 },
	})),
	cnONLY(i(287961, {	-- Portable Repair Bot
		description = REWARD_FROM_THE_WOW_FOREVER_LAUNCH_EVENT_ON_DESCRIPTION,
		timeline = { TIMELINE.ADDED_1_60_1 },
	})),
	i(285354, {	-- Azurky (PET!)
		description = [[~L.OBTAINED_IF_YOU_SET_UP_A_MONTH_WOW_DESCRIPTION]],
		timeline = { TIMELINE.ADDED_1_60_1 },
		u = REAL_MONEY,
	}),
}));
