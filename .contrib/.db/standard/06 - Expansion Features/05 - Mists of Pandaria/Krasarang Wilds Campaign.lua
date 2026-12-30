-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local THE_CAMPAIGN_BEGINS_IN_FRONT_OF_SHRINE_OF_DESCRIPTION = createLocalizationString({
	readable = "The campaign begins in front of Shrine of Seven Stars/Shrine of Two Moons in Vale of Et...",
	constant = "THE_CAMPAIGN_BEGINS_IN_FRONT_OF_SHRINE_OF_DESCRIPTION",
	export = true,
	text = {
		en = "The campaign begins in front of Shrine of Seven Stars/Shrine of Two Moons in Vale of Eternal Blossoms.\n\nThe campaign is very segmented and whenever the questline abandones you around the world, you will find the continuation in Domination Point/Lion's Landing when it is available.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "战役从锦绣谷的七星殿/双月殿前开始。\n\n战役流程非常零散，每当任务线在世界上某个地方中断时，只要统御岗哨/雄狮港有后续任务，你就能在那里找到。",
		-- TODO: tw = "",
	},
});
local DO_NOT_IGNORE_THE_FIRST_OBJECTIVE_YOU_ARE_DESCRIPTION = createLocalizationString({
	readable = "Do not ignore the first objective - you are required to buy the portal reagents from Pr...",
	constant = "DO_NOT_IGNORE_THE_FIRST_OBJECTIVE_YOU_ARE_DESCRIPTION",
	export = true,
	text = {
		en = "Do not ignore the first objective - you are required to buy the portal reagents from Proveditor Grantley and use the portal!",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "不要忽略第一个目标——你必须从军需官格兰特利处购买传送门材料并使用传送门！",
		-- TODO: tw = "",
	},
});
local IF_YOU_LEAVE_BEFORE_COMPLETING_THIS_QUEST_YOU_DESCRIPTION = createLocalizationString({
	readable = "If you leave before completing this quest, you may need to abandon it and pick it near...",
	constant = "IF_YOU_LEAVE_BEFORE_COMPLETING_THIS_QUEST_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "If you leave before completing this quest, you may need to abandon it and pick it near the east gate of Darnassus rather than returning to where you originally picked it up.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你在完成任务前离开，可能需要放弃该任务，并到达纳苏斯东门附近重新接取，而不是回到最初接取任务的地方。",
		-- TODO: tw = "",
	},
});
local TO_BE_ABLE_TO_PICK_UP_THIS_QUEST_DESCRIPTION = createLocalizationString({
	readable = "To be able to pick up this quest, head to Domination Point in Krasarang Wilds and take...",
	constant = "TO_BE_ABLE_TO_PICK_UP_THIS_QUEST_DESCRIPTION",
	export = true,
	text = {
		en = "To be able to pick up this quest, head to Domination Point in Krasarang Wilds and take the flightpath back to Dalaran.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要接取此任务，请前往卡桑琅丛林的统御岗哨，然后乘坐飞行路线返回达拉然。",
		-- TODO: tw = "",
	},
});
local BE_AWARE_THAT_ANY_ABILITIES_WILL_DECLOAK_YOU_DESCRIPTION = createLocalizationString({
	readable = "Be aware that ANY abilities will decloak you. Your destination is the burrow under Cena...",
	constant = "BE_AWARE_THAT_ANY_ABILITIES_WILL_DECLOAK_YOU_DESCRIPTION",
	export = true,
	text = {
		en = "Be aware that ANY abilities will decloak you. Your destination is the burrow under Cenarion Enclave, accessed at coords 38.9, 33.1.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "请注意，使用任何技能都会使你解除隐形。你的目的地是塞纳里奥区下方的洞穴，入口坐标为 38.9, 33.1。",
		-- TODO: tw = "",
	},
});
local USING_THE_RODENT_CRATE_WILL_SPAWN_SUMPRUSH_RODENTS_DESCRIPTION = createLocalizationString({
	readable = "Using the Rodent Crate will spawn 5-7 Sumprush Rodents in the surrounding area. Any pla...",
	constant = "USING_THE_RODENT_CRATE_WILL_SPAWN_SUMPRUSH_RODENTS_DESCRIPTION",
	export = true,
	text = {
		en = "Using the Rodent Crate will spawn 5-7 Sumprush Rodents in the surrounding area. Any players may engage in battle with these wild pets, not just the user of the item.|r",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用啮齿动物箱会在周围区域生成 5-7 只沼泽鼠。任何玩家都可以与这些野生宠物作战，而不只是物品使用者。|r",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.MOP, applyclassicphase(MOP_PHASE_LANDFALL, {
	n(KRASARANG_WILDS_CAMPAIGN, {
		description = THE_CAMPAIGN_BEGINS_IN_FRONT_OF_SHRINE_OF_DESCRIPTION,
		aqd = {
			icon = 464076,
		},
		hqd = {
			icon = 464078,
		},
		maps = { KRASARANG_WILDS },
		timeline = { ADDED_5_1_0 },
		groups = {
			n(ACHIEVEMENTS, {
				h(ach(8206)),	-- Dominance Offensive
				h(ach(7929, {	-- Dominance Offensive Campaign
					crit(22438),	-- Domination Point
					crit(22439),	-- The Voice of the Gods
					crit(22440),	-- The Horde Is Family
					crit(22441),	-- Blood For Blood (Ancient Guardians)
					crit(22442),	-- Blood For Blood (Bloodlines)
					crit(22443),	-- Blood For Blood (The Korune)
					crit(22448),	-- The Korune
					crit(22449),	-- Pride
					crit(22450),	-- Rise of the Blood Elves
					crit(22451),	-- Secrets of the Past
					crit(22452),	-- The Divine Bell
					crit(22453),	-- The Darnassus Operation
					crit(22539),	-- The Purge of Dalaran
					crit(22454),	-- Breath of Darkest Shadow
				})),
				ach(7932, {	-- I'm In Your Base, Killing Your Dudes
					crit(22455, {	-- Champion of Arms slain (Alliance)
						coord = { 13.5, 54.8, KRASARANG_WILDS },	-- Kar Warmaker
						provider = { "n", 68321 },	-- Kar Warmaker
						races = ALLIANCE_ONLY,
					}),
					crit(22457, {	-- Champion of the Shadows slain (Alliance)
						coord = { 12.8, 64.7, KRASARANG_WILDS },	-- Ubunti the Shade
						provider = { "n", 68320 },	-- Ubunti the Shade
						races = ALLIANCE_ONLY,
					}),
					crit(22459, {	-- Champion of the Light slain (Alliance)
						coord = { 9.68, 54.4, KRASARANG_WILDS },	-- Muerta
						provider = { "n", 68322 },	-- Muerta
						races = ALLIANCE_ONLY,
					}),
					crit(22456, {	-- Champion of Arms slain (Horde)
						coord = { 89.5, 22.7, KRASARANG_WILDS },	-- Dalan Nightbreaker
						provider = { "n", 68318 },	-- Dalan Nightbreaker
						races = HORDE_ONLY,
					}),
					crit(22458, {	-- Champion of the Shadows slain (Horde)
						coord = { 89.1, 26.8, KRASARANG_WILDS },	-- Mavis Harms
						provider = { "n", 68317 },	-- Mavis Harms
						races = HORDE_ONLY,
					}),
					crit(22460, {	-- Champion of the Light slain (Horde)
						coord = { 92.2, 24.8, KRASARANG_WILDS },	-- Disha Fearwarden
						provider = { "n", 68319 },	-- Disha Fearwarden
						races = HORDE_ONLY,
					}),
				}),
				a(ach(8205)),	-- Operation: Shieldwall
				a(ach(7928, {	-- Operation: Shieldwall Campaign [Not entered to Pandaria Outdoor Zones files, these criteria are spread over not only the Pandaria zones but also Classic]
					crit(22424),	-- Lion's Landing
					crit(22425),	-- The Man With a Thousand Faces
					crit(22426),	-- The Voice of the Gods
					crit(22427),	-- Jaina's Hope
					crit(22428),	-- The Korune
					crit(22430),	-- The Korune
					crit(22431),	-- Heart of the Alliance
					crit(22432),	-- Secrets of the Past
					crit(22434),	-- The Divine Bell
					crit(22538),	-- The Purge of Dalaran
					crit(22433),	-- An Ancient Ally
					crit(22436),	-- In Search of Harmony
					crit(22735),	-- In Search of Harmony
					crit(22437),	-- Breath of Darkest Shadow
				})),
			}),
			n(FACTIONS, {
				faction(FACTION_DOMINANCE_OFFENSIVE, {	-- Dominance Offensive
					races = HORDE_ONLY,
					icon = 464078,
				}),
				faction(FACTION_OPERATION_SHIELDWALL, {	-- Operation: Shieldwall
					races = ALLIANCE_ONLY,
					icon = 464076,
				}),
			}),
			n(RARES, {
				n(68318, {	-- Dalan Nightbreaker
					questID = 34062,
					isDaily = true,
					races = HORDE_ONLY,
					coord = { 89.5, 22.7, KRASARANG_WILDS },	-- manually verified October 19, 2020
					groups = {
						i(93227, {	-- Blood-Soaked Invitation
							timeline = { REMOVED_6_0_2 },
						}),
						i(92783),	-- Mark of the Hardened Grunt
					},
				}),
				n(68319, {	-- Disha Fearwarden
					questID = 34061,
					isDaily = true,
					races = HORDE_ONLY,
					coord = { 92.2, 24.8, KRASARANG_WILDS },	-- manually verified October 19, 2020
					groups = {
						i(93227, {	-- Blood-Soaked Invitation
							timeline = { REMOVED_6_0_2 },
						}),
						i(92787),	-- Horde Insignia of Conquering
					},
				}),
				n(68321, {	-- Kar Warmaker
					coord = { 13.5, 54.8, KRASARANG_WILDS },	-- manually verified October 19, 2020
					races = ALLIANCE_ONLY,
					groups = {
						i(93194, {	-- Blood-Soaked Invitation
							timeline = { REMOVED_6_0_2 },
						}),
						i(92782),	-- Steadfast Footman's Medallion
					},
				}),
				n(68317, {	-- Mavis Harms
					questID = 34060,
					isDaily = true,
					coord = { 89.1, 26.8, KRASARANG_WILDS },	-- manually verified October 19, 2020
					races = HORDE_ONLY,
					groups = {
						i(93227, {	-- Blood-Soaked Invitation
							timeline = { REMOVED_6_0_2 },
						}),
						i(92785),	-- Kor'kron Book of Hurting
					},
				}),
				n(68322, {	-- Muerta
					coord = { 9.68, 54.4, KRASARANG_WILDS },	-- manually verified October 19, 2020
					races = ALLIANCE_ONLY,
					groups = {
						i(92786),	-- Alliance Insignia of Conquering
						i(93194, {	-- Blood-Soaked Invitation
							timeline = { REMOVED_6_0_2 },
						}),
					},
				}),
				n(68320, {	-- Ubunti the Shade
					coord = { 12.8, 64.7, KRASARANG_WILDS },	-- manually verified October 19, 2020
					races = ALLIANCE_ONLY,
					groups = {
						i(93194, {	-- Blood-Soaked Invitation
							timeline = { REMOVED_6_0_2 },
						}),
						i(92784),	-- SI:7 Operative's Manual
					},
				}),
			}),
			n(QUESTS, {
				n(FACTION_HEADER_ALLIANCE, bubbleDown({ races = ALLIANCE_ONLY }, {
					q(32172, {	-- A Colossal Victory
						sourceQuests = { 32186 },	-- Beastmaster's Quarry: The Crab
						qg = 67558,	-- Huntsman Blake (summons the mob for you to kill)
						coord = { 88.3, 14.0, KRASARANG_WILDS },
						isDaily = true,
						crs = { 67557 },	-- Colossal Viseclaw (killing the mob procs the quest)
					}),
					q(32143, {	-- A Kind of Magic
						sourceQuest = 32109,	-- Lion's Landing
						qg = 67976,	-- Tinkmaster Overspark
						coord = { 16.0, 78.8, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32247, {	-- A King Among Men
						sourceQuest = 32246,	-- Meet the Scout
						qgs = {
							68392,	-- King Varian Wrynn
							68399,	-- 7th Legion Champion
						},
						coord = { 89.9, 24.5, KRASARANG_WILDS },
						groups = {
							objective(1, {	-- 0/25 Horde slain
								providers = {
									{ "n", 68332 },	-- Horde Raider
									{ "n", 68333 },	-- Horde Priest
									{ "n", 68334 },	-- Horde Hunter
								},
								coords = {
									{ 79.6, 25.0, KRASARANG_WILDS },
									{ 80.2, 17.6, KRASARANG_WILDS },
								},
							}),
							objective(2, {	-- 0/1 Marshal Troteman found
								provider = { "n", 68331 },	-- Marshal Troteman
								coord = { 79.6, 25.0, KRASARANG_WILDS },
							}),
							objective(3, {	-- 0/1 Hilda Hornswaggle found
								provider = { "n", 68312 },	-- Hilda Hornswaggle <Explorers' League>
								coord = { 80.4, 17.6, KRASARANG_WILDS },
							}),
						},
					}),
					q(32377, {	-- A Kor'kron In Our Midst
						sourceQuest = 32370,	-- The Kun-Lai Expedition
						qg = 68375,	-- Agent Connelly
						coord = { 65.1, 60.8, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Kor'kron Disguise
								provider = { "i", 92766 },	-- Kor'kron Disguise
							}),
							objective(2, {	-- 0/1 Kor'kron Helmet
								provider = { "i", 92763 },	-- Kor'kron Helmet
								coord = { 61.4, 57.4, KUN_LAI_SUMMIT },
								cr = 68367,	-- Kor'kron Reaver
							}),
							objective(3, {	-- 0/1 Kor'kron Armor
								provider = { "i", 92764 },	-- Kor'kron Armor
								coord = { 61.4, 57.4, KUN_LAI_SUMMIT },
								cr = 68369,	-- Kor'kron Honor Guard
							}),
							objective(4, {	-- 0/1 Kor'kron Boots
								provider = { "i", 92765 },	-- Kor'kron Boots
								coord = { 61.8, 57.8, KUN_LAI_SUMMIT },
								cr = 68368,	-- Kor'kron Scout
							}),
						},
					}),
					q(32248, {	-- A Little Patience
						sourceQuest = 32109,	-- Lion's Landing
						qg = 67940,	-- Admiral Taylor
						coord = { 89.5, 32.6, KRASARANG_WILDS },
						maps = { 487 },	-- A Little Patience
						lvl = 90,	-- 15
					}),
					q(32170, {	-- Ancient's Fall
						sourceQuest = 32184,	-- Beastmaster's Quarry: The Crane
						qg = 67558,	-- Huntsman Blake (summons the mob for you to kill)
						coord = { 88.8, 13.6, KRASARANG_WILDS },
						isDaily = true,
						crs = { 67555 },	-- Ancient Bloodcrown Crane (killing the mob procs the quest)
					}),
					q(32452, {	-- And Then There Were Goblins
						sourceQuest = 32109,	-- Lion's Landing
						qg = 68908,	-- Amber Kearnen
						coord = { 94.7, 28.3, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32315, {	-- Anduin's Plea
						sourceQuests = {
							32194,	-- Bad Blood
							32243,	-- The Source of Korune Power
						},
						qg = 67940,	-- Admiral Taylor
						coord = { 94.5, 28.4, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, HONORED+10750 },
						groups = {
							objective(1, {	-- 0/1 Take Fennie's Kite to the Shrine of Seven Stars
								provider = { "n", 68744 },	-- Fennie's Kite
							}),
						},
					}),
					q(32148, {	-- Attack! Move!
						sourceQuest = 32109,	-- Lion's Landing
						qg = 67631,	-- Marshal Troteman
						coord = { 89.6, 33.1, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/12 Dominance Shaman or Raider slain
								providers = {
									{ "n", 67602 },	-- Dominance Shaman
									{ "n", 67826 },	-- Dominance Raider
								},
								coords = {
									{ 79.8, 27.2, KRASARANG_WILDS },
									{ 77.4, 22.2, KRASARANG_WILDS },
								},
							}),
						},
					}),
					q(32194, {	-- Bad Blood
						sourceQuest = 32193,	-- To Mogujia
						qg = 67734,	-- Sarannha Skyglaive
						coord = { 59.9, 75.4, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/5 Korune Artifact
								provider = { "i", 93189 },	-- Korune Artifact
								crs = {
									67804,	-- Dominance Mage
									67805,	-- Dominance Knight
									67806,	-- Silvermoon Runeseeker <The Reliquary>
								},
							}),
						},
					}),
					q(32166, {	-- Beastmaster's Hunt: The Crab
						qs = 91856,	-- Sturdy Crab Crate (QS!)
						coord = { 94.4, 29.3, KRASARANG_WILDS },	-- location of NPC from which to purchase
						isDaily = true,
						groups = {
							objective(1, {	-- 0/30 Funky Rotten Fish
								provider = { "i", 91817 },	-- Funky Rotten Fish
								coord = { 51.6, 89.0, KRASARANG_WILDS },
								cr = 60358,	-- Unga Villager
							}),
						},
					}),
					q(32164, {	-- Beastmaster's Hunt: The Crane
						qs = 91854,	-- Sturdy Crane Snare (QS!)
						coord = { 94.4, 29.3, KRASARANG_WILDS },	-- location of NPC from which to purchase
						isDaily = true,
						groups = {
							objective(1, {	-- 0/5 Pristine Golden Crownfeather
								provider = { "i", 91814 },	-- Pristine Golden Crownfeather
								coord = { 32.0, 76.4, KRASARANG_WILDS },
								cr = 60616,	-- Child of Chi-Ji
							}),
							objective(2, {	-- 0/1 Pristine Jet Crownfeather
								provider = { "i", 91815 },	-- Pristine Jet Crownfeather
								coord = { 65.6, 47.4, KRASARANG_WILDS },
								cr = 59763,	-- Great Crane
							}),
						},
					}),
					q(32165, {	-- Beastmaster's Hunt: The Tiger
						qs = 91855,	-- Sturdy Tiger Trap (QS!)
						coord = { 94.4, 29.3, KRASARANG_WILDS },	-- location of NPC from which to purchase
						isDaily = true,
						groups = {
							objective(1, {	-- 0/25 Unbruised Yak Haunch
								provider = { "i", 91816 },	-- Unbruised Yak Haunch
								crs = {
									66549,	-- Wasteland Yak
									66587,	-- Pengsong
									66595,	-- Wasteland Calf
								},
							}),
						},
					}),
					q(32186, {	-- Beastmaster's Quarry: The Crab
						sourceQuest = 32166,	-- Beastmaster's Hunt: The Crab
						qg = 67508,	-- Colossal Viseclaw
						coord = { 58.7, 38.7, KRASARANG_WILDS },
						isDaily = true,
						qi = 91836,	-- Colossal Viseclaw (PQI!)
					}),
					q(32184, {	-- Beastmaster's Quarry: The Crane
						sourceQuest = 32164,	-- Beastmaster's Hunt: The Crane
						qg = 67503,	-- Ancient Bloodcrown Crane
						coord = { 40.3, 60.0, KRASARANG_WILDS },
						isDaily = true,
						qi = 91834,	-- Ancient Bloodcrown Crane (PQI!)
					}),
					q(32185, {	-- Beastmaster's Quarry: The Tiger
						sourceQuest = 32165,	-- Beastmaster's Hunt: The Tiger
						qg = 67498,	-- Krasari Elder
						coord = { 12.9, 37.7, KRASARANG_WILDS },
						isDaily = true,
						qi = 91835,	-- Krasari Elder (PQI!)
					}),
					q(32401, {	-- Breath of Darkest Shadow
						sourceQuest = 32400,	-- The Bell Speaks
						qg = 68939,	-- Anduin Wrynn
						coord = { 56.3, 34.2, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Ishi slain
								provider = { "n", 68936 },	-- Ishi <Blademaster>
								coord = { 55.8, 32.0, KUN_LAI_SUMMIT },
							}),
						},
					}),
					q(32383, {	-- Bugging Out
						sourceQuest = 32382,	-- He's In Deep
						qg = 68417,	-- Cousin Goottooth
						coord = { 59.2, 84.3, KUN_LAI_SUMMIT },
						qi = 92950,	-- Grummle Disguise Kit (PQI!)
						groups = {
							objective(1, {	-- 0/1 Large Tent bugged
								provider = { "n", 68484 },	-- Large Tent
							}),
							objective(2, {	-- 0/1 Small Tents bugged
								provider = { "n", 68487 },	-- Small Tents
							}),
							objective(3, {	-- 0/1 Supplies Bugged
								provider = { "n", 68488 },	-- Supplies
							}),
						},
					}),
					q(32154, {	-- Burn Out!
						sourceQuest = 32109,	-- Lion's Landing
						qg = 68166,	-- Sully "The Pickle" McLeary
						coord = { 16.3, 77.9, KRASARANG_WILDS },
						isDaily = true,
						qi = 93187,	-- Unstable Explosive (PQI!)
						groups = {
							objective(1, {	-- 0/1 Northeastern Fuel Tank destroyed
								provider = { "n", 68784 },	-- Northeastern Fuel Tank
							}),
							objective(2, {	-- 0/1 Northern Fuel Tank destroyed
								provider = { "n", 68785 },	-- Northern Fuel Tank
							}),
							objective(3, {	-- 0/1 Northwestern Fuel Tank destroyed
								provider = { "n", 68786 },	-- Northwestern Fuel Tank
							}),
						},
					}),
					q(32420, {	-- Cashing Out
						sourceQuest = 32416,	-- Jaina's Resolution
						qg = 68687,	-- Vereesa Windrunner
						coord = { 34.5, 48.7, 501 },
						groups = {
							objective(1, {	-- 0/1 Magister Brasael slain
								provider = { "n", 68751 },	-- Magister Brasael <Legacy Justice Quartermaster>
							}),
						},
					}),
					q(32414, {	-- Darnassus Attacked?
						sourceQuest = 32394,	-- The Divine Bell
						qg = 67940,	-- Admiral Taylor
						coord = { 94.4, 28.4, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, REVERED+8600 },
						groups = {
							objective(1, {	-- 0/1 Speak with Seamus Goldenkicks
								provider = { "n", 67848 },	-- Seamus Goldenkicks <Portal-Mage>
								coord = { 89.0, 33.6, KRASARANG_WILDS },
							}),
						},
					}),
					q(32446, {	-- Dis-Assembly Required
						sourceQuest = 32109,	-- Lion's Landing
						qg = 68166,	-- Sully "The Pickle" McLeary
						coord = { 16.3, 77.9, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/6 Scrap Metal
								providers = {
									{ "i", 93180 },	-- Re-Configured Remote (QI!)
									{ "i", 93179 },	-- Scrap Metal (QI!)
								},
								cr = 67285,	-- Jungle Shredder
							}),
						},
					}),
					q(32145, {	-- Don't Lose Your Head
						sourceQuests = { 32143 },	-- A Kind of Magic
						qg = 67528,	-- Sully "The Pickle" McLeary
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Or'Dac slain
								provider = { "n", 67435 },	-- Or'Dac <Brackenwall Emisary>
								coord = { 10.8, 58.2, KRASARANG_WILDS },
							}),
							objective(2, {	-- 0/1 Stone Guard Ruk'Ra slain
								provider = { "n", 67429 },	-- Stone Guard Ruk'Ra
								coord = { 13.2, 57.8, KRASARANG_WILDS },
							}),
							objective(3, {	-- 0/1 Chief Bombgineer Snicklefritz slain
								provider = { "n", 67427 },	-- Chief Bombgineer Snicklefritz
								coord = { 13.2, 56.4, KRASARANG_WILDS },
							}),
						},
					}),
					q(32171, {	-- End of an Elder
						sourceQuests = { 32185 },	-- Beastmaster's Quarry: The Tiger
						qg = 67558,	-- Huntsman Blake (summons the mob for you to kill)
						coord = { 88.3, 14.0, KRASARANG_WILDS },
						isDaily = true,
						crs = { 67556 },	-- Krasari Elder (killing the mob procs the quest)
					}),
					q(32347, {	-- Eviction Notice
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 68275,	-- Hilda Hornswaggle
						coord = { 31.0, 27.9, 419 },	-- Ruins of Ogudei
						isDaily = true,
						groups = {
							objective(1, {	-- 0/10 Reliquary slain
								providers = {
									{ "n", 67861 },	-- Reliquary Scout <Reliquary>
									{ "n", 68114 },	-- Reliquary Mage <Reliquary>
									{ "n", 68126 },	-- Reliquary Blood Knight <Reliquary>
									{ "n", 68308 },	-- Reliquary Commander <Reliquary>
								},
							}),
						},
					}),
					q(32146, {	-- Hammer to Fall
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 67386,	-- Sky Admiral Rogers
						coord = { 15.9, 78.5, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/5 Heavy Mook slain
								provider = { "n", 67399 },	-- Heavy Mook
								coord = { 10.6, 56.8, KRASARANG_WILDS },
							}),
						},
					}),
					q(32382, {	-- He's In Deep
						sourceQuests = { 32426 },	-- Stirred, Not Shaken
						qg = 67940,	-- Admiral Taylor
						coord = { 94.4, 28.4, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, FRIENDLY+4900 },
						qi = 92950,	-- Grummle Disguise Kit (PQI!)
						groups = {
							objective(1, {	-- 0/1 Take Fennie's Kite to Kun-Lai Summit
								provider = { "n", 68742 },	-- Fennie's Kite
							}),
						},
					}),
					q(32397, {	-- He Won't Even Miss It
						sourceQuests = { 32382 },	-- He's In Deep
						qg = 68417,	-- Cousin Goottooth
						coord = { 59.2, 84.3, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Garrosh distracted
								provider = { "i", 92950 },	-- Grummle Disguise Kit
							}),
							objective(2, {	-- 0/1 Weathered Journal
								providers = {
									{ "i", 92804 },	-- Weathered Journal
									{ "o", 216664 },	-- Weathered Journal
								},
								coord = { 58.3, 84.2, KUN_LAI_SUMMIT },
							}),
						},
					}),
					q(32316, {	-- Heart Of The Alliance
						sourceQuests = { 32315 },	-- Anduin's Plea
						qg = 67948,	-- Anduin Wrynn
						coord = { 66.6, 34.1, SHRINE_OF_SEVEN_STARS_THE_IMPERIAL_EXCHANGE },
						groups = {
							objective(1, {	-- 0/6 Sha-Touched Footman saved
								provider = { "n", 68006 },	-- Sha-Touched Footman
							}),
						},
					}),
					q(32153, {	-- Hero Killer
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 67631,	-- Marshal Troteman
						coord = { 89.6, 33.1, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Horde Hero slain
								provider = { "n", 67646 },	-- Mazuru <Blademaster>
								coord = { 79.6, 28.2, KRASARANG_WILDS },
							}),
						},
					}),
					q(32119, {	-- It Is A Mystery
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 68275,	-- Hilda Hornswaggle
						coord = { 31.0, 27.9, 419 },	-- Ruins of Ogudei
						isDaily = true,
					}),
					q(32156, {	-- It's Only Right
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 67444,	-- Mishka
						coord = { 16.1, 77.9, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/7 Shieldwall Soldier Dog Tag
								provider = { "i", 93009 },	-- Shieldwall Soldier Dog Tag (QI!)
								cr = 68700,	-- Fallen Shieldwall Soldier
							}),
						},
					}),
					q(32416, {	-- Jaina's Resolution
						sourceQuests = { 32460 },	-- Tracking the Thieves
						qg = 68651,	-- Lady Jaina Proudmoore
						coord = { 40.0, 50.4, TELDRASSIL },
					}),
					q(32109, {	-- Lion's Landing
						sourceQuests = { 32247 },	-- A King Among Men
						qg = 68399,	-- 7th Legion Champion
					}),
					q(32371, {	-- Memory Wine
						sourceQuests = { 32377 },	-- A Kor'kron in Our Midst
						qg = 68375,	-- Agent Connelly
						coord = { 65.1, 60.8, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Use Kor'kron Disguise
								provider = { "i", 92766 },	-- Kor'kron Disguise
							}),
							objective(2, {	-- 0/1 Drink Memory Wine
								provider = { "o", 216625 },	-- Memory Wine
								coord = { 60.4, 55.3, KUN_LAI_SUMMIT },
							}),
							objective(3, {	-- 0/1 Witness Shan Kien's past
								provider = { "n", 68357 },	-- Shan Kien <Korune Warlord>
							}),
						},
					}),
					q(32122, {	-- Ogudei's Lieutenants
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 68275,	-- Hilda Hornswaggle
						coord = { 31.0, 27.9, 419 },	-- Ruins of Ogudei
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Gen-li, Twister of Words slain
								provider = { "n", 68169 },	-- Gen-li, Twister of Words <Champion of Ogudei>
								coord = { 83.8, 22.8, KRASARANG_WILDS },
							}),
							objective(2, {	-- 0/1 Meng-do, Strength of Mountains slain
								provider = { "n", 68170 },	-- Meng-do, Strength of Mountains <Champion of Ogudei>
								coord = { 83.6, 22.6, KRASARANG_WILDS },
							}),
						},
					}),
					q(32346, {	-- Oi Ain't Afraid o' No Ghosts!
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 68275,	-- Hilda Hornswaggle
						coord = { 31.0, 27.9, 419 },	-- Ruins of Ogudei
						isDaily = true,
						groups = {
							objective(1, {	-- 0/12 Spiritbound Mogu slain
								providers = {
									{ "n", 68070 },	-- Spiritbound Arcanist
									{ "n", 68073 },	-- Spiritbound Brutalizer
								},
								coords = {
									{ 84.4, 16.0, KRASARANG_WILDS },
									{ 84.0, 18.6, KRASARANG_WILDS },
								},
							}),
						},
					}),
					q(32419, {	-- Nowhere to Hide
						sourceQuests = { 32416 },	-- Jaina's Resolution
						qg = 68687,	-- Vereesa Windrunner
						coord = { 34.5, 48.7, 501 },
						groups = {
							objective(1, {	-- 0/16 Sunreaver slain in Sunreaver's Sanctuary
								providers = {
									{ "n", 68050 },	-- Sunreaver Mage
									{ "n", 68760 },	-- Sunreaver Summoner
									{ "n", 70352 },	-- Sunreaver Captain
									{ "n", 68051 },	-- Sunreaver Aegis
									{ "n", 68761 },	-- Sunreaver Captain
								},
							}),
						},
					}),
					q(32421, {	-- Nowhere to Run
						sourceQuests = { 32416 },	-- Jaina's Resolution
						qg = 68687,	-- Vereesa Windrunner
						coord = { 34.5, 48.7, 501 },
						qi = 93159,	-- Enchanted Sleeping Dust (QI!)
						groups = {
							objective(1, {	-- 0/5 Sunreaver Dragonhawk subdued
								provider = { "i", 93159 },	-- Enchanted Sleeping Dust (QI!)
							}),
						},
					}),
					q(32116, {	-- Priorities, People!
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 67631,	-- Marshal Troteman
						coord = { 89.6, 33.1, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32149, {	-- Resource Gathering
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 67630,	-- Mishka
						coord = { 94.5, 28.6, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/12 Lion's Landing Lumber
								providers = {
									{ "i", 91907 },	-- Lion's Landing Lumber (QI!)
									{ "o", 216229 },	-- Hastily Abandoned Lumber
								},
							}),
						},
					}),
					q(32451, {	-- Send A Message
						qg = 68908,	-- Amber Kearnen
						coord = { 89.8, 32.4, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32417, {	-- Sewer Cleaning
						sourceQuests = { 32416 },	-- Jaina's Resolution
						qg = 68687,	-- Vereesa Windrunner
						coord = { 34.5, 48.7, 501 },
						groups = {
							objective(1, {	-- 0/12 Sunreavers slain in Dalaran Sewers
								providers = {
									{ "n", 68647 },	-- Sunreaver Duelist
									{ "n", 68757 },	-- Sunreaver Pyromancer
									{ "n", 70350 },	-- Sunreaver Assassin
									{ "n", 68756 },	-- Sunreaver Assassin
									{ "n", 68758 },	-- Sunreaver Frosthand
									{ "n", 70351 },	-- Sunreaver Pyromancer
								},
							}),
						},
					}),
					q(32115, {	-- Shackles of the Past
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 68275,	-- Hilda Hornswaggle
						coord = { 31.0, 27.9, 419 },	-- Ruins of Ogudei
						isDaily = true,
						groups = {
							objective(1, {	-- 0/14 Troubled Slave Spirits released
								provider = { "n", 68074 },	-- Troubled Slave Spirit
								coord = { 83.4, 16.8, KRASARANG_WILDS },
							}),
						},
					}),
					q(32152, {	-- Siege Damage
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 67631,	-- Marshal Troteman
						coord = { 89.6, 33.1, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Bilgewater Blasting Cap
								provider = { "i", 92493 },	-- Bilgewater Blasting Cap (QI!)
								cr = 67929,	-- Bilgewater Sapper
							}),
						},
					}),
					q(32426, {	-- Stirred, not Shaken
						sourceQuest = 32381,	-- To Catch a Spy
						qg = 68526,	-- Barkeep Townsley
						coord = { 67.4, 47.1, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },	-- Bizmo's Brawlpub
						groups = {
							objective(2, {	-- 0/1 Bizmo's Boom Room Invitation
								provider = { "i", 92978 },	-- Bizmo's Boom Room Invitation
							}),
						},
					}),
					q(32150, {	-- Supply Block
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 67630,	-- Mishka
						coord = { 94.5, 28.6, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/8 Domination Point Supplies destroyed
								provider = { "n", 67756 },	-- Domination Point Supply Cart
								coord = { 78.4, 29.2, KRASARANG_WILDS },
							}),
						},
					}),
					q(32400, {	-- The Bell Speaks
						sourceQuests = {
							32336,	-- The Handle
							32338,	-- The Harmonic Ointment
							32337,	-- The Head
						},
						qg = 67940,	-- Admiral Taylor
						coord = { 94.5, 28.4, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, EXALTED },
						groups = {
							objective(1, {	-- 0/1 Take Fennie's Kite to Emperor's Reach
								provider = { "n", 68748 },	-- Fennie's Kite
							}),
						},
					}),
					q(32380, {	-- The Best Around
						description = DO_NOT_IGNORE_THE_FIRST_OBJECTIVE_YOU_ARE_DESCRIPTION,
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 67940,	-- Admiral Taylor
						coord = { 89.5, 32.5, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, FRIENDLY+950 },
						groups = {
							objective(2, {	-- 0/1 Bizmo's Brawlpub Located
								provider = { "n", 68952 },	-- Bizmo's Brawlpub Entrance
							}),
						},
					}),
					q(32394, {	-- The Divine Bell
						sourceQuests = { 32393 },	-- The Ruins of Korune
						qg = 67734,	-- Sarannha Skyglaive
						coord = { 32.8, 26.1, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Dreadweaver Avartu slain
								provider = { "n", 68504 },	-- Dreadweaver Avartu
							}),
						},
					}),
					q(32362, {	-- The Fate of Dalaran
						sourceQuests = { 32331 },	-- The Kirin Tor
						qg = 68106,	-- Anduin Wrynn
						coord = { 26.3, 39.1, 501 },
						groups = {
							objective(1, {	-- 0/1 Speak with Jaina Proudmoore
								provider = { "n", 68108 },	-- Lady Jaina Proudmoore <Leader of the Kirin Tor>
							}),
						},
					}),
					q(32332, {	-- The First Riddle: Mercy
						sourceQuests = { 32321 },	-- The Monkey King
						qg = 68003,	-- The Monkey King
						coord = { 48.8, 50.3, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Untamed Amber
								provider = { "i", 92539 },	-- Untamed Amber
								coord = { 65.8, 71.6, DREAD_WASTES },
								cr = 68117,	-- Untamed Ambertail
							}),
						},
					}),
					q(32335, {	-- The Greatest Prank
						sourceQuests = {
							32332,	-- The First Riddle: Mercy
							32333,	-- The Second Riddle: Fellowship
							32334,	-- The Third Riddle: Strength
						},
						qg = 68538,	-- The Monkey King
						coord = { 93.8, 27.5, KRASARANG_WILDS },
						groups = {
							objective(1, {	-- 0/1 Listen to the Monkey King's Story
								provider = { "n", 68538 },	-- The Monkey King
								coord = { 89.0, 31.8, KRASARANG_WILDS },
							}),
						},
					}),
					q(32336, {	-- The Handle
						sourceQuests = { 32335 },	-- The Greatest Prank
						qg = 68538,	-- The Monkey King
						coord = { 93.8, 27.5, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, REVERED+18500 },	-- maybe 18490
						groups = {
							objective(1, {	-- 0/1 Mallet Handle
								provider = { "i", 92561 },	-- Mallet Handle
								coord = { 43.6, 86.0, KRASARANG_WILDS },
								cr = 68545,	-- Chief Ingoo Ingoo XVII <Rod-Haver>
							}),
						},
					}),
					q(32355, {	-- The Harmonic Mallet
						sourceQuests = { 32423 },	-- What Had To Be Done
						qg = 67940,	-- Admiral Taylor
						coord = { 94.5, 28.5, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, REVERED+14540 },	-- possibly 14530
						groups = {
							objective(1, {	-- 0/1 Take Fennie's Kite to the Tomb of Conquerors
								provider = { "n", 68747 },	-- Fennie's Kite
							}),
						},
					}),
					q(32338, {	-- The Harmonic Ointment
						sourceQuests = { 32335 },	-- The Greatest Prank
						qg = 68538,	-- The Monkey King
						coord = { 93.8, 27.5, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, REVERED+18500 },	-- maybe 18490
						groups = {
							objective(1, {	-- 0/1 Harmonic Ointment
								provider = { "i", 92562 },	-- Harmonic Ointment
								coord = { 62.6, 34.2, TOWNLONG_STEPPES },
								cr = 61010,	-- The Blade
							}),
						},
					}),
					q(32337, {	-- The Head
						sourceQuests = { 32335 },	-- The Greatest Prank
						qg = 68538,	-- The Monkey King
						coord = { 93.8, 27.5, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, REVERED+18500 },	-- maybe 18490
						groups = {
							objective(1, {	-- 0/1 Find the Royal Finder
								provider = { "n", 68554 },	-- Royal Finder <The Entourage>
								coord = { 23.0, 30.6, VALLEY_OF_THE_FOUR_WINDS },
							}),
							objective(2, {	-- 0/1 Mallet Head
								providers = {
									{ "i", 92560 },	-- Mallet Head
									{ "o", 216421 },	-- Mallet Head
								},
								coord = { 30.7, 92.3, VALE_OF_ETERNAL_BLOSSOMS },
							}),
						},
					}),
					q(32331, {	-- The Kirin Tor
						sourceQuests = {
							32383,	-- Bugging Out
							32397,	-- He Won't Even Miss It
						},
						qg = 67940,	-- Admiral Taylor
						coord = { 94.5, 28.4, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, HONORED+2850 },
					}),
					q(32370, {	-- The Kun-Lai Expedition
						sourceQuests = { 32316 },	-- Heart Of The Alliance
						qg = 67940,	-- Admiral Taylor
						coord = { 94.4, 28.5, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, REVERED+2700 },
						groups = {
							objective(1, {	-- 0/1 Take Fennie's Kite to the Grummle Bazaar
								provider = { "n", 68745 },	-- Fennie's Kite
							}),
						},
					}),
					q(32321, {	-- The Monkey King
						sourceQuests = { 32355 },	-- The Harmonic Mallet
						qg = 68004,	-- Anduin Wrynn
						coord = { 53.0, 46.4, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Speak with Anduin Wrynn
								provider = { "n", 68004 },	-- Anduin Wrynn <Prince of Stormwind>
								coord = { 53.0, 46.4, KUN_LAI_SUMMIT },
							}),
							objective(2, {	-- 0/1 Escort Anduin Wrynn
								provider = { "n", 68150 },	-- Anduin Wrynn <Prince of Stormwind>
								coord = { 53.0, 46.4, KUN_LAI_SUMMIT },
							}),
						},
					}),
					q(32157, {	-- The Only Good Goblin...
						sourceQuests = { 32452 },	-- And Then There Were Goblins
						qg = 67386,	-- Sky Admiral Rogers
						coord = { 15.9, 78.5, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/10 Bilgewater Goblins slain
								providers = {
									{ "n", 67281 },	-- Grease Worker
									{ "n", 67564 },	-- Off-Duty Miner
									{ "n", 67869 },	-- Bilgewater Logger
									{ "n", 67873 },	-- Bilgewater Miner
									{ "n", 67283 },	-- Refining Specialist
									{ "n", 67637 },	-- Off-Duty Logger
									{ "n", 67870 },	-- Bilgewater Logger
									{ "n", 68825 },	-- Bilgewater Bruiser
									{ "n", 67563 },	-- Off-Duty Miner
									{ "n", 67638 },	-- Off-Duty Logger
									{ "n", 67871 },	-- Bilgewater Miner
									{ "n", 68826 },	-- Bilgewater Bruiser
								},
							}),
						},
					}),
					q(32393, {	-- The Ruins of Korune
						sourceQuests = { 32371 },	-- Memory Wine
						qg = 67940,	-- Admiral Taylor
						coord = { 94.5, 28.4, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, REVERED+6650 },
						groups = {
							objective(1, {	-- 0/1 Take Fennie's kite to the Ruins of Korune
								provider = { "n", 68746 },	-- Fennie's Kite
							}),
						},
					}),
					q(32333, {	-- The Second Riddle: Fellowship
						sourceQuests = { 32321 },	-- The Monkey King
						qg = 68003,	-- The Monkey King
						coord = { 48.8, 50.3, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Ring the Bell of Fellowship
								provider = { "o", 216427 },	-- Hammer of Fellowship
								coord = { 33.5, 34.3, THE_JADE_FOREST },
							}),
							objective(3, {	-- 0/1 The Metal Brew
								provider = { "i", 92557 },	-- The Metal Brew
							}),
						},
					}),
					q(32455, {	-- The Silence
						sourceQuests = { 32401 },	-- Breath of Darkest Shadow
						qg = 68987,	-- Anduin Wrynn
						coord = { 55.9, 31.9, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Use the Alliance Flare Gun
								provider = { "i", 93362 },	-- Alliance Flare Gun
							}),
							i(93385),	-- Grand Gryphon (MOUNT!)
						},
					}),
					q(32243, {	-- The Source of Korune Power
						sourceQuests = { 32193 },	-- To Mogujia
						qg = 67716,	-- Hilda Hornswaggle
						coord = { 59.8, 76.0, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Sha-Touched Claw
								provider = { "i", 93190 },	-- Sha-Touched Claw
								coord = { 58.2, 71.0, KUN_LAI_SUMMIT },
								cr = 68815,	-- Korune Spellweaver
							}),
						},
					}),
					q(32121, {	-- The Spirit Trap
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 68275,	-- Hilda Hornswaggle
						coord = { 31.0, 27.9, 419 },	-- Ruins of Ogudei
						isDaily = true,
						groups = {
							objective(1, {	-- 0/3 Spirit Trap destroyed
								provider = { "n", 68061 },	-- Spirit Trap
								coord = { 81.0, 15.6, KRASARANG_WILDS },
							}),
						},
					}),
					q(32334, {	-- The Third Riddle: Strength
						sourceQuests = { 32321 },	-- The Monkey King
						qg = 68003,	-- The Monkey King
						coord = { 48.8, 50.3, KUN_LAI_SUMMIT },
						groups = {
							o(216362, {	-- A Keg of Metal Brew
								i(92557),	-- The Metal Brew (QI!)
							}),
						},
					}),
					q(32381, {	-- To Catch a Spy
						sourceQuest = 32380,	-- The Best Around
						qg = 68526,	-- Barkeep Townsley
						coord = { 67.4, 47.1, DEEPRUN_TRAM_BIZMOS_BRAWLPUB },	-- Bizmo's Brawlpub
						groups = {
							objective(4, {	-- 0/1 The Mogu Melon Twist
								provider = { "i", 92977 },	-- The Mogu Melon Twist
							}),
							objective(5, {	-- 0/1 The Rusty Dagger
								provider = { "i", 92976 },	-- The Rusty Dagger
							}),
							objective(6, {	-- 0/1 The Pink Marmot
								provider = { "i", 92975 },	-- The Pink Marmot
							}),
						},
					}),
					q(32193, {	-- To Mogujia
						sourceQuests = { 32331 },	-- The Kirin Tor
						qg = 67940,	-- Admiral Taylor
						coord = { 94.4, 28.4, KRASARANG_WILDS },
						minReputation = { FACTION_OPERATION_SHIELDWALL, HONORED+6800 },
						groups = {
							objective(1, {	-- 0/1 Take Fennie's Kite to Mogujia
								provider = { "n", 68743 },	-- Fennie's Kite
							}),
						},
					}),
					q(32151, {	-- Tower Defense
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 67631,	-- Marshal Troteman
						coord = { 89.6, 33.1, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/20 Animatable Stone
								providers = {
									{ "i", 93022 },	-- Animatable Stone
									{ "o", 216160 },	-- Chunk of Stone
								},
								coord = { 78.5, 19.9, KRASARANG_WILDS },
								cr = 67929,	-- Bilgewater Sapper
							}),
						},
					}),
					q(32460, {	-- Tracking the Thieves
						description = IF_YOU_LEAVE_BEFORE_COMPLETING_THIS_QUEST_YOU_DESCRIPTION,
						sourceQuests = { 32414 },	-- Darnassus Attacked?
						qg = 68651,	-- Lady Jaina Proudmoore
						coord = { 39.0, 32.8, DARNASSUS },
					}),
					q(32158, {	-- Two Step Program
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 68182,	-- Seraphine of the Winter
						coord = { 16.1, 77.9, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Shredmaster Packle slain
								provider = { "n", 67371 },	-- Shredmaster Packle
								coord = { 19.6, 62.0, KRASARANG_WILDS },
							}),
						},
					}),
					q(32144, {	-- Under Pressure
						sourceQuests = { 32109 },	-- Lion's Landing
						qg = 67444,	-- Mishka
						coord = { 16.0, 77.9, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/8 Horde Supply Crates Destroyed
								provider = { "o", 216150 },	-- Horde Supply Crate
							}),
						},
					}),
					q(32418, {	-- Unfair Trade
						sourceQuests = { 32416 },	-- Jaina's Resolution
						qg = 68687,	-- Vereesa Windrunner
						coord = { 34.5, 48.7, 501 },
						groups = {
							objective(1, {	-- 0/1 Inkmaster Aelon slain
								provider = { "n", 68752 },	-- Inkmaster Aelon
							}),
							objective(2, {	-- 0/1 Tolyria slain
								provider = { "n", 68754 },	-- Tolyria <Forgemistress>
							}),
							objective(3, {	-- 0/1 Gearmage Astalon slain
								provider = { "n", 68753 },	-- Gearmage Astalon
							}),
							objective(4, {	-- 0/1 Sintharia Cinderweave slain
								provider = { "n", 68755 },	-- Sintharia Cinderweave
							}),
						},
					}),
					q(32142, {	-- We Will Rock You
						sourceQuests = { 32451 },	-- Send a Message
						qg = 67386,	-- Sky Admiral Rogers
						coord = { 15.9, 78.5, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/10 Domination Orc slain
								providers = {
									{ "n", 67334 },	-- Bloodhilt Honor Guard
									{ "n", 67362 },	-- Dominance Sniper
									{ "n", 67520 },	-- Dominance Shaman
									{ "n", 67786 },	-- Kor'kron Elite
									{ "n", 67346 },	-- Dominance Raider
									{ "n", 67429 },	-- Stone Guard Ruk'Ra
									{ "n", 67767 },	-- Brolic <Blade of the Warchief>
									{ "n", 67880 },	-- Blood Guard Gro'tash
									{ "n", 67357 },	-- Dominance Grunt
									{ "n", 67461 },	-- Warlord Bloodhilt
									{ "n", 67785 },	-- Kromthar <Flight Master>
								},
							}),
						},
					}),
					q(32423, {	-- What Had To Be Done
						sourceQuests = {
							32420,	-- Cashing Out
							32419,	-- Nowhere to Hide
							32421,	-- Nowhere to Run
							32417,	-- Sewer Cleaning
							32418,	-- Unfair Trade
						},
						qg = 68687,	-- Vereesa Windrunner
						coord = { 34.6, 48.7, 501 },
						groups = {
							objective(1, {	-- 0/1 Speak with Vereesa Windrunner
								provider = { "n", 68687 },	-- Vereesa Windrunner <Ranger-General of the Silver Covenant>
							}),
						},
					}),
				})),
				n(FACTION_HEADER_HORDE, bubbleDown({ races = HORDE_ONLY }, {
					q(32169, {	-- A Colossal Victory
						sourceQuests = { 32183 },	-- Beastmaster's Quarry: The Crab
						qg = 67447,	-- Jorn Skyseer (summons the mob)
						isDaily = true,
						crs = { 67439 },	-- Colossal Viseclaw (killing the mob procs the quest)
					}),
					q(32352, {	-- A Gathering Storm
						sourceQuests = { 32351 },	-- Echoes of Thunder
						qg = 68287,	-- Baine Bloodhoof
						coord = { 68.3, 44.9, SHRINE_OF_TWO_MOONS_THE_IMPERIAL_MERCANTILE },
						groups = {
							objective(1, {	-- 0/6 Sha-Touched Grunts saved
								provider = { "n", 68284 },	-- Sha-Touched Grunt
							}),
						},
					}),
					q(32413, {	-- A Return to Krasarang
						description = TO_BE_ABLE_TO_PICK_UP_THIS_QUEST_DESCRIPTION,
						sourceQuest = 32412,	-- One Last Grasp
						qg = 68586,	-- Grand Magister Rommath
						coords = {
							{ 50.4, 48.4, 502 },	-- Dalaran (Scenario)
							{ 50.5, 48.3, 501 },	-- Dalaran (Scenario)
						},
						isBreadcrumb = true,
					}),
					q(32406, {	-- A Tactical Assault
						sourceQuests = { 32405 },	-- Hand of the Silver Covenant
						qg = 68586,	-- Grand Magister Rommath
						coord = { 64.0, 47.9, 502 },
					}),
					q(32127, {	-- All Dead, All Dead
						sourceQuests = {
							32235,	-- Flash! Aaaaaahhhh!
							32126,	-- Tear it Up
						},
						qg = 67767,	-- Brolic
						coord = { 9.36, 50.4, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Captain Brent the Black slain
								provider = { "n", 67626 },	-- Captain Brent the Black
								coord = { 12.6, 75.6, KRASARANG_WILDS },
							}),
							objective(2, {	-- 0/1 Captain Mulkey slain
								provider = { "n", 67627 },	-- Captain Mulkey
								coord = { 15.0, 76.4, KRASARANG_WILDS },
							}),
						},
					}),
					q(32191, {	-- Ancient Guardians
						sourceQuests = { 32190 },	-- To Mogujia
						qg = 67603,	-- Fanlyr Silverthorn
						coord = { 57.1, 78.6, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/5 Korune Guardian slain
								provider = { "n", 67574 },	-- Korune Guardian
								coord = { 57.2, 76.2, KUN_LAI_SUMMIT },
							}),
						},
					}),
					q(32167, {	-- Ancient's Fall
						sourceQuests = { 32181 },	-- Beastmaster's Quarry: The Crane
						qg = 67447,	-- Jorn Skyseer (summons the mob for you to fight)
						coord = { 11.7, 60.8, KRASARANG_WILDS },
						isDaily = true,
						crs = { 67436 },	-- Ancient Bloodcrown Crane (killing the mob procs the quest)
					}),
					q(32128, {	-- Another One Bites the Dust
						sourceQuests = {
							32235,	-- Flash! Aaaaaahhhh!
							32126,	-- Tear it Up
						},
						qg = 67880,	-- Blood Guard Gro'tash
						coord = { 9.02, 51.2, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Valor's Edge ammunition destroyed
								provider = { "n", 67505 },	-- Valor's Edge
							}),
							objective(2, {	-- 0/1 The Defiant ammunition destroyed
								provider = { "n", 67566 },	-- The Defiant
							}),
						},
					}),
					q(32163, {	-- Beastmaster's Hunt: The Crab
						qs = 91822,	-- Sturdy Crab Crate (QS!)
						coord = { 9.68, 50.9, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/30 Funky Rotten Fish
								provider = { "i", 91817 },	-- Funky Rotten Fish
								coord = { 51.6, 89.0, KRASARANG_WILDS },
								cr = 60358,	-- Unga Villager
							}),
						},
					}),
					q(32161, {	-- Beastmaster's Hunt: The Crane
						qs = 91819,	-- Sturdy Crane Snare (QS!)
						coord = { 9.67, 50.9, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/5 Pristine Golden Crownfeather
								provider = { "i", 91814 },	-- Pristine Golden Crownfeather
								coord = { 32.0, 76.4, KRASARANG_WILDS },
								cr = 60616,	-- Child of Chi-Ji
							}),
							objective(2, {	-- 0/1 Pristine Jet Crownfeather
								provider = { "i", 91815 },	-- Pristine Jet Crownfeather
								coord = { 65.6, 47.4, KRASARANG_WILDS },
								cr = 59763,	-- Great Crane
							}),
						},
					}),
					q(32162, {	-- Beastmaster's Hunt: The Tiger
						qs = 91821,	-- Sturdy Tiger Trap (QS!)
						coord = { 9.70, 51.0, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/25 Unbruised Yak Haunch
								provider = { "i", 91816 },	-- Unbruised Yak Haunch
								crs = {
									66549,	-- Wasteland Yak
									66587,	-- Pengsong
									66595,	-- Wasteland Calf
								},
							}),
						},
					}),
					q(32183, {	-- Beastmaster's Quarry: The Crab
						sourceQuests = { 32163 },	-- Beastmaster's Hunt: The Crab
						qg = 67508,	-- Colossal Viseclaw
						coord = { 58.7, 38.7, KRASARANG_WILDS },
						isDaily = true,
						qi = 91836,	-- Colossal Viseclaw (PQI!)
					}),
					q(32181, {	-- Beastmaster's Quarry: The Crane
						sourceQuests = { 32161 },	-- Beastmaster's Hunt: The Crane
						qg = 67503,	-- Ancient Bloodcrown Crane
						coord = { 40.3, 60.0, KRASARANG_WILDS },
						isDaily = true,
						qi = 91834,	-- Ancient Bloodcrown Crane (PQI!)
					}),
					q(32182, {	-- Beastmaster's Quarry: The Tiger
						sourceQuests = { 32162 },	-- Beastmaster's Hunt: The Tiger
						qg = 67498,	-- Krasari Elder
						coord = { 13.0, 37.7, KRASARANG_WILDS },
						isDaily = true,
						qi = 91835,	-- Krasari Elder (PQI!)
					}),
					q(32214, {	-- Bilgewater Infiltrators
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67608,	-- Rivett Clutchpop
						coord = { 12.0, 53.7, KRASARANG_WILDS },
						isDaily = true,
						qi = 92475,	-- "New" and "Improved" Infrared Heat Focals (PQI!)
						groups = {
							objective(1, {	-- 0/10 SI:7 Saboteur slain
								provider = { "n", 67689 },	-- SI:7 Saboteur
								coord = { 25.8, 57.8, KRASARANG_WILDS },
							}),
						},
					}),
					q(32192, {	-- Bloodlines
						sourceQuests = { 32190 },	-- To Mogujia
						qg = 67581,	-- Lor'themar Theron
						coord = { 57.1, 78.9, KUN_LAI_SUMMIT },
					}),
					q(32399, {	-- Breath of Darkest Shadow (H)
						sourceQuests = { 32398 },	-- The Bell Speaks
						qg = 67844,	-- Malkorok
						coord = { 55.9, 33.9, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Defeat Blademaster Ishi
								provider = { "n", 68225 },	-- Ishi <Blademaster>
								coord = { 55.8, 32.0, KUN_LAI_SUMMIT },
							}),
							i(93386),	-- Grand Wyvern (MOUNT!)
						},
					}),
					q(32236, {	-- Bug Off!
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67554,	-- Bixy Buzzsaw
						coord = { 22.2, 60.3, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/5 Agitated Shale Spiders sprayed
								provider = { "i", 93026 },	-- Hand-Dandy Bug Off Sprayer
							}),
							objective(2, {	-- 0/12 Shale Shards eradicated
								provider = { "n", 68653 },	-- Shale Shards
								coord = { 22.2, 62.0, KRASARANG_WILDS },
							}),
						},
					}),
					q(32242, {	-- Buried Secrets
						sourceQuests = { 32256 },	-- Rise Of An Empire
						qg = 67840,	-- Garrosh Hellscream
						coord = { 32.7, 83.5, SHRINE_OF_TWO_MOONS_THE_IMPERIAL_MERCANTILE },
					}),
					q(32378, {	-- Clearing a Path
						sourceQuests = { 32376 },	-- To the Valley!
						qg = 68370,	-- Lor'themar Theron
						coord = { 53.8, 49.1, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/10 Korune Mogu slain
								providers = {
									{ "n", 68401 },	-- Korune Mutilator
									{ "n", 68410 },	-- Korune Sha-weaver
								},
								coords = {
									{ 56.8, 47.8, KUN_LAI_SUMMIT },
									{ 53.4, 48.0, KUN_LAI_SUMMIT },
								},
							}),
						},
					}),
					q(32251, {	-- Dagger in the Dark
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						maps = { 488, 489 },	-- Dagger in the Dark
					}),
					q(32372, {	-- De-Subjugation
						sourceQuests = { 32320 },	-- The Horde is Family
						qg = 68025,	-- Thrall
						coord = { 38.2, 46.4, ECHO_ISLES },
						qi = 92510,	-- Vol'jin's Hearthstone (PQI!)
						groups = {
							objective(1, {	-- 0/10 Kor'kron Overseer slain
								provider = { "n", 68041 },	-- Kor'kron Overseer
							}),
							objective(2, {	-- 0/5 Kor'kron Subjugator slain
								provider = { "n", 68044 },	-- Kor'kron Subjugator
							}),
							objective(3, {	-- 0/1 Gul'tar the Subjugator slain
								provider = { "n", 68048 },	-- Gul'tar the Subjugator
							}),
						},
					}),
					q(32123, {	-- Death on Two Legs
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67618,	-- Shokia
						coord = { 9.23, 53.1, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/10 Alliance slain
								providers = {
									{ "n", 67354 },	-- Shieldwall Marine
									{ "n", 67689 },	-- SI:7 Saboteur
									{ "n", 67913 },	-- Dwarven Mortar Team Engineer
									{ "n", 69029 },	-- 7th Legion Paratrooper
									{ "n", 67425 },	-- Shieldwall Stormcaller
									{ "n", 67905 },	-- 7th Legion Paratrooper
									{ "n", 68682 },	-- Shieldwall Mender
								},
							}),
						},
					}),
					q(32108, {	-- Domination Point
						sourceQuests = { 32250 },	-- The Might of the Warchief
						qg = 68072,	-- Kor'kron Bodyguard
						coord = { 10.9, 53.0, KRASARANG_WILDS },
					}),
					q(32351, {	-- Echoes of Thunder
						sourceQuests = { 32384 },	-- Trapping the Leader
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, HONORED+10750 },
					}),
					q(32168, {	-- End of an Elder
						sourceQuests = { 32182 },	-- Beastmaster's Quarry: The Tiger
						qg = 67447,	-- Jorn Skyseer (summons the mob)
						coord = { 11.7, 60.8, KRASARANG_WILDS },
						isDaily = true,
						crs = { 67438 },	-- Krasari Elder (killing the mob procs the quest)
					}),
					q(32319, {	-- Find Thrall!
						sourceQuests = { 32318 },	-- Regeneration Takes Time
						qg = 68023,	-- Vol'jin
						coord = { 71.6, 93.1, KUN_LAI_SUMMIT },
						qi = 92510,	-- Vol'jin's Hearthstone (PQI!)
						groups = {
							objective(1, {	-- 0/1 Use Vol'jin's Hearthstone
								provider = { "n", 68083 },	-- Vol'jin's Hearthstone
							}),
						},
					}),
					q(32235, {	-- Flash! Aaaaaahhhh!
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67880,	-- Blood Guard Gro'tash
						coord = { 9.05, 51.2, KRASARANG_WILDS },
						isDaily = true,
						qi = 92019,	-- The Bilgewater Molotov (PQI!)
						groups = {
							objective(1, {	-- 0/6 Skyfire Gyrocopter X2 slain
								provider = { "n", 67359 },	-- Skyfire Gyrocopter X2
								coord = { 11.4, 56.2, KRASARANG_WILDS },
							}),
						},
					}),
					q(32329, {	-- Get My Results!
						sourceQuests = { 32352 },	-- A Gathering Storm
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, REVERED+2700 },
					}),
					q(32130, {	-- Good Luck, Have Fun
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67402,	-- Zazzix "Toasty" Sparkrocket
						coord = { 79.8, 30.1, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/10 Extra-Waxy Alliance Ears
								provider = { "i", 92474 },	-- Extra-Waxy Alliance Ears
								crs = {
									67296,	-- Shieldwall Vindicator
									67297,	-- Shieldwall Rifleman
									67304,	-- Shieldwall Footman
									67317,	-- Shieldwall Huntress
									67369,	-- Shieldwall Gryphon Rider
									67441,	-- Shieldwall Engineer
									67971,	-- Shieldwall Engineer
								},
							}),
						},
					}),
					q(32405, {	-- Hand of the Silver Covenant
						sourceQuests = { 32404 },	-- Violence in the Arena
						qg = 68586,	-- Grand Magister Rommath
						coord = { 54.3, 28.3, 502 },
						groups = {
							objective(1, {	-- 0/1 Sorin Magehand slain
								provider = { "n", 68587 },	-- Sorin Magehand
							}),
						},
					}),
					q(32134, {	-- Hard Counter
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67402,	-- Zazzix "Toasty" Sparkrocket
						coord = { 79.8, 30.1, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/8 Dwarven Mortar Team Engineer slain
								provider = { "n", 67545 },	-- Dwarven Mortar Team Engineer
								coord = { 86.0, 33.2, KRASARANG_WILDS },
							}),
							objective(2, {	-- 0/2 Dwarven Mortar Tubes destroyed
								provider = { "n", 67541 },	-- Dwarven Mortar Tube
								coord = { 86.0, 33.2, KRASARANG_WILDS },
							}),
						},
					}),
					q(32135, {	-- Hero Killer
						sourceQuests = { 32450 },	-- The Time is Now!
						qg = 67628,	-- Shademaster Kiryn
						coord = { 79.7, 30.4, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Alliance Hero slain
								provider = { "n", 67636 },	-- Thane Stonehearth <Mountain King>
								coord = { 81.0, 23.6, KRASARANG_WILDS },
							}),
						},
					}),
					q(32326, {	-- Insertion
						sourceQuests = { 32392 },	-- The Divine Bell
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, REVERED+14540 },	-- possibly 14530
					}),
					q(32344, {	-- It Is A Mystery
						sourceQuests = { 32449 },	-- The Ruins of Ogudei
						qg = 68274,	-- Kaelis Sunsoar
						coord = { 36.2, 41.1, 421 },	-- Ruins of Ogudei
						isDaily = true,
					}),
					q(32403, {	-- It Starts in the Sewers
						sourceQuests = { 32402 },	-- The Situation In Dalaran
						qg = 68586,	-- Grand Magister Rommath
						coord = { 31.4, 50.4, 502 },
						groups = {
							objective(1, {	-- 0/9 Sunreaver Citizen evacuated
								provider = { "n", 68695 },	-- Sunreaver Citizen
							}),
						},
					}),
					q(32348, {	-- Kick 'em While They're Down
						sourceQuests = { 32449 },	-- The Ruins of Ogudei
						qg = 68274,	-- Kaelis Sunsoar
						coord = { 36.2, 41.1, 421 },	-- Ruins of Ogudei
						isDaily = true,
						groups = {
							objective(1, {	-- 0/12 Lion's Landing Military slain
								providers = {
									{ "n", 67297 },	-- Shieldwall Rifleman
									{ "n", 67304 },	-- Shieldwall Footman
									{ "n", 68310 },	-- Lion's Landing Guard Captain
								},
							}),
						},
					}),
					q(32199, {	-- Krasarang Steampot
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67562,	-- Duke
						coord = { 12.9, 53.4, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/5 Polluted Viseclaw Meat
								provider = { "i", 91869 },	-- Polluted Viseclaw Meat
								crs = {
									67896,	-- Polluted Viseclaw
									68583,	-- Polluted Viseclaw Fry
									68584,	-- Polluted Viseclaw Scuttler
								},
							}),
						},
					}),
					q(32410, {	-- Krasus' Landing
						sourceQuests = { 32406 },	-- A Tactical Assault
						qg = 68586,	-- Grand Magister Rommath
						coord = { 50.9, 48.0, 501 },
						groups = {
							objective(1, {	-- 0/6 Sunreaver Dragonhawk freed
								provider = { "n", 68728 },	-- Sunreaver Dragonhawk
							}),
						},
					}),
					q(32120, {	-- Legacy of Ogudei
						sourceQuests = { 32449 },	-- The Ruins of Ogudei
						qg = 68274,	-- Kaelis Sunsoar
						coord = { 36.2, 41.1, 421 },	-- Ruins of Ogudei
						isDaily = true,
						groups = {
							objective(1, {	-- 0/5 Ancient Mogu Essence
								provider = { "i", 92704 },	-- Ancient Mogu Essence
								crs = {
									68070,	-- Spiritbound Arcanist
									68073,	-- Spiritbound Brutalizer
								},
							}),
						},
					}),
					q(32379, {	-- Legacy of the Korune
						sourceQuests = { 32376 },	-- To the Valley!
						qg = 68370,	-- Lor'themar Theron
						coord = { 53.8, 49.1, KUN_LAI_SUMMIT },
						groups = {
							i(92801),	-- Korune Orders (QI!)
							i(92802),	-- Legacy of the Korune (QI!)
							i(92803),	-- Sealed Korune Artifact (QI!)
						},
					}),
					q(32368, {	-- Memory Wine
						sourceQuests = { 32448 },	-- Ties with the Past
						qg = 68287,	-- Baine Bloodhoof
						coord = { 60.3, 55.2, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Korune Orders
								provider = { "i", 92801 },	-- Korune Orders
								coord = { 56.8, 47.8, KUN_LAI_SUMMIT },
								cr = 68401,	-- Korune Mutilator
							}),
							objective(2, {	-- 0/1 Legacy of the Korune
								provider = { "i", 92802 },	-- Legacy of the Korune
							}),
							objective(3, {	-- 0/1 Sealed Korune Artifact
								provider = { "i", 92803 },	-- Sealed Korune Artifact
								coord = { 53.4, 48.0, KUN_LAI_SUMMIT },
								cr = 68410,	-- Korune Sha-weaver
							}),
							i(92756),	-- Memory Wine (QI!)
						},
					}),
					q(32197, {	-- Mystery Meatloaf
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67562,	-- Duke
						coord = { 12.9, 53.4, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/7 Chunk of Mystery Meat
								provider = { "i", 91874 },	-- Chunk of Mystery Meat
								crs = {
									67895,	-- Mature Terrapin
									67896,	-- Polluted Viseclaw
									68584,	-- Polluted Viseclaw Scuttler
									68585,	-- Terrapin Hatchling
								},
							}),
						},
					}),
					q(32343, {	-- Ogudei's Lieutenants
						sourceQuests = { 32449 },	-- The Ruins of Ogudei
						qg = 68274,	-- Kaelis Sunsoar
						coord = { 36.2, 41.1, 421 },	-- Ruins of Ogudei
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Gen-Li's Essence
								provider = { "i", 92736 },	-- Gen-Li's Essence
								cr = 68169,	-- Gen-li, Twister of Words <Champion of Ogudei>
							}),
							objective(2, {	-- 0/1 Meng-do's Essence
								provider = { "i", 92735 },	-- Meng-do's Essence
								cr = 68170,	-- Meng-do, Strength of Mountains <Champion of Ogudei>
							}),
						},
					}),
					q(32412, {	-- One Last Grasp
						sourceQuests = { 32411 },	-- The Remaining Sunreavers
						qg = 68586,	-- Grand Magister Rommath
						coord = { 50.9, 48.0, 501 },
						groups = {
							objective(1, {	-- 0/1 Mage-Commander Zuros slain
								provider = { "n", 68632 },	-- Mage-Commander Zuros
							}),
						},
					}),
					q(32141, {	-- Power Metal
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67537,	-- Daxil "The Gem" Oregrind
						coord = { 22.4, 60.4, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/7 Energized Iron Ore Chunk
								providers = {
									{ "i", 91848 },	-- Energized Iron Ore Chunk
									{ "o", 216716 },	-- Energized Iron Ore Chunk
								},
								coords = {
									{ 17.8, 61.7, KRASARANG_WILDS },
									{ 18.0, 59.6, KRASARANG_WILDS },
									{ 18.7, 63.4, KRASARANG_WILDS },
									{ 19.3, 59.8, KRASARANG_WILDS },
									{ 19.3, 61.9, KRASARANG_WILDS },
									{ 20.3, 60.2, KRASARANG_WILDS },
									{ 20.3, 62.8, KRASARANG_WILDS },
									{ 20.3, 64.1, KRASARANG_WILDS },
									{ 20.9, 61.7, KRASARANG_WILDS },
									{ 21.2, 57.8, KRASARANG_WILDS },
								},
							}),
						},
					}),
					q(32237, {	-- Precious Resource
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67553,	-- Bixy Buzzsaw
						coord = { 25.3, 58.3, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32318, {	-- Regeneration Takes Time
						sourceQuests = { 32284 },	-- Someone You Should See
						qg = 67866,	-- Chen Stormstout
						coord = { 71.6, 93.1, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/10 Sturdy Needle
								provider = { "i", 92499 },	-- Sturdy Needle
								crs = {
									68026,	-- Summit Sprite
									68027,	-- Sinister Needle
								},
							}),
						},
					}),
					q(32256, {	-- Rise Of An Empire
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, FRIENDLY+950 },
					}),
					q(32137, {	-- Runnin' On Empty
						sourceQuests = { 32136 },	-- Work Order: Fuel
						qg = 67542,	-- Grizzle Gearslip
						coord = { 25.6, 58.3, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/9 "Distilled" Fuel Barrel
								providers = {
									{ "i", 91846 },	-- "Distilled" Fuel Barrel
									{ "o", 216314 },	-- &quot;Distilled&quot; Fuel
									{ "o", 216176 },	-- &quot;Distilled&quot; Fuel
								},
								coords = {
									{ 24.8, 64.2, KRASARANG_WILDS },
									{ 25.2, 60.3, KRASARANG_WILDS },
									{ 25.4, 62.1, KRASARANG_WILDS },
									{ 26.2, 63.8, KRASARANG_WILDS },
									{ 26.4, 62.5, KRASARANG_WILDS },
									{ 26.7, 65.1, KRASARANG_WILDS },
									{ 27.2, 60.4, KRASARANG_WILDS },
									{ 27.4, 59.0, KRASARANG_WILDS },
									{ 27.8, 63.1, KRASARANG_WILDS },
									{ 28.0, 62.0, KRASARANG_WILDS },
								},
							}),
						},
					}),
					q(32133, {	-- Sentry Wards
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67628,	-- Shademaster Kiryn
						coord = { 79.8, 30.4, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Sentry Ward placed in Town Hall
								provider = { "n", 67744 },	-- Town Hall Sentry Ward Location
							}),
							objective(2, {	-- 0/1 Sentry Ward placed on Docks
								provider = { "n", 67742 },	-- Docks Sentry Ward Location
							}),
							objective(3, {	-- 0/1 Sentry Ward placed in Barracks, 2nd Floor
								provider = { "n", 67743 },	-- Barracks Sentry Ward Location
							}),
						},
					}),
					q(32284, {	-- Someone You Should See
						sourceQuests = { 32257 },	-- Voice of the Gods
						qg = 67865,	-- Messenger Grummle
						coord = { 9.62, 51.2, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, FRIENDLY+4900 },
						groups = {
							objective(1, {	-- 0/1 Find Chen Stormstout at Binan Village
								provider = { "i", 92501 },	-- A note from Chen Stormstout
							}),
						},
					}),
					q(32139, {	-- Stacked!
						sourceQuests = { 32138 },	-- Work Order: Lumber
						qg = 67534,	-- Zino "The Shredder" Quickchop
						isDaily = true,
					}),
					q(32221, {	-- Storming the Beach
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67608,	-- Rivett Clutchpop
						coord = { 12.0, 53.7, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/10 Shieldwall forces slain
								providers = {
									{ "n", 67354 },	-- Shieldwall Marine
									{ "n", 67599 },	-- Shieldwall Skirmisher
									{ "n", 67905 },	-- 7th Legion Paratrooper
									{ "n", 68682 },	-- Shieldwall Mender
									{ "n", 67425 },	-- Shieldwall Stormcaller
									{ "n", 67689 },	-- SI:7 Saboteur
									{ "n", 67971 },	-- Shieldwall Engineer
									{ "n", 69029 },	-- 7th Legion Paratrooper
								},
							}),
						},
					}),
					q(32118, {	-- Taking Advantage
						sourceQuests = { 32449 },	-- The Ruins of Ogudei
						qg = 67847,	-- Belloc Brightblade
						coord = { 80.2, 30.0, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32126, {	-- Tear It Up
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67767,	-- Brolic
						coord = { 9.55, 50.9, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/8 Alliance Supply Drops destroyed
								provider = { "n", 67639 },	-- Alliance Supply Drop
							}),
						},
					}),
					q(32398, {	-- The Bell Speaks
						sourceQuests = {
							32412,	-- One Last Grasp
							32413,	-- A Return to Krasarang
						},
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, EXALTED },
						groups = {
							objective(1, {	-- 0/1 Take Tak-Tak's kite to Emperor's Reach
								provider = { "n", 68726 },	-- Tak-Tak's Kite
							}),
						},
					}),
					q(32327, {	-- The Darnassus Mission
						description = BE_AWARE_THAT_ANY_ABILITIES_WILL_DECLOAK_YOU_DESCRIPTION,
						sourceQuests = { 32326 },	-- Insertion
						qg = 68077,	-- Fanlyr Silverthorn
						coord = { 40.0, 50.4, TELDRASSIL },
					}),
					q(32392, {	-- The Divine Bell
						sourceQuests = { 32391 },	-- The Ruins of Korune
						qg = 68337,	-- Ishi
						coord = { 32.9, 26.3, KUN_LAI_SUMMIT },
					}),
					q(32320, {	-- The Horde Is Family
						sourceQuests = { 32319 },	-- Find Thrall!
						qg = 68025,	-- Thrall
						coords = {
							{ 38.4, 46.6, ECHO_ISLES },
							{ 44.6, 66.9, VALLEY_OF_TRIALS },
						},
						groups = {
							objective(1, {	-- 0/1 Sarannha Skyglaive slain
								provider = { "n", 68472 },	-- Sarannha Skyglaive
							}),
							i(92510),	-- Vol'jin's Hearthstone (QI!)
						},
					}),
					q(32244, {	-- The Korune
						sourceQuests = { 32190 },	-- To Mogujia
						qg = 67603,	-- Fanlyr Silverthorn
						coord = { 57.1, 78.6, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Korune Codex
								provider = { "i", 92072 },	-- Korune Codex
								coord = { 58.2, 71.0, KUN_LAI_SUMMIT },
								cr = 67752,	-- Korune Spellweaver
							}),
						},
					}),
					q(32363, {	-- The Kun-Lai Expedition
						sourceQuests = { 32330 },	-- What's in the Box?
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, REVERED+6650 },
						groups = {
							objective(1, {	-- 0/1 Take Tak-Tak's kite to Garrosh'ar Advance
								provider = { "n", 68724 },	-- Tak-Tak's Kite
							}),
						},
					}),
					q(32250, {	-- The Might of the Warchief
						sourceQuests = { 32249 },	-- Meet the Scout
						qgs = {
							67867,	-- Garrosh Hellscream
							68072,	-- Kor'kron Bodyguard
						},
						coord = { 7.41, 62.7, KRASARANG_WILDS },
						groups = {
							objective(1, {	-- 0/25 Alliance slain
								providers = {
									{ "n", 67900 },	-- Alliance Sentinel
									{ "n", 67901 },	-- Alliance Footman
									{ "n", 67902 },	-- Alliance Priest
								},
								coords = {
									{ 10.6, 53.4, KRASARANG_WILDS },
									{ 15.6, 57.8, KRASARANG_WILDS },
									{ 10.2, 63.8, KRASARANG_WILDS },
								},
							}),
							objective(2, {	-- 0/1 Blood Guard Gro'tash found
								provider = { "n", 67927 },	-- Blood Guard Gro'tash
								coord = { 10.6, 53.2, KRASARANG_WILDS },
							}),
							objective(3, {	-- 0/1 Grizzle Gearslip found
								provider = { "n", 67926 },	-- Grizzle Gearslip
								coord = { 15.6, 57.8, KRASARANG_WILDS },
							}),
						},
					}),
					q(32391, {	-- The Ruins of Korune
						sourceQuests = { 32368 },	-- Memory Wine
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, REVERED+10515 },	-- possibly up to 10755?  it didn't show up for me until turning in a quest that took me from 10455 to 11145
						groups = {
							objective(1, {	-- 0/1 Take Tak-Tak's kite to the Ruins of Korune
								provider = { "n", 68725 },	-- Tak-Tak's Kite
							}),
						},
					}),
					q(32449, {	-- The Ruins of Ogudei
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67880,	-- Blood Guard Gro'tash
						coord = { 9.04, 51.2, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32409, {	-- The Kirin Tor's True Colors
						sourceQuests = { 32406 },	-- A Tactical Assault
						qg = 68586,	-- Grand Magister Rommath
						coord = { 50.9, 48.0, 501 },
						groups = {
							objective(1, {	-- 0/1 Lieutenant Corwin slain
								provider = { "n", 68047 },	-- Lieutenant Corwin
							}),
							objective(2, {	-- 0/10 Stormwind troops slain
								providers = {
									{ "n", 68707 },	-- Stormwind Footman
									{ "n", 68708 },	-- Stormwind Cleric
								},
							}),
						},
					}),
					q(32411, {	-- The Remaining Sunreavers
						sourceQuests = {
							32410,	-- Krasus' Landing
							32409,	-- The Kirin Tor's True Colors
							32408,	-- The Silver Covenant's Stronghold
						},
						qg = 68586,	-- Grand Magister Rommath
						coord = { 50.9, 48.0, 501 },
						qi = 93124,	-- Tear of the Sin'dorei (PQI!)
						groups = {
							objective(1, {	-- 0/1 Rescue Uda the Beast
								provider = { "n", 68711 },	-- Uda the Beast <Innkeeper>
							}),
							objective(2, {	-- 0/1 Rescue High Arcanist Savor
								provider = { "n", 68714 },	-- High Arcanist Savor
							}),
							objective(3, {	-- 0/1 Rescue Magister Hathorel
								provider = { "n", 68715 },	-- Magister Hathorel <The Sunreavers>
							}),
							objective(4, {	-- 0/1 Rescue Magister Surdiel
								provider = { "n", 68716 },	-- Magister Surdiel <Wintergrasp Battle-Mage>
							}),
							objective(5, {	-- 0/1 Rescue Magistrix Vesara
								provider = { "n", 68717 },	-- Magistrix Vesara <Legacy Justice Quartermaster>
							}),
						},
					}),
					q(32408, {	-- The Silver Covenant's Stronghold
						sourceQuests = { 32406 },	-- A Tactical Assault
						qg = 68586,	-- Grand Magister Rommath
						coord = { 50.9, 48.0, 501 },
						groups = {
							objective(1, {	-- 0/1 Arcanist Rathaella slain
								provider = { "n", 68049 },	-- Arcanist Rathaella
							}),
						},
					}),
					q(32402, {	-- The Situation In Dalaran
						sourceQuests = { 32328 },	-- Victorious Return
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, REVERED+18500 },
					}),
					q(32342, {	-- The Spirit Trap
						sourceQuests = { 32449 },	-- The Ruins of Ogudei
						qg = 68274,	-- Kaelis Sunsoar
						coord = { 36.2, 41.1, 421 },	-- Ruins of Ogudei
						isDaily = true,
						groups = {
							objective(1, {	-- 0/3 Spirit Trap
								provider = { "i", 92708 },	-- Spirit Trap
								cr = 68061,	-- Spirit Trap
							}),
						},
					}),
					q(32450, {	-- The Time Is Now!
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67880,	-- Blood Guard Gro'tash
						coord = { 9.0, 51.3, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32448, {	-- Ties with the Past
						sourceQuests = { 32363 },	-- The Kun-Lai Expedition
						qg = 68287,	-- Baine Bloodhoof
						coord = { 60.3, 55.2, KUN_LAI_SUMMIT },
						groups = {
							i(93212),	-- Spirit Essence of Varatus (QI!)
						},
					}),
					q(32190, {	-- To Mogujia
						sourceQuests = { 32372 },	-- De-Subjugation
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, HONORED+2850 },
						groups = {
							objective(1, {	-- 0/1 Take Tak-Tak's kite to Mogujia
								provider = { "n", 68721 },	-- Tak-Tak's Kite
							}),
						},
					}),
					q(32376, {	-- To the Valley!
						sourceQuests = {
							32191,	-- Ancient Guardians
							32192,	-- Bloodlines
							32244,	-- The Korune
						},
						qg = 67939,	-- General Nazgrim
						coord = { 10.4, 53.7, KRASARANG_WILDS },
						minReputation = { FACTION_DOMINANCE_OFFENSIVE, HONORED+6800 },
						groups = {
							objective(1, {	-- 0/1 Find Your "Friend From Silvermoon"
								provider = { "i", 93019 },	-- Sealed Note
							}),
						},
					}),
					q(32384, {	-- Trapping the Leader
						sourceQuests = {
							32378,	-- Clearing a Path
							32379,	-- Legacy of the Korune
						},
						qg = 68370,	-- Lor'themar Theron
						coord = { 53.8, 49.1, KUN_LAI_SUMMIT },
						groups = {
							objective(1, {	-- 0/1 Shan Kien weakened
								provider = { "n", 68378 },	-- Shan Kien <Korune Warlord>
								coord = { 56.8, 44.0, KUN_LAI_SUMMIT },
							}),
						},
					}),
					q(32238, {	-- Universal Remote-Explode
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67554,	-- Bixy Buzzsaw
						coord = { 22.2, 60.3, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/9 Shieldwall Mecha-Pounder exploded
								providers = {
									{ "n", 67967 },	-- Shieldwall Mecha-Pounder
									{ "n", 68011 },	-- Shieldwall Mecha-Pounder
								},
								coord = { 19.0, 62.6, KRASARANG_WILDS },
							}),
						},
					}),
					q(32328, {	-- Victorious Return
						sourceQuests = { 32327 },	-- The Darnassus Mission
						qg = 68077,	-- Fanlyr Silverthorn
						coord = { 40.0, 50.4, TELDRASSIL },
					}),
					q(32404, {	-- Violence in the Arena
						sourceQuests = { 32403 },	-- It Starts in the Sewers
						qg = 68586,	-- Grand Magister Rommath
						coord = { 45.1, 54.0, 502 },
						groups = {
							objective(1, {	-- 0/6 Silver Covenant Enforcer slain
								provider = { "n", 68042 },	-- Silver Covenant Enforcer
							}),
							objective(2, {	-- 0/4 Silver Covenant Spellbow slain
								provider = { "n", 68043 },	-- Silver Covenant Spellbow
							}),
						},
					}),
					q(32257, {	-- Voice of the Gods
						sourceQuests = { 32242 },	-- Buried Secrets
						qg = 67834,	-- Fanlyr Silverthorn
						coord = { 20.9, 15.7, VALE_OF_ETERNAL_BLOSSOMS },
						groups = {
							objective(2, {	-- 0/1 Ancient Korune Tablet
								provider = { "i", 92425 },	-- Ancient Korune Tablet
								coord = { 18.2, 12.0, VALE_OF_ETERNAL_BLOSSOMS },
								cr = 67833,	-- Mercurial Guardian
							}),
						},
					}),
					q(32222, {	-- Wanted: Chief Engineer Cogwrench
						sourceQuests = { 32108 },	-- Domination Point
						provider = { "o", 216322 },	-- Bounty Board
						coord = { 11.8, 54.3, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Chief Engineer Cogwrench slain
								provider = { "n", 68012 },	-- Chief Engineer Cogwrench
								coord = { 21.6, 51.2, KRASARANG_WILDS },
							}),
						},
					}),
					q(32223, {	-- Wanted: Lieutenant Ethan Jacobson
						sourceQuests = { 32108 },	-- Domination Point
						provider = { "o", 216322 },	-- Bounty Board
						coord = { 11.8, 54.3, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/1 Lieutenant Ethan Jacobson slain
								provider = { "n", 68028 },	-- Lieutenant Ethan Jacobson
								coord = { 19.0, 70.8, KRASARANG_WILDS },
							}),
						},
					}),
					q(32131, {	-- We Require More Minerals!
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67402,	-- Zazzix "Toasty" Sparkrocket
						coord = { 79.8, 30.1, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/20 Animatable Stone
								providers = {
									{ "i", 91823 },	-- Animatable Stone
									{ "o", 216160 },	-- Chunk of Stone
								},
								coord = { 78.5, 19.9, KRASARANG_WILDS },
								crs = {
									67441,	-- Shieldwall Engineer
									67971,	-- Shieldwall Engineer
								},
							}),
						},
					}),
					q(32345, {	-- We're Not Monsters!
						sourceQuests = { 32449 },	-- The Ruins of Ogudei
						qg = 68274,	-- Kaelis Sunsoar
						coord = { 36.2, 41.1, 421 },	-- Ruins of Ogudei
						isDaily = true,
						groups = {
							objective(1, {	-- 0/14 Troubled Slave Spirit slain
								provider = { "n", 68074 },	-- Troubled Slave Spirit
							}),
						},
					}),
					q(32330, {	-- What's in the Box?
						sourceQuests = { 32329 },	-- Get My Results!
						qg = 16802,	-- Lor'themar Theron
						coord = { 54.0, 20.4, SILVERMOON_CITY },
						groups = {
							objective(1, {	-- 0/1 Locate the Arcanis Mechanica
								provider = { "n", 68430 },	-- Arcanis Mechanica <Grand Magister Rommath's Guardian>
							}),
							objective(2, {	-- 0/1 Speak with Archmage Aethas Sunreaver
								provider = { "n", 68086 },	-- Archmage Aethas Sunreaver <Kirin Tor>
							}),
							objective(3, {	-- 0/1 Speak with Grand Magister Rommath
								provider = { "n", 68085 },	-- Grand Magister Rommath
							}),
						},
					}),
					q(32136, {	-- Work Order: Fuel
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67535,	-- Boss-Lady Trixel
						coord = { 12.9, 53.4, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32138, {	-- Work Order: Lumber
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67535,	-- Boss-Lady Trixel
						coord = { 12.9, 53.4, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32140, {	-- Work Order: Iron
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67535,	-- Boss-Lady Trixel
						coord = { 12.9, 53.4, KRASARANG_WILDS },
						isDaily = true,
					}),
					q(32132, {	-- Worker Harassment
						sourceQuests = { 32108 },	-- Domination Point
						qg = 67628,	-- Shademaster Kiryn
						coord = { 79.8, 30.4, KRASARANG_WILDS },
						isDaily = true,
						groups = {
							objective(1, {	-- 0/30 Shieldwall Peasant slain
								provider = { "n", 67423 },	-- Shieldwall Peasant
								coord = { 83.4, 22.2, KRASARANG_WILDS },
							}),
						},
					}),
				})),
			}),
			n(VENDORS, {
				n(69059, {	-- Agent Malley <Operation: Shieldwall Quartermaster>
					coord = { 94.5, 29.2, KRASARANG_WILDS },
					races = ALLIANCE_ONLY,
					groups = bubbleDownClassicRep(FACTION_OPERATION_SHIELDWALL, {
						{		-- Neutral
							i(93347),	-- Arcane Badge of the Shieldwall
							i(93346),	-- Deadeye Badge of the Shieldwall
							i(93350),	-- Durable Badge of the Shieldwall
							i(93349),	-- Knightly Badge of the Shieldwall
							i(93348),	-- Mending Badge of the Shieldwall
						}, {	-- Friendly
						}, {	-- Honored
							i(93244),	-- Band of the Shieldwall
							i(93246),	-- Circle of the Shieldwall
							i(93245),	-- Loop of the Shieldwall
							i(93247),	-- Seal of the Shieldwall
							i(93243),	-- Signet of the Shieldwall
						}, {	-- Revered
							i(93258),	-- Arrowflight Medallion
							i(93339),	-- Bon-iy's Unbreakable Cord
							i(93335),	-- Chain of Flaming Arrows
							i(93278),	-- Crab-Leather Tabi
							i(93334),	-- Divide's Loyal Clasp
							i(93332),	-- Girdle of Crushing Strength
							i(93231, {	-- Grand Commendation of Operation: Shieldwall
								races = ALLIANCE_ONLY,
							}),
							i(93274),	-- Greatboots of Flashing Light
							i(93260),	-- Heartwarmer Medallion
							i(93261),	-- Helmbreaker Medallion
							i(93336),	-- Links of Bonded Blood
							i(93276),	-- Odlaw's Everwalkers
							i(93337),	-- Prevenge's Swashbuckling Cinch
							i(93272),	-- Sabatons of the Sullied Shore
							i(93280),	-- Sandals of Oiled Silk
							i(93340),	-- Sash of Bouncing Power
							i(93273),	-- Sea-Soaked Sollerets
							i(93279),	-- Shieldwarden Slippers
							i(93259),	-- Shock-Charger Medallion
							i(93338),	-- Soothing Straps
							i(93277),	-- Statue Summoner's Treads
							i(93275),	-- Totem-Binder Boots
							i(93262),	-- Vaporshield Medallion
							i(93333),	-- Waistplate of Immobility
						}, {	-- Exalted
							i(93168, {	-- Grand Armored Gryphon (MOUNT!)
								cost = 20000000,	-- 2,000g
							}),
						},
					}),
				}),
				n(67751, {	-- Ongrom Black Tooth <Collector of Commissions>
					coord = { 9.71, 51.0, KRASARANG_WILDS },
					races = HORDE_ONLY,
					groups = {
						i(122211, {	-- Music Roll: War March
							cost = { { "i", 91838, 500 } },	-- 500x Lion's Landing Commission
							timeline = { ADDED_6_1_0 },
						}),
						i(92527, {	-- Rodent Crate
							description = USING_THE_RODENT_CRATE_WILL_SPAWN_SUMPRUSH_RODENTS_DESCRIPTION,
							cost = { { "i", 91838, 2000 } },	-- 2,000x Lion's Landing Commission
							groups = {
								pet(1128),	-- Sumprush Rodent (PET!)
							},
						}),
					},
				}),
				n(67881, {	-- Proveditor Grantley <Collector of Commissions>
					coord = { 94.4, 29.3, KRASARANG_WILDS },
					races = ALLIANCE_ONLY,
					groups = {
						i(122202, {	-- Music Roll: High Seas
							cost = { { "i", 91877, 500 } },	-- 500x Domination Point Commission
							timeline = { ADDED_6_1_0 },
						}),
						i(92431, {	-- Portal Reagents: Stormwind
							cost = { { "i", 91877, 5 } },	-- 5x Domination Point Commission
						}),
						i(92532, {	-- Rodent Crate
							description = USING_THE_RODENT_CRATE_WILL_SPAWN_SUMPRUSH_RODENTS_DESCRIPTION,
							cost = { { "i", 91877, 2000 } },	-- 2,000x Domination Point Commission
							groups = {
								pet(1128),	-- Sumprush Rodent (PET!)
							},
						}),
					},
				}),
				n(69060, {	-- Tuskripper Grukna <Dominance Offensive Quartermaster>
					coord = { 10.8, 53.4, KRASARANG_WILDS },
					races = HORDE_ONLY,
					groups = bubbleDownClassicRep(FACTION_DOMINANCE_OFFENSIVE, {
						{		-- Neutral
							i(93342),	-- Dominator's Arcane Badge
							i(93341),	-- Dominator's Deadeye Badge
							i(93345),	-- Dominator's Durable Badge
							i(93344),	-- Dominator's Knightly Badge
							i(93343),	-- Dominator's Mending Badge
						}, {	-- Friendly
						}, {	-- Honored
							i(93249),	-- Dominator's Band
							i(93251),	-- Dominator's Circle
							i(93250),	-- Dominator's Loop
							i(93252),	-- Dominator's Seal
							i(93248),	-- Dominator's Signet
						}, {	-- Revered
							i(93329),	-- Bambrick's Striking Strap
							i(93271),	-- Beach-Born Sandals
							i(93327),	-- Bloodbinder Links
							i(93266),	-- Boots of the Healing Stream
							i(93330),	-- Chang's Changing Cord
							i(93264),	-- Cragchewer Sollerets
							i(93255),	-- Cutstitcher Medallion
							i(93325),	-- Divide's Greatheart Clasp
							i(93232, {	-- Grand Commendation of the Dominance Offensive
								races = HORDE_ONLY,
							}),
							i(93267),	-- Greaves of Manifest Destiny
							i(93263),	-- Groundbreaker Sabatons
							i(93324),	-- Immovable Waistplate
							i(93323),	-- Kwon's Crushing Girdle
							i(93257),	-- Medallion of Mystifying Vapors
							i(93328),	-- Prevenge's Dagger-Carrier
							i(93331),	-- Sash of Surehandedness
							i(93265),	-- Scar Swallower Greatboots
							i(93326),	-- Shigi's Chain of Cheerful Summons
							i(93256),	-- Skullrender Medallion
							i(93270),	-- Slippers of Soothing Balm
							i(93254),	-- Static-Caster's Medallion
							i(93268),	-- Treads of Rejuvenating Mists
							i(93269),	-- Troll-Toe Tabi
							i(93253),	-- Woundripper Medallion
						}, {	-- Exalted
							i(93169, {	-- Grand Armored Wyvern (MOUNT!)
								cost = 20000000,	-- 2,000g
							}),
						},
					}),
				}),
			}),
		},
	}),
})))

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MOP, applyclassicphase(MOP_PHASE_LANDFALL, {
	m(KRASARANG_WILDS, {
		faction(FACTION_DOMINANCE_OFFENSIVE, {
			timeline = { ADDED_5_1_0 },
			groups = {
				n(QUESTS, {
					q(32306),	-- Lumber Collection Tracking - triggered during Work Order: Lumber
					q(32361),	-- triggered after turning in #32352, "A Gathering Storm," part of the Dominance Offensive campaign
					q(32364),	-- triggered after turning in #32448, "Ties with the Past," part of the Dominance Offensive campaign
					q(32437),	-- Tracking Event: Saw Sarannha 1 - triggered at the end of "The Divine Bell," part of the Dominance Offensive campaign
					q(32438),	-- Tracking Event: Saw Sarannha 2 - triggered at the end of "The Divine Bell," part of the Dominance Offensive campaign
				}),
			},
		}),
		faction(FACTION_OPERATION_SHIELDWALL, {
			timeline = { ADDED_5_1_0 },
			groups = {
				n(QUESTS, {
					q(32357),	-- Tracking Event: Event Complete - triggers after watching the RP after turning in "Heart of the Alliance" (questID 32316)
					q(32356),	-- Tracking Event: Ambassadors Summoned - triggers "Heart of the Alliance" completion
					q(32395),	-- Tracking Event: Saw Avartu - triggered while on "The Divine Bell," part of the Operation: Shieldwall campaign (at the end of the quest before killing Avartu)
					q(32339),	-- Rebuilding the Mallet (Tracker) - triggered after turning in The Head and The Harmonic Ointment (The Handle was turned in earlier, but presumably requires all 3), part of the Operation: Shieldwall campaign
					q(32365),	-- Tracking Event: Epilogue Complete - triggered after turning in "The Silence" and watching the RP, part of the Operation: Shieldwall campaign. didn't go off until I left the area and turned in another quest (which is a daily that doesn't normally have any additional tracking quests attached, so i know it was from the final campaign quest)
				}),
			},
		}),
	}),
})));
