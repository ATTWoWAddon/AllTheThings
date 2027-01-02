-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local THESE_PETS_ARE_OBTAINED_BY_PICKING_THEM_FROM_DESCRIPTION = createLocalizationString({
	readable = "These pets are obtained by picking them from the Evergreen class hall ability that drui...",
	constant = "THESE_PETS_ARE_OBTAINED_BY_PICKING_THEM_FROM_DESCRIPTION",
	export = true,
	text = {
		en = "|c808080FAThese pets are obtained by picking them from the|r |cFFFFD700Evergreen|r |c808080FAclass hall ability that druids get on Tier 2.\nOnce the ability is learned you will gain access to two plots where you grow plants every three days and it will randomly pick amongst six plots. When Grove Vine spawns it has a chance for these two pets.|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "|c808080FA德鲁伊学会第 2 层职业大厅技能|r |cFFFFD700常青|r |c808080FA后，可在采收植物时有几率获得这些宠物。\n学会该技能后，你将获得两块种植植物的地块，每三天可以种植一次，并会从六块地块中随机选取。当林地藤蔓生长出来时，有几率出现这两只宠物中的一只。|r",
		-- TODO: tw = "",
	},
});
local TO_GET_THIS_QUEST_YOU_HAVE_TO_PORT_DESCRIPTION = createLocalizationString({
	readable = "To get this quest, you have to port to Dalaran.",
	constant = "TO_GET_THIS_QUEST_YOU_HAVE_TO_PORT_DESCRIPTION",
	export = true,
	text = {
		en = "To get this quest, you have to port to Dalaran.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要接到此任务，你必须传送到达拉然。",
		-- TODO: tw = "",
	},
});
local FERAL_STONE_SHAPESHIFT_INTO_CAT_FORM_AND_USE_DESCRIPTION = createLocalizationString({
	readable = "Feral stone: Shapeshift into cat form and use Prowl. Restoration stone: Heal the sampli...",
	constant = "FERAL_STONE_SHAPESHIFT_INTO_CAT_FORM_AND_USE_DESCRIPTION",
	export = true,
	text = {
		en = "Feral stone: Shapeshift into cat form and use Prowl.\nRestoration stone: Heal the sampling in front of the stone.\nBalance stone: Target the candles and use Moonfire.\nGuardian stone: Just be a Bear.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "野性石：变形为猎豹形态并使用潜行。\n恢复石：治疗石头前方的幼苗。\n平衡石：选中蜡烛并使用月火术。\n守护石：变成熊形态即可。",
		-- TODO: tw = "",
	},
});
local TURN_ON_SHOW_INCOMPLETE_QUESTS_TO_SEE_WHICH_DESCRIPTION = createLocalizationString({
	readable = "Turn on \"Show Incomplete Quests\" to see which stones you are still missing. Each quest...",
	constant = "TURN_ON_SHOW_INCOMPLETE_QUESTS_TO_SEE_WHICH_DESCRIPTION",
	export = true,
	text = {
		en = "Turn on \"Show Incomplete Quests\" to see which stones you are still missing. Each quest has a description added to it on it's location.\n\nOnce all 3 of the Owlcat stones are activated, you will be able to see Ela'lothen. In cat form, type /sit at him for the Feather of the Moonspirit to appear in your inventory.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "打开“显示未完成任务”即可查看你仍缺少哪些石头。每个任务都会在其所在位置添加说明。\n\n当 3 块猫头鹰石全部激活后，你就能看见艾拉·洛森。以猎豹形态在他面前输入 /sit，月灵之羽就会出现在你的背包中。",
		-- TODO: tw = "",
	},
});

