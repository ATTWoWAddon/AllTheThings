-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local CONQUER_ONE_FOOTHOLD_THEN_RELOG_WHILE_IN_ZANDALAR_DESCRIPTION = createLocalizationString({
	readable = "Conquer one foothold, then relog while in Zandalar.",
	constant = "CONQUER_ONE_FOOTHOLD_THEN_RELOG_WHILE_IN_ZANDALAR_DESCRIPTION",
	export = true,
	text = {
		en = "Conquer one foothold, then relog while in Zandalar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "征服一个据点，然后在赞达拉境内重新登录。",
		-- TODO: tw = "",
	},
});
local TO_GET_THIS_QUEST_AND_CONTINUE_THE_CAMPAIGN_DESCRIPTION = createLocalizationString({
	readable = "To get this quest and continue the campaign, you must complete one foothold of your cho...",
	constant = "TO_GET_THIS_QUEST_AND_CONTINUE_THE_CAMPAIGN_DESCRIPTION",
	export = true,
	text = {
		en = "To get this quest and continue the campaign, you must complete one foothold of your choice.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要获得此任务并继续战役，你必须完成任意一个据点。",
		-- TODO: tw = "",
	},
});
local AUTOMATICALLY_STARTS_WHEN_YOU_FINISH_YOUR_SECOND_FOOTHOLD_DESCRIPTION = createLocalizationString({
	readable = "Automatically starts when you finish your second Foothold in Zandalar.",
	constant = "AUTOMATICALLY_STARTS_WHEN_YOU_FINISH_YOUR_SECOND_FOOTHOLD_DESCRIPTION",
	export = true,
	text = {
		en = "Automatically starts when you finish your second Foothold in Zandalar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成你在赞达拉的第二个据点后自动开始。",
		-- TODO: tw = "",
	},
});
local TO_GET_THIS_QUEST_AND_CONTINUE_THE_CAMPAIGN_D6F50_DESCRIPTION = createLocalizationString({
	readable = "To get this quest and continue the campaign, you must complete two footholds of your ch...",
	constant = "TO_GET_THIS_QUEST_AND_CONTINUE_THE_CAMPAIGN_D6F50_DESCRIPTION",
	export = true,
	text = {
		en = "To get this quest and continue the campaign, you must complete two footholds of your choice.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "要获得此任务并继续战役，你必须完成任意两个据点。",
		-- TODO: tw = "",
	},
});
local RELOG_OUTSIDE_OF_BORALUS_IF_THIS_DOESNT_APPEAR_DESCRIPTION = createLocalizationString({
	readable = "Relog (outside of Boralus) if this doesn't appear upon hitting the reputation requirement",
	constant = "RELOG_OUTSIDE_OF_BORALUS_IF_THIS_DOESNT_APPEAR_DESCRIPTION",
	export = true,
	text = {
		en = "Relog (outside of Boralus) if this doesn't appear upon hitting the reputation requirement",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "达到声望要求后若此任务未出现，请重新登录（在博拉勒斯城外）。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.BFA, {
	n(WAR_EFFORT, {
		n(WAR_CAMPAIGN_ALLIANCE, {
			races = ALLIANCE_ONLY,
			groups = {
				n(ACHIEVEMENTS, {
					ach(12510, {	-- Ready for War
						races = ALLIANCE_ONLY,
						maps = { BORALUS },
						lvl = 110,
						groups = {
							crit(40201, {	-- Nazmir Foothold
								sourceQuests = { 51967 },	-- Return to Boralus (Nazmir)
							}),
							crit(40202, {	-- Vol'dun Foothold
								sourceQuests = { 51969 },	-- Return to Boralus (Vol'dun)
							}),
							crit(40203, {	-- Zuldazar Foothold
								sourceQuests = { 51968 },	-- Return to Boralus (Zuldazar)
							}),
							crit(40573, {	-- Blood on the Sand
								sourceQuests = { 52146 },	-- Blood on the Sand
							}),
							crit(40574, {	-- Chasing Darkness
								sourceQuests = { 52219 },	-- Target: Blood Prince Dreven
							}),
							crit(40583, {	-- A Golden Opportunity
								sourceQuests = { 52261 },	-- Gallywix Got Away
							}),
							crit(40869, {	-- Blood in the Water
								sourceQuests = { 52496 },	-- A Clean Escape
							}),
							crit(40870, {	-- The Strike on Zuldazar
								sourceQuests = { 52790 },	-- The Strike on Zuldazar
							}),
						},
					}),
					ach(13384, {	-- Kul Tirans Don't Look at Explosions
						sourceQuests = { 54703 },	-- Express Delivery
						races = ALLIANCE_ONLY,
						timeline = { ADDED_8_1_0 },
					}),
					ach(13467, {	-- Tides of Vengeance
						races = ALLIANCE_ONLY,
						timeline = { ADDED_8_1_5 },
						groups = {
							crit(44260, {	-- War Marches On
								sourceQuests = { 53887 },	-- War Marches On
							}),
							crit(44261, {	-- The Sleeper Agent
								sourceQuests = { 54206 },	-- The Sleeper Agent
							}),
							crit(44262, {	-- Mischief Managed
								sourceQuests = { 54510 },	-- Mischief Managed
							}),
							crit(44263, {	-- He Who Walks in the Light
								sourceQuests = { 54459 },	-- He Who Walks in the Light
							}),
						},
					}),
					a(ach(13925, {	-- The Fourth War
						-- not nesting 'ready for war' and 'tides of vengeance' achievements inside, because when you try to utilize the sourceQuests on 'the fourth war' it does not display properly.
						sourceQuests = { 57002 },	-- Old Soldier
						sym = {{"meta_achievement",
							12510,	-- Ready for War
							13467,	-- Tides of Vengeance
						}},
						timeline = { ADDED_8_2_5 },
						groups = {
							title(412),	-- Veteran of the Fourth War
						},
					})),
				}),
				n(REWARDS, {
					description = [[~L.YOULL_BE_OFFERED_THESE_REWARDS_AT_THE_END_DESCRIPTION]],
					modID = 25,
					groups = {
						-- 163 = azerite; 175 = azewrong
						-- Cloth
						i(163654),	-- 7th Legionnaire's Circlet
						i(163653),	-- 7th Legionnaire's Mantle
						i(163676),	-- 7th Legionnaire's Raiment
						i(175386),	-- 7th Legionnaire's Circlet
						i(175385),	-- 7th Legionnaire's Mantle
						i(175408),	-- 7th Legionnaire's Raiment
						-- Leather
						i(163656),	-- 7th Legionnaire's Mask
						i(163655),	-- 7th Legionnaire's Shoulderpads
						i(163657),	-- 7th Legionnaire's Tunic
						i(175388),	-- 7th Legionnaire's Mask
						i(175387),	-- 7th Legionnaire's Shoulderpads
						i(175389),	-- 7th Legionnaire's Tunic
						-- Mail
						i(163659),	-- 7th Legionnaire's Skullcap
						i(163658),	-- 7th Legionnaire's Spaulders
						i(163660),	-- 7th Legionnaire's Chainmail
						i(175391),	-- 7th Legionnaire's Skullcap
						i(175390),	-- 7th Legionnaire's Spaulders
						i(175392),	-- 7th Legionnaire's Chainmail
						-- Plate
						i(163662),	-- 7th Legionnaire's Helmet
						i(163661),	-- 7th Legionnaire's Pauldrons
						i(163663),	-- 7th Legionnaire's Breastplate
						i(175394),	-- 7th Legionnaire's Helmet
						i(175393),	-- 7th Legionnaire's Pauldrons
						i(175395),	-- 7th Legionnaire's Breastplate
					},
				}),
				n(QUESTS, {
					q(53052, {	-- Deeper Into Zandalar
						description = CONQUER_ONE_FOOTHOLD_THEN_RELOG_WHILE_IN_ZANDALAR_DESCRIPTION,
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
					}),
					q(47099, {	-- Get Your Bearings
						provider = { "n", 121235 },	-- Taelia
						coord = { 75.7, 23.5, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(46729, {	-- The Old Knight
						sourceQuests = { 47099 },	-- Get Your Bearings
						provider = { "n", 124630 },	-- Taelia
						coord = { 67.1, 15.3, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(47186, {	-- Sanctum of Sages
						sourceQuests = { 46729 },	-- The Old Knight
						provider = { "n", 121235 },	-- Taelia
						coord = { 68.1, 21.9, BORALUS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with 7th Legion Magus
								provider = { "n", 137066 },	-- 7th Legion Magus
								coord = { 70.6, 16.4, BORALUS },
							}),
						},
					}),
					q(47189, {	-- A Nation Divided
						sourceQuests = { 47186 },	-- Sanctum of Sages
						provider = { "n", 121235 },	-- Taelia
						coord = { 68.1, 21.9, BORALUS },
						groups = {
							objective(1, {	-- 0/1 Scouting Map inspected
								provider = { "n", 139522 },	-- Scouting Map
							}),
							ach(12582, {	-- Come Sail Away
								races = ALLIANCE_ONLY,
								groups = {
									i(245271, {	-- Old Salt's Fireplace (DECOR!)
										timeline = { ADDED_11_2_7 },
									}),
								},
							}),
						},
					}),
					q(52654, {	-- The War Campaign
						sourceQuests = { 47189 },	-- A Nation Divided
						provider = { "n", 120788 },	-- Genn Greymane
						coord = { 68.0, 22.3, BORALUS },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
					}),
					q(52544, {	-- The War Cache
						sourceQuests = { 52654 },	-- The War Campaign
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(53332, {	-- Time for War
						sourceQuests = { 52544 },	-- The War Cache (automatically offered upon turn-in)
						races = ALLIANCE_ONLY,
					}),
					q(51714, {	-- Mission from the King
						sourceQuests = { 53332 },	-- Time for War
						provider = { "n", 135618 },	-- Falstad Wildhammer
						coord = { 69.7, 27.6, BORALUS },
						races = ALLIANCE_ONLY,
						groups = {
							follower(1065),	-- Falstad Wildhammer — Follower
						},
					}),
					q(51715, {	-- War of Shadows
						sourceQuests = { 51714 },	-- Mission from the King
						provider = { "n", 135614 },	-- Master Mathias Shaw
						coord = { 70.4, 27.1, BORALUS },
						cost = { { "i", 160982, 1, } },	-- Recruitment Orders
						races = ALLIANCE_ONLY,
					}),
					q(53074, {	-- Reinforcements
						sourceQuests = { 51715 },	-- War of Shadows
						provider = { "n", 135614 },	-- Master Mathias Shaw
						coord = { 70.4, 27.1, BORALUS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Troops ordered
								provider = { "n", 142746 },	-- Troops Recruited
							}),
						},
					}),
					q(51569, {	-- The Zandalar Campaign
						sourceQuests = { 52544 },	-- The War Cache (53332 was too far)
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
						lvl = 110,	-- Can pick a foothold at 110, 114, and 118
					}),
					q(51571, {	-- Foothold: Nazmir
						sourceQuests = { 51569 },	-- The Zandalar Campaign
						coord = { 69.4, 26.9, BORALUS },
						races = ALLIANCE_ONLY,
						lvl = 110,	-- Can pick a foothold at 110, 114, and 118
						-- SQ could also be The Ongoing Campaign or The Final Foothold depending upon the order you do the zones in.
						-- I listed only the first one as a SQ since it'll be required for all 3 footholds.
					}),
					q(51088, {	-- Heart of Darkness
						sourceQuests = { 51571 },	-- Foothold: Nazmir
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(51572, {	-- Foothold: Vol'dun
						sourceQuests = { 51569 },	-- The Zandalar Campaign
						coord = { 69.4, 26.9, BORALUS },
						races = ALLIANCE_ONLY,
						lvl = 110,	-- Can pick a foothold at 110, 114, and 118
						-- SQ could also be The Ongoing Campaign or The Final Foothold depending upon the order you do the zones in.
						-- I listed only the first one as a SQ since it'll be required for all 3 footholds.
					}),
					q(51283, {	-- Voyage to the West
						sourceQuests = { 51572 },	-- Foothold: Vol'dun
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(51570, {	-- Foothold: Zuldazar
						sourceQuests = { 51569 },	-- The Zandalar Campaign
						coord = { 69.4, 26.9, BORALUS },
						races = ALLIANCE_ONLY,
						lvl = 110,	-- Can pick a foothold at 110, 114, and 118
						-- SQ could also be The Ongoing Campaign or The Final Foothold depending upon the order you do the zones in.
						-- I listed only the first one as a SQ since it'll be required for all 3 footholds.
					}),
					q(51308, {	-- Zuldazar Foothold
						sourceQuests = { 51570 },	-- Foothold: Zuldazar
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
						lvl = 110,	-- Can pick a foothold at 110, 114, and 118
					}),
					q(53583, {	-- Adapting Our Tactics
						description = TO_GET_THIS_QUEST_AND_CONTINUE_THE_CAMPAIGN_DESCRIPTION,
						provider = { "n", 143846 },	-- Alleria Windrunner
						coord = { 70.5, 27.3, BORALUS },
						races = ALLIANCE_ONLY,
						-- Turning in this quest also grants credit for the Horde equivalent, 53602
					}),
					q(51961, {	-- The Ongoing Campaign
						description = TO_GET_THIS_QUEST_AND_CONTINUE_THE_CAMPAIGN_DESCRIPTION,
						sourceQuests = {
							53052,	-- Deeper Into Zandalar
							51967,	-- Return to Boralus
							-- last Vol'dun quest
							-- last Zuldazar quest
						},
						sourceQuestNumRequired = 1,
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(53055, {	-- Pushing Our Influence
						description = AUTOMATICALLY_STARTS_WHEN_YOU_FINISH_YOUR_SECOND_FOOTHOLD_DESCRIPTION,
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
						DisablePartySync = true,
					}),
					q(52443, {	-- The Final Foothold
						description = TO_GET_THIS_QUEST_AND_CONTINUE_THE_CAMPAIGN_D6F50_DESCRIPTION,
						sourceQuests = { 51961 },	-- The Ongoing Campaign
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
						-- Setting "The Ongoing Campaign" because it starts the second foothold, and you have to finish 2 footholds to unlock this.
					}),
					-- NAZMIR FOOTHOLD STARTS HERE
					q(51129, {	-- Dubious Offering
						sourceQuests = { 51088 },	-- Heart of Darkness
						provider = { "n", 136432 },	-- Brann Bronzebeard
						coord = { 62.0, 41.5, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Bat flown to Zalamar
								provider = { "n", 136457 },	-- Zalamar Messenger Bat
								coord = { 62.0, 42.4, NAZMIR },
							}),
						},
					}),
					q(51167, {	-- Blood of Hir'eek
						sourceQuests = { 51129 },	-- Dubious Offering
						provider = { "n", 136641 },	-- Brann Bronzebeard
						coord = { 31.2, 46.7, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Blood Witch Pakkala slain
								provider = { "n", 136565 },	-- Blood Witch Pakkala
								coord = { 29.2, 46.4, NAZMIR },
							}),
						},
					}),
					q(51150, {	-- Honoring the Fallen
						sourceQuests = { 51129 },	-- Dubious Offering
						provider = { "n", 136641 },	-- Brann Bronzebeard
						coord = { 31.2, 46.7, NAZMIR },
						races = ALLIANCE_ONLY,
					}),
					q(51168, {	-- Zealots of Zalamar
						sourceQuests = {
							51167,	-- Blood of Hir'eek
							51150,	-- Honoring the Fallen
						},
						provider = { "n", 136641 },	-- Brann Bronzebeard
						coord = { 31.2, 46.7, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Zalamar Zealot slain
								providers = {
									{ "n", 127040 },	-- Zalamar Zealot
									{ "n", 127056 },	-- Zalamar Nighthunter Trainer
								},
								coords = {
									{ 31.4, 46.0, NAZMIR },
									{ 30.8, 48.2, NAZMIR },
								},
							}),
						},
					}),
					q(51169, {	-- Flight from the Fall
						sourceQuests = { 51168 },	-- Zealots of Zalamar
						provider = { "n", 136645 },	-- Explorers' League Surveyor
						coord = { 31.4, 48.2, NAZMIR },
						races = ALLIANCE_ONLY,
					}),
					q(51281, {	-- Zul'Nazman
						sourceQuests = { 51169 },	-- Flight from the Fall
						provider = { "n", 136432 },	-- Brann Bronzebeard
						coord = { 62.0, 41.5, NAZMIR },
						races = ALLIANCE_ONLY,
					}),
					q(51279, {	-- Nazmani Cultists
						sourceQuests = { 51281 },	-- Zul'Nazman
						provider = { "n", 136675 },	-- Brann Bronzebeard
						coord = { 49.9, 50.8, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/15 Nazmani troll slain
								providers = {
									{ "n", 133122 },	-- Nazmani Warrior
									{ "n", 133279 },	-- Nazmani Drudge
									{ "n", 133358 },	-- Sanguine Disciple
									{ "n", 133181 },	-- Nazmani Ritualist
									{ "n", 133347 },	-- Nazmani Ravager
								},
							}),
						},
					}),
					q(51280, {	-- Offerings to G'huun
						sourceQuests = { 51281 },	-- Zul'Nazman
						provider = { "n", 136675 },	-- Brann Bronzebeard
						coord = { 49.9, 50.8, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Offering to G'huun destroyed
								provider = { "o", 288329 },	-- Offering to G'huun
								coord = { 49.8, 52.9, NAZMIR },
							}),
						},
					}),
					q(51282, {	-- Captain Conrad
						sourceQuests = {
							51279,	-- Nazmani Cultists
							51280,	-- Offerings to G'huun
						},
						provider = { "n", 136675 },	-- Brann Bronzebeard
						coord = { 45.7, 57.4, NAZMIR },
						races = ALLIANCE_ONLY,
					}),
					q(51177, {	-- Lessons of the Damned
						sourceQuests = { 51282 },	-- Captain Conrad
						provider = { "n", 136568 },	-- Captain Conrad
						coord = { 45.0, 57.2, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(2, {	-- 0/1 Captain Conrad slain
								provider = { "n", 136568 },	-- Captain Conrad
								coord = { 45.0, 57.2, NAZMIR },
							}),
						},
					}),
					q(52013, {	-- Champion: John J. Keeshan
						sourceQuests = { 51177 },	-- Lessons of the Damned
						provider = { "n", 139609 },	-- John J. Keeshan
						coord = { 61.8, 41.3, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							follower(1069),	-- John J. Keeshan
						},
					}),
					q(51967, {	-- Return to Boralus (Nazmir)
						sourceQuests = { 52013 },	-- Champion: John J. Keeshan
						provider = { "n", 136432 },	-- Brann Bronzebeard
						coord = { 62.0, 41.5, NAZMIR },
						races = ALLIANCE_ONLY,
					}),
					-- VOL'DUN FOOTHOLD STARTS HERE
					q(51170, {	-- Ooh Rah!
						sourceQuests = { 51283 },	-- Voyage to the West
						provider = { "n", 137867 },	-- Halford Wyrmbane
						coord = { 32.8, 34.8, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Landing craft boarded
								provider = { "n", 136654 },	-- Landing Craft
							}),
							objective(2, {	-- 0/15 Sethrak forces slain
								providers = {
									{ "n", 136727 },	-- Sethrak Battle Rider
									{ "n", 136915 },	-- Sethrak Mender
									{ "n", 136936 },	-- Krolusk Packbeast
									{ "n", 136731 },	-- Krolusk Warcrawler
									{ "n", 136916 },	-- Sethrak Raider
									{ "n", 137008 },	-- Sergeant Ermey <7th Legion>
								},
							}),
						},
					}),
					q(51229, {	-- Establish a Beachhead
						sourceQuests = { 51170 },	-- Ooh Rah!
						provider = { "n", 137008 },	-- Sergeant Ermey
						coord = { 39.6, 35.7, VOLDUN },
						races = ALLIANCE_ONLY,
					}),
					q(51349, {	-- Honor Bound
						sourceQuests = { 51229 },	-- Establish a Beachhead
						provider = { "n", 137213 },	-- Halford Wyrmbane
						coord = { 37.7, 35.7, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Sergeant Ermey slain
								provider = { "n", 137337 },	-- Sergeant Ermey <7th Legion>
								coord = { 39.0, 42.8, VOLDUN },
							}),
						},
					}),
					q(51350, {	-- Unexpected Aid
						sourceQuests = { 51349 },	-- Honor Bound
						provider = { "n", 137337 },	-- Sergeant Ermey
						coord = { 39.0, 42.9, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Prickly Pear Root
								provider = { "i", 160044 },	-- Prickly Pear Root
							}),
						},
					}),
					q(51351, {	-- Poisoned Barbs
						sourceQuests = { 51349 },	-- Honor Bound
						provider = { "n", 137337 },	-- Sergeant Ermey
						coord = { 39.0, 42.9, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Saltspine Barb
								provider = { "i", 159958 },	-- Saltspine Barb
								coord = { 42.0, 39.8, VOLDUN },
								cr = 136553,	-- Saltspine Krolusk
							}),
						},
					}),
					q(51366, {	-- Antidote Application
						sourceQuests = {
							51351,	-- Poisoned Barbs
							51350,	-- Unexpected Aid
						},
						provider = { "n", 137337 },	-- Sergeant Ermey
						coord = { 39.0, 42.9, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Antidote Salve applied
								provider = { "i", 160045 },	-- Antidote Salve
							}),
						},
					}),
					q(51369, {	-- Friends in Strange Places
						sourceQuests = { 51366 },	-- Antidote Application
						provider = { "n", 137434 },	-- Vorrik
						coord = { 38.9, 42.9, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Pterrordax mounted
								provider = { "n", 137501 },	-- Tamed Pterrordax
								coord = { 39.0, 43.0, VOLDUN },
							}),
							objective(3, {	-- 0/1 Antidote Salve
								provider = { "i", 160045 },	-- Antidote Salve
							}),
						},
					}),
					q(51391, {	-- Defang the Faithless
						sourceQuests = { 51369 },	-- Friends in Strange Places
						provider = { "n", 137537 },	-- Vorrik
						coord = { 27.2, 53.9, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Faithless slain
								providers = {
									{ "n", 128660 },	-- Faithless Aggressor
									{ "n", 128662 },	-- Faithless Warden
									{ "n", 128665 },	-- Faithless Skycaller
									{ "n", 129008 },	-- Faithless Sandscout
									{ "n", 134321 },	-- Faithless Aggressor
									{ "n", 128661 },	-- Faithless Ravager
									{ "n", 128664 },	-- Faithless Sentry
									{ "n", 129007 },	-- Faithless Sentry
									{ "n", 134320 },	-- Faithless Ravager
								},
							}),
						},
					}),
					q(51394, {	-- Break the Siege
						sourceQuests = { 51369 },	-- Friends in Strange Places
						provider = { "n", 137537 },	-- Vorrik
						coord = { 27.2, 53.9, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/4 Banners burned
								provider = { "o", 277899 },	-- Sethrak War Banner
								coord = { 29.4, 53.9, VOLDUN },
							}),
							objective(2, {	-- 0/4 Cannons crushed
								provider = { "n", 129076 },	-- Sethrak Cannon
								coord = { 29.4, 53.8, VOLDUN },
							}),
							objective(3, {	-- 0/2 Spires shattered
								provider = { "o", 277911 },	-- Sethrak Spire
								coord = { 28.9, 51.4, VOLDUN },
							}),
						},
					}),
					q(51389, {	-- Breaking Free
						sourceQuests = { 51369 },	-- Friends in Strange Places
						provider = { "n", 137543 },	-- Sergeant Ermey
						coord = { 27.2, 53.9, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Private James rescued
								provider = { "n", 137552 },	-- Private James <7th Legion>
								coord = { 30.0, 53.6, VOLDUN },
							}),
						},
					}),
					q(51395, {	-- The Keepers' Keys
						sourceQuests = {
							51389,	-- Breaking Free
							51394,	-- Break the Siege
							51391,	-- Defang the Faithless
						},
						provider = { "n", 129519 },	-- Vorrik
						coord = { 27.5, 52.5, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak to Private James
								provider = { "n", 137559 },	-- Private James <7th Legion>
								coord = { 27.4, 52.6, VOLDUN },
							}),
							objective(2, {	-- 0/1 Follow Vorrik
								provider = { "n", 128694 },	-- Vorrik
								coord = { 27.0, 52.6, VOLDUN },
							}),
						},
					}),
					q(51402, {	-- Reporting In
						sourceQuests = { 51395 },	-- The Keepers' Keys
						provider = { "n", 137543 },	-- Sergeant Ermey
						coord = { 27.0, 52.5, VOLDUN },
						races = ALLIANCE_ONLY,
					}),
					q(52008, {	-- Champion: Magister Umbric
						sourceQuests = { 51402 },	-- Reporting In
						provider = { "n", 139568 },	-- Magister Umbric
						coord = { 37.5, 35.8, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							follower(1072),	-- Magister Umbric
						},
					}),
					q(51969, {	-- Return to Boralus (Vol'dun)
						sourceQuests = { 52008 },	-- Champion: Magister Umbric
						provider = { "n", 137213 },	-- Halford Wyrmbane
						coord = { 37.7, 35.7, VOLDUN },
						races = ALLIANCE_ONLY,
						-- I did this foothold second and received a Glowing Azerite Crystal (250 Azerite) as my reward.
					}),
					-- ZULDAZAR FOOTHOLD STARS HERE
					q(51201, {	-- The Troll's Tale
						sourceQuests = { 51308 },	-- Zuldazar Foothold
						provider = { "n", 136197 },	-- Brigadier Thom
						coord = { 77.5, 54.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					q(51190, {	-- Granting a Reprieve
						sourceQuests = { 51201 },	-- The Troll's Tale
						provider = { "n", 136197 },	-- Brigadier Thom
						coord = { 77.5, 54.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Forsaken slain
								providers = {
									{ "n", 135886 },	-- Forsaken Deathguard
									{ "n", 137771 },	-- Bleak Conjurer
								},
								coord = { 83.2, 54.6, ZULDAZAR },
							}),
							objective(2, {	-- 0/8 Zandalari slain
								providers = {
									{ "n", 143677 },	-- Zandalari Quickblade
									{ "n", 143678 },	-- Zandalari Axe Thrower
								},
								coords = {
									{ 79.6, 55.2, ZULDAZAR },
									{ 80.6, 52.6, ZULDAZAR },
								},
							}),
						},
					}),
					q(51544, {	-- Disarming the Cannons
						sourceQuests = { 51201 },	-- The Troll's Tale
						provider = { "n", 136197 },	-- Brigadier Thom
						coord = { 77.5, 54.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/3 Cannons destroyed
								provider = { "o", 290429 },	-- Cannon
								coord = { 83.3, 54.2, ZULDAZAR },
							}),
						},
					}),
					q(51192, {	-- A Lack of Surplus
						sourceQuests = { 51201 },	-- The Troll's Tale
						provider = { "n", 136192 },	-- Degdod
						coord = { 77.1, 55.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Bundle of Supplies
								providers = {
									{ "i", 160249 },	-- Bundle of Supplies
									{ "o", 287955 },	-- 7th Legion Supply Crate
								},
								coords = {
									{ 77.4, 52.0, ZULDAZAR },
									{ 78.4, 52.1, ZULDAZAR },
									{ 79.3, 53.3, ZULDAZAR },
									{ 80.1, 55.1, ZULDAZAR },
									{ 80.2, 51.2, ZULDAZAR },
									{ 80.7, 52.6, ZULDAZAR },
									{ 81.1, 53.9, ZULDAZAR },
									{ 81.4, 51.6, ZULDAZAR },
									{ 82.1, 56.6, ZULDAZAR },
									{ 82.2, 52.9, ZULDAZAR },
								},
							}),
						},
					}),
					q(51193, {	-- That One's Mine
						sourceQuests = { 51201 },	-- The Troll's Tale
						provider = { "n", 136192 },	-- Degdod
						coord = { 77.1, 55.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Degdod's Hammer
								provider = { "i", 159779 },	-- Degdod's Hammer
								coord = { 81.8, 51.4, ZULDAZAR },
								cr = 136906,	-- Major Alan Hawkins
							}),
							objective(2, {	-- 0/1 Major Alan Hawkins slain
								provider = { "n", 136906 },	-- Major Alan Hawkins
								coord = { 81.8, 51.4, ZULDAZAR },
							}),
						},
					}),
					q(51191, {	-- Save Them All
						sourceQuests = { 51201 },	-- The Troll's Tale
						provider = { "n", 136195 },	-- Medic Feorea
						coord = { 77.1, 55.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						qi = 160433,	-- Bandages (PQI!)
						groups = {
							objective(1, {	-- 0/8 Injured Sailor Healed
								provider = { "n", 136075 },	-- Injured Shipwrecked Sailor
								coord = { 80.2, 53.4, ZULDAZAR },
							}),
						},
					}),
					q(51418, {	-- Xibala
						sourceQuests = {
							51192,	-- A Lack of Surplus
							51544,	-- Disarming the Cannons
							51190,	-- Granting a Reprieve
							51191,	-- Save Them All
							51193,	-- That One's Mine
						},
						provider = { "n", 135620 },	-- Kelsey Steelspark
						coord = { 77.4, 55.2, ZULDAZAR },
						races = ALLIANCE_ONLY,
						-- Hidden quest 53384 completes as Kelsey Steelspark runs up
						groups = {
							objective(1, {	-- 0/1 Take rowboat to Xibala
								provider = { "n", 137582 },	-- Kul Tiran Rowboat
							}),
						},
					}),
					q(51331, {	-- Mole Machinations
						sourceQuests = { 51418 },	-- Xibala
						provider = { "n", 137401 },	-- Anvil-Thane Thurgaden
						coord = { 40.7, 70.8, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					q(51309, {	-- Rocks of Ragnaros
						sourceQuests = { 51418 },	-- Xibala
						provider = { "n", 137401 },	-- Anvil-Thane Thurgaden
						coord = { 40.7, 70.8, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/9 Firelands Slag
								providers = {
									{ "i", 159910 },	-- Firelands Slag
									{ "o", 288475 },	-- Firelands Slag
								},
								coords = {
									{ 39.0, 72.5, ZULDAZAR },
									{ 39.1, 73.8, ZULDAZAR },
								},
							}),
						},
					}),
					q(51359, {	-- Fragment of the Firelands
						sourceQuests = {
							51331,	-- Mole Machinations
							51309,	-- Rocks of Ragnaros
						},
						provider = { "n", 137401 },	-- Anvil-Thane Thurgaden
						coord = { 40.7, 70.8, ZULDAZAR },
						races = ALLIANCE_ONLY,
						qi = 160058,	-- Stabilize Magma Elemental (PQI!)
						groups = {
							objective(1, {	-- 0/100% Magma Elemental stabilized
								provider = { "n", 134457 },	-- Bilgewater Goblin
							}),
						},
					}),
					q(52003, {	-- Champion: Kelsey Steelspark
						sourceQuests = { 51359 },	-- Fragment of the Firelands
						provider = { "n", 135620 },	-- Kelsey Steelspark
						coord = { 40.7, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							follower(1068),	-- Kelsey Steelspark
						},
					}),
					q(51968, {	-- Return to Boralus (Zuldazar)
						sourceQuests = { 52003 },	-- Champion: Kelsey Steelspark
						provider = { "n", 135620 },	-- Kelsey Steelspark
						coord = { 40.7, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						-- I did this foothold third and received a Glowing Azerite Crystal (250 Azerite) as my reward.
					}),
					-- ALL 3 FOOTHOLDS END Here
					q(53063, {	-- A Mission of Unity
						sourceQuests = {
							51967,	-- Return to Boralus (Nazmir Foothold)
							51968,	-- Return to Boralus (Zuldazar Valley Foothold)
							51969,	-- Return to Boralus (Vol'dun Foothold)
						},
						provider = { "n", 135612 },	-- Halford Wyrmbane
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
						DisablePartySync = true,
						-- Seems to be an unknown account-wide HQT in similar BFA era which matches for players who have this quest locked, will use for this until someone reports it's wrong :D
						lockCriteria = { 1, "questID", 52969 },
					}),
					q(51918, {	-- Uniting Kul Tiras - completed once per account
						sourceQuests = {
							52654,	-- The War Campaign
							53063,	-- A Mission of Unity
						},
						altQuests = { 52450 },	-- Uniting Kul Tiras
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
						groups = {
							spell(273746),	-- World Quests
							i(141605, {	-- Flight Master Whistle
								modID = 11,
							}),
						},
					}),
					q(52450, {	-- Uniting Kul Tiras - version that alts unlock at 50 - requires HoA and, afaik, nothing else
						sourceQuests = { 52428 },	-- Infusing the Heart
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
						groups = {
							spell(273746),	-- World Quests
							i(141605, {	-- Flight Master Whistle
								modID = 11,
							}),
						},
					}),
					-- BLOOD ON THE SAND STARTS HERE
					q(52026, {	-- Overseas Assassination
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.2, 26.9, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(52027, {	-- The Vol'dun Plan
						sourceQuests = { 52026 },	-- Overseas Assassination
						provider = { "n", 139705 },	-- Halford Wyrmbane
						coord = { 37.7, 35.8, VOLDUN },
						races = ALLIANCE_ONLY,
					}),
					q(52028, {	-- Comb the Desert
						sourceQuests = { 52027 },	-- The Vol'dun Plan
						provider = { "n", 139705 },	-- Halford Wyrmbane
						coord = { 37.7, 35.8, VOLDUN },
						races = ALLIANCE_ONLY,
					}),
					q(52029, {	-- Dirty Work
						sourceQuests = { 52028 },	-- Comb the Desert
						provider = { "n", 139719 },	-- Shandris Feathermoon
						coord = { 40.7, 47.8, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Reliquary Orders
								provider = { "i", 161086 },	-- Reliquary Orders
								coord = { 40.8, 48.8, VOLDUN },
								cr = 139742,	-- Nazlara <Bilgewater Surveyor>
							}),
						},
					}),
					q(52030, {	-- Keep Combing
						sourceQuests = { 52029 },	-- Dirty Work
						provider = { "n", 139705 },	-- Halford Wyrmbane
						coord = { 40.7, 47.8, VOLDUN },
						races = ALLIANCE_ONLY,
					}),
					q(52031, {	-- Classic Reliquary
						sourceQuests = { 52030 },	-- Keep Combing
						provider = { "n", 139719 },	-- Shandris Feathermoon
						coord = { 44.9, 58.7, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Reliquary Map: Vol'dun
								provider = { "i", 161087 },	-- Reliquary Map: Vol'dun
								coord = { 45.2, 60.6, VOLDUN },
								cr = 139752,	-- Elisa Veilsong <Reliquary Overseer>
							}),
						},
					}),
					q(52032, {	-- Never Stop Combing
						sourceQuests = { 52031 },	-- Classic Reliquary
						provider = { "n", 139705 },	-- Halford Wyrmbane
						coord = { 44.9, 58.7, VOLDUN },
						races = ALLIANCE_ONLY,
					}),
					q(52035, {	-- Improvised Survival
						sourceQuests = { 52032 },	-- Never Stop Combing
						provider = { "n", 139705 },	-- Halford Wyrmbane
						coord = { 41.0, 72.5, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/15 Zandalari Dunemelon
								providers = {
									{ "i", 161241 },	-- Zandalari Dunemelon
									{ "o", 292784 },	-- Zandalari Dunemelons
								},
								coord = { 40.8, 74.3, VOLDUN },
							}),
							objective(2, {	-- 0/15 Zandalari Water Jug
								providers = {
									{ "i", 161240 },	-- Zandalari Water Jug
									{ "o", 292782 },	-- Zandalari Water Jug
									{ "o", 292783 },	-- Zandalari Water Jug
								},
								coords = {
									{ 40.8, 76.0, VOLDUN },
									{ 40.7, 75.4, VOLDUN },
								},
							}),
						},
					}),
					q(52034, {	-- A Message to the Zandalari
						sourceQuests = { 52032 },	-- Never Stop Combing
						provider = { "n", 139719 },	-- Shandris Feathermoon
						coord = { 41.0, 72.5, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Zandalari Exile slain
								provider = { "n", 135311 },	-- Zandalari Exile
								coord = { 40.0, 76.2, VOLDUN },
							}),
						},
					}),
					q(52036, {	-- They Have Alpacas Here
						sourceQuests = { 52032 },	-- Never Stop Combing
						provider = { "n", 139722 },	-- Explosioneer Zoidfuse
						coord = { 41.0, 72.5, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Bring a Lost Alpaca back to Explosioneer Zoidfuse
								provider = { "i", 161333 },	-- Ultra-Safe Electrified Alpaca Lasso
							}),
						},
					}),
					q(52038, {	-- Splitting Up
						sourceQuests = {
							52034,	-- A Message to the Zandalari
							52035,	-- Improvised Survival
							52036,	-- They Have Alpacas Here
						},
						provider = { "n", 139705 },	-- Halford Wyrmbane
						coord = { 41.0, 72.5, VOLDUN },
						races = ALLIANCE_ONLY,
					}),
					q(52040, {	-- Full of Arrows
						sourceQuests = { 52038 },	-- Splitting Up
						provider = { "n", 139719 },	-- Shandris Feathermoon
						coord = { 29.9, 78.5, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Arlethal Sunwatcher slain
								provider = { "n", 140567 },	-- Arlethal Sunwatcher <Reliquary High Examiner>
								coord = { 28.8, 75.8, VOLDUN },
							}),
						},
					}),
					q(52039, {	-- Delayed Deathification
						sourceQuests = { 52038 },	-- Splitting Up
						provider = { "n", 139719 },	-- Shandris Feathermoon
						coord = { 29.9, 78.5, VOLDUN },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Remote-Detonation Deathbomb buried
								provider = { "o", 292851 },	-- Remote-Detonation Deathbomb
								coord = { 28.8, 75.8, VOLDUN },
							}),
						},
					}),
					q(52041, {	-- Report to Wyrmbane
						sourceQuests = {
							52039,	-- Delayed Deathification
							52040,	-- Full of Arrows
						},
						provider = { "n", 139719 },	-- Shandris Feathermoon
						coord = { 29.9, 78.5, VOLDUN },
						races = ALLIANCE_ONLY,
					}),
					q(52042, {	-- The Big Boom
						sourceQuests = { 52041 },	-- Report to Wyrmbane
						provider = { "n", 139705 },	-- Halford Wyrmbane
						coord = { 39.6, 83.9, VOLDUN },
						races = ALLIANCE_ONLY,
					}),
					q(52146, {	-- Blood on the Sand
						sourceQuests = { 52042 },	-- The Big Boom
						provider = { "n", 139705 },	-- Halford Wyrmbane
						coord = { 39.6, 83.9, VOLDUN },
						races = ALLIANCE_ONLY,
					}),
					-- BETWEEN BLOOD ON THE SAND / CHASING DARKNESS
					q(53069, {	-- Operation: Blood Arrow
						description = RELOG_OUTSIDE_OF_BORALUS_IF_THIS_DOESNT_APPEAR_DESCRIPTION,
						sourceQuests = { 52146 },	-- Blood on the Sand
						minReputation = { FACTION_7TH_LEGION, FRIENDLY+4500 },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
						DisablePartySync = true,
					}),
					q(52147, {	-- Crippling the Horde
						sourceQuests = {
							52146,	-- Blood on the Sand
							53069,	-- Operation: Blood Arrow
						},
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					-- CHASING DARKNESS STARTS HERE
					q(52150, {	-- How to Kill a Dark Ranger
						sourceQuests = { 52147 },	-- Crippling the Horde
						provider = { "n", 140258 },	-- Shandris Feathermoon
						coord = { 61.9, 41.1, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Shandris's plan explained
								provider = { "n", 140258 },	-- Shandris Feathermoon <General of the Sentinel Army>
								coord = { 51.2, 21.8, NAZMIR },
							}),
						},
					}),
					q(52156, {	-- Tortollans in Distress
						sourceQuests = { 52150 },	-- How to Kill a Dark Ranger
						provider = { "n", 140258 },	-- Shandris Feathermoon
						coord = { 61.9, 41.2, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Tortollan captive rescued
								provider = { "n", 128001 },	-- Tortollan Captive
								coord = { 61.6, 26.2, NAZMIR },
							}),
							objective(2, {	-- 0/1 Speak to the rescued tortollan in Redfield's Watch
								provider = { "n", 140320 },	-- Rescued Tortollan
								coord = { 51.2, 21.8, NAZMIR },
							}),
						},
					}),
					q(52158, {	-- The Savage Hunt
						sourceQuests = { 52150 },	-- How to Kill a Dark Ranger
						provider = { "n", 139609 },	-- John J. Keeshan
						coord = { 61.8, 41.3, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/15 Blood trolls and allies slain
								providers = {
									{ "n", 127910 },	-- Crawg Rider
									{ "n", 128005 },	-- Blood Crawg
									{ "n", 128371 },	-- Loa-Gutter Impaler
									{ "n", 127915 },	-- Loa-Gutter Scavenger
									{ "n", 128267 },	-- Crawg Rider
								},
							}),
						},
					}),
					q(52170, {	-- Ending Areiel
						sourceQuests = {
							52158,	-- The Savage Hunt
							52156,	-- Tortollans in Distress
						},
						provider = { "n", 140258 },	-- Shandris Feathermoon
						coord = { 51.2, 21.8, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Horde Missive
								provider = { "i", 161332 },	-- Horde Missive
								coord = { 35.8, 29.2, NAZMIR },
								cr = 140399,	-- Ranger Captain Areiel
							}),
						},
					}),
					q(52171, {	-- One Option: Fire
						sourceQuests = {
							52158,	-- The Savage Hunt
							52156,	-- Tortollans in Distress
						},
						provider = { "n", 139609 },	-- John J. Keeshan
						coord = { 51.2, 21.8, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Bwonsamdi offerings destroyed
								provider = { "o", 292805 },	-- Bwonsamdi Offerings
								coord = { 40.0, 28.4, NAZMIR },
							}),
							objective(2, {	-- 0/1 Medicinal supplies destroyed
								provider = { "o", 293277 },	-- Medicinal Supplies
								coord = { 37.8, 28.7, NAZMIR },
							}),
							objective(3, {	-- 0/1 Food cache destroyed
								provider = { "o", 293276 },	-- Food Cache
								coord = { 41.4, 27.5, NAZMIR },
							}),
							objective(4, {	-- 0/1 Armory supplies destroyed
								provider = { "o", 293275 },	-- Armory Supplies
								coord = { 37.9, 32.2, NAZMIR },
							}),
						},
					}),
					q(52172, {	-- They Can't Stay Here
						sourceQuests = {
							52158,	-- The Savage Hunt
							52156,	-- Tortollans in Distress
						},
						provider = { "n", 139609 },	-- John J. Keeshan
						coord = { 51.2, 21.8, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Horde soldiers slain
								providers = {
									{ "n", 140352 },	-- Darkspear Hunter <The Honorbound>
									{ "n", 140363 },	-- Horde Shaman <The Honorbound>
									{ "n", 140364 },	-- Horde Warbringer <The Honorbound>
								},
								coords = {
									{ 40.0, 28.2, NAZMIR },
									{ 37.8, 32.0, NAZMIR },
									{ 37.8, 32.2, NAZMIR },
								},
							}),
						},
					}),
					q(52208, {	-- Meeting of the Minds
						sourceQuests = {
							52170,	-- Ending Areiel
							52171,	-- One Option: Fire
							52172,	-- They Can't Stay Here
						},
						provider = { "n", 140258 },	-- Shandris Feathermoon
						coord = { 51.2, 21.8, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak with Shandris Feathermoon
								provider = { "n", 140519 },	-- Shandris Feathermoon <General of the Sentinel Army>
								coord = { 42.2, 39.6, NAZMIR },
							}),
							objective(3, {	-- 0/1 Invisibility Flask
								provider = { "i", 163196 },	-- Invisibility Flask
							}),
						},
					}),
					q(52219, {	-- Target: Blood Prince Dreven
						sourceQuests = { 52208 },	-- Meeting of the Minds
						provider = { "n", 140519 },	-- Shandris Feathermoon
						coord = { 42.1, 39.7, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Meet John J. Keeshan
								provider = { "n", 140578 },	-- John J. Keeshan
								coord = { 20.2, 60.8, NAZMIR },
							}),
							objective(2, {	-- 0/1 Kill Blood Prince Dreven and cohorts
								provider = { "n", 140603 },	-- Blood Prince Dreven
								coord = { 20.2, 60.6, NAZMIR },
							}),
						},
					}),
					-- BETWEEN CHASING DARKNESS AND A GOLDEN OPPORTUNITY
					q(53070, {	-- Operation: Cutpurse
						description = RELOG_OUTSIDE_OF_BORALUS_IF_THIS_DOESNT_APPEAR_DESCRIPTION,
						sourceQuests = { 52219 },	-- Target: Blood Prince Dreven
						minReputation = { FACTION_7TH_LEGION, HONORED+3000 },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
						DisablePartySync = true,
					}),
					q(52154, {	-- Our Next Target
						sourceQuests = {
							53070,	-- Operation: Cutpurse
							52219,	-- Target: Blood Prince Dreven
						},
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(52173, {	-- The Void Elves Stand Ready
						sourceQuests = { 52154 },	-- Our Next Target
						provider = { "n", 140348 },	-- Magister Umbric
						coord = { 69.4, 26.7, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					-- A GOLDEN OPPORTUNITY STARTS HERE
					q(52205, {	-- Bilgewater Bonanza Go Boom
						sourceQuests = { 52173 },	-- The Void Elves Stand Ready
						provider = { "n", 140477 },	-- Magister Umbric
						coord = { 40.6, 70.7, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Bilgewater goblin slain
								providers = {
									{ "n", 140525 },	-- Bilgewater Driller
									{ "n", 140571 },	-- Bilgewater Hauler
									{ "n", 140580 },	-- Bilgewater Hauler
									{ "n", 143488 },	-- Bilgewater Driller
									{ "n", 140536 },	-- Bilgewater Boomer
									{ "n", 140579 },	-- Bilgewater Hauler
								},
							}),
						},
					}),
					q(52204, {	-- The Void Solution
						sourceQuests = { 52173 },	-- The Void Elves Stand Ready
						provider = { "n", 140477 },	-- Magister Umbric
						coord = { 40.6, 70.7, ZULDAZAR },
						races = ALLIANCE_ONLY,
						qi = 161422,	-- Magister Umbric's Void Shard (PQI!)
						groups = {
							objective(1, {	-- 0/4 Bilgewater Fracker destroyed
								provider = { "n", 140543 },	-- Bilgewater Fracker
								coord = { 35.8, 72.2, ZULDAZAR },
							}),
						},
					}),
					q(52203, {	-- Find the Paper Trail
						sourceQuests = { 52173 },	-- The Void Elves Stand Ready
						provider = { "n", 140477 },	-- Magister Umbric
						coord = { 40.6, 70.7, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Orders from Gallywix
								provider = { "i", 161420 },	-- Orders from Gallywix
								coord = { 35.2, 66.8, ZULDAZAR },
								cr = 140510,	-- Boss Blastmouth
							}),
						},
					}),
					q(52241, {	-- A Greedy Goblin's Paradise
						sourceQuests = {
							52205,	-- Bilgewater Bonanza Go Boom
							52203,	-- Find the Paper Trail
							52204,	-- The Void Solution
						},
						provider = { "n", 140477 },	-- Magister Umbric
						coord = { 40.6, 70.7, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					q(52247, {	-- Chasing Gallywix
						sourceQuests = { 52241 },	-- A Greedy Goblin's Paradise
						provider = { "n", 140712 },	-- Magister Umbric
						coord = { 40.3, 39.7, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					q(52259, {	-- I Take No Pleasure In This
						sourceQuests = { 52247 },	-- Chasing Gallywix
						provider = { "n", 140740 },	-- Magister Umbric
						coord = { 21.5, 52.3, AZSHARA },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/100% Crash Gallywix's Party
								providers = {
									{ "n", 140770 },	-- Trade Prince Gallywix
									{ "n", 140791 },	-- Palace Mook
									{ "n", 140784 },	-- Pleasure Palace Golfer
									{ "n", 140809 },	-- Pleasure Palace VIP
									{ "n", 140901 },	-- Pleasure Palace Sunbather
									{ "n", 140848 },	-- Pleasure Palace Sunbather
									{ "n", 140805 },	-- Pleasure Palace Caddie
									{ "n", 140821 },	-- Pleasure Palace Waitress
									{ "n", 140833 },	-- Pleasure Palace Waiter
									{ "o", 293186 },	-- Pleasure Palace Barbecue
								},
							}),
						},
					}),
					q(52260, {	-- We Have Him Cornered
						sourceQuests = { 52259 },	-- I Take No Pleasure In This
						provider = { "n", 140740 },	-- Magister Umbric
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Trade Prince Gallywix slain
								provider = { "n", 140770 },	-- Trade Prince Gallywix
								coord = { 21.0, 60.4, AZSHARA },
							}),
						},
					}),
					q(52261, {	-- Gallywix Got Away
						sourceQuests = { 52260 },	-- We Have Him Cornered
						provider = { "n", 140740 },	-- Magister Umbric
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Void Portal slain
								provider = { "n", 140941 },	-- Void Portal
							}),
						},
					}),
					-- BETWEEN A GOLDEN OPPORTUNITY AND BLOOD IN THE WATER
					q(53071, {	-- Operation: Gryphon's Claw
						description = RELOG_OUTSIDE_OF_BORALUS_IF_THIS_DOESNT_APPEAR_DESCRIPTION,
						sourceQuests = { 52261 },	-- Gallywix Got Away
						minReputation = { FACTION_7TH_LEGION, HONORED+7500 },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
						DisablePartySync = true,
					}),
					q(52308, {	-- Intercepted Orders
						sourceQuests = {
							52261,	-- Gallywix Got Away
							53071,	-- Operation: Gryphon's Claw
						},
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(52489, {	-- Hunting Blood Prince Dreven
						sourceQuests = { 52308 },	-- Intercepted Orders
						provider = { "n", 141356 },	-- Shandris Feathermoon
						coord = { 69.4, 27.0, BORALUS },
						maps = { 1156 },	-- The Great Sea (scenario map)
						races = ALLIANCE_ONLY,
					}),
					-- BLOOD IN THE WATER STARTS HERE
					q(52490, {	-- Behind Enemy Boats
						sourceQuests = { 52489 },	-- Hunting Blood Prince Dreven
						provider = { "n", 141567 },	-- Shandris Feathermoon
						coord = { 38.5, 45.7, 1156 },	-- The Great Sea
						races = ALLIANCE_ONLY,
						groups = {
							objective(2, {	-- 0/10 Sailors on the Banshee's Wail slain
								providers = {
									{ "n", 141857 },	-- Banshee's Wail Deckhand
									{ "n", 141861 },	-- Banshee's Wail Deckhand
									{ "n", 141745 },	-- Banshee's Wail Deckhand
									{ "n", 141859 },	-- Banshee's Wail Swabby
								},
							}),
						},
					}),
					q(52491, {	-- Broadside Bedlam
						sourceQuests = { 52490 },	-- Behind Enemy Boats
						provider = { "o", 293821 },	-- The Banshee's Wail Cannon
						coord = { 36.8, 52.4, 1156 },	-- The Great Sea
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Azerite-Infused Cannonballs
								providers = {
									{ "i", 162528 },	-- Azerite-Infused Cannonballs
									{ "o", 293812 },	-- Azerite-Infused Cannonballs
								},
								coord = { 37.0, 52.1, 1156 },
							}),
							objective(2, {	-- 0/1 Azerite-Infused Gunpowder
								providers = {
									{ "i", 162529 },	-- Azerite-Infused Gunpowder
									{ "o", 293814 },	-- Azerite-Infused Gunpowder
								},
								coord = { 36.8, 52.8, 1156 },
							}),
							objective(3, {	-- 0/1 Banshee's Wail Torch
								providers = {
									{ "i", 162537 },	-- Banshee's Wail Torch
									{ "o", 293817 },	-- Blazing Torch
								},
								coord = { 36.6, 53.2, 1156 },
							}),
						},
					}),
					q(52492, {	-- The Wildhammer Specialty
						sourceQuests = {
							52490,	-- Behind Enemy Boats
							52491,	-- Broadside Bedlam
						},
						provider = { "n", 141541 },	-- Falstad Wildhammer
						coord = { 43.1, 49.1, 1156 },	-- The Great Sea
						races = ALLIANCE_ONLY,
						groups = {
							objective(2, {	-- 0/60 Horde sailors slain
								providers = {
									{ "n", 141326 },	-- Banshee's Wail Deckhand
									{ "n", 141350 },	-- Horde Diver
									{ "n", 142213 },	-- Crimson Squall Deckhand
								},
							}),
						},
					}),
					q(53131, {	-- Kings' Rest (Unlocks Kings' Rest)
						sourceQuests = { 52492 },	-- The Wildhammer Specialty
						provider = { "n", 142228 },	-- Shandris Feathermoon
						races = ALLIANCE_ONLY,
					}),
					q(52493, {	-- An Unnatural Crew
						sourceQuests = { 52492 },	-- The Wildhammer Specialty
						provider = { "n", 142228 },	-- Shandris Feathermoon
						coord = { 41.7, 56.9, 1156 },	-- The Great Sea
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Kill Horde on The Crimson Squall
								providers = {
									{ "n", 142270 },	-- Crimson Squall Deck Hand
									{ "n", 142289 },	-- San'layn Neophyte
									{ "n", 142268 },	-- Crimson Squall Deckhand
									{ "n", 142285 },	-- San'layn Neophyte
								},
							}),
						},
					}),
					q(52494, {	-- Foul Crystals for Foul People
						sourceQuests = { 52492 },	-- The Wildhammer Specialty
						provider = { "n", 142228 },	-- Shandris Feathermoon
						coord = { 41.7, 56.9, 1156 },	-- The Great Sea
						races = ALLIANCE_ONLY,
					}),
					q(52495, {	-- Ending the San'layn Threat
						sourceQuests = {
							52493,	-- An Unnatural Crew
							52494,	-- Foul Crystals for Foul People
						},
						provider = { "n", 142232 },	-- Shandris Feathermoon
						coord = { 41.6, 55.3, 1156 },	-- The Great Sea
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Blood Prince Dreven slain
								provider = { "n", 144615 },	-- Blood Prince Dreven
							}),
						},
					}),
					q(52496, {	-- A Clean Escape
						sourceQuests = { 52495 },	-- Ending the San'layn Threat
						provider = { "n", 141567 },	-- Shandris Feathermoon
						coord = { 42.0, 47.3, 1156 },	-- The Great Sea
						races = ALLIANCE_ONLY,
					}),
					-- BETWEEN BLOOD IN THE WATER AND THE STRIKE ON ZULDAZAR
					q(53072, {	-- Operation: Heartstrike
						description = RELOG_OUTSIDE_OF_BORALUS_IF_THIS_DOESNT_APPEAR_DESCRIPTION,
						sourceQuests = { 52496 },	-- A Clean Escape
						minReputation = { FACTION_7TH_LEGION, REVERED },
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
						DisablePartySync = true,
					}),
					q(52473, {	-- Bringing Down the Fleet
						sourceQuests = {
							52496,	-- A Clean Escape
							53072,	-- Operation: Heartstrike
						},
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					-- THE STRIKE ON ZULDAZAR STARTS HERE
					q(52282, {	-- How to Sink a Zandalari Battleship
						sourceQuests = { 52473 },	-- Bringing Down the Fleet
						provider = { "n", 140257 },	-- Halford Wyrmbane
						coord = { 40.7, 70.8, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					q(52281, {	-- Under the Cover of Swiftwing
						sourceQuests = { 52282 },	-- How to Sink a Zandalari Battleship
						provider = { "n", 141287 },	-- Falstad Wildhammer
						coord = { 40.7, 70.8, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Ride Swiftwing to Isle of Fangs
								provider = { "n", 141301 },	-- Swiftwing
								coord = { 40.8, 70.8, ZULDAZAR },
							}),
						},
					}),
					q(52284, {	-- Ship Logs
						sourceQuests = { 52281 },	-- Under the Cover of Swiftwing
						provider = { "n", 141290 },	-- Kelsey Steelspark
						coord = { 57.6, 87.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						qi = 162264,	-- Kelsey's Jump Boots (PQI!)
						groups = {
							objective(1, {	-- 0/6 Naval Records
								provider = { "i", 162253 },	-- Naval Records
								crs = {
									130808,	-- Zulian Crewman
									130840,	-- Lei-zhi Oppressor
									131281,	-- Lei-zhi Slaver
								},
							}),
						},
					}),
					q(52283, {	-- Sabotaging the Pa'ku
						sourceQuests = { 52281 },	-- Under the Cover of Swiftwing
						provider = { "n", 141289 },	-- John J. Keeshan
						coord = { 57.6, 87.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/4 Remote-detonation deathbomb planted
								provider = { "o", 293673 },	-- Remote-Detonation Deathbomb
								coord = { 52.0, 86.8, ZULDAZAR },
							}),
						},
					}),
					q(52285, {	-- The Enlarged Miniaturized Submarine
						sourceQuests = {
							52283,	-- Sabotaging the Pa'ku
							52284,	-- Ship Logs
						},
						provider = { "n", 141290 },	-- Kelsey Steelspark
						coord = { 57.6, 87.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Crossed Bay of Kings in the Enlarged Miniaturized Submarine
								provider = { "n", 143169 },	-- Enlarged Miniaturized Submarine
							}),
						},
					}),
					q(52290, {	-- My Enemy's Enemy is My Disguise
						sourceQuests = { 52285 },	-- The Enlarged Miniaturized Submarine
						provider = { "n", 141291 },	-- Shandris Feathermoon
						coord = { 48.8, 68.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					q(52286, {	-- Right Beneath Their Nose
						sourceQuests = { 52290 },	-- My Enemy's Enemy is My Disguise
						provider = { "n", 141291 },	-- Shandris Feathermoon
						coord = { 48.8, 68.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/3 Remote-detonation deathbomb planted
								provider = { "o", 293682 },	-- Remote-Detonation Deathbomb
								coord = { 50.3, 65.9, ZULDAZAR },
							}),
						},
					}),
					q(52287, {	-- Intelligence Denial
						sourceQuests = { 52290 },	-- My Enemy's Enemy is My Disguise
						provider = { "n", 141291 },	-- Shandris Feathermoon
						coord = { 48.8, 68.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Spymaster Stormhorn slain
								provider = { "n", 141530 },	-- Spymaster Stormhorn
								coord = { 47.4, 66.8, ZULDAZAR },
							}),
							objective(2, {	-- 0/1 Spymaster Bloodsnarl slain
								provider = { "n", 141533 },	-- Spymaster Bloodsnarl
								coord = { 45.8, 62.0, ZULDAZAR },
							}),
							objective(3, {	-- 0/1 Spymaster Bilespreader slain
								provider = { "n", 141535 },	-- Spymaster Bilespreader
								coord = { 46.2, 60.0, ZULDAZAR },
							}),
						},
					}),
					q(52288, {	-- Void Vacation
						sourceQuests = { 52290 },	-- My Enemy's Enemy is My Disguise
						provider = { "n", 141288 },	-- Magister Umbric
						coord = { 48.8, 68.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Horde emissaries thrown in void rift
								provider = { "i", 162450 },	-- Portal Orb
							}),
						},
					}),
					q(52289, {	-- Victory is Assured
						sourceQuests = {
							52287,	-- Intelligence Denial
							52286,	-- Right Beneath Their Nose
							52288,	-- Void Vacation
						},
						provider = { "n", 141291 },	-- Shandris Feathermoon
						coord = { 48.8, 68.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					q(52291, {	-- Victory Was Assured
						sourceQuests = { 52289 },	-- Victory is Assured
						provider = { "n", 140257 },	-- Halford Wyrmbane
						coord = { 40.4, 71.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Ride Swiftwing to Gral's Call
								provider = { "n", 141611 },	-- Swiftwing
								coord = { 40.4, 71.4, ZULDAZAR },
							}),
						},
					}),
					q(52788, {	-- Leave None Alive
						sourceQuests = { 52291 },	-- Victory Was Assured
						provider = { "n", 141719 },	-- Halford Wyrmbane
						coord = { 35.1, 77.2, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Zandalari slain
								providers = {
									{ "n", 141710 },	-- Zandalari Honorguard
									{ "n", 141711 },	-- Zandalari Hexxer
								},
								coord = { 34.8, 76.8, ZULDAZAR },
							}),
						},
					}),
					q(52789, {	-- Silencing the Advisor
						sourceQuests = { 52788 },	-- Leave None Alive
						provider = { "n", 144024 },	-- Halford Wyrmbane
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Advisor Ko'jan slain
								provider = { "n", 141717 },	-- Advisor Ko'jan
								coord = { 34.8, 76.8, ZULDAZAR },
							}),
						},
					}),
					q(52790, {	-- An End to the Killing
						sourceQuests = { 52789 },	-- Silencing the Advisor
						provider = { "n", 144024 },	-- Halford Wyrmbane
						races = ALLIANCE_ONLY,
					}),
					q(53098, {	-- Champion: Shandris Feathermoon
						sourceQuests = { 52790 },	-- An End to the Killing
						provider = { "n", 141291 },	-- Shandris Feathermoon
						coord = { 85.7, 31.7, STORMWIND_CITY },
						races = ALLIANCE_ONLY,
						lvl = 120,
						groups = {
							follower(1062),	-- Shandris Feathermoon
						},
					}),
				}),
				n(QUESTS, sharedData({ timeline = { ADDED_8_1_0 } }, {
					-- BETWEEN READY FOR WAR AND TIDES OF VENGEANCE START
					q(53986, {	-- The Calm Before
						sourceQuests = { 53098 },	-- Champion: Shandris Feathermoon
						provider = { "n", 135614 },	-- Master Mathias Shaw
						coord = { 70.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					-- WAR MARCHES ON STARTS HERE
					q(53888, {	-- To Anglepoint
						sourceQuests = { 53986 },	-- The Calm Before
						provider = { "n", 145580 },	-- Lady Jaina Proudmoore
						coord = { 67.0, 36.2, TIRAGARDE_SOUND },	-- technically in Boralus but shows up in TS
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Meet Jaina at the canal by Crosswind Commons
								provider = { "n", 145580 },	-- Lady Jaina Proudmoore
								coord = { 36.2, 29.8, TIRAGARDE_SOUND },
							}),
						},
					}),
					q(53896, {	-- Stand Fast
						sourceQuests = { 53888 },	-- To Anglepoint
						provider = { "n", 145580 },	-- Lady Jaina Proudmoore
						coord = { 42.1, 29.9, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
					}),
					q(53910, {	-- Repel the Horde
						sourceQuests = { 53896 },	-- Stand Fast
						provider = { "n", 145580 },	-- Lady Jaina Proudmoore
						coord = { 42.1, 29.9, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/100% Defeat Axe Throwers and Berserkers
								providers = {
									{ "n", 145635 },	-- Invading Axe Thrower
									{ "n", 145636 },	-- Invading Shaman
									{ "n", 145637 },	-- Invading Berserker
								},
								coords = {
									{ 41.6, 26.8, TIRAGARDE_SOUND },
									{ 42.2, 27.0, TIRAGARDE_SOUND },
									{ 43.4, 27.6, TIRAGARDE_SOUND },
								},
							}),
						},
					}),
					q(54519, {	-- Squad Goals
						sourceQuests = { 53896 },	-- Stand Fast
						provider = { "n", 148015 },	-- Taelia Fordragon
						coord = { 42.1, 29.9, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Carter Riptide found
								provider = { "n", 148310 },	-- Carter Riptide
								coord = { 43.4, 27.8, TIRAGARDE_SOUND },
							}),
							objective(2, {	-- 0/1 Emma Swiftwind found
								provider = { "n", 148313 },	-- Emma Swiftwind
								coord = { 41.8, 27.2, TIRAGARDE_SOUND },
							}),
							objective(3, {	-- 0/1 Tamara Barrie found
								provider = { "n", 148312 },	-- Tamara Barrie
								coord = { 43.0, 27.0, TIRAGARDE_SOUND },
							}),
							objective(4, {	-- 0/1 Edward Nash found
								provider = { "n", 148311 },	-- Edward Nash
								coord = { 42.4, 26.6, TIRAGARDE_SOUND },
							}),
						},
					}),
					q(54518, {	-- Zero Zeppelins
						sourceQuests = { 54519 },	-- Squad Goals (not required to complete first, but must fully pick up the quest before Zero Zeppelins appears)
						provider = { "n", 145632 },	-- Okri Putterwrench
						coord = { 42.1, 29.8, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(2, {	-- 0/4 Horde Bombardier slain
								provider = { "n", 145803 },	-- Horde Bombardier
							}),
						},
					}),
					q(53909, {	-- Besieged Allies
						sourceQuests = { 53896 },	-- Stand Fast
						provider = { "n", 145580 },	-- Lady Jaina Proudmoore
						coord = { 42.1, 29.9, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
					}),
					q(53916, {	-- Outrigger Outfitters
						sourceQuests = { 53909 },	-- Besieged Allies
						provider = { "n", 145593 },	-- Rosaline Madison
						coord = { 41.5, 27.1, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						-- This quest was available before I turned in Squad Goals, Repel the Horde, or Zero Zeppelins. Not sure if those 3 are optional or required further down the chain. Assuming they are required for the next part, so listing them.
						groups = {
							objective(1, {	-- 0/10 Outrigger Weapon
								providers = {
									{ "i", 166280 },	-- Outrigger Weapon
									{ "o", 312356 },	-- Outrigger Weapon
								},
								coords = {
									{ 42.2, 26.8, TIRAGARDE_SOUND },
									{ 42.7, 27.4, TIRAGARDE_SOUND },
									{ 42.8, 26.4, TIRAGARDE_SOUND },
									{ 43.4, 27.8, TIRAGARDE_SOUND },
								},
							}),
						}
					}),
					q(53978, {	-- Gunpowder Plots
						sourceQuests = {
							53916,	-- Outrigger Outfitters (definitely required)
							53909,	-- Besieged Allies
							54519,	-- Squad Goals
							54518,	-- Zero Zeppelins
						},
						provider = { "n", 145593 },	-- Rosaline Madison
						coord = { 41.5, 27.1, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/6 Gunpowder Keg
								providers = {
									{ "i", 164968 },	-- Gunpowder Keg
									{ "o", 309657 },	-- Gunpowder Keg
								},
								coords = {
									{ 37.1, 24.2, TIRAGARDE_SOUND },
									{ 37.7, 24.2, TIRAGARDE_SOUND },
									{ 38.4, 25.6, TIRAGARDE_SOUND },
									{ 39.1, 25.4, TIRAGARDE_SOUND },
									{ 39.2, 27.2, TIRAGARDE_SOUND },
									{ 40.0, 27.0, TIRAGARDE_SOUND },
									{ 40.3, 26.4, TIRAGARDE_SOUND },
									{ 40.6, 27.5, TIRAGARDE_SOUND },
								},
							}),
						},
					}),
					q(54787, {	-- Masking for a Friend
						sourceQuests = {
							53916,	-- Outrigger Outfitters (definitely required)
							53909,	-- Besieged Allies
							54519,	-- Squad Goals
							54518,	-- Zero Zeppelins
						},
						provider = { "n", 145593 },	-- Rosaline Madison
						coord = { 41.5, 27.1, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/4 Blight Specialist Mask
								provider = { "i", 166682 },	-- Blight Specialist Mask
								coord = { 41.2, 26.8, TIRAGARDE_SOUND },
								cr = 145638,	-- Invading Blight Specialist
							}),
						},
					}),
					q(54559, {	-- Free Plumeria
						sourceQuests = {
							53916,	-- Outrigger Outfitters (definitely required)
							53909,	-- Besieged Allies
							54519,	-- Squad Goals
							54518,	-- Zero Zeppelins
						},
						provider = { "n", 145632 },	-- Okri Putterwrench
						coord = { 41.5, 27.1, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Maurizio Deaththrill slain
								provider = { "n", 148509 },	-- Maurizio Deaththrill
								coord = { 40.2, 26.4, TIRAGARDE_SOUND },
							}),
							objective(2, {	-- 0/2 Plumeria's Chains released
								provider = { "n", 148518 },	-- Plumeria <Okri's Gryphon>
								coord = { 40.2, 26.2, TIRAGARDE_SOUND },
							}),
							objective(3, {	-- 0/1 Chain A
								provider = { "o", 316270 },	-- Ball & Chain
								coord = { 40.3, 26.4, TIRAGARDE_SOUND },
							}),
							objective(4, {	-- 0/1 Chain B
								provider = { "o", 316394 },	-- Ball & Chain
								coord = { 40.2, 26.2, TIRAGARDE_SOUND },
							}),
						},
					}),
					q(53919, {	-- Shots Fired
						sourceQuests = {
							54559,	-- Free Plumeria
							53978,	-- Gunpowder Plots
							54787,	-- Masking for a Friend
							53910,	-- Repel the Horde
						},
						provider = { "n", 145593 },	-- Rosaline Madison
						coord = { 37.5, 24.9, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Horde Motorboats Sunk
								provider = { "n", 145938 },	-- Horde Rowboat
								coord = { 36.8, 26.2, TIRAGARDE_SOUND },
							}),
							objective(2, {	-- 0/1 Speak with Jaina
								provider = { "n", 145580 },	-- Lady Jaina Proudmoore
								coord = { 36.2, 29.8, TIRAGARDE_SOUND },
							}),
						},
					}),
					q(53936, {	-- Stopping the Sappers
						sourceQuests = { 53919 },	-- Shots Fired
						provider = { "n", 145580 },	-- Lady Jaina Proudmoore
						coord = { 37.4, 24.9, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Nebbik Megafuel slain
								provider = { "n", 145639 },	-- Nebbik Megafuel
								coord = { 34.6, 29.8, TIRAGARDE_SOUND },
							}),
							objective(2, {	-- 0/40 Large Azerite Bomb
								providers = {
									{ "i", 164921 },	-- Large Azerite Bomb
									{ "o", 307778 },	-- Large Azerite Bomb
								},
								coords = {
									{ 34.2, 31.0, TIRAGARDE_SOUND },
									{ 35.2, 30.9, TIRAGARDE_SOUND },
									{ 36.3, 23.3, TIRAGARDE_SOUND },
									{ 36.4, 24.3, TIRAGARDE_SOUND },
									{ 36.4, 28.4, TIRAGARDE_SOUND },
								},
							}),
						},
					}),
					q(54703, {	-- Express Delivery
						sourceQuests = { 53936 },	-- Stopping the Sappers
						provider = { "n", 145580 },	-- Lady Jaina Proudmoore
						coord = { 36.2, 29.8, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
					}),
					q(53887, {	-- War Marches On
						sourceQuests = { 54703 },	-- Express Delivery
						provider = { "n", 145580 },	-- Lady Jaina Proudmoore
						coord = { 36.4, 30.7, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							i(252400, {	-- Tiragarde Emblem (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					-- BETWEEN WAR MARCHES ON AND THE SLEEPER AGENT
					q(54191, {	-- Changing Course
						sourceQuests = { 53887 },	-- War Marches On
						races = ALLIANCE_ONLY,
						isBreadcrumb = true,
					}),
					q(54192, {	-- Sensitive Intel
						sourceQuests = { 54191 },	-- Changing Course
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					-- THE SLEEPER AGENT STARTS HERE
					q(54193, {	-- This is Huge!
						sourceQuests = { 54192 },	-- Sensitive Intel
						provider = { "n", 147151 },	-- Kelsey Steelspark
						coord = { 41.1, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					q(54194, {	-- Real Big Power
						sourceQuests = { 54193 },	-- This is Huge
						provider = { "n", 147148 },	-- Megs
						coord = { 41.1, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Embiggifier tested
								provider = { "i", 165723 },	-- Embiggifier Core
							}),
							objective(2, {	-- 0/1 Kul Tiran Clucker slain
								provider = { "n", 147208 },	-- Kul Tiran Clucker
								coord = { 41.0, 70.6, ZULDAZAR },
							}),
						},
					}),
					q(54195, {	-- A Beast with Brains
						sourceQuests = { 54194 },	-- Real Big Power
						provider = { "n", 147148 },	-- Megs
						coord = { 41.1, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					q(54196, {	-- Out of Options
						sourceQuests = { 54195 },	-- A Beast with Brains
						provider = { "n", 147228 },	-- Grong
						coord = { 48.2, 55.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Bilgewater Poacher slain
								providers = {
									{ "n", 147249 },	-- Bilgewater Poacher
									{ "n", 148115 },	-- Bilgewater Beastrider
								},
								coords = {
									{ 48.6, 55.0, ZULDAZAR },
									{ 49.2, 54.0, ZULDAZAR },
								},
							}),
						},
					}),
					q(54197, {	-- Freedom for the Da'kani
						sourceQuests = { 54195 },	-- A Beast with Brains
						provider = { "n", 147228 },	-- Grong
						coord = { 48.2, 55.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Da'kani Highbrow freed
								provider = { "n", 147237 },	-- Da'kani Highbrow
								coord = { 48.8, 55.0, ZULDAZAR },
							}),
						},
					}),
					q(54198, {	-- Bittersweet Goodbyes
						sourceQuests = {
							54197,	-- Freedom for the Da'kani
							54196,	-- Out of Options
						},
						provider = { "n", 147293 },	-- Grong
						races = ALLIANCE_ONLY,
					}),
					q(54199, {	-- The Needs of the Many
						sourceQuests = { 54198 },	-- Bittersweet Goodbyes
						provider = { "n", 147228 },	-- Grong
						coord = { 46.8, 50.5, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Accompany Grong to Xibala
								provider = { "n", 148071 },	-- Grong
								coord = { 46.8, 50.4, ZULDAZAR },
							}),
						},
					}),
					q(54200, {	-- Bring the Base
						sourceQuests = { 54199 },	-- The Needs of the Many
						provider = { "n", 147149 },	-- Morton Cogswald
						coord = { 41.1, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Speak to Morton Cogswalt
								provider = { "n", 147149 },	-- Morton Cogswald
								coord = { 41.0, 70.6, ZULDAZAR },
							}),
							objective(4, {	-- 0/1 Xibalan Ravasaur slain
								provider = { "n", 147310 },	-- Xibalan Ravasaur
								coord = { 42.6, 73.8, ZULDAZAR },
							}),
						},
					}),
					q(54201, {	-- Fit for Grong
						sourceQuests = { 54200 },	-- Bring the Base
						provider = { "n", 147311 },	-- Morton Cogswald
						coord = { 41.1, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Azerite Infused Ore
								providers = {
									{ "i", 165759 },	-- Azerite Infused Ore
									{ "o", 311527 },	-- Crate of Ore
									{ "o", 312307 },	-- Azerite Infused Ore
								},
								coords = {
									{ 32.6, 70.6, ZULDAZAR },
									{ 33.9, 67.8, ZULDAZAR },
									{ 33.9, 69.4, ZULDAZAR },
									{ 34.6, 71.4, ZULDAZAR },
									{ 34.9, 66.9, ZULDAZAR },
									{ 35.3, 69.4, ZULDAZAR },
									{ 35.7, 71.8, ZULDAZAR },
									{ 35.9, 67.9, ZULDAZAR },
									{ 36.4, 70.5, ZULDAZAR },
									{ 36.8, 71.5, ZULDAZAR },
								},
							}),
						},
					}),
					q(54202, {	-- Calibrate the Core
						sourceQuests = { 54200 },	-- Bring the Base
						provider = { "n", 147148 },	-- Megs
						coord = { 41.1, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Embiggifier Core calibrated
								provider = { "i", 165762 },	-- Embiggifier Core
							}),
						},
					}),
					q(54203, {	-- The Embiggining
						sourceQuests = {
							54202,	-- Calibrate the Core
							54201,	-- Fit for Grong
						},
						provider = { "n", 147148 },	-- Megs
						coord = { 41.1, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					q(54204, {	-- Total Temple Destruction
						sourceQuests = { 54203 },	-- The Embiggining
						provider = { "n", 147148 },	-- Megs
						coord = { 41.1, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Umbric's portal used
								provider = { "n", 147511 },	-- Void Portal
							}),
							objective(2, {	-- 0/100% Temple forces destroyed
								providers = {
									{ "n", 147505 },	-- Zandalari War Priest
									{ "n", 147479 },	-- Skykiller Ballista
									{ "n", 147481 },	-- Royal Guardian
									{ "n", 147480 },	-- Horde Grunt
									{ "n", 147474 },	-- Horde Conspirator
								},
							}),
						},
					}),
					q(54205, {	-- A Nice Nap
						sourceQuests = { 54204 },	-- Total Temple Destruction
						provider = { "n", 147519 },	-- Kelsey Steelspark
						coord = { 41.1, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
						qi = 165815,	-- Tranquilizer Dart (PQI!)
						groups = {
							objective(1, {	-- 0/1 Grong tranquilized
								provider = { "n", 147521 },	-- Grong
								coord = { 41.2, 70.6, ZULDAZAR },
							}),
						},
					}),
					q(54206, {	-- The Sleeper Agent
						sourceQuests = { 54205 },	-- A Nice Nap
						provider = { "n", 147519 },	-- Kelsey Steelspark
						coord = { 41.1, 70.6, ZULDAZAR },
						races = ALLIANCE_ONLY,
					}),
					-- BETWEEN THE SLEEPER AGENT AND MISCHIEF MANAGED
					q(54171, {	-- The Abyssal Scepter
						sourceQuests = { 54206 },	-- The Sleeper Agent
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(54169, {	-- The Treasury Heist
						sourceQuests = { 54171 },	-- The Abyssal Scepter
						provider = { "n", 146982 },	-- Lady Jaina Proudmoore
						coord = { 40.6, 70.7, ZULDAZAR },
						maps = { 1348 },	-- Zandalari Treasury
						races = ALLIANCE_ONLY,
						groups = {
							objective(2, {	-- 0/1 Lady Jaina Proudmoore slain
								provider = { "n", 146982 },	-- Lady Jaina Proudmoore
								coord = { 40.6, 70.6, ZULDAZAR },
							}),
						},
					}),
					q(54510, {	-- Mischief Managed
						sourceQuests = { 54169 },	-- The Treasury Heist
						provider = { "n", 146982 },	-- Lady Jaina Proudmoore
						coord = { 40.6, 70.7, ZULDAZAR },
						races = ALLIANCE_ONLY,
						modID = 5,
						groups = {
							i(163339),	-- 7th Legionnaire's Hood (Cloth)
							i(163337),	-- 7th Legionnaire's Amice (Cloth)
							i(163248),	-- 7th Legionnaire's Robes (Cloth)
							i(163380),	-- 7th Legionnaire's Visage (Leather)
							i(163377),	-- 7th Legionnaire's Mantle (Leather)
							i(163251),	-- 7th Legionnaire's Vest (Leather)
							i(163394),	-- 7th Legionnaire's Helm (Mail)
							i(163389),	-- 7th Legionnaire's Monnion (Mail)
							i(163398),	-- 7th Legionnaire's Chainmail (Mail)
							i(163405),	-- 7th Legionnaire's Shoulderplates (Plate)
							i(163410),	-- 7th Legionnaire's Headpiece (Plate)
							i(163418),	-- 7th Legionnaire's Chestguard (Plate)
						},
					}),
					-- BETWEEN MISCHIEF MANAGED AND HE WHO WALKS IN THE LIGHT
					q(54302, {	-- The Fall of Zuldazar
						sourceQuests = { 54510 },	-- Mischief Managed
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
						-- Technically available before turning in this quest, but is the next part of the campaign.
						groups = {
							objective(1, {	-- 0/1 Speak with Mathias Shaw near Proudmoore Keep
								provider = { "n", 147800 },	-- Master Mathias Shaw <Leader of SI:7>
								coord = { 39.2, 77.2, BORALUS },
							}),
						},
					}),
					q(54303, {	-- The March to Nazmir
						sourceQuests = { 54302 },	-- The Fall of Zuldazar
						provider = { "n", 147819 },	-- Blademaster Telaamon
						coord = { 39.1, 77.1, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					-- HE WHO WALKS IN THE LIGHT STARTS HERE
					q(54310, {	-- Repurposing Their Village
						sourceQuests = { 54303 },	-- The March to Nazmir
						provider = { "n", 147842 },	-- Lady Jaina Proudmoore
						coord = { 30.9, 29.5, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Defeat blood trolls within Zalamar
								providers = {
									{ "n", 126807 },	-- Obedient Drudge
									{ "n", 126931 },	-- Warspawn Rider
									{ "n", 127142 },	-- Zalamar Warrior
									{ "n", 126846 },	-- Warspawn Rider
									{ "n", 127060 },	-- Blood Crawg
									{ "n", 127145 },	-- Zalamar Bloodsinger
								},
							}),
						},
					}),
					q(54404, {	-- Dark Iron Machinations
						sourceQuests = { 54303 },	-- The March to Nazmir
						provider = { "n", 147843 },	-- Master Mathias Shaw
						coord = { 30.9, 29.5, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/3 Mole machines signalled
								provider = { "o", 312125 },	-- Dark Iron Mole Machine
								coord = { 32.4, 44.4, NAZMIR },
							}),
						},
					}),
					q(54312, {	-- Fog of War
						sourceQuests = {
							54404,	-- Dark Iron Machinations
							54310,	-- Repurposing Their Village
						},
						provider = { "n", 147844 },	-- Blademaster Telaamon
						coord = { 33.3, 45.9, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Have Brother Pike use the Abyssal Scepter
								provider = { "n", 147846 },	-- Brother Pike
								coord = { 33.6, 47.6, NAZMIR },
							}),
						},
					}),
					q(54407, {	-- Lurking in the Swamp
						sourceQuests = { 54312 },	-- Fog of War
						provider = { "n", 147842 },	-- Lady Jaina Proudmoore
						coord = { 33.6, 47.7, NAZMIR },
						races = ALLIANCE_ONLY,
					}),
					q(54412, {	-- Zul'jan Deluge
						sourceQuests = { 54407 },	-- Lurking in the Swamp
						provider = { "n", 147842 },	-- Lady Jaina Proudmoore
						coord = { 35.7, 68.1, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Command Jaina's Water Elemental
								provider = { "n", 147971 },	-- Water Elemental <Jaina's Elemental>
								coord = { 35.8, 68.0, NAZMIR },
							}),
							objective(2, {	-- 0/50 Enemies slain in Zul'jan ruins
								providers = {
									{ "n", 147991 },	-- Zandalari Warrior
									{ "n", 147992 },	-- Horde Berserker
									{ "n", 148003 },	-- War Guardian
								},
								coords = {
									{ 39.0, 75.8, NAZMIR },
									{ 40.0, 77.2, NAZMIR },
								},
							}),
						},
					}),
					q(54417, {	-- Showing Our Might
						sourceQuests = { 54412 },	-- Zul'jan Deluge
						provider = { "n", 147842 },	-- Lady Jaina Proudmoore
						coord = { 44.2, 78.8, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/12 Zandalari slain
								providers = {
									{ "n", 148016 },	-- Zandalari Witch Doctor
									{ "n", 148017 },	-- Zandalari Prelate
									{ "n", 148018 },	-- Zandalari Bruiser
								},
								coords = {
									{ 45.6, 78.4, NAZMIR },
									{ 48.6, 76.4, NAZMIR },
									{ 47.2, 79.6, NAZMIR },
								},
							}),
						},
					}),
					q(54421, {	-- Taming their Beasts
						sourceQuests = { 54412 },	-- Zul'jan Deluge
						provider = { "n", 147843 },	-- Master Mathias Shaw
						coord = { 44.2, 78.6, NAZMIR },
						races = ALLIANCE_ONLY,
						qi = 166230,	-- Re-Discombobulator (PQI!)
						groups = {
							objective(1, {	-- 0/3 Resting Battlebeast tamed
								provider = { "n", 148013 },	-- Resting Battlebeast
								coord = { 47.2, 79.6, NAZMIR },
							}),
						},
					}),
					q(54418, {	-- The Mech of Death
						sourceQuests = { 54412 },	-- Zul'jan Deluge
						provider = { "n", 147844 },	-- Blademaster Telaamon
						coord = { 44.2, 78.6, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 A.M.O.D. slain
								provider = { "n", 148002 },	-- A.M.O.D. <Gob Squad>
								coord = { 45.6, 72.6, NAZMIR },
							}),
						},
					}),
					q(54441, {	-- Taking the Blood Gate
						sourceQuests = {
							54417,	-- Showing Our Might
							54421,	-- Taming their Beasts
							54418,	-- The Mech of Death
						},
						provider = { "n", 147842 },	-- Lady Jaina Proudmoore
						coord = { 50.4, 84.1, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Ride controlled battlebeast
								provider = { "n", 148073 },	-- Controlled Battlebeast
								coord = { 50.4, 84.8, NAZMIR },
							}),
							objective(2, {	-- 0/100% Blood Gates cleared
								providers = {
									{ "n", 148114 },	-- Zandalari Warrior
									{ "n", 149010 },	-- Zandalari Battlesaur
								},
							}),
							objective(3, {	-- 0/1 Re-Discombobulator
								provider = { "i", 166230 },	-- Re-Discombobulator
							}),
						},
					}),
					q(54459, {	-- He Who Walks in the Light
						sourceQuests = { 54441 },	-- Taking the Blood Gate
						provider = { "n", 147842 },	-- Lady Jaina Proudmoore
						coord = { 50.4, 84.1, NAZMIR },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Re-Discombobulator
								provider = { "i", 166230 },	-- Re-Discombobulator
							}),
						},
					}),
					-- AFTER TIDES OF VENGEANCE
					q(54485, {	-- Battle of Dazar'alor
						sourceQuests = { 54459 },	-- He Who Walks in the Light
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Defeat King Rastakhan in the Battle of Dazar'alor
								provider = { "n", 145616 },	-- King Rastakhan
							}),
						},
					}),
					q(54163, {	-- As the Dust Settles
						sourceQuests = { 54459 },	-- He Who Walks in the Light
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(54183, {	-- Dead Reckoning
						sourceQuests = { 54163 },	-- As the Dust Settles
						provider = { "n", 147885 },	-- Anduin Wrynn
						coord = { 49.2, 85.4, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(55118, {	-- Loose Ends
						sourceQuests = { 54459 },	-- He Who Walks in the Light
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.5, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(55033, {	-- Ashes to Ashvane
						sourceQuests = { 55118 },	-- Loose Ends
						provider = { "n", 150796 },	-- Kelsey Steelspark
						coord = { 80.1, 75.0, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/10 Ashvane Loyalist slain
								providers = {
									{ "n", 150415 },	-- Loyalist Pistoleer <Ashvane Trading Co.>
									{ "n", 150416 },	-- Loyalist Enforcer <Ashvane Trading Co.>
									{ "n", 150417 },	-- Loyalist Overseer <Ashvane Trading Co.>
									{ "n", 150465 },	-- Ashvane Worker <Ashvane Trading Co.>
								},
								coords = {
									{ 78.6, 77.8, TIRAGARDE_SOUND },
									{ 77.8, 76.4, TIRAGARDE_SOUND },
									{ 79.0, 78.8, TIRAGARDE_SOUND },
									{ 78.2, 78.8, TIRAGARDE_SOUND },
								},
							}),
						},
					}),
					q(55117, {	-- Correspondence Conundrum
						sourceQuests = { 55118 },	-- Loose Ends
						provider = { "n", 150796 },	-- Kelsey Steelspark
						coord = { 80.1, 75.0, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(2, {	-- 0/1 Suspiciously Encrypted Letter
								providers = {
									{ "i", 167065 },	-- Suspiciously Encrypted Letter
									{ "o", 322031 },	-- Suspicious Correspondence
								},
								coord = { 79.1, 78.8, TIRAGARDE_SOUND },
							}),
							objective(3, {	-- 0/1 An Annotated Recipe
								providers = {
									{ "i", 167149 },	-- An Annotated Recipe
									{ "o", 322677 },	-- Suspicious Correspondence
								},
								coord = { 77.6, 76.4, TIRAGARDE_SOUND },
							}),
							objective(4, {	-- 0/1 A Pile of Betting Slips
								providers = {
									{ "i", 167151 },	-- A Pile of Betting Slips
									{ "o", 322678 },	-- Suspicious Correspondence
								},
								coord = { 78.0, 76.4, TIRAGARDE_SOUND },
							}),
							objective(5, {	-- 0/1 Ashvane Shipping Record
								providers = {
									{ "i", 167153 },	-- Ashvane Shipping Record
									{ "o", 322679 },	-- Suspicious Correspondence
								},
								coord = { 78.6, 77.8, TIRAGARDE_SOUND },
							}),
							objective(6, {	-- 0/1 Bad Poetry
								providers = {
									{ "i", 167154 },	-- Bad Poetry
									{ "o", 322680 },	-- Suspicious Correspondence
								},
								coord = { 78.2, 79.0, TIRAGARDE_SOUND },
							}),
						},
					}),
					q(55116, {	-- Getting a Clue
						sourceQuests = {
							55033,	-- Ashes to Ashvane
							55117,	-- Correspondence Conundrum
						},
						provider = { "n", 150796 },	-- Kelsey Steelspark
						coord = { 80.1, 75.0, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Haughton Francis slain
								provider = { "n", 150452 },	-- Haughton Francis <Ashvane Trading Co.>
								coord = { 76.8, 75.6, TIRAGARDE_SOUND },
							}),
							objective(2, {	-- 0/1 Ashvane Cipher Ring
								provider = { "i", 167155 },	-- Ashvane Cipher Ring
								coord = { 76.8, 75.6, TIRAGARDE_SOUND },
								cr = 150452,	-- Haughton Francis <Ashvane Trading Co.>
							}),
						},
					}),
					q(55119, {	-- Reporting In!
						sourceQuests = { 55116 },	-- Getting A Clue
						provider = { "n", 150796 },	-- Kelsey Steelspark
						coord = { 80.1, 75.0, TIRAGARDE_SOUND },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Reported in
								provider = { "i", 167102 },	-- A Decrypted Letter from Ashvane
							}),
						},
					}),
					q(55044, {	-- Don't Shoot the Messenger
						sourceQuests = { 55119 },	-- Reporting In!
						provider = { "n", 135614 },	-- Master Mathias Shaw
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Listen to Valeera's Message
								provider = { "n", 150476 },	-- Valeera Sanguinar
								coord = { 69.4, 27.0, BORALUS },
							}),
						},
					}),
					q(55045, {	-- My Brother's Keeper
						sourceQuests = { 55044 },	-- Don't Shoot the Messenger
						provider = { "n", 150574 },	-- Lady Jaina Proudmoore
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Talk to Mathias Shaw to set sail for Theramore
								provider = { "n", 135614 },	-- Master Mathias Shaw <Leader of SI:7>
								coord = { 70.4, 27.0, BORALUS },
							}),
							objective(3, {	-- 0/1 Talk to Mathias Shaw to return to Boralus
								provider = { "n", 150620 },	-- Master Mathias Shaw <Leader of SI:7>
								coord = { 70.2, 41.4, DUSTWALLOW_MARSH },
							}),
							i(252754, {	-- Seaworthy Boralus Bell (DECOR!)
								timeline = { ADDED_11_2_7 },
							}),
						},
					}),
					q(55171, {	-- Spy Versus Spy
						sourceQuests = { 55045 },	-- My Brother's Keeper
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(55087, {	-- The Gathering Storm
						sourceQuests = { 55171 },	-- Spy Versus Spy
						provider = { "n", 135612 },	-- Halford Wyrmbane
						coord = { 69.4, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(55179, {	-- Retaliation Coordination
						sourceQuests = { 55087 },	-- The Gathering Storm
						provider = { "n", 150633 },	-- Lady Jaina Proudmoore
						coord = { 45.3, 62.6, BORALUS },
						races = ALLIANCE_ONLY,
					}),
					q(55088, {	-- Lost in the Field
						sourceQuests = { 55179 },	-- Retaliation Coordination
						provider = { "n", 150637 },	-- Kelsey Steelspark
						coord = { 48.2, 41.4, STORMSONG_VALLEY },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/5 Injured spies healed
								provider = { "n", 150635 },	-- Injured Operative <SI:7>
								coord = { 47.4, 38.2, STORMSONG_VALLEY },
							}),
						},
					}),
					q(55182, {	-- Reassembly Required
						sourceQuests = { 55179 },	-- Retaliation Coordination
						provider = { "n", 150637 },	-- Kelsey Steelspark
						coord = { 48.2, 41.4, STORMSONG_VALLEY },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Salvaged Parts
								provider = { "i", 167216 },	-- Salvaged Parts
								crs = {
									135981,	-- Warfang Lumberjack
									136015,	-- Warfang Miner
									136196,	-- Warfang Peon
									137915,	-- Goblin Shredder
									137936,	-- Goblin Engineer
									138546,	-- Mine Excavator
									150577,	-- Dead Lumberjack
								},
							}),
						},
					}),
					q(55183, {	-- Seeking Higher Ground
						sourceQuests = {
							55088,	-- Lost in the Field
							55182,	-- Reassembly Required
						},
						provider = { "n", 150637 },	-- Kelsey Steelspark
						coord = { 48.2, 41.4, STORMSONG_VALLEY },
						races = ALLIANCE_ONLY,
					}),
					q(55185, {	-- Listen Up!
						sourceQuests = { 55183 },	-- Seeking Higher Ground
						provider = { "n", 150637 },	-- Kelsey Steelspark
						coord = { 52.1, 39.2, STORMSONG_VALLEY },
						races = ALLIANCE_ONLY,
					}),
					q(55089, {	-- Shaw's Shank Redemption
						sourceQuests = { 55185 },	-- Listen Up!
						provider = { "n", 150637 },	-- Kelsey Steelspark
						coord = { 52.1, 39.2, STORMSONG_VALLEY },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Find Mathias Shaw
								provider = { "n", 150640 },	-- Master Mathias Shaw <Leader of SI:7>
								coord = { 48.8, 32.6, STORMSONG_VALLEY },
							}),
							objective(2, {	-- 0/1 Giles Deathstrike slain
								provider = { "n", 150715 },	-- Giles Deathstrike
								coord = { 47.8, 33.8, STORMSONG_VALLEY },
							}),
						},
					}),
					q(55090, {	-- A Gathering of Foes
						sourceQuests = { 55089 },	-- Shaw's Shank Redemption
						provider = { "n", 150640 },	-- Master Mathias Shaw
						coord = { 48.8, 32.8, STORMSONG_VALLEY },
						races = ALLIANCE_ONLY,
					}),
					-- Night Warrior appearance unlock
					q(53849, {	-- Waning Hope
						sourceQuests = { 53847 },	-- On Whispered Winds
						provider = { "n", 146050 },	-- Maiev Shadowsong
						coord = { 86.6, 35.7, STORMWIND_CITY },
						races = ALLIANCE_ONLY,
					}),
					q(53988, {	-- Shores of Fate
						sourceQuests = { 53849 },	-- Waning Hope
						provider = { "n", 146050 },	-- Maiev Shadowsong
						coord = { 86.6, 35.7, STORMWIND_CITY },
						races = ALLIANCE_ONLY,
					}),
					q(53989, {	-- Hope
						sourceQuests = { 53988 },	-- Shores of Fate
						provider = { "n", 146374 },	-- Shandris Feathermoon
						coord = { 11.5, 17.6, ASHENVALE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/1 Elun'tara, Bow of the High Priestess
								providers = {
									{ "i", 165250 },	-- Elun'tara, Bow of the High Priestess
									{ "o", 310603 },	-- Bow of the High Priestess
								},
								coord = { 12.0, 15.4, ASHENVALE },
							}),
							objective(2, {	-- 0/1 Discarded Nightsaber Bridle
								providers = {
									{ "i", 165233 },	-- Discarded Nightsaber Bridle
									{ "o", 310601 },	-- Discarded Nightsaber Bridle
								},
								coord = { 11.3, 13.7, ASHENVALE },
							}),
							objective(3, {	-- 0/1 Ancient Kaldorei Tome
								providers = {
									{ "i", 165232 },	-- Ancient Kaldorei Tome
									{ "o", 310600 },	-- Ancient Kaldorei Tome
								},
								coord = { 9.9, 13.9, ASHENVALE },
							}),
						},
					}),
					q(54041, {	-- No Survivors
						sourceQuests = { 53988 },	-- Shores of Fate
						provider = { "n", 146375 },	-- Sira Moonwarden
						coord = { 11.4, 17.8, ASHENVALE },
						races = ALLIANCE_ONLY,
						groups = {
							objective(1, {	-- 0/8 Veiled Deathstalker slain
								provider = { "n", 146577 },	-- Veiled Deathstalker
								coord = { 30.4, 94.6, DARKSHORE },
							}),
						},
					}),
					q(53990, {	-- In Darkest Night
						sourceQuests = {
							53989,	-- Hope
							54041,	-- No Survivors
						},
						provider = { "n", 146050 },	-- Maiev Shadowsong
						coord = { 86.6, 35.7, STORMWIND_CITY },
						races = ALLIANCE_ONLY,
					}),
					q(54871, {	-- We Are Coming
						sourceQuests = { 53990 },	-- In Darkest Night
						provider = { "n", 149612 },	-- Shandris Feathermoon
						coord = { 69.5, 26.8, BORALUS },
						races = ALLIANCE_ONLY,
					}),
				})),
				n(QUESTS, {
					q(55784, {	-- Payment in Kind
						sourceQuests = {
							55937,	-- Clearing Out the Cache
							54183,	-- Dead Reckoning
						},
						provider = { "n", 150101 },	-- Lady Jaina Proudmoore
						coord = { 40.2, 55.2, NAZJATAR },	-- Nazjatar
						timeline = { ADDED_8_2_0 },
						races = ALLIANCE_ONLY,
						lvl = 120,
					}),
					q(55783, {	-- Stay of Execution
						sourceQuest = 55784,	-- Payment in Kind
						provider = { "n", 107574 },	-- Anduin Wrynn
						coord = { 85.7, 31.7, STORMWIND_CITY },
						timeline = { ADDED_8_2_0 },
						maps = { 1479 },	-- Baine Rescue (Scenario)
						races = ALLIANCE_ONLY,
						lvl = 120,
						groups = {
							objective(1, {	-- 0/1 Speak with Jaina
								provider = { "n", 153616 },	-- Lady Jaina Proudmoore
								coord = { 85.6, 31.8, STORMWIND_CITY },
							}),
						},
					}),
				}),
				n(QUESTS, sharedData({ timeline = { ADDED_8_2_5 } }, {
					q(56494, {	-- The Eve of Battle
						sourceQuests = { 55783 },	-- Stay of Execution
						provider = { "n", 135614 },	-- Master Mathias Shaw
						coord = { 70.5, 27.0, BORALUS },
						races = ALLIANCE_ONLY,
						lvl = 120,
						groups = {
							objective(1, {	-- 0/1 Listen to Mathias Shaw
								provider = { "n", 155788 },	-- Master Mathias Shaw <Leader of SI:7>
								coord = { 54.0, 42.4, DUROTAR },
							}),
							objective(2, {	-- 0/1 Teleport taken from 7th Legion Magus
								provider = { "n", 155931 },	-- 7th Legion Magus
								coord = { 70.4, 26.6, BORALUS },
							}),
						},
					}),
					q(56719, {	-- This Ain't Mine
						sourceQuests = { 56494 },	-- The Eve of Battle
						provider = { "n", 155784 },	-- Anduin Wrynn
						coord = { 54.0, 42.6, DUROTAR },
						races = ALLIANCE_ONLY,
						lvl = 120,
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
							objective(5, {	-- 0/1 Ride the gryphon to the front line
								provider = { "n", 156047 },	-- Wildhammer Gryphon
								coord = { 52.2, 40.0, DUROTAR },
							}),
							objective(6, {	-- 0/1 Speak with Anduin Wrynn
								provider = { "n", 155784 },	-- Anduin Wrynn <King of Stormwind>
								coord = { 54.0, 42.4, DUROTAR },
							}),
						},
					}),
					q(56979, {	-- Saving the Siege
						sourceQuests = { 56719 },	-- This Ain't Mine
						provider = { "n", 155784 },	-- Anduin Wrynn
						coord = { 41.7, 56.2, 1535 },	-- Durotar (instanced version)
						races = ALLIANCE_ONLY,
						lvl = 120,
					}),
					q(56980, {	-- Already Among Us
						sourceQuests = { 56719 },	-- This Ain't Mine
						provider = { "n", 155784 },	-- Anduin Wrynn
						coord = { 41.7, 56.2, 1535 },	-- Durotar (instanced version)
						races = ALLIANCE_ONLY,
						lvl = 120,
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
					q(56981, {	-- Strategic Deployment
						sourceQuests = { 56719 },	-- This Ain't Mine
						provider = { "n", 155784 },	-- Anduin Wrynn
						coord = { 41.7, 56.2, 1535 },	-- Durotar (instanced version)
						races = ALLIANCE_ONLY,
						lvl = 120,
						groups = {
							objective(1, {	-- 0/1 Speak with Jaina Proudmoore
								provider = { "n", 155785 },	-- Lady Jaina Proudmoore
								coord = { 54.0, 42.4, DUROTAR },
							}),
							objective(2, {	-- 0/1 Speak with Mayla Highmountain
								provider = { "n", 156120 },	-- Mayla Highmountain <High Chieftain>
								coord = { 76.2, 29.4, THUNDER_BLUFF },
							}),
							objective(3, {	-- 0/1 Speak with Shandris Feathermoon
								provider = { "n", 155926 },	-- Shandris Feathermoon <General of the Sentinel Army>
								coord = { 54.0, 42.4, DUROTAR },
							}),
						},
					}),
					q(56982, {	-- Before the Gates of Orgrimmar
						sourceQuests = {
							56980,	-- Already Among Us
							56979,	-- Saving the Siege
							56981,	-- Strategic Deployment
						},
						provider = { "n", 155784 },	-- Anduin Wrynn
						coord = { 41.7, 56.2, 1535 },	-- Durotar (instanced version)
						races = ALLIANCE_ONLY,
						lvl = 120,
						groups = {
							objective(1, {	-- 0/1 Speak with Anduin to begin the battle
								provider = { "n", 155784 },	-- Anduin Wrynn <King of Stormwind>
								coord = { 54.0, 42.4, DUROTAR },
							}),
						},
					}),
					q(56993, {	-- The Price of Victory
						sourceQuests = { 56982 },	-- Before the Gates of Orgrimmar
						provider = { "n", 155785 },	-- Lady Jaina Proudmoore
						coord = { 36.0, 64.0, 1535 },	-- Durotar (instanced version)
						races = ALLIANCE_ONLY,
						lvl = 120,
						groups = {
							objective(1, {	-- 0/1 Speak with Genn Greymane
								provider = { "n", 156121 },	-- Genn Greymane <King of Gilneas>
								coord = { 41.6, 56.0, DUROTAR },
							}),
						},
					}),
					q(57002, {	-- Old Soldier
						sourceQuests = { 56993 },	-- The Price of Victory
						provider = { "n", 155785 },	-- Lady Jaina Proudmoore
						coord = { 36.0, 64.0, 1535 },	-- Durotar (instanced version)
						races = ALLIANCE_ONLY,
						lvl = 120,
						groups = {
							objective(1, {	-- 0/1 High Overlord Saurfang honored
								provider = { "n", 156180 },	-- Varok Saurfang
								coord = { 50.2, 76.6, ORGRIMMAR },
							}),
						},
					}),
				})),
			},
		}),
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	n(WAR_EFFORT, {
		n(WAR_CAMPAIGN_ALLIANCE, {
			n(QUESTS, {
				q(53470),	-- Vol'dun - Alliance - landed in Vol'Dun while doing the war campaign. First zone landing
				q(51242),	-- Vol'dun - Alliance - planted the Alliance banner
				q(51396),	-- Vol'dun - Alliance - watched Vorrik place the first keystone on the pedestal in the Sanctuary of the Devoted
				q(53384),	-- Zuldazar - Alliance - war campaign trigger in Castaway Encampment. Probably a zone phase controller
			}),
		}),
	}),
}));
