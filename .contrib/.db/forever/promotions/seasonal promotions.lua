-----------------------------------------------------
--        P R O M O T I O N S   M O D U L E        --
-----------------------------------------------------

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
		description = "Obtained through watching any eligible World of Warcraft stream on Twitch with Drops enabled for at least 4 hours between November 4th, 4:30 p.m. & November 12th, 4:29 a.m. PST. It first appeared as a surprise drop at the end of the launch-day Legendary crafting stream.\n\nYour Twitch account has to be connected with your Battle.net Account & you have to redeem the drop on Twitch before receiving it in your in-game collection as gift.\n\nThis toy was ephemeral: it only worked during the WoW: Forever Launch Celebration, and it was removed from the game when that event ended in early December. A week-long, Twitch-only window for an item that was taken away a month later is exactly the kind of FOMO that disheartens collectors: it couldn't be earned by playing the game at all, and even those who got it didn't get to keep it.",
		timeline = { TIMELINE.ADDED_1_60_1, TIMELINE.REMOVED_1_60_1_71309 },	-- Twitch drop ended November 12th, 4:29 a.m. PST; removed when the Launch Celebration ended (early December)
		collectible = false,	-- taken away from every collection, so nobody can keep it
	}),
	-- China Launch Event
	cnONLY(i(287960, {	-- Portable Wormhole Generator
		description = "Reward from the WoW: Forever launch event on the Chinese World of Warcraft site (wow.blizzard.cn/h5/20261103/foreverup).",
		timeline = { TIMELINE.ADDED_1_60_1 },
	})),
	cnONLY(i(287961, {	-- Portable Repair Bot
		description = "Reward from the WoW: Forever launch event on the Chinese World of Warcraft site (wow.blizzard.cn/h5/20261103/foreverup).",
		timeline = { TIMELINE.ADDED_1_60_1 },
	})),
	i(285354, {	-- Azurky (PET!)
		description = "Obtained if you set up a 12-Month WoW Subscription.",
		timeline = { TIMELINE.ADDED_1_60_1 },
		u = REAL_MONEY,
	}),
}));
