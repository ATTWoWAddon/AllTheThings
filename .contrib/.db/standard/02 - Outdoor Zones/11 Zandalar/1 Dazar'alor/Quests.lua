---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local HORDE_OUTPOSTS_ALLOW_YOU_TO_SET_UP_ADDITIONAL_DESCRIPTION = createLocalizationString({
	readable = "Horde Outposts allow you to set up additional bases in Kul Tiras. You can buy Scouting...",
	constant = "HORDE_OUTPOSTS_ALLOW_YOU_TO_SET_UP_ADDITIONAL_DESCRIPTION",
	export = true,
	text = {
		en = "Horde Outposts allow you to set up additional bases in Kul Tiras. You can buy Scouting Reports from Ransa, the vendor next to The Banshee's Wail. Each one will start a mission on your Mission Command Table. After you complete the initial questline, you'll be offered additional missions to upgrade your outposts.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "部落前哨站可以让你在库尔提拉斯建立额外的基地。你可以从女妖之嚎号旁的商人兰莎处购买侦察报告。每一份都会在你的任务指挥桌上开启一项任务。完成初始任务线后，你将获得额外任务来升级你的前哨站。",
		-- TODO: tw = "",
	},
});
local IF_NOT_ENCOUNTERED_THE_REGULAR_WAY_THIS_CAN_D0CC6_DESCRIPTION = createLocalizationString({
	readable = "If not encountered the regular way, this can be obtained via party sync. You need to sy...",
	constant = "IF_NOT_ENCOUNTERED_THE_REGULAR_WAY_THIS_CAN_D0CC6_DESCRIPTION",
	export = true,
	text = {
		en = "If not encountered the regular way, this can be obtained via party sync. You need to sync with a character has not yet started BFA. You then need to pick up the quest A Dying World and run it again. Continue up to and finish the quest Infusing the Heart. Then this quest should pop up for you.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果不是通过常规途径接到，也可以通过队伍同步获得。你需要与一名尚未开始争霸艾泽拉斯内容的角色进行同步。然后接取任务“濒死的世界”并重新完成它。继续推进并完成任务“灌注之心”，之后这个任务应该就会出现在你面前。",
		-- TODO: tw = "",
	},
});

