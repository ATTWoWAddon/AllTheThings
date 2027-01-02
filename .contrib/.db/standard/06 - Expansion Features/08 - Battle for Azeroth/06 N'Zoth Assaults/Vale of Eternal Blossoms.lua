-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local SPAWNS_ON_A_PLATFORM_HIGH_UP_IN_THE_DESCRIPTION = createLocalizationString({
	readable = "Spawns on a platform high up in the air.",
	constant = "SPAWNS_ON_A_PLATFORM_HIGH_UP_IN_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Spawns on a platform high up in the air.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "刷新在高空的平台上。",
		-- TODO: tw = "",
	},
});
local THE_FASTEST_WAY_IS_TO_FARM_THEM_INSIDE_FDD37_DESCRIPTION = createLocalizationString({
	readable = "The fastest way is to farm them inside Lesser Vision. To unlock these and the related r...",
	constant = "THE_FASTEST_WAY_IS_TO_FARM_THEM_INSIDE_FDD37_DESCRIPTION",
	export = true,
	text = {
		en = "The fastest way is to farm them inside Lesser Vision. To unlock these and the related recipes, you need to complete the Descending Into Madness quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "最快的方法是在次级幻象中刷它们。要解锁这些内容和相关配方，你需要完成“陷入疯狂”任务。",
		-- TODO: tw = "",
	},
});
local REQUIRES_A_ZAN_TIEN_LASSO_TO_WRANGLE_DESCRIPTION = createLocalizationString({
	readable = "Requires a Zan-Tien Lasso to wrangle!",
	constant = "REQUIRES_A_ZAN_TIEN_LASSO_TO_WRANGLE_DESCRIPTION",
	export = true,
	text = {
		en = "Requires a Zan-Tien Lasso to wrangle!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要赞提恩套索才能捕获！",
		-- TODO: tw = "",
	},
});
local SPAWNS_INSIDE_GUO_LAI_HALLS_ALL_THE_WAY_DESCRIPTION = createLocalizationString({
	readable = "Spawns inside Guo-Lai Halls, all the way to the back (not off to the left or right). Th...",
	constant = "SPAWNS_INSIDE_GUO_LAI_HALLS_ALL_THE_WAY_DESCRIPTION",
	export = true,
	text = {
		en = "Spawns inside Guo-Lai Halls, all the way to the back (not off to the left or right).\n\nThe scale drops from the rare and can be turned in to the Rajani provisioner for the mount.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "刷新在郭莱大厅最深处（不在左右两侧）。\n\n鳞片由该稀有生物掉落，可以交给拉贾尼补给官换取坐骑。",
		-- TODO: tw = "",
	},
});
local THE_LASSO_IS_A_ZONE_DROP_FROM_VARIOUS_DESCRIPTION = createLocalizationString({
	readable = "The lasso is a zone drop from various Mogu mobs.",
	constant = "THE_LASSO_IS_A_ZONE_DROP_FROM_VARIOUS_DESCRIPTION",
	export = true,
	text = {
		en = "The lasso is a zone drop from various Mogu mobs.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "套索是多种魔古怪物的区域掉落。",
		-- TODO: tw = "",
	},
});
local MUST_BE_ON_OR_HAVE_COMPLETED_ONCE_MORE_DESCRIPTION = createLocalizationString({
	readable = "Must be on or have completed Once More Into Kor'vess to get this quest.",
	constant = "MUST_BE_ON_OR_HAVE_COMPLETED_ONCE_MORE_DESCRIPTION",
	export = true,
	text = {
		en = "Must be on or have completed |cFFFFD700Once More Into Kor'vess|r to get this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须正在进行或已完成|cFFFFD700再探库尔维斯|r才能接到此任务。",
		-- TODO: tw = "",
	},
});
local QUEST_ITEM_DROPS_FROM_MANY_RARES_DURING_MANTID_DESCRIPTION = createLocalizationString({
	readable = "Quest item drops from many rares during Mantid Assault.",
	constant = "QUEST_ITEM_DROPS_FROM_MANY_RARES_DURING_MANTID_DESCRIPTION",
	export = true,
	text = {
		en = "Quest item drops from many rares during Mantid Assault.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "任务物品在螳螂妖突袭期间由许多稀有生物掉落。",
		-- TODO: tw = "",
	},
});
local USE_THE_FISHING_POLE_DESCRIPTION = createLocalizationString({
	readable = "Use the fishing pole.",
	constant = "USE_THE_FISHING_POLE_DESCRIPTION",
	export = true,
	text = {
		en = "Use the fishing pole.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用鱼竿。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.BFA, {
	m(NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS, {	-- Vale of Eternal Blossoms
		icon = 3196265,
		timeline = { ADDED_8_3_0 },
		lvl = { 50 },
		maps = {
			1579,	-- Vale of Eternal Blossoms - Pools Of Power - underground area
		},
		crs = {
			163463,	-- Zidormi
		},
		groups = {
			n(WORLD_BOSSES, {
				isRaid = true,
				groups = {
					e(2378, {	-- Grand Empress Shek'zara
						creatureID = 154638,
						questID = 58705,	-- Grand Empress Shek'zara
						coord = { 5.9, 56.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						isRaid = true,
						isWeekly = true,
						groups = {
							i(174243),	-- Guise of the Voracious Prowler
							i(174234),	-- Maniacal Speaker's Cover
							i(174264),	-- Chitinous Conqueror's Legplates
							i(174255),	-- Greaves of Shattered Thoughts
							i(174268),	-- Loop of Abhorrent Celerity
						},
					}),
				},
			}),
			q(56064, {	-- Assault: The Black Empire
				isWorldQuest = true,
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/100% Cleanse N'Zoth's corruption
						providers = {
							{ "n", 158963 },	-- Void Keeper
							{ "n", 153907 },	-- Putrid Ichor
							{ "n", 163705 },	-- Deephive Swarmborn
							{ "n", 153179 },	-- Drowned Adherent
							{ "n", 153956 },	-- Drowned Zealot
							{ "n", 157523 },	-- Eye of the Empire
							{ "n", 163703 },	-- Deephive Soldier
							{ "n", 153348 },	-- Living Infestation
							{ "n", 153910 },	-- Tidal Corruptor
							{ "n", 154451 },	-- Squidtail Screamer
							{ "n", 161342 },	-- Maddening Bile
						},
					}),
					n(QUESTS, sharedData({
						isDaily = true,
					}, {
						-- Dailies
						q(58420, {	-- A Foul Annoyance
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/7 Squidtail Screamer slain
									provider = { "n", 154451 },	-- Squidtail Screamer
									coord = { 81.0, 64.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58468, {	-- A Growing Darkness
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 161405 },	-- Taoshi
							coord = { 66.9, 39.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58471, {	-- Aggressive Notation
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 156003 },	-- Lorewalker Cho
							coord = { 83.7, 27.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								i(174197),	-- Loremaster's Notebook (QI!)
							},
						}),
						q(58470, {	-- Corrupted Curiosities
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 156003 },	-- Lorewalker Cho
							coord = { 83.7, 27.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/3 Artifact of the Black Empire
									provider = { "i", 174744 },	-- Artifact of the Black Empire
								}),
								o(334220, {	-- Black Empire Cache placeholder [Until we find the otherIDs]
									coords = {
										{ 52.7, 39.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57197
										{ 53.9, 41.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57197
										{ 46.4, 33.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57199
										{ 62.6, 57.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57200
										{ 65.9, 59.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57200
										{ 62.0, 51.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57200
										{ 57.3, 41.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57200
										{ 81.3, 33.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57201
										{ 77.1, 63.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57201
										{ 70.2, 53.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57201
										{ 68.7, 58.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57202
										{ 68.3, 62.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57202
										{ 42.4, 68.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57203
										{ 51.2, 63.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57203
										{ 47.9, 71.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57203
									},
									--[[o(, {	-- Black Empire Cache
										questID = 57197,
										isDaily = true,
										coords = {
											{ 52.7, 39.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
											{ 53.9, 41.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										},
									}),
									o(, {	-- Black Empire Cache
										questID = 57199,
										isDaily = true,
										coords = {
											{ 46.4, 33.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
											{ 09.1, 52.8, 1579 },
										},
									}),
									o(, {	-- Black Empire Cache
										questID = 57200,
										isDaily = true,
										coords = {
											{ 62.6, 57.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
											{ 65.9, 59.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
											{ 62.0, 51.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										},
									}),
									o(, {	-- Black Empire Cache
										questID = 57201,
										isDaily = true,
										coords = {
											{ 81.3, 33.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
											{ 77.1, 63.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
											{ 70.2, 53.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										},
									}),
									o(, {	-- Black Empire Cache
										questID = 57202,
										isDaily = true,
										coords = {
											{ 68.7, 58.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
											{ 68.3, 62.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										},
									}),
									o(, {	-- Black Empire Cache
										questID = 57203,
										isDaily = true,
										coords = {
											{ 42.4, 68.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
											{ 51.2, 63.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
											{ 47.9, 71.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										},
									}),]]
								}),
							},
						}),
						q(58465, {	-- Corruption Manifest
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 161404 },	-- Taran Zhu
							coord = { 66.3, 40.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/8 Putrid Ichor slain
									provider = { "n", 153907 },	-- Putrid Ichor
									coord = { 46.8, 56.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58464, {	-- Deephive Decimation
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 161405 },	-- Taoshi
							coord = { 67.0, 40.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/10 Deephive mantid slain
									providers = {
										{ "n", 153905 },	-- Deephive Chosen
										{ "n", 163704 },	-- Deephive Voidsinger
										{ "n", 163703 },	-- Deephive Soldier
										{ "n", 163705 },	-- Deephive Swarmborn
									},
									coords = {
										{ 41.0, 66.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 68.4, 59.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 70.0, 58.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 69.4, 63.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
									},
								}),
							},
						}),
						q(58422, {	-- Mark of the Conquerors
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58460, {	-- Marshals of Madness
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/6 Faceless minions slain
									providers = {
										{ "n", 153903 },	-- Faceless Conqueror
										{ "n", 153904 },	-- Faceless Tormentor
										{ "n", 154329 },	-- Depthsborn Binder
									},
									coords = {
										{ 54.0, 42.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 80.8, 34.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 78.8, 54.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
									},
								}),
							},
						}),
						q(58595, {	-- Pillars of Oblivion
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58467, {	-- Prisoners of Mind and Body
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 161404 },	-- Taran Zhu <Lord of the Shado-Pan>
							coord = { 66.4, 40.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/6 Captive pandaren freed
									provider = { "o", 341357 },	-- Torment Cell
									coord = { 52.1, 42.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58463, {	-- Spawns of Madness
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 161404 },	-- Taran Zhu
							coord = { 66.3, 40.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/10 Fleshbeast slain
									providers = {
										{ "n", 153348 },	-- Living Infestation
										{ "n", 153906 },	-- Living Infestation
										{ "n", 157267 },	-- Escaped Mutation
									},
									coords = {
										{ 41.0, 66.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 43.6, 41.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 45.0, 45.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
									},
								}),
							},
						}),
						q(58469, {	-- Tears in the Vale
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154261 },	-- Chi-Ji
							coord = { 83.8, 49.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/3 Void Tears closed
									provider = { "n", 158963 },	-- Void Keeper
									coord = { 68.0, 43.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58423, {	-- The Strongest Among Them
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58466, {	-- Torment From Beyond
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 161404 },	-- Taran Zhu
							coord = { 66.3, 40.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/6 Ancient Pandaren Spirit released
									provider = { "n", 153341 },	-- Ancient Pandaren Spirit
									coord = { 49.6, 65.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58461, {	-- Tomes of Ancient Madness
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 156003 },	-- Lorewalker Cho
							coord = { 83.7, 27.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/8 Tome of Ancient Madness
									provider = { "i", 174196 },	-- Tome of Ancient Madness
									crs = {
										153179,	-- Drowned Adherent
										153910,	-- Tidal Corruptor
										153956,	-- Drowned Zealot
										154332,	-- Voidtender Malketh
										154447,	-- Brother Meller
										154559,	-- Deeplord Zrihj
										157176,	-- The Forgotten
									},
								}),
							},
						}),
						q(58462, {	-- Windows to the Soul
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154261 },	-- Chi-Ji
							coord = { 83.8, 48.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/6 Eye of the Empire slain
									provider = { "n", 153908 },	-- Eye of the Empire
									coord = { 51.8, 67.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
					})),
					n(RARES, sharedData({
						isDaily = true,
					}, {
						n(154447, {	-- Brother Meller
							questID = 56237,
							coord = { 57.1, 41.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(154467, {	-- Chief Mek-mek
							questID = 56255,
							coord = { 81.2, 64.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(154559, {	-- Deeplord Zrihj
							questID = 56323,
							coord = { 66.6, 68.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(157267, {	-- Escaped Mutation
							questID = 57343,
							coords = {
								{ 44.8, 38.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 45.4, 43.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 43.7, 45.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							},
						}),
						n(157266, {	-- Kilxl the Gaping Maw
							questID = 57341,
							coords = {
								{ 48.7, 59.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 45.2, 58.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 42.5, 64.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 45.1, 70.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 49.0, 69.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							},
						}),
						n(154106, {	-- Quid
							questID = 56094,
							coord = { 90.2, 46.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(154490, {	-- Rijz'x the Devourer
							questID = 56302,
							coord = { 64.2, 51.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(157176, {	-- The Forgotten
							description = SPAWNS_ON_A_PLATFORM_HIGH_UP_IN_THE_DESCRIPTION,
							questID = 57342,
							coord = { 52.0, 41.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								i(174473),	-- K'uddly (PET!)
							},
						}),
						n(154394, {	-- Veskan the Fallen
							questID = 56213,
							coord = { 86.7, 41.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(154332, {	-- Voidtender Malketh
							questID = 56183,
							coord = { 66.7, 28.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(154495, {	-- Will of N'Zoth
							questID = 56303,
							coord = { 52.9, 62.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								i(175141),	-- All-Seeing Left Eye
								i(174474),	-- Corrupted Tentacle (PET!)
							},
						}),
						n(154087, {	-- Zror'um the Infinite
							questID = 56084,
							coord = { 70.9, 40.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
					})),
					n(WORLD_QUESTS, sharedData({
						isWorldQuest = true,
					}, {
						q(56076, {	-- Abyssal Ritual
							coord = { 74.2, 40.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Depths Monstrosity slain
									provider = { "n", 153171 },	-- Depths Monstrosity
									coord = { 74.4, 39.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(56163, {	-- Bound Guardian
							coord = { 60.5, 43.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Depthsborn Binder slain
									provider = { "n", 154200 },	-- Depthsborn Binder
									coord = { 61.4, 43.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
								objective(2, {	-- 0/1 Pristine Droplet slain
									provider = { "n", 154187 },	-- Pristine Droplet
									coord = { 60.4, 43.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(56180, {	-- Bound Guardian
							coord = { 79.6, 54.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Depthsborn Binder slain
									providers = {
										{ "n", 154329 },	-- Depthsborn Binder
										{ "n", 154559 },	-- Deeplord Zrihj
										{ "n", 154328 },	-- Pristine Droplet
									},
									coords = {
										{ 78.8, 54.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 66.8, 68.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 79.6, 54.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
									},
								}),
							},
						}),
						q(58442, {	-- Consuming Maw
							coord = { 81.4, 49.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58438, {	-- Consuming Maw
							coord = { 46.4, 57.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58439, {	-- Consuming Maw
							coord = { 41.3, 45.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57146, {	-- Corruption Tear
							coord = { 74.2, 40.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Corruption Tear slain
									provider = { "n", 156472 },	-- Corruption Tear
								}),
							},
						}),
						q(56099, {	-- Font of Corruption
							coord = { 60.4, 67.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Font of Corruption slain
									provider = { "n", 154118 },	-- Font of Corruption
								}),
							},
						}),
						q(57379, {	-- Infested Jade Statue
							coord = { 76.4, 51.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Twitching Eye slain
									provider = { "n", 157532 },	-- Twitching Eye
								}),
							},
						}),
						q(56090, {	-- Protecting the Stout
							coord = { 42.4, 67.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Vshj'ix the Seeker slain
									provider = { "n", 154104 },	-- Vshj'ix the Seeker
									coord = { 41.0, 66.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57375, {	-- Pulsating Mound
							coord = { 69.2, 21.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Living Growth slain
									provider = { "n", 157529 },	-- Living Growth
									coord = { 69.0, 21.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(56177, {	-- Void Conduit
							coords = {
								{ 56.7, 59.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 79.3, 33.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							}
							-- TODO: note: looks like this questID can appear in multiple places. Possible for the other versions to do the same?
						}),
						q(56074, {	-- Void Conduit
							coord = { 49.3, 66.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(56178, {	-- Void Conduit
							-- TODO: coord?
						}),
					})),
					n(ZONE_DROPS, {
						i(172494),	-- Baruk Idol
						i(173937),	-- Severed Oculus
						i(174041, {	-- Eyeball Jelly
							cost = { { "i", 173937, 1 } },	-- 1x Severed Oculus
						}),
						i(170553, {	-- Void Focus Splinter
							description = THE_FASTEST_WAY_IS_TO_FARM_THEM_INSIDE_FDD37_DESCRIPTION,
						}),
						-- #IF BEFORE TWW
						i(174768, {	-- Cursed Relic
							cost = { { "i", 174758, 6 } },	-- 6x Voidwarped Relic Fragment
						}),
						i(174758),	-- Voidwarped Relic Fragment
						-- #ENDIF
					}),
					i(173372, {	-- Cache of the Black Empire
						i(173375),	-- Rajani Insignia [BOP]
						i(173374),	-- Rajani Insignia [BOA]
					}),
				},
			}),
			q(57008, {	-- Assault: The Warring Clans
				isWorldQuest = true,
				isWeekly = true,
				groups = {
					objective(1, {	-- 0/100% Push back the mogu forces
						providers = {
							{ "n", 155950 },	-- Anima Globule
							{ "n", 156675 },	-- Zan-Tien Scout
							{ "n", 156708 },	-- Zan-tien Quilen
							{ "n", 153106 },	-- Dokani Bloodshaper
							{ "n", 155959 },	-- Deathbound Servant
							{ "n", 156046 },	-- Zan-tien Quilen
							{ "n", 163411 },	-- Zan-Tien Raider
							{ "n", 153094 },	-- Zan-Tien Raider
							{ "n", 153107 },	-- Dokani Shadewalker
							{ "n", 156043 },	-- Zan-Tien Raider
							{ "n", 156535 },	-- Enslaved Clearscale
							{ "n", 163422 },	-- Zan-tien Quilen
						},
					}),
					n(QUESTS, {
						-- Assault questline
						q(57067, {	-- Mogu at the Gates	-- showed up when the Warring Clans assault was up. is there a pre-req?
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57068, {	-- Kite Surveillance
							sourceQuest = 57067,	-- Mogu at the Gates
							provider = { "n", 156297 },	-- Chen Stormstout
							coords = {
								{ 43.9, 4.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 55.5, 91.1, KUN_LAI_SUMMIT },
							},
							groups = {
								objective(1, {	-- 0/1 Chen's Kite mounted
									provider = { "n", 156354 },	-- Chen's Kite
									coord = { 55.6, 91.2, KUN_LAI_SUMMIT },
								}),
							},
						}),
					}),
					-- Dailies
					n(QUESTS, sharedData({
						isDaily = true,
					}, {
						q(57718, {	-- Bound in Stone
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 158673 },	-- Kun Autumnlight
							coord = { 38.4, 75.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/5 Petrified Warrior freed
									provider = { "n", 156153 },	-- Petrified Warrior
									coord = { 29.0, 39.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
								i(170497),	-- Stoneshaper Rod
							},
						}),
						q(58485, {	-- Built to Fall
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/6 Mogu Statues destroyed
									provider = { "n", 156335 },	-- Mogu Statue
								}),
							},
						}),
						q(58476, {	-- Bringing the Thunder
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 158674 },	-- Anji Autumnlight
							coord = { 38.4, 75.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/12 Zan-Tien mogu slain
									providers = {
										{ "n", 153094 },	-- Zan-Tien Raider
										{ "n", 157156 },	-- Torsheg <Zan-Tien Warlord>
										{ "n", 157345 },	-- Zan-Tien Subjugator
										{ "n", 153095 },	-- Zan-Tien Caller
										{ "n", 157160 },	-- Houndlord Ren
										{ "n", 157443 },	-- Xiln the Mountain
										{ "n", 163411 },	-- Zan-Tien Raider
									},
								}),
							},
						}),
						q(57720, {	-- Champions of the Mogu
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58741, {	-- Cutting Stone
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154677 },	-- Forgemaster Han <Repairs>
							coord = { 43.8, 71.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/10 Mogu Armament
									providers = {
										{ "i", 174747 },	-- Mogu Armament
										{ "o", 341805 },	-- Mogu Weapon
										{ "o", 341804 },	-- Mogu Weapon
										{ "o", 341803 },	-- Mogu Weapon
									},
									coords = {
										{ 8.4, 36.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 10.4, 41.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 10.5, 28.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 10.9, 36.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 14.9, 32.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 16.0, 42.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 18.0, 37.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 18.9, 43.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 20.6, 28.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 22.8, 39.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
									},
								}),
							},
						}),
						q(58479, {	-- Lightning Crashes
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/6 Lightning Rod destroyed
									provider = { "o", 332584 },	-- Lightning Rod
									coord = { 46.9, 56.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58478, {	-- No Stone Unbroken
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/10 Baruk mogu slain
									providers = {
										{ "n", 153099 },	-- Baruk Protector
										{ "n", 155957 },	-- Baruk Stoneshaper
										{ "n", 157171 },	-- Heixi the Stonelord
									},
									coords = {
										{ 20.2, 18.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 28.8, 39.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 28.4, 40.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
									},
								}),
							},
						}),
						q(58487, {	-- Plunder the Plunderers
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 161405 },	-- Taoshi
							coord = { 37.7, 79.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								o(211807, {	-- Mogu Plunder placeholder
									coords = {	-- Treasure chests
										{ 17.7, 12.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57206	250 coals
										{ 20.5, 14.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57206	250 coals
										{ 30.3, 37.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57208
										{ 25.3, 27.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57208
										{ 20.3, 18.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57209
										{ 21.3, 13.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57209
										{ 15.5, 64.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57211
										{ 51.1, 63.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57212
										{ 38.4, 70.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57213
										{ 33.3, 69.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },	-- 57213
									},
								}),
							},
						}),
						q(58481, {	-- Rituals of Blood
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 158673 },	-- Kun Autumnlight
							coord = { 38.4, 75.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/6 Blood Fonts destroyed
									provider = { "n", 156079 },	-- Blood Font
									coord = { 51.0, 63.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57721, {	-- Spoils of War
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154677 },	-- Forgemaster Han
							coord = { 43.9, 71.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/12 Salvaged Mogu Armor
									providers = {
										{ "i", 172463 },	-- Salvaged Mogu Armor
										{ "o", 339731 },	-- Spirit Reliquary
									},
									coord = { 23.2, 37.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58740, {	-- Subjugated Serpents
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 158674 },	-- Anji Autumnlight
							coord = { 38.4, 75.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/4 Onyx Warserpent slain
									provider = { "n", 153208 },	-- Onyx Warserpent
									coord = { 14.8, 27.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58477, {	-- Through Blood and Dirt and Bone
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								i(174210),	-- Anima Globule (QI!)
							},
						}),
					})),
					-- Common Items
					n(RARES, {
						n(COMMON_BOSS_DROPS, {
							crs = {
								157466,	-- Anh-De the Loyal
								157183,	-- Coagulated Anima
								157287,	-- Dokani Obliterator
								157153,	-- Ha-Li
								157171,	-- Heixi the Stonelord
								157160,	-- Houndlord Ren
								160968,	-- Jade Colossus
								157290,	-- Jade Watcher
								157162,	-- Rei Lun
								156083,	-- Sanguifang
								157291,	-- Spymaster Hul'ach
								157279,	-- Stormhowl
								154600,	-- Teng the Awakened
								157468,	-- Tisiphon
								157443,	-- Xiln the Mountain
							},
							groups = {
								i(174225),	-- Bulwark of the Traitorous Disciple
								i(174221),	-- Cleaver of the Fractured Dynasty
								i(174229),	-- Lantern of the Damned
							},
						}),
					}),
					n(RARES, sharedData({
						isDaily = true,
					}, {
						n(157466, {	-- Anh-De the Loyal
							questID = 57363,
							coord = { 33.7, 68.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							isDaily = true,
							groups = {
								i(174840),	-- Xinlao (MOUNT!)
							},
						}),
						n(157183, {	-- Coagulated Anima
							questID = 58296,
							coord = { 16.8, 66.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(157287, {	-- Dokani Obliterator
							questID = 57349,
							coord = { 39.2, 59.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(157153, {	-- Ha-Li
							questID = 57344,
							coords = {
								{ 35.6, 34.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 30.6, 37.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 32.4, 44.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							},
							groups = {
								i(173887),	-- Clutch of Ha-Li (MOUNT!)
							},
						}),
						n(157171, {	-- Heixi the Stonelord
							questID = 57347,
							coord = { 28.3, 40.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(157160, {	-- Houndlord Ren
							questID = 57345,
							coord = { 13.1, 25.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							-- TODO:  determine patrol path
							groups = {
								i(174841),	-- Ren's Stalwart Hound (MOUNT!)
							},
						}),
						n(160968, {	-- Jade Colossus
							questID = 58295,
							coord = { 17.2, 11.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(157290, {	-- Jade Watcher
							questID = 57350,
							coord = { 26.7, 10.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(163042, {	-- Ivory Cloud Serpent
							coord = { 29.0, 53.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							description = REQUIRES_A_ZAN_TIEN_LASSO_TO_WRANGLE_DESCRIPTION,
							cost = { { "i", 174927, 1 } },	-- 1x Zan-Tien Lasso
							groups = {
								i(174752),	-- Ivory Cloud Serpent (MOUNT!)
							},
						}),
						n(157162, {	-- Rei Lun
							description = SPAWNS_INSIDE_GUO_LAI_HALLS_ALL_THE_WAY_DESCRIPTION,
							questID = 57346,
							coord = { 21.9, 12.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								i(174230),	-- Pristine Cloud Serpent Scale
							},
						}),
						n(156083, {	-- Sanguifang
							questID = 56954,
							coord = { 46.4, 57.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								i(174071),	-- Sanguifang's Pulsating Canine
							},
						}),
						n(157291, {	-- Spymaster Hul'ach
							questID = 57351,
							coord = { 17.9, 37.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(157279, {	-- Stormhowl
							questID = 57348,
							coords = {
								{ 23.0, 76.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 25.5, 75.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 27.1, 71.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							},
						}),
						n(155958, {	-- Tashara
							questID = 58507,
							coord = { 31.0, 22.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							isDaily = true,
							groups = {
								i(174873),	-- Trans-mogu-rifier (TOY!)
							},
						}),
						n(154600, {	-- Teng the Awakened
							questID = 56332,
							coord = { 47.5, 63.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(157443, {	-- Xiln the Mountain
							questID = 57358,
							coord = { 53.8, 48.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
					})),
					n(WORLD_QUESTS, sharedData({
						isWorldQuest = true,
					}, {
						q(58367, {	-- Baruk Demolisher
							coord = { 22.5, 36.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Baruk Demolisher slain
									provider = { "n", 161070 },	-- Baruk Demolisher
									coord = { 22.4, 36.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57087, {	-- Baruk Obliterator
							coord = { 31.3, 28.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57272, {	-- Bloodbound Effigy
							coord = { 19.2, 72.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57339, {	-- Construction Ritual
							coord = { 25.2, 17.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Tiger Statue slain
									provider = { "n", 157389 },	-- Tiger Statue
								}),
							},
						}),
						q(57158, {	-- Electric Empowerment
							coord = { 15.0, 23.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Menek the Infused slain
									provider = { "n", 156549 },	-- Menek the Infused
									coord = { 14.6, 23.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58370, {	-- Empowered Demolisher
							coord = { 26.7, 16.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Baruk Demolisher slain
									provider = { "n", 161089 },	-- Baruk Demolisher
									coord = { 26.4, 16.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57171, {	-- Goldbough Guardian
							coord = { 20.4, 12.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58334, {	-- Mistfall In Flames
							coord = { 33.5, 71.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57299, {	-- Mysterious Sarcophagus
							coord = { 50.0, 63.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Screaming Soul slain
									provider = { "n", 157298 },	-- Screaming Soul
									coord = { 50.2, 64.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57323, {	-- Serpent Binding
							coord = { 24.7, 47.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Haofeng slain
									provider = { "n", 157341 },	-- Haofeng
									coord = { 24.6, 47.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57256, {	-- Stormchosen Arena
							coord = { 17.0, 45.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57049, {	-- Vault of Souls
							objective(1, {	-- 0/1 Guardian of the Vault slain
								provider = { "n", 156271 },	-- Guardian of the Vault
								coord = { 19.6, 7.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							}),
							-- coord?
						}),
						q(57023, {	-- Weighted Mogu Artifact
							-- coord?
						}),
						q(57101, {	-- Zan-Tien Serpent Cage
							coord = { 47.7, 21.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
					})),
					n(ZONE_DROPS, {
						i(172495),	-- Anima Orb
						i(174767, {	-- Mogu Relic
							cost = { { "i", 174759, 6 } },	-- 6x Mogu Relic Fragment
						}),
						i(174759),	-- Mogu Relic Fragment
						i(170497),	-- Stoneshaper Rod
						i(174927, {	-- Zan-Tien Lasso
							description = THE_LASSO_IS_A_ZONE_DROP_FROM_VARIOUS_DESCRIPTION,
							crs = {
								153095,	-- Zan-Tien Caller
								153094,	-- Zan-Tien Raider
								156675,	-- Zan-Tien Scout
								157345,	-- Zan-Tien Subjugator
							},
						}),
					}),
					i(174958),	-- Cache of the Fallen Mogu
				},
			}),
			q(57728, {	-- Assault: The Endless Swarm
				isWorldQuest = true,
				isWeekly = true,
				groups = {
					n(QUESTS, {
						-- Assault questline
						q(56617, {	-- A Unified Swarm
							sourceQuest = 56616,	-- Old Faces, New Problems
							qg = 155582,	-- Taoshi
							coord = { 45.3, 16.4, DREAD_WASTES },
							groups = {
								objective(1, {	-- 0/5 Corrupted Amber Destroyed
									provider = { "o", 330624 },	-- Corrupted Amber
								}),
							},
						}),
						q(56580, {	-- Amber Secrets
							sourceQuests = {
								56577,	-- Crippling the Hive
								56575,	-- Once More Into Kor'vess
							},
							qg = 155582,	-- Taoshi
							coord = { 45.3, 16.4, DREAD_WASTES },
							groups = {
								objective(1, {	-- 0/8 Corrupted Amber Chunk
									provider = { "i", 169866 },	-- Corrupted Amber Chunk
									crs = {
										155542,	-- Zara'thik Ambersinger
										155544,	-- Zara'thik Rootguard
										155545,	-- Zara'thik Havoc
									},
								}),
							},
						}),
						q(56577, {	-- Crippling the Hive
							description = MUST_BE_ON_OR_HAVE_COMPLETED_ONCE_MORE_DESCRIPTION,
							sourceQuest = 56574,	-- Reflections in Amber
							qg = 155562,	-- Shado-Pan Master (Taoshi follower)
							coord = { 44.8, 19.1, DREAD_WASTES },
							groups = {
								objective(1, {	-- 0/12 Kor'thik mantid slain
									providers = {
										{ "n", 155554 },	-- Kor'thik Wingguard
										{ "n", 155555 },	-- Kor'thik Deepblade
										{ "n", 155556 },	-- Kor'thik Saptender
									},
									coord = { 44.6, 19.0, DREAD_WASTES },
								}),
							},
						}),
						q(56645, {	-- Heart of the Swarm
							sourceQuest = 56617,	-- A Unified Swarm
							qg = 155707,	-- Taoshi
							coord = { 53.2, 39.5, DREAD_WASTES },
							groups = {
								objective(1, {	-- 0/1 Ride the Shado-Pan Kite
									provider = { "n", 155494 },	-- Shado-Pan Kite
									coord = { 53.2, 39.4, DREAD_WASTES },
								}),
							},
						}),
						q(56575, {	-- Once More Into Kor'vess
							sourceQuest = 56574,	-- Reflections in Amber
							provider = { "n", 155487 },	-- Taoshi
							coord = { 13.9, 77.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Amber Taps investigated
									provider = { "n", 155456 },	-- Amber Taps
								}),
								objective(2, {	-- 0/1 Mark of the Empress investigated
									provider = { "n", 155458 },	-- Mark of the Empress
								}),
								objective(3, {	-- 0/1 Heartroot of Kypari Kor investigated
									provider = { "n", 155459 },	-- Heartwood of Kypari Kor
								}),
							},
						}),
						q(56616, {	-- Old Faces, New Problems
							sourceQuests = {
								56580,	-- Amber Secrets
								56578,	-- Rotten at the Roots
							},
							qg = 155582,	-- Taoshi
							coord = { 45.3, 16.4, DREAD_WASTES },
							groups = {
								objective(1, {	-- 0/1 Watcher Vl'thax slain
									provider = { "n", 155471 },	-- Watcher Vl'thax
									coord = { 47.8, 17.0, DREAD_WASTES },
								}),
							},
						}),
						q(56574, {	-- Reflections in Amber
							description = QUEST_ITEM_DROPS_FROM_MANY_RARES_DURING_MANTID_DESCRIPTION,
							qs = 169888,	-- Ooze-covered Amber (QS!)
							crs = {
								160825,	-- Amber-Shaper Esh'ri
								160872,	-- Destroyer Krox'tazar
								160874,	-- Drone Keeper Ak'thet
								160810,	-- Harbinger Il'koxik
								160868,	-- Harrier Nir'verash
								160826,	-- Hive-Guard Naz'ruzek
								160930,	-- Infused Amber Ooze
								160867,	-- Kzit'kovok
								160922,	-- Needler Zhesalla
							},
						}),
						q(56578, {	-- Rotten at the Roots
							sourceQuests = {
								56577,	-- Crippling the Hive
								56575,	-- Once More Into Kor'vess
							},
							qg = 155562,	-- Shadow-Pan Master (Taoshi follower)
							coord = { 43.1, 13.0, DREAD_WASTES },	-- can really be picked up anywhere
							groups = {
								objective(1, {	-- 0/1 Shal'xik the Nameless slain
									provider = { "n", 155551 },	-- Shal'xik the Nameless
									coord = { 45.4, 14.8, DREAD_WASTES },
								}),
								objective(2, {	-- 0/1 Binder Zz'jalix slain
									provider = { "n", 155547 },	-- Binder Zz'jalix
									coord = { 45.2, 18.8, DREAD_WASTES },
								}),
								objective(3, {	-- 0/1 Ri'lij the Dreamer slain
									provider = { "n", 155550 },	-- Ri'lij the Dreamer
									coord = { 42.6, 14.8, DREAD_WASTES },
								}),
								objective(4, {	-- 0/1 Caller Vzj'ax slain
									provider = { "n", 155548 },	-- Caller Vzj'ax
									coord = { 42.6, 18.6, DREAD_WASTES },
								}),
							},
						}),
						q(56647, {	-- The Mantid Threat
							sourceQuest = 56645,	-- Heart of the Swarm
							provider = { "n", 155487 },	-- Taoshi
							coords = {
								{ 12.2, 95.3, DREAD_WASTES },
								{ 11.8, 93.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							},
							lvl = 120,
						}),
					}),
					-- Dailies
					n(QUESTS, sharedData({
						isDaily = true,
					}, {
						q(58760, {	-- Blades of Amber
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154677 },	-- Forgemaster Han <Repairs>
							coord = { 43.8, 71.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/12 Amber Blade
									provider = { "i", 174762 },	-- Amber Blade
								}),
							},
						}),
						q(58754, {	-- Champions of the Swarm
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58761, {	-- Crushed Underfoot
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/10 Vil'thik Larva squashed
									provider = { "o", 334940 },	-- Vil'thik Larva
									coord = { 18.6, 67.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58756, {	-- Dread Menders
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 161405 },	-- Taoshi
							coord = { 37.2, 79.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/6 Mantid ambercasters slain
									providers = {
										{ "n", 153255 },	-- Vil'thik Amber-Mender
										{ "n", 157757 },	-- Vil'thik Amber-Shaper
										{ "n", 160825 },	-- Amber-Shaper Esh'ri
										{ "n", 162887 },	-- Zara'thik Depthspeaker
										{ "n", 153273 },	-- Zara'thik Depthspeaker
										{ "n", 157942 },	-- Klaxxi Wakener
										{ "n", 161371 },	-- Zara'thik Ambershaper
										{ "n", 163379 },	-- Zara'thik Depthspeaker
										{ "n", 157724 },	-- Vil'thik Amber-Mender
										{ "n", 157984 },	-- Vil'thik Amber-Mender
									},
								}),
							},
						}),
						q(58763, {	-- Halting Production
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 161405 },	-- Taoshi
							coord = { 67.0, 40.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58758, {	-- Rampaging Destroyers
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 158674 },	-- Anji Autumnlight
							coord = { 38.4, 75.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/4 Kunchong Destroyer slain
									providers = {
										{ "n", 153278 },	-- Kunchong Destroyer
										{ "n", 160872 },	-- Destroyer Krox'tazar
										{ "n", 161672 },	-- Kri'vin
									},
									coords = {
										{ 31.2, 60.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 15.0, 37.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 13.6, 56.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
									},
								}),
							},
						}),
						q(58765, {	-- Siege Breaker
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 158674 },	-- Anji Autumnlight
							coord = { 38.4, 75.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58764, {	-- Standards of the Swarm
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 158674 },	-- Anji Autumnlight
							coord = { 38.4, 75.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(58755, {	-- Stashed Supplies
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 158673 },	-- Kun Autumnlight
							coord = { 38.4, 75.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/3 Golden Lotus Supplies
									providers = {
										{ "i", 174763 },	-- Golden Lotus Supplies
										{ "o", 341469 },	-- Ambered Coffer
										{ "o", 339465 },	-- Ambered Cache
										{ "o", 339464 },	-- Ambered Cache
										{ "o", 339468 },	-- Ambered Cache
										{ "o", 339467 },	-- Ambered Cache
										{ "o", 339466 },	-- Ambered Cache
									},
									coords = {
										{ 21.4, 62.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 15.9, 19.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 17.4, 26.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 19.0, 13.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 21.0, 14.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 21.8, 23.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 21.9, 28.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 25.4, 28.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 26.4, 11.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 27.0, 18.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
									},
								}),
							},
						}),
						q(58762, {	-- Taken by the Swarm
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 158673 },	-- Kun Autumnlight
							coord = { 38.4, 75.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/6 Golden Lotus prisoner freed
									provider = { "o", 341470 },	-- Hardened Amber Cage
									coord = { 17.5, 68.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58757, {	-- Testing the Untested
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 154444 },	-- Stormspeaker Qian
							coord = { 44.7, 73.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/12 Vil'thik Swarmborn slain
									provider = { "n", 157808 },	-- Vil'thik Swarmborn
									coord = { 6.4, 43.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(58759, {	-- The Empress' Guard
							sourceQuest = 56771,	-- Time-Lost Warriors
							provider = { "n", 161405 },	-- Taoshi
							coord = { 37.2, 79.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/8 Zara'thik mantid slain
									providers = {
										{ "n", 157792 },	-- Zara'thik Hive-Guard
										{ "n", 158052 },	-- Zara'thik Skirmisher
										{ "n", 161371 },	-- Zara'thik Ambershaper
										{ "n", 162884 },	-- Zara'thik Skirmisher
										{ "n", 162886 },	-- Zara'thik Hive-Guard
										{ "n", 157793 },	-- Zara'thik Soldier
										{ "n", 161370 },	-- Zara'thik Swarmguard
										{ "n", 162885 },	-- Zara'thik Soldier
									},
								}),
							},
						}),
					})),
					-- Common Items dropped by any rare
					n(RARES, {
						n(COMMON_BOSS_DROPS, {
							crs = {
								160825,	-- Amber-Shaper Esh'ri
								160878,	-- Buh'gzaki the Blasphemous
								160893,	-- Captain Vor'lek
								160872,	-- Destroyer Krox'tazar
								160874,	-- Drone Keeper Ak'thet
								160876,	-- Enraged Amber Elemental
								160810,	-- Harbinger Il'koxik
								160868,	-- Harrier Nir'verash
								160826,	-- Hive-Guard Naz'ruzek
								160930,	-- Infused Amber Ooze
								160920,	-- Kal'tik the Blight
								160867,	-- Kzit'kovok
								160922,	-- Needler Zhesalla
								160906,	-- Skiver
							},
							groups = {
								i(174220),	-- Ambered Greatstaff
								i(174223),	-- Ooze-Imbued Rifle
								i(174226)	-- Paragon's Will
							},
						}),
					}),
					n(RARES, sharedData({
						isDaily = true,
					}, {
						n(160825, {	-- Amber-Shaper Esh'ri
							questID = 58300,
							coord = { 20.0, 74.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160878, {	-- Buh'gzaki the Blasphemous
							questID = 58307,
							coord = { 6.5, 70.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160893, {	-- Captain Vor'lek
							questID = 58308,
							coord = { 04.0, 60.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160872, {	-- Destroyer Krox'tazar
							questID = 58304,
							coord = { 26.7, 66.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160874, {	-- Drone Keeper Ak'thet
							questID = 58305,
							coord = { 10.7, 41.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160876, {	-- Enraged Amber Elemental
							questID = 58306,
							coord = { 10.6, 40.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160810, {	-- Harbinger Il'koxik
							questID = 58299,
							coord = { 28.9, 52.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160868, {	-- Harrier Nir'verash
							questID = 58303,
							coord = { 12.8, 51.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160826, {	-- Hive-Guard Naz'ruzek
							questID = 58301,
							coord = { 21.1, 62.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160930, {	-- Infused Amber Ooze
							questID = 58312,
							coord = { 18.5, 66.5, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160920, {	-- Kal'tik the Blight
							questID = 58310,
							coord = { 18.2, 09.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160867, {	-- Kzit'kovok
							questID = 58302,
							coords = {
								{ 24.3, 36.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 24.3, 41.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 27.1, 41.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 27.4, 37.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								{ 25.9, 35.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							},
						}),
						n(160922, {	-- Needler Zhesalla
							questID = 58311,
							coord = { 14.7, 37.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						n(160906, {	-- Skiver
							questID = 58309,
							coord = { 25.4, 45.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
					})),
					n(WORLD_QUESTS, sharedData({
						isWorldQuest = true,
					}, {
						q(57445, {	-- Chin's Noodle Cart
							coord = { 29.14, 60.89, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Vil'thik Quickblade slain
									providers = {
										{ "n", 157617 },	-- Vil'thik Quickblade
										{ "n", 157621 },	-- Vil'thik Ambersinger
									},
									coords = {
										{ 29.2, 60.6, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
										{ 29.4, 60.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
									},
								}),
							},
						}),
						q(57085, {	-- Empowered War Wagon
							coord = { 11.0, 64.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Shadow-Pan Munitions slain
									provider = { "n", 156300 },	-- Shadow-Pan Munitions
								}),
								objective(2, {	-- 0/1 Empowered War Wagon slain
									provider = { "n", 156289 },	-- Empowered War Wagon
									coord = { 10.6, 64.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57521, {	-- Empowered War Wagon
							coord = { 09.0, 27.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Shadow-Pan Munitions slain
									provider = { "n", 156300 },	-- Shadow-Pan Munitions
								}),
								objective(2, {	-- 0/1 Empowered War Wagon slain
									provider = { "n", 158037 },	-- Empowered War Wagon
									coord = { 9.0, 26.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57540, {	-- Kunchong Incubator
							coord = { 18.58, 65.75, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57089, {	-- Mantid Hatchery
							coord = { 06.0, 71.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57558, {	-- Mantid Hatchery
							coord = { 6.49, 42.25, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57384, {	-- Mending Monstrosity
							coord = { 19.0, 72.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Mending Amber slain
									provider = { "n", 157552 },	-- Mending Amber
								}),
								objective(2, {	-- 0/1 Hovok slain
									provider = { "n", 153241 },	-- Hovok
									coord = { 19.4, 72.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57404, {	-- Ravager Hive
							coord = { 27.0, 47.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57484, {	-- Ritual of Wakening
							coord = { 16.9, 45.7, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Klaxxi Wakener slain
									provider = { "n", 157942 },	-- Klaxxi Wakener
									coord = { 17.4, 45.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
								objective(2, {	-- 0/1 Unearthed Paragon slain
									provider = { "n", 157934 },	-- Unearthed Paragon
									coord = { 16.8, 46.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57542, {	-- Swarm Caller
							coord = { 31.1, 61.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Swarm Caller slain
									provider = { "n", 158114 },	-- Swarm Caller
									coord = { 31.0, 61.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57517, {	-- Swarm Caller
							coord = { 25.7, 36.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Swarm Caller slain
									provider = { "n", 158033 },	-- Swarm Caller
									coord = { 25.6, 36.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57519, {	-- Swarm Caller
							coord = { 27.0, 17.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Swarm Caller slain
									provider = { "n", 158036 },	-- Swarm Caller
									coord = { 27.0, 17.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57453, {	-- Swarm Caller
							coord = { 14.0, 33.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Swarm Caller slain
									provider = { "n", 157718 },	-- Swarm Caller
									coord = { 14.2, 33.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
						q(57476, {	-- Vil'thik Feeding Grounds
							coord = { 11.3, 40.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						}),
						q(57508, {	-- Zara'thik War Banner
							coord = { 11.0, 48.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							groups = {
								objective(1, {	-- 0/1 Commander I'juk slain
									provider = { "n", 157985 },	-- Commander I'juk
									coord = { 10.8, 48.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
								}),
							},
						}),
					})),
					n(ZONE_DROPS, {
						i(174766, {	-- Mantid Relic
							cost = { { "i", 174760, 6 } },	-- 6x Mantid Relic Fragment
						}),
						i(174760),	-- Mantid Relic Fragment
					}),
					i(174959),	-- Cache of the Mantid Swarm
				},
			}),
			n(EMISSARY_QUESTS, {
				q(58096, {	-- Supplies from the Rajani
					minReputation = { FACTION_RAJANI, EXALTED },
					repeatable = true,
					groups = {
						i(174483, {	-- Rajani Supplies
							i(168816, {	-- Pulsing Star Heart (Rank 4)
								u = REMOVED_FROM_GAME,
								classes = HEALERS,
							}),
							i(168576, {	-- Roots of Magnificent Revival (Rank 4)
								u = REMOVED_FROM_GAME,
								classes = TANKS,
							}),
							i(174479),	-- Jade Defender (PET!)
						}),
					},
				}),
			}),
			n(FACTIONS, {
				faction(FACTION_RAJANI),	-- Rajani
			}),
			n(NZOTH_ASSAULTS, {
				n(ACHIEVEMENTS, {
					ach(14154, {	-- Defend the Vale
						crit(47204, {	-- Assault: The Warring Clans
							_quests = { 57008 },
						}),
						crit(47205, {	-- Assault: The Endless Swarm
							_quests = { 57728 },
						}),
						crit(47206, {	-- Assault: The Black Empire
							_quests = { 56064 },
						}),
					}),
					ach(14156),	-- The Rajani
				}),
				--[[	-- NOTE: looks like blizzard messed this one up. Commenting it out in case they fix their bug, but this is currently obtainable
				n(FLIGHT_PATHS, {
					fp(2544, {	-- Mistfall Village
						lvl = 120,
						coord = { 38.9, 72.8, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
					}),
				}),
				]]--
				petbattle(filter(BATTLE_PETS, {
					pet(2867),	-- Golden Chirper (PET!)
					pet(2866),	-- Voidglower (PET!)
					pet(2865),	-- Voidskimmer (PET!)
				})),
				n(QUESTS, {
					q(56538, {	-- Clans of the Mogu
						sourceQuest = 56537,	-- The Mysterious Sigil
						provider = { "n", 156003 },	-- Lorewalker Cho
						coord = { 83.7, 27.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						groups = {
							objective(1, {	-- 0/1 The Serpent Masters read
								provider = { "o", 332549 },	-- The Serpent Masters
								coord = { 83.5, 27.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							}),
							objective(2, {	-- 0/1 Power through Blood read
								provider = { "o", 332550 },	-- Power through Blood
								coord = { 83.0, 27.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							}),
							objective(3, {	-- 0/1 Will of Stone read
								provider = { "o", 332551 },	-- Will of Stone
								coord = { 83.2, 28.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							}),
							objective(4, {	-- 0/1 The Origins of the Mogu read
								provider = { "o", 332552 },	-- The Origins of the Mogu
								coord = { 84.1, 29.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							}),
						},
					}),
					q(56539, {	-- Finding the Rajani
						sourceQuest = 56538,	-- Clans of the Mogu
						provider = { "n", 156003 },	-- Lorewalker Cho
						coord = { 83.7, 27.1, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						groups = {
							objective(1, {	-- 0/1 Mogu Scouting Report
								provider = { "i", 170384 },	-- Mogu Scouting Report
							}),
						},
					}),
					q(56540, {	-- Proof of Tenacity
						sourceQuest = 56771,	-- Time-Lost Warriors
						provider = { "n", 154444 },	-- Stormspeaker Qian
						coord = { 44.7, 73.9, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						groups = {
							objective(1, {	-- 0/1 Conqueror's Trophy
								provider = { "i", 170385 },	-- Conqueror's Trophy
								crs = {
									153326,	-- Vil'raxx
									157156,	-- Torsheg <Zan-Tien Warlord>
									161672,	-- Kri'vin
								},
							}),
							-- Plate
							i(173837),	-- Malignant Leviathan's Hauberk
							i(173836),	-- Malignant Leviathan's Helm
							i(173835),	-- Malignant Leviathan's Pauldrons
							-- Mail
							i(173840),	-- Nefarious Tormentor's Chestpiece
							i(173839),	-- Nefarious Tormentor's Cover
							i(173838),	-- Nefarious Tormentor's Epaulets
							-- Leather
							-- TODO: confirm these
							i(173843),	-- Vest of the Insatiable Maw
							i(173842),	-- Visage of the Insatiable Maw
							i(173841),	-- Mantle of the Insatiable Maw
							-- Cloth
							i(173846),	-- Vile Manipulator's Vestment
							i(173845),	-- Vile Manipulator's Hood
							i(173844),	-- Vile Manipulator's Amice
						},
					}),
					q(56542, {	-- Restored Hope
						sourceQuest = 56541,	-- The Engine of Nalak'sha
						provider = { "n", 154418 },	-- Ra-den
						coord = { 45.3, 74.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						sym = {{ "select", "itemID",
							168573,	-- Death-Resistant Leaf (Rank 1)
							168436,	-- Focused Star Point (Rank 1)
						}},
					}),
					q(56541, {	-- The Engine of Nalak'sha
						sourceQuest = 56540,	-- Proof of Tenacity
						provider = { "n", 154418 },	-- Ra-den
						coord = { 45.3, 74.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						maps = {
							1544,	-- Mogu'Shan Palace (The Engine of Nalak'sha scenario)
							1545,	-- Mogu'Shan Palace (The Engine of Nalak'sha scenario)
							1548,	-- Mogu'Shan Vaults (The Engine of Nalak'sha scenario)
							1549,	-- Mogu'Shan Vaults (The Engine of Nalak'sha scenario)
						},
					}),
					q(56771, {	-- Time-Lost Warriors
						sourceQuest = 56539,	-- Finding the Rajani
						provider = { "n", 154532 },	-- Magni Bronzebeard
						coord = { 83.1, 27.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						groups = {
							objective(2, {	-- 0/1 Walk with Stormspeaker Qian
								provider = { "n", 154444 },	-- Stormspeaker Qian
								coord = { 44.6, 74.0, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							}),
							objective(3, {	-- 0/1 Speak with Ra-Den
								provider = { "n", 154418 },	-- Ra-den <Keeper of Storms>
								coord = { 45.0, 74.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
							}),
						},
					}),
					-- These are 'accepted' in order to cause the map to show the current Assault area, and can be clicked in chat
					q(57564, {	-- Mantid Assault Tracker
						isWeekly = true,
						sym = {{"select","questID",57728},{"pop"}},	-- Assault: The Endless Swarm
					}),
					q(57563, {	-- Mogu Assault Tracker
						isWeekly = true,
						sym = {{"select","questID",57008},{"pop"}},	-- Assault: The Warring Clans
					}),
					q(57567, {	-- N'Zoth Assault Tracker (Vale)
						isWeekly = true,
						sym = {{"select","questID",56064},{"pop"}},	-- Assault: The Black Empire
					}),
				}),
				n(RARES, {
					n(157468, {	-- Tisiphon
						questID = 57364,
						coord = { 9.5, 67.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						isDaily = true,
						description = USE_THE_FISHING_POLE_DESCRIPTION,
					}),
				}),
				n(WORLD_QUESTS, sharedData({
					isWorldQuest = true,
				}, {
					petbattle(q(58747, {	-- Brain Tickling
						coord = { 57.5, 54.3, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
					})),
					petbattle(q(58749, {	-- Flight of the Vil'thik
						coord = { 07.4, 31.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
					})),
					petbattle(q(58748, {	-- Living Statues Are Tough
					})),
					petbattle(q(58746, {	-- Tiny Madness
						coord = { 56.2, 28.2, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
					})),
				})),
				n(VENDORS, {
					n(160711, {	-- Zhang Ku
						coord = { 44.5, 75.4, NZOTH_ASSAULT_VALE_OF_ETERNAL_BLOSSOMS },
						groups = {
							i(168573, {	-- Death-Resistant Leaf (Rank 1)
								cost = { { "c", 1719, 10 } },	-- 10x Corrupted Memento
							}),
							i(168436, {	-- Focused Star Point (Rank 1)
								cost = { { "c", 1719, 10 } },	-- 10x Corrupted Memento
							}),
							i(168440, {	-- Gleaming Star Shard (Rank 3)
								cost = { { "c", 1719, 50 } },	-- 50x Corrupted Memento
							}),
							i(168575, {	-- Branch of Rejuvenating Rings (Rank 3)
								cost = { { "c", 1719, 50 } },	-- 50x Corrupted Memento
							}),
							i(174649, {	-- Rajani Warserpent (MOUNT!)
								cost = { { "i", 174230, 1 } },	-- Pristine Cloud Serpent Scale
							}),
							i(172009, {	-- Technique: Contract: Rajani (RECIPE!)
								cost = 14000000,	-- 1,400g
							}),
							i(174480, {	-- Windfeather Quill (PET!)
								cost = { { "i", POLISHED_PET_CHARM, 300 } },
							}),
							i(174906, {	-- Lightning-Forged Augment Rune
								cost = 500000000,	-- 50,000g
							}),
							i(174647, {	-- Rajani Tabard
								cost = 2400000,	-- 240g
							}),
							i(174905, {	-- Troop Requisition: Rajani Sparkcaller (CI!)
								cost = { { "c", WAR_RESOURCES, 500 } },
								groups = {
									follower(1187, {	-- Rajani Sparkcallers
										collectible = false,
										u = UNLEARNABLE,	-- Temporary troops
									}),
								},
							}),
						},
					}),
				}),
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(NZOTH_ASSAULT_ULDUM, {	-- Uldum (under assault)
		timeline = { ADDED_8_3_0 },
		groups = {
			n(NZOTH_ASSAULTS, {
				n(TREASURES, {
					q(57201),	-- Vale of Eternal Blossoms - Black Empire Cache
					q(57200),	-- Vale of Eternal Blossoms - Black Empire Cache
					q(57203),	-- Vale of Eternal Blossoms - Black Empire Cache
					q(57197),	-- Vale of Eternal Blossoms - Black Empire Cache
					q(57202),	-- Vale of Eternal Blossoms - Black Empire Cache
					q(57199),	-- Vale of Eternal Blossoms - Black Empire Cache
					q(57206),	-- Vale of Eternal Blossoms - Mogu Plunder
					q(57208),	-- Vale of Eternal Blossoms - Mogu Plunder
					q(57209),	-- Vale of Eternal Blossoms - Mogu Plunder
					q(57211),	-- Vale of Eternal Blossoms - Mogu Plunder
					q(57212),	-- Vale of Eternal Blossoms - Mogu Plunder
					q(57213),	-- Vale of Eternal Blossoms - Mogu Plunder
					q(57214),	-- Vale of Eternal Blossoms - Mogu Spoils
					q(58224),	-- Vale of Eternal Blossoms - Ambered Cache
					q(58225),	-- Vale of Eternal Blossoms - Ambered Cache
					q(58226),	-- Vale of Eternal Blossoms - Ambered Cache
					q(58227),	-- Vale of Eternal Blossoms - Ambered Cache
					q(58228),	-- Vale of Eternal Blossoms - Ambered Cache
					q(58770),	-- Vale of Eternal Blossoms - Ambered Coffer
				}),
				n(QUESTS, {
					q(59141),	-- Vale of Eternal Blossoms - triggered after turning in the Black Empire assault. Probably a loot lock trigger?
				}),
				q(59024),	-- Triggers when talking to Zidormi in the lvl 120 rebuilt Vale to go to the past sha-destroyed version
				q(56134),	-- Vale of Eternal Blossoms - activated a celestial buff 1st time (chi-ji?)
				q(56135),	-- Vale of Eternal Blossoms - activated a celestial buff 2nd time (niuzao?)
				q(56132),	-- Vale of Eternal Blossoms - activated a celetial buff 3rd time (yu'lon?)
				q(56133),	-- Vale of Eternal Blossoms - activated a celestial buff 4th time (xuen?)
			}),
		},
	}),
}));
