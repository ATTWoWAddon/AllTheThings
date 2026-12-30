---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local BECOMES_AVAILABLE_AFTER_DAILY_RESET_DESCRIPTION = createLocalizationString({
	readable = "Becomes available after daily reset.",
	constant = "BECOMES_AVAILABLE_AFTER_DAILY_RESET_DESCRIPTION",
	export = true,
	text = {
		en = "Becomes available after daily reset.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "每日重置后可用。",
		-- TODO: tw = "",
	},
});
local LOOK_FOR_ARATHI_CAPTIVES_IN_THE_AREA_THEY_DESCRIPTION = createLocalizationString({
	readable = "Look for Arathi Captives in the area. They are an illusion. You can find Kobyss Shadesh...",
	constant = "LOOK_FOR_ARATHI_CAPTIVES_IN_THE_AREA_THEY_DESCRIPTION",
	export = true,
	text = {
		en = "Look for Arathi Captives in the area. They are an illusion. You can find Kobyss Shadeshapers right behind them.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在该区域寻找阿拉希俘虏。他们是幻象。你可以在他们正后方找到科比斯织影者。",
		-- TODO: tw = "",
	},
});
local THIS_QUEST_IS_ONLY_OBTAINABLE_AS_EITHER_A_DESCRIPTION = createLocalizationString({
	readable = "This quest is only obtainable as either a Death Knight, Demon Hunter, Shadow Priest, or...",
	constant = "THIS_QUEST_IS_ONLY_OBTAINABLE_AS_EITHER_A_DESCRIPTION",
	export = true,
	text = {
		en = "This quest is only obtainable as either a Death Knight, Demon Hunter, Shadow Priest, or Warlock or as an Undead or Void Elf.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此任务仅限死亡骑士、恶魔猎手、暗影牧师或术士，或者亡灵或虚空精灵接取。",
		-- TODO: tw = "",
	},
});
local BECOMES_AVAILABLE_A_WEEK_AFTER_TIME_LOST_WAS_DESCRIPTION = createLocalizationString({
	readable = "Becomes available a week after 'Time Lost' was finished.",
	constant = "BECOMES_AVAILABLE_A_WEEK_AFTER_TIME_LOST_WAS_DESCRIPTION",
	export = true,
	text = {
		en = "Becomes available a week after 'Time Lost' was finished.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在完成“迷失时光”一周后可用。",
		-- TODO: tw = "",
	},
});
local BECOME_AVAILABLE_A_WEEK_AFTER_TIME_FOUND_WAS_DESCRIPTION = createLocalizationString({
	readable = "Become available a week after 'Time Found' was finished.",
	constant = "BECOME_AVAILABLE_A_WEEK_AFTER_TIME_FOUND_WAS_DESCRIPTION",
	export = true,
	text = {
		en = "Become available a week after 'Time Found' was finished.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在完成“寻回时光”一周后可用。",
		-- TODO: tw = "",
	},
});
local THIS_NPC_IS_ON_A_PATROLLING_AIRSHIP_DESCRIPTION = createLocalizationString({
	readable = "This npc is on a patrolling airship.",
	constant = "THIS_NPC_IS_ON_A_PATROLLING_AIRSHIP_DESCRIPTION",
	export = true,
	text = {
		en = "This npc is on a patrolling airship.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该角色在一艘巡逻飞艇上。",
		-- TODO: tw = "",
	},
});

