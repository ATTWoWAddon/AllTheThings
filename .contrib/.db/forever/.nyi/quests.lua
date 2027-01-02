---------------------------------------------------------------
--     N E V E R    I M P L E M E N T E D    M O D U L E     --
---------------------------------------------------------------

-- Descriptions used by this file.
local A_CLASSIC_BETA_QUEST_THAT_IS_STILL_IN_DESCRIPTION = createLocalizationString({
	readable = "A Classic beta quest that is still in the client's quest data but has no quest giver in...",
	constant = "A_CLASSIC_BETA_QUEST_THAT_IS_STILL_IN_DESCRIPTION",
	export = true,
	text = {
		en = "A Classic beta quest that is still in the client's quest data but has no quest giver in WoW Forever.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这是一个经典旧世测试期间的任务，仍保留在客户端的任务数据中，但在《魔兽世界：无限》中没有任务给予者。",
		-- TODO: tw = "",
	},
});
local A_QUEST_THAT_WORKED_DURING_THE_WOW_FOREVER_DESCRIPTION = createLocalizationString({
	readable = "A quest that worked during the WoW Forever beta but was removed before it went live.",
	constant = "A_QUEST_THAT_WORKED_DURING_THE_WOW_FOREVER_DESCRIPTION",
	export = true,
	text = {
		en = "A quest that worked during the WoW Forever beta but was removed before it went live.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这是一个在《魔兽世界：无限》测试期间可以完成的任务，但在正式上线前被移除了。",
		-- TODO: tw = "",
	},
});

root(ROOTS.NeverImplemented, n(QUESTS, {
	q(785, {	-- A Strategic Alliance
		description = A_CLASSIC_BETA_QUEST_THAT_IS_STILL_IN_DESCRIPTION,
		timeline = { TIMELINE.CREATED_1_60_1 },
	}),
	q(93928, {	-- Of Mice and Milk
		description = A_QUEST_THAT_WORKED_DURING_THE_WOW_FOREVER_DESCRIPTION,
		qg = 6271,	-- Mouse
		coord = { 32.2, 51.2, MAP.WESTFALL },
		maps = { MAP.STRANGLETHORN_VALE },
		timeline = { TIMELINE.CREATED_1_60_1 },
		races = ALLIANCE_ONLY,
		lvl = 15,
	}),
}));
