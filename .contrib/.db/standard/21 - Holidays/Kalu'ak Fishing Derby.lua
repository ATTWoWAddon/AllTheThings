--------------------------------------------
--     H O L I D A Y S  M O D U L E       --
--------------------------------------------

-- Descriptions used by this file.
local THE_KALUAK_FISHING_DERBY_WAS_A_FISHING_EVENT_DESCRIPTION = createLocalizationString({
	readable = "The Kalu'ak Fishing Derby was a fishing event held every Saturday between 14:00 and 15:...",
	constant = "THE_KALUAK_FISHING_DERBY_WAS_A_FISHING_EVENT_DESCRIPTION",
	export = true,
	text = {
		en = "The Kalu'ak Fishing Derby was a fishing event held every Saturday between 14:00 and 15:00 server time by the Kalu'ak. The objective was to be the first player to catch a Blacktip Shark and bring it to Elder Clearwater in Dalaran. It was introduced with Patch 3.3.0.\n\nDue to problems that occurred with the introduction of cross-realm zones, all fishing tournaments were disabled. When they were reenabled in Patch 5.1.0 however, the Stranglethorn Fishing Extravaganza had been redesigned to allow three winners, and included the rewards from winning the fishing derby. Thus, the Kalu'ak Fishing Derby became redundant, and was removed altogether.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "卡鲁亚克钓鱼大赛是由卡鲁亚克人举办的钓鱼活动，每周六服务器时间14:00至15:00举行。目标是成为第一个钓到黑鳍鲨并将其交给达拉然的清水长者的玩家。该活动于3.3.0补丁引入。\n\n由于跨服区域系统的引入引发了问题，所有钓鱼比赛都被关闭。然而，在5.1.0补丁中重新开放时，荆棘谷钓鱼大赛经过重新设计，允许三名获胜者，并纳入了赢得钓鱼大赛的奖励。因此，卡鲁亚克钓鱼大赛变得多余，并被彻底移除。",
		-- TODO: tw = "",
	},
});
local CAN_BE_FISHED_FROM_ANY_SCHOOL_OF_FISH_DESCRIPTION = createLocalizationString({
	readable = "Can be fished from any school of fish in Northrend.",
	constant = "CAN_BE_FISHED_FROM_ANY_SCHOOL_OF_FISH_DESCRIPTION",
	export = true,
	text = {
		en = "Can be fished from any school of fish in Northrend.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在诺森德的任何鱼群中钓到。",
		-- TODO: tw = "",
	},
});

local KALUAK_FISHING_DERBY_HEADER = createHeader({
	readable = "Kalu'ak Fishing Derby",
	icon = 132933,
	eventID = EVENTS.KALUAK_FISHING_DERBY,
	text = {
		en = "Kalu'ak Fishing Derby",
		de = "Angelwettstreit der Kalu'ak",
		es = "Competición de pesca Kalu'ak",
		mx = "Competición de pesca Kalu'ak",
		fr = "Le tournoi de pêche kalu'ak",
		it = "La gara di pesca dei Kalu'ak",
		ko = "칼루아크 낚시 대회",
		pt = "Campeonato de Pesca dos Kalu'ak",
		ru = "Калуакское рыбоборье",
		cn = "卡鲁亚克钓鱼大赛",
		tw = "卡魯耶克釣魚大賽",
	},
});

root(ROOTS.Holidays, applyclassicphase(WRATH_PHASE_ONE, applyevent(EVENTS.KALUAK_FISHING_DERBY, n(KALUAK_FISHING_DERBY_HEADER, {
	description = THE_KALUAK_FISHING_DERBY_WAS_A_FISHING_EVENT_DESCRIPTION,
	timeline = { ADDED_3_3_0, REMOVED_5_0_4 },
	-- #if BEFORE 5.1.0
	maps = {
		NORTHREND_DALARAN,
		GRIZZLY_HILLS,
		DRAGONBLIGHT,
		CRYSTALSONG_FOREST,
		HOWLING_FJORD,
		SHOLAZAR_BASIN,
		BOREAN_TUNDRA,
		ICECROWN,
	},
	-- #endif
	groups = {
		-- #if BEFORE 5.1.0
		n(ACHIEVEMENTS, {
			ach(306, {	-- Master Angler of Azeroth
				requireSkill = FISHING,
			}),
		}),
		-- #endif
		n(QUESTS, {
			q(24806, {	-- Better Luck Next Time
				qg = 38294,	-- Elder Clearwater <Honored Fisher>
				coord = { 52.6, 65.6, NORTHREND_DALARAN },
				repeatable = true,
				groups = {
					objective(1, {	-- 0/1 Blacktip Shark
						cost = {{ "i", 50289, 1 }},	-- Blacktip Shark
					}),
					i(46007),	-- Bag of Fishing Treasures
				},
			}),
			q(24803, {	-- Kalu'ak Fishing Derby
				qg = 38294,	-- Elder Clearwater <Honored Fisher>
				coord = { 52.6, 65.6, NORTHREND_DALARAN },
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/1 Blacktip Shark
						cost = {{ "i", 50289, 1 }},	-- Blacktip Shark
					}),
					i(50287, {	-- Boots of the Bay
						timeline = { ADDED_3_3_0 },
					}),
					i(50255, {	-- Dread Pirate Ring
						timeline = { ADDED_3_3_0, REMOVED_6_1_0 },
					}),
				},
			}),
		}),
		prof(FISHING, {
			i(50289, {	-- Blacktip Shark
				description = CAN_BE_FISHED_FROM_ANY_SCHOOL_OF_FISH_DESCRIPTION,
			}),
		}),
	},
}))));
