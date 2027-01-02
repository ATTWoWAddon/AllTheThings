---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local ALLIANCE_OUTPOSTS_ALLOW_YOU_TO_SET_UP_ADDITIONAL_DESCRIPTION = createLocalizationString({
	readable = "Alliance Outposts allow you to set up additional bases in Zandalar. You can buy Scoutin...",
	constant = "ALLIANCE_OUTPOSTS_ALLOW_YOU_TO_SET_UP_ADDITIONAL_DESCRIPTION",
	export = true,
	text = {
		en = "Alliance Outposts allow you to set up additional bases in Zandalar. You can buy Scouting Reports from Vindicator Jaelaana, the vendor next to Wind's Redemption. Each one will start a mission on your Mission Command Table. After you complete the initial questline, you'll be offered additional missions to upgrade your outposts.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "联盟前哨站让你可以在赞达拉建立更多基地。你可以从“风之救赎”号旁的商人守备官贾拉娜那里购买侦察报告。每份报告都会在你的任务指挥台上开启一个任务。完成初始任务线后，你还会获得额外的任务来升级你的前哨站。",
		-- TODO: tw = "",
	},
});
local IF_NOT_ENCOUNTERED_THE_REGULAR_WAY_THIS_CAN_DESCRIPTION = createLocalizationString({
	readable = "If not encountered the regular way, this can be obtained via party sync. You need to sy...",
	constant = "IF_NOT_ENCOUNTERED_THE_REGULAR_WAY_THIS_CAN_DESCRIPTION",
	export = true,
	text = {
		en = "If not encountered the regular way, this can be obtained via party sync. You need to sync with a character which has just started BFA and gotten the portals unlocked in Boralus, but hasn't proceeded further. You then need to pick up the quest A Dying World and run it again. Continue up to and finish the quest Infusing the Heart. Then this quest should pop up for you.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果不是通过正常途径遇到，可以通过队伍同步获得。你需要与一个刚刚开始争霸艾泽拉斯、已解锁伯拉勒斯传送门但尚未继续推进进度的角色进行同步。然后你需要接取“濒死世界”任务并重新完成一遍。继续推进直到完成“灌注之心”任务。之后此任务应该就会为你弹出。",
		-- TODO: tw = "",
	},
});

local ASPIRANTS_EQUIPMENT_CACHE = i(167744, {	-- Aspirant's Equipment Cache
	sym = {
		{ "sub", "pvp_gear_base", EXPANSION.BFA, SEASON_CORRUPTED, PVP_ASPIRANT },{"merge"},	-- BFA header > Season 4 header > Aspirant gear header
		{ "pop" },	-- discard Aspirant / Combatant Gear header
		{ "pop" },	-- discard item type headers
		{ "modID", 47 },	-- blue. still the wrong iLvl because i can't also apply 2, but it looks better
	},
});