maproot(KHAZ_ALGAR, HALLOWFALL, {
	n(QUESTS, {
		header(HEADERS.Achievement, 20598, {	-- Hallowfall
			------ Chapter 1 ------
			q(78658, {	-- The Hallowed Path
				sourceQuests = { 81689 },	-- Orientation: Gundargaz
				provider = { "n", 213983 },	-- Anduin Wrynn
				coord = { 47.1, 32.2, THE_RINGING_DEEPS },
			}),
			q(78659, {	-- Where The Light Touches
				sourceQuests = { 78658 },	-- The Hallowed Path
				provider = { "n", 213116 },	-- Faerin
				coord = { 68.4, 45.1, HALLOWFALL },
			}),
			q(78665, {	-- Tunnel Trouble
				sourceQuests = { 78659 },	-- Where The Light Touches
				provider = { "n", 224310 },	-- Great Kyron
				coord = { 71.6, 57.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/6 Nerubian Burrow Destroyed
						provider = { "o", 411984 },	-- Nerubian Burrow
						coord = { 65.0, 9.4, AZJ_KAHET },
					}),
				},
			}),
			q(79999, {	-- Igniting Hope
				sourceQuests = { 78659 },	-- Where The Light Touches
				provider = { "n", 213116 },	-- Faerin
				coord = { 71.6, 57.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/5 Shattered Remnants
						provider = { "i", 216669 },	-- Shattered Remnants
						crs = {
							213129,	-- Dreadstrike Subjugator
							213189,	-- Dreadstrike Priest
							213320,	-- Dreadstrike Flitterer
							217481,	-- Dreadstrike Ambusher
							218454,	-- Dreadstrike Flitterer
							221300,	-- Direweb Ritualist
							221302,	-- Direweb Marauder
							221303,	-- Direweb Lasher
							222104,	-- Direweb Marauder
						},
					}),
					i(224189),	-- Ivory Tinderbox (QI!)
				},
			}),
			q(78666, {	-- The Only Good Spider
				sourceQuests = { 78665 },	-- Tunnel Trouble
				provider = { "n", 224310 },	-- Great Kyron
				coord = { 70.1, 61.3, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/12 Nerubian attackers slain
						providers = {
							{ "n", 213129 },	-- Dreadstrike Subjugator
							{ "n", 213320 },	-- Dreadstrike Flitterer
							{ "n", 221302 },	-- Direweb Marauder
							{ "n", 222104 },	-- Direweb Marauder
							{ "n", 213189 },	-- Dreadstrike Priest
							{ "n", 221858 },	-- Dreadstrike Priest
						},
					}),
				},
			}),
			q(78667, {	-- Rekindled Memories
				sourceQuests = { 79999 },	-- Igniting Hope
				provider = { "n", 213116 },	-- Faerin
				coord = { 70.1, 61.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/6 Arathi Tinderbox
						providers = {
							{ "i", 213191 },	-- Arathi Tinderbox
							{ "o", 421909 },	-- Fallen Defender
						},
					}),
					i(220126),	-- Lamplighter's Cinch
					i(220125),	-- Lamplighter's Epaulets
					i(220119),	-- Lamplighter's Handwraps
					i(220127),	-- Lamplighter's Sabatons
				},
			}),
			q(78668, {	-- Rally on the Dawnbreaker
				sourceQuests = {
					78667,	-- Rekindled Memories
					78666,	-- The Only Good Spider
				},
				provider = { "n", 213116 },	-- Faerin
				coord = { 70.1, 61.0, HALLOWFALL },
			}),
			q(78670, {	-- Siege Weapon Sabotage
				sourceQuests = { 78668 },	-- Rally on the Dawnbreaker
				provider = { "n", 224945 },	-- Faerin
				coord = { 57.5, 64.4, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/4 Keg of Black Powder
						providers = {
							{ "i", 213630 },	-- Keg of Black Powder
							{ "o", 411930 },	-- Blackpowder Barrel
						},
					}),
					objective(2, {	-- 0/4 Siege weapon destroyed
						provider = { "o", 434813 },	-- Blackpowder Barrel
						coord = { 59.4, 65.5, HALLOWFALL },
					}),
					i(220118),	-- Arathi Demolition Charge
				},
			}),
			q(78669, {	-- For Their Eyes Only
				sourceQuests = { 78668 },	-- Rally on the Dawnbreaker
				provider = { "n", 224946 },	-- Great Kyron
				coord = { 57.5, 64.4, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/1 Sureki Shadecaster
						provider = { "i", 216658 },	-- Sureki Shadecaster
						crs = {
							213129,	-- Dreadstrike Subjugator
							221300,	-- Direweb Ritualist
							221302,	-- Direweb Marauder
							221303,	-- Direweb Lasher
						},
					}),
					objective(3, {	-- 0/1 Sureki Shadecaster
						provider = { "i", 216659 },	-- Sureki Shadecaster
						crs = {
							213129,	-- Dreadstrike Subjugator
							221300,	-- Direweb Ritualist
							221302,	-- Direweb Marauder
							221303,	-- Direweb Lasher
						},
					}),
					objective(4, {	-- 0/1 Sureki Shadecaster
						provider = { "i", 216660 },	-- Sureki Shadecaster
						crs = {
							213129,	-- Dreadstrike Subjugator
							221300,	-- Direweb Ritualist
							221302,	-- Direweb Marauder
							221303,	-- Direweb Lasher
						},
					}),
				},
			}),
			q(82836, {	-- Zero out Xerosh
				sourceQuests = {
					78669,	-- For Their Eyes Only
					78670,	-- Siege Weapon Sabotage
				},
				provider = { "n", 213120 },	-- Anduin Wrynn
				coord = { 57.5, 64.3, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Siegelord Xerosh slain
						provider = { "n", 224311 },	-- Siegelord Xerosh
						coord = { 57.6, 68.2, HALLOWFALL },
					}),
				},
			}),
			q(78671, {	-- The Light of the Dawntower
				sourceQuests = { 82836 },	-- Zero out Xerosh
				provider = { "n", 213120 },	-- Anduin Wrynn
				coord = { 56.9, 68.3, HALLOWFALL },
				groups = {
					i(220111),	-- Tower-Keeper's Grips
					i(220107),	-- Tower-Keeper's Shoes
					i(220113),	-- Tower-Keeper's Shoulderguards
					i(220114),	-- Tower-Keeper's Waistguard
				},
			}),
			------ Chapter 2 ------
			q(78672, {	-- A Lamplighter's Duty
				sourceQuests = { 78671 },	-- The Light of the Dawntower
				provider = { "n", 213116 },	-- Faerin
				coord = { 54.1, 64.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Skiff taken to Lorel's Crossing
						provider = { "n", 215779 },	-- Lamplighter Skiff
						coord = { 53.8, 64.0, HALLOWFALL },
					}),
				},
			}),
			q(78929, {	-- Tricks of the Dark
				sourceQuests = { 78672 },	-- A Lamplighter's Duty
				provider = { "n", 214378 },	-- Faerin
				coord = { 53.9, 31.4, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/5 Arathi rescued
						provider = { "n", 215891 },	-- Arathi Captive
						coord = { 53.6, 30.2, HALLOWFALL },
					}),
				},
			}),
			q(78932, {	-- Fickle Fiendish Fish
				sourceQuests = { 78672 },	-- A Lamplighter's Duty
				provider = { "n", 214376 },	-- General Steelstrike
				coord = { 53.9, 31.5, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/13 Kobyss invaders slain
						providers = {
							{ "n", 215654 },	-- Deepwater Abomination
							{ "n", 215680 },	-- Deepwater Eel
							{ "n", 215684 },	-- Drowned Arathi
							{ "n", 215679 },	-- Deepslasher Kobyss
							{ "n", 215683 },	-- Awakener Kobyss
							{ "n", 215750 },	-- Deepwater Kobyss
						},
					}),
				},
			}),
			------ Stay awhile and listen ------
			hqt(81594, {	-- Stay awhile and listen: Faerin Lothar
				name = "Stay awhile and listen: Faerin Lothar",
				sourceQuests = {
					78932,	-- Fickle Fiendish Fish
					78929,	-- Tricks of the Dark
				},
				provider = { "n", 214378 },	-- Faerin
				coord = { 53.9, 30.7, HALLOWFALL },
				_norepeatable = true,	-- spell 444839 clears this quest, but likely never used
			}),
			--
			q(78934, {	-- Blades of the Arathi
				sourceQuests = {
					78932,	-- Fickle Fiendish Fish
					78929,	-- Tricks of the Dark
				},
				provider = { "n", 214378 },	-- Faerin
				coord = { 53.9, 30.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Torch lit
						provider = { "o", 439270 },	-- Torch
						coord = { 55.1, 32.7, HALLOWFALL },
					}),
					objective(2, {	-- 0/6 Arathi groups rallied
						provider = { "n", 216464 },	-- Arathi Farmer
					}),
					i(220507),	-- Lamplighter's Torch (COSMETIC!)
					i(220508),	-- Lamplighter's Unlit Torch (COSMETIC!)
				},
			}),
			q(78936, {	-- Something's Fishy
				sourceQuests = {
					78932,	-- Fickle Fiendish Fish	-- I'm currently unsure if this quest pop during Blades of the Arathi
					78929,	-- Tricks of the Dark	-- or this two quest, need more data
				},
				provider = { "n", 214376 },	-- General Steelstrike
				coord = { 55.2, 32.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Deepsludger slain
						provider = { "n", 216536 },	-- Deepsludger
						coord = { 53.4, 32.6, HALLOWFALL },
					}),
					objective(2, {	-- 0/1 The Abominable Wavecrasher slain
						provider = { "n", 216526 },	-- The Abominable Wavecrasher
						coord = { 54.4, 33.8, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Tidelord Teethwretch slain
						provider = { "n", 216527 },	-- Tidelord Teethwretch
						coord = { 56.0, 34.0, HALLOWFALL },
					}),
				},
			}),
			q(78937, {	-- Shadow Upon Shadow
				sourceQuests = {
					78934,	-- Blades of the Arathi
					78936,	-- Something's Fishy
				},
				provider = { "n", 221100 },	-- Faerin
				coord = { 55.1, 32.7, HALLOWFALL },
			}),
			q(78939, {	-- The Darkened Flame
				sourceQuests = { 78937 },	-- Shadow Upon Shadow
				provider = { "n", 214405 },	-- Alleria Windrunner
				coord = { 55.8, 41.3, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/4 Clues found outside the tower
						providers = {
							{ "n", 221411 },	-- Kelther Hearthen
							{ "o", 421361 },	-- Order of Night Polearm
							{ "o", 421358 },	-- Order of Night Journal
							{ "o", 421355 },	-- Order of Night Poster
						},
						coords = {
							{ 55.8, 42.0, HALLOWFALL },
							{ 56.3, 40.7, HALLOWFALL },
							{ 54.7, 43.0, HALLOWFALL },
							{ 55.4, 42.0, HALLOWFALL },
						},
					}),
				},
			}),
			q(78951, {	-- Ever Deeper Shadow
				sourceQuests = { 78939 },	-- The Darkened Flame
				provider = { "n", 214404 },	-- Faerin Lothar
				coord = { 56.2, 42.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/10 Order of Night cultists slain
						providers = {
							{ "n", 216865 },	-- Glooming Belligerent
							{ "n", 216868 },	-- Glooming Darkweaver
							{ "n", 256722 },	-- Glooming Disciple
							{ "n", 216867 },	-- Glooming Disciple
							{ "n", 216869 },	-- Glooming Skulk
							{ "n", 256721 },	-- Glooming Disciple
							{ "n", 256724 },	-- Glooming Belligerent
						},
					}),
				},
			}),
			q(78952, {	-- The Final Resistance
				sourceQuests = { 78951 },	-- Ever Deeper Shadow
				provider = { "n", 214413 },	-- Faerin Lothar
				coord = { 55.8, 40.5, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Shadow Rift destroyed
						provider = { "n", 221709 },	-- Shadow Rift
					}),
					objective(2, {	-- 0/1 Anguishing Nightmare slain
						provider = { "n", 214415 },	-- Anguishing Nightmare
						coord = { 55.0, 40.0, HALLOWFALL },
					}),
				},
			}),
			q(81690, {	-- The Light at the End of the Tunnel
				sourceQuests = { 78952 },	-- Ever Deeper Shadow
				provider = { "n", 221733 },	-- Faerin Lothar
				coord = { 55.1, 40.2, HALLOWFALL },
			}),
			q(78954, {	-- Restore the Flame
				sourceQuests = { 81690 },	-- The Light at the End of the Tunnel
				provider = { "n", 221733 },	-- Faerin Lothar
				coord = { 55.8, 43.4, HALLOWFALL },
				groups = {
					i(213191),	-- Arathi Tinderbox (QI!)
					i(220109),	-- Chainmail of Sina's Stalwarts
					i(220112),	-- Cowl of Sina's Stalwarts
					i(220110),	-- Greaves of Sina's Stalwarts
					i(220108),	-- Helm of Sina's Stalwarts
				},
			}),
			------ Chapter 3 ------
			q(78607, {	-- To Mereldar
				sourceQuests = { 78954 },	-- Restore the Flame
				provider = { "n", 214404 },	-- Faerin Lothar
				coord = { 56.2, 42.0, HALLOWFALL },
			}),
			q(78613, {	-- The Bastion of Hallowfall
				sourceQuests = { 78607 },	-- To Mereldar
				provider = { "n", 213108 },	-- General Steelstrike
				coord = { 43.4, 48.6, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/1 A Round of Drinks
						provider = { "i", 217708 },	-- A Round of Drinks
					}),
					objective(3, {	-- 0/4 Hand out the Drinks
						provider = { "o", 433767 },	-- Drink
						coord = { 42.7, 55.8, HALLOWFALL },
					}),
					objective(4, {	-- 0/1 Cobbled Together Bandage
						providers = {
							{ "i", 216687 },	-- Cobbled Together Bandage
							{ "o", 424343 },	-- Medical Supplies
						},
						coord = { 43.2, 51.8, HALLOWFALL },
					}),
				},
			}),
			------ Stay awhile and listen ------
			hqt(79706, {	-- Stay awhile and listen: Faerin Lothar
				name = "Stay awhile and listen: Faerin Lothar",
				sourceQuests = { 78613 },	-- The Bastion of Hallowfall
				provider = { "n", 220406 },	-- Faerin Lothar
				coord = { 43.2, 56.2, HALLOWFALL },
			}),
			hqt(79971, {	-- Stay awhile and listen: Alleria Windrunner
				name = "Stay awhile and listen: Alleria Windrunner",
				sourceQuests = { 78613 },	-- The Bastion of Hallowfall
				provider = { "n", 220402 },	-- Alleria Windrunner
				coord = { 41.7, 56.8, HALLOWFALL },
			}),
			--
			q(79297, {	-- Nightwatch
				sourceQuests = { 78613 },	-- The Bastion of Hallowfall
				provider = { "n", 218182 },	-- Alleria Windrunner
				coord = { 42.8, 55.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/8 Order of Night Propaganda
						provider = { "i", 217988 },	-- Order of Night Propaganda
					}),
					objective(5, {	-- 0/1 Order of Night Propaganda
						providers = {
							{ "i", 217990 },	-- Order of Night Propaganda
							{ "o", 433907 },	-- Order of Night Propaganda
							{ "o", 424436 },	-- Order of Night Propaganda
						},
					}),
					objective(6, {	-- 0/1 Order of Night Propaganda
						providers = {
							{ "i", 217993 },	-- Order of Night Propaganda
							{ "o", 433907 },	-- Order of Night Propaganda
							{ "o", 424436 },	-- Order of Night Propaganda
						},
					}),
					objective(7, {	-- 0/1 Order of Night Propaganda
						providers = {
							{ "i", 217995 },	-- Order of Night Propaganda
							{ "o", 433907 },	-- Order of Night Propaganda
							{ "o", 424436 },	-- Order of Night Propaganda
						},
					}),
					i(217900),	-- Order of Night Propaganda (QI!)
				},
			}),
			q(78626, {	-- Spar Day
				sourceQuests = { 79297 },	-- Nightwatch
				provider = { "n", 213108 },	-- General Steelstrike
				coord = { 41.3, 53.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/8 Duel Arathi Recruits
						providers = {
							{ "n", 214429 },	-- Arathi Reserve
							{ "n", 215727 },	-- Arathi Reserve
						},
						coords = {
							{ 41.2, 52.6, HALLOWFALL },
							{ 41.8, 52.2, HALLOWFALL },
						},
					}),
				},
			}),
			------ Stay awhile and listen ------
			hqt(81636, {	-- Stay awhile and listen: General Steelstrike
				name = "Stay awhile and listen: General Steelstrike",
				sourceQuests = { 78626 },	-- Spar Day
				provider = { "n", 213108 },	-- General Steelstrike
				coord = { 41.2, 52.9, HALLOWFALL },
			}),
			--
			q(78614, {	-- Mereldar's Light
				sourceQuests = { 78626 },	-- Spar Day
				provider = { "n", 213108 },	-- General Steelstrike
				coord = { 41.3, 53.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/3 Play with orphans
						provider = { "n", 214386 },	-- Arathi Orphan
						coord = { 40.8, 50.8, HALLOWFALL },
					}),
				},
			}),
			q(78615, {	-- The Bell Tolls
				sourceQuests = { 78614 },	-- Mereldar's Light
				provider = { "n", 220124 },	-- Faerin Lothar
				coord = { 41.7, 55.5, HALLOWFALL },
			}),
			q(78620, {	-- Crossroads of Twilight
				sourceQuests = { 78615 },	-- The Bell Tolls
				provider = { "n", 213108 },	-- General Steelstrike
				coord = { 41.1, 54.8, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/15 Kobyss Attackers slain
						providers = {
							{ "n", 213400 },	-- Ragefin Carver
							{ "n", 213405 },	-- Ragefin Shadowcaster
							{ "n", 213408 },	-- Ragefin Executioner
							{ "n", 216028 },	-- Kobyss Attackers
							{ "n", 221551 },	-- Grimslice <Ragefin Champion>
							{ "n", 213401 },	-- Order of Night Adept
							{ "n", 213406 },	-- Ragefin Necromancer
							{ "n", 215652 },	-- Ragefin Carver
							{ "n", 220621 },	-- Darkwater Tidecrusher
						},
					}),
				},
			}),
			q(78621, {	-- The Shadow Rising
				sourceQuests = { 78615 },	-- The Bell Tolls
				provider = { "n", 214402 },	-- Alleria Windrunner
				coord = { 41.1, 54.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Old Grim slain
						provider = { "n", 213403 },	-- Old Grim <Kobyss Deepspeaker>
						coord = { 34.8, 54.6, HALLOWFALL },
					}),
					objective(2, {	-- 0/1 Heartfang slain
						provider = { "n", 216035 },	-- Heartfang <Kobyss Deepspeaker>
						coord = { 35.0, 56.8, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Lighteater slain
						provider = { "n", 216036 },	-- Lighteater <Kobyss Deepspeaker>
						coord = { 35.0, 52.4, HALLOWFALL },
					}),
				},
			}),
			q(78624, {	-- A Candle in the Dark
				sourceQuests = {
					78620,	-- Crossroads of Twilight
					78621,	-- The Shadow Rising
				},
				provider = { "n", 213108 },	-- General Steelstrike
				coord = { 34.1, 54.7, HALLOWFALL },
				groups = {
					objective(4, {	-- 0/1 Aelric Leid slain
						provider = { "n", 213208 },	-- Aelric Leid
						coord = { 33.4, 54.6, HALLOWFALL },
					}),
					i(220133),	-- Flameguard's Band
				},
			}),
			q(79089, {	-- Consecrated Cleanup
				sourceQuests = { 78624 },	-- A Candle in the Dark
				provider = { "n", 225188 },	-- General Steelstrike
				coord = { 33.6, 54.6, HALLOWFALL },
			}),
			q(80049, {	-- The Flame Still Burns
				sourceQuests = { 78624 },	-- A Candle in the Dark
				provider = { "n", 213107 },	-- Faerin Lothar
				coord = { 33.6, 54.8, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/5 Speak to Arathi survivors
						provider = { "n", 225226 },	-- Arathi Stalwart
						coord = { 35.6, 54.0, HALLOWFALL },
					}),
					objective(2, {	-- 0/1 Check on Faerin and Alleria
						provider = { "n", 213107 },	-- Faerin Lothar
						coord = { 41.0, 54.6, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Check on General Steelstrike
						provider = { "n", 225188 },	-- General Steelstrike
						coord = { 33.6, 54.6, HALLOWFALL },
					}),
					objective(4, {	-- 0/1 Check on Anduin
						provider = { "n", 214362 },	-- Anduin Wrynn
						coord = { 33.6, 54.4, HALLOWFALL },
					}),
				},
			}),
			------ Stay awhile and listen ------
			hqt(81631, {	-- Stay awhile and listen: Faerin Lothar
				name = "Stay awhile and listen: Faerin Lothar",
				sourceQuests = { 80049 },	-- The Flame Still Burns
				provider = { "n", 213107 },	-- Faerin Lothar
				coord = { 33.5, 54.8, HALLOWFALL },
			}),
			--
			q(78627, {	-- The Final Front
				sourceQuests = {
					79089,	-- Consecrated Cleanup
					80049,	-- The Flame Still Burns
				},
				provider = { "n", 225188 },	-- General Steelstrike
				coord = { 33.6, 54.6, HALLOWFALL },
			}),
			q(78629, {	-- Running on Reserves
				sourceQuests = { 78627 },	-- The Final Front
				provider = { "n", 213107 },	-- Faerin Lothar
				coord = { 39.0, 71.6, HALLOWFALL },
			}),
			q(78628, {	-- Trapdoor Sprung
				sourceQuests = { 78627 },	-- The Final Front
				provider = { "n", 213108 },	-- General Steelstrike
				coord = { 39.0, 71.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/15 Nerubians slain
						providers = {
							{ "n", 213395 },	-- Kaheti Ravager
							{ "n", 213398 },	-- Kaheti Swarmer
							{ "n", 217362 },	-- Kaheti Fighter
							{ "n", 222909 },	-- Kaheti Swarmer
							{ "n", 213396 },	-- Kaheti Shadeweaver
							{ "n", 217336 },	-- Nerubians
							{ "n", 217448 },	-- Kaheti Ambusher
							{ "n", 222918 },	-- Kaheti Ravager
						},
					}),
				},
			}),
			q(78630, {	-- The Rise of the Reckoning
				sourceQuests = {
					78629,	-- Running on Reserves
					78628,	-- Trapdoor Sprung
				},
				provider = { "n", 213107 },	-- Faerin Lothar
				coord = { 38.8, 81.5, HALLOWFALL },
				groups = {
					i(220132),	-- Breastplate of the Reckoning's Vengeance
					i(220129),	-- Breeches of the Reckoning's Vengeance
					i(220131),	-- Coif of the Reckoning's Vengeance
					i(220128),	-- Vestment of the Reckoning's Vengeance
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.01, {	-- Light to Velhan's Claim
			q(78686, {	-- Lights Out
				sourceQuests = { 78658 },	-- The Hallowed Path
				provider = { "n", 214019 },	-- Aegor Irynbawnd
				coord = { 49.2, 41.1, HALLOWFALL },
			}),
			q(78688, {	-- Cage, Match
				sourceQuests = { 78686 },	-- Lights Out
				provider = { "n", 213613 },	-- Aemyra Acton
				coord = { 50.0, 20.8, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/10 Cages Burned
						provider = { "i", 211945 },	-- Torch of Holy Flame
					}),
				},
			}),
			q(78689, {	-- If it Leads, it Bleeds
				sourceQuests = { 78686 },	-- Lights Out
				provider = { "n", 213614 },	-- Taenar Strongoth
				coord = { 49.9, 20.9, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Droopfin slain
						provider = { "n", 213716 },	-- Droopfin
						coord = { 45.6, 15.6, HALLOWFALL },
					}),
					objective(2, {	-- 0/1 Bristlespine slain
						provider = { "n", 213717 },	-- Bristlespine
						coord = { 44.4, 14.2, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Sharpfang slain
						provider = { "n", 213718 },	-- Sharpfang
						coord = { 47.8, 16.6, HALLOWFALL },
					}),
				},
			}),
			q(78690, {	-- Situational Awareness
				sourceQuests = {
					78688,	-- Cage, Match
					78689,	-- If it Leads, it Bleeds
				},
				provider = { "n", 213613 },	-- Aemyra Acton
				coord = { 45.8, 13.1, HALLOWFALL },
			}),
			q(78693, {	-- Spears for Fears
				sourceQuests = { 78690 },	-- Situational Awareness
				provider = { "n", 213613 },	-- Aemyra Acton
				coords = {
					{ 50.0, 20.8, HALLOWFALL },
					{ 45.8, 13.1, HALLOWFALL },
				},
				groups = {
					objective(1, {	-- 0/8 Kobyss Spear
						providers = {
							{ "i", 211948 },	-- Kobyss Spear
							{ "o", 416401 },	-- Kobyss Spear
						},
					}),
				},
			}),
			q(78694, {	-- Reclaiming Velhan's Claim
				sourceQuests = { 78690 },	-- Situational Awareness
				provider = { "n", 213614 },	-- Taenar Strongoth
				coord = { 45.7, 13.1, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/12 Kobyss attackers slain
						providers = {
							{ "n", 213619 },	-- Murkfin Sciomancer
							{ "n", 213622 },	-- Murkfin Depthstalker
							{ "n", 213717 },	-- Bristlespine
							{ "n", 215649 },	-- Kobyss Trickster
							{ "n", 213621 },	-- Murkfin Ravager
							{ "n", 213716 },	-- Droopfin
							{ "n", 213718 },	-- Sharpfang
							{ "n", 215648 },	-- Kobyss Fighter
						},
					}),
				},
			}),
			q(78692, {	-- Teach a Man to Fish
				sourceQuests = {
					78694,	-- Reclaiming Velhan's Claim
					78693,	-- Spears for Fears
				},
				provider = { "n", 213613 },	-- Aemyra Acton
				coord = { 45.8, 13.1, HALLOWFALL },
			}),
			q(78687, {	-- Crash Recovery
				sourceQuests = { 78692 },	-- Teach a Man to Fish
				provider = { "n", 213614 },	-- Taenar Strongoth
				coord = { 45.7, 13.1, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/4 Recovered Tinderbox
						provider = { "i", 212317 },	-- Recovered Tinderbox
						coord = { 49.4, 16.6, HALLOWFALL },
						cr = 215577,	-- Indomitable Stalwart
					}),
				},
			}),
			q(78691, {	-- The One that Got Away
				sourceQuests = { 78692 },	-- Teach a Man to Fish
				provider = { "n", 213787 },	-- Duke Velhan
				coord = { 45.8, 13.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Velhan Indomitable Conversation
						provider = { "n", 213787 },	-- Duke Velhan
						coord = { 45.8, 13.0, HALLOWFALL },
					}),
					objective(2, {	-- 0/1 Defeat Boneseer Hookjaw
						provider = { "n", 213805 },	-- Boneseer Hookjaw
						coord = { 49.6, 16.8, HALLOWFALL },
					}),
				},
			}),
			q(78695, {	-- Lamp Lit
				sourceQuests = {
					78687,	-- Crash Recovery
					78691,	-- The One that Got Away
				},
				provider = { "n", 213614 },	-- Taenar Strongoth
				coord = { 45.7, 13.1, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/8 Torches placed
						provider = { "o", 417350 },	-- Arathi Torch
						coord = { 46.2, 12.7, HALLOWFALL },
					}),
					i(225944),	-- Sturdy Arathi Censer (COSMETIC!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.02, {	-- The Priory
			q(82628, {	-- The Brothers Braunpyke
				sourceQuests = { 78658 },	-- The Hallowed Path
				provider = { "n", 215335 },	-- General Steelstrike
				coord = { 40.5, 50.8, HALLOWFALL },
			}),
			q(79642, {	-- Stave Them Off
				sourceQuests = { 82628 },	-- The Brothers Braunpyke
				provider = { "n", 217426 },	-- Sir Theleon Braunpyke
				coord = { 31.0, 55.6, HALLOWFALL },
			}),
			q(79641, {	-- Wipe Away Their Smiles
				sourceQuests = { 82628 },	-- The Brothers Braunpyke
				provider = { "n", 217424 },	-- Baron Sybaestan Braunpyke
				coord = { 30.9, 55.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/2 Darkwater Evoker slain
						providers = {
							{ "n", 220990 },	-- Darkwater Evoker
							{ "n", 220991 },	-- Darkwater Ranger
							{ "n", 225576 },	-- Darkwater Necromage
						},
						coords = {
							{ 30.2, 59.2, HALLOWFALL },
							{ 30.8, 56.2, HALLOWFALL },
							{ 29.6, 56.8, HALLOWFALL },
						},
					}),
					objective(2, {	-- 0/6 Darkwater Evoker slain
						providers = {
							{ "n", 220990 },	-- Darkwater Evoker
							{ "n", 220991 },	-- Darkwater Ranger
							{ "n", 225576 },	-- Darkwater Necromage
						},
						coords = {
							{ 30.2, 59.2, HALLOWFALL },
							{ 30.8, 56.2, HALLOWFALL },
							{ 29.6, 56.8, HALLOWFALL },
						},
					}),
					objective(3, {	-- 0/10 Darkwater Evoker slain
						providers = {
							{ "n", 220990 },	-- Darkwater Evoker
							{ "n", 220991 },	-- Darkwater Ranger
							{ "n", 225576 },	-- Darkwater Necromage
						},
						coords = {
							{ 30.2, 59.2, HALLOWFALL },
							{ 30.8, 56.2, HALLOWFALL },
							{ 29.6, 56.8, HALLOWFALL },
						},
					}),
					i(219211),	-- Darkwater Tooth (QI!)
				},
			}),
			q(79643, {	-- Dreaded Dreadfang
				sourceQuests = {
					79642,	-- Stave Them Off
					79641,	-- Wipe Away Their Smiles
				},
				provider = { "n", 221492 },	-- Baron Sybaestan Braunpyke
				groups = {
					objective(1, {	-- 0/1 Dreadfang the Merciless slain
						provider = { "n", 220302 },	-- Dreadfang the Merciless
						coord = { 29.0, 61.8, HALLOWFALL },
					}),
				},
			}),
			q(79644, {	-- Go to The Priory
				sourceQuests = { 79643 },	-- Dreaded Dreadfang
				provider = { "n", 217424 },	-- Baron Sybaestan Braunpyke
				coord = { 29.1, 61.8, HALLOWFALL },
			}),
			q(79646, {	-- Memorial Wine
				sourceQuests = { 79644 },	-- Go to The Priory
				provider = { "n", 217398 },	-- Sister Etna Blayze
				coord = { 40.5, 35.0, HALLOWFALL },
			}),
			q(79645, {	-- Sweet-sting Infestation
				sourceQuests = { 79644 },	-- Go to The Priory
				provider = { "n", 217398 },	-- Sister Etna Blayze
				coord = { 40.5, 35.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/10 Sweet-Sting Venom
						provider = { "i", 218113 },	-- Sweet-Sting Venom
						crs = {
							220500,	-- Sweet-Sting Worker
							220502,	-- Invasive Sweet-Sting
						},
					}),
				},
			}),
			q(79647, {	-- Burning Reflections
				sourceQuests = {
					79646,	-- Memorial Wine
					79645,	-- Sweet-sting Infestation
				},
				provider = { "n", 217398 },	-- Sister Etna Blayze
				coord = { 40.5, 35.0, HALLOWFALL },
			}),
			q(79648, {	-- Missing Somebody
				sourceQuests = { 79647 },	-- Burning Reflections
				provider = { "n", 217398 },	-- Sister Etna Blayze
				coord = { 39.6, 37.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Inspect funerary platform
						provider = { "o", 434403 },	-- Funerary Platform
						coord = { 38.6, 37.8, HALLOWFALL },
					}),
				},
			}),
			q(79649, {	-- Sacred Flame Inquisition
				sourceQuests = { 79648 },	-- Missing Somebody
				provider = { "n", 217398 },	-- Sister Etna Blayze
				coord = { 39.6, 37.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/5 Suspicious Clergy questioned
						providers = {
							{ "n", 217434 },	-- Helpful Clergy
							{ "n", 217452 },	-- Vitner Monk
							{ "n", 217464 },	-- Pious Disciple
						},
						coords = {
							{ 39.6, 37.0, HALLOWFALL },
							{ 40.0, 36.8, HALLOWFALL },
						},
					}),
				},
			}),
			q(79650, {	-- Priory of the Sacred Flame: A Brother's Grief
				sourceQuests = { 79649 },	-- Sacred Flame Inquisition
				provider = { "n", 217398 },	-- Sister Etna Blayze
				coord = { 40.3, 34.9, HALLOWFALL },
				maps = { 2308, 2309 },	-- Priory of the Sacred Flame
				groups = {
					objective(1, {	-- 0/1 Speak with General Steelstrike in Mereldar
						provider = { "n", 215335 },	-- General Steelstrike
					}),
					objective(2, {	-- 0/1 Defeat Baron Braunpyke
						provider = { "n", 207939 },	-- Baron Braunpyke
					}),
					objective(3, {	-- 0/1 Defeat Prioress Murrpray
						provider = { "n", 207940 },	-- Prioress Murrpray
					}),
					i(226139),	-- Arathi Officer's Gauntlets
					i(226137),	-- Inquisitive Sister's Cinch
					i(226134),	-- Mourning Baron's Shoulderpads
					i(226138),	-- Vow-Taker's Boots
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.03, {	-- Striking Steel
			q(82216, {	-- Economical Request
				sourceQuests = {
					78658,	-- The Hallowed Path
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 213145 },	-- Auralia Steelstrike
				coord = { 41.3, 53.1, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/1 Letter of Recommendation
						provider = { "i", 216694 },	-- Letter of Recommendation
					}),
				},
			}),
			q(82213, {	-- A Batty Request
				sourceQuests = { 82216 },	-- Economical Request
				provider = { "n", 213145 },	-- Auralia Steelstrike
				coord = {41.3, 53.1, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/8 Shacklefang Leafnose Meat
						provider = { "i", 222920 },	-- Shacklefang Leafnose Meat
						coord = { 63.5, 43.9, HALLOWFALL },
						cr = 223167,	-- Shacklefang Leafnose
					}),
				},
			}),
			q(82214, {	-- Does Anyone Like Wasps?
				sourceQuests = { 82216 },	-- Economical Request
				provider = { "n", 213145 },	-- Auralia Steelstrike
				coord = { 41.3, 53.1, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/10 Shacklefang Hornet slain
						providers = {
							{ "n", 222496 },	-- Wandering Stinger
							{ "n", 223178 },	-- Shacklefang Hornet
						},
						coords = {
							{ 63.4, 43.8, HALLOWFALL },
							{ 57.6, 48.6, HALLOWFALL },
						},
					}),
				},
			}),
			q(82215, {	-- Regular Fiber
				sourceQuests = { 82216 },	-- Economical Request
				provider = { "n", 213145 },	-- Auralia Steelstrike
				coord = { 41.3, 53.1, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/5 Tough Ivy Fiber
						provider = { "i", 222925 },	-- Tough Ivy Fiber
					}),
				},
			}),
			q(82217, {	-- Underground Economics
				sourceQuests = {
					82213,	-- A Batty Request
					82214,	-- Does Anyone Like Wasps?
					82215,	-- Regular Fiber
				},
				provider = { "n", 225711 },	-- General Steelstrike
				coord = { 68.4, 44.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/3 Arathi Trade Goods
						provider = { "i", 223638 },	-- Arathi Trade Goods
					}),
					objective(4, {	-- 0/1 Convince Andee Seabraid to trade with the Arathi
						provider = { "n", 223193 },	-- Andee Seabraid <T&W Trading Post>
						coord = { 68.4, 44.6, HALLOWFALL },
					}),
					objective(5, {	-- 0/1 Convince Teha to Trade with the Arathi
						provider = { "n", 223194 },	-- Teha <Zen'shiri Trading Post>
						coord = { 68.4, 44.6, HALLOWFALL },
					}),
					objective(6, {	-- 0/1 Tough Ivy Rope
						providers = {
							{ "i", 223890 },	-- Tough Ivy Rope
							{ "o", 446365 },	-- Arathi Chest
						},
						coord = { 68.4, 44.7, HALLOWFALL },
					}),
					objective(7, {	-- 0/1 Assorted Spices
						providers = {
							{ "i", 223892 },	-- Assorted Spices
							{ "o", 454225 },	-- Arathi Chest
						},
						coord = { 68.4, 44.6, HALLOWFALL },
					}),
					objective(8, {	-- 0/1 Flame-Touched Weaponry
						providers = {
							{ "i", 223889 },	-- Flame-Touched Weaponry
							{ "o", 445587 },	-- Arathi Crate Stacked
						},
						coord = { 68.4, 44.4, HALLOWFALL },
					}),
					-- i(223638),	-- Arathi Trade Goods (QI!)
				},
			}),
			------ Stay awhile and listen ------
			hqt(82538, {	-- Stay awhile and listen: General Steelstrike
				name = "Stay awhile and listen: General Steelstrike",
				sourceQuests = { 82217 },	-- Underground Economics
				provider = { "n", 218289 },	-- General Steelstrike
				coord = { 42.3, 55.0, HALLOWFALL },
			}),
			---
			q(82219, {	-- Spice Up Your Life
				description = BECOMES_AVAILABLE_AFTER_DAILY_RESET_DESCRIPTION,
				sourceQuests = { 82217 },	-- Underground Economics
				provider = { "n", 213145 },	-- Auralia Steelstrike
				coord = { 42.3, 55.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/7 Light-Bathed Lotus Cuttings
						providers = {
							{ "i", 222953 },	-- Light-Bathed Lotus Cuttings
							{ "o", 444028 },	-- Light-Bathed Lotus
							{ "o", 444029 },	-- Light-Bathed Lotus
							{ "o", 444030 },	-- Light-Bathed Lotus
						},
					}),
				},
			}),
			q(82220, {	-- Eagle Eye, Eagle Die
				description = BECOMES_AVAILABLE_AFTER_DAILY_RESET_DESCRIPTION,
				sourceQuests = { 82217 },	-- Underground Economics
				provider = { "n", 213145 },	-- Auralia Steelstrike
				coord = { 42.3, 55.0, HALLOWFALL },
				qi = 222976,	-- Flame-Tempered Harpoon (PQI!)
				groups = {
					objective(1, {	-- 0/5 Eagle Fillet
						provider = { "i", 222951 },	-- Eagle Fillet
						coord = { 25.4, 54.8, HALLOWFALL },
						cr = 223191,	-- Light-Bathed Eagle
					}),
				},
			}),
			q(82221, {	-- Full Dress
				sourceQuests = {
					82220,	-- Eagle Eye, Eagle Die
					82219,	-- Spice Up Your Life
				},
				provider = { "n", 223267 },	-- Auralia Steelstrike
				coord = { 44.5, 50.8, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/1 Place Banner
						provider = { "o", 444136 },	-- Lamplighter Banner
						coord = { 44.6, 51.0, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Place Tinderbox
						provider = { "o", 446554 },	-- Tinderbox
						coord = { 44.6, 50.8, HALLOWFALL },
					}),
				},
			}),
			q(82222, {	-- Cooking With Style
				sourceQuests = { 82221 },	-- Full Dress
				provider = { "n", 223268 },	-- General Steelstrike
				coord = { 44.6, 50.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Join the Steelstrikes in the Cookhouse
						provider = { "o", 449187 },	-- Carrots for Chopping
						coord = { 43.9, 49.7, HALLOWFALL },
					}),
					objective(2, {	-- 0/1 Chop Vegetables
						provider = { "o", 451554 },	-- Cheese for Throwing
						coord = { 43.9, 49.7, HALLOWFALL },
					}),
					objective(5, {	-- 0/100% Talk to General Steelstrike to start cooking
						providers = {
							{ "o", 451408 },	-- Carrots for Chopping
							{ "o", 451512 },	-- Cheese for Throwing
							{ "o", 454353 },	-- Fish for Chopping
							{ "o", 454361 },	-- Spices for Throwing
						},
						coords = {
							{ 43.9, 49.8, HALLOWFALL },
							{ 43.9, 49.7, HALLOWFALL },
						},
					}),
					objective(6, {	-- 0/1 Cooking Pot slain
						provider = { "n", 224237 },	-- Cooking Pot
						coord = { 43.8, 49.6, HALLOWFALL },
					}),
				},
			}),
			q(82223, {	-- A Home Cooked Meal
				sourceQuests = { 82222 },	-- Cooking With Style
				provider = { "n", 224154 },	-- General Steelstrike
				coord = { 43.9, 49.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Have a seat at the Steelstrike dinner table
						provider = { "o", 452387 },	-- Chair
						coord = { 44.6, 50.8, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Talk to Fynn Steelstrike
						provider = { "n", 223258 },	-- Fynn Steelstrike
						coord = { 44.6, 50.6, HALLOWFALL },
					}),
					objective(4, {	-- 0/1 Talk to Tara Steelstrike
						provider = { "n", 224338 },	-- Tara Steelstrike
						coord = { 44.6, 50.6, HALLOWFALL },
					}),
					objective(5, {	-- 0/1 Talk to Auralia Steelstrike
						provider = { "n", 223267 },	-- Auralia Steelstrike
						coord = { 68.4, 44.6, HALLOWFALL },
					}),
					objective(6, {	-- 0/1 Talk to Vaelisia Steelstrike
						provider = { "n", 225745 },	-- Vaelisia Steelstrike
						coord = { 44.6, 50.6, HALLOWFALL },
					}),
					i(225894),	-- Recipe: Beledar's Bounty (RECIPE!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.04, {	-- Lost in the Darkness
			q(80382, {	-- Eggs In One Basket
				sourceQuests = {
					78658,	-- The Hallowed Path
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "o", 430581 },	-- Egg Basket
				coord = { 60.8, 27.9, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/10 Hillhelm Egg
						providers = {
							{ "i", 217396 },	-- Hillhelm Egg
							{ "o", 430601 },	-- Hillhelm Egg
						},
						coord = { 60.9, 27.7, HALLOWFALL },
					}),
				},
			}),
			q(76247, {	-- Keep the Home Fires Burning
				sourceQuests = {
					78658,	-- The Hallowed Path
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 206528 },	-- Aliya Hillhelm
				coord = { 61.2, 30.5, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/5 Hillhelm Remnant Supply
						providers = {
							{ "i", 209854 },	-- Hillhelm Remnant Supply
							{ "o", 409464 },	-- Hillhelm Remnant Supply
						},
						coords = {
							{ 60.4, 29.7, HALLOWFALL },
							{ 61.0, 27.5, HALLOWFALL },
							{ 61.2, 28.5, HALLOWFALL },
							{ 61.4, 26.4, HALLOWFALL },
							{ 61.6, 29.5, HALLOWFALL },
							{ 62.0, 27.5, HALLOWFALL },
						},
					}),
				},
			}),
			q(79108, {	-- Seeds of Evil
				sourceQuests = {
					78658,	-- The Hallowed Path
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				provider = { "n", 206528 },	-- Aliya Hillhelm
				coord = { 61.2, 30.5, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/16 Corrupted Shadowleaf Seed
						provider = { "i", 212153 },	-- Corrupted Shadowleaf Seed
						crs = {
							210950,	-- Giant Shadowbloom
							210951,	-- Shadowleaf Seedling
							214923,	-- Invasive Shadowblossom
						},
					}),
				},
			}),
			q(50690, {	-- A Flickering of Hope (don't ask me about this questID, ask Blizzard, it is also currently in HQTs)
				sourceQuests = {
					76247,	-- Keep The Home Fires Burning // either all 2 or only this one required
					79108,	-- Seeds of Evil
				},
				provider = { "n", 206528 },	-- Aliya Hillhelm
				coord = { 61.2, 30.5, HALLOWFALL },
			}),
			q(79109, {	-- Follow Miral
				sourceQuests = {
					80382,	-- Eggs In One Basket // unsure about this one
					79108,	-- Seeds of Evil
				},
				provider = { "n", 206528 },	-- Aliya Hillhelm
				coord = { 61.2, 30.5, HALLOWFALL },
			}),
			q(79110, {	-- Save Tomothy
				sourceQuests = { 79109 },	-- Follow Miral
				provider = { "n", 215041 },	-- Miral Murder-Mittens
				coord = { 60.3, 21.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 The Grasping Darkness slain
						provider = { "n", 215064 },	-- The Grasping Darkness
						coord = { 60.2, 20.6, HALLOWFALL },
					}),
					i(221849),	-- Vanilla (PET!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.05, {	-- The Sky's the Limit
			q(79304, {	-- Care Package
				provider = { "n", 217609 },	-- Barahl Lynflayme
				coord = { 69.2, 43.8, HALLOWFALL },
				isBreadcrumb = true,
				qi = 228409,	-- Valrin's Sweetrolls (PQI!)
			}),
			q(79300, {	-- The Notebook
				sourceQuests = { 79304 },	-- Care Package
				provider = { "n", 216001 },	-- Sophietta Lynflayme
				coord = { 52.7, 60.3, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Ask Flight Observer Viktorina about Sophietta's Notebook
						provider = { "n", 216313 },	-- Flight Observer Viktorina
						coord = { 52.0, 59.8, HALLOWFALL },
					}),
					objective(2, {	-- 0/1 Ask Caretaker Ryston about Edwyn
						provider = { "n", 216316 },	-- Errick Ryston <Caretaker>
						coord = { 52.2, 60.8, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Ask Headmaster Fynch about Edwyn
						provider = { "n", 216011 },	-- Headmaster Fynch
						coord = { 52.4, 60.8, HALLOWFALL },
					}),
					objective(4, {	-- 0/1 Ask Engineering Instructor Morgaen about Edwyn
						provider = { "n", 216314 },	-- Engineering Instructor Morgaen
						coord = { 53.6, 59.4, HALLOWFALL },
					}),
				},
			}),
			q(79301, {	-- Height Club
				sourceQuests = { 79300 },	-- The Notebook
				provider = { "n", 225925 },	-- Sophietta Lynflayme
				coord = { 53.4, 59.4, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Edwyn Wyndsmithe slain
						provider = { "n", 216014 },	-- Edwyn Wyndsmithe
						coord = { 53.0, 59.0, HALLOWFALL },
					}),
				},
			}),
			q(79302, {	-- Gone with the Wind
				sourceQuests = { 79301 },	-- Height Club
				provider = { "n", 225925 },	-- Sophietta Lynflayme
				coord = { 53.4, 59.4, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/10 Stained and Tattered Page
						providers = {
							{ "i", 225180 },	-- Stained and Tattered Page
							{ "o", 420722 },	-- Lost Page (NOTE: otherwise it will show WotLK > Naxx > Treasure tooltip)
						},
					}),
				},
			}),
			q(79303, {	-- A Principled Principal
				sourceQuests = { 79302 },	-- Gone with the Wind
				provider = { "n", 225926 },	-- Sophietta Lynflayme
				coord = { 53.4, 60.6, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/1 Meet Fynch in the classroom
						provider = { "n", 216011 },	-- Headmaster Fynch
						coord = { 52.4, 60.8, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Speak to Sophietta
						provider = { "n", 225927 },	-- Sophietta Lynflayme
						coord = { 52.4, 60.8, HALLOWFALL },
					}),
					objective(4, {	-- 0/1 Speak with Headmaster Fynch
						provider = { "n", 226082 },	-- Headmaster Fynch
						coord = { 52.8, 59.2, HALLOWFALL },
					}),
					i(225945),	-- Airship Captain's Cloak (COSMETIC!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.06, {	-- Crushing Depths
			q(81797, {	-- Targeted Recon
				description = LOOK_FOR_ARATHI_CAPTIVES_IN_THE_AREA_THEY_DESCRIPTION,
				sourceQuests = { 78658 },	-- The Hallowed Path
				provider = { "n", 218508 },	-- Joseph Brayvemarc
				coord = { 42.6, 55.3, HALLOWFALL },
				isBreadcrumb = true,
				crs = {
						215623,	-- Arathi Captive
						215653,	-- Kobyss Shadeshaper
				},
				groups = {
					objective(1, {	-- 0/3 Kobyss Shadeshaper slain
						provider = { "n", 215653 },	-- Kobyss Shadeshaper
						coord = { 53.6, 28.8, HALLOWFALL },
					}),
				},
			}),
			q(80312, {	-- Gasping Plea
				sourceQuests = { 81797 },	-- Targeted Recon
				qs = 217352,	-- Gasping Fish (QS!)
				groups = {
					objective(2, {	-- 0/1 Gasping Fish
						provider = { "i", 217352 },	-- Gasping Fish
						coord = { 53.6, 28.8, HALLOWFALL },
						cr = 215653,	-- Kobyss Shadeshaper
					}),
				},
			}),
			q(80313, {	-- Tidal Charms
				sourceQuests = { 80312 },	-- Gasping Plea
				provider = { "n", 219430 },	-- Peculiar Fish
				coord = { 54.5, 25.3, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/12 Sunless Shard
						provider = { "i", 217709 },	-- Sunless Shard
						coord = { 53.2, 29.3, HALLOWFALL },
						crs = {
							219601,	-- Sunless Beckoner
							219604,	-- Sunless Carver
							221313,	-- Sunless Summoner
						},
					}),
				},
			}),
			q(80314, {	-- Voices from the Deep
				sourceQuests = { 80312 },	-- Gasping Plea
				provider = { "n", 219430 },	-- Peculiar Fish
				coord = { 54.5, 25.3, HALLOWFALL },
			}),
			q(80315, {	-- Alluring Offer
				sourceQuests = {
					80313,	-- Tidal Charms
					80314,	-- Voices from the Deep
				},
				provider = { "n", 219430 },	-- Peculiar Fish
				coord = { 54.5, 25.3, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/5 Sunless Tidemarshal slain
						provider = { "n", 219602 },	-- Sunless Tidemarshal
						coord = { 54.4, 19.8, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Chieftain Gillcarver slain
						provider = { "n", 219633 },	-- Chieftain Gillcarver
						coord = { 54.0, 20.0, HALLOWFALL },
					}),
				},
			}),
			q(80316, {	-- Return to the Sea
				sourceQuests = { 80315 },	-- Alluring Offer
				provider = { "n", 219430 },	-- Peculiar Fish
				coord = { 54.5, 25.3, HALLOWFALL },
				groups = {
					i(217816),	-- Rehydated Fish (QI!)
					i(222964),	-- Fathom Incher (PET!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.07, {	-- The Last Mage of Hallowfall
			q(80175, {	-- The Last Mage
				sourceQuests = { 78658 },	-- The Hallowed Path
				provider = { "n", 215335 },	-- General Steelstrike
				coord = { 40.5, 50.8, HALLOWFALL },
				isBreadcrumb = true,
			}),
			q(80176, {	-- Arcane Trickles
				sourceQuests = { 80175 },	-- The Last Mage
				provider = { "n", 219135 },	-- Wenren Althal
				coord = { 48.8, 64.5, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/5 Arcane-Suffused Organ
						provider = { "i", 217269 },	-- Arcane-Suffused Organ
						coord = { 37.4, 49.2, HALLOWFALL },
						cr = 219365,	-- Strange Shore Crawler
					}),
				},
			}),
			q(80177, {	-- Arcane Experiments
				sourceQuests = { 80176 },	-- Arcane Trickles
				provider = { "n", 219135 },	-- Wenren Althal
				coord = { 48.8, 64.5, HALLOWFALL },
			}),
			q(80178, {	-- A Murder Most Foul
				sourceQuests = { 80177 },	-- Arcane Experiments
				provider = { "n", 219173 },	-- Wenren Althal
				coord = { 48.7, 64.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Burnt Research investigated
						provider = { "o", 428801 },	-- Burnt Research
						coord = { 48.8, 64.6, HALLOWFALL },
					}),
					objective(3, {	-- 0/1 Smashed Accoutrements investigated
						provider = { "o", 441888 },	-- Smashed Accoutrements
						coord = { 48.7, 64.5, HALLOWFALL },
					}),
					objective(4, {	-- 0/1 Bent Arcane Focus
						provider = { "i", 221190 },	-- Bent Arcane Focus
					}),
				},
			}),
			q(80179, {	-- Finding Justice
				sourceQuests = { 80178 },	-- A Murder Most Foul
				provider = { "n", 219173 },	-- Wenren Althal
				coord = { 48.7, 64.6, HALLOWFALL },
				groups = {
					i(225946),	-- Slightly Singed Arathi Tabard (COSMETIC!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.08, {	-- The Weight of Duty
			q(79159, {	-- Dereliction of Duty
				-- sourceQuests = { xx },	-- ?
				provider = { "n", 215306 },	-- Endiri Dawnsurge
				coord = { 41.5, 52.4, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Talk to Shinda Creedpike
						provider = { "n", 215301 },	-- Shinda Creedpike
						coord = { 40.6, 50.6, HALLOWFALL },
					}),
				},
			}),
			q(79160, {	-- Fishing is Good for the Soul
				sourceQuests = { 79159 },	-- Dereliction of Duty
				provider = { "n", 215301 },	-- Shinda Creedpike
				coord = { 40.7, 50.6, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/4 Clear the creatures around the fishing hole
						providers = {
							{ "n", 229059 },	-- Horrific Baelgat
							{ "n", 229060 },	-- Enraged Kodiak
						},
						coords = {
							{ 39.8, 63.2, HALLOWFALL },
							{ 39.2, 63.4, HALLOWFALL },
						},
					}),
					i(228367),	-- Arathi Scout's Walking Stick
					i(228366),	-- Child's Former Fishing Rod
					i(228365),	-- Concerned Captain's Cudgel
					i(228364),	-- Endiri's Chipped Boot Knife
					i(228362),	-- Polished Arathi Rifle
					i(228363),	-- Shinda's Spare Greataxe
				},
			}),
			q(79162, {	-- Burnout
				sourceQuests = { 79160 },	-- Fishing is Good for the Soul
				provider = { "n", 215301 },	-- Shinda Creedpike
				coord = { 39.5, 63.9, HALLOWFALL },
			}),
		}),
		header(HEADERS.AchCriteria, 40844.09, {	-- Apart for Purpose
			q(82477, {	-- A Helping Farmhand
				-- sourceQuests = { xx },	-- ?
				provider = { "n", 223920 },	-- Orren Masyn
				coord = { 49.1, 62.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/8 Slightly Chewed Harvest Bounty
						provider = { "i", 224051 },	-- Slightly Chewed Harvest Bounty
						coord = { 48.6, 63.2, HALLOWFALL },
						cr = 223931,	-- Gluttonous Jawcrawler
					}),
				},
			}),
			q(82478, {	-- Regularly Scheduled Maintenance
				sourceQuests = { 82477 },	-- A Helping Farmhand
				provider = { "n", 224378 },	-- Orren Masyn
				coord = { 47.3, 64.8, HALLOWFALL },
				qi = 224193,	-- Orren's Message (PQI!)
				groups = {
					objective(1, {	-- 0/6 Crimson Charmer
						providers = {
							{ "i", 224098 },	-- Crimson Charmer
							{ "o", 446362 },	-- Crimson Charmer
						},
					}),
					objective(2, {	-- 0/6 Amber Bloom
						providers = {
							{ "i", 224099 },	-- Amber Bloom
							{ "o", 446363 },	-- Amber Bloom
						},
					}),
				},
			}),
			q(82479, {	-- The Sword is Mightier
				sourceQuests = { 82478 },	-- Regularly Scheduled Maintenance
				provider = { "n", 213613 },	-- Aemyra Acton
				coords = {
					{ 50.0, 20.8, HALLOWFALL },
					{ 46.0, 10.5, HALLOWFALL },
				},
				groups = {
					objective(1, {	-- 0/1 Put Aemyra's sentiments on paper
						provider = { "n", 213613 },	-- Aemyra Acton <Lamplighter>
						coord = { 45.8, 13.0, HALLOWFALL },
					}),
				},
			}),
			q(82480, {	-- Job Killing Robot Or...
				sourceQuests = { 82479 },	-- The Sword is Mightier
				provider = { "n", 224379 },	-- Orren Masyn
				coord = { 46.6, 59.8, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 ELIZA stopped
						provider = { "n", 224060 },	-- ELIZA
						coord = { 45.8, 57.4, HALLOWFALL },
					}),
					i(225947),	-- ELIZA's Rake Attachment (COSMETIC!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.10, {	-- Rest at Last
			q(83497, {	-- A Concerned Friend
				provider = { "n", 226708 },	-- Val Thalvassa
				coord = { 51.1, 46.0, DORNOGAL },
				isBreadcrumb = true,
			}),
			q(79165, {	-- A Moment to Rest
				sourceQuests = { 83497 },	-- A Concerned Friend
				provider = { "n", 215341 },	-- Great Kyron
				coord = { 43.2, 52.4, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Faerin found
						provider = { "n", 215331 },	-- Faerin Lothar <Lamplighter>
						coord = { 40.6, 70.8, HALLOWFALL },
					}),
				},
			}),
			q(79166, {	-- Lost Pieces
				sourceQuests = { 79165 },	-- A Moment to Rest
				provider = { "n", 218541 },	-- Anduin Wrynn
				coord = { 40.7, 70.9, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/8 Lost Belongings
						provider = { "i", 211959 },	-- Lost Belongings
					}),
					i(214615),	-- Broken Trinket (QI!)
					i(214616),	-- Engraved Dagger (QI!)
					i(214609),	-- Game Piece (QI!)
				},
			}),
			q(79167, {	-- Crowdsourcing
				sourceQuests = { 79166 },	-- Lost Pieces
				provider = { "n", 215331 },	-- Faerin Lothar
				coord = { 43.2, 52.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/4 Game Pieces borrowed
						providers = {
							{ "n", 217808 },	-- Cargen Fairleifen
							{ "n", 217813 },	-- Kiera Horth
							{ "n", 217830 },	-- Marja Lenglow
							{ "n", 217831 },	-- Keth Wernt
						},
						coords = {
							{ 43.0, 56.8, HALLOWFALL },
							{ 43.8, 49.6, HALLOWFALL },
							{ 40.2, 51.0, HALLOWFALL },
							{ 41.6, 55.8, HALLOWFALL },
						},
					}),
				},
			}),
			q(79168, {	-- Light's Gambit
				sourceQuests = { 79167 },	-- Crowdsourcing
				provider = { "n", 218267 },	-- Faerin Lothar
				coord = { 43.2, 52.4, HALLOWFALL },
				groups = {
					i(223432),	-- Commemorative Light's Gambit Championship Signet
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.11, {	-- An Orphan's Dilemma
			q(79151, {	-- An Orphan's Request
				sourceQuests = { 78658 },	-- The Hallowed Path
				provider = { "n", 215237 },	-- Alyza Bowblaze
				coord = { 41.8, 55.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 "Much Loved" Teddy Bear
						providers = {
							{ "i", 216604 },	-- "Much Loved" Teddy Bear
							{ "o", 423958 },	-- Arathi Chest
						},
					}),
					objective(2, {	-- 0/1 Talk to Alyza
						provider = { "n", 218062 },	-- Alyza Bowblaze
						coord = { 52.4, 50.2, HALLOWFALL },
					}),
				},
			}),
			q(83182, {	-- A Bloody Inheritance
				sourceQuests = { 79151 },	-- An Orphan's Request
				provider = { "n", 218062 },	-- Alyza Bowblaze
				coord = { 52.4, 50.2, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/1 Battered Helmet
						providers = {
							{ "i", 215446 },	-- Battered Helmet
							{ "o", 416310 },	-- Kobyss Chest
						},
					}),
					objective(3, {	-- 0/1 Dented Boots
						providers = {
							{ "i", 216525 },	-- Dented Boots
							{ "o", 423977 },	-- Kobyss Chest
						},
					}),
					objective(4, {	-- 0/1 Salt-pitted Sword
						providers = {
							{ "i", 216524 },	-- Salt-pitted Sword
							{ "o", 423978 },	-- Kobyss Chest
						},
					}),
					objective(5, {	-- 0/1 Resplendent Shield
						providers = {
							{ "i", 216526 },	-- Resplendent Shield
							{ "o", 423979 },	-- Kobyss Chest
						},
					}),
				},
			}),
			q(79152, {	-- Gutting the Pool
				sourceQuests = { 79151 },	-- An Orphan's Request
				provider = { "n", 218062 },	-- Alyza Bowblaze
				coord = { 52.4, 50.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/10 Kobyss slain
						providers = {
							{ "n", 215239 },	-- Hungering Necromage
							{ "n", 215242 },	-- Hungering Slicer
							{ "n", 215243 },	-- Hungering Shimmerfin
							{ "n", 217950 },	-- Kobyss
						},
						coords = {
							{ 50.8, 48.0, HALLOWFALL },
							{ 49.6, 48.0, HALLOWFALL },
							{ 51.8, 48.6, HALLOWFALL },
						},
					}),
				},
			}),
			q(79153, {	-- Vae Victis
				sourceQuests = {
					83182,	-- A Bloody Inheritance
					79152,	-- Gutting the Pool
				},
				provider = { "n", 215254 },	-- Alyza Bowblaze
				groups = {
					objective(1, {	-- 0/1 Sharpscale the Devourer slain
						provider = { "n", 215252 },	-- Sharpscale the Devourer
						coord = { 48.8, 53.8, HALLOWFALL },
					}),
					objective(2, {	-- 0/1 Sharpscale's Head
						provider = { "i", 217175 },	-- Sharpscale's Head
						coord = { 48.8, 53.8, HALLOWFALL },
						cr = 215252,	-- Sharpscale the Devourer
					}),
				},
			}),
			q(79154, {	-- A Final Goodbye
				sourceQuests = { 79153 },	-- Vae Victis
				provider = { "n", 215254 },	-- Alyza Bowblaze
				groups = {
					i(225949),	-- Adult-Sized Arathi Epaulets (COSMETIC!)
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.12, {	-- The Mysterious Chef
			q(84392, {	-- Hungry in Hollow
				-- sourceQuests = { xx },	-- ?
				provider = { "n", 222683 },	-- Haelmut Aegisaxe
				coord = { 48.4, 39.4, HALLOWFALL },
				isBreadcrumb = true,	-- TODO: need to re-confirm, just in case
			}),
			q(82843, {	-- Something Earthy
				sourceQuests = { 84392 },	-- Hungry in Hollow
				provider = { "n", 224741 },	-- Dolena
				coord = { 69.9, 32.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Mangled Taro
						provider = { "i", 224396 },	-- Mangled Taro
					}),
				},
			}),
			q(82844, {	-- Something Not Ruined
				sourceQuests = { 82843 },	-- Something Earthy
				provider = { "n", 224741 },	-- Dolena
				coord = { 69.9, 32.6, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/6 Pristine Taro
						provider = { "i", 224397 },	-- Pristine Taro
					}),
				},
			}),
			q(82847, {	-- Enough Garlic
				sourceQuests = { 82844 },	-- Something Not Ruined
				provider = { "n", 224741 },	-- Dolena
				coord = { 69.9, 32.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Garlic collected
						provider = { "o", 451442 },	-- Secret Garlic
						coord = { 70.3, 28.1, HALLOWFALL },
					}),
					objective(2, {	-- 0/6 Secret Garlic
						providers = {
							{ "i", 224395 },	-- Secret Garlic
							{ "o", 451442 },	-- Secret Garlic
						},
					}),
				},
			}),
			q(82848, {	-- Sous
				sourceQuests = { 82847 },	-- Enough Garlic
				provider = { "n", 224741 },	-- Dolena
				coord = { 69.9, 32.6, HALLOWFALL },
				groups = {
					i(225885),	-- Garlic Knots (COSMETIC!)
					i(228434),	-- Stew-Stained Cape
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.13, {	-- What Grows in the Dark
			q(79309, {	-- Status Report
				sourceQuests = { 78658 },	-- The Hallowed Path
				provider = { "n", 216061 },	-- Captain Trueflame
				coord = { 70.5, 44.9, HALLOWFALL },
			}),
			q(79310, {	-- Seek the Lost
				sourceQuests = { 79309 },	-- Status Report
				provider = { "n", 216063 },	-- Scout Wayshelm
				coord = { 75.4, 49.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Scout Maevest slain
						provider = { "n", 216064 },	-- Scout Maevest
						coord = { 74.4, 51.2, HALLOWFALL },
					}),
					objective(4, {	-- 0/1 Maevest's Compass
						providers = {
							{ "i", 213519 },	-- Maevest's Compass
							{ "o", 422560 },	-- Maevest's Compass
						},
					}),
				},
			}),
			q(79312, {	-- Mow the Masses
				sourceQuests = { 79310 },	-- Seek the Lost
				provider = { "n", 216063 },	-- Scout Wayshelm
				coord = { 75.4, 49.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/8 Foulnectar Fronds destroyed
						provider = { "o", 420076 },	-- Foulnectar Frond
						coord = { 75.1, 50.6, HALLOWFALL },
					}),
				},
			}),
			q(79311, {	-- Stem the Flow
				sourceQuests = { 79310 },	-- Seek the Lost
				provider = { "n", 216063 },	-- Scout Wayshelm
				coord = { 75.4, 49.6, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/12 Shadowmire monsters slain
						providers = {
							{ "n", 215805 },	-- Sloshmuck
							{ "n", 216065 },	-- Bloatrot Stinger
							{ "n", 216077 },	-- Fungal Infestor
						},
						coords = {
							{ 73.4, 52.4, HALLOWFALL },
							{ 75.2, 52.0, HALLOWFALL },
							{ 75.6, 53.4, HALLOWFALL },
						},
					}),
				},
			}),
			q(79313, {	-- What Grows in the Dark
				sourceQuests = {
					79312,	-- Mow the Masses
					79311,	-- Stem the Flow
				},
				provider = { "n", 216063 },	-- Scout Wayshelm
				coord = { 75.5, 51.8, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Fallowbarb slain
						provider = { "n", 216078 },	-- Fallowbarb
						coord = { 76.2, 54.8, HALLOWFALL },
					}),
					i(226140),	-- The Flame's Remembrance
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.14, {	-- Suspicious Minds
			q(83283, {	-- For Morale
				sourceQuests = { 78658 },	-- The Hallowed Path
				provider = { "n", 225857 },	-- Lerrenai Fayn
				coord = { 68.0, 44.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/6 Imperial Brut
						providers = {
							{ "i", 225340 },	-- Imperial Brut
							{ "o", 453348 },	-- Arathi Wine
						},
						coords = {
							{ 63.7, 43.4, HALLOWFALL },
							{ 64.0, 41.7, HALLOWFALL },
							{ 64.5, 44.4, HALLOWFALL },
							{ 64.9, 39.9, HALLOWFALL },
						},
					}),
				},
			}),
			q(83247, {	-- Suspicious Minds
				sourceQuests = { 78658 },	-- The Hallowed Path,  For Morale is not the source quest, you can do 83247 before 83283
				provider = { "n", 225879 },	-- Derill Fayn
				coord = { 68.1, 44.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/9 Salamanther Heart
						provider = { "i", 225179 },	-- Salamanther Heart
						crs = {
							225919,	-- Thieving Salamanther
							225921,	-- Dominant Salamanther
						},
					}),
					i(228438),	-- Derill's Unused Visor
					i(228437),	-- Salamanther-Scale Greaves
					i(228436),	-- United Arathi's Jerkin
					i(228435),	-- Wine-Dyed Leggings
				},
			}),
			q(83279, {	-- Prove One's Mettle
				description = THIS_QUEST_IS_ONLY_OBTAINABLE_AS_EITHER_A_DESCRIPTION,
				sourceQuests = { 83247 },	-- Suspicious Minds
				provider = { "n", 225879 },	-- Derill Fayn
				coord = { 68.1, 44.2, HALLOWFALL },
				classes = { DEATHKNIGHT, DEMONHUNTER, PRIEST, WARLOCK },
				races = { UNDEAD, VOIDELF },
				OnInit = FUNCTION_TEMPLATES.OnInit.ClassORRaceRequirements,
				groups = {
					objective(1, {	-- 0/1 Coalesced Iniquity slain
						provider = { "n", 226023 },	-- Coalesced Iniquity
						coord = { 62.4, 38.2, HALLOWFALL },
					}),
				},
			}),
		}),
		header(HEADERS.AchCriteria, 40844.15, {	-- Memories of the Sky
			q(80673, {	-- Runway Scare-a-way
				sourceQuests = { 78658 },	-- The Hallowed Path
				provider = { "n", 220718 },	-- Maera Ashyld
				coord = { 60.5, 60.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/25 Flickering Glowmoth slain
						provider = { "n", 220691 },	-- Flickering Glowmoth
						coord = { 59.8, 61.4, HALLOWFALL },
					}),
				},
			}),
			q(80677, {	-- Torching Lights
				sourceQuests = { 78658 },	-- The Hallowed Path
				provider = { "n", 220718 },	-- Maera Ashyld
				coord = { 60.5, 60.2, HALLOWFALL },
				qi = 219943,	-- Lamplighter Firearm (PQI!)
				groups = {
					objective(1, {	-- 0/15 Moth egg bunches torched
						provider = { "n", 220740 },	-- Moth Eggs
					}),
				},
			}),
			q(80678, {	-- Time Lost
				sourceQuests = {
					80673,	-- Runway Scare-a-way
					80677,	-- Torching Lights
				},
				provider = { "n", 220718 },	-- Maera Ashyld
				coord = { 60.5, 60.2, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/1 Plush Lynx
						providers = {
							{ "i", 219812 },	-- Plush Lynx
							{ "o", 437025 },	-- Sludge Pile
						},
					}),
					objective(3, {	-- 0/1 Knotted Aviator Scarf
						providers = {
							{ "i", 219816 },	-- Knotted Aviator Scarf
							{ "o", 437025 },	-- Sludge Pile
						},
					}),
					objective(4, {	-- 0/1 Small Hilt
						providers = {
							{ "i", 219815 },	-- Small Hilt
							{ "o", 437025 },	-- Sludge Pile
						},
					}),
					objective(5, {	-- 0/1 Rusted Torch
						providers = {
							{ "i", 219814 },	-- Rusted Torch
							{ "o", 437025 },	-- Sludge Pile
						},
					}),
					objective(6, {	-- 0/1 Tarnished Compass
						providers = {
							{ "i", 219813 },	-- Tarnished Compass
							{ "o", 437025 },	-- Sludge Pile
						},
					}),
					objective(7, {	-- 0/1 Broken Bracelet
						providers = {
							{ "i", 219811 },	-- Broken Bracelet
							{ "o", 437025 },	-- Sludge Pile
						},
					}),
					--
					i(219810),	-- Broken Bracelet
					i(219809),	-- Plush Lynx
					i(219524),	-- Tarnished Compass
				},
			}),
			q(82810, {	-- Time Found
				description = BECOMES_AVAILABLE_A_WEEK_AFTER_TIME_LOST_WAS_DESCRIPTION,
				sourceQuests = { 80678 },	-- Time Lost
				provider = { "n", 220718 },	-- Maera Ashyld
				coord = { 60.5, 60.2, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/1 Swamplogged Letter
						providers = {
							{ "i", 224179 },	-- Swamplogged Letter
							{ "o", 451538 },	-- Sludge Pile
						},
					}),
					objective(3, {	-- 0/1 Crusty Spyglass
						providers = {
							{ "i", 224184 },	-- Crusty Spyglass
							{ "o", 451538 },	-- Sludge Pile
						},
					}),
					objective(4, {	-- 0/1 Hymns of the Flame
						providers = {
							{ "i", 224186 },	-- Hymns of the Flame
							{ "o", 451538 },	-- Sludge Pile
						},
					}),
					objective(5, {	-- 0/1 Dented Spearhead
						providers = {
							{ "i", 224187 },	-- Dented Spearhead
							{ "o", 451538 },	-- Sludge Pile
						},
					}),
					objective(6, {	-- 0/1 Filigreed Cleric
						providers = {
							{ "i", 224188 },	-- Filigreed Cleric
							{ "o", 451538 },	-- Sludge Pile
						},
					}),
					objective(7, {	-- 0/1 Ivory Tinderbox
						providers = {
							{ "i", 224189 },	-- Ivory Tinderbox
							{ "o", 451538 },	-- Sludge Pile
						},
					}),
					--
					i(224267),	-- Dented Spearhead
					i(224268),	-- Filigreed Cleric
					i(224266),	-- Ivory Tinderbox
				},
			}),
			q(82813, {	-- Time Borrowed
				description = BECOME_AVAILABLE_A_WEEK_AFTER_TIME_FOUND_WAS_DESCRIPTION,
				sourceQuests = { 82810 },	-- Time Found
				provider = { "n", 220718 },	-- Maera Ashyld
				coord = { 60.5, 60.2, HALLOWFALL },
				groups = {
					objective(2, {	-- 0/1 Worn Coin
						provider = { "i", 224238 },	-- Worn Coin
						crs = {
							220734,	-- Sludgeborn Shambler
							221362,	-- Mirehat Fungalmancer
							221363,	-- Mirehat Sporedancer
							221366,	-- Cultivated Mireshroom
							226285,	-- Darkcap Tain
						},
					}),
					objective(3, {	-- 0/1 Toy Fish
						provider = { "i", 224250 },	-- Toy Fish
						crs = {
							220734,	-- Sludgeborn Shambler
							221362,	-- Mirehat Fungalmancer
							221363,	-- Mirehat Sporedancer
							221366,	-- Cultivated Mireshroom
							226285,	-- Darkcap Tain
						},
					}),
					objective(4, {	-- 0/1 Pile of Leather String
						provider = { "i", 224239 },	-- Pile of Leather String
						crs = {
							220734,	-- Sludgeborn Shambler
							221362,	-- Mirehat Fungalmancer
							221363,	-- Mirehat Sporedancer
							221366,	-- Cultivated Mireshroom
							226285,	-- Darkcap Tain
						},
					}),
					objective(5, {	-- 0/1 Dented Spearhead
						providers = {
							{ "i", 224187 },	-- Dented Spearhead
							{ "o", 451538 },	-- Sludge Pile
							{ "o", 451539 },	-- Sludge Pile
						},
						coord = { 61.9, 60.8, HALLOWFALL },
					}),
					objective(6, {	-- 0/1 Wooden Figure
						provider = { "i", 224254 },	-- Wooden Figure
						crs = {
							220734,	-- Sludgeborn Shambler
							221362,	-- Mirehat Fungalmancer
							221363,	-- Mirehat Sporedancer
							221366,	-- Cultivated Mireshroom
							226285,	-- Darkcap Tain
						},
					}),
					objective(7, {	-- 0/1 Sturdy Locket
						provider = { "i", 224257 },	-- Sturdy Locket
						crs = {
							220734,	-- Sludgeborn Shambler
							221362,	-- Mirehat Fungalmancer
							221363,	-- Mirehat Sporedancer
							221366,	-- Cultivated Mireshroom
							226285,	-- Darkcap Tain
						},
					}),
					--
					i(224272),	-- Calcified Journal
					i(224274),	-- Sturdy Locket
					i(224273),	-- Wooden Figure
				},
			}),
		}),
		------ Miscellaneous ------
		q(79554, {	-- Holy Hydrocarbons
			qs = 217388,	-- Crate of Devotional Candles (QS!/QI!) (QS!)
			qi = 217388,	-- Crate of Devotional Candles (PQI!)
			groups = {
				objective(1, {	-- 0/8 Devotional Candle
					provider = { "i", 217389 },	-- Devotional Candle
					crs = {
						219861,	-- Kobyss Carver
						219862,	-- Kobyss Shadewalker
						219864,	-- Kobyss Ravager
						219870,	-- Kobyss Despoiler
						219910,	-- Darkwater Tidecrusher
					},
				}),
			},
		}),
		q(79221, {	-- The Unusual Bug
			qs = 212331,	-- The Unusual Bug (QS!/QI!) (QS!)
			coord = { 67.2, 21.8, HALLOWFALL },
			maps = { AZJ_KAHET },
		}),
		q(81640, {	-- Tenir and the Order of Night
			qs = 219384,	-- Umbral Eggplant (QS!/QI!) (QS!)
			maps = { ISLE_OF_DORN },
		}),
		q(82894, {	-- The Price of Hope
			sourceQuests = { 78658 },	-- The Hallowed Path
			provider = { "n", 215335 },	-- General Steelstrike
			coord = { 40.5, 50.8, HALLOWFALL },
			groups = {
				objective(2, {	-- 0/1 Heal an Injured Soldier
					provider = { "n", 218428 },	-- Injured Soldier
				}),
				objective(4, {	-- 0/1 Cobbled Together Bandage
					providers = {
						{ "i", 216687 },	-- Cobbled Together Bandage
						{ "o", 424343 },	-- Medical Supplies
					},
				}),
			},
		}),
		header(HEADERS.Achievement, 40618, {	-- Lost and Found
			-- Items are obtained during quests Time Lost, Time Found and Time Borrowed
			q(80681, {	-- Broken Bracelet
				sourceQuests = { 80678 },	-- Time Lost
				provider = { "n", 215527 },	-- Keyrra Flamestonge <Expedition Scout>
				coord = { 65.4, 32.2, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Broken Bracelet
						cost = {{ "i", 219810, 1 }},	-- Broken Bracelet
					}),
				},
			}),
			q(82835, {	-- Calcified Journal
				sourceQuests = { 82813 },	-- Time Borrowed
				provider = { "n", 222813 },	-- Lorel Ironglen
				coord = { 48.4, 38.9, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Calcified Journal
						cost = {{ "i", 224272, 1 }},	-- Calcified Journal
					}),
				},
			}),
			q(82846, {	-- Dented Spearhead
				sourceQuests = { 82810 },	-- Time Found
				provider = { "n", 213145 },	-- Auralia Steelstrike
				coord = { 42.3, 55.0, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Dented Spearhead
						cost = {{ "i", 224267, 1 }},	-- Dented Spearhead
					}),
				},
			}),
			q(82849, {	-- Filigreed Cleric
				sourceQuests = { 82810 },	-- Time Found
				provider = { "n", 217813 },	-- Kiera Horth
				coord = { 44.0, 49.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Filigreed Cleric
						cost = {{ "i", 224268, 1 }},	-- Filigreed Cleric
					}),
				},
			}),
			q(82845, {	-- Ivory Tinderbox
				sourceQuests = { 82810 },	-- Time Found
				provider = { "n", 226051 },	-- Haverd Sunhart
				coord = { 41.6, 34.8, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Ivory Tinderbox
						cost = {{ "i", 224266, 1 }},	-- Ivory Tinderbox
					}),
				},
			}),
			q(80679, {	-- Stuffed Lynx Toy
				sourceQuests = { 80678 },	-- Time Lost
				provider = { "n", 218486 },	-- Phillip Taversil <Leatherworking>
				coord = { 43.3, 55.4, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Plush Lynx
						cost = {{ "i", 219809, 1 }},	-- Plush Lynx
					}),
				},
			}),
			q(82815, {	-- Sturdy Locket
				sourceQuests = { 82813 },	-- Time Borrowed
				provider = { "n", 220859 },	-- Amy Lychenstone
				coord = { 42.1, 49.5, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Sturdy Locket
						cost = {{ "i", 224274, 1 }},	-- Sturdy Locket
					}),
				},
			}),
			q(80680, {	-- Tarnished Compass
				sourceQuests = { 80678 },	-- Time Lost
				provider = { "o", 439890 },	-- Grave Offering Location
				coord = { 43.5, 51.7, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Tarnished Compass
						cost = {{ "i", 219524, 1 }},	-- Tarnished Compass
					}),
				},
			}),
			q(82832, {	-- Wooden Figure
				sourceQuests = { 82813 },	-- Time Borrowed
				provider = { "n", 217609 },	-- Barahl Lynflayme
				coord = { 69.3, 43.8, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/1 Wooden Figure
						cost = {{ "i", 224273, 1 }},	-- Wooden Figure
					}),
				},
			}),
		}),
		hqt(82025, {	-- Talk with Sky-Captain Aerthin
			name = "Talk with Sky-Captain Aerthin",
			description = THIS_NPC_IS_ON_A_PATROLLING_AIRSHIP_DESCRIPTION,
			provider = { "n", 222323 },	-- Sky-Captain Aerthin
			coords = {
				{ 33.0, 43.0, HALLOWFALL },
				{ 34.2, 45.4, HALLOWFALL },
			},
		}),
		hqt(82024, {	-- Talk with Sky-Captain Clairmonte
			name = "Talk with Sky-Captain Clairmonte",
			description = THIS_NPC_IS_ON_A_PATROLLING_AIRSHIP_DESCRIPTION,
			provider = { "n", 222311 },	-- Sky-Captain Clairmonte
			coords = {
				{ 44.6, 45.8, HALLOWFALL },
				{ 34.2, 45.4, HALLOWFALL },
			},
		}),
		hqt(82012, {	-- Talk with Sky-Captain Dornald
			name = "Talk with Sky-Captain Dornald",
			description = THIS_NPC_IS_ON_A_PATROLLING_AIRSHIP_DESCRIPTION,
			provider = { "n", 222333 },	-- Sky-Captain Dornald
			coords = {
				{ 45.4, 47.4, HALLOWFALL },
				{ 58.0, 40.2, HALLOWFALL },
			},
		}),
		hqt(82026, {	-- Talk with Sky-Captain Onaro
			name = "Talk with Sky-Captain Onaro",
			description = THIS_NPC_IS_ON_A_PATROLLING_AIRSHIP_DESCRIPTION,
			provider = { "n", 222337 },	-- Sky-Captain Onaro
			coords = {
				{ 45.4, 47.4, HALLOWFALL },
				{ 58.0, 40.2, HALLOWFALL },
			},
		}),
		n(BONUS_OBJECTIVES, sharedData({
			lockCriteria = { 1, "lvl", 80 },
		},{
			q(81568, {	-- Release the Beasts
				sourceQuests = {
					78672,	-- A Lamplighter's Duty
					TWW_ACCOUNT_CAMPAIGN_QUEST,
				},
				sourceQuestNumRequired = 1,
				coord = { 55.2, 26.8, HALLOWFALL },
				groups = {
					objective(1, {	-- 0/12 Disobedient Beast-Slave released
						provider = { "n", 220915 },	-- Disobedient Beast-Slave
						coord = { 54.8, 26.6, HALLOWFALL },
					}),
					i(217352),	-- Gasping Fish (QI!)
				},
			}),
		})),
		------ Stay awhile and listen ------
		hqt(81635, {	-- Stay awhile and listen: Nalina Ironsong
			name = "Stay awhile and listen: Nalina Ironsong",
			-- sourceQuests = { ??? },	-- TODO: Find a sourcequest and move this quest next to it in quests
			provider = { "n", 217642 },	-- Nalina Ironsong
			coord = { 42.8, 55.8, HALLOWFALL },
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.TWW, {
	m(KHAZ_ALGAR, {
		m(HALLOWFALL, {
			n(QUESTS, {
				-- During questing
				q(83614),	-- [DNT] Zone 3 Bread Crumb Completed Organically (spellID 456930), after turn in questID 78658 (The Hallowed Path)
				q(79654),	-- [DNT] Hallowfall Arathi Renown Unlock (spellID 448657)
				-- questID 79303 (A Principled Principal) nodes
				q(83287),	-- should accept work
				q(83288),	-- system become unfair
				q(83289),	-- reject work and blame Edwyn in addition
				-- questID 82894 (The Price of Hope)
				-- questID 82479 (The Sword is Mightier)
				q(82728),	-- 4 page / 1 node (The work...)
				q(82738),	-- 4 page / 1 node (The work...)
				q(82729),	-- 4 page / 3 node (Don't get...)
				q(82730),	-- 4 page / 4 node (Please...)
				q(82732),	-- 5 page / 1 node (I'm...)
				q(82736),	-- 5 page / 1 node (I'm...)
				q(82731),	-- 5 page / 3 node (I want...)
				q(82733),	-- 5 page / 4 node (If you...)
				q(82737),	-- 5 page / 4 node (If you...)
				--
				q(82673),	-- trigger after interact with Cooking Pot and choose 'Seems good to me' option, during questID 82222 (Cooking With Style)
				q(82674),	-- trigger after interact with Cooking Pot and choose 'Good enought' option, during questID 82222 (Cooking With Style)
				q(82675),	-- trigger after interact with Cooking Pot and choose 'Retry' or 'Cooking' option, during questID 82222 (Cooking With Style)
				q(83056),	-- Cooking With Style Tracker (completed with Q(82222) and was named by blizzard)
				--
				q(82218),	-- 'Break [DNT]' triggered during questID 82217 (Underground Economics) when you click 'Alliance' dialog option on Andee Seabraid
				-- q(xxxxx),	-- '?' triggered during questID 82217 (Underground Economics) when you click 'Horde' dialog option on Andee Seabraid
				--
				q(82749, {	-- Flag for next quest after weekly reset for Time Lost & Time Found & Time Borrowed (spellID 452551 - Flag Timer)
					name = "Times Lost, Found and Borrowed have been reset.",
				}),
				q(83748),	-- triggered after turn in questID 79168 (Light's Gambit) (spellID 457904 - [DNT] Have Played Light's Gambit)
				q(79941, {isDaily=true,}),	-- <I wish to visit Veneration Groundkeeper> - Justicia Baercennan (n: 225942 @ 41.8, 54.3), nothing happen & reset on daily (spellID 454635)
				q(79212),	-- not sure why it pop near Defender of the Flame quest chain @ 65.5, 32.2, when I fly here first time
			}),
		}),
	}),
}));
