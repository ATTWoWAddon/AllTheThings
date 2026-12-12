--------------------------------------------
--     H O L I D A Y S  M O D U L E       --
--------------------------------------------

root(ROOTS.Holidays, {
	applyevent(EVENTS.WANDERERS_FESTIVAL, n(createHeader({
		readable = "Wanderer's Festival",
		icon = 606553,
		eventID = EVENTS.WANDERERS_FESTIVAL,
		eventSchedule = {
			4,	-- Weekly Recurring
			1, 21, 0, 120,	-- Sunday at 09:00 PM (21:00) until 11:00 PM (23:00)
		},
		text = {
			en = "Wanderer's Festival",
			de = "Wanderfest",
			es = "Festival del Errante",
			mx = "Festival del errante",
			fr = "Festival de l’explorateur",
			it = "Festa del Nomade",
			ko = "유랑객의 축제",
			pt = "Festival do Andarilho",
			ru = "Фестиваль странника",
			cn = "云游节",
			tw = "遊子節",
		},
		description = {
			en = "The festival is held only on Sunday night from 9 PM to 11 PM (PST(US)/CEST(EU)/AEST(OCE). During the festival, floating lanterns appear on the surface of the water and Pandaren NPCs wander onto the beach to set up bonfires and shoot off fireworks. Shortly after, the Wanderer's Festival Hatchlings appear.",
			-- TODO: de = "",
			-- TODO: es = "",
			-- TODO: mx = "",
			-- TODO: fr = "",
			-- TODO: it = "",
			-- TODO: ko = "",
			-- TODO: pt = "",
			-- TODO: ru = "",
			cn = "该节日仅在周日晚上9点至11点举行（太平洋时间（美服）／中欧夏令时（欧服）／澳大利亚东部标准时间（大洋洲））。节日期间，水面上会出现漂浮的灯笼，熊猫人 NPC 会漫步到海滩上燃起篝火并燃放烟花。不久之后，云游节雏龙便会出现。",
			tw = "此節慶只在週日晚上 9 點至 11 點舉行（美服為太平洋標準時間／歐服為中歐夏令時間／大洋洲為澳洲東部標準時間）。節慶期間，水面上會出現漂浮燈籠，熊貓人 NPC 會走到海灘上生起營火並施放煙火。不久之後，Wanderer's Festival Hatchlings 便會出現。",	-- TODO: verify it.
		},
	}), {
		providers = {
			{ "o", 223184 },	-- Wanderer's Festival Announcement
			{ "n",  73594 },	-- Wandering Herald
		},
		coord = { 76.0, 26.8, KRASARANG_WILDS },
		timeline = { ADDED_5_0_4 },
		groups = {
			n(ACHIEVEMENTS, {
				ach(7518),	-- Wanderers, Dreamers, and You
			}),
			battlepets({
				pet(1013),	-- Wanderer's Festival Hatchling (PET!)
			}),
		},
	})),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MOP, {
	m(PANDARIA, {
		m(KRASARANG_WILDS, {
			n(QUESTS, {
				q(55163),	-- Throw a lantern into the water during the Wanderer's Festival
			}),
		}),
	}),
}));
