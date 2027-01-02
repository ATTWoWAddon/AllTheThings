--------------------------------------------
--       E V E N T S    M O D U L E       --
--------------------------------------------

local THE_AHNQIRAJ_WAR_EFFORT = createHeader({
	readable = "The Ahn'Qiraj War Effort",
	icon = 132594,
	text = {
		en = "The Ahn'Qiraj War Effort",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		fr = "Effort de guerre d’Ahn'Qiraj",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Война в Ан'Кираже",
		cn = "安其拉之战捐献",
		tw = "安其拉之戰捐獻",
	},
	description = {
		-- #if AFTER TBC
		en = "The Ruins of Ahn'Qiraj and Temple of Ahn'Qiraj were not be immediately available with the release of Phase 5. Instead, server communities had to undertake a massive war effort to open the raids by gathering supplies to prepare for the war and completing an epic questline that ultimately culminates in the banging of a gong to open the gates and release the horrors within upon the world.\n\nOnce both factions have finished their contribution, there is a 5-day grace period where. Afterwards, there is a server-wide 10 hour event which spans several zones in Kalimdor the moment someone bangs the gong.\n\nHow quickly Ahn'Qiraj opens depends on the server and its faction balance.\n\nWe recommend delaying the War Effort as long as possible to allow for the most number of people to obtain the Scarab Lord mount as everyone that finishes The Scepter of the Shifting Sands quest line will be granted the same rewards!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "安其拉废墟和安其拉神庙在第五阶段上线时并不会立即开放。相反，服务器上的玩家群体必须发起一场大规模的备战行动，通过收集战争物资以及完成一条史诗任务线，最终敲响铜锣，才能开启这些团队副本，将里面的恐怖之物释放到世间。\n\n一旦两个阵营都完成了各自的贡献，会有一个为期5天的缓冲期。在此之后，当有人敲响铜锣，服务器将触发一个持续10小时、横跨卡利姆多多个区域的全服事件。\n\n安其拉开放的速度取决于服务器及其阵营平衡状况。\n\n我们建议尽可能推迟备战行动，以便让更多人获得 “甲虫之王” 坐骑，因为所有完成 “流沙节杖” 任务线的玩家都将获得相同奖励！",
		tw = "安其拉廢墟和安其拉神廟並未隨著第 5 階段推出而立即開放。伺服器社群必須投入龐大的抗戰準備，收集戰備物資並完成史詩任務線，最終敲響銅鑼，打開大門，將其中的恐怖之物釋放到世界上，才能開啟這些團隊副本。\n\n雙方陣營完成物資捐獻後，會有 5 天的寬限期。之後，一旦有人敲響銅鑼，就會觸發橫跨卡林多數個區域、持續 10 小時的全伺服器事件。\n\n安其拉開啟的速度取決於伺服器及其陣營平衡。\n\n我們建議盡可能延後完成抗戰準備，讓最多人取得 Scarab Lord 坐騎，因為每位完成「流沙權杖」任務線的玩家都能獲得相同的獎勵！",	-- TODO: verify it.
		-- #else
		en = "When Phase 5 is eventually released, the Ruins of Ahn'Qiraj and Temple of Ahn'Qiraj will not be immediately available. Instead, server communities will have to undertake a massive war effort to open the raids by gathering supplies to prepare for the war and completing an epic questline that ultimately culminates in the banging of a gong to open the gates and release the horrors within upon the world.\n\nOnce both factions have finished their contribution, there is a 5-day grace period where. Afterwards, there is a server-wide 10 hour event which spans several zones in Kalimdor the moment someone bangs the gong.\n\nHow quickly Ahn'Qiraj opens depends on the server and its faction balance.\n\nWe recommend delaying the War Effort as long as possible to allow for the most number of people to obtain the Scarab Lord mount as everyone that finishes The Scepter of the Shifting Sands quest line will be granted the same rewards!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "当第五阶段最终上线时，安其拉废墟和安其拉神庙不会即刻开放。相反，服务器上的全体玩家需开展一场大规模的备战行动，通过收集战备物资并完成一条史诗任务线，最终敲响铜锣，才能开启这些团队副本，让其中的恐怖之物降临世间。\n\n一旦两个阵营都完成各自的贡献，会有一个5天的宽限期。之后，一旦有人敲响铜锣，就会触发一个持续10小时、横跨卡利姆多多个区域的全服事件。\n\n安其拉开放的速度取决于服务器及其阵营平衡。\n\n我们建议尽可能推迟备战行动，以便让更多人获得 “甲虫之王” 坐骑，因为所有完成 “流沙节杖” 任务线的玩家都会获得相同奖励！",
		tw = "安其拉廢墟和安其拉神廟不會在第 5 階段推出時立即開放。伺服器社群必須投入龐大的抗戰準備，收集戰備物資並完成史詩任務線，最終敲響銅鑼，打開大門，將其中的恐怖之物釋放到世界上，才能開啟這些團隊副本。\n\n雙方陣營完成物資捐獻後，會有 5 天的寬限期。之後，一旦有人敲響銅鑼，就會觸發橫跨卡林多數個區域、持續 10 小時的全伺服器事件。\n\n安其拉開啟的速度取決於伺服器及其陣營平衡。\n\n我們建議盡可能延後完成抗戰準備，讓最多人取得 Scarab Lord 坐騎，因為每位完成「流沙權杖」任務線的玩家都能獲得相同的獎勵！",	-- TODO: verify it.
		-- #endif
	},
});

