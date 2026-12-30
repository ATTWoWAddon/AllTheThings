---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local REQUIRES_CACHIAL_DESCRIPTION = createLocalizationString({
	readable = "Requires Cachial.",
	constant = "REQUIRES_CACHIAL_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Cachial.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要“卡奇亚尔理解”。",
		-- TODO: tw = "",
	},
});
local REQUIRES_DEALIC_UNDERSTANDING_DESCRIPTION = createLocalizationString({
	readable = "Requires Dealic Understanding.",
	constant = "REQUIRES_DEALIC_UNDERSTANDING_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Dealic Understanding.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要“迪亚利克理解”。",
		-- TODO: tw = "",
	},
});
local REQUIRES_ALTONIAN_UNDERSTANDING_DESCRIPTION = createLocalizationString({
	readable = "Requires Altonian Understanding.",
	constant = "REQUIRES_ALTONIAN_UNDERSTANDING_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Altonian Understanding.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要“阿尔托尼亚理解”。",
		-- TODO: tw = "",
	},
});
local REQUIRES_AEALIC_UNDERSTANDING_DESCRIPTION = createLocalizationString({
	readable = "Requires Aealic Understanding.",
	constant = "REQUIRES_AEALIC_UNDERSTANDING_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Aealic Understanding.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要“艾亚利克理解”。",
		-- TODO: tw = "",
	},
});
local REQUIRES_TREBALIM_UNDERSTANDING_DESCRIPTION = createLocalizationString({
	readable = "Requires Trebalim Understanding.",
	constant = "REQUIRES_TREBALIM_UNDERSTANDING_DESCRIPTION",
	export = true,
	text = {
		en = "Requires Trebalim Understanding.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要“特雷巴林理解”。",
		-- TODO: tw = "",
	},
});
local THIS_ITEM_IS_ONLY_AVAILABLE_AFTER_COMPLETING_THE_DESCRIPTION = createLocalizationString({
	readable = "This item is only available after completing the Daily Quest: Materials of Creation (64...",
	constant = "THIS_ITEM_IS_ONLY_AVAILABLE_AFTER_COMPLETING_THE_DESCRIPTION",
	export = true,
	text = {
		en = "This item is only available after completing the Daily Quest: Materials of Creation (64717) or Hallow Efforts (64579).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品仅在完成日常任务：造物材料（64717）或空洞的价值（64579）后可用。",
		-- TODO: tw = "",
	},
});
local VERY_SPECIFIC_POSITIONING_FACE_TOWARDS_THE_CENTER_OF_DESCRIPTION = createLocalizationString({
	readable = "Very specific positioning. Face towards the center of the orb.",
	constant = "VERY_SPECIFIC_POSITIONING_FACE_TOWARDS_THE_CENTER_OF_DESCRIPTION",
	export = true,
	text = {
		en = "Very specific positioning. Face towards the center of the orb.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "站位要求非常精确。面向宝珠的中心。",
		-- TODO: tw = "",
	},
});
local THIS_ITEM_IS_ONLY_AVAILABLE_AFTER_COMPLETING_THE_6A77C_DESCRIPTION = createLocalizationString({
	readable = "This item is only available after completing the Daily Quest: Overgrown Story (64785) o...",
	constant = "THIS_ITEM_IS_ONLY_AVAILABLE_AFTER_COMPLETING_THE_6A77C_DESCRIPTION",
	export = true,
	text = {
		en = "This item is only available after completing the Daily Quest: Overgrown Story (64785) or Trappings of Success(64854).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品仅在完成日常任务：覆草故事（64785）或成功的陷阱（64854）后可用。",
		-- TODO: tw = "",
	},
});
local ONLY_AVAILABLE_AFTER_HANOAS_QUESTLINE_DESCRIPTION = createLocalizationString({
	readable = "Only Available after Hanoas Questline",
	constant = "ONLY_AVAILABLE_AFTER_HANOAS_QUESTLINE_DESCRIPTION",
	export = true,
	text = {
		en = "Only Available after Hanoas Questline",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "仅在完成哈诺亚斯任务线后可用。",
		-- TODO: tw = "",
	},
});

local CYPHER = 1979;

