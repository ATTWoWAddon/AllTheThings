-- Descriptions used by this file.
local USE_YOUR_DEATH_GATE_AFTER_FINISHING_PREVIOUS_QUEST_DESCRIPTION = createLocalizationString({
	readable = "Use your Death Gate after finishing previous quest, Darion will be in Acherus.",
	constant = "USE_YOUR_DEATH_GATE_AFTER_FINISHING_PREVIOUS_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "Use your Death Gate after finishing previous quest, Darion will be in Acherus.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成前置任务后使用你的死亡之门，达里安就会出现在阿彻鲁斯。",
		-- TODO: tw = "",
	},
});

---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- #if AFTER 8.3.0.33062
maproot(NORTHREND, 1602, {	-- Icecrown (DK starting zone)
	n(QUESTS, {
		q(58877, {	-- Death's Power Grows
			qg = 163016,	-- The Lich King
			coord = { 49.5, 90.7, 1602 },
			timeline = { ADDED_8_3_0 },
			classes = { DEATHKNIGHT },
			groups = {
				i(174485),	-- Burning Greatsword of the Ebon Blade
				i(174662),	-- Burning Saber of the Ebon Blade
				i(174486),	-- Crimson Greatsword of the Ebon Blade
				i(174659),	-- Crimson Saber of the Ebon Blade
				i(174488),	-- Freezing Greatsword of the Ebon Blade
				i(174660),	-- Freezing Saber of the Ebon Blade
				i(174487),	-- Unholy Greatsword of the Ebon Blade
				i(174661),	-- Unholy Saber of the Ebon Blade
			},
		}),
		q(58902, {	-- Defender of Azeroth (A)
			sourceQuest = 58877,	-- Death's Power Grows
			qg = 163016,	-- The Lich King
			coord = { 49.5, 90.7, 1602 },
			timeline = { ADDED_8_3_0 },
			classes = { DEATHKNIGHT },
			races = ALLIANCE_ONLY,
		}),
		q(58903, {	-- Defender of Azeroth (H)
			sourceQuest = 58877,	-- Death's Power Grows
			qg = 163016,	-- The Lich King
			coord = { 49.5, 90.7, 1602 },
			timeline = { ADDED_8_3_0 },
			classes = { DEATHKNIGHT },
			races = HORDE_ONLY,
		}),
		q(58989, {	-- Runeforging 101
			description = USE_YOUR_DEATH_GATE_AFTER_FINISHING_PREVIOUS_QUEST_DESCRIPTION,
			qgs = {
				29246,	-- Highlord Darion Mograine
				93437,	-- Highlord Darion Mograine
			},
			coords = {
				{ 82.0, 46.3, EASTERN_PLAGUELANDS },
				{ 50.7, 50.4, ACHERUS_THE_EBON_HOLD_HALL_OF_COMMAND },
			},
			timeline = { ADDED_8_3_0 },
			classes = { DEATHKNIGHT },
		}),
	}),
});
-- #endif