root(ROOTS.WorldEvents, n(THE_AHNQIRAJ_WAR_EFFORT,
	applyclassicphase(PHASE_FIVE_WAR_EFFORT, {
		maps = {
			ORGRIMMAR,
			IRONFORGE,
		},
		timeline = { REMOVED_2_0_1 },
		groups = {
			n(FACTION_HEADER_ALLIANCE, {
				races = ALLIANCE_ONLY,
				groups = {
					q(8811, {	-- One Commendation Signet (1/2) [Stormwind]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_STORMWIND_DESCRIPTION]],
						-- #endif
						qgs = {
							15766,	-- Officer Maloof <Stormwind Commendations> [SW]
							15735,	-- Stormwind Commendation Officer [IF]
						},
						coords = {
							{ 55.2, 64.7, STORMWIND_CITY },
							{ 59.3, 64.1, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Alliance Commendation Signet
								cost = {{ "i", 21436, 1 }},	-- Alliance Commendation Signet
							}),
						},
					}),
					q(8830, {	-- One Commendation Signet (2/2) [Stormwind]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_STORMWIND_DESCRIPTION]],
						-- #endif
						sourceQuest = 8811,	-- One Commendation Signet (1/2) [Stormwind]
						qgs = {
							15766,	-- Officer Maloof <Stormwind Commendations> [SW]
							15735,	-- Stormwind Commendation Officer [IF]
						},
						coords = {
							{ 55.2, 64.7, STORMWIND_CITY },
							{ 59.3, 64.1, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Alliance Commendation Signet
								cost = {{ "i", 21436, 1 }},	-- Alliance Commendation Signet
							}),
						},
					}),
					q(8812, {	-- One Commendation Signet (1/2) [Ironforge]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_IRONFORGE_DESCRIPTION]],
						-- #endif
						qgs = {
							15764,	-- Officer Ironbeard <Ironforge Commendations> [IF]
							15734,	-- Ironforge Commendation Officer [IF]
						},
						coords = {
							{ 43.2, 46.5, IRONFORGE },
							{ 61.0, 77.1, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Alliance Commendation Signet
								cost = {{ "i", 21436, 1 }},	-- Alliance Commendation Signet
							}),
						},
					}),
					q(8834, {	-- One Commendation Signet (2/2) [Ironforge]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_IRONFORGE_DESCRIPTION]],
						-- #endif
						sourceQuest = 8812,	-- One Commendation Signet (1/2) [Ironforge]
						qgs = {
							15764,	-- Officer Ironbeard <Ironforge Commendations> [IF]
							15734,	-- Ironforge Commendation Officer [IF]
						},
						coords = {
							{ 43.2, 46.5, IRONFORGE },
							{ 61.0, 77.1, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Alliance Commendation Signet
								cost = {{ "i", 21436, 1 }},	-- Alliance Commendation Signet
							}),
						},
					}),
					q(8813, {	-- One Commendation Signet (1/2) [Darnassus]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_DARNASSUS_DESCRIPTION]],
						-- #endif
						qgs = {
							15762,	-- Officer Lunalight <Darnassus Commendations> [Darn]
							15731,	-- Darnassus Commendation Officer [IF]
						},
						coords = {
							{ 38.2, 38.7, DARNASSUS },
							{ 59.1, 65.5, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Alliance Commendation Signet
								cost = {{ "i", 21436, 1 }},	-- Alliance Commendation Signet
							}),
						},
					}),
					q(8836, {	-- One Commendation Signet (2/2) [Darnassus]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_DARNASSUS_DESCRIPTION]],
						-- #endif
						sourceQuest = 8813,	-- One Commendation Signet (1/2) [Darnassus]
						qgs = {
							15762,	-- Officer Lunalight <Darnassus Commendations> [Darn]
							15731,	-- Darnassus Commendation Officer [IF]
						},
						coords = {
							{ 38.2, 38.7, DARNASSUS },
							{ 59.1, 65.5, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Alliance Commendation Signet
								cost = {{ "i", 21436, 1 }},	-- Alliance Commendation Signet
							}),
						},
					}),
					q(8814, {	-- One Commendation Signet (1/2) [Gnomeregan]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_GNOMEREGAN_DESCRIPTION]],
						-- #endif
						qgs = {
							15733,	-- Gnomeregan Commendation Officer [IF]
							15763,	-- Officer Porterhouse <Gnomeregan Commendations> [IF]
						},
						coords = {
							{ 63.3, 73.7, IRONFORGE },
							{ 69.7, 46.0, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Alliance Commendation Signet
								cost = {{ "i", 21436, 1 }},	-- Alliance Commendation Signet
							}),
						},
					}),
					q(8838, {	-- One Commendation Signet (2/2) [Gnomeregan]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_GNOMEREGAN_DESCRIPTION]],
						-- #endif
						sourceQuest = 8814,	-- One Commendation Signet (1/2) [Gnomeregan]
						qgs = {
							15733,	-- Gnomeregan Commendation Officer [IF]
							15763,	-- Officer Porterhouse <Gnomeregan Commendations> [IF]
						},
						coords = {
							{ 63.3, 73.7, IRONFORGE },
							{ 69.7, 46.0, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Alliance Commendation Signet
								cost = {{ "i", 21436, 1 }},	-- Alliance Commendation Signet
							}),
						},
					}),
					q(8819, {	-- Ten Commendation Signets (1/2) [Stormwind]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_STORMWIND_FD71E_DESCRIPTION]],
						-- #endif
						qgs = {
							15766,	-- Officer Maloof <Stormwind Commendations> [SW]
							15735,	-- Stormwind Commendation Officer [IF]
						},
						coords = {
							{ 55.2, 64.7, STORMWIND_CITY },
							{ 59.3, 64.1, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Alliance Commendation Signet
								cost = {{ "i", 21436, 10 }},	-- 10x Alliance Commendation Signet
							}),
						},
					}),
					q(8831, {	-- Ten Commendation Signets (2/2) [Stormwind]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_STORMWIND_FD71E_DESCRIPTION]],
						-- #endif
						sourceQuest = 8819,	-- Ten Commendation Signets (1/2) [Stormwind]
						qgs = {
							15766,	-- Officer Maloof <Stormwind Commendations> [SW]
							15735,	-- Stormwind Commendation Officer [IF]
						},
						coords = {
							{ 55.2, 64.7, STORMWIND_CITY },
							{ 59.3, 64.1, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Alliance Commendation Signet
								cost = {{ "i", 21436, 10 }},	-- 10x Alliance Commendation Signet
							}),
						},
					}),
					q(8820, {	-- Ten Commendation Signets (1/2) [Ironforge]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_IRONFORGE_C6A4E_DESCRIPTION]],
						-- #endif
						qgs = {
							15764,	-- Officer Ironbeard <Ironforge Commendations> [IF]
							15734,	-- Ironforge Commendation Officer [IF]
						},
						coords = {
							{ 43.2, 46.5, IRONFORGE },
							{ 61.0, 77.1, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Alliance Commendation Signet
								cost = {{ "i", 21436, 10 }},	-- 10x Alliance Commendation Signet
							}),
						},
					}),
					q(8835, {	-- Ten Commendation Signets (2/2) [Ironforge]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_IRONFORGE_C6A4E_DESCRIPTION]],
						-- #endif
						sourceQuest = 8820,	-- Ten Commendation Signets (1/2) [Ironforge]
						qgs = {
							15764,	-- Officer Ironbeard <Ironforge Commendations> [IF]
							15734,	-- Ironforge Commendation Officer [IF]
						},
						coords = {
							{ 43.2, 46.5, IRONFORGE },
							{ 61.0, 77.1, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Alliance Commendation Signet
								cost = {{ "i", 21436, 10 }},	-- 10x Alliance Commendation Signet
							}),
						},
					}),
					q(8821, {	-- Ten Commendation Signets (1/2) [Darnassus]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_DARNASSUS_21BCD_DESCRIPTION]],
						-- #endif
						qgs = {
							15762,	-- Officer Lunalight <Darnassus Commendations> [Darn]
							15731,	-- Darnassus Commendation Officer [IF]
						},
						coords = {
							{ 38.2, 38.7, DARNASSUS },
							{ 59.1, 65.5, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Alliance Commendation Signet
								cost = {{ "i", 21436, 10 }},	-- 10x Alliance Commendation Signet
							}),
						},
					}),
					q(8837, {	-- Ten Commendation Signets (2/2) [Darnassus]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_DARNASSUS_21BCD_DESCRIPTION]],
						-- #endif
						sourceQuest = 8821,	-- Ten Commendation Signets (1/2) [Darnassus]
						qgs = {
							15762,	-- Officer Lunalight <Darnassus Commendations> [Darn]
							15731,	-- Darnassus Commendation Officer [IF]
						},
						coords = {
							{ 38.2, 38.7, DARNASSUS },
							{ 59.1, 65.5, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Alliance Commendation Signet
								cost = {{ "i", 21436, 10 }},	-- 10x Alliance Commendation Signet
							}),
						},
					}),
					q(8822, {	-- Ten Commendation Signets (1/2) [Gnomeregan]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_GNOMEREGAN_09695_DESCRIPTION]],
						-- #endif
						qgs = {
							15733,	-- Gnomeregan Commendation Officer [IF]
							15763,	-- Officer Porterhouse <Gnomeregan Commendations> [IF]
						},
						coords = {
							{ 63.3, 73.7, IRONFORGE },
							{ 69.7, 46.0, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Alliance Commendation Signet
								cost = {{ "i", 21436, 10 }},	-- 10x Alliance Commendation Signet
							}),
						},
					}),
					q(8839, {	-- Ten Commendation Signets (2/2) [Gnomeregan]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_GNOMEREGAN_09695_DESCRIPTION]],
						-- #endif
						sourceQuest = 8822,	-- Ten Commendation Signets (1/2) [Gnomeregan]
						qgs = {
							15733,	-- Gnomeregan Commendation Officer [IF]
							15763,	-- Officer Porterhouse <Gnomeregan Commendations> [IF]
						},
						coords = {
							{ 63.3, 73.7, IRONFORGE },
							{ 69.7, 46.0, IRONFORGE },
						},
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Alliance Commendation Signet
								cost = {{ "i", 21436, 10 }},	-- 10x Alliance Commendation Signet
							}),
						},
					}),
					q(8846, {	-- Five Signets for War Supplies
						qg = 15701,	-- Field Marshal Snowfall <War Effort Commander>
						coord = { 61.3, 74.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						lvl = 10,
						groups = {
							objective(1, {	-- 0/5 Alliance Commendation Signet
								cost = {{ "i", 21436, 5 }},	-- 5x Alliance Commendation Signet
							}),
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8847, {	-- Ten Signets for War Supplies
						qg = 15701,	-- Field Marshal Snowfall <War Effort Commander>
						coord = { 61.3, 74.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						lvl = 20,
						groups = {
							objective(1, {	-- 0/10 Alliance Commendation Signet
								cost = {{ "i", 21436, 10 }},	-- 10x Alliance Commendation Signet
							}),
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8848, {	-- Fifteen Signets for War Supplies
						qg = 15701,	-- Field Marshal Snowfall <War Effort Commander>
						coord = { 61.3, 74.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						lvl = 30,
						groups = {
							objective(1, {	-- 0/15 Alliance Commendation Signet
								cost = {{ "i", 21436, 15 }},	-- 15x Alliance Commendation Signet
							}),
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8849, {	-- Twenty Signets for War Supplies
						qg = 15701,	-- Field Marshal Snowfall <War Effort Commander>
						coord = { 61.3, 74.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/20 Alliance Commendation Signet
								cost = {{ "i", 21436, 20 }},	-- 20x Alliance Commendation Signet
							}),
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8850, {	-- Thirty Signets for War Supplies
						qg = 15701,	-- Field Marshal Snowfall <War Effort Commander>
						coord = { 61.3, 74.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						lvl = 50,
						groups = {
							objective(1, {	-- 0/30 Alliance Commendation Signet
								cost = {{ "i", 21436, 30 }},	-- 30x Alliance Commendation Signet
							}),
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8509, {	-- The Alliance Needs Arthas' Tears!
						qg = 15445,	-- Sergeant Major Germaine <Arthas' Tears Collector>
						coord = { 71.3, 71.4, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Arthas' Tears
								cost = {{ "i", 8836, 20 }},	-- 20x Arthas' Tears
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8510, {	-- The Alliance Needs More Arthas' Tears!
						sourceQuest = 8509,	-- The Alliance Needs Arthas' Tears!
						qg = 15445,	-- Sergeant Major Germaine <Arthas' Tears Collector>
						coord = { 71.3, 71.4, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Arthas' Tears
								cost = {{ "i", 8836, 20 }},	-- 20x Arthas' Tears
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8492, {	-- The Alliance Needs Copper Bars!
						qg = 15383,	-- Sergeant Stonebrow <Copper Bar Collector>
						coord = { 64.1, 65.5, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Copper Bar
								cost = {{ "i", 2840, 20 }},	-- 20x Copper Bar
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8493, {	-- The Alliance Needs More Copper Bars!
						sourceQuest = 8492,	-- The Alliance Needs Copper Bars!
						qg = 15383,	-- Sergeant Stonebrow <Copper Bar Collector>
						coord = { 64.1, 65.5, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Copper Bar
								cost = {{ "i", 2840, 20 }},	-- 20x Copper Bar
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8494, {	-- The Alliance Needs Iron Bars!
						qg = 15431,	-- Corporal Carnes <Iron Bar Collector>
						coord = { 65.5, 63.9, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Iron Bar
								cost = {{ "i", 3575, 20 }},	-- 20x Iron Bar
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8495, {	-- The Alliance Needs More Iron Bars!
						sourceQuest = 8494,	-- The Alliance Needs Iron Bars!
						qg = 15431,	-- Corporal Carnes <Iron Bar Collector>
						coord = { 65.5, 63.9, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Iron Bar
								cost = {{ "i", 3575, 20 }},	-- 20x Iron Bar
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8511, {	-- The Alliance Needs Light Leather!
						qg = 15446,	-- Bonnie Stoneflayer <Light Leather Collector>
						coord = { 58.0, 75.9, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Light Leather
								cost = {{ "i", 2318, 10 }},	-- 10x Light Leather
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8512, {	-- The Alliance Needs More Light Leather!
						sourceQuest = 8511,	-- The Alliance Needs Light Leather!
						qg = 15446,	-- Bonnie Stoneflayer <Light Leather Collector>
						coord = { 58.0, 75.9, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Light Leather
								cost = {{ "i", 2318, 10 }},	-- 10x Light Leather
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8517, {	-- The Alliance Needs Linen Bandages!
						qg = 15451,	-- Sentinel Silversky <Linen Bandage Collector>
						coord = { 55.4, 76.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Linen Bandage
								cost = {{ "i", 1251, 20 }},	-- 20x Linen Bandage
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8518, {	-- The Alliance Needs More Linen Bandages!
						sourceQuest = 8517,	-- The Alliance Needs Linen Bandages!
						qg = 15451,	-- Sentinel Silversky <Linen Bandage Collector>
						coord = { 55.4, 76.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Linen Bandage
								cost = {{ "i", 1251, 20 }},	-- 20x Linen Bandage
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8513, {	-- The Alliance Needs Medium Leather!
						qg = 15448,	-- Private Porter <Medium Leather Collector>
						coord = { 58.7, 75.0, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Medium Leather
								cost = {{ "i", 2319, 10 }},	-- 10x Medium Leather
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8514, {	-- The Alliance Needs More Medium Leather!
						sourceQuest = 8513,	-- The Alliance Needs Medium Leather!
						qg = 15448,	-- Private Porter <Medium Leather Collector>
						coord = { 58.7, 75.0, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Medium Leather
								cost = {{ "i", 2319, 10 }},	-- 10x Medium Leather
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8505, {	-- The Alliance Needs Purple Lotus!
						qg = 15437,	-- Master Nightsong <Purple Lotus Collector>
						coord = { 71.9, 70.4, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Purple Lotus
								cost = {{ "i", 8831, 20 }},	-- 20x Purple Lotus
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8506, {	-- The Alliance Needs More Purple Lotus!
						sourceQuest = 8505,	-- The Alliance Needs Purple Lotus!
						qg = 15437,	-- Master Nightsong <Purple Lotus Collector>
						coord = { 71.9, 70.4, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Purple Lotus
								cost = {{ "i", 8831, 20 }},	-- 20x Purple Lotus
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8524, {	-- The Alliance Needs Rainbow Fin Albacore!
						qg = 15455,	-- Slicky Gastronome <Rainbow Fin Albacore Collector>
						coord = { 71.6, 69.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Rainbow Fin Albacore
								cost = {{ "i", 5095, 20 }},	-- 20x Rainbow Fin Albacore
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8525, {	-- The Alliance Needs More Rainbow Fin Albacore!
						sourceQuest = 8524,	-- The Alliance Needs Rainbow Fin Albacore!
						qg = 15455,	-- Slicky Gastronome <Rainbow Fin Albacore Collector>
						coord = { 71.6, 69.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Rainbow Fin Albacore
								cost = {{ "i", 5095, 20 }},	-- 20x Rainbow Fin Albacore
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8526, {	-- The Alliance Needs Roast Raptor!
						qg = 15456,	-- Sarah Sadwhistle <Roast Raptor Collector>
						coord = { 72.1, 69.6, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Roast Raptor
								cost = {{ "i", 12210, 20 }},	-- 20x Roast Raptor
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8527, {	-- The Alliance Needs More Roast Raptor!
						sourceQuest = 8526,	-- The Alliance Needs Roast Raptor!
						qg = 15456,	-- Sarah Sadwhistle <Roast Raptor Collector>
						coord = { 72.1, 69.6, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Roast Raptor
								cost = {{ "i", 12210, 20 }},	-- 20x Roast Raptor
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8522, {	-- The Alliance Needs Runecloth Bandages!
						qg = 15453,	-- Keeper Moonshade <Runecloth Bandage Collector>
						coord = { 55.7, 75.9, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Runecloth Bandage
								cost = {{ "i", 14529, 20 }},	-- 20x Runecloth Bandage
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8523, {	-- The Alliance Needs More Runecloth Bandages!
						sourceQuest = 8522,	-- The Alliance Needs Runecloth Bandages!
						qg = 15453,	-- Keeper Moonshade <Runecloth Bandage Collector>
						coord = { 55.7, 75.9, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Runecloth Bandage
								cost = {{ "i", 14529, 20 }},	-- 20x Runecloth Bandage
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8520, {	-- The Alliance Needs Silk Bandages!
						qg = 15452,	-- Nurse Stonefield <Silk Bandage Collector>
						coord = { 57.6, 75.8, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Silk Bandage
								cost = {{ "i", 6450, 20 }},	-- 20x Silk Bandage
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8521, {	-- The Alliance Needs More Silk Bandages!
						sourceQuest = 8520,	-- The Alliance Needs Silk Bandages!
						qg = 15452,	-- Nurse Stonefield <Silk Bandage Collector>
						coord = { 57.6, 75.8, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Silk Bandage
								cost = {{ "i", 6450, 20 }},	-- 20x Silk Bandage
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8528, {	-- The Alliance Needs Spotted Yellowtail!
						qg = 15457,	-- Huntress Swiftriver <Spotted Yellowtail Collector>
						coord = { 73.0, 68.5, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Spotted Yellowtail
								cost = {{ "i", 6887, 20 }},	-- 20x Spotted Yellowtail
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8529, {	-- The Alliance Needs More Spotted Yellowtail!
						sourceQuest = 8528,	-- The Alliance Needs Spotted Yellowtail!
						qg = 15457,	-- Huntress Swiftriver <Spotted Yellowtail Collector>
						coord = { 73.0, 68.5, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Spotted Yellowtail
								cost = {{ "i", 6887, 20 }},	-- 20x Spotted Yellowtail
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8503, {	-- The Alliance Needs Stranglekelp!
						qg = 15434,	-- Private Draxlegauge <Stranglekelp Collector>
						coord = { 70.3, 74.3, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Stranglekelp
								cost = {{ "i", 3820, 20 }},	-- 20x Stranglekelp
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8504, {	-- The Alliance Needs More Stranglekelp!
						sourceQuest = 8503,	-- The Alliance Needs Stranglekelp!
						qg = 15434,	-- Private Draxlegauge <Stranglekelp Collector>
						coord = { 70.3, 74.3, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Stranglekelp
								cost = {{ "i", 3820, 20 }},	-- 20x Stranglekelp
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8515, {	-- The Alliance Needs Thick Leather!
						qg = 15450,	-- Marta Finespindle <Thick Leather Collector>
						coord = { 57.1, 75.0, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Thick Leather
								cost = {{ "i", 4304, 10 }},	-- 10x Thick Leather
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8516, {	-- The Alliance Needs More Thick Leather!
						sourceQuest = 8515,	-- The Alliance Needs Thick Leather!
						qg = 15450,	-- Marta Finespindle <Thick Leather Collector>
						coord = { 57.1, 75.0, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Thick Leather
								cost = {{ "i", 4304, 10 }},	-- 10x Thick Leather
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8499, {	-- The Alliance Needs Thorium Bars!
						qg = 15432,	-- Dame Twinbraid <Thorium Bar Collector>
						coord = { 63.9, 68.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Thorium Bar
								cost = {{ "i", 12359, 20 }},	-- 20x Thorium Bar
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8500, {	-- The Alliance Needs More Thorium Bars!
						sourceQuest = 8499,	-- The Alliance Needs Thorium Bars!
						qg = 15432,	-- Dame Twinbraid <Thorium Bar Collector>
						coord = { 63.9, 68.2, IRONFORGE },
						races = ALLIANCE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Thorium Bar
								cost = {{ "i", 12359, 20 }},	-- 20x Thorium Bar
							}),
							i(21436),	-- Alliance Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8797, {	-- The Alliance Needs Your Help! [Darnassus]
						qg = 15709,	-- Master Sergeant Moonshadow <War Effort Recruiter>
						coord = { 39.1, 38.3, DARNASSUS },
						races = ALLIANCE_ONLY,
						lvl = 10,
					}),
					q(8795, {	-- The Alliance Needs Your Help! [Ironforge]
						qg = 15707,	-- Master Sergeant Fizzlebolt <War Effort Recruiter>
						coord = { 27.5, 73.3, IRONFORGE },
						races = ALLIANCE_ONLY,
						lvl = 10,
					}),
					q(8796, {	-- The Alliance Needs Your Help! [Stormwind]
						qg = 15708,	-- Master Sergeant Maclure <War Effort Recruiter>
						coord = { 54.1, 59.6, STORMWIND_CITY },
						races = ALLIANCE_ONLY,
						lvl = 10,
					}),
					-- #if AFTER TBC
					-- They added this War Effort Quest after the TBC Prepatch... long after the event was over. Why though?
					q(10501, {	-- The Alliance Needs Your Help! [The Exodar]
						qg = 21156,	-- Master Sergeant Thelaana <War Effort Recruiter>
						races = ALLIANCE_ONLY,
						lvl = 10,
					}),
					-- #endif
				},
			}),
			n(FACTION_HEADER_HORDE, {
				races = HORDE_ONLY,
				groups = {
					q(8815, {	-- One Commendation Signet (1/2) [Orgrimmar]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_ORGRIMMAR_DESCRIPTION]],
						-- #endif
						qgs = {
							15765,	-- Officer Redblade <Orgrimmar Commendations> [ORG]
							15736,	-- Orgrimmar Commendation Officer [ORG]
						},
						coords = {
							{ 42.5, 38.7, ORGRIMMAR },
							{ 30.0, 72.2, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Horde Commendation Signet
								cost = {{ "i", 21438, 1 }},	-- Horde Commendation Signet
							}),
						},
					}),
					q(8840, {	-- One Commendation Signet (2/2) [Orgrimmar]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_ORGRIMMAR_DESCRIPTION]],
						-- #endif
						sourceQuest = 8815,	-- One Commendation Signet (1/2) [Orgrimmar]
						qgs = {
							15765,	-- Officer Redblade <Orgrimmar Commendations> [ORG]
							15736,	-- Orgrimmar Commendation Officer [ORG]
						},
						coords = {
							{ 42.5, 38.7, ORGRIMMAR },
							{ 30.0, 72.2, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Horde Commendation Signet
								cost = {{ "i", 21438, 1 }},	-- Horde Commendation Signet
							}),
						},
					}),
					q(8816, {	-- One Commendation Signet (1/2) [Undercity]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_UNDERCITY_DESCRIPTION]],
						-- #endif
						qgs = {
							15764,	-- Officer Gothena <Undercity Commendations> [UC]
							15734,	-- Undercity Commendation Officer [ORG]
						},
						coords = {
							{ 61.9, 45.3, UNDERCITY },
							{ 28.8, 65.7, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Horde Commendation Signet
								cost = {{ "i", 21438, 1 }},	-- Horde Commendation Signet
							}),
						},
					}),
					q(8832, {	-- One Commendation Signet (2/2) [Undercity]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_UNDERCITY_DESCRIPTION]],
						-- #endif
						sourceQuest = 8816,	-- One Commendation Signet (1/2) [Undercity]
						qgs = {
							15764,	-- Officer Gothena <Undercity Commendations> [UC]
							15734,	-- Undercity Commendation Officer [ORG]
						},
						coords = {
							{ 61.9, 45.3, UNDERCITY },
							{ 28.8, 65.7, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Horde Commendation Signet
								cost = {{ "i", 21438, 1 }},	-- Horde Commendation Signet
							}),
						},
					}),
					q(8817, {	-- One Commendation Signet (1/2) [Thunder Bluff]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_THUNDER_BLUFF_DESCRIPTION]],
						-- #endif
						qgs = {
							15767,	-- Officer Thunderstrider <Thunder Bluff Commendations> [TB]
							15739,	-- Thunder Bluff Commendation Officer [ORG]
						},
						coords = {
							{ 42.4, 57.0, THUNDER_BLUFF },
							{ 33.1, 71.5, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Horde Commendation Signet
								cost = {{ "i", 21438, 1 }},	-- Horde Commendation Signet
							}),
						},
					}),
					q(8842, {	-- One Commendation Signet (2/2) [Thunder Bluff]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_THUNDER_BLUFF_DESCRIPTION]],
						-- #endif
						sourceQuest = 8817,	-- One Commendation Signet (1/2) [Thunder Bluff]
						qgs = {
							15767,	-- Officer Thunderstrider <Thunder Bluff Commendations> [TB]
							15739,	-- Thunder Bluff Commendation Officer [ORG]
						},
						coords = {
							{ 42.4, 57.0, THUNDER_BLUFF },
							{ 33.1, 71.5, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Horde Commendation Signet
								cost = {{ "i", 21438, 1 }},	-- Horde Commendation Signet
							}),
						},
					}),
					q(8818, {	-- One Commendation Signet (1/2) [Darkspear]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_DARKSPEAR_DESCRIPTION]],
						-- #endif
						qgs = {
							15733,	-- Darkspear Commendation Officer [ORG]
							15761,	-- Officer Vu'Shalay <Darkspear Commendations> [ORG]
						},
						coords = {
							{ 33.4, 75.4, ORGRIMMAR },
							{ 46.3, 35.1, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Horde Commendation Signet
								cost = {{ "i", 21438, 1 }},	-- Horde Commendation Signet
							}),
						},
					}),
					q(8844, {	-- One Commendation Signet (2/2) [Darkspear]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_DARKSPEAR_DESCRIPTION]],
						-- #endif
						sourceQuest = 8818,	-- One Commendation Signet (1/2) [Darkspear]
						qgs = {
							15733,	-- Darkspear Commendation Officer [ORG]
							15761,	-- Officer Vu'Shalay <Darkspear Commendations> [ORG]
						},
						coords = {
							{ 33.4, 75.4, ORGRIMMAR },
							{ 46.3, 35.1, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/1 Horde Commendation Signet
								cost = {{ "i", 21438, 1 }},	-- Horde Commendation Signet
							}),
						},
					}),
					q(8823, {	-- Ten Commendation Signets (1/2) [Orgrimmar]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_ORGRIMMAR_7F399_DESCRIPTION]],
						-- #endif
						qgs = {
							15765,	-- Officer Redblade <Orgrimmar Commendations> [ORG]
							15736,	-- Orgrimmar Commendation Officer [ORG]
						},
						coords = {
							{ 42.5, 38.7, ORGRIMMAR },
							{ 30.0, 72.2, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Horde Commendation Signet
								cost = {{ "i", 21438, 10 }},	-- 10x Horde Commendation Signet
							}),
						},
					}),
					q(8841, {	-- Ten Commendation Signets (2/2) [Orgrimmar]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_ORGRIMMAR_7F399_DESCRIPTION]],
						-- #endif
						sourceQuest = 8823,	-- Ten Commendation Signets (1/2) [Orgrimmar]
						qgs = {
							15765,	-- Officer Redblade <Orgrimmar Commendations> [ORG]
							15736,	-- Orgrimmar Commendation Officer [ORG]
						},
						coords = {
							{ 42.5, 38.7, ORGRIMMAR },
							{ 30.0, 72.2, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Horde Commendation Signet
								cost = {{ "i", 21438, 10 }},	-- 10x Horde Commendation Signet
							}),
						},
					}),
					q(8824, {	-- Ten Commendation Signets (1/2) [Undercity]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_UNDERCITY_27465_DESCRIPTION]],
						-- #endif
						qgs = {
							15764,	-- Officer Gothena <Undercity Commendations> [UC]
							15734,	-- Undercity Commendation Officer [ORG]
						},
						coords = {
							{ 61.9, 45.3, UNDERCITY },
							{ 28.8, 65.7, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Horde Commendation Signet
								cost = {{ "i", 21438, 10 }},	-- 10x Horde Commendation Signet
							}),
						},
					}),
					q(8833, {	-- Ten Commendation Signets (2/2) [Undercity]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_UNDERCITY_27465_DESCRIPTION]],
						-- #endif
						sourceQuest = 8824,	-- Ten Commendation Signets (1/2) [Undercity]
						qgs = {
							15764,	-- Officer Gothena <Undercity Commendations> [UC]
							15734,	-- Undercity Commendation Officer [ORG]
						},
						coords = {
							{ 61.9, 45.3, UNDERCITY },
							{ 28.8, 65.7, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Horde Commendation Signet
								cost = {{ "i", 21438, 10 }},	-- 10x Horde Commendation Signet
							}),
						},
					}),
					q(8825, {	-- Ten Commendation Signets (1/2) [Thunder Bluff]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_THUNDER_BLUFF_084FF_DESCRIPTION]],
						-- #endif
						qgs = {
							15767,	-- Officer Thunderstrider <Thunder Bluff Commendations> [TB]
							15739,	-- Thunder Bluff Commendation Officer [ORG]
						},
						coords = {
							{ 42.4, 57.0, THUNDER_BLUFF },
							{ 33.1, 71.5, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Horde Commendation Signet
								cost = {{ "i", 21438, 10 }},	-- 10x Horde Commendation Signet
							}),
						},
					}),
					q(8843, {	-- Ten Commendation Signets (2/2) [Thunder Bluff]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_THUNDER_BLUFF_084FF_DESCRIPTION]],
						-- #endif
						sourceQuest = 8825,	-- Ten Commendation Signets (1/2) [Thunder Bluff]
						qgs = {
							15767,	-- Officer Thunderstrider <Thunder Bluff Commendations> [TB]
							15739,	-- Thunder Bluff Commendation Officer [ORG]
						},
						coords = {
							{ 42.4, 57.0, THUNDER_BLUFF },
							{ 33.1, 71.5, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Horde Commendation Signet
								cost = {{ "i", 21438, 10 }},	-- 10x Horde Commendation Signet
							}),
						},
					}),
					q(8826, {	-- Ten Commendation Signets (1/2) [Darkspear]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_DARKSPEAR_EABD5_DESCRIPTION]],
						-- #endif
						qgs = {
							15733,	-- Darkspear Commendation Officer [ORG]
							15761,	-- Officer Vu'Shalay <Darkspear Commendations> [ORG]
						},
						coords = {
							{ 33.4, 75.4, ORGRIMMAR },
							{ 46.3, 35.1, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Horde Commendation Signet
								cost = {{ "i", 21438, 10 }},	-- 10x Horde Commendation Signet
							}),
						},
					}),
					q(8845, {	-- Ten Commendation Signets (2/2) [Darkspear]
						-- #if BEFORE TBC
						description = [[~L.GRANTS_REPUTATION_WITH_DARKSPEAR_EABD5_DESCRIPTION]],
						-- #endif
						sourceQuest = 8826,	-- Ten Commendation Signets (1/2) [Darkspear]
						qgs = {
							15733,	-- Darkspear Commendation Officer [ORG]
							15761,	-- Officer Vu'Shalay <Darkspear Commendations> [ORG]
						},
						coords = {
							{ 33.4, 75.4, ORGRIMMAR },
							{ 46.3, 35.1, ORGRIMMAR },
						},
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Horde Commendation Signet
								cost = {{ "i", 21438, 10 }},	-- 10x Horde Commendation Signet
							}),
						},
					}),
					q(8851, {	-- Five Signets for War Supplies
						qg = 15700,	-- Warlord Gorchuk <War Effort Commander>
						coord = { 30.3, 67.6, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						lvl = 10,
						groups = {
							objective(1, {	-- 0/5 Horde Commendation Signet
								cost = {{ "i", 21438, 5 }},	-- 5x Horde Commendation Signet
							}),
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8852, {	-- Ten Signets for War Supplies
						qg = 15700,	-- Warlord Gorchuk <War Effort Commander>
						coord = { 30.3, 67.6, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						lvl = 20,
						groups = {
							objective(1, {	-- 0/10 Horde Commendation Signet
								cost = {{ "i", 21438, 10 }},	-- 10x Horde Commendation Signet
							}),
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8853, {	-- Fifteen Signets for War Supplies
						qg = 15700,	-- Warlord Gorchuk <War Effort Commander>
						coord = { 30.3, 67.6, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						lvl = 30,
						groups = {
							objective(1, {	-- 0/15 Horde Commendation Signet
								cost = {{ "i", 21438, 15 }},	-- 15x Horde Commendation Signet
							}),
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8854, {	-- Twenty Signets for War Supplies
						qg = 15700,	-- Warlord Gorchuk <War Effort Commander>
						coord = { 30.3, 67.6, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						lvl = 40,
						groups = {
							objective(1, {	-- 0/20 Horde Commendation Signet
								cost = {{ "i", 21438, 20 }},	-- 20x Horde Commendation Signet
							}),
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8855, {	-- Thirty Signets for War Supplies
						qg = 15700,	-- Warlord Gorchuk <War Effort Commander>
						coord = { 30.3, 67.6, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						lvl = 50,
						groups = {
							objective(1, {	-- 0/30 Horde Commendation Signet
								cost = {{ "i", 21438, 30 }},	-- 30x Horde Commendation Signet
							}),
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8615, {	-- The Horde Needs Baked Salmon!
						qg = 15535,	-- Chief Sharpclaw <Baked Salmon Collector>
						coord = { 28.8, 67.8, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Baked Salmon
								cost = {{ "i", 13935, 20 }},	-- 20x Baked Salmon
							}),
							i(21438),	-- Horde Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8616, {	-- The Horde Needs More Baked Salmon!
						sourceQuest = 8615,	-- The Horde Needs Baked Salmon!
						qg = 15535,	-- Chief Sharpclaw <Baked Salmon Collector>
						coord = { 28.8, 67.8, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Baked Salmon
								cost = {{ "i", 13935, 20 }},	-- 20x Baked Salmon
							}),
							i(21438),	-- Horde Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8532, {	-- The Horde Needs Copper Bars!
						qg = 15459,	-- Miner Cromwell <Copper Bar Collector>
						coord = { 31.1, 66.1, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Copper Bar
								cost = {{ "i", 2840, 20 }},	-- 20x Copper Bar
							}),
							i(21438),	-- Horde Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8533, {	-- The Horde Needs More Copper Bars!
						sourceQuest = 8532,	-- The Horde Needs Copper Bars!
						qg = 15459,	-- Miner Cromwell <Copper Bar Collector>
						coord = { 31.1, 66.1, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Copper Bar
								cost = {{ "i", 2840, 20 }},	-- 20x Copper Bar
							}),
							i(21438),	-- Horde Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8580, {	-- The Horde Needs Firebloom!
						qg = 15508,	-- Batrider Pele'keiki <Firebloom Collector>
						coord = { 32.8, 70.4, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Firebloom
								cost = {{ "i", 4625, 20 }},	-- 20x Firebloom
							}),
							i(21438),	-- Horde Commendation Signet
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8581, {	-- The Horde Needs More Firebloom!
						sourceQuest = 8580,	-- The Horde Needs Firebloom!
						qg = 15508,	-- Batrider Pele'keiki <Firebloom Collector>
						coord = { 32.8, 70.4, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Firebloom
								cost = {{ "i", 4625, 20 }},	-- 20x Firebloom
							}),
							i(21438),	-- Horde Commendation Signet
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8588, {	-- The Horde Needs Heavy Leather!
						qg = 15515,	-- Skinner Jamani <Heavy Leather Collector>
						coord = { 36.0, 73.4, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Heavy Leather
								cost = {{ "i", 4234, 10 }},	-- 10x Heavy Leather
							}),
							i(21438),	-- Horde Commendation Signet
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8589, {	-- The Horde Needs More Heavy Leather!
						sourceQuest = 8588,	-- The Horde Needs Heavy Leather!
						qg = 15515,	-- Skinner Jamani <Heavy Leather Collector>
						coord = { 36.0, 73.4, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Heavy Leather
								cost = {{ "i", 4234, 10 }},	-- 10x Heavy Leather
							}),
							i(21438),	-- Horde Commendation Signet
							i(21511),	-- Ahn'Qiraj War Effort Supplies [Level 30]
						},
					}),
					q(8611, {	-- The Horde Needs Lean Wolf Steaks!
						qg = 15533,	-- Bloodguard Rawtar <Lean Wolf Steak Collector>
						coord = { 29.5, 68.8, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Lean Wolf Steak
								cost = {{ "i", 12209, 20 }},	-- 20x Lean Wolf Steak
							}),
							i(21438),	-- Horde Commendation Signet
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8612, {	-- The Horde Needs More Lean Wolf Steaks!
						sourceQuest = 8611,	-- The Horde Needs Lean Wolf Steaks!
						qg = 15533,	-- Bloodguard Rawtar <Lean Wolf Steak Collector>
						coord = { 29.5, 68.8, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Lean Wolf Steak
								cost = {{ "i", 12209, 20 }},	-- 20x Lean Wolf Steak
							}),
							i(21438),	-- Horde Commendation Signet
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8607, {	-- The Horde Needs Mageweave Bandages!
						qg = 15529,	-- Lady Callow <Mageweave Bandage Collector>
						coord = { 31.3, 75.1, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Mageweave Bandage
								cost = {{ "i", 8544, 20 }},	-- 20x Mageweave Bandage
							}),
							i(21438),	-- Horde Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8608, {	-- The Horde Needs More Mageweave Bandages!
						sourceQuest = 8607,	-- The Horde Needs Mageweave Bandages!
						qg = 15529,	-- Lady Callow <Mageweave Bandage Collector>
						coord = { 31.3, 75.1, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Mageweave Bandage
								cost = {{ "i", 8544, 20 }},	-- 20x Mageweave Bandage
							}),
							i(21438),	-- Horde Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8545, {	-- The Horde Needs Mithril Bars!
						qg = 15469,	-- Senior Sergeant T'kelah <Mithril Bar Collector>
						coord = { 31.5, 66.8, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Mithril Bar
								cost = {{ "i", 3860, 20 }},	-- 20x Mithril Bar
							}),
							i(21438),	-- Horde Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8546, {	-- The Horde Needs More Mithril Bars!
						sourceQuest = 8545,	-- The Horde Needs Mithril Bars!
						qg = 15469,	-- Senior Sergeant T'kelah <Mithril Bar Collector>
						coord = { 31.5, 66.8, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Mithril Bar
								cost = {{ "i", 3860, 20 }},	-- 20x Mithril Bar
							}),
							i(21438),	-- Horde Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8549, {	-- The Horde Needs Peacebloom!
						qg = 15477,	-- Herbalist Proudfeather <Peacebloom Collector>
						coord = { 33.3, 69.6, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Peacebloom
								cost = {{ "i", 2447, 20 }},	-- 20x Peacebloom
							}),
							i(21438),	-- Horde Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8550, {	-- The Horde Needs More Peacebloom!
						sourceQuest = 8549,	-- The Horde Needs Peacebloom!
						qg = 15477,	-- Herbalist Proudfeather <Peacebloom Collector>
						coord = { 33.3, 69.6, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Peacebloom
								cost = {{ "i", 2447, 20 }},	-- 20x Peacebloom
							}),
							i(21438),	-- Horde Commendation Signet
							i(21509),	-- Ahn'Qiraj War Effort Supplies [Level 10]
						},
					}),
					q(8582, {	-- The Horde Needs Purple Lotus!
						qg = 15512,	-- Apothecary Jezel <Purple Lotus Collector>
						coord = { 32.8, 68.7, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Purple Lotus
								cost = {{ "i", 8831, 20 }},	-- 20x Purple Lotus
							}),
							i(21438),	-- Horde Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8583, {	-- The Horde Needs More Purple Lotus!
						sourceQuest = 8582,	-- The Horde Needs Purple Lotus!
						qg = 15512,	-- Apothecary Jezel <Purple Lotus Collector>
						coord = { 32.8, 68.7, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Purple Lotus
								cost = {{ "i", 8831, 20 }},	-- 20x Purple Lotus
							}),
							i(21438),	-- Horde Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8600, {	-- The Horde Needs Rugged Leather!
						qg = 15525,	-- Doctor Serratus <Rugged Leather Collector>
						coord = { 35.1, 72.6, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Rugged Leather
								cost = {{ "i", 8170, 10 }},	-- 10x Rugged Leather
							}),
							i(21438),	-- Horde Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8601, {	-- The Horde Needs More Rugged Leather!
						sourceQuest = 8600,	-- The Horde Needs Rugged Leather!
						qg = 15525,	-- Doctor Serratus <Rugged Leather Collector>
						coord = { 35.1, 72.6, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Rugged Leather
								cost = {{ "i", 8170, 10 }},	-- 10x Rugged Leather
							}),
							i(21438),	-- Horde Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8609, {	-- The Horde Needs Runecloth Bandages!
						qg = 15532,	-- Stoneguard Clayhoof <Runecloth Bandage Collector>
						coord = { 32.2, 75.3, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Runecloth Bandage
								cost = {{ "i", 14529, 20 }},	-- 20x Runecloth Bandage
							}),
							i(21438),	-- Horde Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8610, {	-- The Horde Needs More Runecloth Bandages!
						sourceQuest = 8609,	-- The Horde Needs Runecloth Bandages!
						qg = 15532,	-- Stoneguard Clayhoof <Runecloth Bandage Collector>
						coord = { 32.2, 75.3, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Runecloth Bandage
								cost = {{ "i", 14529, 20 }},	-- 20x Runecloth Bandage
							}),
							i(21438),	-- Horde Commendation Signet
							i(21513),	-- Ahn'Qiraj War Effort Supplies [Level 50]
						},
					}),
					q(8613, {	-- The Horde Needs Spotted Yellowtail!
						qg = 15534,	-- Fisherman Lin'do <Spotted Yellowtail Collector>
						coord = { 29.0, 68.5, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Spotted Yellowtail
								cost = {{ "i", 6887, 20 }},	-- 20x Spotted Yellowtail
							}),
							i(21438),	-- Horde Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8614, {	-- The Horde Needs More Spotted Yellowtail!
						sourceQuest = 8613,	-- The Horde Needs Spotted Yellowtail!
						qg = 15534,	-- Fisherman Lin'do <Spotted Yellowtail Collector>
						coord = { 29.0, 68.5, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Spotted Yellowtail
								cost = {{ "i", 6887, 20 }},	-- 20x Spotted Yellowtail
							}),
							i(21438),	-- Horde Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8590, {	-- The Horde Needs Thick Leather!
						qg = 15522,	-- Sergeant Umala <Thick Leather Collector>
						coord = { 34.0, 72.7, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Thick Leather
								cost = {{ "i", 4304, 10 }},	-- 10x Thick Leather
							}),
							i(21438),	-- Horde Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8591, {	-- The Horde Needs More Thick Leather!
						sourceQuest = 8590,	-- The Horde Needs Thick Leather!
						qg = 15522,	-- Sergeant Umala <Thick Leather Collector>
						coord = { 34.0, 72.7, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/10 Thick Leather
								cost = {{ "i", 4304, 10 }},	-- 10x Thick Leather
							}),
							i(21438),	-- Horde Commendation Signet
							i(21512),	-- Ahn'Qiraj War Effort Supplies [Level 40]
						},
					}),
					q(8542, {	-- The Horde Needs Tin Bars!
						qg = 15460,	-- Grunt Maug <Tin Bar Collector>
						coord = { 30.9, 65.4, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Tin Bar
								cost = {{ "i", 3576, 20 }},	-- 20x Tin Bar
							}),
							i(21438),	-- Horde Commendation Signet
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8543, {	-- The Horde Needs More Tin Bars!
						sourceQuest = 8542,	-- The Horde Needs Tin Bars!
						qg = 15460,	-- Grunt Maug <Tin Bar Collector>
						coord = { 30.9, 65.4, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Tin Bar
								cost = {{ "i", 3576, 20 }},	-- 20x Tin Bar
							}),
							i(21438),	-- Horde Commendation Signet
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8604, {	-- The Horde Needs Wool Bandages!
						qg = 15528,	-- Healer Longrunner <Wool Bandage Collector>
						coord = { 31.2, 74.1, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/20 Wool Bandage
								cost = {{ "i", 3530, 20 }},	-- 20x Wool Bandage
							}),
							i(21438),	-- Horde Commendation Signet
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8605, {	-- The Horde Needs More Wool Bandages!
						sourceQuest = 8604,	-- The Horde Needs Wool Bandages!
						qg = 15528,	-- Healer Longrunner <Wool Bandage Collector>
						coord = { 31.2, 74.1, ORGRIMMAR },
						races = HORDE_ONLY,
						repeatable = true,
						groups = {
							objective(1, {	-- 0/20 Wool Bandage
								cost = {{ "i", 3530, 20 }},	-- 20x Wool Bandage
							}),
							i(21438),	-- Horde Commendation Signet
							i(21510),	-- Ahn'Qiraj War Effort Supplies [Level 20]
						},
					}),
					q(8792, {	-- The Horde Needs Your Help! [Thunder Bluff]
						qg = 15702,	-- Senior Sergeant Taiga <War Effort Recruiter>
						coord = { 38.8, 52.9, THUNDER_BLUFF },
						races = HORDE_ONLY,
						lvl = 10,
					}),
					q(8793, {	-- The Horde Needs Your Help! [Undercity]
						qg = 15703,	-- Senior Sergeant Grimsford <War Effort Recruiter>
						coord = { 62.8, 49.2, UNDERCITY },
						races = HORDE_ONLY,
						lvl = 10,
					}),
					q(8794, {	-- The Horde Needs Your Help! [Orgrimmar]
						qg = 15704,	-- Senior Sergeant Kai'jin <War Effort Recruiter>
						coord = { 30.3, 67.6, ORGRIMMAR },
						races = HORDE_ONLY,
						lvl = 10,
					}),
					-- #if AFTER TBC
					-- They added this War Effort Quest after the TBC Prepatch... long after the event was over. Why though?
					q(10500, {	-- The Horde Needs Your Help! [Silvermoon City]
						qg = 21155,	-- Senior Sergeant Eveningshade <War Effort Recruiter>
						races = HORDE_ONLY,
						isBreadcrumb = true,
						lvl = 10,
					}),
					-- #endif
				},
			}),
			applyclassicphase(PHASE_FIVE_WAR, n(QUESTS, {
				q(8857, {	-- Secrets of the Colossus - Ashi
					provider = { "i", 21534 },	-- Colossus of Ashi's Husk
					cr = 15742,	-- Colossus of Ashi
					lvl = 51,
					groups = {
						i(21528),	-- Colossal Bag of Loot
					},
				}),
				q(8858, {	-- Secrets of the Colossus - Regal
					provider = { "i", 21535 },	-- Colossus of Regal's Husk
					cr = 15741,	-- Colossus of Regal
					lvl = 51,
					groups = {
						i(21528),	-- Colossal Bag of Loot
					},
				}),
				q(8859, {	-- Secrets of the Colossus - Zora
					provider = { "i", 21533 },	-- Colossus of Zora's Husk
					cr = 15740,	-- Colossus of Zora
					lvl = 51,
					groups = {
						i(21528),	-- Colossal Bag of Loot
					},
				}),
			})),
			n(REWARDS, {
				i(21436, {	-- Alliance Commendation Signet
					races = ALLIANCE_ONLY,
				}),
				i(21438, {	-- Horde Commendation Signet
					races = HORDE_ONLY,
				}),
				i(21509, {	-- Ahn'Qiraj War Effort Supplies [Level 10]
					description = [[~L.CONTAINS_A_RANDOM_ASSORTMENT_OF_COMMON_AND_UNCOMMON_DESCRIPTION]],
				}),
				i(21510, {	-- Ahn'Qiraj War Effort Supplies [Level 20]
					description = [[~L.CONTAINS_A_RANDOM_ASSORTMENT_OF_COMMON_UNCOMMON_AND_DESCRIPTION]],
				}),
				i(21511, {	-- Ahn'Qiraj War Effort Supplies [Level 30]
					description = [[~L.CONTAINS_A_RANDOM_ASSORTMENT_OF_COMMON_UNCOMMON_AND_EDBB3_DESCRIPTION]],
				}),
				i(21512, {	-- Ahn'Qiraj War Effort Supplies [Level 40]
					description = [[~L.CONTAINS_A_RANDOM_ASSORTMENT_OF_COMMON_UNCOMMON_AND_EEA9F_DESCRIPTION]],
				}),
				i(21513, {	-- Ahn'Qiraj War Effort Supplies [Level 50]
					description = [[~L.CONTAINS_A_RANDOM_ASSORTMENT_OF_COMMON_UNCOMMON_AND_A5161_DESCRIPTION]],
				}),
			}),
		},
	})
));
