---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local WEEKLY_ACCOUNT_WIDE_PET_BATTLE_QUEST_YOU_NEED_DESCRIPTION = createLocalizationString({
	readable = "Weekly Account-Wide Pet Battle Quest. You need the toy Sternfathom's Pet Journal to sum...",
	constant = "WEEKLY_ACCOUNT_WIDE_PET_BATTLE_QUEST_YOU_NEED_DESCRIPTION",
	export = true,
	text = {
		en = "Weekly Account-Wide Pet Battle Quest. You need the toy Sternfathom's Pet Journal to summon this npc.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "每周一次的账号共享宠物对战任务。你需要玩具“斯特恩法索姆的宠物日志”才能召唤这个非玩家角色。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, AZSUNA, {
	petbattles({
		q(40310, {	-- Shipwrecked Captive
			description = WEEKLY_ACCOUNT_WIDE_PET_BATTLE_QUEST_YOU_NEED_DESCRIPTION,
			providers = {
				{ "i", 122681 },	-- Sternfathom's Pet Journal
				{ "n",  98489 },	-- Shipwrecked Captive
			},
			coord = { 49.3, 45.4, AZSUNA },
			timeline = { ADDED_7_0_3_LAUNCH },
			isWeekly = true,
			_drop = { "g" },	-- Drop Shiny Pet Charm
			groups = {
				objective(1, {	-- 0/1 Defeat Shipwrecked Captive
					provider = { "n", 98489 },	-- Shipwrecked Captive <Grand Master Pet Tamer>
					coord = { 49.2, 45.4, AZSUNA },
				}),
			},
		}),
	}),
});
