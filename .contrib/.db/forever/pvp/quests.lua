-----------------------------------------------
--      P L A Y E R   V S   P L A Y E R      --
-----------------------------------------------

root(ROOTS.PVP, {
	n(QUESTS, {
		q(8371, {	-- Concerted Efforts
			qg = 15351,	-- Alliance Brigadier General
			coords = ALLIANCE_BRIGADIER_COORDS,
			races = ALLIANCE_ONLY,
			lvl = 51,
			groups = {
				objective(1, {	-- 0/3 Alterac Valley Mark of Honor
					cost = {{ "i", 20560, 3 }},	-- 3x Alterac Valley Mark of Honor
				}),
				objective(2, {	-- 0/3 Arathi Basin Mark of Honor
					cost = {{ "i", 20559, 3 }},	-- 3x Arathi Basin Mark of Honor
				}),
				objective(3, {	-- 0/3 Warsong Gulch Mark of Honor
					cost = {{ "i", 20558, 3 }},	-- 3x Warsong Gulch Mark of Honor
				}),
			},
		}),
		q(8385, {	-- Concerted Efforts
			sourceQuest = 8371,	-- Concerted Efforts
			qg = 15351,	-- Alliance Brigadier General
			coords = ALLIANCE_BRIGADIER_COORDS,
			races = ALLIANCE_ONLY,
			repeatable = true,
			lvl = 51,
			groups = {
				objective(1, {	-- 0/3 Alterac Valley Mark of Honor
					cost = {{ "i", 20560, 3 }},	-- 3x Alterac Valley Mark of Honor
				}),
				objective(2, {	-- 0/3 Arathi Basin Mark of Honor
					cost = {{ "i", 20559, 3 }},	-- 3x Arathi Basin Mark of Honor
				}),
				objective(3, {	-- 0/3 Warsong Gulch Mark of Honor
					cost = {{ "i", 20558, 3 }},	-- 3x Warsong Gulch Mark of Honor
				}),
			},
		}),
		q(8367, {	-- For Great Honor
			qg = 15350,	-- Horde Warbringer
			coords = HORDE_WARBRINGER_COORDS,
			races = HORDE_ONLY,
			lvl = 51,
			groups = {
				objective(1, {	-- 0/3 Warsong Gulch Mark of Honor
					cost = {{ "i", 20558, 3 }},	-- 3x Warsong Gulch Mark of Honor
				}),
				objective(2, {	-- 0/3 Arathi Basin Mark of Honor
					cost = {{ "i", 20559, 3 }},	-- 3x Arathi Basin Mark of Honor
				}),
				objective(3, {	-- 0/3 Alterac Valley Mark of Honor
					cost = {{ "i", 20560, 3 }},	-- 3x Alterac Valley Mark of Honor
				}),
			},
		}),
		q(8388, {	-- For Great Honor
			sourceQuest = 8367,	-- For Great Honor
			qg = 15350,	-- Horde Warbringer
			coords = HORDE_WARBRINGER_COORDS,
			races = HORDE_ONLY,
			repeatable = true,
			lvl = 51,
			groups = {
				objective(1, {	-- 0/3 Alterac Valley Mark of Honor
					cost = {{ "i", 20560, 3 }},	-- 3x Alterac Valley Mark of Honor
				}),
				objective(2, {	-- 0/3 Arathi Basin Mark of Honor
					cost = {{ "i", 20559, 3 }},	-- 3x Arathi Basin Mark of Honor
				}),
				objective(3, {	-- 0/3 Warsong Gulch Mark of Honor
					cost = {{ "i", 20558, 3 }},	-- 3x Warsong Gulch Mark of Honor
				}),
			},
		}),
	}),
	n(PVP_SEASON_JOURNEY, {
		timeline = { TIMELINE.ADDED_1_60_1 },
		groups = {
			q(96912, {	-- Field of Honor: Week 1
				qg = 267525,	-- Wizzik Dustfizz
				coord = { 51.8, 27.0, MAP.TANARIS },
				lvl = 60,
				groups = {
					objective(1),	-- 0/1 Win 10 duels
				},
			}),
			q(96913, {	-- Field of Honor: Week 2
				qg = 267525,	-- Wizzik Dustfizz
				coord = { 51.8, 27.2, MAP.TANARIS },
				maps = { MAP.WARSONG_GULCH },
				lvl = 60,
				groups = {
					objective(1),	-- 0/1 Complete 3 Warsong Gulch Battlegrounds
				},
			}),
			q(96914, {	-- Field of Honor: Week 3
				qg = 267525,	-- Wizzik Dustfizz
				coord = { 51.8, 27.2, MAP.TANARIS },
				maps = { MAP.WARSONG_GULCH },
				lvl = 60,
				groups = {
					objective(1),	-- 0/1 Kill 25 players in Warsong Gulch
				},
			}),
			q(96915, {	-- Field of Honor: Week 4
				qg = 267525,	-- Wizzik Dustfizz
				coord = { 51.8, 27.2, MAP.TANARIS },
				maps = { MAP.ARATHI_BASIN },
				lvl = 60,
				groups = {
					objective(1),	-- 0/1 Complete 3 Arathi Basin Battlegrounds
				},
			}),
			q(96916, {	-- Field of Honor: Week 5
				qg = 267525,	-- Wizzik Dustfizz
				coord = { 51.8, 27.2, MAP.TANARIS },
				maps = { MAP.ARATHI_BASIN },
				lvl = 60,
				groups = {
					objective(1),	-- 0/1 Kill 25 players in Arathi Basin
				},
			}),
			q(96917, {	-- Field of Honor: Week 6
				qg = 267525,	-- Wizzik Dustfizz
				coord = { 51.8, 27.2, MAP.TANARIS },
				maps = { MAP.DARKSPEAR_ISLANDS },
				lvl = 60,
				groups = {
					objective(1),	-- 0/1 Complete 3 games of Darkspear Island Battleground
				},
			}),
			q(96918, {	-- Field of Honor: Week 7
				qg = 267525,	-- Wizzik Dustfizz
				coord = { 51.8, 27.2, MAP.TANARIS },
				maps = { MAP.DARKSPEAR_ISLANDS },
				lvl = 60,
				groups = {
					objective(1),	-- 0/1 Get 25 honorable kills in Darkspear Islands
				},
			}),
			q(96919, {	-- Field of Honor: Week 8
				qg = 267525,	-- Wizzik Dustfizz
				coord = { 51.8, 27.2, MAP.TANARIS },
				maps = { MAP.STRANGLETHORN_VALE },
				lvl = 60,
				groups = {
					objective(1),	-- 0/1 Kill 25 players in the Battle Ring
				},
			}),
			q(96920, {	-- Field of Honor: Week 9
				qg = 267525,	-- Wizzik Dustfizz
				coord = { 51.8, 27.2, MAP.TANARIS },
				maps = { MAP.ALTERAC_VALLEY },
				lvl = 60,
				groups = {
					objective(1),	-- 0/200 Kill 200 players in Alterac Valley
				},
			}),
			-- Week 10 is the last of QuestLine 6293 (QuestLineXQuest order 9) but isn't on Wowhead yet.
			q(96921, {	-- Field of Honor: Week 10
				-- TODO: confirm the name; giver (likely Wizzik Dustfizz), objectives
				timeline = { TIMELINE.CREATED_1_60_1 },
				lvl = 60,
			}),
		},
	}),
});
