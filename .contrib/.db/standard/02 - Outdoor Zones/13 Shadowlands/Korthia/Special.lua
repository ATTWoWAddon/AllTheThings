---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local COLLECT_TASTY_MAWSHROOMS_FROM_THE_DAILY_INVASIVE_MAWSHROOM_DESCRIPTION = createLocalizationString({
	readable = "Collect Tasty Mawshrooms from the daily Invasive Mawshroom treasures in Korthia and fee...",
	constant = "COLLECT_TASTY_MAWSHROOMS_FROM_THE_DAILY_INVASIVE_MAWSHROOM_DESCRIPTION",
	export = true,
	text = {
		en = "Collect |cFFFFFFFFTasty Mawshrooms|r from the daily Invasive Mawshroom treasures in Korthia and feed them to Darkmaul.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "从刻希亚每日的入侵的噬渊蘑菇宝藏中收集|cFFFFFFFF美味的噬渊菇|r，并将它们喂给暗颚。",
		-- TODO: tw = "",
	},
});
local BRING_LOST_RAZORWING_EGGS_TO_THE_RAZORWING_NEST_DESCRIPTION = createLocalizationString({
	readable = "Bring 10 Lost Razorwing Eggs to the Razorwing Nest to receive the mount.",
	constant = "BRING_LOST_RAZORWING_EGGS_TO_THE_RAZORWING_NEST_DESCRIPTION",
	export = true,
	text = {
		en = "Bring 10 |cFFFFFFFFLost Razorwing Eggs|r to the Razorwing Nest to receive the mount.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "将 10 枚|cFFFFFFFF遗失的刀翼蛋|r带到刀翼巢穴，即可获得该坐骑。",
		-- TODO: tw = "",
	},
});
local AFTER_YOU_FIND_MAELIE_TIMES_RETURN_TO_TINYBELL_DESCRIPTION = createLocalizationString({
	readable = "After you find Maelie 6 times, return to Tinybell and accept responsibility for the way...",
	constant = "AFTER_YOU_FIND_MAELIE_TIMES_RETURN_TO_TINYBELL_DESCRIPTION",
	export = true,
	text = {
		en = "After you find Maelie 6 times, return to Tinybell and accept responsibility for the wayward unicorn.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在找到梅莉 6 次后，回到小铃铛那里，承担起照顾这匹任性独角兽的责任。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, KORTHIA, {
	timeline = { ADDED_9_1_0 },
	groups = {
		n(SPECIAL, {
			n(180063, {	-- Darkmaul
				description = COLLECT_TASTY_MAWSHROOMS_FROM_THE_DAILY_INVASIVE_MAWSHROOM_DESCRIPTION,
				coord = { 42.8, 32.7, KORTHIA },
				cost = { { "i", 187153, 10 } },	-- 10x Tasty Mawshroom
				groups = {
					i(186646),	-- Darkmaul (MOUNT!)
				},
			}),
			n(179871, {	-- Dusklight Matriarch
				description = BRING_LOST_RAZORWING_EGGS_TO_THE_RAZORWING_NEST_DESCRIPTION,
				cost = { { "i", 187054, 10 } },	-- 10x Lost Razorwing Egg
				coord = { 25.7, 51.1, KORTHIA },
				groups = {
					i(186651),	-- Dusklight Razorwing (MOUNT!)
				},
			}),
			header(HEADERS.Quest, 64292, {	-- Maelie, The Wanderer
				icon = 3155422,
				crs = { 179912 },	-- Maelie the Wanderer
				coords = {
					{ 30.0, 55.6, KORTHIA },
					{ 35.8, 46.5, KORTHIA },
					{ 35.9, 62.3, KORTHIA },
					{ 38.5, 31.5, KORTHIA },
					{ 39.7, 34.8, KORTHIA },
					{ 41.1, 39.8, KORTHIA },
					{ 41.3, 27.8, KORTHIA },
					{ 43.2, 31.3, KORTHIA },
					{ 49.3, 41.8, KORTHIA },
					{ 50.6, 22.9, KORTHIA },
					{ 59.8, 15.1, KORTHIA },
					{ 61.3, 40.3, KORTHIA },
					{ 62.4, 49.7, KORTHIA },
					{ 67.0, 29.0, KORTHIA },
				},
				questID = 64298,
				isDaily = true,
				groups = {
					q(64293, { name = "Day 1: Maelie found" }),	-- Day 1
					q(64294, { name = "Day 2: Maelie found" }),	-- Day 2
					q(64295, { name = "Day 3: Maelie found" }),	-- Day 3
					q(64296, { name = "Day 4: Maelie found" }),	-- Day 4
					q(64297, { name = "Day 5: Maelie found" }),	-- Day 5
					q(64299, { name = "Day 6: Maelie found" }),	-- Day 6
					q(64292, {	-- Maelie, The Wanderer
						description = AFTER_YOU_FIND_MAELIE_TIMES_RETURN_TO_TINYBELL_DESCRIPTION,
						provider = { "n", 179930 },	-- Tinybell
						coord = { 60.7, 21.8, KORTHIA },
						groups = {
							objective(1, {	-- 0/1 Containment Orb
								provider = { "i", 184513 },	-- Containment Orb
							}),
							i(186643),	-- Reins of the Wanderer (MOUNT!)
						},
					}),
				},
			}),
		}),
	},
});