maproot(ZANDALAR, THE_GREAT_SEAL, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(QUESTS, {
		-- TODO: TO SOLVE:
			-- when does "who seeks the seekers?" become available?  seen as early as "the prophet's ploy," but may be available sooner.
			-- verify SQ for "the blood gate."  it may become available after "ateena's fall."  also, is "halting the empire's fall" (which sends you to baine, who offers this quest) a breadcrumb? "the blood gate" isn't hidden like quests typically are when you have their breadcrumb in their log, so i'm not sure if "halting" is optional/disappears/becomes unavailable after doing "the blood gate."  also, is it available with *only* having done nazmir, or do you also have to finish the main zuldazar questline as well?
			-- figure out if "The Warchief's Order" and "The Warfront Looms" are breadcrumbs. they're both auto-popup quests after you hit 120, unlock WQs, and relog. they both direct you to go to dazar'alor and speak with an NPC to pursue nazjatar and the arathi warfront, respectively.

			n(OUTPOSTS, {
				description = HORDE_OUTPOSTS_ALLOW_YOU_TO_SET_UP_ADDITIONAL_DESCRIPTION,
				groups = {
					header(HEADERS.Item, 165728, {	-- Outpost Upgrade: The Great Seal
						mi(2106, {	-- Upgrade: The Great Seal
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							cost = {{"i",165728,1}},	-- Outpost Upgrade: The Great Seal
							groups = {
								q(54225, {	-- Mission Report: The Great Seal
									provider = { "n", 138706 },	-- Mission Command Table
									coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
									races = HORDE_ONLY,
									qi = 165726,	-- Mission Report (PQI!)
								}),
							},
						}),
						q(54231, {	-- Outpost Upgrade: The Great Seal
							sourceQuests = { 54225 },	-- Mission Report: The Great Seal
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Inspect the Mission Command Table at The Great Seal
									provider = { "n", 147244 },	-- Mission Command Table
								}),
							},
						}),
					}),
					header(HEADERS.Item, 165804, {	-- Outpost Upgrade: Vulpera Hideaway
						mi(2108, {	-- Upgrade: Vulpera Hideaway
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							cost = {{"i",165804,1}},	-- Outpost Upgrade: Vulpera Hideaway
							groups = {
								q(54258, {	-- Mission Report: Vulpera Hideaway
									provider = { "n", 138704 },	-- Mission Command Table
									coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
									races = HORDE_ONLY,
									qi = 165803,	-- Mission Report (PQI!)
								}),
							},
						}),
						q(54260, {	-- Outpost Upgrade: Vulpera Hideaway
							sourceQuests = { 54258 },	-- Mission Report: Vulpera Hideaway
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.Item, 165750, {	-- Outpost Upgrade: Zul'jan Ruins
						mi(2107, {	-- Upgrade: Zul'jan Ruins
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							cost = {{"i",165750,1}},	-- Outpost Upgrade: Zul'jan Ruins
							groups = {
								q(54239, {	-- Mission Report: Zul'jan Ruins
									provider = { "n", 138704 },	-- Mission Command Table
									coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
									races = HORDE_ONLY,
									qi = 165752,	-- Mission Report (PQI!)
								}),
							},
						}),
						q(54240, {	-- Outpost Upgrade: Zul'jan Ruins
							sourceQuests = { 54239 },	-- Mission Report: Zul'jan Ruins
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.Item, 162119, {	-- Hillcrest Pasture
						mi(1967, {	-- Hillcrest Pasture
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							cost = {{"i",162533,1}},	-- Scouting Report: Hillcrest Pasture
							groups = {
								i(162119),	-- Hillcrest Pasture (QS!)
							},
						}),
						q(52478, {	-- Mission Report: Hillcrest Pasture
							qs = 162119,	-- Hillcrest Pasture (QS!)
							qi = 162123,	-- Mission Report (QI!)
							coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
							lockCriteria = { 1, "questID", 53743 },	-- Hillcrest Pasture (mission completed)
						}),
						q(52479, {	-- Hillcrest Pasture
							sourceQuests = { 52478 },	-- Mission Report: Hillcrest Pasture
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Outpost claimed
									provider = { "o", 293550 },	-- Horde Banner
									coord = { 53.4, 77.5, STORMSONG_VALLEY },
								}),
							},
						}),
					}),
					header(HEADERS.Item, 161482, {	-- Mudfisher Cove
						mi(1965, {	-- Mudfisher Cove
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							cost = {{"i",162535,1}},	-- Scouting Report: Mudfisher Cove
							groups = {
								i(161482),	-- Mudfisher Cove (QS!)
							},
						}),
						q(52313, {	-- Mission Report: Mudfisher Cove
							qs = 161482,	-- Mudfisher Cove (QS!)
							qi = 161484,	-- Mission Report (QI!)
							coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
							lockCriteria = { 1, "questID", 53745 },	-- Mudfisher Cove (mission completed)
						}),
						q(52314, {	-- Mudfisher Cove
							sourceQuests = { 52313 },	-- Mission Report: Mudfisher Cove
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Outpost claimed
									provider = { "o", 293297 },	-- Horde Banner
									coord = { 61.8, 16.5, DRUSTVAR },
								}),
							},
						}),
						mi(2095, {	-- Wicker Defense
							sourceQuests = { 52314 },	-- Mudfisher Cove
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							groups = {
								i(163334),	-- Outpost Upgrade (QS!)
							},
						}),
						q(53125, {	-- Mission Report: Into The Wicker (Per Character)
							qs = 163334,	-- Outpost Upgrade (QS!)
							qi = 163335,	-- Mission Report (QI!)
							coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
						}),
						q(53126, {	-- The Wicker Totem (Per Character)
							sourceQuests = { 53125 },	-- Mission Report: Into The Wicker
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.Item, 161385, {	-- Stonefist Watch
						mi(1963, {	-- Stonefist Watch
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							cost = {{"i",162531,1}},	-- Scouting Report: Stonefist Watch
							groups = {
								i(161385),	-- Stonefist Watch (QS!)
							},
						}),
						q(52221, {	-- Mission Report: Stonefist Watch
							qs = 161385,	-- Stonefist Watch (QS!)
							qi = 161386,	-- Mission Report (QI!)
							coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
							lockCriteria = { 1, "questID", 53740 },	-- Stonefist Watch (mission completed)
						}),
						q(52222, {	-- Stonefist Watch
							sourceQuests = { 52221 },	-- Mission Report: Stonefist Watch
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Outpost claimed
									provider = { "o", 292868 },	-- Horde Banner
									coord = { 53.3, 63.2, TIRAGARDE_SOUND },
								}),
							},
						}),
						mi(2092, {	-- Spare Parts
							sourceQuests = { 52222 },	-- Stonefist Watch
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							groups = {
								i(163184),	-- Outpost Upgrade (QS!)
							},
						}),
						q(53081, {	-- Mission Report: Spare Parts (Per Character)
							qs = 163184,	-- Outpost Upgrade (QS!)
							qi = 163185,	-- Mission Report (QI!)
							coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
						}),
						q(53082, {	-- Spare Parts (Per Character)
							sourceQuests = { 53081 },	-- Mission Report: Spare Parts
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.Item, 162511, {	-- Stonetusk Watch
						mi(2067, {	-- Stonetusk Watch
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							cost = {{"i",162534,1}},	-- Scouting Report: Stonetusk Watch
							groups = {
								i(162511),	-- Stonetusk Watch (QS!)
							},
						}),
						q(52776, {	-- Mission Report: Stonetusk Watch
							qs = 162511,	-- Stonetusk Watch (QS!)
							qi = 162512,	-- Mission Report (QI!)
							coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
							lockCriteria = { 1, "questID", 53742 },	-- Stonetusk Watch (mission completed)
						}),
						q(52777, {	-- Stonetusk Watch
							sourceQuests = { 52776 },	-- Mission Report: Stonetusk Watch
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Outpost claimed
									provider = { "o", 293734 },	-- Horde Banner
									coord = { 39.3, 68.2, STORMSONG_VALLEY },
								}),
							},
						}),
						mi(2093, {	-- Giant Slaying
							sourceQuests = { 52777 },	-- Stonetusk Watch
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							groups = {
								i(163190),	-- Outpost Upgrade (QS!)
							},
						}),
						q(53100, {	-- Mission Report: Giant Slaying (Per Character)
							qs = 163190,	-- Outpost Upgrade (QS!)
							qi = 163191,	-- Mission Report (QI!)
							coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
						}),
						q(53101, {	-- Nettin' Ettin (Per Character)
							sourceQuests = { 53100 },	-- Mission Report: Giant Slaying
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.Item, 161449, {	-- Swiftwind Post
						mi(1964, {	-- Swiftwind Post
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							cost = {{"i",162536,1}},	-- Scouting Report: Swiftwind Post
							groups = {
								i(161449),	-- Swiftwind Post (QS!)
							},
						}),
						q(52275, {	-- Mission Report: Swiftwind Post
							qs = 161449,	-- Swiftwind Post (QS!)
							qi = 161483,	-- Mission Report (QI!)
							coord = { 51.59, 99.58, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
							lockCriteria = { 1, "questID", 53744 },	-- Swiftwind Post (mission completed)
						}),
						q(52276, {	-- Swiftwind Post
							sourceQuests = { 52275 },	-- Mission Report: Swiftwind Post
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.44, 62.67, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Outpost claimed
									provider = { "o", 293121 },	-- Horde Banner
									coord = { 66.1, 59.4, DRUSTVAR },
								}),
							},
						}),
						mi(2094, {	-- Nature Calls
							sourceQuests = { 52276 },	-- Swiftwind Post
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							groups = {
								i(163193),	-- Outpost Upgrade (QS!)
							},
						}),
						q(53102, {	-- Mission Report: Nature Calls (Per Character)
							qs = 163193,	-- Outpost Upgrade (QS!)
							qi = 163194,	-- Mission Report (QI!)
							coord = { 51.59, 99.58, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
						}),
						q(53103, {	-- Wicker Magic (Per Character)
							sourceQuests = { 53102 },	-- Mission Report: Nature Calls
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.44, 62.67, ZULDAZAR },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.Item, 161487, {	-- Windfall Cavern
						mi(1966, {	-- Windfall Cavern
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							cost = {{"i",162532,1}},	-- Scouting Report: Windfall Cavern
							groups = {
								i(161487),	-- Windfall Cavern (QS!)
							},
						}),
						q(52319, {	-- Mission Report: Windfall Cavern
							qs = 161487,	-- Windfall Cavern (QS!)
							qi = 161488,	-- Mission Report (QI!)
							coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
							lockCriteria = { 1, "questID", 53741 },	-- Windfall Cavern (mission completed)
						}),
						q(52320, {	-- Windfall Cavern
							sourceQuests = { 52319 },	-- Mission Report: Windfall Cavern
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Outpost claimed
									provider = { "o", 293314 },	-- Horde Banner
									coord = { 60.4, 25.4, STORMSONG_VALLEY },
								}),
							},
						}),
					}),
					header(HEADERS.Item, 161121, {	-- The Wolf's Den
						mi(1880, {	-- Wolf's Den
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							cost = {{"i",162530,1}},	-- Scouting Report: Wolf's Den
							groups = {
								i(161121),	-- The Wolf's Den (QS!)
							},
						}),
						q(52005, {	-- Mission Report: Wolf's Den
							qs = 161121,	-- The Wolf's Den (QS!)
							qi = 161152,	-- Mission Report (QI!)
							coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
							lockCriteria = { 1, "questID", 53739 },	-- The Wolf's Den (mission completed)
						}),
						q(52127, {	-- Wolf's Den
							sourceQuests = { 52005 },	-- Mission Report: Wolf's Den
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Outpost claimed
									provider = { "o", 292390 },	-- Horde Banner
									coord = { 62.3, 13.5, TIRAGARDE_SOUND },
								}),
							},
						}),
						mi(1957, {	-- Wolves For The Den
							sourceQuests = { 52127 },	-- Wolf's Den
							races = HORDE_ONLY,
							cr = 138706,	-- Mission Command Table
							groups = {
								i(163507),	-- Outpost Upgrade (QS!)
							},
						}),
						q(53151, {	-- Mission Report: Wolves For The Den
							qs = 163507,	-- Outpost Upgrade (QS!)
							qi = 163519,	-- Mission Report (QI!)
							coord = { 51.5, 99.5, DAZARALOR },	-- The Banshee's Wail Location
							races = HORDE_ONLY,
							lockCriteria = { 1, "questID", 53152 },	-- Wolves For The Den
						}),
						q(53152, {	-- Wolves For The Den
							sourceQuests = { 53151 },	-- Mission Report: Wolves For The Den
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
					}),
				},
			}),
			pvp(n(PVP, {
				q(54979, {	-- Against Overwhelming Odds
					qg = 138708,	-- Garona Halforcen
					coord = { 51.6, 99.7, DAZARALOR },
					races = HORDE_ONLY,
					isWeekly = true,
				}),
			})),
			q(58672, {	-- A Gathering of Champions
				sourceQuests = {
					58631,	-- Into Dreams
				},
				provider = { "n", 161458 },	-- Valeera Sanguinar
				coord = { 54.7, 30.8, THE_GREAT_SEAL },
				races = HORDE_ONLY,
			}),
			q(51465, {	-- A Load of Scrap
				sourceQuests = { 46931 },	-- Speaker of the Horde
				provider = { "n", 137818 },	-- Myxle "The Searat" Gutwrench
				coord = { 44.9, 39.6, DAZARALOR },
				races = HORDE_ONLY,
				qi = 160267,	-- Tattered Pants (PQI!)
				groups = {
					objective(1, {	-- 0/1 Scrapped Cloth
						provider = { "i", 160266 },	-- Scrapped Cloth
					}),
					h(ach(13056)),	-- Giving a Scrap (H)
				},
			}),
			q(49122, {	-- A Port in Peril
				sourceQuests = {
					50881,	-- Royal Report
					47432,	-- The Bargain is Struck (Paku)
					48897,	-- The Bargain is Struck (Gonk)
					49663,	-- False Prophecies
				},
				sourceQuestNumRequired = 3,
				provider = { "n", 120740 },	-- King Rastakhan
				coord = { 49.8, 46.4, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(50240, {	-- A Slip of the Tongue
				provider = { "n", 132989 },	-- Blind Tra'wala
				coord = { 53.6, 9.4, DAZARALOR },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Pack of Pterrordax Snacks
						providers = {
							{ "i", 156839 },	-- Pack of Pterrordax Snacks
							{ "o", 280984 },	-- Pack of Pterrordax Snacks
						},
						coord = { 52.3, 12.1, DAZARALOR },
					}),
				},
			}),
			q(47437, {	-- Competitive Devotion
				sourceQuests = {
					47434,	-- Restraining Order
					47435,	-- Pterrortorial Dispute
				},
				provider = { "n", 126564 },	-- Hexlord Raal
				coord = { 40.8, 11.4, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Guardian of the Tombs slain
						provider = { "n", 127072 },	-- Guardian of the Tombs
						coord = { 40.8, 11.4, DAZARALOR },
					}),
					objective(2, {	-- 0/1 Guardian of the Rites slain
						provider = { "n", 127073 },	-- Guardian of the Rites
					}),
					objective(3, {	-- 0/1 Guardian of the Dead slain
						provider = { "n", 127074 },	-- Guardian of the Dead
						coord = { 44.4, 16.2, DAZARALOR },
					}),
				},
			}),
			q(47442, {	-- Curse of Jani
				sourceQuests = { 47441 },	-- Pests
				provider = { "n", 126334 },	-- Jani
				coord = { 35.4, 7.7, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Nokano bitten
						provider = { "n", 127669 },	-- Nokano
						coord = { 40.2, 19.0, DAZARALOR },
					}),
				},
			}),
			q(46929, {	-- Deterrent
				sourceQuests = { 46926 },	-- Shakedown
				provider = { "n", 135441 },	-- Zolani
				coord = { 50.0, 84.9, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Amani Head
						provider = { "i", 160107 },	-- Amani Head
						cr = 120900,	-- Amani Warrior
					}),
					objective(2, {	-- 0/6 Sandfury Head
						provider = { "i", 158898 },	-- Sandfury Head
						crs = {
							121017,	-- Sandfury Axe Thrower <Sandfury Tribe>
							130230,	-- Sandfury Dunerider
							130242,	-- Sandfury Speaker <Sandfury Troll Ambassador>
						},
					}),
					i(155305),	-- Golden City Greatcloak
					i(155267),	-- Zanchuli Wristwraps
					i(155268),	-- Rastari Vambraces
					i(155269),	-- Torcalin Bracers
					i(155270),	-- Jambani Armbands
					--
					a(i(155051)),	-- Freebooter Bracers
					a(i(155048)),	-- Navigator's Cuffs
					a(i(155050)),	-- Outrigger Bracers
					a(i(155049)),	-- Sea Raider's Bracers
				},
			}),
			q(47422, {	-- Dire Situation
				sourceQuests = { 47437 },	-- Competitive Devotion
				provider = { "n", 126560 },	-- Wardruid Loti
				coord = { 46.0, 13.0, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Dregada slain
						provider = { "n", 127079 },	-- Dregada
						coord = { 43.8, 7.6, DAZARALOR },
					}),
					i(159102),	-- Raal's Spare Hexxer
					i(159100),	-- Crimson Cultist Scepter
					i(159099),	-- Pa'ku Adherent's Talons
					i(159098),	-- Wardruid's Cutter
					i(159101),	-- Loti's Favorite Longspear
					i(159097),	-- Pa'ku-Blessed Greatbow
					i(159104),	-- Crimson Cultist Pummeler
					i(159103),	-- Dregada's Greatsword
				},
			}),
			q(47313, {	-- Discreet Discussions
				sourceQuests = { 47513 },	-- Vol'dun
				provider = { "n", 133050 },	-- Princess Talanji
				coord = { 40.1, 69.4, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Lieutenant Sekal questioned
						provider = { "n", 122229 },	-- Enforcer Sekal
						coord = { 50.0, 37.4, DAZARALOR },
					}),
					objective(3, {	-- 0/1 Bladeguard Gortok questioned
						provider = { "n", 123243 },	-- Enforcer Gortok
						coord = { 52.2, 37.6, DAZARALOR },
					}),
					objective(4, {	-- 0/1 Lieutenant Dakanji questioned
						provider = { "n", 122231 },	-- Enforcer Dakanji
						coord = { 54.4, 35.8, DAZARALOR },
					}),
				},
			}),
			q(48454, {	-- Evidence of Evil
				sourceQuests = { 48452 },	-- The Red Market
				provider = { "n", 126148 },	-- Witch Doctor Jala
				coord = { 44.3, 82.1, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(54494, {	-- Expanding Our Influence
				sourceQuests = {	-- while the SQs are part of the war campaign, the pursuit of upgrades/additional outposts is not, so i'm leaving this here
					51985,	-- Return to Zuldazar (Drustvar foothold)
					51986,	-- Return to Zuldazar (Stormsong Valley foothold)
					51984,	-- Return to Zuldazar (Tiragarde Sound foothold)
				},
				provider = { "n", 135447 },	-- Ransa Greyfeather
				coord = { 58.0, 62.6, ZULDAZAR },	-- technically Zuldazar, but on the Dazar'alor docks, so it makes more sense to be here
				races = HORDE_ONLY,
				isBreadcrumb = true,	-- can't pick up/complete if you independently pursued upgrades
			}),
			q(47423, {	-- Forbidden Practices
				sourceQuests = { 47445 },	-- The Zanchuli Council
				provider = { "n", 126560 },	-- Wardruid Loti
				coord = { 45.0, 23.9, DAZARALOR },
				races = HORDE_ONLY,
				qi = 152627,	-- Loti's Totem (PQI!)
				groups = {
					objective(1, {	-- 0/9 Crimson Cultist slain
						provider = { "n", 138249 },	-- Crimson Cultist
					}),
				},
			}),
			q(47439, {	-- Gonk, Lord of the Pack
				sourceQuests = { 47438 },	-- Picking a Side
				altQuests = { 47440 },	-- Pa'ku, Master of Winds
				provider = { "n", 126560 },	-- Wardruid Loti
				coord = { 42.4, 9.00, DAZARALOR },
				races = HORDE_ONLY,
				DisablePartySync = true,
				groups = {
					objective(1, {	-- 0/1 Bargain with Gonk
						provider = { "n", 127444 },	-- Gonk
						coord = { 48.2, 32.2, ZULDAZAR },
					}),
				},
			}),
			q(49421, {	-- Hunting Zul
				sourceQuests = {	-- one or the other
					50433,	-- Zanchuli Disbanded
					51111,	-- King or Prey
				},
				provider = { "n", 141555 },	-- Baine Bloodhoof
				coord = { 41.1, 72.2, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(56249, {	-- I Am the Trashmaster
				description = [[~L.YOU_NEED_TO_GET_TRASHMASTERS_MANTLE_FROM_K_DESCRIPTION]],
				sourceQuest = 47442,	-- Curse of Jani
				provider = { "n", 126334 },	-- Jani <Loa of Scavengers>
				coord = { 35.3, 7.70, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Trashmaster's Mantle
						cost = {{ "i", 168970, 1 }},	-- Trashmaster's Mantle
					}),
					i(169394),	-- Richly Appointed Drape
					title(324),	-- Trashmaster
				},
			}),
			q(47315, {	-- Into the Dunes
				sourceQuests = { 47314 },	-- Rumors of Exile
				provider = { "n", 122320 },	-- Bladeguard Kaja
				coord = { 49.9, 31.6, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Pterrordax mounted
						provider = { "n", 122347 },	-- Pterrordax
						coord = { 58.0, 19.8, ZULDAZAR },
					}),
				},
			}),
			q(49917, {	-- Kaja'mite? Kaja'must!
				sourceQuests = { 49310 },	-- The Prophet's Ploy
				provider = { "n", 130932 },	-- Nok'tal
				coord = { 65.4, 82.6, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(51555, {	-- Keep Them On Task
				sourceQuests = {	-- 'zanchuli disbanded' and 'king or prey' are breadcrumbs if you don't pick up the quest asap, it unlocked earlier
					47509,	-- Terrace of the Chosen (may actually show up as late as "Mistress of Lies," which is when i noticed it. but baine gave "Terrace" and after i did it this was available when i next went to town after "Mistress"
					50433,	-- Zanchuli Disbanded
					51111,	-- King or Prey
				},
				provider = { "n", 141555 },	-- Baine Bloodhoof
				coord = { 41.1, 72.2, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(52472, {	-- Make Loh Go
				sourceQuests = { 52131 },	-- We Need Each Other
				provider = { "n", 134346 },	-- Toki
				coord = { 56.3, 91.5, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Toki
						provider = { "n", 134346 },	-- Toki
						coord = { 56.2, 91.6, DAZARALOR },
					}),
				},
			}),
			q(47521, {	-- Midnight in the Garden of the Loa
				sourceQuests = {
					47518,	-- Raal
					47520,	-- Walls Have Ears
				},
				provider = { "n", 133324 },	-- Hexlord Raal
				coord = { 42.5, 9.5, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride Ata the Winglord
						provider = { "n", 127414 },	-- Ata the Winglord
						coord = { 42.4, 9.8, DAZARALOR },
					}),
				},
			}),
			q(48405, {	-- Mista Nice
				sourceQuests = { 48404 },	-- The Scamps
				provider = { "n", 125312 },	-- Scrollsage Rooka
				coord = { 55.9, 88.8, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Track down Lair of the Scamps
						providers = {
							{ "n", 126003 },	-- Orphan Tak <The Scamps>
							{ "n", 126004 },	-- Orphan Tik <The Scamps>
							{ "n", 126005 },	-- Orphan Toe <The Scamps>
							{ "n", 125996 },	-- Mista Nice <Street Shaman>
						},
						coords = {
							{ 50.4, 89.0, DAZARALOR },
							{ 50.4, 81.8, DAZARALOR },
							{ 58.6, 90.6, DAZARALOR },
							{ 57.2, 87.6, DAZARALOR },
						},
					}),
				},
			}),
			q(49768, {	-- Nesingwary's Trek
				sourceQuests = {
					49663,	-- False Prophecies
					-- 47438,	-- Picking a Side [One pre-req back from previous, Discord 2023-8-2]
					-- 47514,	-- Zuldazar [Cross-referenced latest quest from completion sequence, Discord 2023-8-2]
				},
				provider = { "n", 130785 },	-- Huntmaster Kil'ja
				coord = { 51.9, 41.5, DAZARALOR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(47440, {	-- Pa'ku, Master of Winds
				sourceQuests = { 47438 },	-- Picking a Side
				altQuests = {
					47439,	-- Gonk, Lord of the Pack
				},
				provider = { "n", 126564 },	-- Hexlord Raal
				coord = { 42.5, 9.30, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride Ata the Winglord
						provider = { "n", 127414 },	-- Ata the Winglord
						coord = { 42.4, 9.8, DAZARALOR },
					}),
					objective(2, {	-- 0/1 Bargain with Pa'ku
						provider = { "n", 127377 },	-- Pa'ku <Lord of Winds>
						coord = { 71.4, 49.2, ZULDAZAR },
					}),
					objective(3, {	-- 0/1 Jump off the cliff
						providers = {
							{ "n", 127512 },	-- Pterrordax
							{ "n", 144161 },	-- Pterrordax
						},
						coords = {
							{ 71.4, 49.0, ZULDAZAR },
							{ 71.0, 49.6, ZULDAZAR },
						},
					}),
				},
			}),
			q(47441, {	-- Pests
				provider = { "n", 127665 },	-- Nokano
				coord = { 40.2, 19.0, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Thieving Snapper slain
						provider = { "n", 126331 },	-- Thieving Snapper
						coord = { 40.2, 19.2, DAZARALOR },
					}),
				},
			}),
			q(47438, {	-- Picking a Side
				sourceQuests = { 47422 },	-- Dire Situation
				provider = { "n", 126560 },	-- Wardruid Loti
				coord = { 42.1, 9.00, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(47435, {	-- Pterrortorial Dispute
				sourceQuests = { 47433 },	-- Offensively Defensive
				provider = { "n", 126560 },	-- Wardruid Loti
				coord = { 46.2, 19.1, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Bloodraged Pterrordax slain
						provider = { "n", 126618 },	-- Bloodraged Pterrordax
						coord = { 43.2, 20.6, DAZARALOR },
					}),
				},
			}),
			q(46927, {	-- Punishment of Tal'aman
				sourceQuests = { 46846 },	-- The Word of Zul
				provider = { "n", 126684 },	-- Yazma
				coord = { 50.0, 84.9, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Amani Disciple defeated
						providers = {
							{ "n", 120946 },	-- Disciple of Akil'zon
							{ "n", 120949 },	-- Disciple of Nalorakk
							{ "n", 120950 },	-- Disciple of Jan'alai
							{ "n", 120951 },	-- Disciple of Halazzi
						},
						coords = {
							{ 56.0, 86.8, DAZARALOR },
							{ 56.2, 86.8, DAZARALOR },
							{ 56.0, 87.0, DAZARALOR },
						},
					}),
				},
			}),
			q(46928, {	-- Punishment of Tal'farrak
				sourceQuests = { 46926 },	-- Shakedown
				provider = { "n", 126684 },	-- Yazma
				coord = { 50.0, 84.9, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Tongue of Gahz'ragon
						provider = { "i", 152184 },	-- Tongue of Gahz'ragon
						cr = 120850,	-- Gahz'ragon <Spawn of Gahz'rilla>
					}),
				},
			}),
			q(47518, {	-- Raal
				sourceQuests = {
					47915,	-- Rescuing the Taken
					47897,	-- Zanchuli Traitors
				},
				qgs = {
					123335,	-- Wardruid Loti
					133302,	-- Druid of Gonk (Wardruid Loti)
				},
				coord = { 39.4, 13.8, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Crazzak the Heretic slain
						provider = { "n", 124652 },	-- Crazzak the Heretic <Disciple of Yazma>
						coord = { 43.6, 7.4, DAZARALOR },
					}),
					i(158399),	-- Rastari Wargreaves
					i(158400),	-- Zanchuli Leggings
					i(158401),	-- Torcalin Breeches
					i(158402),	-- Jambani Pants
					i(158668),	-- Jambani Cord
					i(158669),	-- Torcalin Waistwrap
					i(158670),	-- Zanchuli Waistwrap
					i(158671),	-- Rastari Belt
				},
			}),
			q(46930, {	-- Rastakhan
				sourceQuests = { 46957 },	-- Welcome to Zuldazar
				provider = { "n", 122661 },	-- General Jakra'zet
				coords = {
					{ 49.9, 82.5, DAZARALOR },
					{ 50.0, 46.1, DAZARALOR },
				},
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ride Enforcer's Pterrordax to the Throne
						provider = { "n", 135438 },	-- Enforcer's Pterrordax
						coord = { 50.0, 82.2, DAZARALOR },
					}),
					objective(2, {	-- 0/1 Speak with Princess Talanji
						provider = { "n", 135440 },	-- Princess Talanji
						coord = { 48.8, 44.6, DAZARALOR },
					}),
				},
			}),
			q(47915, {	-- Rescuing the Taken
				sourceQuests = { 47509 },	-- Terrace of the Chosen
				provider = { "n", 124629 },	-- Kaza'jin the Wavebinder
				coord = { 42.6, 21.4, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Fetish of Loti
						provider = { "i", 156923 },	-- Fetish of Loti
						coord = { 43.2, 18.0, DAZARALOR },
						cr = 133297,	-- Hexmother Kala <Fallen Shadra Priestess>
					}),
				},
			}),
			q(47434, {	-- Restraining Order
				sourceQuests = { 47433 },	-- Offensively Defensive
				provider = { "n", 126560 },	-- Wardruid Loti
				coord = { 46.2, 19.1, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Pterrordax Hatchling shoo'd
						provider = { "n", 126611 },	-- Pterrordax Hatchling
						coord = { 43.6, 19.0, DAZARALOR },
					}),
				},
			}),
			q(58582, {	-- Return of the Black Prince
				description = [[~L.AUTOMATICALLY_GRANTED_DESCRIPTION]],
				provider = { "o", 369894 },	-- Urgent Missive
				coord = { 58.5, 62.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Valeera Sanguinar
						provider = { "n", 161458 },	-- Valeera Sanguinar
						coord = { 84.8, 34.0, STORMWIND_CITY },
					}),
				},
			}),
			q(50881, {	-- Royal Report
				sourceQuests = {
					46929,	-- Deterrent
					46927,	-- Punishment of Tal'aman
					46928,	-- Punishment of Tal'farrak
				},
				provider = { "n", 135441 },	-- Zolani
				coord = { 50.0, 85.2, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(47314, {	-- Rumors of Exile
				sourceQuests = { 47313 },	-- Discreet Discussions
				provider = { "n", 122817 },	-- Bladeguard Kaja
				coord = { 51.5, 31.8, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					i(179384),	-- Chain of Exemption (Added in SL)
				},
			}),
			q(49940, {	-- Sandscar Breach
				sourceQuests = { 49426 },	-- The King's Gambit
				provider = { "n", 131287 },	-- Natal'hakata
				coord = { 67.3, 71.6, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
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
			q(56044, {	-- Send the Fleet
				sourceQuests = { 56030 },	-- The Warchief's Order
				provider = { "n", 135691 },	-- Nathanos Blightcaller
				coord = { 58.4, 62.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak to Captain Rez'okun to set sail
						provider = { "n", 123000 },	-- Captain Rez'okun
						coord = { 44.6, 95.4, DAZARALOR },
					}),
				},
			}),
			q(49758, {	-- Send the Signal!
				sourceQuests = {
					-- ,	-- Sending Out an SOS (breadcrumb)
					49310,	-- The Prophet's Ploy (last real quest required)
				},
				provider = { "n", 140590 },	-- Captain Grez'ko
				coord = { 46.1, 94.5, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Take the Fleet Scout to the far island.
						provider = { "n", 140566 },	-- Fleet Scout <Breath of Pa'ku>
						coord = { 55.8, 75.8, ZULDAZAR },
					}),
				},
			}),
			q(57198, {	-- Sense of Obligation
				sourceQuests = {
					57095,	-- Old Soldier (Saurfang loyalist)
					57152,	-- Most Loyal (Sylvanas loyalist)
				},
				provider = { "n", 141961 },	-- Lilian Voss
				coord = { 51.5, 99.4, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(46926, {	-- Shakedown
				sourceQuests = { 50835 },	-- The Port of Zandalar
				provider = { "n", 135441 },	-- Zolani
				coord = { 50.0, 85.0, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Dockside Thugs slain
						providers = {
							{ "n", 120843 },	-- Amani Thug
							{ "n", 125458 },	-- Gurubashi Thug
							{ "n", 125460 },	-- Sandfury Thug
						},
						coord = { 57.2, 58.6, ZULDAZAR },
					}),
				},
			}),
			q(46931, {	-- Speaker of the Horde
				sourceQuests = { 46930 },	-- Rastakhan
				provider = { "n", 120740 },	-- King Rastakhan
				coord = { 50.0, 42.8, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Summon the Horde
						provider = { "n", 121000 },	-- Horde Banner
					}),
				},
			}),
			q(49488, {	-- Tal'gurub
				sourceQuests = { 49615 },	-- Trust of a King
				provider = { "n", 120740 },	-- King Rastakhan
				coord = { 49.8, 46.4, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(47509, {	-- Terrace of the Chosen
				sourceQuests = { 49310 },	-- The Prophet's Ploy
				provider = { "n", 141555 },	-- Baine Bloodhoof
				coord = { 41.1, 72.2, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
			}),
			q(47432, {	-- The Bargain is Struck (Paku)
				sourceQuests = { 47440 },	-- Pa'ku, Master of Winds
				provider = { "n", 127489 },	-- Hexlord Raal
				coord = { 49.9, 33.5, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					i(245486, {	-- Tired Troll's Bench (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(48897, {	-- The Bargain is Struck (Gonk)
				sourceQuests = { 47439 },	-- Gonk, Lord of the Pack
				provider = { "n", 127576 },	-- Wardruid Loti
				coord = { 50.0, 33.6, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					i(245486, {	-- Tired Troll's Bench (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(47199, {	-- The Blood Gate
				sourceQuests = {
					49426,	-- The King's Gambit (became available immediately after completion)
					51244,	-- What Rots Beneath
				},
				provider = { "n", 141555 },	-- Baine Bloodhoof
				coord = { 41.1, 72.2, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				-- verify SQ
			}),
			q(47257, {	-- The Bones of Xibala (H)
				sourceQuests = { 49426 },	-- The King's Gambit
				provider = { "n", 120168 },	-- Chronicler To'kini
				coord = { 69.5, 47.5, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(57376, {	-- The Hidden Need
				sourceQuest = 57198,	-- Sense of Obligation
				provider = { "n", 141961 },	-- Lilian Voss
				coord = { 51.5, 99.4, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(53437, {	-- The MOTHERLODE!!: Raw Deal
				provider = { "n", 136683 },	-- Trade Prince Gallywix
				coord = { 58.4, 62.6, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mogul Razdunk slain
						provider = { "n", 129232 },	-- Mogul Razdunk
					}),
				},
			}),
			q(50835, {	-- The Port of Zandalar
				sourceQuests = { 47514 },	-- Zuldazar
				provider = { "n", 122915 },	-- Zolani
				coord = { 49.8, 46.5, DAZARALOR },
				races = HORDE_ONLY,
				isBreadcrumb = true,	-- for "Shakedown"
			}),
			q(48452, {	-- The Red Market
				sourceQuests = { 49615 },	-- Trust of a King
				provider = { "n", 126148 },	-- Witch Doctor Jala
				coord = { 44.3, 82.1, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/3 Dark Fetishes
						provider = { "i", 152461 },	-- Dark Fetishes
						coord = { 42.4, 83.8, DAZARALOR },
						cr = 126153,	-- Crimson Cultist
					}),
					objective(2, {	-- 0/1 Chalice of Calling destroyed
						provider = { "o", 273454 },	-- Chalice of Calling
						coord = { 43.0, 83.3, DAZARALOR },
					}),
				},
			}),
			q(48404, {	-- The Scamps
				sourceQuests = { 52472 },	-- Make Loh Go
				provider = { "n", 125312 },	-- Scrollsage Rooka
				coord = { 55.9, 88.8, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Street Scamp stopped
						provider = { "n", 126034 },	-- Street Scamp
						coord = { 49.4, 89.8, DAZARALOR },
					}),
				},
			}),
			q(56030, {	-- The Warchief's Order
				description = IF_NOT_ENCOUNTERED_THE_REGULAR_WAY_THIS_CAN_D0CC6_DESCRIPTION,
				-- sourceQuests = { 52451 },	-- Uniting Zandalar
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(49965, {	-- The Warpack
				sourceQuests = {
					49421,	-- Hunting Zul
					47528,	-- Mistress of Lies
					47741,	-- To Sacrifice a Loa
				},
				provider = { "n", 129491 },	-- King Rastakhan
				coord = { 38.9, 27.2, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(46846, {	-- The Word of Zul
				sourceQuests = { 47514 },	-- zuldazar
				provider = { "n", 126684 },	-- Yazma
				coord = { 50.0, 84.7, DAZARALOR },
				races = HORDE_ONLY,
				qi = 152101,	-- The Word of Zul (PQI!)
				groups = {
					objective(1, {	-- 0/1 Show Nokali the message
						provider = { "n", 125485 },	-- Nokali the Scarred <Master of Messages>
						coord = { 51.4, 90.8, DAZARALOR },
					}),
					objective(2, {	-- 0/1 Show Volkini the message
						provider = { "n", 125489 },	-- Doomsayer Volkini <Zul Loyalist>
						coord = { 53.8, 91.0, DAZARALOR },
					}),
					objective(3, {	-- 0/1 Show Dockmaster Cobo the message
						provider = { "n", 126009 },	-- Dockmaster Cobo
						coord = { 45.2, 79.8, DAZARALOR },
					}),
					objective(4, {	-- 0/20 Concerned Merchant slain
						provider = { "n", 125881 },	-- Concerned Merchant
					}),
					objective(5, {	-- 0/1 Nalu'kana slain
						provider = { "n", 130196 },	-- Nalu'kana
						coord = { 51.6, 91.4, DAZARALOR },
					}),
				},
			}),
			q(51101, {	-- The Wounded King
				sourceQuests = { 49310 },	-- The Prophet's Ploy
				provider = { "n", 141555 },	-- Baine Bloodhoof
				coord = { 41.1, 72.2, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
			}),
			q(47445, {	-- The Zanchuli Council
				sourceQuests = { 47514 },	-- Zuldazar
				provider = { "n", 122641 },	-- Yazma
				coord = { 49.7, 46.5, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(52139, {	-- To Matters at Hand
				sourceQuests = { 46931 },	-- Speaker of the Horde
				provider = { "n", 120168 },	-- Chronicler To'kini
				coord = { 34.5, 41.5, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				isBreadcrumb = true,	-- for "We Need Each Other"
				u = REMOVED_FROM_GAME,
				groups = {
					objective(1, {	-- 0/1 Silithus Portal Stone
						provider = { "i", 159671 },	-- Silithus Portal Stone
					}),
				},
			}),
			q(54042, {	-- Trouble in Darkshore
				provider = { "n", 149471 },	-- Dark Ranger Velonara
				coords = {
					{ 53.0, 94.3, DAZARALOR },
					{ 59.0, 60.5, ZULDAZAR },
				},
				races = HORDE_ONLY,
			}),
			q(49615, {	-- Trust of a King
				sourceQuests = { 47514 },	-- Zuldazar
				provider = { "n", 133050 },	-- Princess Talanji
				coord = { 40.1, 69.4, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
			}),
			q(47513, {	-- Vol'dun
				sourceQuest = 46931,	-- Speaker of the Horde
				provider = { "n", 135775 },	-- Scouting Map
				coord = { 41.8, 69.4, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
			-- TODO: noting this as I changed the pre-req from 52131 since it flagged an error message; see note on that quest. If anyone can get 52131 to pop, might need to readjust this.
			}),
			q(47520, {	-- Walls Have Ears
				sourceQuests = {
					47897,	-- Zanchuli Traitors
					47915,	-- Rescuing the Taken
				},
				qgs = {
					123335,	-- Wardruid Loti
					133302,	-- Druid of Gonk (Wardruid Loti)
				},
				coord = { 39.4, 13.8, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Eyes and Ears of Yazma slain
						providers = {
							{ "n", 123341 },	-- Eye of Yazma
							{ "n", 123342 },	-- Ear of Yazma
							{ "n", 124608 },	-- Ear of Yazma
						},
						coords = {
							{ 46.0, 13.6, DAZARALOR },
							{ 45.2, 15.0, DAZARALOR },
						},
					}),
				},
			}),
			q(46957, {	-- Welcome to Zuldazar
				sourceQuest = 50769,	-- The Stormwind Extraction
				provider = { "n", 132332 },	-- Princess Talanji
				coord = { 57.9, 62.4, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Follow Princess Talanji
						provider = { "n", 132661 },	-- Princess Talanji
						coord = { 58.0, 62.4, ZULDAZAR },
					}),
				},
			}),
			q(52131, {	-- We Need Each Other
				sourceQuests = {
					52139,	-- To Matters at Hand (legacy)
					46931,	-- Speaker of the Horde
				},
				provider = { "n", 133050 },	-- Princess Talanji
				coord = { 41.1, 64.4, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
			-- TODO: was doing this questline on April 11, 2021 and this quest didn't pop up after i turned in Speaker of the Horde. i went straight from 'speaker of the horde' to choosing to quest in zandalar on the map table inside the great seal. is this a breadcrumb/was it removed/does it require having HoA?  upon solving this mystery anything that has it attached as a SQ may need to be changed as well
			}),
			q(58583, {	-- Where the Heart Is
				sourceQuest = 58582,	-- Return of the Black Prince
				provider = { "n", 161458 },	-- Valeera Sanguinar
				coord = { 55.9, 30.3, THE_GREAT_SEAL },
				races = HORDE_ONLY,
			}),
			q(49283, {	-- Who Seeks the Seekers?
				sourceQuests = { 49310 },	-- The Prophet's Ploy	-- TODO: verify this. It was the earliest i've seen it become available but have additional requirements
				provider = { "n", 128909 },	-- Shalo
				coord = { 57.8, 92.3, DAZARALOR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(48456, {	-- Witch Doctor Jala
				sourceQuests = { 46926 },	-- Shakedown
				provider = { "n", 135441 },	-- Zolani
				coord = { 50.0, 84.9, DAZARALOR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				u = REMOVED_FROM_GAME,
			}),
			q(47897, {	-- Zanchuli Traitors
				sourceQuests = { 47509 },	-- Terrace of the Chosen
				provider = { "n", 124629 },	-- Kaza'jin the Wavebinder
				coord = { 42.6, 21.4, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Zanchuli traitors slain
						providers = {
							{ "n", 123339 },	-- Zanchuli Betrayer
							{ "n", 124619 },	-- Zanchuli Backstabber
							{ "n", 139552 },	-- Zanchuli Beserker
							{ "n", 124549 },	-- Zulian Inquisitor
							{ "n", 124658 },	-- Zanchuli Beserker
						},
					}),
				},
			}),
			q(47514, {	-- Zuldazar
				-- "we need each other" did not pop up at all during my playthrough on April 11, 2021	-- unsure if it has specific requirements/if it's a breadcrumb/if it was removed
				-- sourceQuests = { 52131 },	-- We Need Each Other
				sourceQuests = { 46931 },	-- Speaker of the Horde
				provider = { "n", 135775 },	-- Scouting Map
				coord = { 40.1, 69.1, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
			}),
			q(47103, {	-- Journey to Nazmir
				sourceQuests = { 47512 },	-- Nazmir
				provider = { "n", 133050 },
				coord = { 40.1, 69.4, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
			}),
			q(47512, {	-- Nazmir
				-- TODO: not a SQ during my April 2021 playthrough, unsure of requirements
				-- sourceQuests = { 52131 },	-- We Need Each Other
				provider = { "n", 135775 },	-- Scouting Map
				coord = { 41.8, 69.4, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
			}),
			q(48535, {	-- Nazmir, the Forbidden Swamp
				sourceQuests = { 47103 },	-- Journey to Nazmir
				provider = { "n", 126549 },
				coord = { 51.6, 41.2, DAZARALOR },
				races = HORDE_ONLY,
				isBreadcrumb = true,
				groups = {
					objective(2, {	-- 0/1 Meet with Princess Talanji
						provider = { "n", 120904 },	-- Princess Talanji
						coord = { 43.0, 86.0, NAZMIR },
					}),
					i(179383),	-- Royal Zandalari Pendant
				},
			}),
			q(47433, {	-- Offensively Defensive
				sourceQuests = { 47423 },	-- Forbidden Practices
				provider = { "n", 126564 },	-- Hexlord Raal
				coord = { 51.8, 11.9, DAZARALOR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Hexlord Raal
						provider = { "n", 126564 },	-- Hexlord Raal <Zanchuli Council>
						coord = { 40.8, 11.4, DAZARALOR },
					}),
					i(155246),	-- Jambani Grips
					i(155266),	-- Jambani Waistwrap
					i(155247),	-- Rastari Gauntlets
					i(155263),	-- Rastari Waistguard
					i(155265),	-- Torcalin Girdle
					i(155249),	-- Torcalin Gloves
					i(155248),	-- Zanchuli Handwraps
					i(155264),	-- Zanchuli Sash
					--
					a(i(155047)),	-- Freebooter Belt
					a(i(155045)),	-- Navigator's Sash
					a(i(155046)),	-- Outrigger Belt
					a(i(155044)),	-- Sea Raider's Girdle
				},
			}),
			q(55650, {	-- Only the Best Will Do
				sourceQuest = 55649,	-- Machinations for Mechagon
				provider = { "n", 152505 },	-- Skaggit
				coord = { 42.1, 87.8, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(54166, {	-- Set Sail
				races = HORDE_ONLY,
				isWeekly = true,
				u = REMOVED_FROM_GAME,
				lvl = 110,
			}),
			q(55646, {	-- The Legend of Mechagon
				sourceQuest = 57024,	-- Rumors of Mechagon
				provider = { "n", 152522 },	-- Gazlowe
				coord = { 53.0, 43.2, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(56379, {	-- The Missing Crew
				provider = { "n", 135690 },	-- Dread-Admiral Tattersail
				coord = { 58.4, 62.9, ZULDAZAR },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Captain Dawnsail found
						provider = { "n", 154895 },	-- Captain Dawnsail
						coord = { 29.0, 44.8, NAZJATAR },
					}),
					objective(2, {	-- 0/1 Captain Holgresh found
						provider = { "n", 154897 },	-- Captain Holgresh
						coord = { 59.4, 18.0, NAZJATAR },
					}),
					objective(3, {	-- 0/1 Captain Jalazko found
						provider = { "n", 154898 },	-- Captain Jalazko
						coord = { 83.6, 33.0, NAZJATAR },
					}),
					follower(1182),	-- Dread-Admiral Tattersail
				},
			}),
			q(50538, {	-- The Missing Handler
				sourceQuests = { 50881 },	-- Royal Report
				provider = { "n", 131287 },	-- Natal'hakata
				coord = { 68.7, 71.8, HALL_OF_CHRONICLERS },
				races = HORDE_ONLY,
				isBreadcrumb = true,
			}),
			q(55651, {	-- To Mechagon!
				sourceQuest = 55650,	-- Only the Best Will Do
				provider = { "n", 152504 },	-- Gazlowe
				coord = { 42.0, 87.8, DAZARALOR },
				races = HORDE_ONLY,
			}),
			q(53817, {	-- Whatever Happened to Grizzek Fizzwrench?
				provider = { "n", 136683 },	-- Trade Prince Gallywix
				coord = { 58.5, 62.6, THE_GREAT_SEAL },
				races = HORDE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Gazlowe
						provider = { "n", 151138 },	-- Gazlowe
						coord = { 50.2, 99.0, DAZARALOR },
					}),
				},
			}),
			q(75874, {	-- Time to Fly
				description = [[~L.REACHING_LEVEL_WILL_MAKE_THIS_QUEST_POP_UP_DESCRIPTION]],
				lvl = 30,
				races = HORDE_ONLY,
				timeline = { ADDED_10_1_5 },
				groups = { i(206566) },	-- Scarlet Pterrordax (MOUNT!)
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(ZANDALAR, {
		m(THE_GREAT_SEAL, {
			n(QUESTS, {
				-- Outpost Upgrades
				q(54294),	-- Upgrade: The Great Seal completed
				q(54296),	-- Upgrade: Vulpera Hideaway completed
				q(54297),	-- Upgrade: Zul'jan Ruins completed
				-- Misc
				q(54767),	-- Correctly answer 8 riddles from Rid'lah
				q(50931),	-- Spoke to talanji when meeting with Rastakhan for the first time
			}),
		}),
	}),
}));