maproot(SHADOWLANDS, ZERETH_MORTIS, {
	timeline = { ADDED_9_2_0 },
	groups = {
		header(HEADERS.Achievement, 15402, {	-- Cypher of the First Ones
			n(ACHIEVEMENTS, {
				ach(15542),	-- Apocopocolypse Now
				ach(15402, {	-- Cyphers of the First Ones
					recipe(365040, {	-- Pale Regal Cervid
						timeline = { REMOVED_11_0_2 },	-- No longer auto-receiving the recipe??
					}),
					i(189455, {	-- Schematic: Pale Regal Cervid
						timeline = { ADDED_11_0_2 },	-- Added few years later as a fix for not auto-receiving the recipe
					}),
					crit(1, {	-- All Metrial Cyphers
						_noautomation = true,
					}),
					crit(2, {	-- All Aelic Cyphers
						_noautomation = true,
					}),
					crit(3, {	-- All Dealic Cyphers
						_noautomation = true,
					}),
					crit(4, {	-- All Trebalim Cyphers
						_noautomation = true,
					}),
				}),
				ach(15508, {	-- Fashion of the First Ones
					sym = {{ "achievement_criteria" }},
					groups = {
						i(190182, {	-- Lovely Regal Pocopoc
							questID = 65600,
						}),
					},
				}),
				ach(15509, {	-- Tales of the Exile
					sym = {{ "achievement_criteria" }},
				}),
			}),
			n(QUESTS, {
				q(64861, {	-- Kismetric Disc
					sourceQuests = { 64230 },	-- Cyphers of the First Ones
					qs = 187792,	-- Kismetric Disc (QS!)
					groups = {
						i(190062, {	-- Wicked Pocopoc
							questID = 65530,
						}),
					},
				}),
				q(65674, {	-- What Is This Thing?
					sourceQuests = { 64230 },	-- Cyphers of the First Ones
					qs = 190579,	-- Unformed Essence (QS!)
				}),
				q(66579, {	-- Sounds of Healing
					sourceQuests = { 65219 },	-- Jiro to Hero
					qs = 192444,	-- Resonating Disc (QS!)
					timeline = { ADDED_9_2_5 },
				}),
				-- Puzzle Quests
				q(65460, {	-- Your First Cantaric Protolock
					description = REQUIRES_CACHIAL_DESCRIPTION,
					sourceQuests = { 64230 },	-- Cyphers of the First Ones
					provider = { "n", 177958 },	-- Firim
					coord = { 34.6, 48.1, ZERETH_MORTIS },
				}),
				q(65461, {	-- Your First Mezzonic Protolock
					sourceQuests = { 65460 },	-- Your First Mezzonic Protolock
					provider = { "n", 177958 },	-- Firim
					coord = { 34.6, 48.1, ZERETH_MORTIS },
				}),
				q(65466, {	-- Your First Fugueal Protolock
					sourceQuests = { 65461 },	-- Your First Mezzonic Protolock
					provider = { "n", 177958 },	-- Firim
					coord = { 34.6, 48.1, ZERETH_MORTIS },
				}),
				-- Cypher Research
				q(65431, {	-- Further Research: Aealic
					sourceQuests = { 64230 },	-- Cyphers of the First Ones
					provider = { "n", 181397 },	-- Cypher Console
					coord = { 33.8, 49.4, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Aealic advancements investigated
							provider = { "n", 184642 },	-- Aealic
						}),
					},
				}),
				q(65432, {	-- Further Research: Dealic
					sourceQuests = { 65431 },	-- Further Research: Aealic
					provider = { "n", 177958 },	-- Firim
					coord = { 33.8, 49.4, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Dealic advancements investigated
							provider = { "n", 184643 },	-- Dealic
						}),
					},
				}),
				q(65433, {	-- Further Research: Trebalim
					sourceQuests = { 65432 },	-- Further Research: Dealic
					provider = { "n", 181397 },	-- Cypher Console
					coord = { 33.8, 49.4, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Trebalim advancements investigated
							provider = { "n", 184644 },	-- Trebalim
						}),
					},
				}),
				q(65700, {	-- Core Control
					description = REQUIRES_DEALIC_UNDERSTANDING_DESCRIPTION,
					sourceQuests = { 64230 },	-- Cyphers of the First Ones
					provider = { "n", 177958 },	-- Firim
					coord = { 34.2, 48.7, ZERETH_MORTIS },
				}),
				-- Hanoa Questline (Terrace of Formation)
				q(64772, {	-- Broken Circle
					description = REQUIRES_ALTONIAN_UNDERSTANDING_DESCRIPTION,
					sourceQuests = { 65431 },	-- Further Research: Aealic
					provider = { "n", 181091 },	-- Hanoa the Exile
					coord = { 40.1, 42.1, ZERETH_MORTIS },
				}),
				q(64773, {	-- A Jiro Guide to Not Being Eaten
					sourceQuests = { 64772 },	-- Broken Circle
					provider = { "n", 181098 },	-- Olea Pau
					coord = { 38.0, 39.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/100% Devourers slain
							providers = {
								{ "n", 181110 },	-- Scavenging Mite
								{ "n", 181108 },	-- Insatiable Breaker
								{ "n", 181146 },	-- Warped Goliath
							},
							coords = {
								{ 39.0, 40.4, ZERETH_MORTIS },
								{ 37.4, 35.4, ZERETH_MORTIS },
								{ 38.6, 31.0, ZERETH_MORTIS },
							},
						}),
					},
				}),
				q(64713, {	-- Picking Up the Pieces... Literally
					sourceQuests = { 64772 },	-- Broken Circle
					provider = { "n", 180919 },	-- Olea Novi
					coord = { 36.7, 37.7, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/30 Orb Fragment
							providers = {
								{ "i", 187615 },	-- Orb Fragment
								{ "o", 375178 },	-- Orb Fragments
								{ "o", 375180 },	-- Orb Fragments
								{ "o", 375179 },	-- Orb Fragments
								{ "o", 370514 },	-- Orb Fragments
								{ "o", 370515 },	-- Orb Fragments
								{ "o", 370177 },	-- Orb Fragments
							},
							coords = {
								{ 37.9, 33.6, ZERETH_MORTIS },
								{ 38.4, 40.7, ZERETH_MORTIS },
								{ 39.1, 38.4, ZERETH_MORTIS },
								{ 40.6, 36.1, ZERETH_MORTIS },
								{ 36.8, 37.7, ZERETH_MORTIS },
								{ 37.3, 35.2, ZERETH_MORTIS },
								{ 39.0, 34.0, ZERETH_MORTIS },
								{ 39.0, 37.4, ZERETH_MORTIS },
								{ 40.9, 38.5, ZERETH_MORTIS },
							},
						}),
					},
				}),
				q(65370, {	-- Gut Check
					sourceQuests = { 64772 },	-- Broken Circle
					provider = { "n", 181102 },	-- Olea Manu
					coord = { 38.2, 35.3, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Crescendal
							provider = { "i", 189450 },	-- Crescendal
							crs = {
								181108,	-- Insatiable Breaker
								181109,	-- Voracious Stalker
								181287,	-- Gorged Runefeaster
							},
						}),
					},
				}),
				q(64775, {	-- Mawdified Behavior
					sourceQuests = {
						64773,	-- A Jiro Guide to Not Being Eaten
						64713,	-- Picking Up the Pieces... Literally
						65370,	-- Gut Check
					},
					provider = { "n", 180984 },	-- Hanoa the Exile
					coord = { 39.5, 31.9, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 The Unraveller slain
							provider = { "n", 181145 },	-- The Unraveller
							coord = { 38.4, 30.4, ZERETH_MORTIS },
						}),
						objective(2, {	-- 0/1 Black Steel Fragment
							provider = { "i", 189493 },	-- Black Steel Fragment
							coord = { 38.4, 30.4, ZERETH_MORTIS },
							cr = 181145,	-- The Unraveller
						}),
					},
				}),
				q(64739, {	-- Zovaal's Grasp
					sourceQuests = { 64775 },	-- Mawdified Behavior
					provider = { "n", 184469 },	-- Hanoa the Exile
					coord = { 39.4, 32.2, ZERETH_MORTIS },
				}),
				q(64778, {	-- Rift Recon
					sourceQuests = { 64739 },	-- Zovaal's Grasp
					provider = { "n", 181170 },	-- Olea Manu
					coord = { 42.7, 31.6, ZERETH_MORTIS },
				}),
				q(64780, {	-- Mawsteel, Maw Problems
					sourceQuests = { 64739 },	-- Zovaal's Grasp
					provider = { "n", 181177 },	-- Olea Novi
					coord = { 42.6, 31.6, ZERETH_MORTIS },
				}),
				q(64779, {	-- Pound of Flesh
					sourceQuests = { 64739 },	-- Zovaal's Grasp
					provider = { "n", 181174 },	-- Olea Pau
					coord = { 42.3, 31.5, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/30 Warped Flesh
							provider = { "i", 187950 },	-- Warped Flesh
							coord = { 45.8, 23.5, ZERETH_MORTIS },
							crs = {
								181111,	-- The Cosmic Hungerer
								181112,	-- Warped Mastermind
								181113,	-- Warped Orb Smasher
								181114,	-- Warped Pack Hunter
								181115,	-- Engorged Mite
								181116,	-- Dematerializing Worldeater
								182798,	-- Twisted Warpcrafter
								183535,	-- Warped Goliath
								183538,	-- Warped Stalker
							},
						}),
					},
				}),
				q(65219, {	-- Jiro to Hero
					sourceQuests = {
						64778,	-- Rift Recon
						64780,	-- Mawsteel, Maw Problems
						64779,	-- Pound of Flesh
					},
					provider = { "n", 180989 },	-- Hanoa the Exile
					coord = { 42.7, 31.4, ZERETH_MORTIS },
				}),
				-- Glimmercane Questline
				q(64641, {	-- Mysterious Greenery
					description = [[~L.REQUIRES_SORPRANIAN_UNDERSTANDING_DESCRIPTION]],
					sourceQuests = { 65432 },	-- Further Research: Dealic
					provider = { "n", 180799 },	-- Glimmercane
					coord = { 55.3, 64.4, ZERETH_MORTIS },
				}),
				q(64642, {	-- Clearing the Ruins
					sourceQuests = { 64641 },	-- Mysterious Greenery
					provider = { "n", 179900 },	-- Koh Shira
					coord = { 60.5, 70.0, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/15 Untamed enemies slain
							providers = {
								{ "n", 179005 },	-- Annelid Mudborer
								{ "n", 180826 },	-- Forgotten Geomental
								{ "n", 181223 },	-- Gaiagantic
								{ "n", 184660 },	-- Adrift Core
								{ "n", 179007 },	-- Overgrown Geomental
								{ "n", 179961 },	-- Forgotten Defender
								{ "n", 181075 },	-- Annelid Mudborer
								{ "n", 181980 },	-- Forgotten Geomental
								{ "n", 179959 },	-- Aged Mauler
								{ "n", 179962 },	-- Annelid Roamer
								{ "n", 181221 },	-- Bygone Geomental
								{ "n", 182374 },	-- Time-Scarred Geomental
							},
						}),
					},
				}),
				q(64643, {	-- Scavenging A Solution
					sourceQuests = { 64641 },	-- Mysterious Greenery
					provider = { "n", 179923 },	-- Koh Riva
					coord = { 60.5, 70.1, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/8 Automa Internals
							providers = {
								{ "i", 187131 },	-- Automa Internals
								{ "o", 370353 },	-- Abandoned Automa
								{ "o", 370352 },	-- Abandoned Automa
								{ "o", 370082 },	-- Abandoned Automa
							},
							coords = {
								{ 58.9, 75.4, ZERETH_MORTIS },
								{ 62.6, 68.1, ZERETH_MORTIS },
								{ 63.9, 71.7, ZERETH_MORTIS },
								{ 60.4, 74.8, ZERETH_MORTIS },
								{ 61.2, 70.3, ZERETH_MORTIS },
								{ 61.9, 72.9, ZERETH_MORTIS },
								{ 63.2, 69.3, ZERETH_MORTIS },
								{ 60.0, 75.8, ZERETH_MORTIS },
								{ 62.0, 74.5, ZERETH_MORTIS },
								{ 62.9, 73.4, ZERETH_MORTIS },
							},
						}),
					},
				}),
				q(64644, {	-- A Splash of the Eternal
					sourceQuests = {
						64642,	-- Clearing the Ruins
						64643,	-- Scavenging A Solution
					},
					provider = { "n", 180702 },	-- Glimmercane
					coord = { 60.7, 69.8, ZERETH_MORTIS },
					groups = {
						objective(1, {	-- 0/1 Speak to Glimmercane
							provider = { "n", 180776 },	-- Glimmercane
							coord = { 60.2, 72.2, ZERETH_MORTIS },
						}),
						objective(3, {	-- 0/1 Eternal Water
							providers = {
								{ "i", 187925 },	-- Eternal Water
								{ "o", 373440 },	-- Eternal Water
							},
							coord = { 60.1, 72.3, ZERETH_MORTIS },
						}),
					},
				}),
				q(64645, {	-- Moment of Truth
					sourceQuests = { 64644 },	-- A Splash of the Eternal
					provider = { "n", 179900 },	-- Koh Shira
					coord = { 60.5, 70.1, ZERETH_MORTIS },
				}),
				q(64646, {	-- Ramping Up
					sourceQuests = { 64645 },	-- Moment of Truth
					provider = { "n", 180797 },	-- Koh Shira
					coord = { 63.2, 73.1, ZERETH_MORTIS },
				}),
				q(64647, {	-- Strange Gears
					sourceQuests = { 64645 },	-- Moment of Truth
					provider = { "o", 375021 },	-- Perished Automa
					coord = { 29.3, 15.3, 2027 },
					qi = 187620,	-- Winding Seed (PQI!)
					groups = {
						objective(1, {	-- 0/3 Winding Seed
							provider = { "i", 187619 },	-- Winding Seed
							crs = {
								180819,	-- Forgotten Caretaker
								180932,	-- Aged Mauler
							},
						}),
					},
				}),
				q(64648, {	-- Reap What We Have Sown
					sourceQuests = {
						64646,	-- Ramping Up
						64647,	-- Strange Gears
					},
					provider = { "n", 180800 },	-- Koh Shira
					coord = { 39.3, 55.5, 2027 },
					groups = {
						objective(1, {	-- 0/1 Charged Constructor slain
							provider = { "n", 180777 },	-- Charged Constructor
						}),
						i(190985),	-- Crystallic Cryptic Mask
						i(190991),	-- Crystallic Enigmatic Epaulets
						i(190997),	-- Crystallic Numerus Crown
						i(190979),	-- Crystallic Oracular Smock
						i(190984),	-- Nova Cryptic Mask
						i(190990),	-- Nova Enigmatic Epaulets
						i(190996),	-- Nova Numerus Crown
						i(190978),	-- Nova Oracular Smock
						i(190983),	-- Scouring Cryptic Mask
						i(190989),	-- Scouring Enigmatic Epaulets
						i(190995),	-- Scouring Numerus Crown
						i(190977),	-- Scouring Oracular Smock
					},
				}),
			}),
			n(TREASURES, {
				-- Concordances
				o(373583, {	-- Tranquil Concordance
					description = REQUIRES_AEALIC_UNDERSTANDING_DESCRIPTION,
					coord = { 38.9, 48.5, ZERETH_MORTIS },
					questID = 65212,
				}),
				o(373553, {	-- Tranquil Concordance
					description = REQUIRES_AEALIC_UNDERSTANDING_DESCRIPTION,
					coord = { 32.2, 62.9, ZERETH_MORTIS },
					questID = 64940,
				}),
				o(373580, {	-- Tranquil Concordance
					description = REQUIRES_AEALIC_UNDERSTANDING_DESCRIPTION,
					coord = { 49.3, 71.6, ZERETH_MORTIS },
					questID = 65209,
				}),
				o(373586, {	-- Tranquil Concordance
					description = REQUIRES_AEALIC_UNDERSTANDING_DESCRIPTION,
					coord = { 60.2, 47.1, ZERETH_MORTIS },
					questID = 65215,
				}),
				o(373587, {	-- Excitable Concordance
					description = REQUIRES_DEALIC_UNDERSTANDING_DESCRIPTION,
					coord = { 50.4, 51.0, ZERETH_MORTIS },
					questID = 65216,
				}),
				o(373584, {	-- Excitable Concordance
					description = REQUIRES_DEALIC_UNDERSTANDING_DESCRIPTION,
					coord = { 39.0, 31.3, ZERETH_MORTIS },
					questID = 65213,
				}),
				o(373562, {	-- Excitable Concordance
					description = REQUIRES_DEALIC_UNDERSTANDING_DESCRIPTION,
					coord = { 31.7, 54.6, ZERETH_MORTIS },
					questID = 65179,
				}),
				o(373581, {	-- Excitable Concordance
					description = REQUIRES_DEALIC_UNDERSTANDING_DESCRIPTION,
					coord = { 64.6, 60.4, ZERETH_MORTIS },
					questID = 65210,
				}),
				o(373585, {	-- Mercurial Concordance
					description = REQUIRES_TREBALIM_UNDERSTANDING_DESCRIPTION,
					coord = { 39.8, 25.7, ZERETH_MORTIS },
					questID = 65214,
				}),
				o(373588, {	-- Mercurial Concordance
					description = REQUIRES_TREBALIM_UNDERSTANDING_DESCRIPTION,
					coord = { 64.3, 24.0, ZERETH_MORTIS },
					questID = 65217,
				}),
				o(373582, {	-- Mercurial Concordance
					description = REQUIRES_TREBALIM_UNDERSTANDING_DESCRIPTION,
					coord = { 51.6, 91.3, ZERETH_MORTIS },
					questID = 65211,
				}),
				o(373563, {	-- Mercurial Concordance
					description = REQUIRES_TREBALIM_UNDERSTANDING_DESCRIPTION,
					coord = { 35.0, 71.5, ZERETH_MORTIS },
					questID = 65180,
				}),
				-- Firim
				o(375973, {	-- Firim in Exile, Part 1
					coord = { 35.7, 55.4, ZERETH_MORTIS },
					questID = 65739,
					groups = {
						i(189575),	-- Firim in Exile, Part 1
					},
				}),
				o(375982, {	-- Firim in Exile, Part 2
					coord = { 41.8, 62.4, ZERETH_MORTIS },
					questID = 65741,
					groups = {
						i(189576),	-- Firim in Exile, Part 2
					},
				}),
				o(375983, {	-- Firim in Exile, Part 3
					coord = { 37.5, 46.1, ZERETH_MORTIS },
					questID = 65742,
					groups = {
						i(189578),	-- Firim in Exile, Part 3
					},
				}),
				o(375984, {	-- Firim in Exile, Part 4
					coord = { 49.9, 76.6, ZERETH_MORTIS },
					questID = 65743,
					groups = {
						i(189579),	-- Firim in Exile, Part 4
					},
				}),
				o(375985, {	-- Firim in Exile, Part 5
					coord = { 39.0, 31.1, ZERETH_MORTIS },
					questID = 65744,
					groups = {
						i(189580),	-- Firim in Exile, Part 5
					},
				}),
				o(375986, {	-- Firim in Exile, Part 6
					coord = { 67.4, 25.2, ZERETH_MORTIS },
					questID = 65745,
					groups = {
						i(189581),	-- Firim in Exile, Part 6
					},
				}),
				o(375987, {	-- Firim in Exile, Part 7
					coord = { 64.8, 33.6, ZERETH_MORTIS },
					questID = 65746,
					groups = {
						i(189582),	-- Firim in Exile, Part 7
					},
				}),
				o(375988, {	-- Firim in Exile, Epilogue
					coord = { 34.3, 48.8, ZERETH_MORTIS },
					questID = 65747,
					groups = {
						i(189753),	-- Firim in Exile, Epilogue
					},
				}),
			}),
			n(TREASURES, sharedData({ isDaily = true }, {	-- Puzzle Chests
				o(375062, {	-- Cantaric Cache
					coords = {
						{ 48.7, 87.5, ZERETH_MORTIS },
						{ 55.0, 48.0, ZERETH_MORTIS },
						{ 56.0, 79.6, ZERETH_MORTIS },
					},
					questID = 65318,
				}),
				o(373474, {	-- Cantaric Cache
					coords = {
						{ 43.7, 21.7, ZERETH_MORTIS },
						{ 53.0, 45.4, ZERETH_MORTIS },
						{ 53.1, 45.5, ZERETH_MORTIS },
						{ 65.6, 40.9, ZERETH_MORTIS },
					},
					questID = 65094,
				}),
				o(375069, {	-- Cantaric Cache
					coords = {
						{ 44.7, 76.1, ZERETH_MORTIS },
						{ 44.2, 90.1, ZERETH_MORTIS },
					},
					questID = 65323,
				}),
				o(375068, {	-- Fugueal Cache
					coords = {
						{ 38.5, 35.5, ZERETH_MORTIS },
						{ 42.3, 68.8, ZERETH_MORTIS },
						{ 39.2, 46.7, ZERETH_MORTIS },
					},
					questID = 65322,
				}),
				o(375061, {	-- Fugueal Cache
					coords = {
						{ 44.3, 30.9, ZERETH_MORTIS },
						{ 59.7, 22.8, ZERETH_MORTIS },
					},
					questID = 65317,
				}),
				o(373473, {	-- Fugueal Cache
					coords = {
						{ 57.5, 65.8, ZERETH_MORTIS },
						{ 63.1, 37.4, ZERETH_MORTIS },
						{ 47.1, 77.2, ZERETH_MORTIS },
						{ 46.0, 64.5, ZERETH_MORTIS },
					},
					questID = 65093,
				}),
				o(375067, {	-- Glissandian Cache
					coords = {
						{ 40.0, 72.9, ZERETH_MORTIS },
						{ 33.8, 54.3, ZERETH_MORTIS },
						{ 44.7, 50.5, ZERETH_MORTIS },
					},
					questID = 65321,
				}),
				o(373472, {	-- Glissandian Cache
					coords = {
						{ 58.9, 36.4, ZERETH_MORTIS },
						{ 41.8, 31.3, ZERETH_MORTIS },
					},
					questID = 65092,
				}),
				o(375060, {	-- Glissandian Cache
					coords = {
						{ 38.5, 35.5, ZERETH_MORTIS },
						{ 56.0, 84.1, ZERETH_MORTIS },
						{ 56.6, 61.4, ZERETH_MORTIS },
					},
					questID = 65316,
				}),
				o(373471, {	-- Mezzonic Cache
					coords = {
						{ 39.3, 60.4, ZERETH_MORTIS },
						{ 55.7, 50.0, ZERETH_MORTIS },
						{ 52.2, 72.1, ZERETH_MORTIS },
					},
					questID = 65091,
				}),
				o(375066, {	-- Mezzonic Cache
					coords = {
						{ 38.5, 35.5, ZERETH_MORTIS },
						{ 43.6, 40.3, ZERETH_MORTIS },
						{ 50.0, 30.5, ZERETH_MORTIS },
					},
					questID = 65320,
				}),
				o(375059, {	-- Mezzonic Cache
					coords = {
						{ 35.8, 59.1, ZERETH_MORTIS },
					},
					questID = 65315,
				}),
				o(370494, {	-- Toccatian Cache
					coords = {
						{ 46.8, 67.0, ZERETH_MORTIS },
						{ 37.0, 46.5, ZERETH_MORTIS },
						{ 34.6, 68.8, ZERETH_MORTIS },
					},
					questID = 64972,
				}),
				o(375058, {	-- Toccatian Cache
					coords = {
						{ 53.2, 86.9, ZERETH_MORTIS },
					},
					questID = 65314,
				}),
				o(375064, {	-- Toccatian Cache
					coords = {
						{ 67.8, 27.4, ZERETH_MORTIS },
						{ 65.6, 47.6, ZERETH_MORTIS },
						{ 64.3, 63.3, ZERETH_MORTIS },
					},
					questID = 65319,
				}),
			})),
			n(VENDORS, {
				n(177958, {	-- Firim
					i(187908, {	-- Firim's Spare Forge-Tap
						description = THIS_ITEM_IS_ONLY_AVAILABLE_AFTER_COMPLETING_THE_DESCRIPTION,
						groups = {
							i(187527),	-- Aeon Matrix
							i(187788, {	-- Aetheric Lattice
								coord = { 53.0, 29.1, ZERETH_MORTIS },
							}),
							i(187891, {	-- Empyrean Essence
								coords = {
									{ 44.8, 76.5, ZERETH_MORTIS },
									{ 46.3, 68.4, ZERETH_MORTIS },
								},
							}),
							i(187894, {	-- Energized Firmament
								coord = { 53.1, 28.9, ZERETH_MORTIS },
							}),
							i(187885, {	-- Honeycombed Lattice
								coord = { 64.3, 59.2, ZERETH_MORTIS },
							}),
							i(187892, {	-- Incorporeal Sand
								coords = {
									{ 39.3, 34.6, ZERETH_MORTIS },
									{ 41.0, 38.8, ZERETH_MORTIS },
									{ 46.9, 65.0, ZERETH_MORTIS },
									{ 56.9, 52.1, ZERETH_MORTIS },
									{ 62.4, 57.6, ZERETH_MORTIS },
								},
							}),
							i(187879, {	-- Pollinated Extraction
								coord = { 62.8, 68.2, ZERETH_MORTIS },
							}),
							i(190129, {	-- Serene Pigment
								coord = { 34.56, 46.51, ZERETH_MORTIS },
							}),
							i(187889, {	-- Unstable Agitant
								coords = {
									{ 44.7, 91.8, ZERETH_MORTIS },
									{ 45.3, 73.1, ZERETH_MORTIS },
									{ 45.9, 71.1, ZERETH_MORTIS },
									{ 51.0, 70.2, ZERETH_MORTIS },
									{ 56.1, 68.7, ZERETH_MORTIS },
								},
							}),
							i(187893, {	-- Volatile Precursor
								coords = {
									{ 40.7, 57.1, ZERETH_MORTIS },
									{ 42.9, 49.8, ZERETH_MORTIS },
									{ 44.5, 50.0, ZERETH_MORTIS },
									{ 47.4, 61.1, ZERETH_MORTIS },
									{ 48.3, 59.5, ZERETH_MORTIS },
									{ 49.1, 57.5, ZERETH_MORTIS },
									{ 50.4, 64.1, ZERETH_MORTIS },
								},
							}),
							i(190128, {	-- Wayward Essence
								description = VERY_SPECIFIC_POSITIONING_FACE_TOWARDS_THE_CENTER_OF_DESCRIPTION,
								coord = { 32.65, 40.76, ZERETH_MORTIS },
							}),
							i(187728, {	-- Ephemera Strands
								groups = {
									i(187787, {	-- Ephemera Orb
										i(187890),	-- Anima-Charged Yolk
										i(187735),	-- Geordy (PET!)
										i(188231),	-- Provis Cache Key
										i(187866),	-- Accelerating Tendons
										i(187867),	-- Evolved Exo-mucus
										i(187865),	-- Spiked Protomesh
									}),
								},
							}),
							i(187792, {	-- Kismetric Disc
								cost = {
									{ "i", 187791, 1 },	-- 1x Kismetric Circlet
									{ "i", 187790, 100 },	-- 100x Trace Enigmet
									{ "i", 187728, 10 },	-- 10x Ephemera Strand
									{ "i", 187789, 5 },	-- 5x Eidolic Particles
								},
							}),
							i(187789, {	-- Eidolic Particles
								coords = {
									{ 44.4, 59.1, ZERETH_MORTIS },
									{ 44.8, 46.6, ZERETH_MORTIS },
									{ 45.0, 62.8, ZERETH_MORTIS },
									{ 50.2, 60.2, ZERETH_MORTIS },
									{ 50.5, 46.9, ZERETH_MORTIS },
								},
							}),
							i(187791),	-- Kismetric Circlet
							i(187790),	-- Trace Enigmet
						},
					}),
					i(187909, {	-- Unstable Containment Trap
						description = THIS_ITEM_IS_ONLY_AVAILABLE_AFTER_COMPLETING_THE_6A77C_DESCRIPTION,
					}),
				}),
				n(185748, {	-- Mai Toa
					coord = { 58.6, 49.8, ZERETH_MORTIS },
					groups = {
						i(190880),	-- Catalyzed Apple Pie
					},
				}),
				n(183962, {	-- Olea Manu
					description = ONLY_AVAILABLE_AFTER_HANOAS_QUESTLINE_DESCRIPTION,
					sourceQuests = { 65219 },	-- Jiro to Hero
					coord = { 37.2, 44.7, ZERETH_MORTIS },
					groups = {
						i(189986, {	-- Armadillo Soul (SOUL!)
							cost = { { "c", CYPHER, 500 } },
						}),
						i(187421, {	-- Ashen Liniment
							timeline = {  ADDED_9_2_7 },
							cost = { { "c", CYPHER, 25 } },
						}),
						i(188793, {	-- Improvised Cypher Analysis Tool (CI!)
							cost = { { "c", CYPHER, 150 } },
						}),
						i(189980, {	-- Brutosaur Soul (SOUL!)
							cost = { { "c", CYPHER, 1000 } },
						}),
						i(187824, {	-- Formula: Magically Regulated Automa Core (RECIPE!)
							cost = { { "c", CYPHER, 25 } },
						}),
						i(190333, {	-- Jiro Circle of Song (TOY!)
							cost = { { "c", CYPHER, 100 } },
						}),
						i(187781, {	-- Olea Cache
							cost = { { "c", CYPHER, 700 } },
							sym = {
								{"select", "itemID",
									188957,	-- Genesis Mote
									187634,	-- Ambystan Lattice
									187636,	-- Aurelid Lattice
									187633,	-- Bufonid Lattice
									187635,	-- Cervid Lattice
									189146,	-- Geomental Lattice
									189145,	-- Helicid Lattice
									189147,	-- Leporid Lattice
									190388,	-- Lupine Lattice
									189148,	-- Poultrid Lattice
									189149,	-- Proto Avian Lattice
									189150,	-- Raptora Lattice
									189151,	-- Scarabid Lattice
									189152,	-- Tarachnid Lattice
									189153,	-- Unformed Lattice
									189154,	-- Vespoid Lattice
									189155,	-- Viperid Lattice
									189156,	-- Vombata Lattice
									-- Pet Protoform
									189157,	-- Glimmer of Animation
									189158,	-- Glimmer of Cunning
									189159,	-- Glimmer of Discovery
									189160,	-- Glimmer of Focus
									189161,	-- Glimmer of Malice
									189162,	-- Glimmer of Metamorphosis
									189163,	-- Glimmer of Motion
									189164,	-- Glimmer of Multiplicity
									189165,	-- Glimmer of Predation
									189166,	-- Glimmer of Renewal
									189167,	-- Glimmer of Satisfaction
									189168,	-- Glimmer of Serenity
									189169,	-- Glimmer of Survival
									189170,	-- Glimmer of Vigilance
									-- Mount Protoform
									189171,	-- Bauble of Pure Innovation
									189172,	-- Crystallized Echo of the First Song
									189173,	-- Eternal Ragepearl
									189174,	-- Lens of Focused Intention
									189175,	-- Mawforged Bridle
									189176,	-- Protoform Sentience Crown
									189177,	-- Revelation Key
									189178,	-- Tools of Incomprehensible Experimentation
									189179,	-- Unalloyed Bronze Ingot
									189180,	-- Wind's Infinite Call
								},
							},
							groups = {
								i(190946),	-- Emerald-Heart Protomaul
								i(190945),	-- Greatmaul of the Ancient Sentinels
								i(190947),	-- Halo-Stave of the Oracles
								i(190943),	-- Jiro Tuning Hammer
								i(190944),	-- Mace of Renewed Purpose
								i(190949),	-- Stave of the Eternal Cycle
								i(189178),	-- Tools of Incomprehensible Experimentation (PS!)
							},
						}),
						i(191039, {	-- Pocopoc Traveler (PET!)
							cost = { { "c", CYPHER, 500 } },
						}),
						i(190739, {	-- Provis Wax
							timeline = { ADDED_9_2_7 },
							cost = { { "c", CYPHER, 25 } },
						}),
						i(187804, {	-- Recipe: Empty Kettle of Stone Soup (RECIPE!)
							cost = { { "c", CYPHER, 25 } },
						}),
					},
				}),
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.SL, {
	m(SHADOWLANDS, {
		m(ZERETH_MORTIS, {
			header(HEADERS.Achievement, 15402, {	-- Cypher of the First Ones
				timeline = { ADDED_9_2_0 },
				groups = {
					q(65027),	-- eligible for Firim's Spare Forge-tap
					q(65028),	-- eligible for Unstable Containment Trap
					-- q(65017, {repeatable=true}),	-- Looting 187891,	-- Empyrean Essence
					-- q(65015, {repeatable=true}),	-- Looting 187894,	-- Energized Firmament
					q(65622, {repeatable=true}),	-- Looting 187885,	-- Honeycombed Lattice
					-- q(65014, {repeatable=true}),	-- Looting 187892,	-- Incorporeal Sand
					q(65005, {repeatable=true}),	-- Looting 187879,	-- Pollinated Extraction
					-- q(65560, {repeatable=true}),	-- Looting 190129,	-- Serene Pigment
					-- q(65018, {repeatable=true}),	-- Looting 187889,	-- Unstable Agitant
					-- q(65016, {repeatable=true}),	-- Looting 187893,	-- Volatile Precursor
					-- q(65559, {repeatable=true}),	-- Looting 190128,	-- Wayward Essence
					-- q(65019, {repeatable=true}),	-- Looting 187890,	-- Anima-charged Yolk
					-- Pocopoc Costumes Applied
					q(66059),	-- Chef's Hat
					q(66060),	-- Crown of Flowers
					q(66061),	-- Pirate Hat
					q(66062),	-- Safari Hat
					q(66063),	-- Dapper
					q(66064),	-- Tricorne Hat
					q(66065),	-- Witch Hat
					q(66066),	-- Candle
					q(66067),	-- Pepe
					q(66068),	-- Princess Hat
					q(66069),	-- No Costume
				},
			}),
		}),
	}),
}));