maproot(KUL_TIRAS, BORALUS, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(QUESTS, {
			pvp(n(PVP, {
				n(AZERITE_ESSENCES, {
					i(169902, {	-- Finger-Bone Trophy of Battle (Rank 1)
						description = [[~L.REQUIRES_EARNING_CONQUEST_AND_OPENING_YOUR_WEEKLY_CHEST_DESCRIPTION]],
					}),
					i(169901, {	-- Etched Bone Trophy of the Vanquished (Rank 2)
						description = [[~L.REQUIRES_REACHING_RATING_IN_PVP_AND_OPENING_YOUR_DESCRIPTION]],
					}),
					i(169900, {	-- Rib-Bone Choker of Dominance (Rank 3)
						description = [[~L.THE_AMOUNT_OF_BURGEONING_BATTLEFIELD_FUROR_YOU_RECEIVE_DESCRIPTION]],
						cost = { { "i", 169590, 15 } },	-- 15x Burgeoning Battlefield Furor
					}),
					i(169899, {	-- Polished Skull Trophy (Rank 4)
						description = [[~L.REQUIRES_REACHING_ELITE_RATING_IN_PVP_AND_OPENING_DESCRIPTION]],
						cost = { { "i", 169590, 15 } },	-- 15x Burgeoning Battlefield Furor
						u = REMOVED_FROM_GAME,	-- Removed // Old PvP Elite/Gladiator
					}),
				}),
				q(54978, {	-- Against Overwhelming Odds
					provider = { "n", 135614 },	-- Master Mathias Shaw
					coord = { 70.4, 27.0, BORALUS },
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						i(167100, {	-- Alliance Champion's Cache
							modID = 53,	-- iLvl 415
							sym = {
								SymSelector.select("BFA_WARFRONT_ARATHI_CBD"),	-- Find the Warfront/Arathi/Common Boss Drop Header.
								{"find", "headerID", FACTION_HEADER_ALLIANCE},	-- Select the Faction Header.
								{"extract","sourceID"},	-- Extract Sources
								{"modID", 53},	-- Apply specific modID
							},
						}),
					},
				}),
				q(52944, {	-- Call to Arms: Drustvar
					provider = { "n", 143559 },	-- Grand Marshal Tremblade
					coord = { 56.4, 26.0, BORALUS },
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(56649, {	-- Call to Arms: Mechagon
					provider = { "n", 143559 },	-- Grand Marshal Tremblade
					coord = { 56.4, 26.0, BORALUS },
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(56648, {	-- Call to Arms: Nazjatar
					sourceQuests = { 56156 },	-- A Tempered Blade
					qgs = {
						143559,	-- Grand Marshal Tremblade
						154640,	-- Grand Marshal Tremblade
					},
					coords = {
						{ 56.4, 26.0, BORALUS },
						{ 38.0, 55.4, NAZJATAR },
					},
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(52949, {	-- Call to Arms: Nazmir
					provider = { "n", 143559 },	-- Grand Marshal Tremblade
					coord = { 56.4, 26.0, BORALUS },
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(52782, {	-- Call to Arms: Stormsong Valley
					provider = { "n", 143559 },	-- Grand Marshal Tremblade
					coord = { 56.4, 26.0, BORALUS },
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(52948, {	-- Call to Arms: Tiragarde Sound
					provider = { "n", 143559 },	-- Grand Marshal Tremblade
					coord = { 56.2, 26.0, BORALUS },
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(59019, {	-- Call to Arms: Uldum
					provider = { "n", 143559 },	-- Grand Marshal Tremblade
					coord = { 56.4, 26.0, BORALUS },
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(59018, {	-- Call to Arms: Vale of Eternal Blossoms
					provider = { "n", 143559 },	-- Grand Marshal Tremblade
					coord = { 56.4, 26.0, BORALUS },
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(52950, {	-- Call to Arms: Vol'dun
					provider = { "n", 143559 },	-- Grand Marshal Tremblade
					coord = { 56.4, 26.0, BORALUS },
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(52951, {	-- Call to Arms: Zuldazar
					provider = { "n", 143559 },	-- Grand Marshal Tremblade
					coord = { 56.4, 26.0, BORALUS },
					races = ALLIANCE_ONLY,
					isWeekly = true,
					groups = {
						ASPIRANTS_EQUIPMENT_CACHE,
						i(169614),	-- Call to Arms Distinction
					},
				}),
				q(53295, {	-- Do Your Part
					provider = { "n", 141698 },	-- Kort Ceefer
					coord = { 56.4, 25.8, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						i(163604, {	-- Net-o-Matic 5000
							filterID = CONSUMABLES,
						}),
					},
				}),
				q(53075, {	-- Dueler's Guild
					sourceQuests = { 53073 },	-- Hook Point Investigation
					provider = { "n", 143559 },	-- Grand Marshal Tremblade
					coord = { 56.3, 26.0, BORALUS },
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/1 Speak to a bouncer at the Dueler's Guild.
							provider = { "n", 142238 },	-- Bouncer
							coord = { 57.6, 24.4, BORALUS },
						}),
					},
				}),
				q(53073, {	-- Hook Point Investigation
					provider = { "n", 135614 },	-- Master Mathias Shaw
					coord = { 70.4, 26.9, BORALUS },
					races = ALLIANCE_ONLY,
				}),
				q(56499, {	-- Storming the Battlefields!
					provider = { "n", 143560 },	-- Marshal Gabriel
					coord = { 56.4, 25.8, BORALUS },
					races = ALLIANCE_ONLY,
					sym = {{ "select", "itemID",
						168920,	-- Azerite-Encrusted Timequartz (Rank 1)
						168442,	-- Roiling Blood of the Vanquished (Rank 1)
						168578,	-- Sphere of Suppressed Force (Rank 1)
					}},
				}),
			})),
			n(OUTPOSTS, {
				description = ALLIANCE_OUTPOSTS_ALLOW_YOU_TO_SET_UP_ADDITIONAL_DESCRIPTION,
				groups = {
					i(165880, {	-- Outpost Upgrade: Arom's Stand (CI!)
						cost = { { "c", WAR_RESOURCES, 500 } },
						races = ALLIANCE_ONLY,
						filterID = CONSUMABLES,	-- Might change to Misc later
						groups = {
							mi(2111, {	-- Upgrade: Arom's Stand
								races = ALLIANCE_ONLY,
								groups = {
									q(54306, {	-- Mission Report: Arom's Stand
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 165882,	-- Mission Report (PQI!)
									}),
								},
							}),
							q(54307, {	-- Outpost Upgrade: Arom's Stand
								sourceQuests = { 54306 },	-- Mission Report: Arom's Stand
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
							}),
						},
					}),
					i(165836, {	-- Outpost Upgrade: Brennadam (CI!)
						cost = { { "c", WAR_RESOURCES, 500 } },
						races = ALLIANCE_ONLY,
						filterID = CONSUMABLES,	-- Might change to Misc later
						groups = {
							mi(2109, {	-- Upgrade: Brennadam
								races = ALLIANCE_ONLY,
								groups = {
									q(54262, {	-- Mission Report: Brennadam
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 165838,	-- Mission Report (PQI!)
									}),
								},
							}),
							q(54263, {	-- Outpost Upgrade: Brennadam
								sourceQuests = { 54262 },	-- Mission Report: Brennadam
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
							}),
						},
					}),
					i(165873, {	-- Outpost Upgrade: Castaway Point (CI!)
						cost = { { "c", WAR_RESOURCES, 500 } },
						races = ALLIANCE_ONLY,
						filterID = CONSUMABLES,	-- Might change to Misc later
						groups = {
							mi(2110, {	-- Upgrade: Castaway Point
								races = ALLIANCE_ONLY,
								groups = {
									q(54284, {	-- Mission Report: Castaway Point
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 165875,	-- Mission Report (PQI!)
									}),
								},
							}),
							q(54288, {	-- Outpost Upgrade: Castaway Point
								sourceQuests = { 54284 },	-- Mission Report: Castaway Point
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
							}),
						},
					}),
					i(163043, {	-- Scouting Report: Grimwatt's Crash
						cost = { { "c", WAR_RESOURCES, 50 } },
						races = ALLIANCE_ONLY,
						filterID = CONSUMABLES,	-- Might change to Misc later
						groups = {
							mi(2090, {	-- Grimwatt's Crash
								races = ALLIANCE_ONLY,
								groups = {
									q(53006, {	-- Mission Report: Grimwatt's Crash
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 162977,	-- Mission Report (PQI!)
										groups = {
											i(162975),	-- Grimwatt's Crash (CI!)
										},
									}),
								},
							}),
							q(53007, {	-- Grimwatt's Crash
								sourceQuests = { 53006 },	-- Mission Report: Grimwatt's Crash
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
								groups = {
									objective(1, {	-- 0/1 Outpost claimed
										provider = { "o", 294329 },	-- Alliance Banner
										coord = { 34.1, 63.6, NAZMIR },
									}),
								},
							}),
							mi(2096, {	-- Ambush at Grimwatt's Crash
								races = ALLIANCE_ONLY,
								groups = {
									q(53186, {	-- Mission Report: Ambush at Grimwatt's Crash
										sourceQuests = { 53006 },	-- Mission Report: Grimwatt's Crash
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 163547,	-- Mission Report (PQI!)
										groups = {
											i(163535),	-- Outpost Upgrade
										},
									}),
								},
							}),
							q(53187, {	-- An Unexpected Guest
								sourceQuests = { 53186 },	-- Mission Report: Ambush at Grimwatt's Crash
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
							}),
						},
					}),
					i(163044, {	-- Scouting Report: Mistvine Ledge
						cost = { { "c", WAR_RESOURCES, 100 } },
						races = ALLIANCE_ONLY,
						filterID = CONSUMABLES,	-- Might change to Misc later
						groups = {
							mi(2089, {	-- Mistvine Ledge
								races = ALLIANCE_ONLY,
								groups = {
									q(52962, {	-- Mission Report: Mistvine Ledge
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 162646,	-- Mission Report (PQI!)
										groups = {
											i(162645),	-- Mistvine Ledge (CI!)
										},
									}),
								},
							}),
							q(52963, {	-- Mistvine Ledge
								sourceQuests = { 52962 },	-- Mission Report: Mistvine Ledge
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
								groups = {
									objective(1, {	-- 0/1 Outpost claimed
										provider = { "o", 294150 },	-- Alliance Banner
										coord = { 64.4, 47.4, ZULDAZAR },
									}),
								},
							}),
							mi(2100, {	-- Jungle Escort
								sourceQuests = { 52963 },	-- Mistvine Ledge
								races = ALLIANCE_ONLY,
								groups = {
									q(53306, {	-- Mission Report: Jungle Escort
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 163622,	-- Mission Report (PQI!)
										groups = {
											i(163610),	-- Outpost Upgrade
										},
									}),
								},
							}),
							q(53307, {	-- Jungle Escort
								sourceQuests = { 53306 },	-- Mission Report: Jungle Escort
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
							}),
						},
					}),
					i(163047, {	-- Scouting Report: Mugamba Overlook
						cost = { { "c", WAR_RESOURCES, 100 } },
						races = ALLIANCE_ONLY,
						filterID = CONSUMABLES,	-- Might change to Misc later
						groups = {
							mi(2069, {	-- Mugamba Overlook
								races = ALLIANCE_ONLY,
								groups = {
									q(52851, {	-- Mission Report: Mugamba Overlook
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 162577,	-- Mission Report (PQI!)
										groups = {
											i(162576),	-- Mugamba Overlook (CI!)
										},
									}),
								},
							}),
							q(52852, {	-- Mugamba Overlook
								sourceQuests = { 52851 },	-- Mission Report: Mugamba Overlook
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
								groups = {
									objective(1, {	-- 0/1 Outpost claimed
										provider = { "o", 293899 },	-- Alliance Banner
										coord = { 44.8, 27.4, ZULDAZAR },
									}),
								},
							}),
							mi(2099, {	-- Spare Parts
								sourceQuests = { 52852 },	-- Mugamba Overlook
								races = ALLIANCE_ONLY,
								groups = {
									q(53275, {	-- Mission Report: Spare Parts
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 163602,	-- Mission Report (PQI!)
										groups = {
											i(163600),	-- Outpost Upgrade
										},
									}),
								},
							}),
							q(53276, {	-- Spare Parts
								sourceQuests = { 53275 },	-- Mission Report: Spare Parts
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
							}),
						},
					}),
					i(163048, {	-- Scouting Report: Veiled Grotto
						cost = { { "c", WAR_RESOURCES, 50 } },
						races = ALLIANCE_ONLY,
						filterID = CONSUMABLES,	-- Might change to Misc later
						groups = {
							mi(2068, {	-- Veiled Grotto
								races = ALLIANCE_ONLY,
								groups = {
									q(52801, {	-- Mission Report: Veiled Grotto
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 162553,	-- Mission Report (PQI!)
										groups = {
											i(162543),	-- Veiled Grotto (CI!)
										},
									}),
								},
							}),
							q(52802, {	-- Veiled Grotto
								sourceQuests = { 52801 },	-- Mission Report: Veiled Grotto
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
								groups = {
									objective(1, {	-- 0/1 Outpost claimed
										provider = { "o", 293826 },	-- Alliance Banner
										coord = { 44.5, 36.8, ZULDAZAR },
									}),
								},
							}),
						},
					}),
					i(163046, {	-- Scouting Report: Verdant Hollow
						cost = { { "c", WAR_RESOURCES, 100 } },
						races = ALLIANCE_ONLY,
						filterID = CONSUMABLES,	-- Might change to Misc later
						groups = {
							mi(2070, {	-- Verdant Hollow
								races = ALLIANCE_ONLY,
								groups = {
									q(52886, {	-- Mission Report: Verdant Hollow
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 162604,	-- Mission Report (PQI!)
										groups = {
											i(162603),	-- Verdant Hollow (CI!)
										},
									}),
								},
							}),
							q(52888, {	-- Verdant Hollow
								sourceQuests = { 52886 },	-- Mission Report: Verdant Hollow
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
								groups = {
									objective(1, {	-- 0/1 Outpost claimed
										provider = { "o", 294033 },	-- Alliance Banner
										coord = { 55.3, 25.2, ZULDAZAR },
									}),
								},
							}),
							mi(2098, {	-- Dino Research
								sourceQuests = { 52888 },	-- Verdant Hollow
								races = ALLIANCE_ONLY,
								groups = {
									q(53267, {	-- Mission Report: Dino Research
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 163597,	-- Mission Report (PQI!)
										groups = {
											i(163594),	-- Outpost Upgrade
										},
									}),
								},
							}),
							q(53268, {	-- Dino Research
								sourceQuests = { 53267 },	-- Mission Report: Dino Research
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
							}),
						},
					}),
					i(163041, {	-- Scouting Report: Vulture's Nest
						cost = { { "c", WAR_RESOURCES, 100 } },
						races = ALLIANCE_ONLY,
						filterID = CONSUMABLES,	-- Might change to Misc later
						groups = {
							mi(2091, {	-- Vulture's Nest
								races = ALLIANCE_ONLY,
								groups = {
									q(53043, {	-- Mission Report: Vulture's Nest
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 163039,	-- Mission Report (PQI!)
										groups = {
											i(163038),	-- Vulture's Nest (CI!)
										},
									}),
								},
							}),
							q(53044, {	-- Vulture's Nest
								sourceQuests = { 53043 },	-- Mission Report: Vulture's Nest
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
								groups = {
									objective(1, {	-- 0/1 Outpost claimed
										provider = { "o", 294405 },	-- Alliance Banner
										coord = { 53.7, 37.8, VOLDUN },
									}),
								},
							}),
							mi(2097, {	-- Missing Supplies
								sourceQuests = { 53044 },	-- Vulture's Nest
								races = ALLIANCE_ONLY,
								groups = {
									q(53221, {	-- Mission Report: Missing Supplies
										provider = { "n", 138704 },	-- Mission Command Table
										coord = { 70.5, 27.2, BORALUS },
										races = ALLIANCE_ONLY,
										qi = 163572,	-- Mission Report (PQI!)
										groups = {
											i(163571),	-- Outpost Upgrade
										},
									}),
								},
							}),
							q(53222, {	-- Necessary Supplies
								sourceQuests = { 53221 },	-- Mission Report: Missing Supplies
								provider = { "n", 135612 },	-- Halford Wyrmbane
								coord = { 69.4, 27.0, BORALUS },
								races = ALLIANCE_ONLY,
							}),
						},
					}),
				},
			}),
			q(57126, {	-- ...And Following Seas
				sourceQuests = { 57002 },	-- Old Soldier
				provider = { "n", 150633 },	-- Lady Jaina Proudmoore
				coord = { 69.5, 27.1, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Find Calia Menethil
						provider = { "n", 156589 },	-- Calia Talks
					}),
				},
			}),
			q(51144, {	-- A Bundle of Furs
				sourceQuests = { 47189 },	-- A Nation Divided
				provider = { "n", 124289 },	-- "Risky" Liz Seminario <Fur Trader>
				coord = { 72.2, 16.2, BORALUS },
				races = ALLIANCE_ONLY,
				qi = 159751,	-- Bundle of Warm Furs (PQI!)
			}),
			q(52453, {	-- A Forlorn Hope
				sourceQuests = { 52449 },	-- The Mysterious Island
				provider = { "n", 140495 },
				coord = { 36.4, 62.8, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(58674, {	-- A Gathering of Champions
				sourceQuests = {
					58631,	-- Into Dreams
				},
				provider = { "n", 135614 },	-- Master Mathias Shaw
				coord = { 70.4, 27.0, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(52462, {	-- A Load of Scrap
				sourceQuests = { 46728 },	-- The Nation of Kul Tiras
				provider = { "n", 141274 },	-- Crenzo Sparkshatter
				coord = { 77.1, 16.4, BORALUS },
				races = ALLIANCE_ONLY,
				qi = 160267,	-- Tattered Pants (PQI!)
				groups = {
					objective(1, {	-- 0/1 Scrapped Cloth
						provider = { "i", 160266 },	-- Scrapped Cloth
					}),
					a(ach(12741)),	-- Giving a Scrap (A)
				},
			}),
			q(52762, {	-- A Local Guide
				sourceQuests = { 52246 },	-- Lost Shipment
				provider = { "n", 140649 },	-- Genn Greymane
				coord = { 67.0, 36.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(52151, {	-- A Nation United
				sourceQuests = { 52153 },	-- Siege of Boralus: Lady Ashvane's Return
				provider = { "n", 120788 },	-- Genn Greymane
				coord = { 67.9, 22.2, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(54947, {	-- A Small Team
				sourceQuests = { 54946 },	-- Report to Gila
				provider = { "n", 151100 },	-- Gila Crosswires
				coord = { 67.3, 15.7, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Sapphronetta Flivvers recruited
						provider = { "n", 150117 },	-- Sapphronetta Flivvers
						coord = { 64.8, 32.8, BORALUS },
					}),
					objective(3, {	-- 0/1 Grizzek Fizzwrench recruited
						provider = { "n", 150121 },	-- Grizzek Fizzwrench
						coord = { 65.0, 32.6, BORALUS },
					}),
					objective(4, {	-- 0/1 Cog Captain Winklespring recruited
						provider = { "n", 151102 },	-- Cog Captain Winklespring
						coord = { 51.2, 19.0, BORALUS },
					}),
					objective(6, {	-- 0/1 Expedition Transport slain
						provider = { "n", 150272 },	-- Expedition Transport
					}),
					objective(7, {	-- 0/1 Expedition Scout slain
						provider = { "n", 150215 },	-- Expedition Scout
						coord = { 50.2, 17.6, BORALUS },
					}),
					objective(8, {	-- 0/1 Expedition Scout slain
						provider = { "n", 152410 },	-- Expedition Scout
						coord = { 50.8, 17.6, BORALUS },
					}),
				},
			}),
			q(52252, {	-- An Explosive Entrance
				sourceQuests = { 52762 },	-- A Local Guide
				provider = { "n", 140732 },	-- Flynn Fairwind
				coord = { 67.7, 22.1, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					o_repeated({
						i(161438),	-- Large Azerite Grenade (QI!)
						o(296252),	-- Box of Large Azerite Grenades
						o(293134),	-- Large Azerite Grenade
					}),
				},
			}),
			q(51488, {	-- Archived Knowledge
				sourceQuests = { 51487 },	-- Searching for Answers
				provider = { "n", 137871 },	-- Taelia
				coord = { 60.1, 85.4, BORALUS },
				maps = { STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Brother Alen questioned
						provider = { "n", 133951 },	-- Brother Alen
						coord = { 73.6, 39.4, TIRAGARDE_SOUND },
					}),
					objective(3, {	-- 0/1 Lieutenant Wade slain
						provider = { "n", 138318 },	-- Lieutenant Wade
						coord = { 73.6, 39.4, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(50789, {	-- Clear the Air
				sourceQuests = { 50787 },	-- Make Our Case
				provider = { "n", 135259 },	-- Taelia
				coord = { 49.9, 87.3, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Smoking Payload destroyed
						provider = { "o", 282639 },	-- Smoking Payload
						coord = { 49.7, 87.2, BORALUS },
					}),
				},
			}),
			q(51341, {	-- Daughter of the Sea
				sourceQuests = { 46728 },	-- The Nation of Kul Tiras
				provider = { "n", 120922 },	-- Lady Jaina Proudmoore
				coord = { 65.7, 50.6, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Audience with Katherine Proudmoore
						provider = { "n", 120922 },	-- Lady Jaina Proudmoore
						coord = { 65.6, 50.6, BORALUS },
					}),
				},
			}),
			q(47961, {	-- Drustvar
				sourceQuests = { 47189 },	-- A Nation Divided
				provider = { "n", 139522 },	-- Scouting Map
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(50788, {	-- Enemies Within
				sourceQuests = { 50787 },	-- Make Our Case
				provider = { "n", 135259 },	-- Taelia
				coord = { 49.9, 87.3, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Ashvane combatant slain
						providers = {
							{ "n", 135065 },	-- Ashvane Bodyguard <Ashvane Trading Co.>
							{ "n", 135325 },	-- Ashvane Conspirator <Ashvane Trading Co.>
							{ "n", 139557 },	-- Ashvane Bodyguard <Ashvane Trading Co.>
						},
						coords = {
							{ 49.4, 87.0, BORALUS },
							{ 48.2, 82.6, BORALUS },
						},
					}),
				},
			}),
			q(54495, {	-- Expanding Our Influence
				provider = { "n", 135446 },	-- Vindicator Jaelaana
				coord = { 69.0, 24.7, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(52128, {	-- Ferry Pass
				sourceQuests = { 46729 },	-- The Old Knight
				provider = { "n", 122370 },	-- Cyrus Crestfall
				coord = { 68.0, 21.9, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(50790, {	-- Hot Pursuit
				sourceQuests = {
					50789,	-- Clear the Air
					50788,	-- Enemies Within
				},
				provider = { "n", 135259 },	-- Taelia
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Proudmoore Charger mounted
						provider = { "n", 135672 },	-- Proudmoore Charger
						coord = { 47.8, 81.4, BORALUS },
					}),
					objective(2, {	-- 0/1 Priscilla Ashvane pursued
						provider = { "n", 121360 },	-- Priscilla Ashvane
						coord = { 39.8, 51.2, BORALUS },
					}),
				},
			}),
			q(52246, {	-- Lost Shipment
				sourceQuests = { 52194 },	-- Lost Shipment
				provider = { "n", 140495 },	-- Katherine Proudmoore
				coord = { 67.0, 36.2, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Emery Camden slain
						provider = { "n", 140744 },	-- Emery Camden <Company Accountant>
						coord = { 53.4, 35.2, BORALUS },
					}),
					i(161437),	-- Shipping Contract (QI!)
				},
			}),
			q(50787, {	-- Make Our Case
				sourceQuests = { 50795 },	-- Prepare for Trouble
				provider = { "n", 135335 },	-- Proudmoore Guard
				races = ALLIANCE_ONLY,
			}),
			q(52481, {	-- Of Myth and Fable
				sourceQuests = { 52513 },	-- Lost in Darkness
				provider = { "n", 140495 },	-- Katherine Proudmoore
				coord = { 36.4, 62.8, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(53847, {	-- On Whispered Winds
				provider = { "n", 152000 },	-- Dori'thur
				coord = { 70.7, 26.8, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					spell(290834),	-- Blessing of the Night Warrior
				},
			}),
			q(50795, {	-- Prepare for Trouble
				sourceQuests = { 50110 },	-- Bearers of Bad News
				provider = { "n", 135259 },	-- Taelia
				coord = { 48.9, 75.5, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Proudmoore Guard rallied
						provider = { "n", 135075 },	-- Proudmoore Guard
						coord = { 49.2, 76.4, BORALUS },
					}),
				},
			}),
			q(50972, {	-- Proudmoore's Parley
				sourceQuests = { 50790 },	-- Hot Pursuit
				provider = { "n", 121144 },	-- Katherine Proudmoore <Lord Admiral of Kul Tiras>
				coord = { 48.2, 80.7, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					azeriteItem(155034),	-- Freebooter Cowl
					azeriteItem(155022),	-- Freebooter Tunic
					azeriteItem(155039),	-- Navigator's Robes
					azeriteItem(155032),	-- Navigator's Circlet
					azeriteItem(155021),	-- Outrigger Chainmail
					azeriteItem(155033),	-- Outrigger Helm
					azeriteItem(155031),	-- Sea Raider's Greathelm
					azeriteItem(155020),	-- Sea Raider's Breastplate
					azewrongItem(175297),	-- Freebooter Cowl (no azerite version)
					azewrongItem(175356),	-- Freebooter Tunic (no azerite version)
					azewrongItem(175357),	-- Navigator's Robes (no azerite version)
					azewrongItem(175295),	-- Navigator's Circlet (no azerite version)
					azewrongItem(175355),	-- Outrigger Chainmail (no azerite version)
					azewrongItem(175296),	-- Outrigger Helm (no azerite version)
					azewrongItem(175294),	-- Sea Raider's Greathelm (no azerite version)
					azewrongItem(175354),	-- Sea Raider's Breastplate (no azerite version)
					i(252386, {	-- Admiralty's Upholstered Chair (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(57324, {	-- Sail With the Tide
				-- sourceQuests = { 57126 },	-- ...And Following Seas	-- maybe this one? but it was back in 8.2.5
				provider = { "n", 150633 },	-- Lady Jaina Proudmoore
				coord = { 69.34, 27.15, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Meet Calia Menethil
						provider = { "n", 157234 },	-- Calia Bye
					}),
				},
			}),
			n(QUESTS, sharedData({
				qgs = {
					142063,	-- Tezran
					141584,	-- Zurvan
				},
				coords = {
					{ 71.6, 13.7, BORALUS },
					{ 53.9, 88.4, DAZARALOR },
				},
				isWeekly = true,
			}, {
				q(52834),	-- Seal of Wartorn Fate: Gold
				q(52838),	-- Seal of Wartorn Fate: Piles of Gold
				q(52835),	-- Seal of Wartorn Fate: Marks of Honor
				q(52839),	-- Seal of Wartorn Fate: Additional Marks of Honor
				q(52837),	-- Seal of Wartorn Fate: War Resources
				q(52840),	-- Seal of Wartorn Fate: Stashed War Resources
			})),
			q(51487, {	-- Searching for Answers
				sourceQuests = { 47952 },	-- The Missing Fleet
				provider = { "n", 137866 },	-- Taelia
				coord = { 65.2, 68.7, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sister Adrianna questioned
						provider = { "n", 133974 },	-- Sister Adrianna
						coord = { 68.2, 74.0, BORALUS },
					}),
					objective(2, {	-- 0/1 Brother Darrel questioned
						provider = { "n", 133976 },	-- Brother Darrel
						coord = { 60.4, 85.4, BORALUS },
					}),
					objective(3, {	-- 0/1 Sister Celicia questioned
						provider = { "n", 134033 },	-- Sister Celicia
						coord = { 66.2, 84.8, BORALUS },
					}),
				},
			}),
			q(56043, {	-- Send the Fleet	-- also triggered 56881
				sourceQuests = { 56031 },	-- The Wolf's Offensive
				provider = { "n", 153932 },	-- Genn Greymane
				coord = { 70.6, 27.2, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak to Harbormaster Cyrus Crestfall to set sail
						provider = { "n", 122370 },	-- Cyrus Crestfall <Harbormaster>
						coord = { 68.0, 22.0, BORALUS },
					}),
				},
			}),
			q(52153, {	-- Siege of Boralus: Lady Ashvane's Return
				sourceQuests = { 51445 },	-- Thros, the Blighted Lands
				provider = { "n", 141785 },	-- Katherine Proudmoore
				coord = { 44.7, 62.7, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(47962, {	-- Stormsong Valley
				sourceQuests = { 47189 },	-- A Nation Divided
				provider = { "n", 139522 },	-- Scouting Map
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(47485, {	-- The Ashvane Trading Company
				sourceQuests = { 47181 },	-- The Smoking Gun
				provider = { "n", 122370 },	-- Cyrus Crestfall
				coord = { 67.9, 22.0, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(54088, {	-- The Legend of Mechagon
				sourceQuests = {
					57009,	-- Fame Waits for Gnome One (Nazjatar)
					58708,	-- Fame Waits for Gnome One (Stormwind)
				},
				provider = { "n", 150208 },	-- Tinkmaster Overspark
				coord = { 67.2, 15.6, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Tinkmaster Overspark slain
						provider = { "n", 150208 },	-- Tinkmaster Overspark <Chief Architect of Gnomish Engineering>
						coord = { 67.4, 15.6, BORALUS },
					}),
				},
			}),
			q(49223, {	-- The Long Con
				sourceQuests = { 49523 },	-- A Bad Deal
				provider = { "n", 129940 },	-- Roko <Wandering Merchant> (mobileNPC)
				coord = { 70.3, 8.4, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Carentan slain
						provider = { "n", 142644 },	-- Carentan
						coord = { 61.4, 39.4, BORALUS },
					}),
				},
			}),
			q(52449, {	-- The Mysterious Island
				sourceQuests = { 52445 },	-- Tol Dagor: The Fourth Key
				provider = { "n", 140732 },	-- Flynn Fairwind
				coord = { 68.0, 22.6, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Report to Katherine Proudmoore in Boralus
						provider = { "n", 140495 },	-- Katherine Proudmoore <Lord Admiral of Kul Tiras>
						coord = { 67.0, 36.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(56378, {	-- The Missing Crew
				-- sourceQuests = {  },	-- UNKNOWN
				provider = { "n", 135681 },	-- Grand Admiral Jes-Tereth
				coord = { 67.9, 26.4, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Captain Stonestare found
						provider = { "n", 154901 },	-- Captain Stonestare <Airship Command>
						coord = { 82.8, 42.6, NAZJATAR },
					}),
					objective(2, {	-- 0/1 Captain Greensails found
						provider = { "n", 154896 },	-- Captain Greensails
						coord = { 39.6, 75.0, NAZJATAR },
					}),
					objective(3, {	-- 0/1 Thermospark found
						provider = { "n", 154899 },	-- Skycaptain Thermospark
						coord = { 25.6, 30.6, NAZJATAR },
					}),
					follower(1182),	-- Grand Admiral Jes-Tereth
				},
			}),
			q(47952, {	-- The Missing Fleet
				sourceQuests = { 47962 },	-- Stormsong Valley
				provider = { "n", 121235 },	-- Taelia
				coord = { 68.1, 22.2, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(47181, {	-- The Smoking Gun
				sourceQuests = { 47960 },	-- Tiragarde Sound
				provider = { "n", 121239 },	-- Flynn Fairwind
				coord = { 67.7, 22.0, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Water Barrel shot
						provider = { "n", 124859 },	-- Water Barrel
					}),
				},
			}),
			q(54992, {	-- The Start of Something Bigger
				sourceQuests = { 54947 },	-- A Small Team
				provider = { "n", 150145 },	-- Gila Crosswires
				coord = { 43.3, 32.0, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Expedition Gyrocopter boarded
						provider = { "n", 150199 },	-- Expedition Gyrocopter
						coord = { 43.0, 31.4, BORALUS },
					}),
				},
			}),
			q(48622, {	-- The Vanishing Lord
				sourceQuests = { 47961 },	-- Drustvar
				altQuests = { 53434 },	-- The Vanishing Lord
				provider = { "n", 121235 },	-- Taelia
				coord = { 68.0, 22.0, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Meet with Cyril White
						provider = { "n", 130419 },	-- Cyril White <Mayor of Fallhaven>
						coord = { 56.2, 35.2, DRUSTVAR },
					}),
				},
			}),
			q(56031, {	-- The Wolf's Offensive
				description = IF_NOT_ENCOUNTERED_THE_REGULAR_WAY_THIS_CAN_DESCRIPTION,
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(51489, {	-- Time to Leave
				sourceQuests = { 51488 },	-- Archived Knowledge
				provider = { "n", 137871 },	-- Taelia
				coord = { 73.6, 39.5, TIRAGARDE_SOUND },
				races = ALLIANCE_ONLY,
			}),
			q(47960, {	-- Tiragarde Sound
				sourceQuests = { 47189 },	-- A Nation Divided
				provider = { "n", 139522 },	-- Scouting Map
				coord = { 68.3, 22.1, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(52800, {	-- Tol Dagor: The Ashvane Overseer
				sourceQuests = { 50972 },	-- Proudmoore's Parley
				provider = { "n", 122370 },	-- Cyrus Crestfall
				coord = { 67.9, 22.0, BORALUS },
				races = ALLIANCE_ONLY,
				lvl = 10,
				groups = {
					objective(1, {	-- 0/1 Tol Dagor Master Key
						provider = { "i", 163161 },	-- Tol Dagor Master Key
						cr = 127503,	-- Overseer Korgus <Ashvane Company>
					}),
					objective(2, {	-- 0/1 Overseer Korgus slain
						provider = { "n", 127503 },	-- Overseer Korgus <Ashvane Company>
					}),
				},
			}),
			q(49715, {	-- Trouble at Greystone Keep
				-- sourceQuests = { 50790 },	-- Hot Pursuit	-- TODO maybe earlier? maybe none?
				provider = { "n", 130377 },	-- Courier Gerald
				coord = { 69.2, 11.6, BORALUS },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(52194, {	-- What You May Regret
				provider = { "n", 122370 },	-- Cyrus Crestfall
				coord = { 67.9, 22.0, BORALUS },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Genn Greymane
						provider = { "n", 140649 },	-- Genn Greymane <King of Gilneas>
						coord = { 67.2, 36.2, TIRAGARDE_SOUND },
					}),
				},
			}),
			q(53815, {	-- Whatever Happened to Saffy Flivvers?
				sourceQuests = { 55119 },	-- Reporting In!
				provider = { "n", 143851 },	-- Kelsey Steelspark
				coord = { 67.8, 26.2, BORALUS },
				races = ALLIANCE_ONLY,
			}),
			q(75877, {	-- Time to Fly
				description = [[~L.REACHING_LEVEL_WILL_MAKE_THIS_QUEST_POP_UP_DESCRIPTION]],
				lvl = 30,
				races = ALLIANCE_ONLY,
				timeline = { ADDED_10_1_5 },
				groups = { i(206567) },	-- Harbor Gryphon (MOUNT!)
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(KUL_TIRAS, {
		m(BORALUS, {
			n(QUESTS, {
				-- Outpost Upgrades
				q(54292),	-- Brennadam completed
				q(54296),	-- Castaway Point completed
				q(54305),	-- Mission Report: Arom's Stand
				q(54293),	-- Mission Report: Castaway Point
				------ Stay awhile and listen ------ (TODO: upgrade to proper HQT in Boralus)
				hqt(54870),	-- "Stay a while and listen" type conversation between Jaina and Katherine Proudmoore next to the flight master. Available during the war campaign after Clearing Out the Cache.
				hqt(55464),	-- "Stay a while and listen" type conversation between Jaina and Tandred Proudmoore in Proudmoore Keep at 48, 60. Obtainable after Sail with the Tides completed.
			}),
		}),
	}),
}));