local DAILY_DREAMWAY_EVENT_ROLL = createHeader({
	readable = "Daily Dreamway Event Roll",
	standalone = true,
	icon = 1128042,
	text = {
		en = "Event Roll",
		de = "Ereignisliste",
		es = "Rotación de evento",
		mx = "Rotación de evento",
		fr = "Rouleau d'événement",
		it = "Rotolo di eventi",
		ko = "이벤트 롤",
		pt = "Lista de Eventos",
		ru = "Ролл События",
		cn = "事件掷骰",
		tw = "事件隨機判定",
	},
	description = {
		en = "If this quest has a checkmark next to it, then check below which stone is active. If none of them are checked, that means that none of the owlcat stones can be interacted with today and that you should come back tomorrow.",
		-- TODO: de = "",
		es = "Si esta misión tiene una marca de verificación, comprueba debajo qué piedra está activa. Si ninguna está marcada, significa que no se puede interactuar con ninguna de las piedras buhogato hoy y que debes volver mañana.",
		mx = "Si esta misión tiene un check, revisa debajo qué piedra está activa. Si ninguna está marcada, significa que no se puede interactuar con ninguna de las piedras buhogato hoy y que debes volver mañana.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "若该任务旁有勾选标记，请查看下方哪块石头处于激活状态。若所有石头均未勾选，则意味着今日无法与任何猫头鹰石互动，请明日再来。",
		tw = "如果此任務旁顯示勾選標記，請查看下方哪一塊石頭處於啟動狀態。如果都沒有勾選，代表今天無法與任何 Owlcat Stone 互動，請明天再來。",	-- TODO: verify it.
	},
});
local DUSKWOOD_ACTIVE = createHeader({
	readable = "Duskwood Active",
	standalone = true,
	icon = 236757,
	text = {
		en = [[~DUNGEON_FLOOR_NIGHTMARERAID8.." "..]] .. WOWAPI_GetSpellName(133137),
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Сумеречный лес - активен",
		cn = "激活",
		tw = [[~DUNGEON_FLOOR_NIGHTMARERAID8.." "..]] .. WOWAPI_GetSpellName(133137),	-- TODO: verify it.
	},
	description = {
		en = "If this quest has a checkmark next to it, then that means the stone is active.",
		-- TODO: de = "",
		es = "Si esta misión tiene una marca de verificación al lado, significa que la piedra está activa.",
		mx = "Si esta misión tiene un check al lado, significa que la piedra está activa.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "若该任务旁显示勾选标记，则表明此石头已激活。",
		tw = "如果此任務旁顯示勾選標記，就代表這塊石頭已啟動。",
	},
});
local FERALAS_ACTIVE = createHeader({
	readable = "Feralas Active",
	standalone = true,
	icon = 236764,
	text = {
		en = [[~DUNGEON_FLOOR_NIGHTMARERAID9.." "..]] .. WOWAPI_GetSpellName(133137),
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Фералас - активен",
		cn = "激活",
		tw = [[~DUNGEON_FLOOR_NIGHTMARERAID9.." "..]] .. WOWAPI_GetSpellName(133137),	-- TODO: verify it.
	},
	description = {
		en = "If this quest has a checkmark next to it, then that means the stone is active.",
		-- TODO: de = "",
		es = "Si esta misión tiene una marca de verificación al lado, significa que la piedra está activa.",
		mx = "Si esta misión tiene un check al lado, significa que la piedra está activa.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "若该任务旁显示勾选标记，则表明此石头已激活。",
		tw = "如果此任務旁顯示勾選標記，就代表這塊石頭已啟動。",
	},
});
local THE_HINTERLANDS_ACTIVE = createHeader({
	readable = "The Hinterlands Active",
	standalone = true,
	icon = 236780,
	text = {
		en = [[~DUNGEON_FLOOR_NIGHTMARERAID7.." "..]] .. WOWAPI_GetSpellName(133137),
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Внутренние земли - активен",
		cn = "激活",
		tw = [[~DUNGEON_FLOOR_NIGHTMARERAID7.." "..]] .. WOWAPI_GetSpellName(133137),	-- TODO: verify it.
	},
	description = {
		en = "If this quest has a checkmark next to it, then that means the stone is active.",
		-- TODO: de = "",
		es = "Si esta misión tiene una marca de verificación al lado, significa que la piedra está activa.",
		mx = "Si esta misión tiene una check al lado, significa que la piedra está activa.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "若该任务旁显示勾选标记，则表明此石头已激活。",
		tw = "如果此任務旁顯示勾選標記，就代表這塊石頭已啟動。",
	},
});
local DUSKWOOD_ACTIVATED = createHeader({
	readable = "Duskwood Activated",
	standalone = true,
	icon = 236757,
	text = {
		en = [[~DUNGEON_FLOOR_NIGHTMARERAID8.." "..]] .. WOWAPI_GetSpellName(78741),
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Сумеречный лес - активирован",
		cn = "已激活",
		tw = [[~DUNGEON_FLOOR_NIGHTMARERAID8.." "..]] .. WOWAPI_GetSpellName(78741),	-- TODO: verify it.
	},
	description = {
		en = "This quest indicates if you have activated the Duskwood Owlcat Stone.",
		-- TODO: de = "",
		es = "Esta misión indica si has activado la Piedra buhogato de Bosque del Ocaso.",
		mx = "Esta misión muestra si has activado la Piedra buhogato de Bosque del Ocaso.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该任务用于提示你是否已激活暮色森林的猫头鹰石。",
		tw = "此任務會顯示你是否已啟動暮色森林的 Owlcat Stone。",	-- TODO: verify it.
	},
});
local FERALAS_ACTIVATED = createHeader({
	readable = "Feralas Activated",
	standalone = true,
	icon = 236764,
	text = {
		en = [[~DUNGEON_FLOOR_NIGHTMARERAID9.." "..]] .. WOWAPI_GetSpellName(78741),
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Фералас - активирован",
		cn = "已激活",
		tw = [[~DUNGEON_FLOOR_NIGHTMARERAID9.." "..]] .. WOWAPI_GetSpellName(78741),	-- TODO: verify it.
	},
	description = {
		en = "This quest indicates if you have activated the Feralas Owlcat Stone.",
		-- TODO: de = "",
		es = "Esta misión indica si has activado la Piedra buhogato de Feralas.",
		mx = "Esta misión muestra si has activado la Piedra buhogato de Feralas.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该任务用于提示你是否已激活菲拉斯的猫头鹰石。",
		tw = "此任務會顯示你是否已啟動菲拉斯的 Owlcat Stone。",	-- TODO: verify it.
	},
});
local THE_HINTERLANDS_ACTIVATED = createHeader({
	readable = "The Hinterlands Activated",
	icon = 236780,
	standalone = true,
	text = {
		en = [[~DUNGEON_FLOOR_NIGHTMARERAID7.." "..]] .. WOWAPI_GetSpellName(78741),
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		ru = "Внутренние земли - активирован",
		cn = "已激活",
		tw = [[~DUNGEON_FLOOR_NIGHTMARERAID7.." "..]] .. WOWAPI_GetSpellName(78741),	-- TODO: verify it.
	},
	description = {
		en = "This quest indicates if you have activated the Hinterlands Owlcat Stone.",
		-- TODO: de = "",
		es = "Esta misión indica si has activado la Piedra buhogato de las Tierras del Interior.",
		mx = "Esta misión muestra si has activado la Piedra buhogato de las Tierras del Interior.",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该任务用于提示你是否已激活辛特兰的猫头鹰石。",
		tw = "此任務會顯示你是否已啟動辛特蘭的 Owlcat Stone。",	-- TODO: verify it.
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.LEGION, {
	n(CLASS_HALL, {
		cl(DRUID, bubbleDownSelf({ classes = { DRUID } }, {
			maps = {
				THE_DREAMGROVE,
				1468,	-- The Dreamgrove
			},
			groups = {
				o(253161, {	-- Grove Vine
					classes = { DRUID },
					description = THESE_PETS_ARE_OBTAINED_BY_PICKING_THEM_FROM_DESCRIPTION,
					coord = { 45.6, 63.5, THE_DREAMGROVE },
					groups = {
						i(139554, {	-- Acorn of the Endless
							artifact(62),	-- Restoration Druid Hidden Artifact Appearance
						}),
						i(129362),	-- Broot (PET!)
						i(140397),	-- G'Hanir's Blossom
						i(140741),	-- Nightmare Lasher (PET!)
						i(140400),	-- Perfect Dreamgrove Blossom
					},
				}),
				petbattle(filter(BATTLE_PETS, {
					sym = {{"select","speciesID",
						479,	-- Elfin Rabbit (PET!)
					}},
				})),
				n(ACHIEVEMENTS, timelineSelf({ timeline = { ADDED_11_2_7 } }, {
					ach(42289, {	-- Hidden Potential of the Archdruid
						i(250134),	-- Seed of Ages Cutting (DECOR!)
					}),
					ach(60964, {	-- Legendary Research of the Dreamgrove
						i(250111),	-- Replica Tome of the Ancients (DECOR!)
					}),
					ach(60983, {	-- Raise an Army for the Dreamgrove
						i(251013),	-- Cenarion Arch (DECOR!)
					}),
					ach(42272, {	-- The Archdruid's Campaign
						i(260581),	-- Brazier of Elune (DECOR!)
					}),
				})),
				n(FLIGHT_PATHS, {
					fp(1815, {	-- The Dreamgrove, Val'sharah
						creatureID = 107457,	-- Danise Stargazer
						coord = { 61.7, 33.9, THE_DREAMGROVE },
					}),
				}),
				n_TrainingFollowers({
					follower(749),	-- Ancient of War
					follower(938),	-- Ancient of War
					follower(939),	-- Ancient of War
					follower(668),	-- Daughters of Cenarius
					follower(829),	-- Daughters of Cenarius
					follower(830),	-- Daughters of Cenarius
					follower(831),	-- Daughters of Cenarius
					follower(763),	-- Dreamgrove Treants
					follower(826),	-- Dreamgrove Treants
					follower(827),	-- Dreamgrove Treants
					follower(828),	-- Dreamgrove Treants
					follower(1016),	-- Dreamgrove Wardens
					follower(1020),	-- Dreamgrove Wardens
					follower(1021),	-- Dreamgrove Wardens
					follower(1022),	-- Dreamgrove Wardens
					follower(669),	-- Druids of the Claw
					follower(832),	-- Druids of the Claw
					follower(833),	-- Druids of the Claw
					follower(834),	-- Druids of the Claw
					follower(670),	-- Keepers of the Grove
					follower(835),	-- Keepers of the Grove
					follower(836),	-- Keepers of the Grove
					follower(837),	-- Keepers of the Grove
				}),
				n(QUESTS, {
					-- Intro
					q(40643, {	-- A Summons From Moonglade
						sourceQuests = { 44663 },	-- In the Blink of an Eye
						provider = { "n", 101061 },	-- Archdruid Hamuul Runetotem
						coord = { 57.8, 45.8, LEGION_DALARAN },
						groups = { i(173716) },	-- Mossy Hearthstone (QI!)
					}),
					q(41106, {	-- Call of the Wilds
						sourceQuests = { 40643 },	-- A Summons From Moonglade
						qgs = {
							101064,	-- Archdruid Hamuul Runetotem
							-- #if AFTER BFA
							142299,	-- Archdruid Hamuul Runetotem
							-- #endif
						},
						coords = {
							{ 56.2, 32.0, MOONGLADE },
							-- #if AFTER BFA
							{ 42.3, 44.3, SILITHUS },
							-- #endif
						},
						groups = {
							objective(1, {	-- 0/1 Speak to Zen'tabra
								provider = { "n", 103136 },	-- Zen'tabra
								coord = { 43.6, 53.2, MOONGLADE },
							}),
							objective(2, {	-- 0/1 Find Naralex's Camp
								provider = { "n", 103184 },	-- Naralex's Camp
							}),
							objective(3, {	-- 0/1 Locate and Speak to Naralex
								provider = { "n", 103133 },	-- Naralex
								coord = { 40.2, 70.6, MOONGLADE },
							}),
						},
					}),
					q(40644, {	-- The Dreamway
						sourceQuests = { 41106 },	-- Call of the Wilds
						provider = { "n", 101064 },	-- Archdruid Hamuul Runetotem
						coord = { 56.2, 32.0, MOONGLADE },
						groups = {
							objective(1, {	-- 0/1 Accompany Archdruid Runetotem
								provider = { "n", 101064 },	-- Archdruid Hamuul Runetotem
								coord = { 56.2, 32.0, MOONGLADE },
							}),
						},
					}),
					q(40645, {	-- To The Dreamgrove
						sourceQuests = { 40644 },	-- The Dreamway
						provider = { "n", 103875 },	-- Malfurion Stormrage
						coord = { 66.8, 60.4, MOONGLADE },
						groups = {
							objective(2, {	-- 0/1 Travel with Remulos
								provider = { "n", 103489 },	-- Keeper Remulos
							}),
						},
					}),
					-- Artifact
					q(40646, {	-- Weapons of Legend
						sourceQuests = { 40644 },	-- To The Dreamgrove
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.5, 51.1, THE_DREAMGROVE },
					}),
					q(43980, {	-- Another Weapon of Old
						sourceQuests = { 40653 },	-- Making Trails
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.7, 52.0, THE_DREAMGROVE },
					}),
					q(44431, {	-- More Weapons of Old
						sourceQuests = { 43980 },	-- Another Weapon of Old
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.7, 52.0, THE_DREAMGROVE },
					}),
					q(44443, {	-- Weapons of the Ancients
						sourceQuests = { 44431 },	-- More Weapons of Old
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.7, 52.0, THE_DREAMGROVE },
					}),
					cl(DRUID, BALANCE,{
						q(40783, {	-- The Scythe of Elune
							sourceQuests = {
								40646,	-- Weapons of Legend
								43980,	-- Another Weapon of Old
								44431,	-- More Weapons of Old
								44443,	-- Weapons of the Ancients
							},
							sourceQuestNumRequired = 1,
							provider = { "n", 103778 },	-- Naralex
							coord = { 44.6, 51.4, THE_DREAMGROVE },
						}),
						q(40784, {	-- Its Rightful Place
							sourceQuests = { 40783 },	-- The Scythe of Elune
							provider = { "n", 101656 },	-- Valorn Stillbough
							coord = { 48.9, 34.3, DUSKWOOD },
						}),
						q(40785, {	-- A Foe of the Dark
							sourceQuests = { 40784 },	-- Its Rightful Place
							provider = { "n", 101651 },	-- Belysra Starbreeze
							coord = { 48.8, 34.2, DUSKWOOD },
							groups = {
								objective(1, {	-- 0/1 Ride Grove Hippogryph to Mistmantle
									provider = { "n", 160158 },	-- Grove Hippogryph
									coord = { 49.4, 34.0, DUSKWOOD },
								}),
							},
						}),
						q(40834, {	-- Following the Curse
							sourceQuests = { 40785 },	-- A Foe in the Dark
							provider = { "n", 100323 },	-- Revil Kost
							coord = { 77.4, 36.3, DUSKWOOD },
						}),
						q(40835, {	-- Disturbing the Past
							sourceQuests = { 40834 },	-- Following the Curse
							provider = { "n", 100729 },	-- Revil Kost
							coord = { 52.4, 34.4, DEADWIND_PASS },
							groups = {
								objective(1, {	-- 0/1 Ariden's Camp investigated
									provider = { "o", 245789 },	-- Battered Journal
									coord = { 52.3, 34.0, DEADWIND_PASS },
								}),
							},
						}),
						q(40837, {	-- The Deadwind Hunt
							sourceQuests = { 40835 },	-- Disturbing the Past
							provider = { "n", 100729 },	-- Revil Kost
							coord = { 52.4, 34.4, DEADWIND_PASS },
						}),
						q(40838, {	-- The Dark Riders
							sourceQuests = { 40837 },	-- The Deadwind Hunt
							provider = { "n", 100812 },	-- Revil Kost
							coord = { 46.9, 69.5, DEADWIND_PASS },
							groups = {
								o(246437, {
									coord = { 68.3, 23.6, 46 },	-- Karazhan Catacombs
									groups = {
										i(128858, {	-- Scythe of Elune
											ItemAppearanceModifierID = 9,
											groups = { artifact(244) },	-- Standard Appearance
										}),
									},
								}),
							},
						}),
						q(40900, {	-- The Burden Borne
							sourceQuests = { 40838 },	-- The Dark Riders
							qgs = {
								100812,	-- Revil Kost
								101282,	-- Revil Kost
							},
							coords = {
								{ 46.9, 69.5, DEADWIND_PASS },
								{ 68.3, 27.1, 46 },	-- Karazhan Catacombs
							},
						}),
					}),
					cl(DRUID, FERAL, {
						q(42428, {	-- The Shrine of Ashamane
							sourceQuests = {
								40646,	-- Weapons of Legend
								43980,	-- Another Weapon of Old
								44431,	-- More Weapons of Old
								44443,	-- Weapons of the Ancients
							},
							sourceQuestNumRequired = 1,
							provider = { "n", 101195 },	-- Rensar Greathoof
							coord = { 44.7, 52.0, THE_DREAMGROVE },
						}),
						q(42439, {	-- Aid for the Ashen
							sourceQuests = { 42428 },	-- The Shrine of Ashamane
							provider = { "n", 107392 },	-- Delandros Shimmermoon
							coord = { 70.4, 46.7, VALSHARAH },
						}),
						q(42438, {	-- Seeds of Renewal
							sourceQuests = { 42428 },	-- The Shrine of Ashamane
							provider = { "n", 107392 },	-- Delandros Shimmermoon
							coord = { 70.4, 46.7, VALSHARAH },
							groups = {
								objective(1, {	-- 0/3 Tel'andu Seed
									provider = { "i", 140772 },	-- Tel'andu Seed
								}),
								objective(2, {	-- 0/1 Asthalor Duskmoon slain
									provider = { "n", 113000 },	-- Asthalor Duskmoon
									coord = { 70.0, 42.4, VALSHARAH },
								}),
								objective(3, {	-- 0/1 Iyseelar Dewsong slain
									provider = { "n", 113002 },	-- Iyseelar Dewsong
									coord = { 71.0, 38.2, VALSHARAH },
								}),
								objective(4, {	-- 0/1 Emtheas Trueeye slain
									provider = { "n", 113006 },	-- Emtheas Trueeye
									coord = { 71.6, 43.0, VALSHARAH },
								}),
							},
						}),
						q(42440, {	-- The Shrine in Peril
							sourceQuests = {
								42438,	-- Seeds of Renewal
								42439,	-- Aid for the Ashen
							},
							provider = { "n", 107392 },	-- Delandros Shimmermoon
							coord = { 73.2, 42.6, VALSHARAH },
							groups = {
								objective(2, {	-- 0/1 Algromon slain
									provider = { "n", 114768 },	-- Algromon
								}),
							},
						}),
						q(42430, {	-- The Fangs of Ashamane
							sourceQuests = { 42440 },	-- The Shrine in Peril
							provider = { "n", 107392 },	-- Delandros Shimmermoon
							coord = { 73.8, 38.4, VALSHARAH },
							groups = {
								objective(1, {	-- 0/1 Ebonfang Mounted
									provider = { "n", 107729 },	-- Ebonfang <Delandros' Mount>
									coord = { 73.8, 38.4, VALSHARAH },
								}),
								objective(2, {	-- 0/1 Obtain the Fangs of Ashamane
									provider = { "i", 138136 },	-- Shell of Clear Speech
								}),
								o(250386, {	-- Fangs of Ashamane
									coord = { 54.9, 20.5, 693 },	-- Falanaar Arcway
									groups = {
										i(128860, {	-- Fangs of Ashamane
											ItemAppearanceModifierID = 9,
											groups = {
												artifact(426, {	-- Standard Troll
													displayID = 66779,	-- Rainbow Druid Form
													races = { TROLL, ZANDALARI },
												}),
												artifact(427, {	-- Standard Tauren
													displayID = 66777,	-- Brown Druid Form
													races = { TAUREN, HIGHMOUNTAIN_TAUREN },
												}),
												artifact(428, {	-- Standard Worgen / Kultiran
													displayID = 66778,	-- Light Brown Form
													races = { WORGEN, KULTIRAN },
												}),
												artifact(430, {	-- Standard Night Elf
													displayID = 66780,	-- Purple Druid Form
													races = { NIGHTELF },
												}),
											},
										}),
									},
								}),
							},
						}),
					}),
					cl(DRUID, GUARDIAN, {
						q(41468, {	-- Mistress of the Claw
							sourceQuests = {
								40646,	-- Weapons of Legend
								43980,	-- Another Weapon of Old
								44431,	-- More Weapons of Old
								44443,	-- Weapons of the Ancients
							},
							sourceQuestNumRequired = 1,
							provider = { "n", 101195 },	-- Rensar Greathoof
							coord = { 44.7, 52.0, THE_DREAMGROVE },
						}),
						q(41782, {	-- To The Hills
							sourceQuests = { 41468 },	-- Mistress of the Claw
							qgs = {
								101259,	-- Lea Stonepaw
								104535,	-- Lea Stonepaw
							},
							coord = { 39.2, 18.7, VALSHARAH },
							groups = {
								objective(1, {	-- 0/1 Flask of Moonwell Water
									providers = {
										{ "i", 135563 },	-- Flask of Moonwell Water
										{ "o", 248583 },	-- Flask of Moonwell Water
									},
									coord = { 35.7, 25.5, THE_DREAMGROVE },
								}),
								objective(3, {	-- 0/1 Take Stonepaw's Hippogryph to Lea Stonepaw
									provider = { "n", 160164 },	-- Stonepaw's Hippogryph
									coord = { 50.4, 29.8, GRIZZLY_HILLS },
								}),
							},
						}),
						q(41783, {	-- Fallen Offerings
							sourceQuests = { 41782 },	-- To The Hills
							provider = { "n", 104535 },	-- Lea Stonepaw
							coord = { 51.3, 36.8, GRIZZLY_HILLS },
							timeline = { REMOVED_9_0_1 },
							groups = {
								objective(1, {	-- 0/3 Offerings to Ursol
									provider = { "i", 136358 },	-- Offerings to Ursol
								}),
							},
						}),
						q(41790, {	-- The First Trial of Ursol
							sourceQuests = {
								-- #IF AFTER SL
								41782,	-- To The Hills
								-- #ELSE
								41783,	-- Fallen Offerings
								-- #ENDIF
							},
							provider = { "n", 104385 },	-- Ursol
							coord = { 50.5, 37.6, GRIZZLY_HILLS },
						}),
						q(41791, {	-- The Second Trial of Ursol
							sourceQuests = { 41790 },	-- The First Trial of Ursol
							provider = { "n", 104385 },	-- Ursol
							coord = { 50.5, 37.6, GRIZZLY_HILLS },
							groups = {
								objective(1, {	-- 0/1 Overcome the second of Ursol's trials
									provider = { "n", 104545 },	-- Ursol's Second Trial
								}),
								objective(2, {	-- 0/9 Ancestral Warrior slain
									providers = {
										{ "n", 104936 },	-- Ancestral Warrior
										{ "n", 104937 },	-- Ancestral Shaman
										{ "n", 105110 },	-- Ancestral Shaman
									},
									coords = {
										{ 50.8, 37.4, GRIZZLY_HILLS },
										{ 51.2, 37.0, GRIZZLY_HILLS },
									},
								}),
							},
						}),
						q(41792, {	-- The Third Trial of Ursol
							sourceQuests = { 41791 },	-- The Second Trial of Ursol
							provider = { "n", 104385 },	-- Ursol
							coord = { 50.5, 37.6, GRIZZLY_HILLS },
							groups = {
								objective(1, {	-- 0/1 Speak with Ursol to begin the third trial
									provider = { "n", 104981 },	-- Ursol's Third Trial
								}),
								objective(2, {	-- 0/1 Protect Lea Stonepaw
									provider = { "n", 104535 },	-- Lea Stonepaw
									coord = { 51.2, 36.8, GRIZZLY_HILLS },
								}),
							},
						}),
						q(40647, {	-- When Dreams Become Nightmares
							sourceQuest = 41792,	-- The Third Trial of Ursol
							qg = 104535,	-- Lea Stonepaw
							coord = { 51.3, 36.8, GRIZZLY_HILLS },
							maps = { 757 },	-- Ursoc's Lair
							qi = 136414,	-- Flask of Moonwell Water (PQI!)
							groups = {
								o(248853, {	-- Claws of Ursoc
									coord = { 50.5, 26.6, 757 },	-- Ursoc's Lair
									groups = {
										i(128821, {	-- Claws of Ursoc
											ItemAppearanceModifierID = 9,
											groups = {
												artifact(265, { races = { TROLL, ZANDALARI } }),	-- Standard Troll
												artifact(264, { races = { TAUREN, HIGHMOUNTAIN_TAUREN } }),	-- Standard Tauren
												artifact(266, { races = { WORGEN, KULTIRAN } }),	-- Standard Worgen / Kultiran
												artifact(121, { races = { NIGHTELF } }),	-- Standard Night Elf
											},
										}),
									},
								}),
								--
								i(284646, { timeline = { ADDED_12_1_7 } }),	-- Dreamgrove Statue Of Tenacity (DECOR!)
							},
						}),
						q(41918, {	-- The Dreamer Returns
							sourceQuests = { 40647 },	-- When Dreams Become Nightmares
							provider = { "n", 104535 },	-- Lea Stonepaw
							coord = { 51.3, 36.8, GRIZZLY_HILLS },
						}),
					}),
					cl(DRUID, RESTORATION, {
						q(40649, {	-- Meet with Mylune
							sourceQuests = {
								40646,	-- Weapons of Legend
								43980,	-- Another Weapon of Old
								44431,	-- More Weapons of Old
								44443,	-- Weapons of the Ancients
							},
							sourceQuestNumRequired = 1,
							provider = { "n", 103832 },	-- Keeper Remulos
							coord = { 44.8, 50.6, THE_DREAMGROVE },
						}),
						q(41422, {	-- Necessary Preparations
							sourceQuests = { 40649 },	-- Meet with Mylune
							provider = { "n", 113525 },	-- Mylune
							coord = { 52.6, 52.8, THE_DREAMGROVE },
							groups = {
								objective(1, {	-- 0/1 Cup of Moonwater
									providers = {
										{ "i", 135501 },	-- Cup of Moonwater
										{ "o", 247901 },	-- Empty Cup
									},
									coord = { 36.1, 26.5, THE_DREAMGROVE },
								}),
							},
						}),
						q(41449, {	-- Join the Dreamer
							sourceQuests = { 41422 },	-- Necessary Preparations
							provider = { "n", 113525 },	-- Mylune
							coord = { 52.6, 52.8, THE_DREAMGROVE },
						}),
						q(41436, {	-- In Deep Slumber
							sourceQuests = { 41449 },	-- Join the Dreamer
							provider = { "n", 104349 },	-- Naralex
							coord = { 39.6, 18.2, VALSHARAH },	-- technically Dreamgrove, but inside the barrow den the mapID changes
							qi = 135506,	-- Cup of Moonwater (QI!)
							groups = {
								o(248098, {	-- G'Hanir
									coord = { 45.5, 50.5, THE_DREAMGROVE },	-- The Dreamgrove
									groups = { i(135582) },	-- Corrupted G'Hanir, the Mother Tree
								}),
							},
						}),
						q(41690, {	-- Reconvene
							sourceQuests = { 41436 },	-- In Deep Slumber
							provider = { "n", 104349 },	-- Naralex
							coord = { 39.6, 18.2, VALSHARAH },	-- technically Dreamgrove, but in the barrow den the mapID changes
							cost = { { "i", 135582, 1 } },	-- Corrupted G'Hanir, the Mother Tree
						}),
						q(41689, {	-- Cleansing the Mother Tree
							sourceQuests = { 41690 },	-- Reconvene
							provider = { "n", 104577 },	-- Lyessa Bloomwatcher
							coord = { 45.2, 51.9, THE_DREAMGROVE },
							groups = {
								title(332),	-- <Name>, Guardian of G'Hanir
								o(248499, {	-- G'Hanir
									coord = { 60.6, 25.4, MOUNT_HYJAL },
									groups = {
										i(128306, {	-- G'Hanir, the Mother Tree
											ItemAppearanceModifierID = 9,
											groups = { artifact(45) },	-- Standard Appearance
										}),
									},
								}),
								i(284652, { timeline = { ADDED_12_1_7 } }),	-- Dreamgrove Statue Of Regrowth (DECOR!)
							},
						}),
					}),
					q(44232, {	-- The Grove Provides
						sourceQuests = {
							40900,	-- The Burden Borne
							42430,	-- The Fangs of Ashamane
							41918,	-- The Dreamer Returns
							41689,	-- Cleansing the Mother Tree
						},
						sourceQuestNumRequired = 1,
						provider = { "n", 112323 },	-- Amurra Thistledew
						coords = {
							{ 40.2, 18.7, THE_DREAMGROVE },
							{ 40.0, 24.8, THE_DREAMGROVE },
						},
						groups = { i(139726) },	-- Hood of the Dreamgrove
					}),
					q(41255, {	-- Sowing The Seed
						sourceQuests = {
							40900,	-- The Burden Borne
							42430,	-- The Fangs of Ashamane
							41918,	-- The Dreamer Returns
							41689,	-- Cleansing the Mother Tree
						},
						sourceQuestNumRequired = 1,
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.5, 51.1, THE_DREAMGROVE },
						groups = {
							objective(1, {	-- 0/1 Plant the Seed of Ages
								provider = { "i", 134550 },	-- The Seed of Ages
							}),
						},
					}),
					q(40651, {	-- The Seed of Ages
						sourceQuests = { 41255 },	-- Sowing The Seed
						timeline = { REMOVED_8_0_1_LAUNCH },
					}),
					q(41332, {	-- Ascending The Circle
						sourceQuests = {
							-- #IF AFTER BFA
							41255,	-- Sowing The Seed
							-- #ELSE
							40651,	-- The Seed of Ages
							-- #ENDIF
						},
						provider = { "n", 97923 },	-- Rensar Greathoof
						coord = { 30.9, 54.2, THE_DREAMGROVE },
						groups = {
							objective(1, {	-- 0/1 Walk with Archdruid Greathoof
								provider = { "n", 101195 },	-- Rensar Greathoof <Archdruid of the Grove>
								coord = { 44.8, 51.6, THE_DREAMGROVE },
							}),
						},
					}),
					-- Start Zone
					q(40652, {	-- Word on the Winds
						sourceQuests = { 41332 },	-- Ascending The Circle
						provider = { "n", 104241 },	-- Malfurion Stormrage
						coord = { 46.0, 51.1, THE_DREAMGROVE },
					}),
					q(40653, {	-- Making Trails
						sourceQuests = { 40652 },	-- Word on the Winds
						provider = { "n", 98002 },	-- Skylord Omnuron
						coord = { 52.6, 51.4, THE_DREAMGROVE },
					}),
					-- Learn Mission Table & Research
					q(42516, {	-- Growing Power
						description = TO_GET_THIS_QUEST_YOU_HAVE_TO_PORT_DESCRIPTION,
						sourceQuests = { 40653 },	-- Making Trails
						provider = { "n", 112689 },	-- Archdruid Hamuul Runetotem
						isBreadcrumb = true,
					}),
					q(42583, {	-- Rise, Champions
						sourceQuests = { 42516 },	-- Growing Power
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.6, 52.0, THE_DREAMGROVE },
					}),
					q(42096, {	-- Champion: Naralex
						sourceQuests = { 42583 },	-- Rise, Champions
						provider = { "n", 103778 },	-- Naralex
						coords = {
							{ 44.5, 51.4, THE_DREAMGROVE },
							{ 67.7, 75.4, THE_DREAMGROVE },
						},
						groups = { follower(639) },	-- Naralex
					}),
					q(40650, {	-- Champion: Zen'tabra
						sourceQuests = { 42583 },	-- Rise, Champions
						provider = { "n", 98013 },	-- Zen'tabra
						coord = { 47.3, 7.5, THE_DREAMGROVE },
						groups = { follower(640) },	-- Zen'tabra
					}),
					q(42584, {	-- Sister Lilith
						sourceQuests = { 42583 },	-- Rise, Champions
						provider = { "n", 98002 },	-- Skylord Omnuron
						coord = { 52.6, 51.4, THE_DREAMGROVE },
						groups = { i(138120) },	-- Sister Lilith (QI!)
					}),
					q(42585, {	-- Recruiting the Troops
						sourceQuests = { 42584 },	-- Sister Lilith
						provider = { "n", 98002 },	-- Skylord Omnuron
						coord = { 52.6, 51.4, THE_DREAMGROVE },
						groups = {
							objective(1, {	-- 0/1 Treants trained
								provider = { "n", 109375 },	-- Dreamgrove Treants
								coord = { 36.6, 25.0, THE_DREAMGROVE },
							}),
						},
					}),
					q(42586, {	-- A Glade Defense
						sourceQuests = { 42585 },	-- Recruiting the Troops
						provider = { "n", 98002 },	-- Skylord Omnuron
						coord = { 52.6, 51.4, THE_DREAMGROVE },
						groups = { i(138121) },	-- Inscribed Leaf of Wisdom (QI!)
					}),
					q(42588, {	-- Branching Out
						sourceQuests = { 42586 },	-- A Glade Defense
						provider = { "n", 98002 },	-- Skylord Omnuron
						coord = { 52.6, 51.4, THE_DREAMGROVE },
					}),
					-- Chapter 1
					q(42032, {	-- Sampling the Nightmare
						sourceQuests = { 42588 },	-- Branching Out
						provider = { "n", 98002 },	-- Skylord Omnuron
						coord = { 52.6, 51.4, THE_DREAMGROVE },
					}),
					q(42031, {	-- Dire Growth
						sourceQuests = { 42032 },	-- Sampling the Nightmare
						provider = { "n", 98002 },	-- Skylord Omnuron
						coord = { 52.6, 51.4, THE_DREAMGROVE },
						groups = {
							objective(3, {	-- 0/1 Malevolent Lasher slain
								provider = { "n", 110391 },	-- Malevolent Lasher
								coord = { 71.2, 75.8, THE_DREAMGROVE },
							}),
						},
					}),
					q(42033, {	-- Malorne's Refuge
						sourceQuests = { 42031 },	-- Dire Growth
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.6, 52.0, THE_DREAMGROVE },
						lvl = 103,
					}),
					q(42034, {	-- Grip of Nightmare
						sourceQuests = { 42033 },	-- Malorne's Refuge
						provider = { "n", 105903 },	-- Broll Bearmantle
						coord = { 57.2, 71.3, VALSHARAH },
						lvl = 103,
						groups = {
							objective(1, {	-- 0/5 Darkfiend Raider slain
								providers = {
									{ "n", 105897 },	-- Darkfiend Raider
									{ "n", 105920 },	-- Darkfiend Raider
									{ "n", 105942 },	-- Darkfiend Lieutenant
								},
								coords = {
									{ 58.4, 70.6, VALSHARAH },
									{ 57.2, 68.8, VALSHARAH },
									{ 58.2, 68.8, VALSHARAH },
								},
							}),
							objective(2, {	-- 0/1 Sylendra Gladesong saved
								provider = { "n", 105882 },	-- Sylendra Gladesong
								coord = { 57.2, 68.8, VALSHARAH },
							}),
						},
					}),
					q(42035, {	-- Tracking the Enemy
						sourceQuests = { 42034 },	-- Grip of Nightmare
						provider = { "n", 105948 },	-- Sylendra Gladesong
						coord = { 56.8, 71.5, VALSHARAH },
						lvl = 103,
					}),
					q(42036, {	-- Idol of the Wilds
						sourceQuests = { 42035 },	-- Tracking the Enemy
						provider = { "n", 106883 },	-- Sylendra Gladesong
						coord = { 59.8, 75.2, VALSHARAH },
						lvl = 103,
						groups = {
							objective(2, {	-- 0/1 Idol of the Wild
								provider = { "i", 136804 },	-- Idol of the Wild
								coord = { 67.6, 75.2, VALSHARAH },
								cr = 106042,	-- Kalazzius the Guileful
							}),
						},
					}),
					q(40654, {	-- Druids of the Claw
						sourceQuests = { 42036 },	-- Idol of the Wilds
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.6, 52.0, THE_DREAMGROVE },
						lvl = 103,
					}),
					q(42038, {	-- Champion: Broll Bearmantle
						sourceQuests = { 42036 },	-- Idol of the Wilds
						provider = { "n", 106091 },	-- Broll Bearmantle
						coord = { 49.0, 47.1, THE_DREAMGROVE },
						lvl = 103,
						groups = { follower(641) },	-- Broll Bearmantle
					}),
					q(42039, {	-- Champion: Sylendra Gladesong
						sourceQuests = { 42036 },	-- Idol of the Wilds
						provider = { "n", 106093 },	-- Sylendra Gladesong
						coord = { 49.0, 46.8, THE_DREAMGROVE },
						lvl = 103,
						groups = { follower(642) },	-- Sylendra Gladesong
					}),
					-- Chapter 2
					q(42037, {	-- Gathering the Dreamweavers
						sourceQuests = {
								42036,	-- Idol of the Wilds
								42038,	-- Champion: Broll Bearmantle
								42039,	-- Champion: Sylendra Gladesong
						},
						provider = { "n", 98002 },	-- Skylord Omnuron
						coord = { 52.6, 51.4, THE_DREAMGROVE },
						lvl = 103,
					}),
					q(43991, {	-- The Protectors
						description = FERAL_STONE_SHAPESHIFT_INTO_CAT_FORM_AND_USE_DESCRIPTION,
						sourceQuests = { 42036 },	-- Idol of the Wilds
						provider = { "n", 103832 },	-- Keeper Remulos
						coord = { 44.6, 50.0, THE_DREAMGROVE },
						lvl = 103,
					}),
					q(44075, {	-- Halls of Valor: Essence of Ferocity
						sourceQuests = { 43991 },	-- The Protectors
						provider = { "n", 112544 },	-- Keeper Remulos
						coord = { 31.1, 36.5, 715 },
						lvl = 103,
						groups = {
							objective(1, {	-- 0/1 Essence of Ferocity
								provider = { "i", 139469 },	-- Essence of Ferocity
								cr = 99868,	-- Fenryr
							}),
						},
					}),
					q(44077, {	-- Eye of Azshara: Essence of Balance
						sourceQuests = { 43991 },	-- The Protectors
						provider = { "n", 112548 },	-- Keeper Remulos
						coord = { 30.7, 50.8, 715 },
						lvl = 103,
						groups = {
							objective(1, {	-- 0/1 Essence of Balance
								provider = { "i", 140312 },	-- Essence of Balance
								cr = 96028,	-- Wrath of Azshara
							}),
						},
					}),
					q(44074, {	-- Neltharion's Lair: Essence of Tenacity
						sourceQuests = { 43991 },	-- The Protectors
						provider = { "n", 112546 },	-- Keeper Remulos
						coord = { 34.7, 62.5, 715 },
						lvl = 103,
						groups = {
							objective(1, {	-- 0/1 Essence of Tenacity
								provider = { "i", 140311 },	-- Essence of Tenacity
								cr = 91003,	-- Rokmora
							}),
							objective(2, {	-- 0/1 Dargrul slain
								provider = { "n", 91007 },	-- Dargrul <The Underking>
							}),
						},
					}),
					q(44076, {	-- Darkheart Thicket: Essence of Regrowth
						sourceQuests = { 43991 },	-- The Protectors
						provider = { "n", 112549 },	-- Glimmer of Aessina
						coord = { 40.9, 59.0, 715 },
						lvl = 103,
						groups = {
							objective(1, {	-- 0/1 Essence of Regrowth
								provider = { "i", 140313 },	-- Essence of Regrowth
								cr = 103344,	-- Oakheart
							}),
							objective(2, {	-- 0/1 Shade of Xavius slain
								provider = { "n", 99192 },	-- Shade of Xavius
							}),
						},
					}),
					q(42040, {	-- The Way to Nordrassil
						sourceQuests = {
							42037,	-- Gathering the Dreamweavers
							43991,	-- The Protectors
						},
						provider = { "n", 103832 },	-- Keeper Remulos
						coord = { 44.6, 50.0, THE_DREAMGROVE },
					}),
					q(42043, {	-- Cleaning Up
						sourceQuests = { 42040 },	-- The Way to Nordrassil
						qg = 106135,	-- Bashana Runetotem
						coord = { 43.4, 30.6, 715 },
					}),
					q(42041, {	-- Enduring the Nightmare
						sourceQuests = { 42040 },	-- The Way to Nordrassil
						provider = { "n", 106204 },	-- Archdruid Hamuul Runetotem
						coord = { 43.4, 30.6, 715 },
						groups = {
							objective(1, {	-- 0/12 Nightmare aberrations slain
								providers = {
									{ "n", 106213 },	-- Nightmare Lasher
									{ "n", 106214 },	-- Swamp Horror
									{ "n", 106222 },	-- Witherheart
									{ "n", 107479 },	-- Nightmare Hydra
								},
							}),
						},
					}),
					q(42042, {	-- Teensy Weensies!
						sourceQuests = { 42040 },	-- The Way to Nordrassil
						provider = { "n", 106136 },	-- Mylune
						coord = { 45.0, 32.3, 715 },
						qi = 136840,	-- Mylune's Flute (PQI!)
						groups = {
							objective(1, {	-- 0/15 Teensy Weensy Fae Dragons saved
								provider = { "n", 106226 },	-- Teensy Weensy Fae Dragon
							}),
						},
					}),
					q(42044, {	-- A Dying Dream
						sourceQuests = {
							42043,	-- Cleaning Up
							42041,	-- Enduring the Nightmare
							42042,	-- Teensy Weensies!
						},
						provider = { "n", 106204 },	-- Archdruid Hamuul Runetotem
						coord = { 43.4, 30.6, 715 },
						groups = {
							objective(1, {	-- 0/1 Witherheart slain
								provider = { "n", 106222 },	-- Witherheart
							}),
						},
					}),
					q(42045, {	-- Communing with Malorne
						sourceQuests = { 42044 },	-- A Dying Dream
						provider = { "n", 106204 },	-- Archdruid Hamuul Runetotem
						coord = { 43.4, 30.6, 715 },
						groups = {
							objective(2, {	-- 0/1 Speak to Keeper Remulos
								provider = { "n", 106250 },	-- Keeper Remulos
								coord = { 60.4, 23.6, MOUNT_HYJAL },
							}),
						},
					}),
					q(42046, {	-- A New Beginning
						sourceQuests = { 42045 },	-- Communing with Malorne
						provider = { "n", 106250 },	-- Keeper Remulos
						coord = { 60.5, 23.6, MOUNT_HYJAL },
						groups = { i(139730) },	-- Bracers of the Dreamgrove
					}),
					q(42047, {	-- Champion: Hamuul Runetotem
						sourceQuests = { 42046 },	-- A New Beginning
						provider = { "n", 107025 },	-- Archdruid Hamuul Runetotem
						coord = { 47.9, 55.4, THE_DREAMGROVE },
						lvl = 110,
						groups = { follower(643) },	-- Archdruid Hamuul Runetotem
					}),
					q(42048, {	-- Champion: Mylune
						sourceQuests = { 42046 },	-- A New Beginning
						provider = { "n", 107026 },	-- Mylune
						coord = { 53.7, 51.0, THE_DREAMGROVE },
						lvl = 110,
						groups = { follower(644) },	-- Mylune
					}),
					q(42719, {	-- Eye of Azshara: Cleansing the Dreamway
						sourceQuests = { 42045 },	-- Communing with Malorne
						provider = { "n", 98008 },	-- Brightwing
						coord = { 39.6, 45.5, 715 },
						groups = {
							objective(1, {	-- 0/25 Rarefied Water
								provider = { "i", 138993 },	-- Rarefied Water
							}),
							objective(2, {	-- 0/1 Wrath of Azshara slain
								provider = { "n", 96028 },	-- Wrath of Azshara
							}),
						},
					}),
					q(43365, {	-- The Cycle Continues
						sourceQuests = { 42045 },	-- Communing with Malorne
						provider = { "n", 98008 },	-- Brightwing
						coord = { 39.6, 45.5, 715 },
						groups = { i(139380) },	-- Dream Seeds (PQI!)
					}),
					q(42129, {	-- The Pendant of Starlight
						sourceQuests = { 42045 },	-- Communing with Malorne
						provider = { "n", 98008 },	-- Brightwing
						coord = { 39.6, 45.5, 715 },
						groups = {
							objective(1, {	-- 0/1 Pendant of Starlight
								provider = { "i", 139374 },	-- Pendant of Starlight
								coord = { 32.4, 24.0, VALSHARAH },
								cr = 110536,	-- Abyssal Queen Sha'rathra
							}),
						},
					}),
					q(43368, {	-- Champion: Brightwing
						sourceQuests = {
							42719,	-- Eye of Azshara: Cleansing the Dreamway
							43365,	-- The Cycle Continues
							42129,	-- The Pendant of Starlight
						},
						provider = { "n", 98008 },	-- Brightwing
						coord = { 39.6, 45.5, 715 },
						groups = { follower(645) },	-- Brightwing
					}),
					-- Chapter 3
					q(43403, {	-- Defending the Isles
						sourceQuests = {
							42046,	-- A New Beginning
							42047,	-- Champion: Hamuul Runetotem
							42048,	-- Champion: Mylune
						},
						provider = { "n", 103832 },	-- Keeper Remulos
						coord = { 44.8, 50.6, THE_DREAMGROVE },
					}),
					q(42365, {	-- Focusing the Energies
						sourceQuests = { 42046 },	-- A New Beginning
						qgs = {
							103832,	-- Keeper Remulos
							106250,	-- Keeper Remulos
						},
						coord = { 44.9, 50.0, THE_DREAMGROVE },
						groups = {
							objective(1, {	-- 0/3 Blood of Sargeras
								provider = { "i", 124124 },	-- Blood of Sargeras
							}),
						},
					}),
					q(91614, {	-- Focusing the Energies (Remix)
						sourceQuests = {
							42046,	-- A New Beginning
							42047,	-- Champion: Hamuul Runetotem
							42048,	-- Champion: Mylune
						},
						qgs = {
							103832,	-- Keeper Remulos
							106250,	-- Keeper Remulos
						},
						coord = { 44.9, 50.0, THE_DREAMGROVE },
						timeline = { ADDED_LEGION_REMIX, REMOVED_LEGION_REMIX_END },
					}),
					q(42049, {	-- Powering the Portal
						sourceQuests = {
							42046,	-- A New Beginning
							42047,	-- Champion: Hamuul Runetotem
							42048,	-- Champion: Mylune
						},
						provider = { "n", 103832 },	-- Keeper Remulos
						coord = { 44.9, 50.0, THE_DREAMGROVE },
						groups = {
							objective(1, {	-- 0/10 Shard of Nightmare
								provider = { "i", 137119 },	-- Shard of Nightmare
							}),
						},
					}),
					q(42051, {	-- Enter Nightmare
						sourceQuests = {
							43403,	-- Defending the Isles
							42365,	-- Focusing the Energies
							91614,	-- Focusing the Energies (Remix)
							42049,	-- Powering the Portal
						},
						sourceQuestNumRequired = 3,
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.7, 52.0, THE_DREAMGROVE },
						maps = { MOONGLADE },
					}),
					q(42050, {	-- Defenders of the Dream
						sourceQuests = { 42051 },	-- Enter Nightmare
						provider = { "n", 107163 },	-- Archdruid Hamuul Runetotem
						coord = { 61.2, 65.2, MALORNE_NIGHTMARE },
					}),
					q(42053, {	-- The War of Ancients
						sourceQuests = { 42050 },	-- Defenders of the Dream
						provider = { "n", 107132 },	-- Keeper Remulos
						coord = { 61.4, 65.6, MALORNE_NIGHTMARE },
						groups = {
							objective(1, {	-- 0/1 Yvelyn spoken to
								provider = { "n", 107166 },	-- Yvelyn
								coord = { 65.0, 62.4, MALORNE_NIGHTMARE },
							}),
							objective(2, {	-- 0/100% War of the Ancients won
								providers = {
									{ "n", 107140 },	-- Plague Imp
									{ "n", 107160 },	-- Fel Talon
									{ "n", 107161 },	-- Felhound
									{ "n", 107142 },	-- Felguard Legionnaire
									{ "n", 107144 },	-- Wrathguard
									{ "n", 107143 },	-- Infernal Siegebreaker
									{ "n", 106906 },	-- Archimonde
								},
							}),
						},
					}),
					q(42054, {	-- Archimonde, the Defiler
						sourceQuests = { 42053 },	-- The War of the Ancients
						qgs = {
							107132,	-- Keeper Remulos
							107212,	-- Emerald Dryad
							107213,	-- Guardian of the Dream
							107214,	-- Guardian of the Dream
							107215,	-- Guardian of the Dream
						},
						coord = { 61.6, 65.6, MALORNE_NIGHTMARE },
						groups = {
							objective(1, {	-- 0/1 Archimonde slain
								provider = { "n", 106906 },	-- Archimonde
								coord = { 27.0, 31.4, MALORNE_NIGHTMARE },
							}),
						},
					}),
					q(42055, {	-- The Demi-God's Return
						sourceQuests = { 42054 },	-- Archimonde, the Defiler
						provider = { "n", 106905 },	-- Malorne
						coord = { 66.1, 66.8, MALORNE_NIGHTMARE },
						groups = {
							objective(1, {	-- 0/1 Return to the Dreamgrove and receive Malorne's gift
								provider = { "n", 107448 },	-- Malorne
							}),
							i(139723),	-- Robes of the Dreamgrove
							title(327),	-- Archdruid <Name>
						},
					}),
					q(42056, {	-- Champion: Remulos
						sourceQuests = { 42055 },	-- The Demi-God's Return
						provider = { "n", 103832 },	-- Keeper Remulos
						coord = { 44.6, 50.2, THE_DREAMGROVE },
						groups = {
							follower(646),	-- Keeper Remulos
						},
					}),
					q(42432, {	-- The Emerald Nightmare: The Emerald Nightmare
						sourceQuests = { 42056 },	-- Champion: Remulos
						provider = { "n", 101195 },	-- Rensar Greathoof
						coords = {	-- Depends on the accepted quests, can be at one or both of the locations
							{ 32.6, 53.9, THE_DREAMGROVE },
							{ 44.7, 52.0, THE_DREAMGROVE },
						},
						groups = {
							objective(1, {	-- 0/1 Xavius slain
								provider = { "n", 103769 },	-- Xavius <Nightmare Lord>
							}),
						},
					}),
					q(43409, {	-- A Hero's Weapon
						sourceQuests = { 42056 },	-- Champion: Remulos
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.7, 52.0, THE_DREAMGROVE },
						groups = { spell(219663) },	-- Heroic Weapons [No item associated]
					}),
					-- Interlude
					q(46026, {	-- An Urgent Warning
						u = REMOVED_FROM_GAME,	-- supposedly removed in 7.2
					}),
					q(46027, {	-- Investigate the Broken Shore
						isBreadcrumb = true,
						u = REMOVED_FROM_GAME,	-- supposedly removed in 7.2
					}),
					-- 7.2.0
					q(44869, {	-- Talon Terror
						sourceQuests = {
							47137,	-- Champions of Legionfall
							-- #IF AFTER 7.2.0
							43409,	-- A Hero's Weapon
							-- #ELSE
							45998,	-- Investigate the Broken Shore
							-- #ENDIF
						},
						provider = { "n", 106299 },	-- Thisalee Crow
						coord = { 44.3, 51.5, THE_DREAMGROVE },
					}),
					q(44877, {	-- Attack on the Roost
						sourceQuest = 44869,	-- Talon Terror
						qgs = {
							115802,	-- Thisalee Crow
							119982,	-- Druid of the Talon
						},
						coord = { 40.9, 42.6, MOUNT_HYJAL },
						groups = {
							objective(1, {	-- 0/15 Legion invaders slain
								providers = {
									{ "n", 115758 },	-- Felbood Dreadblade
									{ "n", 115770 },	-- Felbood Legionnaire
									{ "n", 119976 },	-- Felsorrow Assailant
									{ "n", 115768 },	-- Hellish Imp
								},
								coords = {
									{ 41.6, 44.4, MOUNT_HYJAL },
									{ 41.6, 44.6, MOUNT_HYJAL },
									{ 40.0, 44.8, MOUNT_HYJAL },
									{ 41.6, 43.8, MOUNT_HYJAL },
								},
							}),
						},
					}),
					q(45532, {	-- Mother's Orders
						sourceQuest = 44869,	-- Talon Terror
						qgs = {
							115802,	-- Thisalee Crow
							119982,	-- Druid of the Talon
						},
						coord = { 40.9, 42.6, MOUNT_HYJAL },
						groups = {
							objective(1, {	-- 0/1 Mother Mirenda slain
								provider = { "n", 116624 },	-- Mother Mirenda
								coord = { 40.6, 43.6, MOUNT_HYJAL },
							}),
						},
					}),
					q(44888, {	-- Aviana's Grace
						sourceQuests = {
							44877,	-- Attack on the Roost
							45532,	-- Mother's Orders
						},
						qgs = {
							115802,	-- Thisalee Crow
							119982,	-- Druid of the Talon
						},
						coord = { 40.9, 42.6, MOUNT_HYJAL },
					}),
					q(44921, {	-- Lone Wolf
						sourceQuest = 44888,	-- Aviana's Grace
						provider = { "n", 115749 },	-- Aviana
						coord = { 44.3, 48.0, MOUNT_HYJAL },
					}),
					q(45498, {	-- Let Sleeping Dogs Lie
						sourceQuests = { 44921 },	-- Lone Wolf
						qgs = {
							120032,	-- Thisalee Crow
							120041,	-- Druid of the Talon
						},
						coord = { 68.0, 54.8, MOONGLADE },
						groups = {
							objective(1, {	-- 0/1 Goldrinn awoken
								provider = { "n", 115750 },	-- Goldrinn <Ancient>
								coord = { 69.4, 47.8, MOONGLADE },
							}),
						},
					}),
					q(45528, {	-- The Befouled Barrows
						sourceQuests = { 44921 },	-- Lone Wolf
						qgs = {
							120032,	-- Thisalee Crow
							120041,	-- Druid of the Talon
						},
						coord = { 68.0, 54.8, MOONGLADE },
						groups = {
							objective(1, {	-- 0/3 Legion Portal destroyed
								provider = { "n", 117109 },	-- Legion Portal
								coord = { 67.2, 44.8, MOONGLADE },
							}),
						},
					}),
					q(46924, {	-- The Wolf's Tale
						sourceQuests = {
							45498,	-- Let Sleeping Dogs Lie
							45528,	-- The Befouled Barrows
						},
						qgs = {
							120032,	-- Thisalee Crow
							120041,	-- Druid of the Talon
						},
						maps = { MOONGLADE },
						groups = {
							objective(1, {	-- 0/1 Goldrinn found
								provider = { "n", 115750 },	-- Goldrinn <Ancient>
								coord = { 69.4, 47.8, MOONGLADE },
							}),
						},
					}),
					q(45426, {	-- Nature's Advance
						sourceQuests = { 46924 },	-- The Wolf's Tale
						provider = { "n", 115750 },	-- Goldrinn <Ancient>
						coord = { 68.1, 55.3, MOONGLADE },
					}),
					q(46674, {	-- The Preservation of Nature
						sourceQuests = { 45426 },	-- Nature's Advance
						provider = { "n", 101195 },	-- Rensar Greathoof
						coord = { 44.6, 51.8, THE_DREAMGROVE },
					}),
					q(46676, {	-- Nature's Touch
						sourceQuests = { 46674 },	-- The Preservation of Nature
						qgs = {
							120070,	-- Thisalee Crow
							120084,	-- Druid of the Talon
						},
						coord = { 43.5, 58.3, BROKEN_SHORE },
						groups = {
							objective(1, {	-- 0/5 Injured Druid healed
								provider = { "n", 120104 },	-- Injured Druid
								coord = { 38.2, 44.8, BROKEN_SHORE },
							}),
						},
					}),
					q(46675, {	-- To Track a Demon
						sourceQuests = { 46674 },	-- The Preservation of Nature
						qgs = {
							120070,	-- Thisalee Crow
							120084,	-- Druid of the Talon
						},
						coord = { 43.5, 58.3, BROKEN_SHORE },
						groups = {
							objective(1, {	-- 0/3 Impsorrow Missive
								provider = { "i", 147282 },	-- Impsorrow Missive
								crs = {
									116518,	-- Felguard Legionnaire
									120031,	-- Felsorrow Conqueror
								},
							}),
						},
					}),
					q(46677, {	-- Prick of a Thistle
						sourceQuests = {
							46676,	-- Nature's Touch
							46675,	-- To Track a Demon
						},
						qgs = {
							120070,	-- Thisalee Crow
							120084,	-- Druid of the Talon
						},
						maps = { BROKEN_SHORE },
						groups = {
							objective(1, {	-- 0/1 Commander Katith'rax slain
								provider = { "n", 120095 },	-- Commander Katith'rax
								coord = { 32.2, 32.4, BROKEN_SHORE },
							}),
						},
					}),
					q(45425, {	-- Grovebound
						sourceQuests = { 46677 },	-- Prick of a Thistle
						qgs = {
							120070,	-- Thisalee Crow
							120084,	-- Druid of the Talon
						},
						maps = { BROKEN_SHORE },
					}),
					q(46044, {	-- Champion: Thisalee Crow
						sourceQuests = { 45425 },	-- Grovebound
						provider = { "n", 106299 },	-- Thisalee Crow
						coord = { 44.4, 51.5, THE_DREAMGROVE },
						groups = { follower(999) },	-- Thisalee Crow
					}),
					q(46317, {	-- Talon's Call
						sourceQuests = { 46044 },	-- Champion: Thisalee Crow
						provider = { "n", 118105 },	-- Grovewarden Proudhorn
						coord = { 43.6, 63.6, BROKEN_SHORE },
					}),
					q(46318, {	-- Defense of Aviana
						sourceQuests = { 46317 },	-- Talon's Call
						provider = { "n", 106299 },	-- Thisalee Crow
						coord = { 44.6, 51.4, THE_DREAMGROVE },
					}),
					q(46319, {	-- You Can't Take the Sky from Me
						sourceQuests = { 46318 },	-- Defense of Aviana
						provider = { "n", 106299 },	-- Thisalee Crow
						coord = { 31.1, 4.2, THE_DREAMGROVE },
						groups = {
							objective(1, {	-- 0/1 Corrupted Idol of Aviana
								provider = { "i", 146798 },	-- Corrupted Idol of Aviana
								coord = { 39.0, 28.6, AZSUNA },
								cr = 120771,	-- Infazzar the Shade
							}),
							--
							mount(231437),	-- Archdruid's Lunarwing Form (MOUNT!)
							mount(241857),	-- Archdruid's Lunarwing Form (MOUNT!)
						},
					}),
					-- Misc
					q(41413, {	-- What Could Go Wrong?
						qg = 98784,	-- Zen'kiki
						coord = { 59.1, 53.3, THE_DREAMGROVE },
					}),
					q(43879, {	-- Hitting the Books
						timeline = { REMOVED_7_3_0 },
					}),
					q(46141, {	-- Knowledge is Power
						timeline = { ADDED_7_1_5, REMOVED_7_3_0 },
					}),
					q(46154, {	-- Furthering Knowledge
						timeline = { ADDED_7_1_5, REMOVED_7_3_0 },
					}),
					q(46786, {	-- Further Advancement
						sourceQuests = { 46044 },	-- Champion: Thisalee Crow
						provider = { "n", 98002 },	-- Skylord Omnuron
						coord = { 52.6, 51.4, THE_DREAMGROVE },
						timeline = { ADDED_7_2_0 },
						groups = {
							objective(1, {	-- 0/1 Talk to Leafbeard the Storied
								provider = { "n", 97989 },	-- Leafbeard the Storied <Ancient of Lore>
								coord = { 33.2, 29.0, THE_DREAMGROVE },
							}),
						},
					}),
				}),
				n(SPECIAL, {
					-- TODO: Add garrisonTalentID
					q(44235, {	-- Essence of Fate
						provider = { "n", 110810 },	-- Almenis
						coord = { 41.0, 29.3, THE_DREAMGROVE },
					}),
					q(44237, {	-- Ancients of War
						qg = 111786,	-- Treant Sapling
						coord = { 43.2, 63.2, THE_DREAMGROVE },
					}),
				}),
				n(98000, {	-- Scouting Map
					groups = { i(139420) },	-- Wild Mushroom
					achievementID = 11217,
					modelScale = 2.25,
				}),
				n(TREASURES, {
					o_repeated({	-- Dreamberry
						coord = { 45.3, 62.9, THE_DREAMGROVE },
						groups = {
							o(253150),	-- Dreamberry
							o(253180),	-- Dreamberry
							i(140352),	-- Dreamberries
						},
					}),
					o_repeated({	-- Spirit Berries
						coord = { 45.6, 63.7, THE_DREAMGROVE },
						groups = {
							o(253157),	-- Spirit Berries
							o(253183),	-- Spirit Berries
							i(140347),	-- Spirit Berries
							i(140351),	-- Sunfruit
						},
					}),
					--[[ TODO: Artifact Appearance Quests Commented Out For Now
					o(253118, {	-- Dreamgrove Blossoms
						sp(220679, { i(139554) }),	-- Acorn of the Endless
					}),
					o(253176, {	-- G'Hanir Blossoms
						sp(220679, { i(139554) }),	-- Acorn of the Endless
					}),
					o(253161, {	-- Grove Vine
						sp(220679, { i(139554) }),	-- Acorn of the Endless
					}),
					o(253157, {	-- Spirit Berries
						sp(220679, { i(139554) }),	-- Acorn of the Endless
					}),
					o(253179, {	-- Sunblossom
						sp(220679, { i(139554) }),	-- Acorn of the Endless
					}),
					o(253181, {	-- Thornstalk
						sp(220679, { i(139554) }),	-- Acorn of the Endless
					}),
					--]]
				}),
				n(VENDORS, {
					n(112323, {	-- Amurra Thistledew <Proprietor>
						coord = { 40.0, 24.8, THE_DREAMGROVE },
						sym = {{"select","itemID",143727}},	-- Champion's Salute (TOY!)
						groups = {
							i(139728, {	-- Amice of the Dreamgrove
								cost = 5000000,	-- 500g
							}),
							i(140937, {	-- Archdruid's Armor Kit
								cost = { { "c", ORDER_RESOURCES, 2000 } },
							}),
							i(140967, {	-- Archdruid's Greater Armor Kit
								cost = { { "c", ORDER_RESOURCES, 4000 } },
							}),
							i(140966, {	-- Archdruid's Lesser Armor Kit
								cost = { { "c", ORDER_RESOURCES, 500 } },
							}),
							i(139730, {	-- Bracers of the Dreamgrove
								cost = 5000000,	-- 500g
							}),
							i(260581, {	-- Brazier of Elune (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 1500 } },
							}),
							i(251013, {	-- Cenarion Arch (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 2000 } },
							}),
							i(139729, {	-- Cord of the Dreamgrove
								cost = 5000000,	-- 500g
							}),
							i(140540),	-- Dreamgrove Blade
							i(140542),	-- Dreamgrove Spire
							i(250133, {	-- Dreamweaver Banner (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 1000 } },
							}),
							i(139725, {	-- Gloves of the Dreamgrove
								cost = 5000000,	-- 500g
							}),
							i(139726, {	-- Hood of the Dreamgrove
								cost = 5000000,	-- 500g
							}),
							i(139727, {	-- Leggings of the Dreamgrove
								cost = 5000000,	-- 500g
							}),
							i(140549),	-- Pillar of the Dreamgrove
							i(250111, {	-- Replica Tome of the Ancients (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 3000 } },
							}),
							i(139723, {	-- Robes of the Dreamgrove
								cost = 5000000,	-- 500g
							}),
							i(245550, {	-- Runed Dreamweaver Moonstone (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 500 } },
							}),
							i(139724, {	-- Sandals of the Dreamgrove
								cost = 5000000,	-- 500g
							}),
							i(250134, {	-- Seed of Ages Cutting (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 5000 } },
							}),
							i(246216, {	-- Sprouting Lamppost (DECOR!)
								timeline = { ADDED_11_2_7 },
								cost = { { "c", ORDER_RESOURCES, 500 } },
							}),
							i(136795),	-- Tome of the Wilds: Charm Woodland Creature (CI!)
							i(136794),	-- Tome of the Wilds: Flap (CI!)
							i(136789),	-- Tome of the Wilds: Mount Form (CI!)
							i(136790),	-- Tome of the Wilds: Track Beasts (CI!)
							i(136787),	-- Tome of the Wilds: Treant Form (CI!)
						},
					}),
					n(98059, {	-- Skysea Wanderer <Decor Specialist>
					coord = { 62.0, 36.8, THE_DREAMGROVE },
						groups = {
							i(284650, {	-- Dreamgrove Statue Of Balance (DECOR!)
								cost = { { "i", ORDER_RESOURCES, 350 } },
								timeline = { ADDED_12_1_7 },
							}),
							i(284648, {	-- Dreamgrove Statue Of Ferocity (DECOR!)
								cost = { { "i", ORDER_RESOURCES, 350 } },
								timeline = { ADDED_12_1_7 },
							}),
							i(284652, {	-- Dreamgrove Statue Of Regrowth (DECOR!)
								cost = { { "i", ORDER_RESOURCES, 350 } },
								timeline = { ADDED_12_1_7 },
							}),
							i(284646, {	-- Dreamgrove Statue Of Tenacity (DECOR!)
								cost = { { "i", ORDER_RESOURCES, 350 } },
								timeline = { ADDED_12_1_7 },
							}),
						},
					}),
				}),
				m(715, bubbleDown({classes = { DRUID }},{	-- Emerald Dreamway
					icon = 135745,	-- Dream Portal Icon
					groups = {
						n(DAILY_DREAMWAY_EVENT_ROLL, {
							questID = 44326,	-- "daily dreamway event roll" on WoWHead
							isDaily = true,
							groups = {
								n(DUSKWOOD_ACTIVE, {
									questID = 44329,	-- Owlcat Stone Activate [Duskwood]
									sourceQuest = 44326,	-- Daily Dreamway Event Roll
									coords = {
										{ 42.0, 38.0, DUSKWOOD },
										{ 43.0, 38.0, DUSKWOOD },
										{ 43.7, 41.9, DUSKWOOD },
										{ 44.0, 35.0, DUSKWOOD },
										{ 45.0, 36.0, DUSKWOOD },
										{ 45.0, 45.0, DUSKWOOD },
										{ 46.0, 36.5, DUSKWOOD },
										{ 47.3, 35.9, DUSKWOOD },
										{ 48.6, 31.7, DUSKWOOD },
										{ 48.0, 44.0, DUSKWOOD },
										{ 48.9, 38.7, DUSKWOOD },
										{ 50.0, 41.0, DUSKWOOD },
										{ 50.7, 44.9, DUSKWOOD },
										{ 50.8, 45.0, DUSKWOOD },
										{ 51.0, 41.0, DUSKWOOD },
										{ 51.0, 43.0, DUSKWOOD },
									},
									isDaily = true,
								}),
								n(FERALAS_ACTIVE, {
									questID = 44327,	-- Owlcat Stone Activate [Feralas]
									sourceQuest = 44326,	-- Daily Dreamway Event Roll
									coords = {
										{ 48.0, 6.0, FERALAS },
										{ 48.0, 10.0, FERALAS },
										{ 49.5, 4.4, FERALAS },
										{ 49.0, 11.0, FERALAS },
										{ 49.4, 12.0, FERALAS },
										{ 50.8, 4.4, FERALAS },
										{ 50.0, 11.0, FERALAS },
										{ 50.0, 15.0, FERALAS },
										{ 50.1, 15.9, FERALAS },
										{ 51.5, 5.3, FERALAS },
										{ 51.0, 10.0, FERALAS },
										{ 51.3, 15.5, FERALAS },
										{ 52.0, 6.0, FERALAS },
										{ 52.0, 10.0, FERALAS },
										{ 52.8, 15.4, FERALAS },
										{ 53.8, 14.9, FERALAS },
										{ 54.0, 6.0, FERALAS },
										{ 54.0, 7.8, FERALAS },
										{ 54.3, 10.3, FERALAS },
										{ 54.0, 12.9, FERALAS },
										{ 54.0, 15.0, FERALAS },
									},
									isDaily = true,
								}),
								n(THE_HINTERLANDS_ACTIVE, {
									questID = 44328,	-- Owlcat Stone Activate [Hinterlands]
									sourceQuest = 44326,	-- Daily Dreamway Event Roll
									coords = {
										{ 57.0, 34.0, THE_HINTERLANDS },
										{ 58.1, 18.1, THE_HINTERLANDS },
										{ 58.3, 29.1, THE_HINTERLANDS },
										{ 58.6, 32.1, THE_HINTERLANDS },
										{ 59.6, 25.5, THE_HINTERLANDS },
										{ 60.0, 28.0, THE_HINTERLANDS },
										{ 60.0, 29.0, THE_HINTERLANDS },
										{ 60.0, 33.0, THE_HINTERLANDS },
										{ 63.9, 31.7, THE_HINTERLANDS },
										{ 64.0, 24.0, THE_HINTERLANDS },
										{ 64.0, 32.0, THE_HINTERLANDS },
										{ 66.9, 20.5, THE_HINTERLANDS },
										{ 66.0, 37.2, THE_HINTERLANDS },
										{ 66.0, 38.0, THE_HINTERLANDS },
										{ 67.0, 31.0, THE_HINTERLANDS },
										{ 68.0, 24.0, THE_HINTERLANDS },
										{ 68.8, 25.0, THE_HINTERLANDS },
										{ 68.9, 32.4, THE_HINTERLANDS },
										{ 68.0, 36.0, THE_HINTERLANDS },
									},
									isDaily = true,
								}),
							},
						}),
						n(DUSKWOOD_ACTIVATED, {
							questID = 44330,	-- Owlcat Stone Touched [Duskwood]
							sourceQuests = { 44329 },	-- Owlcat Stone Activate [Duskwood]
						}),
						n(FERALAS_ACTIVATED, {
							questID = 44331,	-- Owlcat Stone Touched [Feralas]
							sourceQuests = { 44327 },	-- Owlcat Stone Activate [Feralas]
						}),
						n(THE_HINTERLANDS_ACTIVATED, {
							questID = 44332,	-- Owlcat Stone Touched [Hinterlands]
							sourceQuests = { 44328 },	-- Owlcat Stone Activate [Hinterlands]
						}),
						n(113663, {	-- Ela'lothen <The Moonspirit>
							description = TURN_ON_SHOW_INCOMPLETE_QUESTS_TO_SEE_WHICH_DESCRIPTION,
							sourceQuests = { 44330, 44331, 44332 },
							groups = {
								i(139552, {	-- Feather of the Moonspirit
									artifact(830),	-- Feral Druid Hidden Artifact Appearance
								}),
							},
						}),
					},
				})),
			},
		})),
	}),
}))

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.LEGION, {
	n(CLASS_HALL, {
		cl(DRUID, bubbleDownSelf({ classes = { DRUID } }, {
			q(42513),	-- Ashamane's Fall - landing and approaching RPing NPCs at the start of "The Shrine of Ashamane" (questID 42428)
			q(41885),	-- Naralex Kneel Seen - drinking the potion while next to Naralex during "In Deep Slumber" (questID 41436)
			q(41194),	-- Remulos Tracker - entering the Emerald Dreamway for the first time
			q(44236),	-- Essence of Fate - completed with quest 44235
			q(41412),	-- The Retreat - completed with quest 41413
			q(44642),	-- Tracking Quest: 7.0 Class Hall - Druid - Pacing Mission 1A - completed the "Sampling the Nightmare" mission
			q(42360),	-- Tracking Quest: Chose Broll - part of "Defenders of the Dream" (questID 42050)
			q(42361),	-- Tracking Quest: Chose Sylendra - part of "Defenders of the Dream" (questID 42050)
			q(42362),	-- Tracking Quest: Chose Zen'tabra - part of "Defenders of the Dream" (questID 42050)
			q(42363),	-- Tracking Quest: Chose Mylune - part of "Defenders of the Dream" (questID 42050)
			q(43353),	-- Tracking Quest: Celestine of the Harvest - completed the "Gathering the Dreamweavers: Celestine of the Harvest" mission
			q(43354),	-- Tracking Quest: Thisalee Crow - completed the "Gathering the Dreamweavers: Thisalee Crow" mission
			q(43355),	-- Tracking Quest: Matoclaw - completed the "Gathering the Dreamweavers: Matoclaw" mission
			q(43356),	-- Tracking Quest: Talza - completed the "Gathering the Dreamweavers: Talza" mission
			q(43357),	-- Tracking Quest: Graham Silverclaw - completed the "Gathering the Dreamweavers: Graham Silverclaw" mission
		})),
	}),
}));
