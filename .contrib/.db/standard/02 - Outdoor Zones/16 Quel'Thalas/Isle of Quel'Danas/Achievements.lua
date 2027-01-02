---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local EARNING_THIS_ACHIEVEMENT_REWARDS_A_VOIDFEATHER_DRAGONHAWK_FLYING_DESCRIPTION = createLocalizationString({
	readable = "Earning this achievement rewards a 'Voidfeather Dragonhawk' flying mount on Anniversary...",
	constant = "EARNING_THIS_ACHIEVEMENT_REWARDS_A_VOIDFEATHER_DRAGONHAWK_FLYING_DESCRIPTION",
	export = true,
	text = {
		en = "Earning this achievement rewards a 'Voidfeather Dragonhawk' flying mount on Anniversary realms if completed before May 16th, 2026.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在 2026 年五月 16 日前完成此成就，即可在周年纪念服务器获得“虚空之羽龙鹰”飞行坐骑奖励。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.ISLE_OF_QUELDANAS, {
	n(ACHIEVEMENTS, {
		ach(62191),	-- Call of the Light
		ach(62273, {	-- Echoes of Midnight	// https://worldofwarcraft.blizzard.com/en-us/news/24267942
			description = EARNING_THIS_ACHIEVEMENT_REWARDS_A_VOIDFEATHER_DRAGONHAWK_FLYING_DESCRIPTION,	-- Add preprocessors if required
		}),
	}),
});
