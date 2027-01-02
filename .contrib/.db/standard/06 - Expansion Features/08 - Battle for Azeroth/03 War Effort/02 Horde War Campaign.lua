-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local MUST_UNLOCK_AT_LEAST_ONE_FOOTHOLD_ON_KUL_DESCRIPTION = createLocalizationString({
	readable = "Must unlock at least one foothold on Kul Tiras to get this quest.",
	constant = "MUST_UNLOCK_AT_LEAST_ONE_FOOTHOLD_ON_KUL_DESCRIPTION",
	export = true,
	text = {
		en = "Must unlock at least one foothold on Kul Tiras to get this quest.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须在库尔提拉斯至少解锁一个据点才能接到此任务。",
		-- TODO: tw = "",
	},
});
local AUTOMATICALLY_STARTS_WHEN_YOU_FINISH_YOUR_FIRST_FOOTHOLD_DESCRIPTION = createLocalizationString({
	readable = "Automatically starts when you finish your first Foothold in Kul Tiras.",
	constant = "AUTOMATICALLY_STARTS_WHEN_YOU_FINISH_YOUR_FIRST_FOOTHOLD_DESCRIPTION",
	export = true,
	text = {
		en = "Automatically starts when you finish your first Foothold in Kul Tiras.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成你在库尔提拉斯的第一个据点后自动开始。",
		-- TODO: tw = "",
	},
});
local AUTOMATICALLY_STARTS_WHEN_YOU_FINISH_YOUR_SECOND_FOOTHOLD_D2B2E_DESCRIPTION = createLocalizationString({
	readable = "Automatically starts when you finish your second Foothold in Kul Tiras.",
	constant = "AUTOMATICALLY_STARTS_WHEN_YOU_FINISH_YOUR_SECOND_FOOTHOLD_D2B2E_DESCRIPTION",
	export = true,
	text = {
		en = "Automatically starts when you finish your second Foothold in Kul Tiras.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成你在库尔提拉斯的第二个据点后自动开始。",
		-- TODO: tw = "",
	},
});
local THIS_VERSION_OF_THE_QUEST_IS_OFFERED_TO_DESCRIPTION = createLocalizationString({
	readable = "This version of the quest is offered to the first character on your account to reach Fr...",
	constant = "THIS_VERSION_OF_THE_QUEST_IS_OFFERED_TO_DESCRIPTION",
	export = true,
	text = {
		en = "This version of the quest is offered to the first character on your account to reach Friendly with Zandalari Empire, Talanji's Expedition, and Voldunai. Your alts will get a different quest with the same name when they reach level 120, but all characters get credit for both quests.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此版本的任务会提供给账号上第一个使赞达拉帝国、塔兰吉远征队和沃顿奈达到友善声望的角色。你的小号达到120级时会接到一个名称相同但内容不同的任务，不过所有角色都能同时计入这两个任务的完成记录。",
		-- TODO: tw = "",
	},
});
local THIS_VERSION_OF_THE_QUEST_IS_OFFERED_TO_BE91E_DESCRIPTION = createLocalizationString({
	readable = "This version of the quest is offered to alts that share an account with a character tha...",
	constant = "THIS_VERSION_OF_THE_QUEST_IS_OFFERED_TO_BE91E_DESCRIPTION",
	export = true,
	text = {
		en = "This version of the quest is offered to alts that share an account with a character that already completed the original 'Uniting Zandalar.' All characters get credit for both quests.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此版本的任务会提供给与已经完成原版《赞达拉众志成城》的角色同一账号下的小号。所有角色都会被认定完成了这两个任务。",
		-- TODO: tw = "",
	},
});
local RELOG_OUTSIDE_OF_DAZARALOR_IF_THIS_DOESNT_APPEAR_DESCRIPTION = createLocalizationString({
	readable = "Relog (outside of Dazar'alor) if this doesn't appear upon hitting the reputation requir...",
	constant = "RELOG_OUTSIDE_OF_DAZARALOR_IF_THIS_DOESNT_APPEAR_DESCRIPTION",
	export = true,
	text = {
		en = "Relog (outside of Dazar'alor) if this doesn't appear upon hitting the reputation requirement",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "达到声望要求后若此任务未出现，请重新登录（在达萨罗城外）。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_CAN_ONLY_BE_COMPLETED_BY_ONE_DESCRIPTION = createLocalizationString({
	readable = "This quest can only be completed by one character per account.",
	constant = "THIS_QUEST_CAN_ONLY_BE_COMPLETED_BY_ONE_DESCRIPTION",
	export = true,
	text = {
		en = "This quest can only be completed by one character per account.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此任务每个账号只能由一个角色完成。",
		-- TODO: tw = "",
	},
});
local YOUR_OPTIONS_ARE_REMAINING_LOYAL_TO_SYLVANAS_OR_DESCRIPTION = createLocalizationString({
	readable = "Your options are remaining loyal to Sylvanas or betraying her to help Saurfang. You can...",
	constant = "YOUR_OPTIONS_ARE_REMAINING_LOYAL_TO_SYLVANAS_OR_DESCRIPTION",
	export = true,
	text = {
		en = "Your options are remaining loyal to Sylvanas or betraying her to help Saurfang. |cfffd1818You can only get the \"Worn Cloak\" toy if you betray Sylvanas.|r\n\nTo help Sylvanas, choose \"I won't betray my Warchief, Troll.\" when you speak to Zekhan.\n\nTo help Saurfang, pick up the quest \"Grim Tidings\".\n",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你的选择是继续效忠希尔瓦娜斯，或是背叛她以帮助萨鲁法尔。|cfffd1818只有背叛希尔瓦娜斯，你才能获得“破旧的披风”玩具。|r\n\n若要帮助希尔瓦娜斯，在与泽坎交谈时选择“我不会背叛我的大酋长，巨魔。”\n\n若要帮助萨鲁法尔，接取任务“可怕的消息”。\n",
		-- TODO: tw = "",
	},
});
local CHOOSING_TO_ESCAPE_WITH_EITRIGG_CONTINUES_WITH_NOT_DESCRIPTION = createLocalizationString({
	readable = "Choosing to escape with Eitrigg continues with 'Not My Warchief' and sets you on the Sa...",
	constant = "CHOOSING_TO_ESCAPE_WITH_EITRIGG_CONTINUES_WITH_NOT_DESCRIPTION",
	export = true,
	text = {
		en = "Choosing to escape with Eitrigg continues with 'Not My Warchief' and sets you on the Saurfang supporter questline, otherwise you continue the Sylvanas Loyalist questline.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "选择与伊崔格一起逃离会接续“并非我的大酋长”任务线，并让你进入支持萨鲁法尔的任务线，否则你将延续希尔瓦娜斯效忠者任务线。",
		-- TODO: tw = "",
	},
});
local HAVE_TO_BE_SYLVANAS_LOYALIST_THAT_ESCAPES_WITH_DESCRIPTION = createLocalizationString({
	readable = "Have to be Sylvanas Loyalist that escapes with Eitrigg",
	constant = "HAVE_TO_BE_SYLVANAS_LOYALIST_THAT_ESCAPES_WITH_DESCRIPTION",
	export = true,
	text = {
		en = "Have to be Sylvanas Loyalist that escapes with Eitrigg",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "必须是希尔瓦娜斯效忠者并与伊崔格一起逃离",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.BFA, {
	n(WAR_EFFORT, {
		n(WAR_CAMPAIGN_HORDE, {
			races = HORDE_ONLY,
			groups = {
				n(ACHIEVEMENTS, {
					ach(12509, {	-- Ready for War
						races = HORDE_ONLY,
						maps = { THE_GREAT_SEAL, HALL_OF_CHRONICLERS, DAZARALOR },	-- Dazar'alor
						groups = {
							crit(40200, {	-- Drustvar Foothold
								sourceQuests = { 51985 },	-- Return to Zuldazar (Drustvar Foothold)
							}),
							crit(40453, {	-- Tiragarde Sound Foothold
								sourceQuests = { 51984 },	-- Return to Zuldazar (Tiragarde Sound Foothold)
							}),
							crit(40509, {	-- Stormsong Valley Foothold
								sourceQuests = { 51986 },	-- Return to Zuldazar (Stormsong Valley Foothold)
							}),
							crit(40454, {	-- The First Assault
								sourceQuests = { 51601 },	-- The Bridgeport Ride
							}),
							crit(40510, {	-- The Marshal's Grave
								sourceQuests = { 51789 },	-- What Remains of Marshal M. Valentine
							}),
							crit(40511, {	-- Death of a Tidesage
								sourceQuests = { 52122 },	-- To Be Forsaken
							}),
							crit(40867, {	-- At the Bottom of the Sea
								sourceQuests = { 52978 },	-- With Prince in Tow
							}),
							crit(40868, {	-- The Strike on Boralus
								sourceQuests = { 53003 },	-- A Cycle of Hatred
							}),
							i(241062, {timeline = { ADDED_11_2_7 }}),	-- Lordaeron Rectangular Rug (DECOR!)
						},
					}),
					ach(13466, {	-- Tides of Vengeance
						races = HORDE_ONLY,
						timeline = { ADDED_8_1_5 },
						groups = {
							crit(44256, {	-- The Day is Won
								sourceQuests = { 53981 },	-- The Day is Won
							}),
							crit(44259, {	-- Mekkatorque's Battle Plans
								sourceQuests = { 54022 },	-- Mekkatorque's Battle Plans
							}),
							crit(44257, {	-- Through the Front Door
								sourceQuests = { 54179 },	-- Through the Front Door
							}),
							crit(44258, {	-- Fly Out to Meet Them
								sourceQuests = { 54280 },	-- Fly Out to Meet Them
							}),
						},
					}),
					h(ach(13924, {	-- The Fourth War
						sourceQuests = {
							57095,	-- Old Soldier
							57152,	-- Most Loyal
						},
						sym = {{"meta_achievement",
							12509,	-- Ready for War
							13466,	-- Tides of Vengeance
						}},
						timeline = { ADDED_8_2_5 },
						groups = {
							title(412),	-- Veteran of the Fourth War
						},
					})),
				}),
				n(REWARDS, {
					description = [[~L.YOULL_BE_OFFERED_THESE_REWARDS_AT_THE_END_DESCRIPTION]],
					groups = {
						-- 163 = azerite; 175 = azewrong
						-- Cloth
						i(163664),	-- Honorbound Artificer's Robes
						i(163666),	-- Honorbound Artificer's Mantle
						i(163667),	-- Honorbound Artificer's Skullcap
						i(175396),	-- Honorbound Artificer's Robes
						i(175398),	-- Honorbound Artificer's Mantle
						i(175399),	-- Honorbound Artificer's Skullcap
						-- Leather
						i(163668),	-- Honorbound Outrider's Mantle
						i(163669),	-- Honorbound Outrider's Faceguard
						i(163671),	-- Honorbound Outrider's Vestments
						i(175400),	-- Honorbound Outrider's Mantle
						i(175401),	-- Honorbound Outrider's Faceguard
						i(175403),	-- Honorbound Outrider's Vestments
						-- Mail
						i(163665),	-- Honorbound Vanguard's Chainmail
						i(163672),	-- Honorbound Vanguard's Helm
						i(163670),	-- Honorbound Vanguard's Pauldrons
						i(175397),	-- Honorbound Vanguard's Chainmail
						i(175404),	-- Honorbound Vanguard's Helm
						i(175402),	-- Honorbound Vanguard's Pauldrons
						-- Plate
						i(163675),	-- Honorbound Centurion's Breastplate
						i(163674),	-- Honorbound Centurion's Helmet
						i(163673),	-- Honorbound Centurion's Pauldrons
						i(175407),	-- Honorbound Centurion's Breastplate
						i(175406),	-- Honorbound Centurion's Helmet
						i(175405),	-- Honorbound Centurion's Pauldrons
					},
				}),
				n(QUESTS, {
					q(53602, {	-- Adapting Our Tactics
						description = MUST_UNLOCK_AT_LEAST_ONE_FOOTHOLD_ON_KUL_DESCRIPTION,
						provider = { "n", 143913 },	-- Eitrigg
						coord = { 58.5, 62.7, ZULDAZAR },
						races = HORDE_ONLY,
					}),
					q(52749, {	-- The War Campaign
						provider = { "n", 120170 },	-- Nathanos Blightcaller
						coord = { 40.1, 69.4, HALL_OF_CHRONICLERS },
						races = HORDE_ONLY,
						isBreadcrumb = true,
					}),
					q(52746, {	-- The War Cache
						sourceQuests = { 52749 },	-- The War Campaign
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.6, ZULDAZAR },
						races = HORDE_ONLY,
					}),
					q(53333, {	-- Time for War
						sourceQuests = { 52746 },	-- The War Cache
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.6, ZULDAZAR },
						races = HORDE_ONLY,
					}),
					q(51770, {	-- Mission from the Warchief
						sourceQuests = { 53333 },	-- Time for War
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.6, ZULDAZAR },
						races = HORDE_ONLY,
						groups = {
							follower(1065),	-- Arcanist Valtrois
						},
					}),
					q(51771, {	-- War of Shadows
						sourceQuests = { 51770 },	-- Mission from the Warchief
						provider = { "n", 138708 },	-- Garona Halforcen
						coords = {
							{ 58.4, 62.6, ZULDAZAR },
							{ 51.7, 99.6, DAZARALOR },
						},
						races = HORDE_ONLY,
					}),
					q(53079, {	-- Reinforcements
						sourceQuests = { 51771 },	-- War of Shadows
						provider = { "n", 138708 },	-- Garona Halforcen
						coords = {
							{ 51.7, 99.7, DAZARALOR },
							{ 58.4, 62.6, ZULDAZAR },
						},
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Troops ordered
								provider = { "n", 142858 },	-- Troops Recruited
							}),
						},
					}),
					q(51803, {	-- The Kul Tiras Campaign
						-- sourceQuests = { 51770 },	-- Mission from the Warchief	-- NOTE: this SQ is not needed as of 31.December.2019
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.6, ZULDAZAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Meet Sylvanas on the Banshee's Wail
								provider = { "n", 139104 },	-- Lady Sylvanas Windrunner <Warchief>
							}),
						},
					}),
					q(53050, {	-- Deeper Into Kul Tiras
						description = AUTOMATICALLY_STARTS_WHEN_YOU_FINISH_YOUR_FIRST_FOOTHOLD_DESCRIPTION,
						races = HORDE_ONLY,
						isBreadcrumb = true,
					}),
					q(51979, {	-- The Ongoing Campaign
						sourceQuests = { 51771 },	-- War of Shadows
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.6, ZULDAZAR },
						races = HORDE_ONLY,
					}),
					q(53056, {	-- Pushing Our Influence
						description = AUTOMATICALLY_STARTS_WHEN_YOU_FINISH_YOUR_SECOND_FOOTHOLD_D2B2E_DESCRIPTION,
						races = HORDE_ONLY,
						isBreadcrumb = true,
						DisablePartySync = true,
					}),
					q(52444, {	-- The Final Foothold
						sourceQuests = { 53056 },	-- Pushing Our Influence
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.6, ZULDAZAR },
						races = HORDE_ONLY,
					}),
					header(HEADERS.AchCriteria, 12509.01, {	-- Drustvar Foothold
						q(51801, {	-- Foothold: Drustvar
							provider = { "n", 144630 },	-- Kul Tiras Campaign (Table)
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(51332, {	-- A Trip Across the Ocean
							sourceQuests = { 51801 },	-- Foothold: Drustvar
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(51340, {	-- Drustvar Ho!
							sourceQuests = { 51332 },	-- A Trip Across the Ocean
							provider = { "n", 136683 },	-- Trade Prince Gallywix
							coord = { 58.5, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(51224, {	-- Profit and Reconnaissance
							sourceQuests = { 51340 },	-- Drustvar Ho!
							provider = { "n", 136725 },	-- Eitrigg
							coord = { 20.8, 43.8, DRUSTVAR },
							races = HORDE_ONLY,
						}),
						q(51231, {	-- Wiccaphobia
							sourceQuests = { 51224 },	-- Profit and Reconnaissance
							provider = { "n", 136725 },	-- Eitrigg
							coord = { 32.3, 54.6, DRUSTVAR },
							races = HORDE_ONLY,
						}),
						q(51233, {	-- I Hope There's No Witches in the Mountains
							sourceQuests = { 51231 },	-- Wiccaphobia
							provider = { "n", 136683 },	-- Trade Prince Gallywix
							coord = { 32.4, 54.6, DRUSTVAR },
							races = HORDE_ONLY,
						}),
						q(51234, {	-- Krazzlefrazz Outpost
							sourceQuests = { 51233 },	-- I Hope There's No Witches in the Mountains
							provider = { "n", 137613 },	-- Hobart Grapplehammer
							coord = { 36.9, 27.1, DRUSTVAR },
							races = HORDE_ONLY,
						}),
						q(51987, {	-- Champion: Hobart Grapplehammer
							sourceQuests = { 51234 },	-- Krazzlefrazz Outpost
							provider = { "n", 137613 },	-- Hobart Grapplehammer
							coord = { 36.9, 27.1, DRUSTVAR },
							races = HORDE_ONLY,
							groups = {
								follower(1068),	-- Hobart Grapplehammer
							},
						}),
						q(51985, {	-- Return to Zuldazar (Drustvar Foothold)
							sourceQuests = { 51987 },	-- Champion: Hobart Grapplehammer
							provider = { "n", 136683 },	-- Trade Prince Gallywix
							coord = { 37.2, 27.0, DRUSTVAR },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.AchCriteria, 12509.03, {	-- Stormsong Valley Foothold
						q(51802, {	-- Foothold: Stormsong Valley
							provider = { "n", 144630 },	-- Kul Tiras Campaign (Table)
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(51526, {	-- The Warlord's Call
							sourceQuests = { 51802 },	-- Foothold: Stormsong Valley
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(51532, {	-- Storming In
							sourceQuests = { 51526 },	-- The Warlord's Call
							provider = { "n", 138352 },	-- High Warlord Cromush
							coord = { 58.5, 62.5, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(2, {	-- 0/1 High Warlord Cromush slain
									provider = { "n", 138352 },	-- High Warlord Cromush
									coord = { 58.4, 62.4, ZULDAZAR },
								}),
							},
						}),
						q(51643, {	-- A Wall of Iron
							sourceQuests = { 51532 },	-- Storming In
							provider = { "n", 138365 },	-- High Warlord Cromush
							coord = { 51.1, 21.1, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Cannon manned
									provider = { "n", 138312 },	-- Banshee's Wail Cannon
									coord = { 51.2, 21.0, STORMSONG_VALLEY },
								}),
								objective(2, {	-- 0/40 Kul Tiran forces slain
									provider = { "n", 138333 },	-- Objective
								}),
							},
						}),
						q(51536, {	-- On the Hunt
							sourceQuests = { 51643 },	-- A Wall of Iron
							provider = { "n", 138365 },	-- High Warlord Cromush
							coord = { 51.1, 21.1, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Landing craft boarded
									provider = { "n", 138415 },	-- Landing Craft
								}),
								objective(3, {	-- 0/1 Objective slain
									provider = { "n", 138149 },	-- Objective
								}),
							},
						}),
						q(51587, {	-- Onward!
							sourceQuests = { 51536 },	-- On the Hunt
							provider = { "n", 138131 },	-- Rexxar
							coord = { 50.4, 26.2, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Travel with Rexxar
									provider = { "n", 138131 },	-- Rexxar
									coord = { 50.4, 26.2, STORMSONG_VALLEY },
								}),
							},
						}),
						q(51674, {	-- Douse the Flames
							sourceQuests = { 51587 },	-- Onward!
							provider = { "n", 138677 },	-- Rexxar
							coord = { 51.7, 29.9, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/4 Flames doused
									provider = { "n", 138417 },	-- Burning Flames
								}),
								objective(2, {	-- 0/5 Fading Umbral Wand
									provider = { "i", 160565 },	-- Fading Umbral Wand
									coord = { 51.4, 33.4, STORMSONG_VALLEY },
									cr = 137894,	-- Storm's Wake Tidesage
								}),
							},
						}),
						q(51675, {	-- Hunt Them Down
							sourceQuests = { 51587 },	-- Onward!
							provider = { "n", 138688 },	-- Centurion Kaga Warmstone
							coord = { 51.7, 29.8, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Captain Ara slain
									provider = { "n", 137910 },	-- Captain Ara <The Faceless>
									coord = { 51.6, 33.4, STORMSONG_VALLEY },
								}),
								objective(2, {	-- 0/8 Storm's Wake Footman slain
									provider = { "n", 137893 },	-- Storm's Wake Footman
									coord = { 50.8, 33.4, STORMSONG_VALLEY },
								}),
							},
						}),
						q(51691, {	-- Almost Worth Saving
							sourceQuests = { 51587 },	-- Onward!
							provider = { "n", 138688 },	-- Centurion Kaga Warmstone
							coord = { 51.7, 29.8, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/6 Frightened Peon rescued
									provider = { "n", 137922 },	-- Frightened Peon
									coord = { 50.6, 32.0, STORMSONG_VALLEY },
								}),
								objective(2, {	-- 0/1 Barricade slain
									provider = { "n", 138549 },	-- Barricade
								}),
							},
						}),
						q(51696, {	-- Reclaiming What's Ours
							sourceQuests = {
								51674,	-- Douse the Flames
								51675,	-- Hunt Them Down
								51691,	-- Almost Worth Saving
							},
							provider = { "n", 138867 },	-- Rexxar
							coord = { 49.3, 34.3, STORMSONG_VALLEY },
							races = HORDE_ONLY,
						}),
						q(51753, {	-- Champion: Rexxar
							sourceQuests = { 51696 },	-- Reclaiming What's Ours
							provider = { "n", 138876 },	-- Rexxar
							coord = { 52.1, 33.7, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								follower(1069),	-- Rexxar
							},
						}),
						q(51986, {	-- Return to Zuldazar (Stormsong Valley Foothold)
							sourceQuests = { 51753 },	-- Champion: Rexxar
							provider = { "n", 138876 },	-- Rexxar
							coord = { 52.1, 33.7, STORMSONG_VALLEY },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.AchCriteria, 12509.02, {	-- Tiragarde Sound Foothold
						q(51800, {	-- Foothold: Tiragarde Sound
							provider = { "n", 144630 },	-- Kul Tiras Campaign (Table)
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(51421, {	-- Shiver Me Timbers
							sourceQuests = { 51800 },	-- Foothold: Tiragarde Sound
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Speak with Tattersail to sail to Tiragarde Sound
									provider = { "n", 138679 },	-- Dread-Admiral Tattersail
								}),
							},
						}),
						q(51435, {	-- Swashbuckling in Style
							sourceQuests = { 51421 },	-- Shiver Me Timbers
							provider = { "n", 137675 },	-- Shadow Hunter Ty'jin
							coord = { 89.3, 53.4, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(51436, {	-- Parleyin' Wit Pirates
							sourceQuests = { 51435 },	-- Swashbuckling in Style
							provider = { "n", 137675 },	-- Shadow Hunter Ty'jin
							coord = { 89.3, 53.4, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(51437, {	-- Spike the Punch
							sourceQuests = { 51436 },	-- Parleyin' Wit Pirates
							provider = { "n", 137727 },	-- First Mate Owings
							coord = { 87.3, 50.0, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(51439, {	-- Cannonball Collection
							sourceQuests = { 51436 },	-- Parleyin' Wit Pirates
							provider = { "n", 137742 },	-- Shadow Hunter Ty'jin
							coord = { 87.3, 50.0, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/3 Fogsail Cannonball
									provider = { "i", 160260 },	-- Fogsail Cannonball
									crs = {
										137782,	-- Fogsail Cannoneer <The Fogsail Freebooters>
										138430,	-- Fogsail Cannoneer <The Fogsail Freebooters>
									},
								}),
							},
						}),
						q(51440, {	-- A Change in Direction
							sourceQuests = {
								51437,	-- Spike the Punch
								51439,	-- Cannonball Collection
							},
							provider = { "n", 137727 },	-- First Mate Owings
							coord = { 87.3, 50.0, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Boatswain Taryn ordered
									provider = { "n", 137798 },	-- Boatswain Taryn <The Fogsail Freebooters>
									coord = { 87.8, 50.2, TIRAGARDE_SOUND },
								}),
								objective(2, {	-- 0/1 Quartermaster Killian ordered
									provider = { "n", 137800 },	-- Quartermaster Killian <The Fogsail Freebooters>
									coord = { 87.0, 52.0, TIRAGARDE_SOUND },
								}),
								objective(3, {	-- 0/1 Navigator Swink ordered
									provider = { "n", 137807 },	-- Navigator Swink <The Fogsail Freebooters>
									coord = { 87.2, 49.6, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(51441, {	-- Thar She Blows!
							sourceQuests = {
								51437,	-- Spike the Punch
								51439,	-- Cannonball Collection
							},
							provider = { "n", 137742 },	-- Shadow Hunter Ty'jin
							coord = { 87.3, 50.0, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							qi = 160405,	-- Goblin-Engineered Hand Cannon (PQI!)
							groups = {
								objective(1, {	-- 0/3 Fogsail Rowboat sunk
									provider = { "n", 137887 },	-- Fogsail Rowboat
									coord = { 87.2, 49.2, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(51442, {	-- I'm the Captain Now
							sourceQuests = {
								51440,	-- A Change in Direction
								51441,	-- Thar She Blows!
							},
							provider = { "n", 137727 },	-- First Mate Owings
							coord = { 87.3, 50.0, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Captain Rhenik slain
									provider = { "n", 137776 },	-- Captain Rhenik <The Fogsail Freebooters>
									coord = { 87.0, 53.0, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(51438, {	-- Marking Our Territory
							sourceQuests = { 51442 },	-- I'm the Captain Now
							provider = { "n", 137742 },	-- Shadow Hunter Ty'jin
							coord = { 87.3, 50.0, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(51975, {	-- Champion: Shadow Hunter Ty'jin
							sourceQuests = { 51438 },	-- Marking Our Territory
							provider = { "n", 137742 },	-- Shadow Hunter Ty'jin
							coord = { 87.3, 50.0, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								follower(1072),	-- Shadow Hunter Ty'jin
							},
						}),
						q(51984, {	-- Return to Zuldazar (Tiragarde Foothold)
							sourceQuests = { 51975 },	-- Champion: Shadow Hunter Ty'jin
							provider = { "n", 137742 },	-- Shadow Hunter Ty'jin
							coord = { 87.3, 50.0, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
					}),
					-- Unlocking the Worldquests
					q(53064, {	-- A Mission of Unity
						sourceQuests = {
							51985,	-- Return to Zuldazar (Drustvar Foothold)
							51986,	-- Return to Zuldazar (Stormsong Valley Foothold)
							51984,	-- Return to Zuldazar (Tiragarde Foothold)
						},
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						races = HORDE_ONLY,
						isBreadcrumb = true,
						DisablePartySync = true,
						-- Seems to be an unknown account-wide HQT in similar BFA era which matches for players who have this quest locked, will use for this until someone reports it's wrong :D
						lockCriteria = { 1, "questID", 52969 },
					}),
					q(51916, {	-- Uniting Zandalar		(Also grants credit for the two Alliance Quests "Uniting Kul Tiras" (ID 51918 & ID 52450))
						description = THIS_VERSION_OF_THE_QUEST_IS_OFFERED_TO_DESCRIPTION,
						sourceQuests = {
							51985,	-- Return to Zuldazar (Drustvar Foothold)
							51986,	-- Return to Zuldazar (Stormsong Valley Foothold)
							51984,	-- Return to Zuldazar (Tiragarde Foothold)
							53064,	-- A Mission of Unity
						},
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.6, ZULDAZAR },
						races = HORDE_ONLY,
						groups = {
							i(141605, {	-- Flight Master Whistle
								modID = 11,
							}),
						},
					}),
					q(52451, {	-- Uniting Zandalar		(Also grants credit for the two Alliance Quests "Uniting Kul Tiras" (ID 51918 & ID 52450))
						description = THIS_VERSION_OF_THE_QUEST_IS_OFFERED_TO_BE91E_DESCRIPTION,
						sourceQuests = { 52428 },	-- Infusing the Heart
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.6, ZULDAZAR },
						races = HORDE_ONLY,
						groups = {
							i(141605, {	-- Flight Master Whistle
								modID = 11,
							}),
						},
					}),
					header(HEADERS.AchCriteria, 12509.04, {	-- First Assault
						q(51589, {	-- Breaking Kul Tiran Will
							sourceQuests = {
								51985,	-- Return to Zuldazar (Drustvar Foothold)
								51986,	-- Return to Zuldazar (Stormsong Valley Foothold)
								51984,	-- Return to Zuldazar (Tiragarde Foothold)
							},
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Speak with Tattersail to sail to Tiragarde Sound
									provider = { "n", 138679 },	-- Dread-Admiral Tattersail
								}),
							},
						}),
						q(51590, {	-- Into the Heart of Tiragarde
							sourceQuests = { 51589 },	-- Breaking Kul Tiran Will
							provider = { "n", 138285 },	-- Nathanos Blightcaller
							coord = { 87.0, 50.5, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(51591, {	-- Our Mountain Now
							sourceQuests = { 51590 },	-- Into the Heart of Tiragarde
							provider = { "n", 138285 },	-- Nathanos Blightcaller
							coord = { 71.2, 50.9, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/10 Roughneck slain
									providers = {
										{ "n", 138302 },	-- Roughneck Logger
										{ "n", 138303 },	-- Roughneck Goon
									},
									coords = {
										{ 71.8, 51.6, TIRAGARDE_SOUND },
										{ 72.0, 51.8, TIRAGARDE_SOUND },
									},
								}),
							},
						}),
						q(51592, {	-- Making Ourselves at Home
							sourceQuests = { 51591 },	-- Our Mountain Now
							provider = { "n", 138285 },	-- Nathanos Blightcaller
							coord = { 72.0, 51.8, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/7 Length of Chain
									providers = {
										{ "i", 160511 },	-- Length of Chain
										{ "o", 290708 },	-- Anchor Chains
										{ "o", 290711 },	-- Anchor Chain
									},
								}),
								objective(2, {	-- 0/7 Sail Canvas
									providers = {
										{ "i", 160512 },	-- Sail Canvas
										{ "o", 290709 },	-- Crate of Canvas
										{ "o", 290710 },	-- Canvas Bolt
									},
								}),
							},
						}),
						q(51593, {	-- Bridgeport Investigation
							sourceQuests = { 51591 },	-- Our Mountain Now
							provider = { "n", 138287 },	-- Lilian Voss
							coord = { 72.0, 51.8, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(51594, {	-- Explosives in the Foundry
							sourceQuests = {
								51592,	-- Making Ourselves at Home
								51593,	-- Bridgeport Investigation
							},
							provider = { "n", 138287 },	-- Lilian Voss
							coord = { 72.0, 51.8, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(51595, {	-- Explosivity
							sourceQuests = { 51594 },	-- Explosives in the Foundry
							provider = { "n", 138287 },	-- Lilian Voss
							coord = { 77.5, 49.9, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(51596, {	-- Ammunition Acquisition
							sourceQuests = { 51595 },	-- Explosivity
							provider = { "n", 138287 },	-- Lilian Voss
							coord = { 77.5, 49.9, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/8 Ashvane Explosives
									providers = {
										{ "i", 160555 },	-- Ashvane Explosives
										{ "o", 290776 },	-- Gunpowder Crate
									},
								}),
							},
						}),
						q(51597, {	-- Gunpowder Research
							sourceQuests = { 51595 },	-- Explosivity
							provider = { "n", 138287 },	-- Lilian Voss
							coord = { 77.5, 49.9, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Ashvane Explosives Formula
									provider = { "i", 160553 },	-- Ashvane Explosives Formula
									coord = { 82.0, 48.6, TIRAGARDE_SOUND },
									cr = 134328,	-- Forgemaster Farthing
								}),
								objective(2, {	-- 0/1 Gunpowder Manufacturing Guide
									provider = { "i", 160552 },	-- Gunpowder Manufacturing Guide
									coord = { 79.2, 47.0, TIRAGARDE_SOUND },
									cr = 123264,	-- Taskmaster Williams <Ashvane Enforcer>
								}),
							},
						}),
						q(51598, {	-- A Bit of Chaos
							sourceQuests = { 51595 },	-- Explosivity
							provider = { "n", 138287 },	-- Lilian Voss
							coord = { 77.5, 49.9, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/15 Ashvane workers slain
									providers = {
										{ "n", 122452 },	-- Foundry Worker
										{ "n", 133327 },	-- Company Enforcer <Ashvane Trading Co.>
										{ "n", 138462 },	-- Horde Foundry Target
										{ "n", 122454 },	-- Company Watchman <Ashvane Trading Co.>
										{ "n", 133399 },	-- Company Fusilier <Ashvane Trading Co.>
										{ "n", 147539 },	-- Foundry Worker
									},
								}),
							},
						}),
						q(51599, {	-- Death Trap
							sourceQuests = {
								51596,	-- Ammunition Acquisition
								51597,	-- Gunpowder Research
								51598,	-- A Bit of Chaos
							},
							provider = { "n", 138287 },	-- Lilian Voss
							coord = { 77.5, 49.9, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/8 Gunpowder Crate placed
									provider = { "o", 290803 },	-- Gunpowder Crate
									coord = { 74.4, 53.0, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(51601, {	-- The Bridgeport Ride
							sourceQuests = { 51599 },	-- Death Trap
							provider = { "n", 138287 },	-- Lilian Voss
							coord = { 77.0, 49.2, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.AchCriteria, 12509.05, {	-- The Marshal's Grave
						q(53065, {	-- Operation: Grave Digger
							description = RELOG_OUTSIDE_OF_DAZARALOR_IF_THIS_DOESNT_APPEAR_DESCRIPTION,
							sourceQuests = { 51601 },	-- The Bridgeport Ride
							-- provider = { "n", 135691 },	-- Nathanos Blightcaller
							minReputation = { FACTION_THE_HONORBOUND, FRIENDLY+4500 },
							races = HORDE_ONLY,
							isBreadcrumb = true,
							DisablePartySync = true,
						}),
						q(51784, {	-- A Stroll Through a Cemetery
							sourceQuests = {
								53065,	-- Operation: Grave Digger
								51601,	-- The Bridgeport Ride
							},
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(51785, {	-- Examining the Epitaphs
							sourceQuests = { 51784 },	-- A Stroll Through a Cemetery
							provider = { "n", 139061 },	-- Nathanos Blightcaller
							coord = { 61.4, 51.1, DRUSTVAR },
							races = HORDE_ONLY,
						}),
						q(51786, {	-- State of Unrest
							sourceQuests = { 51784 },	-- A Stroll Through a Cemetery
							provider = { "n", 139061 },	-- Nathanos Blightcaller
							coord = { 61.4, 51.1, DRUSTVAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/8 Enraged Spirit slain
									provider = { "n", 126264 },	-- Enraged Spirit
									coord = { 60.0, 45.6, DRUSTVAR },
								}),
							},
						}),
						q(51787, {	-- Our Lot in Life
							sourceQuests = { 51784 },	-- A Stroll Through a Cemetery
							provider = { "n", 139062 },	-- Lilian Voss
							coord = { 61.3, 51.1, DRUSTVAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/10 Gravebloom
									providers = {
										{ "i", 152480 },	-- Gravebloom
										{ "o", 273537 },	-- Gravebloom
									},
								}),
							},
						}),
						q(51788, {	-- The Crypt Keeper
							sourceQuests = {
								51785,	-- Examining the Epitaphs
								51786,	-- State of Unrest
								51787,	-- Our Lot in Life
							},
							provider = { "n", 139061 },	-- Nathanos Blightcaller
							coord = { 61.4, 51.1, DRUSTVAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Valentine's Key
									provider = { "i", 160736 },	-- Valentine's Key
									coord = { 59.4, 49.4, DRUSTVAR },
									cr = 139136,	-- Brutus Thornton <The Crypt Keeper>
								}),
							},
						}),
						q(51789, {	-- What Remains of Marshal M. Valentine
							sourceQuests = { 51788 },	-- The Crypt Keeper
							provider = { "n", 139061 },	-- Nathanos Blightcaller
							coord = { 61.4, 51.1, DRUSTVAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Crypt Door opened
									provider = { "o", 278295 },	-- Crypt Door
									coord = { 61.1, 48.8, DRUSTVAR },
								}),
								objective(2, {	-- 0/1 Echo of Marshal M. Valentine slain
									provider = { "n", 140124 },	-- Echo of Marshal M. Valentine
									coord = { 61.0, 48.6, DRUSTVAR },
								}),
								objective(5, {	-- 0/1 Valentine's Log
									providers = {
										{ "i", 160939 },	-- Valentine's Log
										{ "o", 291277 },	-- Valentine's Log
									},
									coord = { 61.1, 49.0, DRUSTVAR },
								}),
								o(291277, {	-- Valentine's Log
									coord = { 61.1, 49.0, DRUSTVAR },
									groups = { i(160939) }
								}),
							},
						}),
					}),
					header(HEADERS.AchCriteria, 12509.06, {	-- Death of a Tidesage
						q(53066, {	-- Operation: Water Wise
							description = RELOG_OUTSIDE_OF_DAZARALOR_IF_THIS_DOESNT_APPEAR_DESCRIPTION,
							sourceQuests = { 51789 },	-- What Remains of Marshal M. Valentine
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							minReputation = { FACTION_THE_HONORBOUND, HONORED+3000 },
							races = HORDE_ONLY,
							isBreadcrumb = true,	-- were these removed?  it used to be automatically offered upon meeting a rep requirement, but it didn't pop up for me even though i already had the reputation
							DisablePartySync = true,
							-- Popped for me upon earning the rep requirement (ShadowBrooks - Feb 22, 2025)
						}),
						q(51797, {	-- Tracking Tidesages
							sourceQuests = {
								53066,	-- Operation: Water Wise
								51789,	-- What Remains of Marshal M. Valentine
							},
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Speak with Tattersail to sail to Stormsong Valley
									provider = { "n", 135690 },	-- Dread-Admiral Tattersail
									coord = { 58.4, 63.0, ZULDAZAR },
								}),
							},
						}),
						q(51798, {	-- No Price Too High
							sourceQuests = { 51797 },	-- Tracking Tidesages
							provider = { "n", 138876 },	-- Rexxar
							coord = { 52.1, 33.7, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Help Rexxar locate a tidesage
									provider = { "n", 139102 },	-- Rexxar
									coord = { 62.6, 31.8, STORMSONG_VALLEY },
								}),
							},
						}),
						q(51805, {	-- They Will Know Fear
							sourceQuests = { 51798 },	-- No Price Too High
							provider = { "n", 139101 },	-- Lilian Voss
							coord = { 62.6, 31.9, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/20 Civilians terrorized
									providers = {
										{ "n", 139120 },	-- Tidesage Initiate
										{ "n", 139125 },	-- Kul Tiran Worker
									},
									coords = {
										{ 61.2, 38.6, STORMSONG_VALLEY },
										{ 61.8, 36.0, STORMSONG_VALLEY },
									},
								}),
								i(160901),	-- Val'kyr Horn (QI!)
							},
						}),
						q(51818, {	-- Commander and Captain
							sourceQuests = { 51798 },	-- No Price Too High
							provider = { "n", 139098 },	-- Thomas Zelling
							coord = { 62.6, 31.9, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Captain Malia slain
									provider = { "n", 139133 },	-- Captain Malia
									coord = { 62.6, 39.8, STORMSONG_VALLEY },
								}),
								objective(2, {	-- 0/1 Book of Forbidden Magics
									provider = { "i", 160745 },	-- Book of Forbidden Magics
									coord = { 58.4, 35.6, STORMSONG_VALLEY },
									cr = 139143,	-- Commander Augustine
								}),
							},
						}),
						q(51819, {	-- Scattering Our Enemies
							sourceQuests = { 51798 },	-- No Price Too High
							provider = { "n", 139102 },	-- Rexxar
							coord = { 62.7, 31.8, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/10 Alliance and Kul Tiran forces slain
									providers = {
										{ "n", 139116 },	-- 7th Legion Soldier
										{ "n", 139117 },	-- 7th Legion Marksman
										{ "n", 139119 },	-- Kul Tiran Marine
										{ "n", 141132 },	-- 7th Legion Marksman
									},
									coords = {
										{ 59.6, 37.8, STORMSONG_VALLEY },
										{ 58.8, 36.2, STORMSONG_VALLEY },
										{ 62.0, 39.4, STORMSONG_VALLEY },
									},
								}),
							},
						}),
						q(51830, {	-- Zelling's Potential
							sourceQuests = {
								51805,	-- They Will Know Fear
								51818,	-- Commander and Captain
								51819,	-- Scattering Our Enemies
							},
							provider = { "n", 139098 },	-- Thomas Zelling
							coord = { 62.6, 31.9, STORMSONG_VALLEY },
							races = HORDE_ONLY,
						}),
						q(51837, {	-- Whatever Will Be
							sourceQuests = { 51830 },	-- Zelling's Potential
							provider = { "n", 139101 },	-- Lilian Voss
							coord = { 62.6, 31.9, STORMSONG_VALLEY },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Thomas Zelling spoken to
									provider = { "n", 139098 },	-- Thomas Zelling
									coord = { 62.6, 31.8, STORMSONG_VALLEY },
								}),
							},
						}),
						q(52122, {	-- To Be Forsaken
							sourceQuests = { 51837 },	-- Whatever Will Be
							provider = { "n", 139101 },	-- Lilian Voss
							coord = { 62.6, 31.9, STORMSONG_VALLEY },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.AchCriteria, 12509.07, {	-- At the Bottom of the Sea
						q(53067, {	-- Operation: Bottom Feeder
							description = RELOG_OUTSIDE_OF_DAZARALOR_IF_THIS_DOESNT_APPEAR_DESCRIPTION,
							sourceQuests = { 52122 },	-- To Be Forsaken
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							minReputation = { FACTION_THE_HONORBOUND, HONORED+7500 },
							races = HORDE_ONLY,
							isBreadcrumb = true,	-- were these removed?  it used to be automatically offered upon meeting a rep requirement, but it didn't pop up for me even though i already had the reputation
							DisablePartySync = true,
							-- Popped for me upon earning the rep requirement (ShadowBrooks - Feb 22, 2025)
						}),
						q(52764, {	-- Journey to the Middle of Nowhere
							sourceQuests = {
								53067,	-- Operation: Bottom Feeder
								52122,	-- To Be Forsaken
							},
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(52765, {	-- Deep Dive
							sourceQuests = { 52764 },	-- Journey to the Middle of Nowhere
							provider = { "n", 141644 },	-- Nathanos Blightcaller
							coord = { 40.4, 67.2, 1157 },
							races = HORDE_ONLY,
						}),
						q(52766, {	-- Seafloor Shipwreck
							sourceQuests = { 52765 },	-- Deep Dive
							provider = { "n", 141645 },	-- Hobart Grapplehammer
							coord = { 41.6, 67.4, 1157 },
							races = HORDE_ONLY,
						}),
						q(52767, {	-- Checking Dog Tags
							sourceQuests = { 52766 },	-- Seafloor Shipwreck
							provider = { "n", 141645 },	-- Hobart Grapplehammer
							maps = { 1157 },	-- The Great Sea
							races = HORDE_ONLY,
							groups = {
								objective(2, {	-- 0/10 Drowned Sailor slain
									providers = {
										{ "n", 141670 },	-- Drowned Sailor
										{ "n", 141672 },	-- Drowned Sailor
									},
								}),
							},
						}),
						q(52768, {	-- The Sunken Graveyard
							sourceQuests = { 52767 },	-- Checking Dog Tags
							provider = { "n", 141645 },	-- Hobart Grapplehammer
							maps = { 1157 },	-- The Great Sea
							races = HORDE_ONLY,
						}),
						q(52769, {	-- Captain By Captain
							sourceQuests = { 52768 },	-- The Sunken Graveyard
							provider = { "n", 141645 },	-- Hobart Grapplehammer
							maps = { 1157 },	-- The Great Sea
							races = HORDE_ONLY,
							groups = {
								objective(4, {	-- 0/10 Drowned Sailor slain
									providers = {
										{ "n", 141673 },	-- Drowned Sailor
										{ "n", 141815 },	-- Drowned Sailor
									},
								}),
								objective(5, {	-- 0/10 Drowned Sailor slain
									providers = {
										{ "n", 141674 },	-- Drowned Sailor
										{ "n", 141822 },	-- Drowned Sailor
									},
								}),
								objective(6, {	-- 0/10 Drowned Sailor slain
									providers = {
										{ "n", 141795 },	-- Drowned Sailor
										{ "n", 141823 },	-- Drowned Sailor
									},
								}),
							},
						}),
						q(52770, {	-- Biolumi-Nuisance
							sourceQuests = { 52768 },	-- The Sunken Graveyard
							provider = { "n", 141645 },	-- Hobart Grapplehammer
							maps = { 1157 },	-- The Great Sea
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/10 Bioluminescent creature slain
									providers = {
										{ "n", 141601 },	-- Deep Ocean Jelly
										{ "n", 141610 },	-- Luminescent Siltfeeder
										{ "n", 141613 },	-- Underlight Scout
										{ "n", 141643 },	-- Seafloor Shambleclaw
									},
								}),
							},
						}),
						q(52772, {	-- The Undersea Ledge
							sourceQuests = {
								52769,	-- Captain By Captain
								52770,	-- Biolumi-Nuisance
							},
							provider = { "n", 141645 },	-- Hobart Grapplehammer
							maps = { 1157 },	-- The Great Sea
							races = HORDE_ONLY,
						}),
						q(52773, {	-- Water-Breathing Dragon
							sourceQuests = { 52772 },	-- The Undersea Ledge
							provider = { "n", 141645 },	-- Hobart Grapplehammer
							maps = { 1157 },	-- The Great Sea
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Daenistrasz slain
									provider = { "n", 141677 },	-- Daenistrasz
								}),
							},
						}),
						q(52774, {	-- Grab and Go
							sourceQuests = { 52773 },	-- Water-Breathing Dragon
							provider = { "n", 141645 },	-- Hobart Grapplehammer
							coord = { 41.6, 67.4, 1157 },
							races = HORDE_ONLY,
							groups = {
								objective(2, {	-- 0/1 Gather the other sailor's body
									provider = { "n", 141687 },	-- Drowned Sailor
								}),
							},
						}),
						q(53121, {	-- Siege of Boralus
							description = THIS_QUEST_CAN_ONLY_BE_COMPLETED_BY_ONE_DESCRIPTION,
							sourceQuests = { 52774 },	-- Grab and Go
							provider = { "n", 141654 },	-- Lilian Voss
							coord = { 41.4, 66.6, 1157 },
							races = HORDE_ONLY,
						}),
						q(52978, {	-- With Prince in Tow
							sourceQuests = { 52774 },	-- Grab and Go
							provider = { "n", 141644 },	-- Nathanos Blightcaller
							coord = { 40.4, 67.2, 1157 },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.AchCriteria, 12509.08, {	-- The Strike on Boralus
						q(53068, {	-- Operation: Hook and Line
							description = RELOG_OUTSIDE_OF_DAZARALOR_IF_THIS_DOESNT_APPEAR_DESCRIPTION,
							sourceQuests = { 52978 },	-- With Prince in Tow
							provider = { "n", 141644 },	-- Nathanos Blightcaller
							minReputation = { FACTION_THE_HONORBOUND, REVERED },
							races = HORDE_ONLY,
							isBreadcrumb = true,
							DisablePartySync = true,
						}),
						q(52183, {	-- When a Plan Comes Together
							sourceQuests = {
								53068,	-- Operation: Hook and Line
								52978,	-- With Prince in Tow
							},
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(2, {	-- 0/1 Speak with Tattersail to sail to Tiragarde Sound
									provider = { "n", 138679 },	-- Dread-Admiral Tattersail
								}),
							},
						}),
						q(52186, {	-- The Bulk of the Guard
							sourceQuests = { 52183 },	-- When a Plan Comes Together
							provider = { "n", 140485 },	-- Nathanos Blightcaller
							coord = { 86.9, 53.1, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/12 Proudmoore Guard slain
									provider = { "n", 141035 },	-- Proudmoore Guard
									coord = { 91.6, 48.2, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(52187, {	-- Old Colleagues
							sourceQuests = { 52183 },	-- When a Plan Comes Together
							provider = { "n", 140484 },	-- Captain Amalia Stone
							coord = { 87.0, 53.1, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Captain Gastrod slain
									provider = { "n", 141065 },	-- Captain Gastrod
									coord = { 91.4, 48.0, TIRAGARDE_SOUND },
								}),
								objective(2, {	-- 0/1 Guard-Commander Trunksal slain
									provider = { "n", 141122 },	-- Guard-Commander Trunksal
									coord = { 92.2, 49.4, TIRAGARDE_SOUND },
								}),
								objective(3, {	-- 0/1 Helmsman Miria slain
									provider = { "n", 141099 },	-- Helmsman Miria
									coord = { 92.2, 51.2, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(52185, {	-- A Well Placed Portal
							sourceQuests = {
								52187,	-- Old Colleagues
								52186,	-- The Bulk of the Guard
							},
							provider = { "n", 140485 },	-- Nathanos Blightcaller
							coord = { 86.9, 53.1, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(52184, {	-- Relics of Ritual
							sourceQuests = { 52185 },	-- A Well Placed Portal
							provider = { "n", 140487 },	-- Thomas Zelling
							coord = { 71.0, 84.8, BORALUS },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Compass of Clarity
									provider = { "i", 161336 },	-- Compass of Clarity
									coord = { 67.8, 82.0, BORALUS },
									cr = 140606,	-- Archivist Medira
								}),
								objective(2, {	-- 0/1 Curio of the Depths
									provider = { "i", 161335 },	-- Curio of the Depths
									coord = { 64.2, 80.8, BORALUS },
									cr = 140572,	-- Brother Marrin
								}),
								objective(3, {	-- 0/1 Key of the Sea
									provider = { "i", 161334 },	-- Key of the Sea
									coord = { 59.8, 86.0, BORALUS },
									cr = 140586,	-- Unleashed Tidebreaker
								}),
							},
						}),
						q(52188, {	-- Tidesage Teachings
							sourceQuests = { 52185 },	-- A Well Placed Portal
							provider = { "n", 140487 },	-- Thomas Zelling
							coord = { 71.0, 84.8, BORALUS },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/5 Tome of Tidesage Research
									providers = {
										{ "i", 162106 },	-- Tome of Tidesage Research
										{ "o", 293511 },	-- Tome of Tidesage Research
										{ "o", 293510 },	-- Tome of Tidesage Research
									},
									coords = {
										{ 64.0, 79.4, BORALUS },
										{ 64.1, 75.3, BORALUS },
										{ 67.0, 75.2, BORALUS },
										{ 69.8, 84.0, BORALUS },
										{ 70.7, 85.1, BORALUS },
										{ 60.4, 85.3, BORALUS },
										{ 62.8, 82.4, BORALUS },
										{ 66.0, 78.4, BORALUS },
										{ 66.3, 85.2, BORALUS },
										{ 67.4, 81.3, BORALUS },
									},
								}),
							},
						}),
						q(52189, {	-- Forfeit Souls
							sourceQuests = { 52185 },	-- A Well Placed Portal
							provider = { "n", 140487 },	-- Thomas Zelling
							coord = { 71.0, 84.8, BORALUS },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/8 Tidesages slain
									providers = {
										{ "n", 140528 },	-- Tidesage Archivist
										{ "n", 140758 },	-- Tidesage Summoner
									},
									coords = {
										{ 70.0, 85.4, BORALUS },
										{ 59.8, 84.6, BORALUS },
									},
								}),
							},
						}),
						q(52190, {	-- Gaining the Upper Hand
							sourceQuests = {
								52184,	-- Relics of Ritual
								52188,	-- Tidesage Teachings
								52189,	-- Forfeit Souls
							},
							provider = { "n", 140487 },	-- Thomas Zelling
							coord = { 71.0, 84.8, BORALUS },
							races = HORDE_ONLY,
							groups = {
								objective(4, {	-- 0/1 Abyssal Scepter
									providers = {
										{ "i", 162579 },	-- Abyssal Scepter
										{ "o", 293901 },	-- Abyssal Scepter
									},
									coord = { 71.2, 82.4, BORALUS },
								}),
								objective(5, {	-- 0/25 Bound Tidesurger slain
									provider = { "n", 141908 },	-- Bound Tidesurger
									coord = { 71.2, 82.0, BORALUS },
								}),
								objective(6, {	-- 0/15 Crawling Monstrosity slain
									provider = { "n", 141907 },	-- Crawling Monstrosity
									coord = { 71.2, 82.0, BORALUS },
								}),
								objective(7, {	-- 0/10 K'thir Guardian slain
									provider = { "n", 141934 },	-- K'thir Guardian
									coord = { 71.2, 82.0, BORALUS },
								}),
							},
						}),
						q(52990, {	-- Return to the Harbor
							sourceQuests = { 52190 },	-- Gaining the Upper Hand
							provider = { "n", 141602 },	-- Thomas Zelling
							maps = { BORALUS },
							races = HORDE_ONLY,
						}),
						q(52191, {	-- Life Held Hostage
							sourceQuests = { 52990 },	-- Return to the Harbor
							provider = { "n", 140485 },	-- Nathanos Blightcaller
							coord = { 86.9, 53.1, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(2, {	-- 0/1 General Cadarin slain
									provider = { "n", 141808 },	-- General Cadarin
									coord = { 87.2, 52.2, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(52192, {	-- The Aid of the Tides
							sourceQuests = { 52191 },	-- Life Held Hostage
							provider = { "n", 140485 },	-- Nathanos Blightcaller
							coord = { 86.9, 53.1, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(52861, {	-- Champion: Lilian Voss
							sourceQuests = { 52192 },	-- The Aid of the Tides
							provider = { "n", 141961 },	-- Lilian Voss
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								follower(1062),	-- Lilian Voss
							},
						}),
						q(53003, {	-- A Cycle of Hatred
							sourceQuests = { 52192 },	-- The Aid of the Tides
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
					}),
				}),
				n(QUESTS, withShared({ timeline = { ADDED_8_1_0 } }, {
					q(54097, {	-- The Dark Lady Calls
						sourceQuests = { 54165 },	-- The Return of Derek Proudmoore
						provider = { "n", 146013 },	-- Dark Ranger Alina
						coord = { 58.4, 62.7, ZULDAZAR },
						races = HORDE_ONLY,
					}),
					q(54099, {	-- The High Overlord
						sourceQuests = { 54097 },	-- The Dark Lady Calls
						provider = { "n", 146654 },	-- Lady Sylvanas Windrunner
						coord = { 48.3, 71.2, ORGRIMMAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Listen to Sylvanas
								provider = { "n", 146654 },	-- Lady Sylvanas Windrunner <Warchief>
								coord = { 48.4, 71.2, ORGRIMMAR },
							}),
						},
					}),
					q(54100, {	-- A Way Out
						sourceQuests = { 54099 },	-- The High Overlord
						provider = { "n", 146654 },	-- Lady Sylvanas Windrunner
						coord = { 48.3, 71.0, ORGRIMMAR },
						races = HORDE_ONLY,
					}),
					q(54101, {	-- On Track
						sourceQuests = { 54100 },	-- A Way Out
						provider = { "n", 146010 },	-- Dark Ranger Lyana
						coord = { 30.5, 57.6, ELWYNN_FOREST },
						races = HORDE_ONLY,
						groups = {
							objective(2, {	-- 0/1 Lock inspected
								provider = { "o", 310663 },	-- Old Lock
								coord = { 28.6, 61.4, ELWYNN_FOREST },
							}),
							objective(3, {	-- 0/1 Continue searching
								provider = { "o", 310664 },	-- Loose Mud
								coord = { 32.9, 64.1, ELWYNN_FOREST },
							}),
							objective(4, {	-- 0/1 Follow muddy tracks
								provider = { "o", 310665 },	-- Muddy Tracks
								coord = { 34.4, 63.4, ELWYNN_FOREST },
							}),
							objective(5, {	-- 0/3 SI:7 Agents slain
								provider = { "n", 146702 },	-- SI:7 Agent
								coord = { 34.4, 63.2, ELWYNN_FOREST },
							}),
						},
					}),
					q(54102, {	-- Eastern Escape
						sourceQuests = { 54101 },	-- On Track
						provider = { "n", 146791 },	-- Dark Ranger
						coord = { 34.5, 63.3, ELWYNN_FOREST },
						races = HORDE_ONLY,
					}),
					q(54103, {	-- Corner Crossing
						sourceQuests = { 54102 },	-- Eastern Escape
						provider = { "n", 146806 },	-- Dark Ranger Lyana
						coord = { 11.3, 66.8, REDRIDGE_MOUNTAINS },
						races = HORDE_ONLY,
						qi = 165638,	-- Humanizing Potion (PQI!)
						groups = {
							objective(5, {	-- 0/1 Search rooms for clues
								provider = { "o", 312345 },	-- Official-Looking Note
								coord = { 25.9, 39.8, REDRIDGE_MOUNTAINS },
							}),
						},
					}),
					q(54104, {	-- Signs of Saurfang
						sourceQuests = { 54103 },	-- Corner Crossing
						provider = { "n", 146937 },	-- Dark Ranger
						coord = { 25.9, 39.8, REDRIDGE_MOUNTAINS },
						races = HORDE_ONLY,
						groups = {
							objective(2, {	-- 0/1 Ripped webbing found
								provider = { "o", 310671 },	-- Ripped Webbing
								coord = { 26.2, 66.0, REDRIDGE_MOUNTAINS },
							}),
							objective(3, {	-- 0/1 Dead tarantula inspected
								provider = { "n", 146715 },	-- Dead Tarantula Broodling
								coord = { 27.8, 67.2, REDRIDGE_MOUNTAINS },
							}),
							objective(4, {	-- 0/1 Ichor inspected
								provider = { "o", 311206 },	-- Spider Ichor
								coord = { 28.9, 68.1, REDRIDGE_MOUNTAINS },
							}),
							objective(5, {	-- 0/1 Injured Bristlequeen slain
								provider = { "n", 146716 },	-- Injured Bristlequeen
								coord = { 28.8, 68.0, REDRIDGE_MOUNTAINS },
							}),
						},
					}),
					q(54105, {	-- Ever Eastward
						sourceQuests = { 54104 },	-- Signs of Saurfang
						provider = { "n", 146937 },	-- Dark Ranger
						coord = { 29.0, 68.1, REDRIDGE_MOUNTAINS },
						races = HORDE_ONLY,
					}),
					q(54106, {	-- Tracking Tipoff
						sourceQuests = { 54105 },	-- Ever Eastward
						provider = { "n", 147210 },	-- Dark Ranger Lyana
						coord = { 80.6, 46.9, REDRIDGE_MOUNTAINS },
						races = HORDE_ONLY,
						qi = 165638,	-- Humanizing Potion (PQI!)
						groups = {
							objective(3, {	-- 0/1 Hunter McAlister slain
								provider = { "n", 146717 },	-- Hunter McAlister
								coord = { 81.4, 52.4, REDRIDGE_MOUNTAINS },
							}),
						},
					}),
					q(54754, {	-- For the Queen
						description = YOUR_OPTIONS_ARE_REMAINING_LOYAL_TO_SYLVANAS_OR_DESCRIPTION,
						sourceQuests = { 54106 },	-- Tracking Tipoff
						altQuests = { 54107 },	-- Grim Tidings
						coord = { 81.4, 52.4, REDRIDGE_MOUNTAINS },
						races = HORDE_ONLY,
					}),
					q(54107, {	-- Grim Tidings
						description = YOUR_OPTIONS_ARE_REMAINING_LOYAL_TO_SYLVANAS_OR_DESCRIPTION,
						sourceQuests = { 54106 },	-- Tracking Tipoff
						altQuests = { 54754 },	-- For the Queen
						provider = { "n", 146012 },	-- Zekhan
						coord = { 81.4, 52.4, REDRIDGE_MOUNTAINS },
						races = HORDE_ONLY,
					}),
					q(54108, {	-- A Warrior's Death
						sourceQuests = { 54107 },	-- Grim Tidings
						altQuests = { 54754 },	-- For the Queen
						provider = { "n", 147297 },	-- Zekhan
						coord = { 79.7, 74.7, SWAMP_OF_SORROWS },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Saurfang defended
								provider = { "n", 146011 },	-- Varok Saurfang
								coord = { 80.8, 78.4, SWAMP_OF_SORROWS },
							}),
							i(165791),	-- Worn Cloak (TOY!)
						},
					}),
					q(54109, {	-- Queen's Favor
						sourceQuests = { 54108 },	-- A Warrior's Death
						altQuests = { 54754 },	-- For the Queen
						provider = { "n", 146011 },	-- Varok Saurfang
						coord = { 80.8, 78.7, SWAMP_OF_SORROWS },
						races = HORDE_ONLY,
					}),
				})),
				n(QUESTS, withShared({ timeline = { ADDED_8_1_5 } }, {
					header(HEADERS.AchCriteria, 13466.01, {	-- The Day is Won
						q(53850, {	-- Our War Continues
							sourceQuests = { 53003 },	-- A Cycle of Hatred
							provider = { "n", 134711 },	-- Lady Sylvanas Windrunner
							coord = { 48.4, 71.4, ORGRIMMAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Speak with Sylvanas Windrunner in Zuldazar
									provider = { "n", 149269 },	-- Lady Sylvanas Windrunner <Warchief>
									coord = { 58.4, 62.6, ZULDAZAR },
								}),
								objective(2, {	-- 0/1 Abyssal Scepter
									provider = { "i", 164778 },	-- Abyssal Scepter
								}),
							},
						}),
						q(53851, {	-- Our War Continues
							sourceQuests = { 53003 },	-- A Cycle of Hatred
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Speak with Sylvanas Windrunner
									provider = { "n", 149269 },	-- Lady Sylvanas Windrunner <Warchief>
									coord = { 58.4, 62.6, ZULDAZAR },
								}),
								objective(2, {	-- 0/1 Abyssal Scepter
									provider = { "i", 164778 },	-- Abyssal Scepter
								}),
							},
						}),
						q(53852, {	-- Azerite Denied
							sourceQuests = {
								53850,	-- Our War Continues
								53851,	-- Our War Continues
							},
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Speak with Dread-Admiral Tattersail to sail to Tiragarde Sound
									provider = { "n", 138679 },	-- Dread-Admiral Tattersail
								}),
								objective(2, {	-- 0/1 Abyssal Scepter
									provider = { "i", 164778 },	-- Abyssal Scepter
								}),
							},
						}),
						q(53856, {	-- The Fury of the Horde
							sourceQuests = { 53852 },	-- Azerite Denied
							provider = { "n", 145422 },	-- Rexxar
							coord = { 47.5, 21.8, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(2, {	-- 0/1 Abyssal Scepter
									provider = { "i", 164778 },	-- Abyssal Scepter
								}),
							},
						}),
						q(53879, {	-- Cleaning Out the Estate
							sourceQuests = { 53856 },	-- The Fury of the Horde
							qgs = {
								145422,	-- Rexxar
								146462,	-- Rexxar
							},
							coord = { 48.9, 25.0, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/100% Estate defenders disrupted
									providers = {
										{ "n", 145512 },	-- Norwington Guard
										{ "n", 145555 },	-- Alliance Footsoldier
										{ "n", 146482 },	-- Lightforged Paladin
										{ "n", 148298 },	-- Lightforged Paladin
										{ "n", 146484 },	-- Lightforged Warframe
										{ "n", 145509 },	-- Norwington Honor Guard
									},
								}),
							},
						}),
						q(53880, {	-- Machines of War and Azerite
							sourceQuests = { 53856 },	-- The Fury of the Horde
							qgs = {
								145423,	-- Thomas Zelling
								146466,	-- Thomas Zelling
							},
							coord = { 48.9, 25.0, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/4 Azerite Bomb Cluster
									providers = {
										{ "i", 164917 },	-- Azerite Bomb Cluster
										{ "o", 307683 },	-- Azerite Bombs
									},
									coords = {
										{ 49.3, 25.4, TIRAGARDE_SOUND },
										{ 49.7, 26.2, TIRAGARDE_SOUND },
										{ 49.8, 25.4, TIRAGARDE_SOUND },
										{ 50.6, 25.2, TIRAGARDE_SOUND },
										{ 50.6, 26.5, TIRAGARDE_SOUND },
										{ 50.7, 27.9, TIRAGARDE_SOUND },
										{ 51.3, 26.1, TIRAGARDE_SOUND },
										{ 51.6, 28.0, TIRAGARDE_SOUND },
										{ 51.7, 27.0, TIRAGARDE_SOUND },
									},
								}),
								objective(2, {	-- 0/3 Azerite Rifle
									providers = {
										{ "i", 165225 },	-- Azerite Rifle
										{ "o", 310513 },	-- Azerite Weapon Cache
									},
									coords = {
										{ 49.9, 26.7, TIRAGARDE_SOUND },
										{ 50.0, 25.8, TIRAGARDE_SOUND },
										{ 50.4, 28.3, TIRAGARDE_SOUND },
										{ 50.6, 27.6, TIRAGARDE_SOUND },
										{ 50.8, 26.0, TIRAGARDE_SOUND },
										{ 50.8, 29.0, TIRAGARDE_SOUND },
										{ 51.3, 27.3, TIRAGARDE_SOUND },
										{ 51.5, 28.7, TIRAGARDE_SOUND },
										{ 51.8, 26.1, TIRAGARDE_SOUND },
										{ 52.4, 27.4, TIRAGARDE_SOUND },
									},
								}),
								objective(3, {	-- 0/1 Abyssal Scepter
									provider = { "i", 164778 },	-- Abyssal Scepter
								}),
							},
						}),
						q(53913, {	-- With Honor
							sourceQuests = {
								53879,	-- Cleaning Out the Estate
								53880,	-- Machines of War and Azerite
							},
							provider = { "n", 146462 },	-- Rexxar
							maps = { TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(2, {	-- 0/1 Lieutenant Cole slain
									provider = { "n", 145922 },	-- Lieutenant Cole
									coord = { 50.8, 27.0, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(53912, {	-- The Hunt Never Ends
							sourceQuests = { 53913 },	-- With Honor
							provider = { "n", 146462 },	-- Rexxar
							maps = { TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(53973, {	-- Ride Out to Meet Them
							sourceQuests = { 53912 },	-- The Hunt Never Ends
							provider = { "n", 145422 },	-- Rexxar
							coord = { 53.0, 30.5, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Goblin gyrocopter boarded
									provider = { "n", 146500 },	-- Goblin Gyrocopter
									coord = { 53.0, 30.4, TIRAGARDE_SOUND },
								}),
								objective(2, {	-- 0/100% Alliance army defeated
									providers = {
										{ "n", 145908 },	-- Alliance Footsoldier
										{ "n", 149967 },	-- Lightforged Paladin
										{ "n", 149974 },	-- Lightforged Warframe
									},
									coords = {
										{ 52.8, 30.2, TIRAGARDE_SOUND },
										{ 51.6, 29.4, TIRAGARDE_SOUND },
									},
								}),
							},
						}),
						q(53981, {	-- The Day is Won
							sourceQuests = { 53973 },	-- Ride Out to Meet Them
							provider = { "n", 145422 },	-- Rexxar
							coord = { 47.4, 21.8, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.AchCriteria, 13466.02, {	-- Mekkatorque's Battle Plans
						q(53941, {	-- A Mech for a Goblin
							sourceQuests = { 53981 },	-- The Day is Won
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(54123, {	-- It Belongs in My Mech!
							sourceQuests = { 53941 },	-- A Mech for a Goblin
							provider = { "n", 145751 },	-- Trade Prince Gallywix
							coord = { 36.2, 72.0, ZULDAZAR },
							races = HORDE_ONLY,
							qi = 166309,	-- Azerite Vacuumizer (PQI!)
							groups = {
								objective(1, {	-- 0/100% Azerite pack fueled
									provider = { "n", 146711 },	-- Azerite Muck
									coord = { 35.8, 71.0, ZULDAZAR },
								}),
							},
						}),
						q(54124, {	-- Avoiding Lawsuits 101
							sourceQuests = { 53941 },	-- A Mech for a Goblin
							provider = { "n", 148339 },	-- Patch
							coord = { 36.3, 72.0, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/6 Uninsured Goblin Worker healed
									provider = { "n", 146725 },	-- Uninsured Goblin Worker <Potential Lawsuit>
									coord = { 35.4, 70.8, ZULDAZAR },
								}),
							},
						}),
						q(53942, {	-- The Right Mech for the Job
							sourceQuests = {
								54123,	-- It Belongs in My Mech!
								54124,	-- Avoiding Lawsuits 101
							},
							provider = { "n", 145751 },	-- Trade Prince Gallywix
							coord = { 36.2, 72.0, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(2, {	-- 0/30 Eliminate mechs within Krazzlefrazz Outpost
									providers = {
										{ "n", 145790 },	-- Remote-Controlled Mechanogorilla
										{ "n", 145791 },	-- Remote-Controlled Mechanotiger
									},
									coords = {
										{ 37.0, 26.2, DRUSTVAR },
										{ 37.2, 26.6, DRUSTVAR },
									},
								}),
								objective(3, {	-- 0/50 Repel mech army within Arom's Crossing
									providers = {
										{ "n", 145788 },	-- Remote-Controlled Tank
										{ "n", 145789 },	-- Remote-Controlled Mechanostrider
										{ "n", 148417 },	-- Remote-Controlled Mechawolf
									},
									coords = {
										{ 37.6, 31.4, DRUSTVAR },
										{ 37.6, 33.6, DRUSTVAR },
										{ 37.8, 33.4, DRUSTVAR },
									},
								}),
							},
						}),
						q(54128, {	-- Necessary Precautions
							sourceQuests = { 53942 },	-- The Right Mech for the Job
							provider = { "n", 145816 },	-- G.M.O.D.
							coord = { 37.3, 26.0, DRUSTVAR },
							races = HORDE_ONLY,
						}),
						q(54004, {	-- Test Case #1; Mech vs. Mekkatorque
							sourceQuests = { 54128 },	-- Necessary Precautions
							provider = { "n", 145816 },	-- G.M.O.D.
							coord = { 37.3, 26.0, DRUSTVAR },
							races = HORDE_ONLY,
						}),
						q(54007, {	-- Insurance Policy
							sourceQuests = { 54004 },	-- Test Case #1; Mech vs. Mekkatorque
							provider = { "n", 146073 },	-- Trade Prince Gallywix
							coord = { 54.6, 64.6, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(54008, {	-- Insurance Renewal
							sourceQuests = { 54007 },	-- Insurance Policy
							provider = { "n", 146073 },	-- Trade Prince Gallywix
							coord = { 54.6, 64.6, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Fizzle rescued
									provider = { "o", 315945 },	-- Prisoner Cage
									coord = { 56.1, 64.4, TIRAGARDE_SOUND },
								}),
								objective(2, {	-- 0/1 Puggi Blasthops rescued
									provider = { "o", 315946 },	-- Prisoner Cage
									coord = { 58.3, 60.8, TIRAGARDE_SOUND },
								}),
								objective(3, {	-- 0/1 Scowler Scampy rescued
									provider = { "o", 315947 },	-- Prisoner Cage
									coord = { 57.0, 62.9, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(54009, {	-- Killing on the Side
							sourceQuests = { 54007 },	-- Insurance Policy
							provider = { "n", 146073 },	-- Trade Prince Gallywix
							coord = { 54.6, 64.6, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/15 Alliance and Kul Tiran forces slain
									providers = {
										{ "n", 146142 },	-- Vigil Hill Marine
										{ "n", 146144 },	-- Gnomish Engineer
										{ "n", 146149 },	-- Gnomish Spider Tank
									},
									coords = {
										{ 57.0, 62.8, TIRAGARDE_SOUND },
										{ 56.0, 64.4, TIRAGARDE_SOUND },
										{ 58.2, 60.6, TIRAGARDE_SOUND },
									},
								}),
							},
						}),
						q(54022, {	-- Mekkatorque's Battle Plans
							sourceQuests = { 54007 },	-- Insurance Policy
							qs = 164987,	-- Alliance Battle Plans (QS!)
							maps = { TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Mekkatorque's Battle Plans
									providers = {
										{ "i", 164989 },	-- Mekkatorque's Battle Plans
										{ "o", 309916 },	-- Mekkatorque's Battle Plans
									},
									coord = { 59.1, 61.8, TIRAGARDE_SOUND },
								}),
								objective(2, {	-- 0/1 Alliance Battle Plans
									providers = {
										{ "i", 164987 },	-- Alliance Battle Plans
										{ "o", 228536 },	-- Prisoner Cage
									},
									coords = {
										{ 47.3, 13.0, FROSTFIRE_RIDGE },
										{ 40.0, 76.3, VOLDUN },
									},
									crs = {
										146142,	-- Vigil Hill Marine
										146144,	-- Gnomish Engineer
										146149,	-- Gnomish Spider Tank
									},
								}),
							},
						}),
						q(54028, {	-- Mech versus Airship
							sourceQuests = {
								54008,	-- Insurance Renewal
								54009,	-- Killing on the Side
								54022,	-- Mekkatorque's Battle Plans
							},
							provider = { "n", 146073 },	-- Trade Prince Gallywix
							coord = { 54.6, 64.6, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(4, {	-- 0/1 Confront Mekkatorque
									provider = { "n", 146589 },	-- High Tinker Mekkatorque <King of Gnomes>
									coord = { 67.8, 84.2, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(54094, {	-- A Goblin's Definition of Success
							sourceQuests = { 54028 },	-- Mech versus Airship
							provider = { "n", 146623 },	-- G.M.O.D
							coord = { 87.6, 53.5, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
					}),
					header(HEADERS.AchCriteria, 13466.03, {	-- Through the Front Door
						q(54121, {	-- Breaking Out Ashvane
							sourceQuests = { 54094 },	-- A Goblin's Definition of Success
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Speak with Dread-Admiral Tattersail to sail to Tiragarde Sound
									provider = { "n", 138679 },	-- Dread-Admiral Tattersail
								}),
							},
						}),
						q(54175, {	-- Face Your Enemy
							sourceQuests = { 54121 },	-- Breaking Out Ashvane
							provider = { "n", 147088 },	-- Arcanist Valtrois
							coord = { 82.9, 49.5, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							qi = 165702,	-- Shard of Vesara (PQI!)
							groups = {
								objective(1, {	-- 0/1 Drusilla Whiteblade sent
									provider = { "n", 148237 },	-- Drusilla Whiteblade
									coord = { 79.2, 49.6, TIRAGARDE_SOUND },
								}),
								objective(2, {	-- 0/1 Rosie Walker sent
									provider = { "n", 148239 },	-- Rosie Walker
									coord = { 80.4, 46.0, TIRAGARDE_SOUND },
								}),
								objective(3, {	-- 0/1 Ollie Oakman sent
									provider = { "n", 148248 },	-- Ollie Oakman
									coord = { 81.6, 48.4, TIRAGARDE_SOUND },
								}),
							},
						}),
						q(54176, {	-- Be More Uniform
							sourceQuests = { 54121 },	-- Breaking Out Ashvane
							provider = { "n", 147088 },	-- Arcanist Valtrois
							coord = { 82.9, 49.5, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/12 Proudmoore Equipment
									provider = { "i", 165698 },	-- Proudmoore Equipment
								}),
								objective(2, {	-- 0/1 Captain's Overcoat
									provider = { "i", 165697 },	-- Captain's Overcoat
									coord = { 79.0, 47.0, TIRAGARDE_SOUND },
									cr = 147044,	-- Captain Serafina
								}),
								i(166293),	-- Barely Used Bracers (QI!)
								i(166303),	-- Proper Hat (QI!)
								i(166296),	-- Scuffed Boot (QI!)
								i(166291),	-- Slightly Worn Hauberk (QI!)
								i(166302),	-- Well-Proportioned Pauldrons (QI!)
							},
						}),
						q(54177, {	-- A Brilliant Distraction
							sourceQuests = { 54121 },	-- Breaking Out Ashvane
							provider = { "n", 146931 },	-- Rexxar
							coord = { 83.0, 49.6, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/8 Volatile Azerite
									providers = {
										{ "i", 165690 },	-- Volatile Azerite
										{ "o", 311174 },	-- Volatile Azerite Weapons
									},
								}),
							},
						}),
						q(54178, {	-- Catching a Ride
							sourceQuests = {
								54175,	-- Face Your Enemy
								54176,	-- Be More Uniform
								54177,	-- A Brilliant Distraction
							},
							provider = { "n", 147088 },	-- Arcanist Valtrois
							coord = { 82.9, 49.5, TIRAGARDE_SOUND },
							races = HORDE_ONLY,
						}),
						q(54179, {	-- Through the Front Door
							sourceQuests = { 54178 },	-- Catching a Ride
							provider = { "n", 147135 },	-- Nathanos Blightcaller
							coord = { 88.2, 50.8, TIRAGARDE_SOUND },
							maps = {
								1349,	-- Tol Dagor (Scenario)
								1350,	-- Tol Dagor (Scenario)
								1351,	-- Tol Dagor (Scenario)
							},
							races = HORDE_ONLY,
							modID = 5,
							groups = {
								i(165734),	-- Master Key
								i(163426),	-- Honorbound Artificer's Guise (Cloth)
								i(163424),	-- Honorbound Artificer's Amice (Cloth)
								i(163280),	-- Honorbound Artificer's Robes (Cloth)
								i(163435),	-- Honorbound Outrider's Headpiece (Leather)
								i(163432),	-- Honorbound Outrider's Shoulderguards (Leather)
								i(163283),	-- Honorbound Outrider's Tunic (Leather)
								i(163446),	-- Honorbound Vanguard's Skullguard (Mail)
								i(163441),	-- Honorbound Vanguard's Shoulderguards (Mail)
								i(163282),	-- Honorbound Vanguard's Chainmail (Mail)
								i(163456),	-- Honorbound Centurion's Greathelm (Plate)
								i(163453),	-- Honorbound Centurion's Shoulderplates (Plate)
								i(163459),	-- Honorbound Centurion's Breastplate (Plate)
							},
						}),
					}),
					header(HEADERS.AchCriteria, 13466.04, {	-- Fly Out to Meet Them
						q(54139, {	-- War Is Here
							sourceQuests = { 54179 },	-- Through the Front Door
							provider = { "n", 135691 },	-- Nathanos Blightcaller
							coord = { 58.4, 62.6, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Speak with King Rastakhan
									provider = { "n", 145412 },	-- King Rastakhan
									coord = { 39.6, 68.6, HALL_OF_CHRONICLERS },
								}),
							},
						}),
						q(54140, {	-- Ride of the Zandalari
							sourceQuests = { 54139 },	-- War Is Here
							provider = { "n", 133050 },	-- Princess Talanji
							coord = { 41.1, 66.5, HALL_OF_CHRONICLERS },
							races = HORDE_ONLY,
							groups = {
								objective(2, {	-- 0/1 Speak with General Rakera to mobilize the army
									provider = { "n", 146812 },	-- General Rakera
									coord = { 53.0, 40.0, ZULDAZAR },
								}),
								objective(3, {	-- 0/1 Speak with Hexlord Raal to mobilize aerial forces
									provider = { "n", 146851 },	-- Hexlord Raal <Zanchuli Council>
									coord = { 52.8, 11.8, DAZARALOR },
								}),
							},
						}),
						q(54156, {	-- A Path of Blood
							sourceQuests = { 54140 },	-- Ride of the Zandalari
							provider = { "n", 147075 },	-- General Rakera
							coord = { 58.0, 21.3, ZULDAZAR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/15 Alliance forces slain
									providers = {
										{ "n", 147055 },	-- 7th Legion Marine
										{ "n", 147065 },	-- 7th Legion Rifleman
									},
									coords = {
										{ 58.0, 21.0, ZULDAZAR },
										{ 58.6, 19.8, ZULDAZAR },
									},
								}),
							},
						}),
						q(54157, {	-- No One Left Behind
							sourceQuests = { 54140 },	-- Ride of the Zandalari
							provider = { "n", 146921 },	-- Princess Talanji
							coord = { 58.0, 21.3, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(54207, {	-- Retaking the Outpost
							sourceQuests = {
								54156,	-- A Path of Blood
								54157,	-- No One Left Behind
							},
							provider = { "n", 147075 },	-- General Rakera
							coord = { 58.0, 21.3, ZULDAZAR },
							races = HORDE_ONLY,
						}),
						q(54208, {	-- Minesweeper
							sourceQuests = { 54207 },	-- Retaking the Outpost
							provider = { "n", 147145 },	-- Nathanos Blightcaller
							coord = { 50.2, 78.4, NAZMIR },
							classes = { ROGUE },
							races = HORDE_ONLY,
						}),
						q(54211, {	-- Putting the Gob in Gob Squad
							sourceQuests = { 54207 },	-- Retaking the Outpost
							provider = { "n", 147155 },	-- Patch
							coord = { 50.3, 78.4, NAZMIR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Ticker found
									provider = { "n", 147172 },	-- Ticker <Gob Squad>
									coord = { 49.4, 79.6, NAZMIR },
								}),
								objective(2, {	-- 0/1 Newt found
									provider = { "n", 147197 },	-- Newt <Gob Squad>
									coord = { 48.2, 79.0, NAZMIR },
								}),
								objective(3, {	-- 0/1 Grit found
									provider = { "n", 147198 },	-- Grit <Gob Squad>
									coord = { 47.2, 77.6, NAZMIR },
								}),
								objective(4, {	-- 0/1 Volt found
									provider = { "n", 147196 },	-- Volt <Gob Squad>
									coord = { 47.8, 76.8, NAZMIR },
								}),
							},
						}),
						q(54212, {	-- Re-rebuilding the A.F.M.O.D.
							sourceQuests = { 54207 },	-- Retaking the Outpost
							provider = { "n", 147155 },	-- Patch
							coord = { 50.3, 78.4, NAZMIR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/10 A.F.M.O.D. Part
									provider = { "i", 165710 },	-- A.F.M.O.D. Part
									crs = {
										147169,	-- Gilnean Ambusher
										147170,	-- Night Elf Sentinel
									},
								}),
							},
						}),
						q(54213, {	-- It's Alive!
							sourceQuests = {
								54211,	-- Putting the Gob in Gob Squad
								54212,	-- Re-rebuilding the A.F.M.O.D.
							},
							provider = { "n", 147155 },	-- Patch
							coord = { 50.3, 78.4, NAZMIR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Speak with Talanji to power up the A.F.M.O.D.
									provider = { "n", 146921 },	-- Princess Talanji
									coord = { 58.0, 21.2, ZULDAZAR },
								}),
							},
						}),
						q(54224, {	-- The Battle of Zul'jan Ruins
							sourceQuests = { 54213 },	-- It's Alive!
							provider = { "n", 146921 },	-- Princess Talanji
							coord = { 50.4, 78.5, NAZMIR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/60 Fallen Outpost defenders slain
									provider = { "n", 147275 },	-- Gilnean Ambusher
									coord = { 47.6, 78.8, NAZMIR },
								}),
								objective(2, {	-- 0/80 Zul'jan ruins defenders slain
									providers = {
										{ "n", 147274 },	-- Night Elf Sentinel
										{ "n", 148808 },	-- Night Elf Sentinel
									},
									coords = {
										{ 31.2, 29.4, NAZMIR },
										{ 41.6, 78.6, NAZMIR },
									},
								}),
							},
						}),
						q(54244, {	-- We Have Them Cornered
							sourceQuests = { 54224 },	-- The Battle of Zul'jan Ruins
							provider = { "n", 146921 },	-- Princess Talanji
							coord = { 39.3, 78.2, NAZMIR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Ride to Zalamar on Riding Raptor
									provider = { "n", 147318 },	-- Riding Raptor
									coord = { 39.2, 78.0, NAZMIR },
								}),
							},
						}),
						q(54249, {	-- Zandalari Justice
							sourceQuests = { 54244 },	-- We Have Them Cornered
							provider = { "n", 146921 },	-- Princess Talanji
							coord = { 30.9, 51.9, NAZMIR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/15 Alliance forces slain
									providers = {
										{ "n", 147354 },	-- Void Elf Mage
										{ "n", 147355 },	-- Dark Iron Shaman
										{ "n", 147360 },	-- Dark Iron Bruiser
										{ "n", 147600 },	-- Void Elf Mage
									},
									coords = {
										{ 30.6, 46.4, NAZMIR },
										{ 30.8, 48.4, NAZMIR },
										{ 32.8, 47.4, NAZMIR },
										{ 30.6, 49.6, NAZMIR },
									},
								}),
							},
						}),
						q(54269, {	-- None Shall Escape
							sourceQuests = { 54244 },	-- We Have Them Cornered
							provider = { "n", 147075 },	-- General Rakera
							coord = { 30.8, 51.8, NAZMIR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/4 Mole machine destroyed
									provider = { "o", 308105 },	-- Dark Iron Mole Machine
									coord = { 30.8, 48.6, NAZMIR },
								}),
							},
						}),
						q(54270, {	-- Breaking Mirrors
							sourceQuests = { 54244 },	-- We Have Them Cornered
							provider = { "n", 147075 },	-- General Rakera
							coord = { 30.8, 51.8, NAZMIR },
							races = HORDE_ONLY,
						}),
						q(54271, {	-- Telaamon's Purge
							sourceQuests = {
								54249,	-- Zandalari Justice
								54269,	-- None Shall Escape
								54270,	-- Breaking Mirrors
							},
							provider = { "n", 147233 },	-- Rokhan
							coord = { 31.2, 46.8, NAZMIR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Blademaster Telaamon slain
									provider = { "n", 147646 },	-- Blademaster Telaamon
									coord = { 29.2, 46.4, NAZMIR },
								}),
							},
						}),
						q(54275, {	-- Parting Mists
							sourceQuests = { 54271 },	-- Telaamon's Purge
							provider = { "n", 147233 },	-- Rokhan
							coord = { 31.2, 46.8, NAZMIR },
							races = HORDE_ONLY,
							groups = {
								objective(3, {	-- 0/1 Ask Talanji to nullify the Abyssal Scepter
									provider = { "n", 148888 },	-- Abyssal Scepter
								}),
							},
						}),
						q(54280, {	-- Fly Out to Meet Them
							sourceQuests = { 54271 },	-- Telaamon's Purge
							provider = { "n", 147075 },	-- General Rakera
							coord = { 31.4, 32.0, NAZMIR },
							races = HORDE_ONLY,
							groups = {
								objective(1, {	-- 0/1 Ride back to Zuldazar with Hexlord Raal
									provider = { "n", 147707 },	-- Hexlord Raal <Zanchuli Council>
									coord = { 31.4, 32.0, NAZMIR },
								}),
							},
						}),
					}),
					q(54282, {	-- Battle of Dazar'alor
						sourceQuests = { 54280 },	-- Fly Out to Meet Them
						provider = { "n", 146921 },	-- Princess Talanji
						coord = { 37.0, 5.2, DAZARALOR },
						races = HORDE_ONLY,
					}),
					q(54164, {	-- The King's Death
						sourceQuests = { 54280 },	-- Fly Out to Meet Them
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.6, ZULDAZAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Pay respects to King Rastakhan
								provider = { "n", 147012 },	-- King Rastakhan
								coord = { 49.8, 38.8, DAZARALOR },
							}),
						},
					}),
					q(54165, {	-- The Return of Derek Proudmoore
						sourceQuests = { 54164 },	-- The King's Death
						provider = { "n", 145411 },	-- Lady Sylvanas Windrunner
						coord = { 49.8, 38.8, DAZARALOR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Observe Lady Sylvanas Windrunner and Princess Talanji
								provider = { "n", 145411 },	-- Lady Sylvanas Windrunner <Warchief>
								coord = { 49.8, 38.8, DAZARALOR },
							}),
							objective(2, {	-- 0/1 Speak with Lady Sylvanas Windrunner at the Banshee's Wail
								provider = { "n", 147048 },	-- Lady Sylvanas Windrunner <Warchief>
								coord = { 58.4, 62.4, ZULDAZAR },
							}),
						},
					}),
					-- The Message to the Lord Admiral (Returning Derek Proudmoore to Jaina)
					q(55124, {	-- Righting Wrongs
						sourceQuests = {
							54165,	-- The Return of Derek Proudmoore
							54109,	-- Queen's Favor
							-- #if before 8.2.5
							54282,	-- Battle of Dazar'alor
							-- #endif
						},
						altQuests = { 54961 },	-- Righting Wrongs (Sylvanas Version)
						provider = { "n", 150433 },	-- Bluffwatcher Proudscar
						coord = { 49.8, 95.9, DAZARALOR },
						races = HORDE_ONLY,
					}),
					q(54961, {	-- Righting Wrongs (Sylvanas Version)
						sourceQuests = {
							54165,	-- The Return of Derek Proudmoore
							54754,	-- For the Queen
							-- #if before 8.2.5
							54282,	-- Battle of Dazar'alor
							-- #endif
						},
						altQuests = { 55124 },	-- Righting Wrongs
						provider = { "n", 150433 },	-- Bluffwatcher Proudscar
						coord = { 49.8, 95.9, DAZARALOR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Report to Nathanos Blightcaller
								provider = { "n", 135691 },	-- Nathanos Blightcaller <Champion of the Banshee Queen>
								coord = { 58.4, 62.6, ZULDAZAR },
							}),
						},
					}),
					q(54958, {	-- Ships in the Night
						sourceQuests = {
							55124,	-- Righting Wrongs
							54961,	-- Righting Wrongs (Sylvanas Version)
						},
						provider = { "n", 150309 },	-- Baine Bloodhoof
						coord = { 87.3, 49.6, TIRAGARDE_SOUND },
						races = HORDE_ONLY,
					}),
					q(54959, {	-- Under Lock and Keys
						sourceQuests = { 54958 },	-- Ships in the Night
						provider = { "n", 149842 },	-- Baine Bloodhoof
						coord = { 85.8, 45.8, TIRAGARDE_SOUND },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Captain's Key
								provider = { "i", 167074 },	-- Captain's Key
								coord = { 86.6, 45.4, TIRAGARDE_SOUND },
								cr = 149976,	-- Captain Lightpast
							}),
							objective(2, {	-- 0/1 Apothecary's Key
								provider = { "i", 167073 },	-- Apothecary's Key
								coord = { 86.6, 45.4, TIRAGARDE_SOUND },
								cr = 149976,	-- Captain Lightpast
							}),
							objective(3, {	-- 0/1 Navigator's Key
								providers = {
									{ "i", 167072 },	-- Navigator's Key
									{ "o", 322064 },	-- Navigator's Keyring
								},
								coord = { 86.7, 45.2, TIRAGARDE_SOUND },
							}),
						},
					}),
					q(54997, {	-- Dead in the Water
						sourceQuests = { 54958 },	-- Ships in the Night
						provider = { "n", 149842 },	-- Baine Bloodhoof
						coord = { 85.8, 45.8, TIRAGARDE_SOUND },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Swift Vengeance crew defeated
								providers = {
									{ "n", 149963 },	-- Dark Ranger
									{ "n", 149976 },	-- Captain Lightpast
									{ "n", 150455 },	-- Navigator Zem
									{ "n", 149964 },	-- Swift Vengeance Crewman
									{ "n", 150454 },	-- Apothecary Burch
									{ "n", 152091 },	-- Swift Vengeance Crewman
								},
							}),
						},
					}),
					q(54960, {	-- A Bitter Reunion
						sourceQuests = {
							54959,	-- Under Lock and Keys
							54997,	-- Dead in the Water
						},
						provider = { "n", 149842 },	-- Baine Bloodhoof
						coord = { 85.8, 45.8, TIRAGARDE_SOUND },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Thomas Zelling
								provider = { "n", 150311 },	-- Thomas Zelling
								coord = { 76.4, 42.8, DUSTWALLOW_MARSH },
							}),
						},
					}),
					q(54999, {	-- Under False Colors
						sourceQuests = { 54960 },	-- A Bitter Reunion
						altQuests = { 55034 },	-- Under False Colors
						provider = { "n", 150311 },	-- Thomas Zelling
						coord = { 76.3, 42.7, DUSTWALLOW_MARSH },
						races = HORDE_ONLY,
						groups = {
							i(167228),	-- Charm of Returning (QI!)
						},
					}),
					q(55034, {	-- Under False Colors (Sylvanas Version)
						sourceQuests = {
							54960,	-- A Bitter Reunion
							54961,	-- Righting Wrongs (Sylvanas Version)
						},
						altQuests = { 54999 },	-- Under False Colors
						provider = { "n", 150311 },	-- Thomas Zelling
						coord = { 76.3, 42.7, DUSTWALLOW_MARSH },
						races = HORDE_ONLY,
						groups = {
							i(167228),	-- Charm of Returning (QI!)
						},
					}),
					-- The Warfang Event (Baine's imprisoning)
					q(55047, {	-- Securing Warfang Hold
						sourceQuests = { 54999 },	-- Under False Colors
						altQuests = { 55052 },	-- Securing Warfang Hold
						provider = { "n", 146013 },	-- Dark Ranger Alina
						coord = { 58.4, 62.7, ZULDAZAR },
						races = HORDE_ONLY,
					}),
					q(55052, {	-- Securing Warfang Hold (Sylvanas Version)
						sourceQuests = { 55034 },	-- Under False Colors (Sylvanas Version)
						altQuests = { 55047 },	-- Securing Warfang Hold
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.7, ZULDAZAR },
						races = HORDE_ONLY,
					}),
					q(55048, {	-- Spy Games
						sourceQuests = {
							55047,	-- Securing Warfang Hold
							55052,	-- Securing Warfang Hold (Sylvanas Version)
						},
						provider = { "n", 150690 },	-- Boss Mida
						coord = { 51.0, 32.9, STORMSONG_VALLEY },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 SI:7 spy slain
								providers = {
									{ "n", 150578 },	-- SI:7 Operative
									{ "n", 150579 },	-- SI:7 Technician
								},
								coords = {
									{ 47.2, 35.2, STORMSONG_VALLEY },
									{ 48.4, 34.6, STORMSONG_VALLEY },
								},
							}),
							i(167078),	-- Electronic Mayhem Projector (QI!)
						},
					}),
					q(55049, {	-- Communication Breakdown
						sourceQuests = {
							55047,	-- Securing Warfang Hold
							55052,	-- Securing Warfang Hold (Sylvanas Version)
						},
						provider = { "n", 150690 },	-- Boss Mida
						coord = { 51.0, 32.9, STORMSONG_VALLEY },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/3 SI:7 Listening Device destroyed
								providers = {
									{ "o", 322090 },	-- SI:7 Listening Device
									{ "o", 322355 },	-- SI:7 Listening Device
									{ "o", 322356 },	-- SI:7 Listening Device
								},
								coords = {
									{ 52.2, 36.2, STORMSONG_VALLEY },
									{ 48.6, 34.7, STORMSONG_VALLEY },
									{ 52.2, 31.9, STORMSONG_VALLEY },
								},
							}),
						},
					}),
					q(55050, {	-- Tickets, Please?
						sourceQuests = {
							55047,	-- Securing Warfang Hold
							55052,	-- Securing Warfang Hold (Sylvanas Version)
						},
						provider = { "n", 150691 },	-- Kazit
						coord = { 51.0, 32.8, STORMSONG_VALLEY },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/5 Ticketless spectator ejected
								provider = { "n", 150592 },	-- Visiting Spectator
								coord = { 50.8, 32.6, STORMSONG_VALLEY },
							}),
						},
					}),
					q(55051, {	-- A Display of Power
						sourceQuests = {
							55048,	-- Spy Games
							55049,	-- Communication Breakdown
							55050,	-- Tickets, Please?
						},
						provider = { "n", 150690 },	-- Boss Mida
						coord = { 51.0, 32.9, STORMSONG_VALLEY },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak to Nathanos Blightcaller
								provider = { "n", 150669 },	-- Nathanos Blightcaller <Champion of the Banshee Queen>
								coord = { 50.6, 32.6, STORMSONG_VALLEY },
							}),
						},
					}),
				})),
				n(QUESTS, withShared({ timeline = { ADDED_8_2_0 } }, {
					q(55778, {	-- Visions of Danger
						sourceQuest = 55051,	-- A Display of Power
						provider = { "n", 151848 },	-- Lor'themar Theron
						coord = { 48.5, 62.1, NAZJATAR },
						races = HORDE_ONLY,
					}),
					q(55781, {	-- Old Allies
						sourceQuest = 55778,	-- Visions of Danger
						altQuests = { 55780 },	-- Old Allies
						provider = { "n", 151848 },	-- Lor'themar Theron
						coord = { 48.5, 62.1, NAZJATAR },
						races = HORDE_ONLY,
					}),
					q(55780, {	-- Old Allies (Sylvanas Version)
						sourceQuests = {
							55778,	-- Visions of Danger
							55052,	-- Securing Warfang Hold (Sylvanas Version)
						},
						altQuests = { 55781 },	-- Old Allies
						provider = { "n", 151848 },	-- Lor'themar Theron
						coord = { 48.5, 62.1, NAZJATAR },
						races = HORDE_ONLY,
					}),
					q(55779, {	-- Stay of Execution
						sourceQuest = 55781,	-- Old Allies
						altQuests = { 55782 },	-- Stay of Execution
						provider = { "n", 152977 },	-- Thrall
						coord = { 56.1, 68.0, 86 },
						maps = { ORGRIMMAR, 1479 },	-- Baine Rescue (Scenario)
						races = HORDE_ONLY,
					}),
					q(55782, {	-- Stay of Execution (Sylvanas Version)
						sourceQuest = 55780,	-- Old Allies (Sylvanas Version)
						altQuests = { 55779 },	-- Stay of Execution
						provider = { "n", 152977 },	-- Thrall
						coord = { 56.1, 68.0, 86 },
						maps = { ORGRIMMAR, 1479 },	-- Baine Rescue (Scenario)
						races = HORDE_ONLY,
					}),
				})),
				n(QUESTS, withShared({ timeline = { ADDED_8_2_5 } }, {
					q(56496, {	-- The Eve of Battle
						sourceQuests = {
							55779,	-- Stay of Execution
							55782,	-- Stay of Execution (Sylvanas Version)
						},
						provider = { "n", 155789 },	-- Lor'themar Theron
						coord = { 50.2, 96.0, DAZARALOR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Listen to Lor'themar
								provider = { "n", 155789 },	-- Lor'themar Theron <Regent Lord of Quel'Thalas>
								coord = { 50.0, 96.0, DAZARALOR },
							}),
							objective(2, {	-- 0/1 Ask Thalyssra for a teleport
								provider = { "n", 156119 },	-- First Arcanist Thalyssra
								coord = { 50.2, 95.8, DAZARALOR },
							}),
						},
					}),
					q(57088, {	-- This Ain't Mine
						sourceQuests = { 56496 },	-- The Eve of Battle
						provider = { "n", 155786 },	-- Varok Saurfang
						coord = { 54.1, 42.4, DUROTAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Mine-Bot 5000 controlled
								provider = { "n", 155367 },	-- Mine-Bot 5000
							}),
							objective(2, {	-- 0/7 Boulders destroyed
								provider = { "o", 330182 },	-- Boulder
							}),
							objective(3, {	-- 0/9 Land Mines detonated
								provider = { "n", 155546 },	-- Land Mine
							}),
							objective(4, {	-- 0/1 Self Destruct to destroy the Impassable Boulders
								provider = { "n", 157841 },	-- Impassable Boulders
							}),
							objective(5, {	-- 0/1 Ride the wyvern to the front line
								provider = { "n", 156366 },	-- Armored Wyvern
								coord = { 52.0, 40.0, DUROTAR },
							}),
							objective(6, {	-- 0/1 Speak with Varok Saurfang
								provider = { "n", 155786 },	-- Varok Saurfang
								coord = { 54.0, 42.4, DUROTAR },
							}),
						},
					}),
					q(57090, {	-- Saving the Siege
						sourceQuests = { 57088 },	-- This Ain't Mine
						provider = { "n", 155786 },	-- Varok Saurfang
						coord = { 41.7, 55.7, 1535 },
						races = HORDE_ONLY,
					}),
					q(57091, {	-- Already Among Us
						sourceQuests = { 57088 },	-- This Ain't Mine
						provider = { "n", 155786 },	-- Varok Saurfang
						coord = { 41.7, 55.7, 1535 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Loyalist combatants slain
								providers = {
									{ "n", 156125 },	-- Loyalist Assassin
									{ "n", 156126 },	-- Suspicious Technician
								},
								coords = {
									{ 32.2, 67.0, DUROTAR },
									{ 29.2, 58.2, DUROTAR },
								},
							}),
						},
					}),
					q(57092, {	-- Strategic Deployment
						sourceQuests = { 57088 },	-- This Ain't Mine
						provider = { "n", 155786 },	-- Varok Saurfang
						coord = { 41.7, 55.7, 1535 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with First Arcanist Thalyssra
								provider = { "n", 156119 },	-- First Arcanist Thalyssra
								coord = { 50.2, 95.8, DAZARALOR },
							}),
							objective(2, {	-- 0/1 Speak with Mayla Highmountain
								provider = { "n", 156120 },	-- Mayla Highmountain <High Chieftain>
								coord = { 76.2, 29.4, THUNDER_BLUFF },
							}),
							objective(3, {	-- 0/1 Speak with Lor'themar
								provider = { "n", 155789 },	-- Lor'themar Theron <Regent Lord of Quel'Thalas>
								coord = { 50.0, 96.0, DAZARALOR },
							}),
						},
					}),
					q(57093, {	-- Before the Gates of Orgrimmar
						sourceQuests = {
							57090,	-- Saving the Siege
							57091,	-- Already Among Us
							57092,	-- Strategic Deployment
						},
						provider = { "n", 155786 },	-- Varok Saurfang
						coord = { 41.7, 55.7, 1535 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Saurfang to begin the battle
								provider = { "n", 155786 },	-- Varok Saurfang
								coord = { 54.0, 42.4, DUROTAR },
							}),
						},
					}),
					q(57094, {	-- The Price of Victory
						sourceQuests = { 57093 },	-- Before the Gates of Orgrimmar
						provider = { "n", 155789 },	-- Lor'themar Theron
						coord = { 36.1, 64.1, 1535 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Baine Bloodhoof
								provider = { "n", 156181 },	-- Baine Bloodhoof <High Chieftain>
								coord = { 76.2, 29.4, THUNDER_BLUFF },
							}),
						},
					}),
					q(57095, {	-- Old Soldier
						sourceQuests = { 57094 },	-- The Price of Victory
						altQuests = { 57152 },	-- Most Loyal (Sylvanas Version)
						provider = { "n", 155789 },	-- Lor'themar Theron
						coord = { 34.9, 60.1, 1535 },	-- Durotar (Scenario)
						maps = {
							1534,	-- Orgrimmar (Scenario)
						},
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Lor'themar to begin honoring Saurfang
								provider = { "n", 156180 },	-- Varok Saurfang
								coord = { 50.2, 76.6, ORGRIMMAR },
							}),
						},
					}),
					-- TODO: Sylvanas Loyalist questline reported by Niixten in #errors, all needs to be completed - apparently there are various quests you can get based on choices you make along the way
					-- all needs to be altQuested to the 'choice' quest since only one version of the campaign questline can be completed per character. not sure if 'queen's favor' is the best quest to set as altQuests or if it should be an earlier one (i haven't done the campaign in a while)
					q(56495, {	-- They Move Against Us
						sourceQuests = { 55782 },	-- Stay of Execution
						altQuests = { 54109 },	-- Queen's Favor
						provider = { "n", 135691 },	-- Nathanos Blightcaller
						coord = { 58.4, 62.7, ZULDAZAR },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Sylvanas in Orgrimmar
								provider = { "n", 156423 },	-- Lady Sylvanas Windrunner <Warchief>
								coord = { 48.6, 71.0, ORGRIMMAR },
							}),
							objective(3, {	-- 0/1 Listen to Lenara's Report
								provider = { "n", 156425 },	-- Dark Ranger Lenara
								coord = { 18.6, 58.4, GHOSTLANDS },
							}),
						},
					}),
					q(56833, {	-- Leaders of the Horde
						description = CHOOSING_TO_ESCAPE_WITH_EITRIGG_CONTINUES_WITH_NOT_DESCRIPTION,
						sourceQuests = { 56495 },	-- They Move Against Us
						altQuests = { 54109 },	-- Queen's Favor
						provider = { "n", 156423 },	-- Lady Sylvanas Windrunner
						coord = { 48.5, 70.8, 1534 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Overlord Geya'rah
								provider = { "n", 156123 },	-- Overlord Geya'rah
								coord = { 51.0, 82.8, ORGRIMMAR },
							}),
							objective(2, {	-- 0/1 Speak with Gallywix
								provider = { "n", 156122 },	-- Trade Prince Gallywix
								coord = { 36.8, 77.8, ORGRIMMAR },
							}),
							objective(3, {	-- 0/1 Speak with Eitrigg
								provider = { "n", 156124 },	-- Eitrigg
								coord = { 74.0, 46.0, ORGRIMMAR },
							}),
						},
					}),
					q(57130, {	-- Traitors in Our Midst
						sourceQuests = { 56833 },	-- Leaders of the Horde
						altQuests = { 54109 },	-- Queen's Favor
						provider = { "n", 156124 },	-- Eitrigg
						coord = { 74.1, 46.1, 1534 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Eitrigg
								provider = { "n", 156124 },	-- Eitrigg
								coord = { 74.0, 46.0, ORGRIMMAR },
							}),
							objective(4, {	-- 0/1 Drag the traitor before Nathanos
								provider = { "n", 156440 },	-- Nathanos Blightcaller <Champion of the Banshee Queen>
								coord = { 18.8, 58.4, GHOSTLANDS },
							}),
						},
					}),
					q(57148, {	-- Siegebreakers
						sourceQuests = { 57130 },	-- Traitors in Our Midst
						altQuests = { 54109 },	-- Queen's Favor
						provider = { "n", 156440 },	-- Nathanos Blightcaller
						coord = { 50.4, 76.1, 1534 },
						races = HORDE_ONLY,
						qi = 171365,	-- Put on disguise (PQI!)
						groups = {
							objective(1, {	-- 0/8 Bombs set
								provider = { "o", 334115 },	-- Explosive Crate
							}),
						},
					}),
					q(57149, {	-- Propaganda Takedown
						sourceQuests = { 57130 },	-- Traitors in Our Midst
						altQuests = { 54109 },	-- Queen's Favor
						provider = { "n", 156440 },	-- Nathanos Blightcaller
						coord = { 50.4, 76.1, 1534 },
						races = HORDE_ONLY,
					}),
					q(57150, {	-- Militia
						sourceQuests = { 57130 },	-- Traitors in Our Midst
						altQuests = { 54109 },	-- Queen's Favor
						provider = { "n", 156440 },	-- Nathanos Blightcaller
						coord = { 50.4, 76.1, 1534 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/30 Citizens Rallied
								provider = { "n", 156508 },	-- Orgrimmar Citizen
								coord = { 52.0, 74.0, ORGRIMMAR },
							}),
						},
					}),
					q(57151, {	-- A Line in the Sand
						sourceQuests = {
							57148,	-- Siegebreakers
							57149,	-- Propaganda Takedown
							57150,	-- Militia
						},
						altQuests = { 54109 },	-- Queen's Favor
						provider = { "n", 156440 },	-- Nathanos Blightcaller
						coord = { 50.1, 91.3, 1534 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Nathanos
								provider = { "n", 156440 },	-- Nathanos Blightcaller <Champion of the Banshee Queen>
								coord = { 18.8, 58.4, GHOSTLANDS },
							}),
						},
					}),
					q(57152, {	-- Most Loyal
						sourceQuests = { 57151 },	-- A Line in the Sand
						altQuests = { 54109 },	-- Queen's Favor
						provider = { "n", 156425 },	-- Dark Ranger Lenara
						coord = { 50.0, 91.3, 1534 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Sylvanas Windrunner
								provider = { "n", 156507 },	-- Lady Sylvanas Windrunner
								coord = { 18.8, 58.4, GHOSTLANDS },
							}),
							objective(2, {	-- 0/1 Use Cracked Hearthstone to reach Tranquillien
								provider = { "i", 172203 },	-- Cracked Hearthstone
							}),
						},
					}),
					q(57147, {	-- Not My Warchief
						description = HAVE_TO_BE_SYLVANAS_LOYALIST_THAT_ESCAPES_WITH_DESCRIPTION,
						sourceQuests = { 57152 },	-- Most Loyal
						altQuests = { 54109 },	-- Queen's Favor
						provider = { "n", 156124 },	-- Eitrigg
						coord = { 74.0,  46.0, 1534 },
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Eitrigg
								provider = { "n", 156124 },	-- Eitrigg
								coord = { 74.0, 46.0, ORGRIMMAR },
							}),
							objective(3, {	-- 0/1 Deathguard Razza slain
								provider = { "n", 156847 },	-- Deathguard Razza
								coord = { 49.2, 59.0, ORGRIMMAR },
							}),
						},
					}),
					-- TODO: this ID is wrong...
					--[[
					q(57152, {	-- Most Loyal (Sylvanas Version)
						sourceQuests = {
							57094,	-- The Price of Victory
							55782,	-- Stay of Execution (Sylvanas Version)
						},
						altQuests = { 57095 },	-- Old Soldier
						-- provider = { "n", 155789 },	-- Lor'themar Theron
						-- coord = { 34.9, 60.1, 1535 },
						maps = {
							1534,	-- Orgrimmar (Scenario)
							1535,	-- Durotar (Scenario)
						},
						races = HORDE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Sylvanas Windrunner
								provider = { "n", 156507 },	-- Lady Sylvanas Windrunner
								coord = { 18.8, 58.4, GHOSTLANDS },
							}),
							objective(2, {	-- 0/1 Use Cracked Hearthstone to reach Tranquillien
								provider = { "i", 172203 },	-- Cracked Hearthstone
							}),
						},
					}),
					]]--
				})),
			},
		}),
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	n(WAR_EFFORT, {
		n(WAR_CAMPAIGN_HORDE, {
			-- q(54316),	-- 7500/12000 Honored with Honorbound. unlock for storyline quests
			-- q(54319),	-- triggered when reaching Revered with Honorbound. unlock for storyline quests
			q(55029),	-- tracking quest in Sylvanas Loyalist questline
			q(55620),	-- tracking quest in Sylvanas Loyalist questline
			q(53123),	-- triggered when turning in #53121, "Siege of Boralus," while on Horde War Campaign
			q(52193),	-- triggered when turning in #52186, "The Bulk of the Guard," while on Horde War Campaign
			q(58417),	-- triggered when starting the mission "Casting the Bait" while on "Under False Colors" during the Horde War Campaign
			q(55135),	-- triggered after finishing the mission "Casting the Bait" during the Horde War Campaign
			q(51695),	-- Horde WarCampaign - "Reclaiming What's Ours" (ID 51696) using the horn to reclaim the Foothold
		}),
	}),
}));
