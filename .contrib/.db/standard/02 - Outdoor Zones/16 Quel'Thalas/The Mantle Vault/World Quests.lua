---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

--[[maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.THE_MANTLE_VAULT, {
	n(WORLD_QUESTS, {
		--sourceQuest = XXXXX,	-- 
		groups = bubbleDownFiltered({
			isWorldQuest = true,
		}, FILTERFUNC_questID, {
		}),
	}),
});--]]

--[[root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.THE_MANTLE_VAULT, {
			timeline = { ADDED_12_2_0 },
			groups = {
				n(WORLD_QUESTS, {
				}),
			},
		}),
	}),
}));--]]
