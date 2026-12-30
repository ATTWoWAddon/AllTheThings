---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local DIALOGUE_BECOMES_AVAILABLE_DURING_NO_PRAYER_FOR_THE_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available during 'No Prayer for the Wicked' (86565).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_DURING_NO_PRAYER_FOR_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available during 'No Prayer for the Wicked' (86565).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在“恶者无需祷告”（86565）期间解锁对话。",
		-- TODO: tw = "",
	},
});
local AVAILABLE_AFTER_YOU_CURED_RENDOREI_SCOUT_DURING_EXPUNGING_DESCRIPTION = createLocalizationString({
	readable = "Available after you cured Ren'dorei Scout during 'Expunging Explorers' (91560)",
	constant = "AVAILABLE_AFTER_YOU_CURED_RENDOREI_SCOUT_DURING_EXPUNGING_DESCRIPTION",
	export = true,
	text = {
		en = "Available after you cured Ren'dorei Scout during 'Expunging Explorers' (91560)",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在“清除探险者”（91560）期间治愈伦达雷侦察兵后解锁。",
		-- TODO: tw = "",
	},
});
local VIGNETTE_IS_SHOWN_ON_THE_MAP_AFTER_COMPLETING_DESCRIPTION = createLocalizationString({
	readable = "Vignette is shown on the map after completing 'Friend or Fiend' but, Quest Giver is not...",
	constant = "VIGNETTE_IS_SHOWN_ON_THE_MAP_AFTER_COMPLETING_DESCRIPTION",
	export = true,
	text = {
		en = "Vignette is shown on the map after completing 'Friend or Fiend' but, Quest Giver is not available until you complete 'The Lay of the Beast'.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成“是敌是友”后地图上会显示小事件标记，但任务给予者要等你完成“猛兽之歌”后才会出现。",
		-- TODO: tw = "",
	},
});
local IF_YOU_GET_STUCK_ON_THIS_QUEST_WHERE_DESCRIPTION = createLocalizationString({
	readable = "If you get stuck on this quest where Magister Umbric is missing and you can't turn it i...",
	constant = "IF_YOU_GET_STUCK_ON_THIS_QUEST_WHERE_DESCRIPTION",
	export = true,
	text = {
		en = "If you get stuck on this quest where Magister Umbric is missing and you can't turn it in, you need to progress further into campaign up to the quest 'Domus Penumbra' (86510).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果魔导师乌布里克没有出现导致你无法交任务、卡在此任务上，你需要继续推进战役，直到“幽影之邸”（86510）任务。",
		-- TODO: tw = "",
	},
});
local BECOME_AVAILABLE_DURING_CUT_HER_STRINGS_DESCRIPTION = createLocalizationString({
	readable = "Become available during 'Cut Her Strings' (91147).",
	constant = "BECOME_AVAILABLE_DURING_CUT_HER_STRINGS_DESCRIPTION",
	export = true,
	text = {
		en = "Become available during 'Cut Her Strings' (91147).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在“斩断她的提线”（91147）期间解锁。",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.VOIDSTORM, {
	n(QUESTS, {
		q(89388, {	-- Voidstorm
			provider = { "n", 240523 },	-- Scouting Map
			coord = { 45.5, 70.4, MAP.MIDNIGHT.SILVERMOON_CITY },
			isBreadcrumb = true,
		}),
		header(HEADERS.Achievement, 41806, {	-- Voidstorm
			header(HEADERS.AchCriteria, 41806.01, {	-- Into the Abyss
				q(91084, {	-- Looming Shadows
					sourceQuests = { 86898 },	-- Rise of the Haranir
					provider = { "n", 255819 },	-- Elder Hagar
					coord = { 36.6, 68.4, MAP.MIDNIGHT.SILVERMOON_CITY },
					isBreadcrumb = true,
				}),
				q(91967, {	-- You Know This Evil?
					sourceQuests = { 91084 },	-- Looming Shadows
					provider = { "n", 235787 },	-- Lor'themar Theron
					coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
					groups = {
						objective(1, {	-- 0/1 Find Umbric
							provider = { "n", 249272 },	-- Magister Umbric
							coord = { 45.4, 36.4, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						objective(2, {	-- 0/1 Lothraxion petitioned
							provider = { "n", 249268 },	-- Lothraxion <High Commander>
							coord = { 45.4, 36.2, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						objective(3, {	-- 0/1 War Chaplain Senn petitioned
							provider = { "n", 248628 },	-- War Chaplain Senn
							coord = { 45.6, 36.2, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						objective(4, {	-- 0/1 Grand Magister Rommath petitioned
							provider = { "n", 249270 },	-- Grand Magister Rommath
							coord = { 45.6, 36.2, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						objective(5, {	-- 0/1 Anduin Wrynn petitioned
							provider = { "n", 249289 },	-- Anduin Wrynn
							coord = { 45.6, 36.4, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						objective(6, {	-- 0/1 Report to Lor'themar Theron
							provider = { "n", 235787 },	-- Lor'themar Theron <Regent Lord of Quel'Thalas>
							coord = { 45.4, 70.4, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
					},
				}),
				q(92061, {	-- Rising Storm
					sourceQuests = { 91084 },	-- Looming Shadows
					provider = { "n", 235787 },	-- Lor'themar Theron
					coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
					lvl = 86,
					groups = {
						objective(1, {	-- 0/1 High Exarch Turalyon consulted
							provider = { "n", 250580 },	-- High Exarch Turalyon <Lord Commander of Alliance Forces>
							coord = { 38.6, 47.0, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
					},
				}),
				q(86543, {	-- Magisters' Terrace: Homecoming
					sourceQuests = {
						92061,	-- Rising Storm
						89388,	-- Voidstorm
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 235386 },	-- Magister Umbric
					coord = { 45.3, 70.2, MAP.MIDNIGHT.SILVERMOON_CITY },
					groups = {
						objective(1, {	-- 0/1 Meet Magister Umbric on the Isle of Quel'Danas
							provider = { "n", 235395 },	-- Magister Umbric
							coord = { 62.0, 14.6, MAP.MIDNIGHT.ISLE_OF_QUELDANAS },
						}),
					},
				}),
				q(86549, {	-- No Fear of the Dark
					sourceQuests = { 86543 },	-- Magisters' Terrace: Homecoming
					provider = { "n", 235405 },	-- Magister Umbric
					coord = { 35.2, 65.8, MAP.MIDNIGHT.SILVERMOON_CITY },
				}),
				------ Stay awhile and listen ------
				--hqt(, {	-- Stay awhile and listen: Lor'themar Theron
				--	name = "Stay awhile and listen: Lor'themar Theron",
				--	description = "Dialogue becomes available during 'No Fear of the Dark' (86549).",
				--	sourceQuests = { 86543 },	-- Magisters' Terrace: Homecoming
				--	provider = { "n", 235481 },	-- Lor'themar Theron
				--	coord = { 35.0, 65.7, MAP.MIDNIGHT.SILVERMOON_CITY },
				--}),
				--
				q(86558, {	-- Save a Piece of Mind
					sourceQuests = { 86549 },	-- No Fear of the Dark
					provider = { "n", 235411 },	-- Magister Umbric
					coord = { 34.3, 60.5, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						i(260837),	-- Gauntlets of Infinite Gravity
						i(260839),	-- Grips of the Colossal Behemoths
						i(260836),	-- Hazy Penumbral Mitts
						i(260838),	-- Neverending Vortex Striders
					},
				}),
				q(86557, {	-- A Matter of Strife and Death
					sourceQuests = { 86549 },	-- No Fear of the Dark
					provider = { "n", 235486 },	-- Lothraxion
					coord = { 34.4, 60.5, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/12 Ingress monsters slain
							providers = {
								{ "n", 235414 },	-- Ravenous Shredclaw
								{ "n", 235416 },	-- Cunning Harrower
								{ "n", 242369 },	-- Hungry Kilivore
								{ "n", 242382 },	-- Ravenous Shredclaw
								{ "n", 235415 },	-- Hungry Kilivore
								{ "n", 239684 },	-- Ingress monsters
								{ "n", 242379 },	-- Territorial Netherwasp
								{ "n", 248869 },	-- Cunning Voidscythe
							},
						}),
						i(264508),	-- Sturdy Void Elf Barricade (DECOR!)
					},
				}),
				q(86559, {	-- The Far, Far Frontier
					sourceQuests = {
						86557,	-- A Matter of Strife and Death
						86558,	-- Save a Piece of Mind
					},
					provider = { "n", 235522 },	-- Lothraxion
					coord = { 37.0, 58.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Speak with Alleria
							provider = { "n", 235521 },	-- Alleria Windrunner
							coord = { 36.8, 58.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(86562, {	-- Dancing with Death
					sourceQuests = { 86559 },	-- The Far, Far Frontier
					provider = { "n", 235530 },	-- Lothraxion
					coord = { 31.3, 54.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Voidgrasper slain
							provider = { "n", 243140 },	-- Voidgrasper
							coord = { 28.2, 50.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Vathen the Rebel slain
							provider = { "n", 243141 },	-- Vathen the Rebel
							coord = { 26.2, 53.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Scytheryp the Slicer slain
							provider = { "n", 243142 },	-- Scytheryp the Slicer
							coord = { 27.8, 53.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(260840),	-- Hazy Penumbral Belt
						i(260842),	-- Neverending Vortex Sash
						i(260841),	-- Sash of Infinite Gravity
						i(260843),	-- Waistguard of the Colossal Behemoths
					},
				}),
				q(86561, {	-- A Strange, Different World
					sourceQuests = { 86559 },	-- The Far, Far Frontier
					provider = { "n", 235532 },	-- Alleria Windrunner
					coord = { 31.3, 54.3, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/12 Shadowgraft Fragment
							provider = { "i", 242390 },	-- Shadowgraft Fragment
							crs = {
								235560,	-- Duskcry Voidwalker
								235561,	-- Clawing Voidwalker
								235563,	-- Hovering Siphoid
								235564,	-- Lurking Creepling
								238369,	-- Whipwind Shredclaw
								238409,	-- Towering Ultradon
								243140,	-- Voidgrasper
								243141,	-- Vathen the Rebel
								243142,	-- Scytheryp the Slicer
								244272,	-- Sundereth the Caller
							},
						}),
						i(262472),	-- Cosmic Kettle (DECOR!)
					},
				}),
				q(86565, {	-- No Prayer for the Wicked
					sourceQuests = {
						86562,	-- Dancing with Death
						86561,	-- A Strange, Different World
					},
					provider = { "n", 235535 },	-- Lothraxion
					coord = { 27.4, 51.0, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Sinewshredder slain
							provider = { "n", 235570 },	-- Sinewshredder
							coord = { 26.2, 51.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(260844),	-- Hazy Penumbral Pants
						i(260845),	-- Greaves of Infinite Gravity
						i(260846),	-- Neverending Vortex Breeches
						i(260847),	-- Pants of the Colossal Behemoths
					},
				}),
				------ Stay awhile and listen ------
				hqt(89060, {	-- Stay awhile and listen: Alleria Windrunner
					name = "Stay awhile and listen: Alleria Windrunner",
					description = DIALOGUE_BECOMES_AVAILABLE_DURING_NO_PRAYER_FOR_THE_DESCRIPTION,
					sourceQuests = {
						86562,	-- Dancing with Death
						86561,	-- A Strange, Different World
					},
					provider = { "n", 235609 },	-- Alleria Windrunner
					coord = { 35.4, 59.0, MAP.MIDNIGHT.VOIDSTORM },
				}),
				--
			}),
			header(HEADERS.AchCriteria, 41806.02, {	-- The Night's Veil
				q(86536, {	-- Reliable Enemies
					sourceQuests = { 86565 },	-- No Prayer for the Wicked
					provider = { "n", 235606 },	-- Lothraxion
					coord = { 35.4, 59.1, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(86531, {	-- Work Disruption
					sourceQuests = { 86536 },	-- Reliable Enemies
					provider = { "n", 235389 },	-- Alleria Windrunner
					coord = { 36.6, 73.0, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/100% Manaforge disrupted
							providers = {
								{ "o", 509568 },	-- Unstable Collector
								{ "n", 236857 },	-- Manaforge Siphoner
								{ "n", 238581 },	-- Recommissioned Mech
								{ "n", 236860 },	-- Devouring Enforcer
								{ "n", 237886 },	-- Manaforge Warder
								{ "n", 236859 },	-- Manaforge Netherdrifter
								{ "n", 238588 },	-- Manaforge Engineer
								{ "n", 242995 },	-- Forlorn Inventor <Automaton Refiner>
								{ "n", 239613 },	-- Conscripted Engineer
								{ "o", 527969 },	-- Vulnerable Piping
								{ "o", 528315 },	-- Vulnerable Piping
								{ "o", 528316 },	-- Vulnerable Piping
							},
						}),
						i(263240),-- Sturdy Void Elf Crate (DECOR!)
					},
				}),
				q(86530, {	-- First, The Shells
					sourceQuests = { 86536 },	-- Reliable Enemies
					provider = { "n", 235394 },	-- Lothraxion
					coord = { 36.7, 73.1, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/5 Empty Manacell
							provider = { "i", 237380 },	-- Empty Manacell
							crs = {
								236857,	-- Manaforge Siphoner
								236859,	-- Manaforge Netherdrifter
								237886,	-- Manaforge Warder
								238581,	-- Recommissioned Mech
							},
						}),
						i(262737),	-- Axe of the Great Dark
						i(260848),	-- Beacon of the Cold Flame
						i(262678),	-- Bow of the Great Dark
						i(262376),	-- Dagger of the Eternal Void
						i(262733),	-- Darkslayer's Sword
						i(262375),	-- Darkness-Infused Polearms
						i(262672),	-- Iron Fists of the Eternal Void
						i(264657),	-- Open Sturdy Void Elf Trunk (DECOR!)
						i(262674),	-- Shield of Desolation
						i(262675),	-- Void-Touched Baton
					},
				}),
				------ Stay awhile and listen ------
				--hqt(XXXXX, {	-- Stay awhile and listen: Lothraxion
				--	name = "Stay awhile and listen: Lothraxion",
				--	description = "Dialogue becomes available after accepting 'First, The Shells' (86530).",
				--	sourceQuests = { 86536 },	-- Reliable Enemies
				--	provider = { "n", 235394 },	-- Lothraxion
				--	coord = { 36.7, 73.1, MAP.MIDNIGHT.VOIDSTORM },
				--}),
				--
				q(86528, {	-- A Cracked Holokey
					sourceQuests = { 86536 },	-- Reliable Enemies
					providers = {
						{ "i", 241000 },	-- Cracked Holokey (QS!)
						{ "o", 504349 },	-- Cracked Holokey
					},
					coord = { 35.7, 79.2, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Cracked Holokey
							provider = { "i", 241000 },	-- Cracked Holokey
							crs = {
								236857,	-- Manaforge Siphoner
								236859,	-- Manaforge Netherdrifter
								237886,	-- Manaforge Warder
							},
						}),
					},
				}),
				q(86537, {	-- Network Insecurity
					sourceQuests = {
						86528,	-- A Cracked Holokey
						86530,	-- First, The Shells
						86531,	-- Work Disruption
					},
					provider = { "n", 235717 },	-- Alleria Windrunner
					coord = { 36.3, 80.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Decode the First Message
							provider = { "o", 521829 },	-- Ethereal Console
							coord = { 34.3, 80.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Decode the Second Message
							provider = { "o", 523393 },	-- Ethereal Console
							coord = { 33.6, 81.5, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Decode the Third Message
							provider = { "o", 523395 },	-- Ethereal Console
							coord = { 33.6, 79.5, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(5, {	-- 0/1 Encrypted Device
							provider = { "i", 237745 },	-- Encrypted Device
							coord = { 34.6, 78.0, MAP.MIDNIGHT.VOIDSTORM },
							cr = 235388,	-- Tempest Keeper
						}),
						i(262730),	-- Axe of Desolation
						i(262738),	-- Axe of the Eternal Void
						i(262677),	-- Darkness Dagger
						i(268921),	-- Staff of the Great Dark
						i(262735),	-- Sword of Desolation
						i(262739),	-- Sword of the Eternal Void
						i(262669),	-- Void-Touched Axe
						i(262673),	-- Void-Touched Bow
						i(262670),	-- Void-Touched Dagger
						i(262671),	-- Warglaive of Desolation
					},
				}),
				q(86538, {	-- Second, The Fuel
					sourceQuests = {
						86528,	-- A Cracked Holokey
						86530,	-- First, The Shells
						86531,	-- Work Disruption
					},
					provider = { "n", 235713 },	-- Lothraxion
					coord = { 36.3, 80.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/50 Arcane Remnant
							providers = {
								{ "i", 237744 },	-- Arcane Remnant
								{ "o", 526844 },	-- Arcane Remnant
							},
							coords = {
								{ 32.4, 79.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 33.1, 78.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 33.8, 79.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 33.3, 80.3, MAP.MIDNIGHT.VOIDSTORM },
								{ 34.1, 78.8, MAP.MIDNIGHT.VOIDSTORM },
								{ 34.4, 77.9, MAP.MIDNIGHT.VOIDSTORM },
								{ 34.4, 79.5, MAP.MIDNIGHT.VOIDSTORM },
								{ 34.6, 78.3, MAP.MIDNIGHT.VOIDSTORM },
								{ 35.0, 81.1, MAP.MIDNIGHT.VOIDSTORM },
							},
						}),
					},
				}),
				q(86539, {	-- A Naaru!
					sourceQuests = {
						86537,	-- Network Insecurity
						86538,	-- Second, The Fuel
					},
					provider = { "n", 235713 },	-- Lothraxion
					coord = { 36.3, 80.6, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(86540, {	-- Third, Blow It Up
					sourceQuests = { 86539 },	-- A Naaru!
					provider = { "n", 235648 },	-- Lothraxion
					coord = { 39.3, 82.2, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/5 Place Overcharged Manacell
							provider = { "o", 504639 },	-- Overcharged Manacell
							coord = { 37.5, 88.3, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(264340),	-- Cosmic Barrel (DECOR!)
					},
				}),
				q(88768, {	-- Agents of Darkness
					sourceQuests = { 86539 },	-- A Naaru!
					provider = { "n", 235660 },	-- Alleria Windrunner
					coord = { 39.4, 82.2, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Darkened Unbound slain
							provider = { "n", 239808 },	-- Darkened Unbound
							coord = { 38.6, 87.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Insatiable Watcher slain
							provider = { "n", 239807 },	-- Insatiable Watcher
							coord = { 41.0, 85.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Nethermade Protector slain
							providers = {
								{ "n", 239806 },	-- Nethermade Protector <The Last Refinement>
								{ "n", 244153 },	-- Nethermade Protector <The Last Refinement>
							},
							coord = { 37.8, 85.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(263282),	-- Repurposed Volatile Manacell
					},
				}),
				q(86541, {	-- Just In Case...
					sourceQuests = { 86539 },	-- A Naaru!
					provider = { "n", 235650 },	-- Decimus
					coord = { 39.4, 82.1, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/8 Fragmented Keystone
							provider = { "i", 237895 },	-- Fragmented Keystone
							crs = {
								236924,	-- Stasis Channeler
								236926,	-- Collapsing Voidcaller
								236927,	-- Entropy Orbiter
								239611,	-- Assimilated Netherdrifter
								239923,	-- Assimilated Ultradon
								241133,	-- Lightbreaker
							},
						}),
						objective(2, {	-- 0/1 Master's Override
							provider = { "i", 242254 },	-- Master's Override
						}),
						i(267209),	-- Open Void Elf Bedroll (DECOR!)
					},
				}),
				q(86542, {	-- Flicker in the Dark
					sourceQuests = {
						88768,	-- Agents of Darkness
						86541,	-- Just In Case...
						86540,	-- Third, Blow It Up
					},
					provider = { "n", 235649 },	-- Lothraxion
					coord = { 38.0, 83.2, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Override Shield Console
							provider = { "o", 523866 },	-- Shield Control
							coord = { 38.0, 83.3, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(260833),	-- Cowl of Infinite Gravity
						i(260832),	-- Hazy Penumbral Helm
						i(260835),	-- Helmet of the Colossal Behemoths
						i(260834),	-- Neverending Vortex Cap
					},
				}),
				q(89249, {	-- Overwhelmed
					sourceQuests = { 86542 },	-- Flicker in the Dark
					provider = { "n", 241109 },	-- Arator
					coord = { 41.6, 78.8, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(86544, {	-- Post-Mortem
					sourceQuests = { 89249 },	-- Overwhelmed
					provider = { "n", 235724 },	-- Arator
					coord = { 41.7, 74.7, MAP.MIDNIGHT.VOIDSTORM },
					qi = 238500,	-- Maella's Report (QI!)
					groups = {
						objective(4, {	-- 0/3 Overwhelmed Scouts assisted
							provider = { "n", 240546 },	-- Overwhelmed Scout
							coord = { 41.6, 74.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				------ Stay awhile and listen ------
				--hqt(XXXXX, {	-- Stay awhile and listen: Alleria Windrunner
				--	name = "Stay awhile and listen: Alleria Windrunner",
				--	description = "Dialogue becomes available during 'Post-Mortem' (86544).",
				--	sourceQuests = { 89249 },	-- Overwhelmed
				--	provider = { "n", 235664 },	-- Alleria Windrunner
				--	coord = { 41.7, 74.7, MAP.MIDNIGHT.VOIDSTORM },
				--}),
				--
				q(86545, {	-- The Light's Brand
					sourceQuests = { 86544 },	-- Post-Mortem
					provider = { "n", 235724 },	-- Arator
					coord = { 41.7, 74.7, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Burning Light slain
							provider = { "n", 239571 },	-- Burning Light
						}),
						i(260854),	-- Hazy Penumbral Shoulderpads
						i(260856),	-- Neverending Vortex Mantle
						i(260855),	-- Pauldrons of Infinite Gravity
						i(260857),	-- Pauldrons of the Colossal Behemoths
					},
				}),
			}),
			header(HEADERS.AchCriteria, 41806.03, {	-- Dawn of Reckoning
				q(86509, {	-- Friend or Fiend
					sourceQuests = { 86545 },	-- The Light's Brand
					provider = { "n", 240691 },	-- Decimus
					coord = { 41.2, 72.7, MAP.MIDNIGHT.VOIDSTORM },
				}),
				------ Stay awhile and listen ------
				--hqt(XXXXX, {	-- Stay awhile and listen: Lothraxion
				--	name = "Stay awhile and listen: Lothraxion",
				--	description = "Dialogue becomes available during 'Friend or Fiend' (86509).",
				--	sourceQuests = { 86545 },	-- The Light's Brand
				--	provider = { "n", 240673 },	-- Lothraxion
				--	coord = { 41.0, 72.6, MAP.MIDNIGHT.VOIDSTORM },
				--}),
				--
				q(86510, {	-- Domus Penumbra
					sourceQuests = { 86509 },	-- Friend or Fiend
					provider = { "n", 235697 },	-- Decimus
					coord = { 51.4, 72.9, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(3, {	-- 0/1 Speak to Innkeeper Hospitus
							provider = { "n", 235701 },	-- Hospitus
							coord = { 53.0, 68.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(5, {	-- 0/1 Aid Flight Master Malloril
							provider = { "n", 235703 },	-- Riftwalker Malloril <Flight Master>
							coord = { 51.2, 69.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(90571, {	-- The Lay of the Beast
					sourceQuests = { 86510 },	-- Domus Penumbra
					provider = { "n", 235697 },	-- Decimus
					coord = { 51.0, 67.9, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						i(260858),	-- Penumbral Gem Necklace
						i(260859),	-- Thorny Necklace
					},
				}),
				------ Stay awhile and listen ------
				--hqt(XXXXX, {	-- Stay awhile and listen: Arator
				--	name = "Stay awhile and listen: Arator",
				--	description = "Dialogue becomes available during 'The Lay of the Beast' (90571).",
				--	sourceQuests = { 86510 },	-- Domus Penumbra
				--	provider = { "n", 235469 },	-- Arator
				--	coord = { 51.0, 68.1, MAP.MIDNIGHT.VOIDSTORM },
				--}),
				--
				q(86511, {	-- Edge of the Abyss
					sourceQuests = { 90571 },	-- The Lay of the Beast
					provider = { "n", 238296 },	-- Alleria Windrunner
					coord = { 51.1, 68.0, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(86512, {	-- The Harvest
					sourceQuests = { 86511 },	-- Edge of the Abyss
					provider = { "n", 235633 },	-- Decimus
					coord = { 54.3, 74.3, MAP.MIDNIGHT.VOIDSTORM },
					groups = { i(264659) },	-- Cosmic Traveler's Satchel (DECOR!)
				}),
				q(86513, {	-- Face the Tide
					sourceQuests = { 86511 },	-- Edge of the Abyss
					provider = { "n", 235469 },	-- Arator
					coord = { 54.3, 74.3, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/4 Void Gate sealed
							provider = { "o", 504769 },	-- Void Gate
							coord = { 55.2, 73.9, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(262351),	-- Ornate Cosmic Rug (DECOR!)
					},
				}),
				q(86514, {	-- Lady of the Pit
					sourceQuests = {
						86513,	-- Face the Tide
						86512,	-- The Harvest
					},
					provider = { "n", 236945 },	-- Alleria Windrunner
					coord = { 55.6, 72.8, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Torentia defeated
							provider = { "n", 235708 },	-- Torentia
							coord = { 55.4, 76.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Torentia's Sigil
							providers = {
								{ "i", 238779 },	-- Torentia's Sigil
								{ "o", 526075 },	-- Torentia
							},
							coord = { 55.6, 78.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(5, {	-- 0/1 Torentia's Sigil consumed
							provider = { "n", 238342 },	-- Torentia's Key
						}),
						--
						i(260861),	-- Bracelets of Infinite Gravity
						i(260860),	-- Hazy Penumbral Guards
						i(260862),	-- Neverending Vortex Vambraces
						i(260863),	-- Unbroken Armplates of the Colossal Behemoths
					},
				}),
				q(86516, {	-- All Become Prey
					sourceQuests = { 86514 },	-- Lady of the Pit
					provider = { "n", 235502 },	-- Alleria Windrunner
					coord = { 60.8, 73.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/100% Gather Carrion Essence from slain creatures to weaken ultradons
							provider = { "n", 235498 },	-- Slavering Ultradon
							coord = { 59.6, 79.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
						o_repeated({
							i(237807),	-- Carrion Essence (QI!)
							o(523589),	-- Slain Beast
							o(531495),	-- Slain Beast
						}),
						--
						i(267082),	-- Ornate Cosmic Table (DECOR!)
					},
				}),
				q(86517, {	-- Vanished in the Void
					sourceQuests = { 86514 },	-- Lady of the Pit
					provider = { "n", 235503 },	-- Arator
					coord = { 60.8, 73.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Riftblade Maella found
							provider = { "n", 238531 },	-- Riftblade Maella
							coord = { 60.4, 78.8, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Lady Darkglen found
							provider = { "n", 241170 },	-- Lady Darkglen
							coord = { 61.2, 80.8, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(5, {	-- 0/1 Riftwalker Hieron found
							provider = { "n", 238530 },	-- Riftwalker Hieron
							coord = { 62.4, 82.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(6, {	-- 0/1 Hieron's Journal
							providers = {
								{ "i", 240831 },	-- Hieron's Journal
								{ "o", 529725 },	-- Hieron's Journal
							},
							coord = { 62.4, 82.5, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(86515, {	-- Hollow Hunger
					sourceQuests = { 86514 },	-- Lady of the Pit
					provider = { "n", 235504 },	-- Lothraxion
					coord = { 60.7, 73.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Severum's Sigil
							provider = { "i", 236752 },	-- Severum's Sigil
							coord = { 64.2, 75.6, MAP.MIDNIGHT.VOIDSTORM },
							cr = 235495,	-- Severum
						}),
						objective(2, {	-- 0/1 Severum's Sigil consumed
							provider = { "n", 238379 },	-- Severum's Key
						}),
						i(260867),	-- Breastplate of the Colossal Behemoths
						i(260864),	-- Hazy Penumbral Mantle
						i(260866),	-- Neverending Vortex Chainmail
						i(260865),	-- Vest of Infinite Gravity
					},
				}),
				q(86518, {	-- The Mantle of Predation
					sourceQuests = {
						86516,	-- All Become Prey
						86515,	-- Hollow Hunger
						86517,	-- Vanished in the Void
					},
					provider = { "n", 235502 },	-- Alleria Windrunner
					coord = { 60.8, 73.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Speak to Alleria when you're ready
							provider = { "n", 235502 },	-- Alleria Windrunner
							coord = { 60.8, 73.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/2 Seals undone
							provider = { "o", 504645 },	-- Vault Seal
							coord = { 63.3, 78.5, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				------ Stay awhile and listen ------
				--hqt(XXXXX, {	-- Stay awhile and listen: Lothraxion
				--	name = "Stay awhile and listen: Lothraxion",
				--	description = "Dialogue becomes available during 'The Mantle of Predation' (86518).",
				--	sourceQuests = {
				--		86516,	-- All Become Prey
				--		86515,	-- Hollow Hunger
				--		86517,	-- Vanished in the Void
				--	},
				--	provider = { "n", 235504 },	-- Lothraxion
				--	coord = { 60.7, 73.6, MAP.MIDNIGHT.VOIDSTORM },
				--}),
				--
				q(86519, {	-- Abyssus, Abyssum
					sourceQuests = { 86518 },	-- The Mantle of Predation
					provider = { "n", 235715 },	-- Alleria Windrunner
					coord = { 60.3, 76.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {	-- Blizzard Bug: All these boots are rewarded from Harandar quest 'Righteous Pruning' (86877).
						objective(4, {	-- 0/1 Fight Alleria Windrunner
							provider = { "n", 238386 },	-- Alleria Windrunner
							coord = { 60.8, 76.8, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(256214),	-- Boots of Infinite Gravity
						i(256222),	-- Hazy Penumbral Treads
						i(256206),	-- Neverending Vortex Stompers
						i(256198),	-- Warboots of the Colossal Behemoths
					},
				}),
				q(86520, {	-- Hunt the Light
					sourceQuests = { 86519 },	-- Abyssus, Abyssum
					provider = { "n", 239574 },	-- Alleria Windrunner
					coord = { 60.1, 76.2, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(86521, {	-- Nexus-Point Xenas: Eclipse
					sourceQuests = { 86520 },	-- Hunt the Light
					provider = { "n", 235763 },	-- Alleria Windrunner
					coord = { 64.1, 61.8, MAP.MIDNIGHT.VOIDSTORM },
					groups = { i(262606) },	-- Smoldering Energy Forge (DECOR!)
				}),
				------ Stay awhile and listen ------
				--hqt(XXXXX, {	-- Stay awhile and listen: Alleria Windrunner
				--	name = "Stay awhile and listen: Alleria Windrunner",
				--	description = "Dialogue becomes available during 'Nexus-Point Xenas: Eclipse' (86521).",
				--	sourceQuests = { 86520 },	-- Hunt the Light
				--	provider = { "n", 235763 },	-- Alleria Windrunner
				--	coord = { 64.1, 61.8, MAP.MIDNIGHT.VOIDSTORM },
				--}),
				--
				q(86522, {	-- Daylight is Breaking
					sourceQuests = { 86521 },	-- Nexus-Point Xenas: Eclipse
					provider = { "n", 235765 },	-- Alleria Windrunner
					coord = { 46.0, 64.6, MAP.MIDNIGHT.VOIDSTORM },
				}),
			}),
		}),
		header(HEADERS.Achievement, 61864, {	-- Sojourner of Voidstorm
			header(HEADERS.AchCriteria, 61864.01, {	-- The Void Peers Back
				q(88755, {	-- Scholarly Pursuits
					sourceQuests = { 86565 },	-- No Prayer for the Wicked
					provider = { "n", 242700 },	-- Kelia Everglow
					coord = { 35.8, 58.6, MAP.MIDNIGHT.VOIDSTORM },
					isBreadcrumb = true,
				}),
				q(87388, {	-- A Bigger Beast
					sourceQuests = { 88755 },	-- Scholarly Pursuits
					provider = { "n", 236908 },	-- Matrean Dawnfall
					coord = { 41.1, 61.5, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/8 Vicious Karion slain
							provider = { "n", 238476 },	-- Vicious Karion
							coord = { 39.2, 64.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(87391, {	-- Sampling the Local Fare
					sourceQuests = { 88755 },	-- Scholarly Pursuits
					provider = { "n", 236930 },	-- Kelia Everglow
					coord = { 41.2, 61.5, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/30 Exotic Tissue Sample
							provider = { "i", 235632 },	-- Exotic Tissue Sample
							crs = {
								238476,	-- Vicious Karion
								238488,	-- Seething Shredclaw
								238504,	-- Restless Consumptor
								241153,	-- Restless Consumptor
								243245,	-- Hulking Ultradon
								243264,	-- Seething Shredclaw
								243281,	-- Hulking Ultradon
							},
						}),
						objective(2, {	-- 0/1 Tissue Samples placed on table
							provider = { "o", 526025 },	-- Exotic Tissue Samples
							coord = { 41.2, 61.5, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(88653, {	-- Yolks on You
					sourceQuests = {
						87388,	-- A Bigger Beast
						87391,	-- Sampling the Local Fare
					},
					provider = { "n", 236908 },	-- Matrean Dawnfall
					coord = { 41.1, 61.5, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/15 Blistercreep Eggs squished
							provider = { "n", 242888 },	-- Blistercreep Egg
						}),
					},
				}),
				q(87672, {	-- Void is in the Air
					sourceQuests = {
						87388,	-- A Bigger Beast
						87391,	-- Sampling the Local Fare
					},
					provider = { "n", 236930 },	-- Kelia Everglow
					coord = { 41.2, 61.5, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/3 Void Surges captured
							provider = { "i", 267614 },	-- Whispering Phial
						}),
						objective(2, {	-- 0/1 Surge A
							provider = { "n", 259663 },	-- Void Surge
							coord = { 40.0, 65.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Surge B
							provider = { "n", 259696 },	-- Void Surge
							coord = { 41.2, 63.8, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(4, {	-- 0/1 Surge C
							provider = { "n", 259697 },	-- Void Surge
							coord = { 40.4, 66.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(88708, {	-- Violent Conclusions
					sourceQuests = {
						87672,	-- Void is in the Air
						88653,	-- Yolks on You
					},
					provider = { "n", 236930 },	-- Kelia Everglow
					coord = { 41.2, 61.5, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Confront Matrean
							provider = { "n", 239598 },	-- Matrean the Void-Consumed
							coord = { 39.2, 68.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(243146),	-- Ren'dorei Struggle (TOY!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.02, {	-- Shadow Puppets
				q(91145, {	-- The Conquered Heroes
					sourceQuests = { 86522 },	-- Daylight is Breaking
					provider = { "n", 245878 },	-- Knight Anais
					coord = { 51.8, 71.9, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/3 Bodies investigated
							providers = {
								{ "n", 245982 },	-- Confessor Revik
								{ "n", 245987 },	-- Knight Riandron
								{ "n", 252590 },	-- Scout Danna
							},
							coords = {
								{ 46.8, 56.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 46.8, 56.0, MAP.MIDNIGHT.VOIDSTORM },
								{ 46.8, 56.2, MAP.MIDNIGHT.VOIDSTORM },
							},
						}),
					},
				}),
				q(91147, {	-- Cut Her Strings
					sourceQuests = { 91145 },	-- The Conquered Heroes
					qgs = {
						246035,	-- Knight Anais
						252807,	-- Vanguard Paladin (mobileNPC)
					},
					coord = { 54.0, 84.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				}),
				q(91146, {	-- Flickering Light
					sourceQuests = { 91145 },	-- The Conquered Heroes
					qgs = {
						246035,	-- Knight Anais
						252807,	-- Vanguard Paladin (mobileNPC)
					},
					coord = { 54.0, 84.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(2, {	-- 0/1 Callum's Tinder Box
							providers = {
								{ "i", 255158 },	-- Callum's Tinder Box
								{ "o", 551817 },	-- Callum's Tinder Box
							},
							coord = { 50.9, 78.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
						}),
						objective(3, {	-- 0/1 Callum's Shield
							providers = {
								{ "i", 255159 },	-- Callum's Shield
								{ "o", 551773 },	-- Callum's Shield
							},
							coord = { 51.6, 73.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
						}),
						objective(4, {	-- 0/1 Callum's Necklace
							providers = {
								{ "i", 255160 },	-- Callum's Necklace
								{ "o", 551815 },	-- Callum's Necklace
							},
							coord = { 47.5, 75.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
						}),
					},
				}),
				q(91148, {	-- Strung Along
					sourceQuests = {
						91147,	-- Cut Her Strings
						91146,	-- Flickering Light
					},
					provider = { "n", 252807 },	-- Knight Anais (mobileNPC)
					coord = { 56.5, 86.4, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(2, {	-- 0/1 Speak to Anais
							provider = { "n", 253594 },	-- Knight Anais
						}),
						objective(3, {	-- 0/1 Callum Ashvow found
							provider = { "n", 252809 },	-- Callum Ashvow
						}),
					},
				}),
				q(91149, {	-- Bury Me Not
					sourceQuests = { 91148 },	-- Strung Along
					provider = { "n", 253523 },	-- Knight Anais
					coord = { 44.1, 87.1, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Light-Infused Tinder Box
							providers = {
								{ "i", 256135 },	-- Light-Infused Tinder Box
								{ "o", 613324 },	-- Light-Infused Tinder Box
							},
						}),
						objective(2, {	-- 0/1 Use the Void Portal
							provider = { "o", 577802 },	-- Void Portal
						}),
						objective(3, {	-- 0/1 Callum Ashvow defeated
							provider = { "n", 246040 },	-- Callum Ashvow
						}),
						--
						i(264291),	-- Gauntlets of Threadless Control
						i(264290),	-- Gloves of Threadless Control
						i(264292),	-- Grips of Threadless Control
						i(264289),	-- Wraps of Threadless Control
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.03, {	-- The Nethersent
				q(90782, {	-- The Nethersent
					sourceQuests = { 86509 },	-- Friend or Fiend
					provider = { "n", 242233 },	-- Juras the Nethersent
					coord = { 56.2, 71.9, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Juras freed
							provider = { "o", 537190 },	-- Cage
							coord = { 56.2, 71.9, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(90866, {	-- Universal Language
					sourceQuests = { 90782 },	-- The Nethersent
					provider = { "n", 241620 },	-- Tul'amar, Twice-Exiled
					coord = { 39.9, 49.0, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/16 Predator Blood
							provider = { "i", 243350 },	-- Predator Blood
							crs = {
								244617,	-- Shredclaw Packhunter
								244618,	-- Hunting Netherwasp
								244624,	-- Ultradon Tyrant
								245037,	-- Netherflit
								245041,	-- Netherflit
								245044,	-- Nightbrood
							},
						}),
					},
				}),
				q(90872, {	-- Drenched In It
					sourceQuests = { 90866 },	-- Universal Language
					provider = { "n", 241620 },	-- Tul'amar, Twice-Exiled
					coord = { 39.4, 48.0, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Gentle Paa'he slain
							provider = { "n", 244848 },	-- Gentle Paa'he
							coord = { 39.2, 48.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/8 Offworlders splashed with Predator Blood
							provider = { "n", 241626 },	-- Offworlder Refugee
							coord = { 39.4, 48.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Splash yourself in front of the Improvised Waygate
							provider = { "o", 541696 },	-- Improvised Waygate
							coord = { 39.3, 48.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(90873, {	-- These Violent Delights
					sourceQuests = { 90872 },	-- Drenched In It
					provider = { "n", 241620 },	-- Tul'amar, Twice-Exiled
					coord = { 35.0, 88.7, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					qi = 244173,	-- Relic of Liberation (QI!)
					groups = {
						objective(1, {	-- 0/10 Master's Prospect freed
							providers = {
								{ "n", 244769 },	-- Master's Prospect <Captured Offworlder>
								{ "n", 245916 },	-- Ethereal Prospect <Captured K'areshi>
							},
						}),
						objective(2, {	-- 0/3 Disable Abductor Gates
							provider = { "o", 506592 },	-- Abductor Gate
						}),
						objective(4, {	-- 0/10 Disgraced Contender slain
							provider = { "n", 244772 },	-- Disgraced Contender
						}),
						objective(5, {	-- 0/1 Ethereal Prospect slain
							provider = { "n", 245916 },	-- Ethereal Prospect <Captured K'areshi>
						}),
					},
				}),
				q(90874, {	-- Their Violent Ends
					sourceQuests = { 90872 },	-- Drenched In It
					provider = { "n", 241620 },	-- Tul'amar, Twice-Exiled
					coord = { 35.0, 88.7, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/8 Abductor's Mark
							provider = { "i", 244171 },	-- Abductor's Mark
							crs = {
								244625,	-- Despair Watcher
								244770,	-- Dark Abductor
								245182,	-- Eruundi <Masters' Favorite>
								245283,	-- Despair Ender
							},
						}),
					},
				}),
				q(90875, {	-- Across Worlds
					sourceQuests = {
						90874,	-- Their Violent Ends
						90873,	-- These Violent Delights
					},
					provider = { "n", 241620 },	-- Tul'amar, Twice-Exiled
					coord = { 35.0, 88.7, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Lodestar of the Great Dark
							provider = { "i", 244435 },	-- Lodestar of the Great Dark
							cr = 244626,	-- Snaerius <Hunter Across Worlds>
						}),
						objective(2, {	-- 0/1 Return to Exiles' Hovel
							provider = { "o", 544373 },	-- Lodestar of the Great Dark
							coord = { 39.4, 48.1, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(264293),	-- Exile's Tattered Shawl
						i(264294),	-- Nethersent Eredar's Cloak
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.04, {	-- The Nightbreaker
				q(90910, {	-- Overwhelming Darkness
					sourceQuests = { 86565 },	-- No Prayer for the Wicked
					provider = { "n", 239720 },	-- Lucia Nightbreaker
					coord = { 42.4, 75.4, MAP.MIDNIGHT.VOIDSTORM },
					qi = 247713,	-- Reliquary of Darkness (PQI!)
					groups = {
						objective(1, {	-- 0/1 Kalgorg sacrificed
							provider = { "n", 241357 },	-- Kalgorg <Lucia Nightbreaker's Minion>
							coord = { 42.4, 75.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(91339, {	-- Smothered in the Crib
					sourceQuests = { 90910 },	-- Overwhelming Darkness
					provider = { "n", 239720 },	-- Lucia Nightbreaker
					coord = { 47.9, 78.6, MAP.MIDNIGHT.VOIDSTORM },
					qi = 246435,	-- Reliquary of Darkness (QI!)
				}),
				q(91340, {	-- For Violence's Sake
					sourceQuests = { 90910 },	-- Overwhelming Darkness
					provider = { "n", 239720 },	-- Lucia Nightbreaker
					coord = { 47.9, 78.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/15 Wildlife slain
							providers = {
								{ "n", 246622 },	-- Trigore Denguard <Brood of Predaxas>
								{ "n", 246640 },	-- Netherhunter Infestor
								{ "n", 247111 },	-- Scavenging Biledrinker
								{ "n", 256923 },	-- Bane of the Vilebloods
							},
							coords = {
								{ 48.5, 77.8, MAP.MIDNIGHT.VOIDSTORM },
								{ 48.6, 77.4, MAP.MIDNIGHT.VOIDSTORM },
								{ 48.8, 78.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 47.0, 80.4, MAP.MIDNIGHT.VOIDSTORM },
							},
						}),
					},
				}),
				q(91341, {	-- Unlimited
					sourceQuests = {
						91340,	-- For Violence's Sake
						91339,	-- Smothered in the Crib
					},
					provider = { "n", 239720 },	-- Lucia Nightbreaker
					coord = { 47.9, 78.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/100% Void Power collected
							providers = {
								{ "n", 247110 },	-- Void Tear
								{ "n", 246687 },	-- Shadow Essence
								{ "n", 247094 },	-- Shadow Essence
							},
						}),
						objective(2, {	-- 0/1 Enter the Gravity Anomaly to travel up
							provider = { "n", 245756 },	-- Gravity Anomaly
						}),
						objective(3, {	-- 0/1 Filled Reliquary of Darkness
							provider = { "i", 247854 },	-- Filled Reliquary of Darkness
						}),
					},
				}),
				q(91343, {	-- Ambition's Reward
					sourceQuests = { 91341 },	-- Unlimited
					provider = { "n", 239720 },	-- Lucia Nightbreaker
					coord = { 50.9, 45.3, 2527 },	-- Lair of Predaxas
					groups = {
						objective(1, {	-- 0/1 Kalgorg subdued
							provider = { "n", 251728 },	-- Kalgorg the Unshackled
						}),
						i(264295),	-- Nightbreaker's Bands
						i(264296),	-- Nightbreaker's Bracers
						i(264297),	-- Nightbreaker's Cuffs
						i(264298),	-- Nightbreaker's Vambraces
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.05, {	-- Pathogenic Problem
				q(91557, {	-- Message to the Molt
					sourceQuests = { 86565 },	-- No Prayer for the Wicked
					qg = 248040,	-- Researcher Verigien
					coord = { 35.5, 58.8, MAP.MIDNIGHT.VOIDSTORM },
					isBreadcrumb = true,
				}),
				q(91558, {	-- Pestilent Petals
					sourceQuest = 91557,	-- Message to the Molt
					provider = { "n", 247664 },	-- Lady Darkglen
					coord = { 35.9, 48.3, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/10 Mature Blood Petal
							providers = {
								{ "i", 251902 },	-- Mature Blood Petal
								{ "o", 573747 },	-- Mature Blood Petal
							},
							coords = {
								{ 34.3, 47.4, MAP.MIDNIGHT.VOIDSTORM },
								{ 34.3, 47.5, MAP.MIDNIGHT.VOIDSTORM },
								{ 34.4, 45.4, MAP.MIDNIGHT.VOIDSTORM },
								{ 34.4, 45.5, MAP.MIDNIGHT.VOIDSTORM },
								{ 34.7, 47.8, MAP.MIDNIGHT.VOIDSTORM },
								{ 34.9, 46.5, MAP.MIDNIGHT.VOIDSTORM },
								{ 35.4, 46.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 35.4, 48.5, MAP.MIDNIGHT.VOIDSTORM },
								{ 35.6, 46.4, MAP.MIDNIGHT.VOIDSTORM },
								{ 35.8, 47.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 35.9, 48.1, MAP.MIDNIGHT.VOIDSTORM },
							},
						}),
					},
				}),
				q(91559, {	-- Virulent Vermin
					sourceQuest = 91557,	-- Message to the Molt
					provider = { "n", 247664 },	-- Lady Darkglen
					coord = { 35.9, 48.3, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/6 Specialized Liver
							provider = { "i", 251905 },	-- Specialized Liver
							crs = {
								248025,	-- Kilivore Hunter
								248038,	-- Ambush Consumptor
								253165,	-- Steeljaw Trigore
								255545,	-- Steeljaw Trigore
								255547,	-- Ambush Consumptor
								255554,	-- Gloam-Wing Harrower
							},
						}),
					},
				}),
				q(91560, {	-- Expunging Explorers
					sourceQuests = {
						91559,	-- Pestilent Petals
						91559,	-- Virulent Vermin
					},
					provider = { "n", 247674 },	-- Lady Darkglen
					coord = { 34.6, 43.8, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Blood Petals mulled
							provider = { "o", 605196 },	-- Mature Blood Petal
							coord = { 34.6, 43.9, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Livers pulverized
							provider = { "o", 605198 },	-- Specialized Liver
							coord = { 34.6, 43.9, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Pathogen Antidote
							provider = { "i", 253518 },	-- Pathogen Antidote
						}),
						objective(5, {	-- 0/6 Ren'dorei Scout cured
							provider = { "n", 248000 },	-- Infected Ren'dorei Scout
							coord = { 33.6, 45.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(6, {	-- 0/1 Riftwalker Lorn cured
							provider = { "n", 248039 },	-- Riftwalker Lorn
							coord = { 33.2, 44.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(93801, {	-- Calculated Culling
					description = AVAILABLE_AFTER_YOU_CURED_RENDOREI_SCOUT_DURING_EXPUNGING_DESCRIPTION,
					sourceQuests = {
						91559,	-- Pestilent Petals
						91559,	-- Virulent Vermin
					},
					provider = { "n", 254402 },	-- Cured Ren'dorei Scout
					coord = { 34.7, 43.8, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/100% Monsters slain in the Molt
							providers = {
								{ "n", 253620 },	-- Netherwasp Drone
								{ "n", 253128 },	-- Sanguineous Blistercreep
								{ "n", 248054 },	-- Kilivore Hunter
								{ "n", 248448 },	-- Territorial Consumptor
								{ "n", 258226 },	-- Rampaging Ultradon
								{ "n", 253165 },	-- Steeljaw Trigore
							},
						}),
					},
				}),
				q(91561, {	-- Bloodborne Pathogen
					sourceQuests = {
						93801,	-- Calculated Culling
						91560,	-- Expunging Explorers
					},
					provider = { "n", 247674 },	-- Lady Darkglen
					coord = { 34.6, 43.8, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Mutated Pathogen slain
							provider = { "n", 247672 },	-- Mutated Pathogen
							coord = { 32.2, 44.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(264302),	-- Viral Coagulation Cinch
						i(264299),	-- Viral Coagulation Belt
						i(264301),	-- Viral Coagulation Girdle
						i(264300),	-- Viral Coagulation Sash
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.06, {	-- A Voice Inside
				q(91884, {	-- The Illusion of Motion
					sourceQuests = { 86565 },	-- No Prayer for the Wicked
					provider = { "n", 248881 },	-- Scout Nefina
					coord = { 41.4, 74.0, MAP.MIDNIGHT.VOIDSTORM },
					isBreadcrumb = true,
				}),
				q(91885, {	-- Drain You
					sourceQuests = 91884,	-- The Illusion of Motion
					provider = { "n", 248880 },	-- Starving Voidwalker
					coord = { 48.8, 82.3, MAP.MIDNIGHT.VOIDSTORM },
					qi = 249433,	-- Void Splinter (PQI!)
					groups = {
						objective(2, {	-- 0/50 Mangled Blistercreep slain
							provider = { "n", 256194 },	-- Mangled Blistercreep
							coord = { 49.0, 81.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/17 Half-Eaten Kilivore slain
							provider = { "n", 256118 },	-- Half-Eaten Kilivore
							coord = { 49.8, 81.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(91886, {	-- Voices of Omens
					sourceQuests = { 91885 },	-- Drain You
					provider = { "n", 256206 },	-- Sentient Voidwalker
					coord = { 48.8, 82.3, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 First Scrystone powered
							provider = { "o", 566549 },	-- Domanaar Scrystone
							coord = { 43.4, 86.3, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Second Scrystone powered
							provider = { "o", 570514 },	-- Domanaar Scrystone
							coord = { 45.5, 87.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Third Scrystone powered
							provider = { "o", 570515 },	-- Domanaar Scrystone
							coord = { 47.5, 89.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(91887, {	-- Dominion of Deceit
					sourceQuests = { 91886 },	-- Voices of Omens
					provider = { "n", 248894 },	-- Scout Nefina
					coord = { 44.6, 82.3, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Deceitful Voidwalker slain
							provider = { "n", 248920 },	-- Deceitful Voidwalker
							coord = { 43.0, 83.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(264415),	-- Voidcaster's Bow
						i(264421),	-- Voidcaster's Channeler
						i(264418),	-- Voidcaster's Cleaver
						i(264422),	-- Voidcaster's Dagger
						i(264417),	-- Voidcaster's Greatsword
						i(264423),	-- Voidcaster's Reaver
						i(264419),	-- Voidcaster's Scepter
						i(264424),	-- Voidcaster's Staff
						i(264420),	-- Voidcaster's Warglaive
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.07, {	-- Shadowguard's Shadow
				q(92390, {	-- Risk for Research
					sourceQuests = { 86509 },	-- Friend or Fiend
					provider = { "n", 250677 },	-- Lanlae Noxa
					coord = { 39.8, 84.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
				}),
				q(92155, {	-- Object Exorcism
					sourceQuests = { 92390 },	-- Risk for Research
					provider = { "n", 249935 },	-- Lanlae Noxa
					coord = { 62.8, 66.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Sit in the Whispering Chair
							provider = { "o", 570643 },	-- Whispering Chair
						}),
						objective(2, {	-- 0/1 Reach into the Strange Barrel
							provider = { "o", 571058 },	-- Strange Barrel
						}),
						objective(3, {	-- 0/1 Search the Sinister Weapon Rack
							provider = { "o", 571056 },	-- Sinister Weapon Rack
						}),
					},
				}),
				q(92156, {	-- It Follows Me
					sourceQuests = { 92155 },	-- Object Exorcism
					provider = { "n", 249917 },	-- Havazza
					coord = { 64.7, 64.1, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/8 Defeated Shadowguard branded
							provider = { "i", 251278 },	-- Consuming Brand
						}),
					},
				}),
				q(92157, {	-- Ritual Activity
					sourceQuests = { 92156 },	-- It Follows Me
					provider = { "n", 249935 },	-- Lanlae Noxa
					coord = { 64.7, 64.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Haunted Weapon slain
							provider = { "n", 250885 },	-- Haunted Weapon
						}),
						objective(3, {	-- 0/1 Whispering Chair resisted
							provider = { "o", 571072 },	-- Whispering Chair
						}),
					},
				}),
				q(92158, {	-- Let it In
					sourceQuests = { 92157 },	-- Ritual Activity
					provider = { "n", 249935 },	-- Lanlae Noxa
					coord = { 62.9, 66.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(2, {	-- 0/1 Insidious Reflection slain
							provider = { "n", 248810 },	-- Insidious Reflection
						}),
					},
				}),
				q(92159, {	-- A Final Destination
					sourceQuests = { 92158 },	-- Let it In
					provider = { "n", 251277 },	-- Lanlae Noxa
					coord = { 69.1, 62.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						i(264307),	-- Breastplate of Darkened Deceit
						i(264306),	-- Mail of Darkened Deceit
						i(264304),	-- Robes of Darkened Deceit
						i(264305),	-- Vest of Darkened Deceit
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.08, {	-- A Gift, Given Freely
				q(92603, {	-- O Lonely Star
					sourceQuests = { 86509 },	-- Friend or Fiend
					provider = { "n", 252510 },	-- Orin Straylight
					coord = { 39.9, 84.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Wake up Orin Straylight
							provider = { "n", 254113 },	-- Orin Straylight
						}),
					},
				}),
				q(92604, {	-- Speak in Blood
					sourceQuests = { 92603 },	-- O Lonely Star
					provider = { "n", 254012 },	-- Orin Straylight
					coord = { 39.5, 38.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/50 Viscous Ichor
							provider = { "i", 256692 },	-- Viscous Ichor
							crs = {
								252682,	-- Hoarding Klaxid
								252683,	-- Scavenging Netherwasp
								252684,	-- Marrowmaw Kilivore
								254094,	-- Klaxid Moltling
							},
						}),
					},
				}),
				q(92605, {	-- Honest as Bone
					sourceQuests = { 92603 },	-- O Lonely Star
					provider = { "n", 254012 },	-- Orin Straylight
					coord = { 39.5, 38.1, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/8 Bone Splinter
							providers = {
								{ "i", 256694 },	-- Bone Splinter
								{ "o", 578030 },	-- Ancient Bone
								{ "o", 589095 },	-- Scavenger's Hoard
							},
							coords = {
								{ 31.4, 32.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 31.4, 36.4, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 32.6, 38.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 33.0, 30.4, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 33.5, 39.1, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 33.8, 33.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 34.2, 34.7, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 34.4, 35.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 34.4, 36.9, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 34.5, 37.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 34.7, 32.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 35.4, 34.7, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 35.6, 37.9, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 35.7, 36.8, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 35.8, 39.8, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 36.1, 40.9, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 36.3, 34.8, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 36.6, 37.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 36.7, 39.9, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 37.0, 35.7, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 37.5, 41.7, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 37.6, 39.3, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 37.9, 38.3, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
								{ 38.3, 37.3, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
							},
						}),
					},
				}),
				q(92606, {	-- Take Up Your Gift
					sourceQuests = {
						92604,	-- Speak in Blood
						92605,	-- Honest as Bone
					},
					provider = { "n", 252510 },	-- Orin Straylight
					coord = { 33.1, 36.3, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(6, {	-- 0/1 Shadow Chisel
							provider = { "i", 256549 },	-- Shadow Chisel
						}),
					},
				}),
				q(92607, {	-- And Carve New Shapes
					sourceQuests = { 92606 },	-- Take Up Your Gift
					provider = { "n", 254014 },	-- Orin Straylight
					coord = { 33.1, 36.4, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Free Orin from his shade
							provider = { "n", 254009 },	-- Orin Straylight
						}),
						objective(2, {	-- 0/1 Subdue Orin's Shade
							provider = { "n", 248870 },	-- Orin's Shade
						}),
						i(264310),	-- Cowl of Awakened Shadows
						i(264309),	-- Helmet of Awakened Shadows
						i(264308),	-- Mask of Awakened Shadows
						i(264311),	-- Warhelm of Awakened Shadows
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.09, {	-- Breaking the Triad
				{	-- Voidscar Arena: The ... Spire
					sourceQuests = { 86509 },	-- Friend or Fiend
					aqd = q(91565, {	-- Voidscar Arena: The Grief Spire
						qg = 257479,	-- Amari Lyndon <Renegade Combatant>
						coord = { 40.8, 84.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					}),
					hqd = q(91566, {	-- Voidscar Arena: The Hate Spire
						qg = 257478,	-- Dar'gul <Renegade Combatant>
						coord = { 34.8, 80.4, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					}),
				},
				{	-- Voidscar Arena: For My ...
					aqd = q(91597, {	-- Voidscar Arena: For My Alliance
						sourceQuest = 91565,	-- Voidscar Arena: The Grief Spire
						qg = 247375,	-- Vidious
						coord = { 74.0, 75.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					}),
					hqd = q(94844, {	-- Voidscar Arena: For My Horde
						sourceQuest = 91566,	-- Voidscar Arena: The Hate Spire
						qg = 247374,	-- Ziadan
						coord = { 23.6, 54.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					}),
					qi = 260948,	-- Enigmatic Voidclarion (QI!)
				},
				{	-- Voidscar Arena: The Bastion of ...
					aqd = q(91583, {	-- Voidscar Arena: The Bastion of Valor
						sourceQuest = 91565,	-- Voidscar Arena: The Grief Spire
						qg = 247375,	-- Vidious
						coord = { 74.0, 75.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
						qi = 247422,	-- Spiteful Shadowgraft (QI!)
					}),
					hqd = q(94845, {	-- Voidscar Arena: The Bastion of Might
						sourceQuest = 91566,	-- Voidscar Arena: The Hate Spire
						qg = 247374,	-- Ziadan
						coord = { 23.6, 54.2, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
						qi = 266183,	-- Enigmatic Voidclarion (QI!)
					}),
				},
				{	-- Voidscar Arena: A Familiar Grudge
					aqd = q(91599, {	-- Voidscar Arena: A Familiar Grudge [A]
						sourceQuests = {
							91597,	-- Voidscar Arena: For My Alliance
							91583,	-- Voidscar Arena: The Bastion of Valor
						},
						qg = 256782,	-- Vidious
						coord = { 50.9, 58.7, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					}),
					hqd = q(94849, {	-- Voidscar Arena: A Familiar Grudge [H]
						sourceQuests = {
							94844,	-- Voidscar Arena: For My Horde
							94845,	-- Voidscar Arena: The Bastion of Might
						},
						qg = 256796,	-- Ziadan
						coord = { 50.6, 59.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					}),
				},
				{	-- Voidscar Arena: Pre-Provoked Violence
					aqd = q(91598, {	-- Voidscar Arena: Pre-Provoked Violence [A]
						sourceQuests = {
							91597,	-- Voidscar Arena: For My Alliance
							91583,	-- Voidscar Arena: The Bastion of Valor
						},
						qg = 256782,	-- Vidious
						coord = { 50.9, 58.7, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					}),
					hqd = q(94848, {	-- Voidscar Arena: Pre-Provoked Violence [H]
						sourceQuests = {
							94844,	-- Voidscar Arena: For My Horde
							94845,	-- Voidscar Arena: The Bastion of Might
						},
						qg = 256796,	-- Ziadan
						coord = { 50.6, 59.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					}),
				},
				{	-- Voidscar Arena: Setting it Aside
					aqd = q(91600, {	-- Voidscar Arena: Setting it Aside [A]
						sourceQuests = {
							91599,	-- Voidscar Arena: A Familiar Grudge [A]
							91598,	-- Voidscar Arena: Pre-Provoked Violence [A]
						},
						qg = 256782,	-- Vidious
						coord = { 50.9, 58.7, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					}),
					hqd = q(94855, {	-- Voidscar Arena: Setting it Aside [H]
						sourceQuests = {
							94849,	-- Voidscar Arena: A Familiar Grudge [H]
							94848,	-- Voidscar Arena: Pre-Provoked Violence [H]
						},
						qg = 256796,	-- Ziadan
						coord = { 50.6, 59.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					}),
				},
				q(91605, {	-- Voidscar Arena: The Wrong Side
					sourceQuests = {
						91600,	-- Voidscar Arena: Setting it Aside [A]
						94855,	-- Voidscar Arena: Setting it Aside [H]
					},
					qg = 256815,	-- Vidious
					coord = { 53.7, 21.5, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/12 Spiteful monsters slain
							providers = {
								{ "n", 248005 },	-- Spiteful Minder
								{ "n", 248012 },	-- Coagulated Void
								{ "n", 256895 },	-- Spiteful Mindwarden
								{ "n", 248007 },	-- Devouring Spawn
								{ "n", 248013 },	-- Spiteful Consumptor
							},
						}),
						objective(2, {	-- 0/6 Shadowgraft Energy Containers destroyed
							provider = { "o", 558060 },	-- Shadowgraft Energy Container
						}),
					},
				}),
				q(91603, {	-- Voidscar Arena: Two Against One
					sourceQuests = {
						91600,	-- Voidscar Arena: Setting it Aside [A]
						94855,	-- Voidscar Arena: Setting it Aside [H]
					},
					qg = 256813,	-- Ziadan
					coord = { 53.5, 21.5, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Graftnode of Grief destroyed
							provider = { "o", 557566 },	-- Graftnode of Grief
						}),
						objective(2, {	-- 0/1 Graftnode of Hate destroyed
							provider = { "o", 557567 },	-- Graftnode of Hate
						}),
					},
				}),
				q(91606, {	-- Voidscar Arena: Clearing House
					sourceQuests = {
						91605,	-- Voidscar Arena: The Wrong Side
						91603,	-- Voidscar Arena: Two Against One
					},
					qgs = {
						256885,	-- Vidious
						256901,	-- Ziadan
					},
					coord = { 53.7, 11.3, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Trelus the Grafter slain
							provider = { "n", 247811 },	-- Trelus the Grafter
						}),
					},
				}),
				q(91694, {	-- Voidscar Arena: Breaking the Triad
					sourceQuest = 91606,	-- Voidscar Arena: Clearing House
					qg = 248015,	-- Charonus
					coord = { 53.6, 11.0, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Face Charonus's Voidscar Arena
							provider = { "n", 239167 },	-- Charonus
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.10, {	-- Go Low, Go Loud
				q(92657, {	-- The Brewing Storm
					sourceQuests = { 86522 },	-- Daylight is Breaking
					provider = { "n", 254510 },	-- Lysikas
					coord = { 36.0, 59.9, MAP.MIDNIGHT.VOIDSTORM },
					isBreadcrumb = true,
				}),
				q(92658, {	-- Tactical Acquisition
					sourceQuests = { 92657 },	-- The Brewing Storm
					provider = { "n", 254509 },	-- Lysikas
					coord = { 26.3, 68.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						o_repeated({
							coords = {
								{ 27.7, 62.3, MAP.MIDNIGHT.VOIDSTORM },
								{ 27.7, 63.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 28.3, 63.3, MAP.MIDNIGHT.VOIDSTORM },
								{ 28.8, 62.8, MAP.MIDNIGHT.VOIDSTORM },
								{ 29.3, 63.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 30.4, 62.5, MAP.MIDNIGHT.VOIDSTORM },
								{ 30.4, 63.9, MAP.MIDNIGHT.VOIDSTORM },
								{ 31.1, 64.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 31.8, 65.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 32.7, 65.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 32.8, 66.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 33.7, 66.3, MAP.MIDNIGHT.VOIDSTORM },
							},
							groups = {
								i(257728),	-- Condensed Void Shard (QI!)
								i(257727),	-- Condensed Void Reserves (QI!)
								i(257870),	-- Void Residue (QI!)
								o(609910),	-- Depleted Void Canister
								o(580092),	-- Brimming Void Canister
							},
						}),
					},
				}),
				q(92659, {	-- Resource Denial
					sourceQuests = { 92657 },	-- The Brewing Storm
					provider = { "n", 254509 },	-- Lysikas
					coord = { 26.3, 68.4, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(92660, {	-- Null Implements
					sourceQuests = {
						92659,	-- Resource Denial
						92658,	-- Tactical Acquisition
					},
					provider = { "n", 252947 },	-- Lysikas
					coord = { 35.7, 66.8, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Null Stabilizer
							providers = {
								{ "i", 257729 },	-- Null Stabilizer
								{ "o", 580095 },	-- Null Stabilizer
							},
							coord = { 33.6, 67.7, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Voidway Energist
							providers = {
								{ "i", 257730 },	-- Voidway Energist
								{ "o", 580096 },	-- Voidway Energist
							},
							coord = { 32.9, 67.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Singularity Forceps
							providers = {
								{ "i", 257731 },	-- Singularity Forceps
								{ "o", 580097 },	-- Singularity Forceps
							},
							coord = { 32.3, 70.9, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(92661, {	-- Hammer Meet Anvil
					sourceQuests = {
						92659,	-- Resource Denial
						92658,	-- Tactical Acquisition
					},
					provider = { "n", 252949 },	-- Riftblade Maella
					coord = { 35.7, 66.9, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Telumnus slain
							provider = { "n", 248872 },	-- Telumnus <Void Artificer>
							coord = { 32.4, 70.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(92662, {	-- Core Collapse
					sourceQuests = {
						92661,	-- Hammer Meet Anvil
						92660,	-- Null Implements
					},
					provider = { "n", 254513 },	-- Riftblade Maella
					coord = { 31.2, 68.2, MAP.MIDNIGHT.VOIDSTORM },
					qi = 260590,	-- Maella's Stormarion Core (PQI!)
					groups = {
						i(264325),	-- Mantle of the Stormarion Defender
						i(264326),	-- Pauldrons of the Stormarion Defender
						i(264328),	-- Shoulderpads of the Stormarion Defender
						i(264327),	-- Spaulders of the Stormarion Defender
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.11, {	-- Secrets in the Dark
				q(92939, {	-- It's Not Just a Rock!
					sourceQuests = { 86565 },	-- No Prayer for the Wicked
					qg = 253038,	-- Riftwalker Alayshen
					coord = { 36.9, 58.5, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/6 Ancient Rubble
							provider = { "i", 260363 },	-- Ancient Rubble
							crs = {
								255511,	-- Voidcraven Consumptor
								257955,	-- Gluttonous Ultradon
								258269,	-- Voidsated Consumptor
								259099,	-- Gluttonous Ultradon
								261255,	-- Gluttonous Ultradon
							},
						}),
					},
				}),
				q(92944, {	-- Sifting Through Void
					sourceQuest = 92939,	-- It's Not Just a Rock!
					qg = 253038,	-- Riftwalker Alayshen
					coord = { 40.2, 56.1, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(92946, {	-- Buried in the Dark
					sourceQuest = 92944,	-- Sifting Through Void
					qg = 253038,	-- Riftwalker Alayshen
					coord = { 40.2, 56.1, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(92948, {	-- In Over My Head
					sourceQuest = 92946,	-- Buried in the Dark
					qg = 253038,	-- Riftwalker Alayshen
					coord = { 40.2, 56.1, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Akintunde the Unstoppable slain
							provider = { "n", 255680 },	-- Akintunde the Unstoppable
							coord = { 39.6, 56.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(264404),	-- Repurposed Farstrider Boots
						i(264403),	-- Repurposed Farstrider Slippers
						i(264406),	-- Repurposed Farstrider Stompers
						i(264405),	-- Repurposed Farstrider Treads
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.12, {	-- Oaths to Family
				q(90838, {	-- Oaths and Heirlooms
					description = VIGNETTE_IS_SHOWN_ON_THE_MAP_AFTER_COMPLETING_DESCRIPTION,
					sourceQuests = { 90571 },	-- The Lay of the Beast
					provider = { "n", 244490 },	-- Kifaan
					coord = { 50.7, 73.2, MAP.MIDNIGHT.VOIDSTORM },
					isBreadcrumb = true,
				}),
				q(90845, {	-- Distant Memories
					sourceQuests = { 90838 },	-- Oaths and Heirlooms
					provider = { "n", 244499 },	-- Kifaan
					coord = { 44.7, 68.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/8 K'areshi Keepsake
							providers = {
								{ "i", 244775 },	-- K'areshi Keepsake
								{ "o", 542839 },	-- K'areshi Keepsake
							},
							coords = {
								{ 45.3, 69.5, MAP.MIDNIGHT.VOIDSTORM },
								{ 46.3, 68.0, MAP.MIDNIGHT.VOIDSTORM },
								{ 46.4, 71.4, MAP.MIDNIGHT.VOIDSTORM },
								{ 46.5, 70.0, MAP.MIDNIGHT.VOIDSTORM },
								{ 46.8, 67.8, MAP.MIDNIGHT.VOIDSTORM },
								{ 46.8, 72.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 47.5, 69.1, MAP.MIDNIGHT.VOIDSTORM },
								{ 47.5, 70.4, MAP.MIDNIGHT.VOIDSTORM },
								{ 47.6, 68.3, MAP.MIDNIGHT.VOIDSTORM },
								{ 47.6, 71.4, MAP.MIDNIGHT.VOIDSTORM },
								{ 48.5, 70.0, MAP.MIDNIGHT.VOIDSTORM },
							},
						}),
					},
				}),
				q(90844, {	-- Fits of Lucidity
					sourceQuests = { 90838 },	-- Oaths and Heirlooms
					provider = { "n", 244499 },	-- Kifaan
					coord = { 44.7, 68.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/8 Interrogated Data
							provider = { "i", 244146 },	-- Interrogated Data
							crs = {
								239422,	-- Overcroft Militant
								239438,	-- Overcroft Skypiercer
								239440,	-- Overcroft Ascendant
								239441,	-- Overcroft Technician
								244836,	-- Overcroft Inquisitor
							},
						}),
					},
				}),
				q(90847, {	-- Truth From Power
					sourceQuests = {
						90845,	-- Distant Memories
						90844,	-- Fits of Lucidity
					},
					provider = { "n", 244499 },	-- Kifaan
					coord = { 44.7, 68.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Questioner Xen'daan slain
							provider = { "n", 244638 },	-- Questioner Xen'daan
							coord = { 44.8, 71.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Sombersong's Necklace
							provider = { "i", 245628 },	-- Sombersong's Necklace
							coord = { 44.8, 71.2, MAP.MIDNIGHT.VOIDSTORM },
							cr = 244638,	-- Questioner Xen'daan
						}),
					},
				}),
				q(90848, {	-- She Started the Fire
					sourceQuests = { 90847 },	-- Truth From Power
					provider = { "n", 244499 },	-- Kifaan
					coord = { 44.7, 68.6, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(90851, {	-- Eating Their Own
					sourceQuests = { 90848 },	-- She Started the Fire
					provider = { "n", 244516 },	-- Kifaan
					coord = { 37.7, 48.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/12 Shadowguard Engineers and Infusers slain
							providers = {
								{ "n", 244608 },	-- Shadowguard Engineer
								{ "n", 244610 },	-- Shadowguard Infuser
							},
							coords = {
								{ 38.8, 46.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 37.0, 45.2, MAP.MIDNIGHT.VOIDSTORM },
							},
						}),
					},
				}),
				q(90852, {	-- Techno-Magnetic Pulse
					sourceQuests = { 90848 },	-- She Started the Fire
					provider = { "n", 244516 },	-- Kifaan
					coord = { 37.7, 48.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/3 Caged Betrayers freed
							provider = { "n", 246096 },	-- Caged Betrayer
							coord = { 38.8, 46.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Veraan freed
							provider = { "n", 245813 },	-- Veraan <The Shadowguard>
							coord = { 36.8, 45.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Crackling Energy Vessel collected
							provider = { "o", 542832 },	-- Crackling Energy Vessel
							coord = { 38.0, 47.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(93396, {	-- Bursting at the Seams
					sourceQuests = {
						90852,	-- Techno Magnetic Pulse
						90851,	-- Eating Their Own
					},
					provider = { "n", 244516 },	-- Kifaan
					coord = { 36.3, 44.0, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(90858, {	-- Repress the Oppressors
					sourceQuests = { 93396 },	-- Bursting at the Seams
					provider = { "n", 244522 },	-- Veraan
					coord = { 36.3, 44.0, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/100% Shadowguard operation disrupted
							providers = {
								{ "n", 244615 },	-- Arcane Elemental
								{ "n", 245467 },	-- Shadowguard Adept
								{ "n", 244606 },	-- Shadowguard Technician
								{ "n", 245614 },	-- Arcane Elemental
								{ "n", 245461 },	-- Shadowguard Voidweaver
								{ "n", 244621 },	-- Shadowguard Automaton
								{ "o", 543725 },	-- Volatile Energy Reservoir
								{ "o", 543716 },	-- Fragile Energy Piping
								{ "o", 543427 },	-- Fragile Energy Piping
								{ "o", 548730 },	-- Fragile Energy Piping
								{ "o", 543422 },	-- Fragile Energy Piping
								{ "o", 548727 },	-- Fragile Energy Piping
							},
						}),
					},
				}),
				q(90860, {	-- Shedding the Yoke
					sourceQuests = { 90858 },	-- Bursting at the Seams
					provider = { "n", 244522 },	-- Veraan
					coord = { 37.4, 39.5, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Soulbinder D'zaar slain
							provider = { "n", 244661 },	-- Soulbinder D'zaar
							coord = { 37.2, 37.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(264409),	-- Void Resister's Greaves
						i(264408),	-- Void Resister's Leggings
						i(264410),	-- Void Resister's Legguards
						i(264407),	-- Void Resister's Pantaloons
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.13, {	-- To Be Changed
				q(91533, {	-- What We Leave Behind
					sourceQuests = { 86522 },	-- Daylight is Breaking
					provider = { "n", 249034 },	-- Riftwalker Sideras
					coord = { 53.7, 69.9, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Hieron's Journal
							providers = {
								{ "i", 248207 },	-- Hieron's Journal
								{ "o", 567709 },	-- Hieron's Belongings
							},
						}),
						objective(2, {	-- 0/1 A Worn Envelope
							providers = {
								{ "i", 248209 },	-- A Worn Envelope
								{ "o", 567709 },	-- Hieron's Belongings
							},
						}),
					},
				}),
				q(91535, {	-- Home Sweet Grave
					sourceQuests = { 91533 },	-- What We Leave Behind
					provider = { "n", 248616 },	-- Riftblade Astre
					coord = { 41.8, 74.8, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/8 Ghostflower Leaves
							providers = {
								{ "i", 248241 },	-- Ghostflower Leaves
								{ "o", 555428 },	-- Mature Ghostflower
							},
							coords = {
								{ 41.2, 77.1, MAP.MIDNIGHT.VOIDSTORM },
								{ 41.3, 78.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 42.1, 77.9, MAP.MIDNIGHT.VOIDSTORM },
								{ 42.4, 71.1, MAP.MIDNIGHT.VOIDSTORM },
								{ 42.9, 72.4, MAP.MIDNIGHT.VOIDSTORM },
								{ 43.2, 73.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 43.3, 74.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 43.4, 73.0, MAP.MIDNIGHT.VOIDSTORM },
								{ 43.7, 75.9, MAP.MIDNIGHT.VOIDSTORM },
								{ 44.1, 75.0, MAP.MIDNIGHT.VOIDSTORM },
							},
						}),
					},
				}),
				q(91536, {	-- Like a Weed
					sourceQuests = { 91533 },	-- What We Leave Behind
					provider = { "n", 248616 },	-- Riftblade Astre
					coord = { 41.8, 74.8, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/100% Wildlife around Locus Point slain
							providers = {
								{ "n", 247590 },	-- Ridge Consumptor
								{ "n", 247816 },	-- Ridge Scavenger
								{ "n", 248551 },	-- Predatory Voidscythe
							},
							coords = {
								{ 42.8, 76.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 43.4, 72.9, MAP.MIDNIGHT.VOIDSTORM },
								{ 41.8, 77.4, MAP.MIDNIGHT.VOIDSTORM },
							},
						}),
					},
				}),
				q(91537, {	-- Confronting It
					sourceQuests = {
						91535,	-- Home Sweet Grave
						91536,	-- Like a Weed
					},
					provider = { "n", 248616 },	-- Riftblade Astre
					coord = { 41.9, 74.5, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Shade of Grief slain
							provider = { "n", 241627 },	-- Shade of Grief
							coord = { 39.6, 76.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(91541, {	-- Unchecked Emotions
					sourceQuests = { 91537 },	-- Confronting It
					provider = { "n", 248616 },	-- Riftblade Astre
					coord = { 41.9, 74.5, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(91542, {	-- The Town Inside Me
					sourceQuests = { 91541 },	-- Unchecked Emotions
					provider = { "n", 248072 },	-- Riftblade Astre
					coord = { 52.1, 69.6, MAP.MIDNIGHT.VOIDSTORM },
					qi = 248722,	-- Ghostflower Tea (PQI!)
					groups = {
						objective(1, {	-- 0/1 Umbric given tea
							provider = { "n", 235698 },	-- Magister Umbric
							coord = { 52.2, 69.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(4, {	-- 0/1 Maella given tea
							provider = { "n", 247595 },	-- Riftblade Maella
							coord = { 52.4, 72.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(91544, {	-- Familiar Energies
					sourceQuest = 91542,	-- The Town Inside Me
					qgs = {
						249045,	-- Riftblade Astre
						249130,	-- Ren'dorei Ghostblade (mobileNPC)
					},
					coord = { 62.4, 82.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Echo of a Last Stand inspected
							provider = { "o", 567738 },	-- Echo of a Last Stand
							coord = { 62.4, 82.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Second Echo tracked
							provider = { "o", 556498 },	-- Echo of a Wounded Retreat
							coord = { 61.2, 80.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Third Echo tracked
							provider = { "o", 567396 },	-- Echo of Burning Revenge
							coord = { 59.6, 79.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(4, {	-- 0/1 Fourth Echo tracked
							provider = { "o", 567397 },	-- Echo of Stolen Magic
							coord = { 59.5, 77.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(5, {	-- 0/1 Final Echo tracked
							provider = { "o", 567398 },	-- Echo of the Invading Rift
							coord = { 58.5, 78.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(91543, {	-- Retaking Control
					sourceQuest = 91542,	-- The Town Inside Me
					qgs = {
						249045,	-- Riftblade Astre
						249130,	-- Ren'dorei Ghostblade (mobileNPC)
					},
					coord = { 62.4, 82.4, MAP.MIDNIGHT.VOIDSTORM },
					qi = 248724,	-- Scout's Sights (QI!)
					groups = {
						objective(1, {	-- 0/100% Signal Astre to hook a harrower or siphoid
							providers = {
								{ "n", 240492 },	-- Prowling Harrower
								{ "n", 242437 },	-- Bleakwing Harrower
								{ "n", 243888 },	-- Siphoid Drone
								{ "n", 240497 },	-- Scavenging Harrower
								{ "n", 243887 },	-- Obscurion Broodlord
							},
						}),
					},
				}),
				q(91963, {	-- Running Amok
					sourceQuest = 91542,	-- The Town Inside Me
					qgs = {
						249045,	-- Riftblade Astre
						249130,	-- Ren'dorei Ghostblade (mobileNPC)
					},
					coord = { 62.4, 82.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/15 Latent Shadowgraft
							provider = { "i", 249387 },	-- Latent Shadowgraft
							crs = {
								235498,	-- Slavering Ultradon
								235636,	-- Obscurion Tormentor
								235637,	-- Obscurion Subjugator
								240492,	-- Prowling Harrower
								240497,	-- Scavenging Harrower
								242437,	-- Bleakwing Harrower
								243658,	-- Void-Yoked Shredclaw
								243813,	-- Feral Ultradon
								243887,	-- Obscurion Broodlord
								243888,	-- Siphoid Drone
							},
						}),
					},
				}),
				q(91545, {	-- Stronger Than Before
					sourceQuests = {
						91544,	-- Familiar Energies
						91543,	-- Retaking Control
						91963,	-- Running Amok
					},
					qg = 249130,	-- Ren'dorei Ghostblade (mobileNPC)
					coord = { 58.2, 78.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Notatus the Riftscarred slain
							provider = { "n", 247625 },	-- Notatus the Riftscarred
							coord = { 57.2, 78.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(91546, {	-- To Be Changed
					sourceQuest = 91545,	-- Stronger Than Before
					qg = 248072,	-- Riftblade Astre
					coord = { 52.0, 69.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(4, {	-- 0/1 Ghostflower Tea brewed
							provider = { "o", 556513 },	-- Ghostflower Tea
							coord = { 31.7, 87.8, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						objective(5, {	-- 0/1 Knife borrowed
							provider = { "o", 586807 },	-- Elven Cutlery
							coord = { 31.3, 88.1, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						objective(6, {	-- 0/1 Sunfruit Wedge
							providers = {
								{ "i", 249724 },	-- Sunfruit Wedge
								{ "o", 556511 },	-- Sunfruit
							},
							coord = { 31.8, 87.4, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						objective(7, {	-- 0/1 Sunfruit added to Ghostflower Tea
							provider = { "o", 586733 },	-- Ghostflower Tea
							coord = { 31.7, 87.7, MAP.MIDNIGHT.SILVERMOON_CITY },
						}),
						--
						n(MAILBOX, {	-- You receive this through the mailbox some time after completing the quest
							i(249689),	-- Ghostflower Tea with Sunfruit
						}),
						--
						i(264412),	-- Sin'dorei Magister's Keepsake
						i(264411),	-- Thief's Ring of Remembrance
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.14, {	-- A Dance with the Devil
				q(90914, {	-- A Born Killer
					sourceQuests = { 86521 },	-- Nexus-Point Xenas: Eclipse
					provider = { "n", 243907 },	-- Decimus
					coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/15 Void Essence
							provider = { "i", 248086 },	-- Void Essence
						}),
					},
				}),
				q(90915, {	-- Artifice of Aggression
					sourceQuests = { 90914 },	-- A Born Killer
					provider = { "n", 243907 },	-- Decimus
					coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(3, {	-- 0/1 Light Shard
							providers = {
								{ "i", 248281 },	-- Light Shard
								{ "o", 565238 },	-- Light Shard
							},
							coord = { 50.9, 68.7, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(4, {	-- 0/1 Blade imbued with Light
							provider = { "n", 248549 },	-- Half-Formed Blade
							coord = { 51.2, 68.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(90916, {	-- Seek to Destroy
					sourceQuests = { 90915 },	-- Artifice of Aggression
					provider = { "n", 243907 },	-- Decimus
					coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(90917, {	-- Harvester of Savagery
					sourceQuests = { 90916 },	-- Seek to Destroy
					provider = { "n", 244929 },	-- Decimus
					coord = { 61.3, 61.9, MAP.MIDNIGHT.VOIDSTORM },
					qi = 248593,	-- Nascent Blade (PQI!)
				}),
				q(90918, {	-- The Unforgiven
					sourceQuests = { 90916 },	-- Seek to Destroy
					provider = { "n", 244929 },	-- Decimus
					coord = { 61.3, 61.9, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Noxian slain
							provider = { "n", 244935 },	-- Noxian
							coord = { 66.2, 60.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Averus slain
							provider = { "n", 244936 },	-- Averus
							coord = { 64.6, 63.2, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Tenebre slain
							provider = { "n", 244937 },	-- Tenebre
							coord = { 64.8, 60.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(90919, {	-- The Fiend that Failed
					sourceQuests = {
						90918,	-- The Unforgiven
						90917,	-- Harvester of Savagery
					},
					provider = { "n", 244929 },	-- Decimus
					coord = { 61.3, 61.9, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Vortensiun slain
							provider = { "n", 244939 },	-- Vortensiun
							coord = { 63.4, 58.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(90920, {	-- Warmth for the Soul
					sourceQuests = { 90919 },	-- The Fiend that Failed
					provider = { "n", 244948 },	-- Decimus
					coord = { 59.1, 56.7, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Speak with Decimus
							provider = { "n", 244948 },	-- Decimus
							coord = { 59.0, 56.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(90923, {	-- Shepherd of Fear
					sourceQuests = { 90920 },	-- Warmth for the Soul
					provider = { "n", 244948 },	-- Decimus
					coord = { 59.1, 56.7, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/100% Void Essence absorbed in the Gnawing Reach
							providers = {
								{ "n", 254539 },	-- Void Essence Mote
								{ "n", 254527 },	-- Void Essence Font
								{ "n", 252550 },	-- Delectable Treat?
							},
							coord = { 58.4, 55.6, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Blade returned to Decimus
							provider = { "n", 252853 },	-- Decimus
							coord = { 47.2, 49.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(90922, {	-- The Fallen Wake
					sourceQuests = { 90920 },	-- Warmth for the Soul
					provider = { "n", 251891 },	-- Lingering Shade (mobileNPC)
					coord = { 59.1, 56.7, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/3 Familiar Shade freed
							provider = { "n", 244981 },	-- Familiar Shade
							coord = { 57.8, 54.8, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Glowering Shade freed
							provider = { "n", 252455 },	-- Glowering Shade
							coord = { 50.4, 45.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(90924, {	-- The Wicked End
					sourceQuests = {
						90922,	-- The Fallen Wake
						90923,	-- Shepherd of Fear
					},
					provider = { "n", 252853 },	-- Decimus
					coord = { 47.3, 49.1, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Decimus slain
							provider = { "n", 245060 },	-- Decimus
							coord = { 46.0, 49.8, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(3, {	-- 0/1 Decimus questioned
							provider = { "n", 243907 },	-- Decimus
							coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(264431),	-- Voidformed Caster
						i(264425),	-- Voidformed Cleaver
						i(264433),	-- Voidformed Impaler
						i(264427),	-- Voidformed Poker
						i(264432),	-- Voidformed Protector
						i(264428),	-- Voidformed Shooter
						i(264429),	-- Voidformed Slasher
						i(264426),	-- Voidformed Smasher
						i(264430),	-- Voidformed Stabber
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.15, {	-- A Domanaar's Best Friend
				q(91363, {	-- Harvest of Darkness
					sourceQuests = { 86509 },	-- Friend or Fiend
					provider = { "n", 246727 },	-- Ravenia
					coord = { 52.1, 67.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/10 Void-Infused Morsel
							provider = { "i", 246372 },	-- Void-Infused Morsel
							crs = {
								247444,	-- Infused Klaxid
								247445,	-- Drifting Stormray
								247490,	-- Mature Consumptor
								247491,	-- Larval Consumptor
								248220,	-- Fledgling Klaxid
							},
						}),
						objective(2, {	-- 0/6 Glaring Glowcap
							providers = {
								{ "i", 246661 },	-- Glaring Glowcap
								{ "o", 556121 },	-- Radiant Glowcap
							},
							coords = {
								{ 51.4, 75.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 52.4, 75.9, MAP.MIDNIGHT.VOIDSTORM },
								{ 52.7, 74.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 53.2, 73.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 53.3, 72.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 53.3, 74.8, MAP.MIDNIGHT.VOIDSTORM },
								{ 53.9, 71.2, MAP.MIDNIGHT.VOIDSTORM },
								{ 54.0, 72.4, MAP.MIDNIGHT.VOIDSTORM },
								{ 54.2, 67.5, MAP.MIDNIGHT.VOIDSTORM },
								{ 54.2, 73.7, MAP.MIDNIGHT.VOIDSTORM },
								{ 54.7, 71.5, MAP.MIDNIGHT.VOIDSTORM },
								{ 54.9, 68.8, MAP.MIDNIGHT.VOIDSTORM },
								{ 55.0, 67.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 55.6, 70.6, MAP.MIDNIGHT.VOIDSTORM },
								{ 55.7, 69.9, MAP.MIDNIGHT.VOIDSTORM },
								{ 55.8, 68.3, MAP.MIDNIGHT.VOIDSTORM },
							},
						}),
					},
				}),
				q(91380, {	-- Belly of the Beast
					sourceQuests = { 91363 },	-- Harvest of Darkness
					provider = { "n", 246727 },	-- Ravenia
					coord = { 52.1, 67.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Uncooked Void Meat added to cookpot
							provider = { "o", 556497 },	-- Uncooked Void Meat
							coord = { 51.2, 67.7, MAP.MIDNIGHT.VOIDSTORM },
						}),
						objective(2, {	-- 0/1 Unprepared Glowcaps added to cookpot
							provider = { "o", 556499 },	-- Unprepared Glowcaps
							coord = { 51.2, 67.7, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(91382, {	-- Mighty and Superior
					sourceQuests = { 91380 },	-- Belly of the Beast
					provider = { "n", 246727 },	-- Ravenia
					coord = { 52.1, 67.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Den-Gorger Zitoc slain
							provider = { "n", 247559 },	-- Den-Gorger Zitoc
							coord = { 48.0, 75.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(260922),	-- Fidoficus (PET!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61864.16, {	-- A More Potent Foe
				--'This Questline contains the story of Leona Darkstrider becoming the first Devourer Demon Hunter'
				q(92505, {	-- Truth of the Past
					sourceQuests = { 86543 },	-- Magisters' Terrace: Homecoming
					provider = { "n", 252110 },	-- Leona Darkstrider
					coord = { 53.2, 70.4, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(92506, {	-- The Soul Price
					sourceQuests = { 92505 },	-- Truth of the Past
					provider = { "n", 256285 },	-- Allari the Souleater
					coord = { 52.9, 14.2, EREDATH },
					groups = {
						objective(6, {	-- 0/8 Spirits released
							providers = {
								{ "n", 252210 },	-- Forsaken Denizen
								{ "n", 252213 },	-- Agitated Citizen
								{ "n", 252215 },	-- Unstable Consul
								{ "n", 252212 },	-- Agitated Citizen
								{ "n", 252214 },	-- Restless Novitiate
								{ "n", 252216 },	-- Forsaken Denizen
							},
						}),
					},
				}),
				q(92507, {	-- A More Potent Foe
					sourceQuests = { 92506 },	-- The Soul Price
					provider = { "n", 256285 },	-- Allari the Souleater
					coord = { 52.9, 14.2, EREDATH },
				}),
				q(92508, {	-- The Mark of Sacrifice
					sourceQuest = 92507,	-- A More Potent Foe
					qg = 252109,	-- Allari the Souleater
					coord = { 53.2, 70.4, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(92509, {	-- One Cruel Implement
					sourceQuest = 92507,	-- A More Potent Foe
					qg = 252109,	-- Allari the Souleater
					coord = { 53.2, 70.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Talon of the Towering Ultradon
							provider = { "i", 254671 },	-- Talon of the Towering Ultradon
							coord = { 26.8, 53.2, MAP.MIDNIGHT.VOIDSTORM },
							cr = 238409,	-- Towering Ultradon
						}),
					},
				}),
				q(92510, {	-- Dark Infusion
					description = IF_YOU_GET_STUCK_ON_THIS_QUEST_WHERE_DESCRIPTION,
					sourceQuests = {
						92508,	-- The Mark of Sacrifice
						92509,	-- One Cruel Implement
					},
					qg = 252109,	-- Allari the Souleater
					coord = { 53.2, 70.4, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(1, {	-- 0/1 Waves Complete
							provider = { "n", 253404 },	-- Furion <The Hand of Ravenor>
							coord = { 60.2, 44.0, MAP.MIDNIGHT.VOIDSTORM },
						}),
					},
				}),
				q(92511, {	-- Event Horizon
					sourceQuest = 92510,	-- Dark Infusion
					qg = 235698,	-- Magister Umbric
					coord = { 52.2, 69.7, MAP.MIDNIGHT.VOIDSTORM },
				}),
				q(92512, {	-- Devourer
					sourceQuest = 92511,	-- Event Horizon
					qg = 253948,	-- Leona Darkstrider
					coord = { 52.1, 69.6, MAP.MIDNIGHT.VOIDSTORM },
					groups = {
						objective(2, {	-- 0/1 Ravenor defeated
							provider = { "n", 250805 },	-- Princeps Ravenor <Devourer of the Lost>
							coord = { 51.4, 55.8, MAP.MIDNIGHT.VOIDSTORM },
						}),
						i(267004),	-- Twinblade of the Devourer
					},
				}),
			}),
		}),
		n(BONUS_OBJECTIVES, {
			q(92641, {	-- Bloodying the Plain
				description = BECOME_AVAILABLE_DURING_CUT_HER_STRINGS_DESCRIPTION,
				sourceQuests = { 91145 },	-- The Conquered Heroes
				coord = { 56.5, 86.4, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			}),
		}),
		--Zone buffs console tutorial (warbound?)
		q(93970, {	-- Researching the Storm
			sourceQuests = { 86509 },	-- Friend or Fiend
			provider = { "n", 248328 },	-- Void Researcher Anomander
			coord = { 52.6, 72.9, MAP.MIDNIGHT.VOIDSTORM },
			groups = {
				currency(3400),	-- Uncontaminated Void Sample
				--spell(1225312),	-- Amassing Voidlust
			},
		}),
		q(94790, {	-- Research Console: Exploring the Void
			sourceQuests = { 93970 },	-- Researching the Storm
			provider = { "n", 248328 },	-- Void Researcher Anomander
			coord = { 52.6, 72.9, MAP.MIDNIGHT.VOIDSTORM },
			isWeekly = true,
			groups = {
				currency(3400),	-- Uncontaminated Void Sample
			},
		}),
		-- To Master's Perch (Not a breadcrumb)
		q(93810, {	-- Masters' Perch
			--sourceQuests = { 86565 },	-- No Prayer for the Wicked
			provider = { "n", 254765 },	-- Perodius
			coord = { 51.3, 67.7, MAP.MIDNIGHT.VOIDSTORM },
		}),
		--Slayer's Rise
		q(91197, {	-- Collecting Remains
			sourceQuests = { 86549 },	-- No Fear of the Dark
			provider = { "n", 245976 },	-- Deminos Darktrance
			coord = { 38.8, 81.5, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			isDaily = true,
			groups = {
				objective(1, {	-- 0/50 Void-Tainted Remains
					providers = {
						{ "i", 245937 },	-- Void-Tainted Remains
						{ "o", 554772 },	-- Void-Tainted Remains
					},
				}),
			},
		}),
		q(89354, {	-- Preparing for Battle
			sourceQuests = { 86549 },	-- No Fear of the Dark
			provider = { "n", 245976 },	-- Deminos Darktrance
			coord = { 38.8, 81.5, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			isWeekly = true,
			groups = {
				o(554772, {	-- Void-Tainted Remains
					i(245937),	-- Void-Tainted Remains (QI!)
				}),
			},
		}),
		q(93865, {	-- Make Your Name
			sourceQuests = { 86549 },	-- No Fear of the Dark
			provider = { "n", 245571 },	-- Sador
			coord = { 36.0, 81.3, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			isDaily = true,
			groups = {
				objective(1, {	-- 0/1 Win a duel against a player or Masters' Champion
					provider = { "i", 262967 },	-- Domanaar Dueling Flag
				}),
			},
		}),
		q(94408, {	-- Contract of Service
			qg = 257501,	-- Pursewarden of Grief
			coord = { 41.0, 83.8, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/10 Contract of Service
					provider = { "i", 264380 },	-- Contract of Service
				}),
			},
		}),
		q(94409, {	-- Contract of Service
			qg = 257502,	-- Tallymaster of Hate
			coord = { 34.7, 80.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/10 Contract of Service
					provider = { "i", 264380 },	-- Contract of Service
				}),
			},
		}),
		q(94056, {	-- A Golden Pull [A]
			qg = 257130,	-- Vidious <Domanaar of Grief>
			coord = { 40.8, 83.9, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Golden Vidious Card
					providers = {
						{ "i", 264188 },	-- Golden Vidious Card
						{ "o", 433370 },	-- War Supply Chest
					},
				}),
			},
		}),
		q(94057, {	-- A Golden Pull [H]
			qg = 257132,	-- Ziadan <Domanaar of Hate>
			coord = { 34.8, 80.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Golden Ziadan Card
					providers = {
						{ "i", 264189 },	-- Golden Ziadan Card
						{ "o", 433369 },	-- War Supply Chest
					},
				}),
			},
		}),
		q(94402, {	-- Old War Grudge [A]
			qg = 257479,	-- Amari Lyndon
			coord = { 40.8, 83.9, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Gar'chak Skullcleave's Head
					provider = { "i", 264363 },	-- Gar'chak Skullcleave's Head
					cr = 257231,	-- Gar'chak Skullcleave <Ziadan's Proxy>
				}),
			},
		}),
		q(94403, {	-- Old War Grudge [H]
			qg = 257478,	-- Dar'gul
			coord = { 34.8, 80.4, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/1 Hardin Steellock's Head
					provider = { "i", 264364 },	-- Hardin Steellock's Head
					cr = 257199,	-- Hardin Steellock <Vidious' Proxy>
				}),
			},
		}),
		q(94052, {	-- The Domanaar's Plan [A]
			qg = 257130,	-- Vidious <Domanaar of Grief>
			coord = { 40.8, 83.9, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			races = ALLIANCE_ONLY,
			groups = {
				objective(1, {	-- 0/6 Ziadan's Stolen Battleplans
					provider = { "i", 264191 },	-- Ziadan's Stolen Battleplans
					crs = {
						257352,	-- Warden of Hate
						257373,	-- Strategist of Ziadan
					},
				}),
			},
		}),
		q(94055, {	-- The Domanaar's Plan [H]
			qg = 257132,	-- Ziadan <Domanaar of Hate>
			coord = { 34.8, 80.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			races = HORDE_ONLY,
			groups = {
				objective(1, {	-- 0/6 Vidious' Stolen Battleplans
					provider = { "i", 264192 },	-- Vidious' Stolen Battleplans
					crs = {
						257392,	-- Warden of Grief
						257417,	-- Grief Schemer
					},
				}),
			},
		}),
		q(93999, {	-- Void Post Control [A]
			qg = 257130,	-- Vidious <Domanaar of Grief>
			coord = { 40.8, 83.9, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			races = ALLIANCE_ONLY,
		}),
		q(93997, {	-- Void Post Control [H]
			qg = 257132,	-- Ziadan <Domanaar of Hate>
			coord = { 34.8, 80.6, MAP.MIDNIGHT.SLAYERS_RISE_OUTDOOR },
			races = HORDE_ONLY,
		}),
		-- Voidforge
		q(94623, {	-- Building the Voidforge
			--sourceQuests = { ??? },	-- ???
			provider = { "n", 243907 },	-- Decimus
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			groups = {
				objective(1, {	-- 0/3 Elementary Voidcore Shard
					provider = { "i", 265695 },	-- Elementary Voidcore Shard
				}),
			},
		}),
		q(94625, {	-- An Elementary Voidcore
			sourceQuests = { 94623 },	-- Building the Voidforge
			qgs = {
				243907,	-- Decimus
				248583,	-- Decimus
			},
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			repeatable = true,
			groups = {
				objective(1, {	-- 0/3 Elementary Voidcore Shard
					provider = { "i", 265695 },	-- Elementary Voidcore Shard
				}),
			},
		}),
		q(94675, {	-- Voidforge Reforged
			sourceQuests = { 94625 },	-- An Elementary Voidcore (TODO: unsure if weekly is good questID as source)
			provider = { "n", 243907 },	-- Decimus
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			timeline = { REMOVED_12_1_0 },
		}),
		q(95268, {	-- New Tools, New Heights
			sourceQuests = { 94675 },	-- Voidforge Reforged
			provider = { "n", 243907 },	-- Decimus
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			timeline = { ADDED_12_0_5, REMOVED_12_1_0 },
			groups = {
				objective(1, {	-- 0/1 Hungering Oblivium catalyzed
					provider = { "i", 269668 },	-- Hungering Oblivium
				}),
			},
		}),
		q(95373, {	-- A Nebulous Endeavour
			sourceQuests = { 94675 },	-- Voidforge Reforged
			provider = { "n", 243907 },	-- Decimus
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			timeline = { ADDED_12_0_5, REMOVED_12_1_0 },
			repeatable = true,
		}),
		q(95279, {	-- Nebulous Voidcores: Gold
			sourceQuests = { 95373 },	-- A Nebulous Endeavour
			provider = { "n", 243907 },	-- Decimus
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			timeline = { ADDED_12_0_5, REMOVED_12_1_0 },
			repeatable = true,
		}),
		q(95290, {	-- Nebulous Voidcores: Voidlight Marl
			sourceQuests = { 95373 },	-- A Nebulous Endeavour
			provider = { "n", 243907 },	-- Decimus
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			timeline = { ADDED_12_0_5, REMOVED_12_1_0 },
			repeatable = true,
		}),
		q(95304, {	-- Nebulous Voidcores: Veteran Dawncrest
			sourceQuests = { 95373 },	-- A Nebulous Endeavour
			provider = { "n", 243907 },	-- Decimus
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			timeline = { ADDED_12_0_5, REMOVED_12_1_0 },
			repeatable = true,
		}),
		q(95269, {	-- Feeding the Nilhammer
			sourceQuests = { 95268 },	-- New Tools, New Heights
			provider = { "n", 243907 },	-- Decimus
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			timeline = { ADDED_12_0_5, REMOVED_12_1_0 },
			isWeekly = true,
			groups = {
				objective(1, {	-- 0/1 Hungering Oblivium catalyzed
					provider = { "i", 269668 },	-- Hungering Oblivium
				}),
			},
		}),
		q(95271, {	-- The Ascendant Nilhammer
			provider = { "n", 243907 },	-- Decimus
			coord = { 51.2, 68.4, MAP.MIDNIGHT.VOIDSTORM },
			timeline = { ADDED_12_0_5, REMOVED_12_1_0 },
			groups = { i(268650) },	-- Ascendant Voidshard
		}),
	}),
});
root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.VOIDSTORM, {
			n(QUESTS, {
				-- During questing
				--q(89196),	-- Zone Choice Made (spellID 1254861), same hqt as previously.
				q(92633),	-- during 90922 (The Fallen Wake), absorb light from n(252619),	-- Fallen Defender
				q(93515),	-- Triggered after turning 'Magisters' Terrace: Homecoming' (86543)
				q(96244),	-- Triggered after turning 'Ambition's Reward' (91343)
				q(94448),	-- after turn in questID 91694 (Voidscar Arena: Breaking the Triad) TODO: I'm not sure why there wasn't report about it
				q(95308, name(HEADERS.Item, 260697)),	-- Receiving Lab-grown Stormray when using 'Wings of the Void' 1270742
			}),
		}),
	}),
}));
