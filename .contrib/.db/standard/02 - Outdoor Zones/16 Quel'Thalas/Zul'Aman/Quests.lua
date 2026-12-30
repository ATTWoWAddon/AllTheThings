---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_THE_PATH_OF_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after accepting 'The Path of the Amani' (86653).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_THE_PATH_OF_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after accepting 'The Path of the Amani' (86653).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受“阿曼尼之路”（86653）后解锁对话。",
		-- TODO: tw = "",
	},
});
local DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_SHADEBASIN_WATCH_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after accepting 'Shadebasin Watch' (86657).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_SHADEBASIN_WATCH_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after accepting 'Shadebasin Watch' (86657).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "接受“暗影盆地守望”（86657）后解锁对话。",
		-- TODO: tw = "",
	},
});
local DIALOGUE_BECOMES_AVAILABLE_DURING_BROKEN_BRIDGES_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available during 'Broken Bridges' (91062).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_DURING_BROKEN_BRIDGES_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available during 'Broken Bridges' (91062).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在“断桥”（91062）期间解锁对话。",
		-- TODO: tw = "",
	},
});
local YOU_CAN_GET_THIS_BREADCRUMB_QUEST_FROM_YOUR_DESCRIPTION = createLocalizationString({
	readable = "You can get this Breadcrumb Quest from your Adventure Journal.",
	constant = "YOU_CAN_GET_THIS_BREADCRUMB_QUEST_FROM_YOUR_DESCRIPTION",
	export = true,
	text = {
		en = "You can get this Breadcrumb Quest from your Adventure Journal.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你可以从冒险指南中获得这个引导任务。",
		-- TODO: tw = "",
	},
});
local DIALOGUE_BECOMES_AVAILABLE_AFTER_COMPLETING_DEAD_END_DESCRIPTION = createLocalizationString({
	readable = "Dialogue becomes available after completing 'Dead End' (93012).",
	constant = "DIALOGUE_BECOMES_AVAILABLE_AFTER_COMPLETING_DEAD_END_DESCRIPTION",
	export = true,
	text = {
		en = "Dialogue becomes available after completing 'Dead End' (93012).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "完成“死路”（93012）后解锁对话。",
		-- TODO: tw = "",
	},
});

local A_FIERY_BLAST_FROM_THE_PAST = createHeader({
    readable = "A Fiery Blast from the Past",
    icon = 6119038,
    questLineID = 6128,
	lore = {
		en = "With the return of Jan’alai, Loa of Fire comes a return to past traditions. She’s ready to bring a new clutch of eggs into the world but Loa Speaker Brek requires assistance with the ceremony and with ensuring all the Loa’s young are released safely from their eggs. Be a part of welcoming the first of her offspring and protecting them as they take their first steps.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		-- TODO: cn = "",
		-- TODO: tw = "",
	},
});

maproot(MAP.MIDNIGHT.QUELTHALAS, MAP.MIDNIGHT.ZULAMAN, {
	n(QUESTS, {
		n(BONUS_OBJECTIVES, {
			q(91040, {	-- Vexatious Vilebranch
				sourceQuests = { 86659 },	-- Breaching the Mist
				coord = { 33.8, 33.6, MAP.MIDNIGHT.ZULAMAN },
			}),
		}),
		header(HEADERS.Achievement, 41803, {	-- For Zul'Aman!
			header(HEADERS.AchCriteria, 41803.01, {	-- Dis Was Our Land
				q(86708, {	-- The Gates of Zul'Aman
					sourceQuests = {
						86735,	-- Paved in Ash [A]
						86736,	-- Paved in Ash [H]
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 240523 },	-- Scouting Map
					coord = { 45.4, 70.3, MAP.MIDNIGHT.SILVERMOON_CITY },
				}),
				q(86710, {	-- The Line Must be Drawn Here
					sourceQuests = { 86708 },	-- The Gates of Zul'Aman
					provider = { "n", 236436 },	-- Lady Liadrin
					coord = { 60.1, 81.5, MAP.MIDNIGHT.EVERSONG_WOODS },
					groups = {
						objective(1, {	-- 0/1 Speak to Zul'jan
							provider = { "n", 249211 },	-- Zul'jan
							coord = { 60.2, 81.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
						objective(3, {	-- 0/1 Void Beast slain
							provider = { "n", 249083 },	-- Void Beast
							coord = { 60.2, 81.4, MAP.MIDNIGHT.EVERSONG_WOODS },
						}),
					},
				}),
				q(90749, {	-- Our Mutual Enemy
					sourceQuests = { 86710 },	-- The Line Must be Drawn Here
					provider = { "n", 236436 },	-- Lady Liadrin
					coord = { 60.1, 81.5, MAP.MIDNIGHT.EVERSONG_WOODS },
				}),
				q(86868, {	-- Goodwill Tour
					sourceQuests = { 90749 },	-- Our Mutual Enemy
					provider = { "n", 236485 },	-- Lady Liadrin
					coord = { 5.5, 47.0, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(1, {	-- 0/10 Invading Shadow slain
							provider = { "n", 244740 },	-- Invading Shadow
							coord = { 10.0, 42.0, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						i(248554),	-- Twilightbreaker's Gauntlets
						i(248552),	-- Twilightbreaker's Gloves
						i(248553),	-- Twilightbreaker's Grips
						i(248551),	-- Twilightbreaker's Handwraps
					},
				}),
				q(86711, {	-- Amani Clarion Call
					sourceQuests = { 90749 },	-- Our Mutual Enemy
					provider = { "n", 236468 },	-- Zul'jarra
					coord = { 5.7, 47.8, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(2, {	-- 0/1 Drum 1
							provider = { "o", 568036 },	-- Amani War Drum
							coord = { 16.3, 47.3, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						objective(3, {	-- 0/1 Drum 2
							provider = { "o", 568842 },	-- Amani War Drum
							coord = { 24.7, 48.1, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						objective(4, {	-- 0/1 Drum 3
							provider = { "o", 568843 },	-- Amani War Drum
							coord = { 35.5, 49.0, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						i(264334),	-- Amani War Drum (DECOR!)
					},
				}),
				q(86717, {	-- Show Us Your Worth
					sourceQuests = {
						86711,	-- Amani Clarion Call
						86868,	-- Goodwill Tour
					},
					provider = { "n", 236559 },	-- Zul'jarra
					coord = { 46.3, 48.8, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(1, {	-- 0/100% Disrupt Twilight forces
							providers = {
								{ "n", 236580 },	-- Twilight Acolyte
								{ "n", 236579 },	-- Twilight Spellmaster
								{ "n", 236581 },	-- Twilight Slasher
								{ "n", 236578 },	-- Twilight Lynxskinner
								{ "o", 506541 },	-- Twilight Banner
								{ "o", 506539 },	-- Weapon Rack
								{ "n", 236576 },	-- Untethered Shadow
								{ "n", 245196 },	-- Injured Amani
							},
						}),
					},
				}),
				q(86719, {	-- Important Amani
					sourceQuests = {
						86711,	-- Amani Clarion Call
						86868,	-- Goodwill Tour
					},
					provider = { "n", 236558 },	-- Zul'jan
					coord = { 46.3, 48.4, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Tell Elder Doru to evacuate
							provider = { "n", 236590 },	-- Elder Doru <Amani Elder>
							coord = { 50.8, 19.8, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						objective(2, {	-- 0/1 Tell Torundo the Grizzled to evacuate
							provider = { "n", 236591 },	-- Torundo the Grizzled <War Advisor>
							coord = { 35.4, 24.6, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						objective(3, {	-- 0/1 Tell Kinduru to evacuate
							provider = { "n", 237301 },	-- Loa Speaker Kinduru <Devout of Akil'zon>
							coord = { 16.8, 20.8, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						objective(4, {	-- 0/2 Search for Hash'ey Staff
							provider = { "o", 506504 },	-- Hastily Packed Belongings
							coord = { 17.1, 20.2, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						objective(5, {	-- 0/1 Hash'ey Staff
							providers = {
								{ "i", 237768 },	-- Hash'ey Staff
								{ "o", 539207 },	-- Hastily Packed Belongings
							},
							coord = { 16.5, 20.7, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
					},
				}),
				q(86716, {	-- Armed by Light
					sourceQuests = {
						86719,	-- Important Amani
						86717,	-- Show Us Your Worth
					},
					provider = { "n", 236522 },	-- Zul'jan
					coord = { 16.6, 20.5, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(1, {	-- 0/8 Lightwood Weapon
							provider = { "i", 237767 },	-- Lightwood Weapon
							crs = {
								236519,	-- Twilight Thief
								244744,	-- Twilight Lightburner
							},
						}),
						i(248560),	-- Stonebough Blade
						i(248559),	-- Stonebough Bow
						i(248557),	-- Stonebough Dagger
						i(248558),	-- Stonebough Edge
						i(248556),	-- Stonebough Greatsword
						i(248561),	-- Stonebough Hatchet
						i(248555),	-- Stonebough Kris
						i(248562),	-- Stonebough Spear
					},
				}),
				q(86721, {	-- Everything We Worked For
					sourceQuests = {
						86719,	-- Important Amani
						86717,	-- Show Us Your Worth
					},
					provider = { "n", 236522 },	-- Zul'jan
					coord = { 16.6, 20.5, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
				}),
				q(86712, {	-- The Amani Stand Strong
					sourceQuests = {
						86719,	-- Important Amani
						86717,	-- Show Us Your Worth
					},
					provider = { "n", 236540 },	-- Zul'jan
					coord = { 22.6, 79.9, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					qi = 237501,	-- Lightwood Weapon (PQI!)
					groups = {
						objective(1, {	-- 0/8 Demoralized Defender armed
							provider = { "n", 236518 },	-- Demoralized Defender
							coord = { 24.6, 75.6, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						i(264257),	-- Zul'Aman Armament Rest (DECOR!)
					},
				}),
				q(86715, {	-- Rituals Cut Short
					sourceQuests = {
						86716,	-- Armed by Light
						86721,	-- Everything We Worked For
					},
					provider = { "n", 236542 },	-- Lady Liadrin
					coord = { 23.1, 79.9, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(1, {	-- 0/6 Twilight Ritualist slain
							provider = { "n", 236546 },	-- Twilight Ritualist
							coord = { 25.9, 80.1, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						objective(2, {	-- 0/6 Twilight Trollbreaker slain
							provider = { "n", 236550 },	-- Twilight Trollbreaker
							coord = { 31.5, 58.4, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(86718, {	-- Twilight Bled
					sourceQuests = {
						86716,	-- Armed by Light
						86721,	-- Everything We Worked For
					},
					provider = { "n", 236541 },	-- Zul'jarra
					coord = { 22.9, 79.3, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Benvis Bladespatter slain
							provider = { "n", 236562 },	-- Benvis Bladespatter
							coord = { 34.6, 79.6, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						i(260470),	-- Bloodspattered Bindings
						i(260469),	-- Bloodspattered Cuffs
						i(260468),	-- Bloodspattered Shackles
						i(260471),	-- Bloodspattered Wraps
					},
				}),
				q(86720, {	-- Break the Blade
					sourceQuests = {
						86712,	-- The Amani Stand Strong
						86715,	-- Rituals Cut Short
						86718,	-- Twilight Bled
					},
					provider = { "n", 236587 },	-- Zul'jarra
					coord = { 47.5, 46.8, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Lightwood Ballista used
							provider = { "n", 241695 },	-- Lightwood Ballista
							coord = { 48.8, 47.0, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						i(248563),	-- Zulguard's Shoes
						i(248564),	-- Zulguard's Stompers
						i(248565),	-- Zulguard's Striders
						i(248566),	-- Zulguard's Warboots
					},
				}),
				q(86722, {	-- Heart of the Amani
					sourceQuests = { 86720 },	-- Break the Blade
					provider = { "n", 236601 },	-- Zul'jarra
					coord = { 47.8, 47.8, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
				}),
				q(86723, {	-- Isolation
					sourceQuests = { 86722 },	-- Heart of the Amani
					provider = { "n", 236602 },	-- Zul'jarra
					coord = { 42.7, 66.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(86652, {	-- Left in the Shadows
					sourceQuests = { 86723 },	-- Isolation
					provider = { "n", 236659 },	-- Zul'jarra
					coord = { 45.7, 65.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Go outside
							provider = { "o", 547694 },	-- Rations Cauldron
							coord = { 46.8, 67.3, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(4, {	-- 0/1 Loa Speaker Kinduru slain
							provider = { "n", 244479 },	-- Loa Speaker Kinduru <Devout of Akil'zon>
							coord = { 43.8, 68.4, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 41803.02, {	-- Path of de Hash'ey
				q(86653, {	-- The Path of the Amani
					sourceQuests = { 86723 },	-- Isolation
					provider = { "n", 236126 },	-- Zul'jarra
					coord = { 43.8, 68.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Meet Zul'jarra at Akil'zon's Reach
							provider = { "n", 236140 },	-- Zul'jarra
							coord = { 51.6, 70.8, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				------ Stay awhile and listen ------
				hqt(91060, {	-- Stay awhile and listen: Loa Speaker Kinduru
					name = "Stay awhile and listen: Loa Speaker Kinduru",
					description = DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_THE_PATH_OF_DESCRIPTION,
					sourceQuests = { 86652 },	-- Left in the Shadows
					provider = { "n", 244479 },	-- Loa Speaker Kinduru
					coord = { 43.8, 68.4, MAP.MIDNIGHT.ZULAMAN },
				}),
				--
				q(86655, {	-- De Ancient Path
					sourceQuests = { 86653 },	-- The Path of the Amani
					provider = { "n", 236140 },	-- Zul'jarra
					coord = { 51.6, 70.8, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/4 Eagle Hash'ey Shrine lit
							providers = {
								{ "n", 249321 },	-- Ancient Incense
								{ "n", 249323 },	-- Ancient Incense
								{ "n", 249326 },	-- Ancient Incense
								{ "n", 249335 },	-- Ancient Incense
							},
							coords = {
								{ 55.2, 70.8, MAP.MIDNIGHT.ZULAMAN },
								{ 56.2, 73.8, MAP.MIDNIGHT.ZULAMAN },
								{ 53.6, 73.0, MAP.MIDNIGHT.ZULAMAN },
								{ 55.2, 76.2, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
						objective(2, {	-- 0/1 Final Eagle Hash'ey Shrine lit
							provider = { "n", 249344 },	-- Ancient Incense
							coord = { 51.8, 76.0, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(248570),	-- Skyblessed Breastplate
						i(248569),	-- Skyblessed Chainmail
						i(248568),	-- Skyblessed Vest
						i(248567),	-- Skyblessed Vestment
					},
				}),
				q(89334, {	-- Ahead of the Issue
					sourceQuests = { 86653 },	-- The Path of the Amani
					provider = { "n", 236140 },	-- Zul'jarra
					coord = { 51.6, 70.8, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Head of Brulagh the Crusher
							provider = { "i", 239083 },	-- Head of Brulagh the Crusher
							coord = { 56.0, 74.8, MAP.MIDNIGHT.ZULAMAN },
							cr = 241422,	-- Brulagh the Crusher
						}),
						objective(2, {	-- 0/1 Head of Cragward Gaahl
							provider = { "i", 243188 },	-- Head of Cragward Gaahl
							coord = { 53.2, 74.2, MAP.MIDNIGHT.ZULAMAN },
							cr = 241423,	-- Cragward Gaahl
						}),
						objective(3, {	-- 0/1 Head of Pulverizer Helthra
							provider = { "i", 243189 },	-- Head of Pulverizer Helthra
							coord = { 55.2, 77.8, MAP.MIDNIGHT.ZULAMAN },
							cr = 241424,	-- Pulverizer Helthra
						}),
						i(260461),	-- Brulagh's Torque
						i(260459),	-- Gaahl's Gorget
						i(260458),	-- Helthra's Fetish
					},
				}),
				q(86654, {	-- Gnarldin Bashing
					sourceQuests = { 86653 },	-- The Path of the Amani
					provider = { "n", 236143 },	-- Lady Liadrin
					coord = { 51.6, 70.7, MAP.MIDNIGHT.ZULAMAN },
					groups = { i(264255) },	-- Amani Trophy Frame (DECOR!)
				}),
				q(86656, {	-- Brutal Feast
					sourceQuests = {
						89334,	-- Ahead of the Issue
						86655,	-- De Ancient Path
						86654,	-- Gnarldin Bashing
					},
					provider = { "n", 236147 },	-- Zul'jarra
					coord = { 51.9, 75.9, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(4, {	-- 0/3 Gnarldin Heads placed
							providers = {
								{ "o", 539214 },	-- Gnarldin Head
								{ "o", 544089 },	-- Gnarldin Head
								{ "o", 546885 },	-- Gnarldin Head
							},
							coords = {
								{ 53.2, 81.0, MAP.MIDNIGHT.ZULAMAN },
								{ 53.2, 80.7, MAP.MIDNIGHT.ZULAMAN },
								{ 52.4, 82.3, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				------ Stay awhile and listen ------
				--hqt(??, {	-- Stay awhile and listen: Lady Liadrin
				--	name = "Stay awhile and listen: Lady Liadrin",
				--	description = "Dialogue becomes available during 'Brutal Feast' (86656).",
				--	sourceQuests = {
				--		89334,	-- Ahead of the Issue
				--		86655,	-- De Ancient Path
				--		86654,	-- Gnarldin Bashing
				--	},
				--	provider = { "n", 244421 },	-- Lady Liadrin
				--	coord = { 52.4, 81.0, MAP.MIDNIGHT.ZULAMAN },
				--}),
				--
				q(86809, {	-- Test of Conviction
					sourceQuests = { 86656 },	-- Brutal Feast
					provider = { "n", 244422 },	-- Zul'jarra
					coord = { 52.4, 81.0, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(86657, {	-- Shadebasin Watch
					sourceQuests = { 86809 },	-- Brutal Feast
					provider = { "n", 236141 },	-- Zul'jarra
					coord = { 52.4, 81.0, MAP.MIDNIGHT.ZULAMAN },
				}),
				------ Stay awhile and listen ------
				hqt(92125, {	-- Stay awhile and listen: Zul'jarra
					name = "Stay awhile and listen: Zul'jarra",
					description = DIALOGUE_BECOMES_AVAILABLE_AFTER_ACCEPTING_SHADEBASIN_WATCH_DESCRIPTION,
					sourceQuests = { 86809 },	-- Test of Conviction
					provider = { "n", 236141 },	-- Zul'jarra
					coord = { 52.4, 81.0, MAP.MIDNIGHT.ZULAMAN },
				}),
				--
				q(86658, {	-- The Crypt in the Mist
					sourceQuests = { 86657 },	-- Shadebasin Watch
					provider = { "n", 244438 },	-- Zul'jarra
					coord = { 44.1, 34.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(3, {	-- 0/1 Ritualist Zongha slain
							provider = { "n", 245442 },	-- Ritualist Zongha
							coord = { 37.4, 36.0, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(248573),	-- Spiritwarden's Cinch
						i(248571),	-- Spiritwarden's Cord
						i(248572),	-- Spiritwarden's Sash
						i(248574),	-- Spiritwarden's Waistguard
					},
				}),
				q(86660, {	-- Rescue from the Shadows
					sourceQuests = { 86657 },	-- Shadebasin Watch
					provider = { "n", 244438 },	-- Zul'jarra
					coord = { 44.1, 34.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/8 Captured Witherbark rescued
							provider = { "n", 236186 },	-- Captured Witherbark Lynx
							coord = { 37.8, 37.2, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(253469),	-- Ritual-Cursed Sarcophagus (DECOR!)
					},
				}),
				q(86659, {	-- Breaching the Mist
					sourceQuests = {
						86660,	-- Rescue from the Shadows
						86658,	-- The Crypt in the Mist
					},
					provider = { "n", 244588 },	-- Zul'jarra
					coord = { 36.8, 35.0, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 First Hash'ey Shrine found
							provider = { "n", 249371 },	-- Ancient Incense
							coord = { 35.4, 36.2, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/3 Lynx Hash'ey Shrine activated
							providers = {
								{ "n", 249372 },	-- Ancient Incense
								{ "n", 249375 },	-- Ancient Incense
								{ "n", 249377 },	-- Ancient Incense
							},
							coords = {
								{ 33.4, 34.4, MAP.MIDNIGHT.ZULAMAN },
								{ 34.8, 31.0, MAP.MIDNIGHT.ZULAMAN },
								{ 33.8, 32.0, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
						objective(3, {	-- 0/1 Final Lynx Hash'ey Shrine activated
							provider = { "n", 249379 },	-- Ancient Incense
							coord = { 32.8, 32.6, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(248576),	-- Prowlers Cloth
						i(248575),	-- Prowlers Shawl
					},
				}),
				q(92084, {	-- Halazzi's Guile
					sourceQuests = { 86659 },	-- Breaching the Mist
					provider = { "n", 236155 },	-- Zul'jarra
					coord = { 32.4, 31.6, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(86661, {	-- Coals of a Dead Loa
					sourceQuests = { 92084 },	-- Halazzi's Guile
					provider = { "n", 236155 },	-- Zul'jarra
					coord = { 32.4, 31.6, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(86808, {	-- The Riddled Speaker
					sourceQuests = { 86661 },	-- Coals of a Dead Loa
					provider = { "n", 244592 },	-- Zul'jarra
					coord = { 38.5, 22.5, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(86663, {	-- Embers to a Flame
					sourceQuests = { 86808 },	-- The Riddled Speaker
					provider = { "n", 236162 },	-- Zul'jarra
					coord = { 55.0, 18.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(4, {	-- 0/100% [DNT] Coal of Jan'alai empowered
							providers = {
								{ "n", 236169 },	-- Cinderscale Amazard
								{ "n", 236168 },	-- Cinderdig Amazard
							},
							coord = { 54.3, 22.5, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(264715),	-- Zul'Aman Flame Cradle (DECOR!)
					},
				}),
				------ Stay awhile and listen ------
				--hqt(??, {	-- Stay awhile and listen: Lady Liadrin
				--	name = "Stay awhile and listen: Lady Liadrin",
				--	description = "Dialogue becomes available during 'Embers to a Flame' (86663).",
				--	sourceQuests = { 86808 },	-- The Riddled Speaker
				--	provider = { "n", 236163 },	-- Lady Liadrin
				--	coord = { 55.0, 18.4, MAP.MIDNIGHT.ZULAMAN },
				--}),
				--
				q(86664, {	-- Seer or Sear
					sourceQuests = { 86663 },	-- Embers to a Flame
					provider = { "n", 236162 },	-- Zul'jarra
					coord = { 55.0, 18.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						i(248578, {	-- Band of Impatience
							sourceID = 295609,
							collectible = false,
						}),
						i(248577, {	-- Ring of Doubt
							sourceID = 295608,
							collectible = false,
						}),
					},
				}),
				q(86665, {	-- Face in the Fire
					sourceQuests = { 86664 },	-- Seer or Sear
					provider = { "n", 236162 },	-- Zul'jarra
					coord = { 55.0, 18.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(2, {	-- 0/1 Final Manifestation slain
							provider = { "n", 236171 },	-- Manifestation of Zul'jarra
							coord = { 55.0, 18.2, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(90772, {	-- The Flames Rise Higher
					sourceQuests = { 86665 },	-- Face in the Fire
					provider = { "n", 236162 },	-- Zul'jarra
					coord = { 55.0, 18.3, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(86666, {	-- In the Shadow of Rebirth
					sourceQuests = { 90772 },	-- The Flames Rise Higher
					provider = { "n", 236162 },	-- Zul'jarra
					coord = { 55.0, 18.3, MAP.MIDNIGHT.ZULAMAN },
				}),
			}),
			header(HEADERS.AchCriteria, 41803.03, {	-- Where War Slumbers
				q(86681, {	-- Den of Nalorakk: A Taste of Vengeance
					sourceQuests = { 86666 },	-- In the Shadow of Rebirth
					provider = { "n", 240186 },	-- Zul'jarra
					coord = { 43.8, 68.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						i(264481),	-- Earthhide Amani Tapestry (DECOR!)
						i(264480),	-- Greenvine Amani Tapestry (DECOR!)
						i(264479),	-- Skyweave Amani Tapestry (DECOR!)
					},
				}),
				q(86682, {	-- Den of Nalorakk: Waking de Bear
					sourceQuests = { 86681 },	-- A Taste of Vengeance
					provider = { "n", 240186 },	-- Zul'jarra
					coord = { 43.8, 68.3, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(91958, {	-- Den of Nalorakk: Unforgiven
					sourceQuests = { 86681 },	-- A Taste of Vengeance
					provider = { "n", 240215 },	-- Zul'jarra
					coord = { 33.6, 78.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				------ Stay awhile and listen ------
				--hqt(??, {	-- Stay awhile and listen: Zul'jarra
				--	name = "Stay awhile and listen: Zul'jarra",
				--	description = "Dialogue becomes available during 'Den of Nalorakk: Unforgiven' (91958).",
				--	sourceQuests = { 86682 },	-- Waking de Bear
				--	provider = { "n", 240215 },	-- Zul'jarra
				--	coord = { 33.6, 78.8, MAP.MIDNIGHT.ZULAMAN },
				--}),
				--
			}),
			header(HEADERS.AchCriteria, 41803.04, {	-- De Amani Never Die
				q(86683, {	-- Hash'ey Away
					sourceQuests = { 91958 },	-- Den of Nalorakk: Unforgiven
					provider = { "n", 240215 },	-- Zul'jarra
					coord = { 31.6, 83.9, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(86684, {	-- The Blade's Edge
					sourceQuests = { 86683 },	-- Hash'ey Away
					provider = { "n", 240216 },	-- Zul'jarra
					coord = { 43.5, 68.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(86687, {	-- Conduit Crisis
					sourceQuests = { 86684 },	-- The Blade's Edge
					provider = { "n", 240033 },	-- Zul'jarra
					coord = { 28.4, 77.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(2, {	-- 0/3 Conduits near Jan'alai destroyed
							provider = { "n", 244881 },	-- Void Conduit
						}),
						objective(3, {	-- 0/3 Conduits near Halazzi destroyed
							provider = { "n", 244883 },	-- Void Conduit
						}),
						objective(4, {	-- 0/3 Conduits near Akil'zon destroyed
							provider = { "n", 244882 },	-- Void Conduit
						}),
						i(248579),	-- Atalguard's Oath Mantle
						i(248582),	-- Atalguard's Oath Pauldrons
						i(248581),	-- Atalguard's Oath Shoulderguards
						i(248580),	-- Atalguard's Oath Shoulderpads
					},
				}),
				q(86685, {	-- Chip and Shatter
					sourceQuests = { 86684 },	-- The Blade's Edge
					provider = { "n", 240033 },	-- Zul'jarra
					coord = { 28.4, 77.4, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(86686, {	-- Light Indiscriminate
					sourceQuests = { 86684 },	-- The Blade's Edge
					provider = { "n", 240039 },	-- Lady Liadrin
					coord = { 28.4, 77.4, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(91001, {	-- Clear de Way
					sourceQuests = {
						86687,	-- Conduit Crisis
						86685,	-- Chip and Shatter
						86686,	-- The Blade's Edge
					},
					provider = { "n", 245270 },	-- Zul'jarra
					coord = { 25.7, 77.6, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(86692, {	-- Blade Shattered
					sourceQuests = { 91001 },	-- Clear de Way
					provider = { "n", 240034 },	-- Zul'jarra
					coord = { 22.5, 77.4, MAP.MIDNIGHT.ZULAMAN },
					groups = { i(248583) },	-- Drum of Renewed Bonds
				}),
				q(86693, {	-- De Legend of Hash'ey
					sourceQuests = { 86692 },	-- Blade Shattered
					provider = { "n", 240037 },	-- Zul'jarra
					coord = { 21.4, 77.4, MAP.MIDNIGHT.ZULAMAN },
					groups = { i(255648) },	-- Zul'Aman Ancestral Fountain (DECOR!)
				}),
				q(91062, {	-- Broken Bridges
					sourceQuests = { 86693 },	-- De Legend of Hash'ey
					provider = { "n", 249653 },	-- Zul'jarra
					coord = { 45.7, 65.5, MAP.MIDNIGHT.ZULAMAN },
				}),
				------ Stay awhile and listen ------
				hqt(92108, {	-- Stay awhile and listen: Zul'jan
					name = "Stay awhile and listen: Zul'jan",
					description = DIALOGUE_BECOMES_AVAILABLE_DURING_BROKEN_BRIDGES_DESCRIPTION,
					sourceQuests = { 86693 },	-- De Legend of Hash'ey
					provider = { "n", 245646 },	-- Zul'jan
					coord = { 51.3, 54.4, MAP.MIDNIGHT.ZULAMAN },
				}),
				--
				q(91087, {	-- Reports Returned
					sourceQuests = { 91062 },	-- Broken Bridges
					provider = { "n", 241308 },	-- Lady Liadrin
					coord = { 50.8, 54.5, MAP.MIDNIGHT.ZULAMAN },
					groups = { i(256928) },	-- Banner of the Amani Tribe (DECOR!)
				}),
			}),
		}),
		header(HEADERS.Achievement, 61452, {	-- Sojourner of Zul'Aman
			header(HEADERS.AchCriteria, 61452.01, {	-- Healing the Spirit
				q(91206, {	-- Loa Disturbance
					sourceQuests = { 91062 },	-- Broken Bridges
					provider = { "n", 254665 },	-- Elder Doru
					coord = { 43.1, 67.9, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(87254, {	-- Curse Cleanse
					sourceQuests = { 91206 },	-- Loa Disturbance
					provider = { "n", 237953 },	-- Loa Speaker Sij'ta
					coord = { 40.5, 49.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Large Pango Liver
							provider = { "i", 245982 },	-- Large Pango Liver
							crs = {
								237958,	-- Shrine Pango
								237960,	-- Pango Matriarch
							},
						}),
						objective(2, {	-- 0/1 Give liver to Warlord Akutu
							provider = { "n", 238063 },	-- Warlord Akutu
							coord = { 40.4, 49.4, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(87256, {	-- Alternative Medicine
					sourceQuests = { 91206 },	-- Loa Disturbance
					provider = { "n", 237953 },	-- Loa Speaker Sij'ta
					coord = { 40.5, 49.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/15 Bloodweed Branch
							providers = {
								{ "i", 235912 },	-- Bloodweed Branch
								{ "o", 516293 },	-- Bloodweed Shrub
							},
						}),
					},
				}),
				q(87267, {	-- Demands Unmet
					sourceQuests = {
						87256,	-- Alternative Medicine
						87254,	-- Curse Cleanse
					},
					provider = { "n", 237953 },	-- Loa Speaker Sij'ta
					coord = { 40.5, 49.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Burn incense to summon Kulzi
							provider = { "o", 516295 },	-- Loa Incense
							coord = { 38.9, 44.9, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Speak with Kulzi
							provider = { "n", 237956 },	-- Kulzi <Loa of Medicine>
							coord = { 38.8, 44.8, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(3, {	-- 0/1 Shattered Staff
							providers = {
								{ "i", 246210 },	-- Shattered Staff
								{ "o", 554628 },	-- Forgotten Staff
							},
							coord = { 39.4, 44.9, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(87268, {	-- Required Repentance
					sourceQuests = { 87267 },	-- Demands Unmet
					provider = { "n", 237953 },	-- Loa Speaker Sij'ta
					coord = { 40.5, 49.4, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(87317, {	-- Denial Denied
					sourceQuests = { 87268 },	-- Required Repentance
					provider = { "n", 237953 },	-- Loa Speaker Sij'ta
					coord = { 40.5, 49.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Staff shown to Warlord Akutu
							provider = { "n", 246532 },	-- Warlord Akutu
							coord = { 40.4, 49.4, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(92531, {	-- The Medicine Loa's Shrine
					sourceQuests = { 87317 },	-- Denial Denied
					provider = { "n", 237956 },	-- Kulzi
					coord = { 38.8, 44.9, MAP.MIDNIGHT.ZULAMAN },
					groups = { i(256645) },	-- Pattern: Blessed Pango Charm (RECIPE!)
				}),
			}),
			header(HEADERS.AchCriteria, 61452.02, {	-- Sawdust to Sawdust
				q(88985, {	-- Recuperating Returns
					sourceQuests = { 86652 },	-- Left in the Shadows
					qg = 241082,	-- Torundo the Grizzled <War Advisor>
					coord = { 45.7, 65.5, MAP.MIDNIGHT.ZULAMAN },
					isBreadcrumb = true,
				}),
				q(88986, {	-- Blind The Bandits
					sourceQuests = { 88985 },	-- Recuperating Returns
					provider = { "n", 240521 },	-- Woodcrafter Azai
					coord = { 28.4, 27.3, MAP.MIDNIGHT.ZULAMAN },
					qi = 238962,	-- Lightwood Splinters (QI!)
					groups = {
						objective(2, {	-- 0/8 Lightwood Splinter used on Twilight's Blade cultists
							providers = {
								{ "n", 240491 },	-- Twilight Scout
								{ "n", 240496 },	-- Twilight Saboteur
								{ "n", 241572 },	-- Twilight Shrouder
							},
							coords = {
								{ 29.2, 28.2, MAP.MIDNIGHT.ZULAMAN },
								{ 30.6, 27.6, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
						objective(3, {	-- 0/4 Kill Twilight's Blade cultists
							providers = {
								{ "n", 240491 },	-- Twilight Scout
								{ "n", 240496 },	-- Twilight Saboteur
								{ "n", 241572 },	-- Twilight Shrouder
							},
							coords = {
								{ 29.2, 28.2, MAP.MIDNIGHT.ZULAMAN },
								{ 30.6, 27.6, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(88987, {	-- Salvaged Sabotage
					sourceQuests = { 88985 },	-- Recuperating Returns
					provider = { "n", 240521 },	-- Woodcrafter Azai
					coord = { 28.4, 27.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/6 Stolen Equipment
							providers = {
								{ "i", 238964 },	-- Stolen Equipment
								{ "o", 525374 },	-- Stolen Equipment
							},
							coords = {
								{ 28.9, 29.7, MAP.MIDNIGHT.ZULAMAN },
								{ 29.2, 30.5, MAP.MIDNIGHT.ZULAMAN },
								{ 29.3, 28.3, MAP.MIDNIGHT.ZULAMAN },
								{ 29.3, 29.0, MAP.MIDNIGHT.ZULAMAN },
								{ 29.5, 29.6, MAP.MIDNIGHT.ZULAMAN },
								{ 29.9, 31.0, MAP.MIDNIGHT.ZULAMAN },
								{ 30.3, 28.4, MAP.MIDNIGHT.ZULAMAN },
								{ 30.4, 27.3, MAP.MIDNIGHT.ZULAMAN },
								{ 30.5, 27.3, MAP.MIDNIGHT.ZULAMAN },
								{ 30.5, 29.8, MAP.MIDNIGHT.ZULAMAN },
								{ 30.6, 30.8, MAP.MIDNIGHT.ZULAMAN },
								{ 30.7, 27.6, MAP.MIDNIGHT.ZULAMAN },
								{ 30.7, 29.1, MAP.MIDNIGHT.ZULAMAN },
								{ 31.7, 29.8, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(88988, {	-- The Artisan's Apprentice
					sourceQuests = {
						88986,	-- Blind The Bandits
						88987,	-- Salvaged Sabotage
					},
					provider = { "n", 241219 },	-- Woodcrafter Azai
					coord = { 28.4, 27.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Lightwood Chunk
							providers = {
								{ "i", 239138 },	-- Lightwood Chunk
								{ "o", 527670 },	-- Lightwood Pile
							},
							coord = { 28.6, 27.6, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(88989, {	-- Another One Bites the Sawdust
					sourceQuests = { 88988 },	-- The Artisan's Apprentice
					provider = { "n", 241219 },	-- Woodcrafter Azai
					coord = { 28.4, 27.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Lightwood Javelin
							providers = {
								{ "i", 241612 },	-- Lightwood Javelin
								{ "o", 531204 },	-- Completed Javelin
							},
							coord = { 28.5, 27.5, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(3, {	-- 0/1 Covert Commander Tofir slain
							provider = { "n", 240530 },	-- Covert Commander Tofir <Twilight's Blade>
							coord = { 31.6, 29.8, MAP.MIDNIGHT.ZULAMAN },
						}),
						--
						i(264456),	-- Lightwood Carved Longbow
						i(264450),	-- Lightwood Carver's Knife
						i(264458),	-- Lightwood Channeling Staff
						i(264455),	-- Lightwood Crescent Blades
						i(264454),	-- Lightwood Forager's Saber
						i(264449),	-- Lightwood Logging Hatchet
						i(264453),	-- Lightwood Rune Blade
						i(264451),	-- Lightwood Spirit Cudgel
						i(264457),	-- Lightwood Splitter Spear
						i(264459),	-- Lightwood Sunsword
						i(264452),	-- Lightwood Timber Maul
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.03, {	-- Between Two Trolls
				q(89231, {	-- A Fighter Not a Lover
					sourceQuests = { 91062 },	-- Broken Bridges
					provider = { "n", 240977 },	-- Zak'kash
					coord = { 43.9, 66.0, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/8 Eagle Feather
							providers = {
								{ "i", 249231 },	-- Eagle Feather
								{ "o", 567976 },	-- Eagle Feather
							},
						}),
						objective(3, {	-- 0/1 Amani Headdress
							provider = { "i", 249236 },	-- Amani Headdress
						}),
					},
				}),
				q(89230, {	-- A Lover Not a Fighter
					sourceQuests = { 91062 },	-- Broken Bridges
					provider = { "n", 240976 },	-- Kagara
					coord = { 44.0, 66.2, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Threshadon Tooth Necklace
							provider = { "i", 249271 },	-- Threshadon Tooth Necklace
							crs = {
								236129,	-- Gnarldin Clubfist
								236130,	-- Gnarldin Nestcrusher
							},
						}),
					},
				}),
				q(89233, {	-- Love Triangle
					sourceQuests = {
						89231,	-- A Fighter Not a Lover
						89230,	-- A Lover Not a Fighter
					},
					provider = { "n", 240975 },	-- Namaji
					coord = { 44.4, 65.7, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						i(264448, {	-- Featherwoven Promise Band
							sourceID = 303353,
							collectible = false,
						}),
						i(264447, {	-- Ring of the Threshadon's Heart
							sourceID = 303352,
							collectible = false,
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.04, {	-- Sorrowing Kin
				q(89565, {	-- The Path of Mourning
					sourceQuests = { 86652 },	-- Left in the Shadows
					provider = { "n", 242014 },	-- Chana
					coord = { 45.4, 69.7, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(89503, {	-- Somber Siblings
					sourceQuests = { 89565 },	-- The Path of Mourning
					provider = { "n", 247424 },	-- Chana
					coord = { 45.9, 72.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/30 Weeping Spores
							providers = {
								{ "i", 239447 },	-- Weeping Spores
								{ "o", 528004 },	-- Weeping Caps
							},
						}),
					},
				}),
				q(89506, {	-- Strong Ties
					sourceQuests = { 89503 },	-- Somber Siblings
					qgs = {
						247425,	-- Chana (mobileNPC)
						256867,	-- Grieving Amani (mobileNPC)
					},
					coord = { 46.2, 74.8, MAP.MIDNIGHT.ZULAMAN },	-- General area where previous quest takes place
					groups = {
						objective(1, {	-- 0/3 Resilient Sinew
							provider = { "i", 239480 },	-- Resilient Sinew
							crs = {
								241998,	-- Valley Giant
								241999,	-- Solemn Watcher
							},
						}),
						objective(2, {	-- 0/2 Valley Giant slain
							provider = { "n", 241998 },	-- Valley Giant
							coord = { 47.0, 81.0, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(89513, {	-- Kindling Aplenty
					sourceQuests = { 89506 },	-- Strong Ties
					qgs = {
						247425,	-- Chana (mobileNPC)
						256867,	-- Grieving Amani (mobileNPC)
					},
					coord = { 46.7, 78.0, MAP.MIDNIGHT.ZULAMAN },	-- General area where previous quest takes place
					groups = {
						objective(1, {	-- 0/4 Fallen Branch of Kan'sha
							providers = {
								{ "i", 239483 },	-- Fallen Branch of Kan'sha
								{ "o", 528034 },	-- Fallen Branch
							},
							coords = {
								{ 48.0, 84.7, MAP.MIDNIGHT.ZULAMAN },
								{ 48.1, 85.5, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(89559, {	-- Reasonless Worship
					sourceQuests = { 89513 },	-- Kindling Aplenty
					qgs = {
						247425,	-- Chana (mobileNPC)
						256867,	-- Grieving Amani (mobileNPC)
					},
					coord = { 48.5, 85.1, MAP.MIDNIGHT.ZULAMAN },	-- General area where previous quest takes place
					groups = {
						objective(1, {	-- 0/1 Weathered Shrine Piece
							providers = {
								{ "i", 239494 },	-- Weathered Shrine Piece
								{ "o", 528071 },	-- Shrine Piece
							},
							coord = { 47.3, 87.6, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(89560, {	-- A Quiet Farewell
					sourceQuests = {
						89513,	-- Kindling Aplenty
						89559,	-- Reasonless Worship
					},
					qgs = {
						247425,	-- Chana (mobileNPC)
						256867,	-- Grieving Amani (mobileNPC)
					},
					coord = { 47.3, 87.6, MAP.MIDNIGHT.ZULAMAN },	-- General area where previous quest takes place
					groups = {
						objective(1, {	-- 0/1 Shrine Piece placed
							provider = { "o", 619406 },	-- Weathered Shrine Piece
							coord = { 46.3, 91.2, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/6 Sinew arranged
							provider = { "o", 619349 },	-- Rock Giant Sinew
							coord = { 46.3, 91.3, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(3, {	-- 0/1 Branches placed
							provider = { "o", 619345 },	-- Bonfire
							coord = { 46.3, 91.3, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(4, {	-- 0/1 Fire lit
							provider = { "o", 528072 },	-- Bonfire
							coord = { 46.3, 91.3, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(5, {	-- 0/1 Pay your respects
							provider = { "o", 556259 },	-- Bonfire
							coord = { 46.3, 91.3, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(264654),	-- Emberwing Hatchling (PET!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.05, {	-- Unlikely Friends
				q(93667, {	-- Camp Stonewash
					sourceQuests = { 86657 },	-- Shadebasin Watch
					qg = 255852,	-- Scout Zel'kanra
					coord = { 44.2, 33.6, MAP.MIDNIGHT.ZULAMAN },
					isBreadcrumb = true,
				}),
				q(90481, {	-- I Have a Permit
					sourceQuests = { 93667 },	-- Camp Stonewash
					provider = { "n", 242383 },	-- Seeker Crikkash
					coord = { 46.3, 26.1, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(90482, {	-- Cuisine Connection
					sourceQuests = { 90481 },	-- I Have a Permit
					provider = { "n", 242394 },	-- Amaxi
					coord = { 47.2, 24.6, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(2, {	-- 0/6 Zapgut Eel Stomach
							provider = { "i", 241013 },	-- Zapgut Eel Stomach
							crs = {
								242453,	-- Zapgut Eel
								250687,	-- Zapgut Lunker
							},
						}),
						objective(3, {	-- 0/60 Blisterskin Kelp
							providers = {
								{ "i", 241014 },	-- Blisterskin Kelp
								{ "o", 529683 },	-- Blisterskin Kelp
							},
							coords = {
								{ 48.0, 28.5, MAP.MIDNIGHT.ZULAMAN },
								{ 48.4, 26.6, MAP.MIDNIGHT.ZULAMAN },
								{ 48.4, 27.7, MAP.MIDNIGHT.ZULAMAN },
								{ 48.5, 29.2, MAP.MIDNIGHT.ZULAMAN },
								{ 48.7, 26.6, MAP.MIDNIGHT.ZULAMAN },
								{ 49.1, 28.1, MAP.MIDNIGHT.ZULAMAN },
								{ 49.4, 27.6, MAP.MIDNIGHT.ZULAMAN },
								{ 49.9, 25.3, MAP.MIDNIGHT.ZULAMAN },
								{ 50.3, 27.9, MAP.MIDNIGHT.ZULAMAN },
								{ 50.6, 26.1, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(90483, {	-- A Witherbark Story
					sourceQuests = { 90481 },	-- I Have a Permit
					provider = { "n", 242391 },	-- Seeker Crikkash
					coord = { 47.3, 24.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/5 Witherbark stories reenacted
							provider = { "n", 242392 },	-- Witherbark Visitor
							coord = { 47.2, 26.0, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(90485, {	-- Afterthought Artifacts
					sourceQuests = { 90481 },	-- I Have a Permit
					provider = { "n", 242391 },	-- Seeker Crikkash
					coord = { 47.3, 24.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Lost Amani Bolt
							providers = {
								{ "i", 251075 },	-- Lost Amani Bolt
								{ "o", 572428 },	-- Lost Amani Bolt
							},
							coord = { 48.9, 28.4, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Lost Amani Oar
							providers = {
								{ "i", 251272 },	-- Lost Amani Oar
								{ "o", 531227 },	-- Lost Amani Oar
							},
							coord = { 48.4, 28.3, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(3, {	-- 0/1 Lost Amani Trinket
							providers = {
								{ "i", 241615 },	-- Lost Amani Trinket
								{ "o", 572498 },	-- Lost Amani Trinket
							},
							coord = { 49.5, 27.8, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(4),	-- 0/1 Rubble cleared
						objective(5, {	-- 0/1 Old Amani Pot
							providers = {
								{ "i", 241614 },	-- Old Amani Pot
								{ "o", 531213 },	-- Old Amani Pot
							},
							coord = { 48.7, 28.7, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(90484, {	-- Sightseeing Stegadon
					sourceQuests = { 90481 },	-- I Have a Permit
					provider = { "n", 242393 },	-- Trishe
					coord = { 47.3, 26.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Hidegorger the Everburning slain
							provider = { "n", 242397 },	-- Hidegorger the Everburning
							coord = { 45.4, 23.8, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(90486, {	-- Dangerous Delicacies
					sourceQuests = { 90482 },	-- Cuisine Connection
					provider = { "n", 242394 },	-- Amaxi
					coord = { 47.2, 24.6, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(90568, {	-- Unlikely Friends
					sourceQuests = {
						90483,	-- A Witherbark Story
						90485,	-- Afterthought Artifacts
						90486,	-- Dangerous Delicacies
						90484,	-- Sightseeing Stegadon
					},
					provider = { "n", 242391 },	-- Seeker Crikkash
					coord = { 47.3, 24.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						i(264182, {	-- Kelum'ko's Generous Aromatic Gift
							i(264183),	-- Kelum'ko's Generous Aromatic Gift
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.06, {	-- The Voice of Nalorakk
				q(91813, {	-- The Spiritpaw
					sourceQuests = { 91958 },	-- Den of Nalorakk: Unforgiven
					provider = { "n", 248657 },	-- Pel'na Torntusk
					coord = { 33.6, 78.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(91747, {	-- Not Quite Nalorakk
					sourceQuests = { 91813 },	-- The Spiritpaw
					provider = { "n", 248121 },	-- Furgh
					coord = { 41.4, 80.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/8 Nalorakk Trinket
							provider = { "i", 248300 },	-- Nalorakk Trinket
							crs = {
								248371,	-- Spiritpaw Chosen
								248430,	-- Spiritpaw Den Watcher
							},
						}),
					},
				}),
				q(91748, {	-- Too Much Twilight
					sourceQuests = { 91813 },	-- The Spiritpaw
					provider = { "n", 248123 },	-- Fleeg
					coord = { 41.3, 80.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/4 Hidden corruption destroyed
							providers = {
								{ "o", 562369 },	-- Void-Tainted Light
								{ "o", 563603 },	-- Void-Tainted Totem
								{ "o", 563605 },	-- Void-Tainted Training Stick
								{ "o", 563606 },	-- Void-Tainted Carving
							},
							coords = {
								{ 42.4, 79.1, MAP.MIDNIGHT.ZULAMAN },
								{ 42.9, 80.2, MAP.MIDNIGHT.ZULAMAN },
								{ 41.7, 80.9, MAP.MIDNIGHT.ZULAMAN },
								{ 43.0, 82.7, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(91749, {	-- It's Just Not Right
					sourceQuests = {
						91747,	-- Not Quite Nalorakk
						91748,	-- Too Much Twilight
					},
					provider = { "n", 248121 },	-- Furgh
					coord = { 41.4, 80.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Groffa the Guzzler slain
							provider = { "n", 248349 },	-- Groffa the Guzzler <Spiritpaw Chieftan>
							coord = { 44.4, 79.4, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Groffa's Treasures
							providers = {
								{ "i", 248659 },	-- Groffa's Treasures
								{ "o", 566020 },	-- Groffa's Hoard
							},
							coord = { 44.5, 79.3, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(93734, {	-- Precious Trinkets
					sourceQuests = { 91749 },	-- It's Just Not Right
					provider = { "n", 248121 },	-- Furgh
					coord = { 41.4, 80.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Carefully observe Furgh
							provider = { "n", 256101 },	-- Furgh <Spiritpaw Tribe>
							coord = { 41.4, 80.0, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(91750, {	-- Perils of Trust
					sourceQuests = { 93734 },	-- Precious Trinkets
					provider = { "n", 248123 },	-- Fleeg
					coord = { 41.3, 80.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Fake Voice of Nalorakk slain
							provider = { "n", 248350 },	-- Voice of Nalorakk
							coord = { 43.8, 82.2, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(263274),	-- Furgh's Legguards
						i(263275),	-- Furgh's Legplates
						i(263273),	-- Fleeg's Hidewraps
						i(263272),	-- Fleeg's Trousers
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.07, {	-- Reclaiming de Honor
				q(92492, {	-- Honorin' de Sacrifice
					sourceQuests = { 91062 },	-- Broken Bridges
					provider = { "n", 245664 },	-- Lilaju
					coord = { 33.6, 78.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(92493, {	-- What Remains of Idago
					sourceQuests = { 92492 },	-- Honorin' de Sacrifice
					provider = { "n", 251669 },	-- Lilaju
					coord = { 26.1, 64.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Idago's Warspear
							providers = {
								{ "i", 252134 },	-- Idago's Warspear
								{ "o", 574576 },	-- Idago's Warspear
							},
							coord = { 25.0, 63.3, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Idago's Banner
							providers = {
								{ "i", 252135 },	-- Idago's Banner
								{ "o", 574585 },	-- Idago's Banner
							},
							coord = { 23.4, 60.4, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(3, {	-- 0/1 Idago's Letter
							providers = {
								{ "i", 252136 },	-- Idago's Letter
								{ "o", 574587 },	-- Lilaju's Hiding Spot
							},
							coord = { 24.1, 59.7, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(92495, {	-- Disruptin' de Blade
					sourceQuests = { 92492 },	-- Honorin' de Sacrifice
					provider = { "n", 251669 },	-- Lilaju
					coord = { 26.1, 64.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/7 Twilight Enforcer slain
							providers = {
								{ "n", 251688 },	-- Twilight Enforcer
								{ "n", 263273 },	-- Twilight Enforcer
							},
							coords = {
								{ 23.2, 61.6, MAP.MIDNIGHT.ZULAMAN },
								{ 23.8, 62.9, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
						objective(2, {	-- 0/7 Twilight Shadowmage slain
							providers = {
								{ "n", 251687 },	-- Twilight Shadowmage
								{ "n", 263275 },	-- Twilight Shadowmage
							},
							coords = {
								{ 23.4, 61.6, MAP.MIDNIGHT.ZULAMAN },
								{ 24.2, 60.2, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
						objective(3, {	-- 0/3 Baleful Darkspawn slain
							provider = { "n", 251693 },	-- Baleful Darkspawn
							coord = { 24.2, 59.8, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(92496, {	-- Spears Against de Shadow
					sourceQuests = {
						92495,	-- Disruptin' de Blade
						92493,	-- What Remains of Idago
					},
					provider = { "n", 251669 },	-- Lilaju
					coord = { 22.6, 63.9, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Deathchanter Mish'mosh slain
							provider = { "n", 251698 },	-- Deathchanter Mish'mosh
							coord = { 21.0, 64.1, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(92497, {	-- Simply Magical
					sourceQuests = {
						92495,	-- Disruptin' de Blade
						92493,	-- What Remains of Idago
					},
					provider = { "n", 251522 },	-- Idago
					coords = {
						{ 21.2, 63.4, MAP.MIDNIGHT.ZULAMAN },
						{ 61.2, 39.8, 2584 },	-- Revantusk Sedge
					},
					groups = {
						objective(1, {	-- 0/1 Page of Binding
							providers = {
								{ "i", 260407 },	-- Page of Binding
								{ "o", 580012 },	-- Tome of Binding
							},
							coord = { 46.8, 75.7, 2584 },
						}),
						objective(2, {	-- 0/1 Page of Pain
							providers = {
								{ "i", 260406 },	-- Page of Pain
								{ "o", 580011 },	-- Tome of Pain
							},
							coord = { 35.7, 39.4, 2584 },
						}),
						objective(3, {	-- 0/2 Runic Bindings released
							providers = {
								{ "n", 253122 },	-- Runic Binding
								{ "n", 253141 },	-- Runic Binding
							},
						}),
					},
				}),
				q(92499, {	-- The Wisest Leaders Follow
					sourceQuests = {
						92497,	-- Simply Magical
						92496,	-- Spears Against de Shadow
					},
					provider = { "n", 251669 },	-- Lilaju
					coord = { 22.6, 63.9, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						i(264469),	-- Ashbound Tribute Cloak
						i(264468),	-- Cloak of the Revantusk Rite
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.08, {	-- Vengeance for Tolbani
				q(94867, {	-- Lost in Atal'Abasi
					sourceQuests = { 86652 },	-- Left in the Shadows
					qg = 258950,	-- Vakala
					coord = { 45.1, 68.3, MAP.MIDNIGHT.ZULAMAN },
					isBreadcrumb = true,
				}),
				q(91069, {	-- Vengeance for Tolbani
					sourceQuests = { 94867 },	-- Lost in Atal'Abasi
					provider = { "n", 245669 },	-- Jehnira
					coord = { 53.1, 62.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(91070, {	-- Reclaim The Goods
					sourceQuests = { 94867 },	-- Lost in Atal'Abasi
					provider = { "n", 245669 },	-- Jehnira
					coord = { 53.1, 62.8, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/6 Food Provisions
							providers = {
								{ "i", 245588 },	-- Food Provisions
								{ "o", 548731 },	-- Stolen Provisions
							},
							coords = {
								{ 48.4, 67.2, MAP.MIDNIGHT.ZULAMAN },
								{ 48.8, 64.0, MAP.MIDNIGHT.ZULAMAN },
								{ 50.3, 66.6, MAP.MIDNIGHT.ZULAMAN },
								{ 50.5, 64.4, MAP.MIDNIGHT.ZULAMAN },
								{ 52.6, 62.3, MAP.MIDNIGHT.ZULAMAN },
								{ 54.0, 66.3, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(91071, {	-- The Menace of Atal'Abasi
					sourceQuests = { 94867 },	-- Lost in Atal'Abasi
					provider = { "n", 245669 },	-- Jehnira
					coord = { 53.1, 62.8, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Mrruk the Musclefin slain
							provider = { "n", 245676 },	-- Mrruk the Musclefin
							coord = { 52.2, 65.8, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(91556, {	-- Loa's Flame
					sourceQuests = {
						91070,	-- Reclaim The Goods
						91071,	-- The Menace of Atal'Abasi
						91069,	-- Vengeance for Tolbani
					},
					provider = { "n", 245669 },	-- Jehnira
					coord = { 53.1, 62.8, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Amani Boat salvaged
							provider = { "o", 548725 },	-- Amani Boat
							coord = { 53.1, 62.8, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Funeral bonfire built
							provider = { "o", 556534 },	-- Funeral Pyre
							coord = { 53.1, 62.8, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(264470),	-- Ash-Tied Offering
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.09, {	-- The Loa of Murlocs
				q(92163, {	-- The Loa of Murlocs
					sourceQuests = { 91958 },	-- Den of Nalorakk: Unforgiven
					qg = 257092,	-- Old Teo'zan
					coord = { 46.0, 65.1, MAP.MIDNIGHT.ZULAMAN },
					isBreadcrumb = true,
				}),
				q(92164, {	-- Murloc Madness
					sourceQuests = { 92163 },	-- The Loa of Murlocs	// Unlocked when "Paved in Ash" is completed in Eversong Campaign on Live realms. Leaving it as is because of breadcrumb
					qg = 250196,	-- King Mrgl-Mrgl <"Loa of Murlocs">
					coord = { 52.9, 60.2, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/15 Deepfin murlocs slain
							providers = {
								{ "n", 250237 },	-- Deepfin Snatcher
								{ "n", 250239 },	-- Deepfin Invader
								{ "n", 250286 },	-- Deepfin Necromancer
							},
							coords = {
								{ 48.8, 59.2, MAP.MIDNIGHT.ZULAMAN },
								{ 51.5, 62.6, MAP.MIDNIGHT.ZULAMAN },
								{ 50.4, 62.4, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(92165, {	-- Fish Are Food, Not Friends
					sourceQuests = { 92163 },	-- The Loa of Murlocs	// Unlocked when "Paved in Ash" is completed in Eversong Campaign on Live realms. Leaving it as is because of breadcrumb
					qg = 250196,	-- King Mrgl-Mrgl <"Loa of Murlocs">
					coord = { 52.9, 60.2, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/30 Murloc-Skewered Lynxfish
							providers = {
								{ "i", 263202 },	-- Murloc-Skewered Lynxfish
								{ "o", 617375 },	-- Murloc-Skewered Lynxfish
							},
							coords = {
								{ 48.6, 58.5, MAP.MIDNIGHT.ZULAMAN },
								{ 48.7, 59.5, MAP.MIDNIGHT.ZULAMAN },
								{ 48.8, 56.5, MAP.MIDNIGHT.ZULAMAN },
								{ 49.0, 56.4, MAP.MIDNIGHT.ZULAMAN },
								{ 49.3, 60.6, MAP.MIDNIGHT.ZULAMAN },
								{ 49.9, 59.5, MAP.MIDNIGHT.ZULAMAN },
								{ 49.9, 61.2, MAP.MIDNIGHT.ZULAMAN },
								{ 50.4, 58.3, MAP.MIDNIGHT.ZULAMAN },
								{ 50.5, 58.3, MAP.MIDNIGHT.ZULAMAN },
								{ 51.9, 59.9, MAP.MIDNIGHT.ZULAMAN },
								{ 52.0, 60.8, MAP.MIDNIGHT.ZULAMAN },
								{ 52.4, 61.5, MAP.MIDNIGHT.ZULAMAN },
								{ 52.5, 61.4, MAP.MIDNIGHT.ZULAMAN },
								{ 52.5, 61.5, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(92166, {	-- Following Suit
					sourceQuests = { 92163 },	-- The Loa of Murlocs	// Unlocked when "Paved in Ash" is completed in Eversong Campaign on Live realms. Leaving it as is because of breadcrumb
					qg = 250196,	-- King Mrgl-Mrgl <"Loa of Murlocs">
					coord = { 52.9, 60.2, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(92167, {	-- There Can Be Only One
					sourceQuests = {
						92165,	-- Fish Are Food, Not Friends
						92166,	-- Following Suit
						92164,	-- Murloc Madness
					},
					qg = 250197,	-- Assistant Grgl-Grgl <"Priestess" of the "Loa of Murlocs">
					coord = { 52.9, 60.1, MAP.MIDNIGHT.ZULAMAN },
					qi = 263446,	-- Spare Murloc Suit (PQI!)
					groups = {
						objective(3, {	-- 0/1 Deepfin leader slain
							provider = { "n", 250204 },	-- Lightwalker <"Loa of the Deep">
							coord = { 57.2, 59.6, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(264474),	-- Loa Impostor's Brinefists
						i(264472),	-- Loa Impostor's Clawguards
						i(264471),	-- Loa Impostor's Gloves
						i(264473),	-- Loa Impostor's Tidegrips
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.10, {	-- No Fear
				q(92450, {	-- Growing Up is Hard
					sourceQuests = { 86652 },	-- Left in the Shadows
					provider = { "n", 251258 },	-- Ani
					coord = { 45.2, 69.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(92451, {	-- I Think I Can
					sourceQuests = { 92450 },	-- Growing Up is Hard
					provider = { "n", 251258 },	-- Ani
					coord = { 48.1, 67.6, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(92452, {	-- Not According to Plan
					sourceQuests = { 92451 },	-- I Think I Can
					provider = { "o", 573714 },	-- Ani's Trinket Bag
					coord = { 48.7, 66.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(2, {	-- 0/1 Ani's Feathered Totem
							providers = {
								{ "i", 259345 },	-- Ani's Feathered Totem
								{ "o", 587574 },	-- Ani's Feathered Totem
							},
							coord = { 47.4, 63.5, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(3, {	-- 0/1 Ani's Scented Strobilus
							providers = {
								{ "i", 259348 },	-- Ani's Scented Strobilus
								{ "o", 587576 },	-- Ani's Scented Strobilus
							},
							coord = { 46.0, 62.0, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(4, {	-- 0/1 Ani's Carved Effigy
							providers = {
								{ "i", 259350 },	-- Ani's Carved Effigy
								{ "o", 587577 },	-- Ani's Carved Effigy
							},
							coord = { 45.3, 61.1, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(92453, {	-- Fearless
					sourceQuests = { 92452 },	-- Not According to Plan
					provider = { "n", 251258 },	-- Ani
					coord = { 44.6, 60.5, MAP.MIDNIGHT.ZULAMAN },
					groups = { i(264587) },	-- Ani's Trinket Bag
				}),
			}),
			header(HEADERS.AchCriteria, 61452.11, {	-- Bitter Honor
				q(93093, {	-- Gnarldin Trophies
					sourceQuests = { 86652 },	-- Left in the Shadows
					provider = { "n", 253997 },	-- Kel'venko
					coord = { 28.9, 33.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/35 Gnarldin Trophies
							provider = { "i", 256672 },	-- Gnarldin Trophies
						}),
						i(256672, {	-- Gnarldin Trophies (QI!)
							-- All of these count as i:256672 when looted
							i(257084),	-- Bashed In Bark (QI!)
							i(257081),	-- Bloodied Spear Tip (QI!)
							i(257090),	-- Bone Belt (QI!)
							i(257086),	-- Chewed Remains (QI!)
							i(257087),	-- Crumbling Ring (QI!)
							i(257082),	-- Gnarldin Necklace (QI!)
							i(257080),	-- Rune-Carved Skull (QI!)
							i(257088),	-- Torn Bracer (QI!)
						}),
					},
				}),
				q(93094, {	-- Scavenged Victory
					sourceQuests = { 86652 },	-- Left in the Shadows
					provider = { "n", 253997 },	-- Kel'venko
					coord = { 28.9, 33.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/6 Hunter's Tablet
							providers = {
								{ "i", 256685 },	-- Hunter's Tablet
								{ "o", 588832 },	-- Fallen Hunter
							},
							coords = {
								{ 26.8, 36.2, MAP.MIDNIGHT.ZULAMAN },
								{ 27.6, 35.1, MAP.MIDNIGHT.ZULAMAN },
								{ 28.1, 37.0, MAP.MIDNIGHT.ZULAMAN },
								{ 28.4, 35.0, MAP.MIDNIGHT.ZULAMAN },
								{ 28.5, 38.3, MAP.MIDNIGHT.ZULAMAN },
								{ 29.0, 36.4, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
						objective(2, {	-- 0/1 Fallen Hunter slain
							provider = { "n", 254239 },	-- Fallen Hunter
							coord = { 26.7, 36.2, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(93095, {	-- Gnarldin Fury
					sourceQuests = {
						93093,	-- Gnarldin Trophies
						93094,	-- Scavenged Victory
					},
					provider = { "n", 253997 },	-- Kel'venko
					coord = { 28.9, 33.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Tusk Taker's Taken Tusk Trophy taken
							provider = { "o", 588950 },	-- Tusk Taker's Taken Tusk Trophy
							coord = { 25.7, 37.5, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Tusk Taker slain
							provider = { "n", 254253 },	-- Tusk Taker
							coord = { 25.8, 37.4, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(93096, {	-- Amani Honor
					sourceQuests = { 93095 },	-- Gnarldin Fury
					provider = { "n", 253997 },	-- Kel'venko
					coord = { 28.9, 33.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						i(264462),	-- Tuskcarver's Bone Hammer
						i(264460),	-- Tuskcarver's Fang Knife
						i(264463),	-- Tuskcarver's Hunt Blade
						i(264461),	-- Tuskcarver's Ritual Maul
						i(264464),	-- Tuskcarver's Sharpstaff
						i(264467),	-- Tuskcarver's Shield
						i(264466),	-- Tuskcarver's Trophy
						i(264465),	-- Tuskcarver's War Brand
						i(269980),	-- Tuskcarver's Warglaive
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.12, {	-- The Sound of Her Voice
				q(93178, {	-- A Quiet Walk Interrupted
					sourceQuests = { 86735 },	-- Paved in Ash	// I am sure this is a bug but this is currently accurate. -Exo
					provider = { "n", 254716 },	-- Nerunda
					coord = { 36.8, 25.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(3, {	-- 0/1 First Clue found
							provider = { "o", 616491 },	-- Child-Sized Broken Dagger
							coord = { 41.5, 31.5, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(4, {	-- 0/1 Second Clue found
							provider = { "o", 625577 },	-- Broken Picnic Basket
							coord = { 43.1, 32.5, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(5, {	-- 0/1 Third Clue found
							provider = { "o", 625642 },	-- Shattered Teapot
							coord = { 45.8, 33.9, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(93179, {	-- Child-like Devotion
					sourceQuests = { 93178 },	-- A Quiet Walk Interrupted
					provider = { "n", 254716 },	-- Nerunda
					coord = { 36.8, 25.1, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(93180, {	-- Shrine Preparations
					sourceQuests = { 93179 },	-- Child-like Devotion
					provider = { "n", 254719 },	-- Kanza
					coord = { 52.3, 32.2, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(3, {	-- 0/6 Stinger Hatchling slain
							provider = { "n", 257946 },	-- Stinger Hatchling
							coord = { 51.8, 29.8, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(4, {	-- 0/4 Stinger Matriarch slain
							provider = { "n", 257945 },	-- Stinger Matriarch
							coord = { 52.6, 30.4, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(5, {	-- 0/20 Thorncap
							providers = {
								{ "i", 265341 },	-- Thorncap
								{ "o", 619616 },	-- Thorncap
							},
							coords = {
								{ 51.3, 30.4, MAP.MIDNIGHT.ZULAMAN },
								{ 51.4, 30.6, MAP.MIDNIGHT.ZULAMAN },
								{ 51.8, 30.6, MAP.MIDNIGHT.ZULAMAN },
								{ 52.0, 30.6, MAP.MIDNIGHT.ZULAMAN },
								{ 52.7, 29.8, MAP.MIDNIGHT.ZULAMAN },
								{ 53.0, 30.6, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(93181, {	-- Temple and a Teapot
					sourceQuests = { 93180 },	-- Shrine Preparations
					provider = { "n", 258014 },	-- Kanza
					coord = { 51.4, 30.6, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Antique Tuskarr Teapot
							provider = { "i", 265401 },	-- Antique Tuskarr Teapot
						}),
						objective(3, {	-- 0/1 Teapot placed
							provider = { "o", 616629 },	-- Antique Tuskarr Teapot
							coord = { 52.3, 32.1, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(93182, {	-- Healing Homeward
					sourceQuests = { 93181 },	-- Temple and a Teapot
					provider = { "n", 258363 },	-- Kanza
					coord = { 52.3, 32.2, MAP.MIDNIGHT.ZULAMAN },
				}),
			}),
			header(HEADERS.AchCriteria, 61452.13, {	-- A Venomous History
				q(91406, {	-- Far from the Hinterlands
					sourceQuests = { 92084 },	-- Halazzi's Guile
					provider = { "n", 247014 },	-- Nija Torntusk
					coord = { 36.1, 24.8, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/3 Hinterlands evidence found
							providers = {
								{ "o", 555775 },	-- Wildhammer Trophy
								{ "o", 555777 },	-- Hinterlands Spear
								{ "o", 555776 },	-- Zun'watha Ritual Scroll
							},
							coords = {
								{ 38.1, 24.0, MAP.MIDNIGHT.ZULAMAN },
								{ 37.1, 26.1, MAP.MIDNIGHT.ZULAMAN },
								{ 37.2, 23.5, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(91407, {	-- The Eye of the Loa
					sourceQuests = { 91406 },	-- Far from the Hinterlands
					provider = { "n", 247014 },	-- Nija Torntusk
					coord = { 36.1, 24.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(91563, {	-- Halazzi's Hunt
					sourceQuests = { 91407 },	-- The Eye of the Loa
					provider = { "n", 247014 },	-- Nija Torntusk
					coord = { 36.1, 24.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(91403, {	-- Probable Paralytic
					sourceQuests = { 91407 },	-- The Eye of the Loa
					provider = { "n", 250068 },	-- Loa Speaker Tobui
					coord = { 32.2, 31.6, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/8 Venomous Horn
							provider = { "i", 246621 },	-- Venomous Horn
							coord = { 39.2, 29.4, MAP.MIDNIGHT.ZULAMAN },
							cr = 247011,	-- Horned Frog
						}),
					},
				}),
				q(91404, {	-- A Most Vile Venom
					sourceQuests = { 91563 },	-- Halazzi's Hunt
					provider = { "n", 250068 },	-- Loa Speaker Tobui
					coord = { 32.2, 31.6, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Venomhexxer Raxxis slain
							provider = { "n", 236561 },	-- Venomhexxer Raxxis <Vilebranch Tribe>
							coord = { 40.2, 35.6, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Ritual Fang
							providers = {
								{ "i", 246681 },	-- Ritual Fang
								{ "o", 584793 },	-- Ritual Supplies
							},
							coord = { 40.4, 36.0, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(91405, {	-- Validating the Venom
					sourceQuests = {
						91403,	-- Probable Paralytic
						91404,	-- A Most Vile Venom
					},
					provider = { "n", 250068 },	-- Loa Speaker Tobui
					coord = { 32.2, 31.6, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Speak to Chief Vun'zarah
							provider = { "n", 244591 },	-- Vun'zarah <Leader of the Witherbark>
							coord = { 38.4, 22.4, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Speak to Mixer Jamanga
							provider = { "n", 247201 },	-- Mixer Jamanga <Witherbark Tribe>
							coord = { 37.2, 23.4, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(3, {	-- 0/1 Send Daki to Mixer Jamanga
							provider = { "n", 253604 },	-- Daki <Witherbark Tribe>
							coord = { 36.2, 25.0, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(91408, {	-- Seeking Shadra
					sourceQuests = { 91405 },	-- Validating the Venom
					provider = { "n", 247014 },	-- Nija Torntusk
					coord = { 36.1, 24.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(91630, {	-- Stolen Sight
					sourceQuests = { 91408 },	-- Seeking Shadra
					provider = { "n", 247254 },	-- Mixer Jamanga
					coords = {
						{ 39.1, 22.3, MAP.MIDNIGHT.ZULAMAN },
						{ 59.6, 57.2, 2583 },	-- Wit'Kalar Crypt
					},
					groups = {
						objective(1, {	-- 0/1 Eye of Shadra
							provider = { "i", 246744 },	-- Eye of Shadra
							coord = { 38.9, 21.7, MAP.MIDNIGHT.ZULAMAN },
							cr = 247382,	-- Venomhexxer Iki <Vilebranch Tribe>
						}),
					},
				}),
				q(91409, {	-- Dreaming of Spiders
					sourceQuests = { 91630 },	-- Stolen Sight
					provider = { "n", 247254 },	-- Mixer Jamanga
					coords = {
						{ 39.1, 22.3, MAP.MIDNIGHT.ZULAMAN },
						{ 59.6, 57.2, 2583 },	-- Wit'Kalar Crypt
					},
					groups = {
						objective(1, {	-- 0/1 Fang of Shadra placed
							provider = { "o", 555818 },	-- Fang of Shadra
						}),
						objective(2, {	-- 0/1 Eye of Shadra placed
							provider = { "o", 555817 },	-- Eye of Shadra
						}),
					},
				}),
				q(91411, {	-- Maisara Caverns: Deep in Maisara
					sourceQuests = { 91409 },	-- Dreaming of Spiders
					provider = { "n", 247251 },	-- Nija Torntusk
					coords = {
						{ 38.8, 22.7, MAP.MIDNIGHT.ZULAMAN },
						{ 46.2, 71.9, 2583 },	-- Wit'Kalar Crypt
					},
					groups = {
						objective(1, {	-- 0/1 Shell of Shadra
							provider = { "i", 246586 },	-- Shell of Shadra
							cr = 248595,	-- Vordaza
						}),
					},
				}),
				q(91412, {	-- Return of the Venom Queen
					sourceQuests = { 91411 },	-- Maisara Caverns: Deep in Maisara
					provider = { "n", 247254 },	-- Mixer Jamanga
					coords = {
						{ 38.7, 22.7, MAP.MIDNIGHT.ZULAMAN },
						{ 43.0, 71.9, 2583 },	-- Wit'Kalar Crypt
					},
					groups = {
						objective(2, {	-- 0/1 Egg of Shadra hatched
							provider = { "o", 555816 },	-- Egg of Shadra
						}),
					},
				}),
				q(91410, {	-- Shared Loa
					sourceQuests = { 91412 },	-- Return of the Venom Queen
					provider = { "n", 247254 },	-- Mixer Jamanga
					coords = {
						{ 38.7, 22.7, MAP.MIDNIGHT.ZULAMAN },
						{ 43.0, 71.9, 2583 },	-- Wit'Kalar Crypt
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.14, {	-- Beyond the Walls
				-- This entire Quest "Chain" is convoluted... A bunch of disjointed quests.
				q(93047, {	-- Butchery Basics
					sourceQuests = { 86652 },	-- Left in the Shadows
					provider = { "n", 241072 },	-- Gijaniji
					coord = { 45.6, 69.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/10 Boar Carcass
							provider = { "i", 258890 },	-- Boar Carcass
							crs = {
								242165,	-- Tearful Boar
								242166,	-- Weeping Swine
							},
						}),
						objective(2, {	-- 0/1 Boar Carcass placed
							provider = { "n", 254134 },	-- Boar Carcass
							coord = { 45.4, 69.4, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(93048, {	-- Got No Rhythm
					sourceQuests = { 86652 },	-- Left in the Shadows
					provider = { "n", 254142 },	-- Iklani
					coord = { 46.8, 66.2, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(93049, {	-- Homework Support
					sourceQuests = { 86652 },	-- Left in the Shadows
					provider = { "n", 254144 },	-- An'jali
					coord = { 46.6, 68.0, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/15 Pristine Shade Lily
							providers = {
								{ "i", 258891 },	-- Pristine Shade Lily
								{ "o", 613438 },	-- Shade Lily Cluster
							},
							coords = {
								{ 42.1, 67.3, MAP.MIDNIGHT.ZULAMAN },
								{ 42.9, 69.8, MAP.MIDNIGHT.ZULAMAN },
								{ 43.9, 64.8, MAP.MIDNIGHT.ZULAMAN },
								{ 43.9, 71.1, MAP.MIDNIGHT.ZULAMAN },
								{ 44.3, 67.8, MAP.MIDNIGHT.ZULAMAN },
								{ 45.4, 65.8, MAP.MIDNIGHT.ZULAMAN },
								{ 46.6, 68.6, MAP.MIDNIGHT.ZULAMAN },
								{ 46.9, 66.0, MAP.MIDNIGHT.ZULAMAN },
								{ 46.9, 66.7, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
						objective(2, {	-- 0/8 Dragonhawk Fern Frond
							providers = {
								{ "i", 258892 },	-- Dragonhawk Fern Frond
								{ "o", 613439 },	-- Dragonhawk Fern
							},
							coords = {
								{ 43.4, 70.1, MAP.MIDNIGHT.ZULAMAN },
								{ 43.5, 67.5, MAP.MIDNIGHT.ZULAMAN },
								{ 43.6, 66.6, MAP.MIDNIGHT.ZULAMAN },
								{ 44.3, 66.0, MAP.MIDNIGHT.ZULAMAN },
								{ 44.5, 68.5, MAP.MIDNIGHT.ZULAMAN },
								{ 44.6, 69.5, MAP.MIDNIGHT.ZULAMAN },
								{ 44.6, 70.6, MAP.MIDNIGHT.ZULAMAN },
								{ 44.9, 65.4, MAP.MIDNIGHT.ZULAMAN },
								{ 45.0, 66.9, MAP.MIDNIGHT.ZULAMAN },
								{ 45.4, 67.8, MAP.MIDNIGHT.ZULAMAN },
								{ 45.6, 69.6, MAP.MIDNIGHT.ZULAMAN },
								{ 45.9, 68.7, MAP.MIDNIGHT.ZULAMAN },
								{ 46.2, 68.3, MAP.MIDNIGHT.ZULAMAN },
								{ 46.4, 65.9, MAP.MIDNIGHT.ZULAMAN },
								{ 46.5, 67.4, MAP.MIDNIGHT.ZULAMAN },
								{ 47.6, 67.3, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(93051, {	-- The Final Exam
					sourceQuests = { 86652 },	-- Left in the Shadows
					provider = { "n", 255406 },	-- Recruit Dar'rak
					coord = { 43.1, 67.1, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(2, {	-- 0/1 Recruit Dar'rak sparred
							provider = { "n", 254135 },	-- Recruit Dar'rak
						}),
					},
				}),
				q(93050, {	-- Altar History
					sourceQuests = { 91062 },	-- Broken Bridges
					provider = { "n", 254146 },	-- Rakan
					coord = { 43.5, 68.84, MAP.MIDNIGHT.ZULAMAN },
					qi = 267005,	-- Rakan's Totem (PQI!)
					groups = {
						objective(1, {	-- 0/1 Nalorakk Altar recharged
							provider = { "n", 257776 },	-- Altar of Nalorakk
						}),
						objective(2, {	-- 0/1 Jan'alai Altar recharged
							provider = { "n", 257779 },	-- Altar of Jan'alai
						}),
						objective(3, {	-- 0/1 Halazzi Altar recharged
							provider = { "n", 257780 },	-- Altar of Halazzi
						}),
						objective(4, {	-- 0/1 Akil'zon Altar recharged
							provider = { "n", 257781 },	-- Altar of Akil'zon
						}),
						objective(5, {	-- 0/1 Rakan slain
							provider = { "n", 257797 },	-- Rakan <Student of Kinduru>
							coord = { 43.4, 68.8, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(6, {	-- 0/1 Rul'ari slain
							provider = { "n", 256319 },	-- Rul'ari <Student of Kinduru>
							coord = { 43.0, 68.0, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(7, {	-- 0/1 Amala slain
							provider = { "n", 256318 },	-- Amala <Student of Kinduru>
							coord = { 44.0, 69.2, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(8, {	-- 0/1 Kaziil slain
							provider = { "n", 256320 },	-- Kaziil <Student of Kinduru>
							coord = { 43.0, 68.4, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.15, {	-- Something Vile This Way Comes
				q(91833, {	-- Dirty Deeps
					sourceQuests = { 86664 },	-- Seer or Sear
					qg = 244591,	-- Vun'zarah
					coord = { 38.6, 22.4, MAP.MIDNIGHT.ZULAMAN },
					qi = 248814,	-- Witherbark Supplies (PQI!)
				}),
				q(91835, {	-- Send Dem Home
					sourceQuests = { 91833 },	-- Dirty Deeps
					qg = 248838,	-- Dak'zor
					coord = { 44.9, 36.5, MAP.MIDNIGHT.ZULAMAN },
					qi = 248745,	-- Hex Breaker (PQI!)
					groups = {
						objective(1, {	-- 0/8 Witherbark Prisoner freed
							provider = { "n", 248785 },	-- Witherbark Prisoner
							coord = { 46.0, 39.2, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(91836, {	-- Respect de Totem
					sourceQuests = { 91835 },	-- Send Dem Home
					qg = 248838,	-- Dak'zor
					coord = { 44.9, 36.6, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/40 Totem Remnant
							provider = { "i", 254430 },	-- Totem Remnant
							crs = {
								248756,	-- Hex Guardian
								248768,	-- Vilebranch Souleater
								248771,	-- Vile Tormentor
								248773,	-- Vile Boneguard
								248774,	-- Vile Boneservant
								248775,	-- Wild Guardian
								248782,	-- Vile Boneservant
								248803,	-- Vile Pathcarver
							},
						}),
					},
				}),
				q(91838, {	-- De Vile Diminished
					sourceQuests = { 91836 },	-- Respect de Totem
					qg = 248787,	-- Tan'zin
					coord = { 44.9, 36.5, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/5 Vile Orb destroyed
							provider = { "n", 248852 },	-- Vile Orb
						}),
					},
				}),
				q(91840, {	-- One Will Not Rise
					sourceQuests = { 91838 },	-- De Vile Diminished
					qg = 249106,	-- Witherbark Scout (Dak'zor) (mobileNPC)
					coord = { 47.1, 41.2, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Knife Priestess Hezzia's Head
							provider = { "i", 250190 },	-- Knife Priestess Hezzia's Head
							coord = { 48.4, 43.0, MAP.MIDNIGHT.ZULAMAN },
							cr = 248796,	-- Knife Priestess Hezzia
						}),
						objective(2, {	-- 0/1 Altered Totem
							provider = { "i", 254778 },	-- Altered Totem
						}),
					},
				}),
				q(91839, {	-- Sacrifice Denied
					sourceQuests = { 91840 },	-- One Will Not Rise
					qg = 248838,	-- Dak'zor
					coord = { 38.5, 22.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Check on Bin'zin
							provider = { "n", 253326 },	-- Bin'zin
							coord = { 37.2, 25.0, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(264665),	-- Defiant Loa Platebody
						i(264664),	-- Hexbreaker Chain Hauberk
						i(264662),	-- Robe of the Knife Priestess
						i(264663),	-- Spiritdrain Vest of the Witherbark
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.16, {	-- River-Walkers of the Prowl
				q(93257, {	-- Revantusk at Risk
					sourceQuests = { 86652 },	-- Left in the Shadows
					provider = { "n", 254488 },	-- Jak'zari
					coord = { 45.9, 70.8, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(93258, {	-- Crab Clues
					sourceQuests = { 93257 },	-- Revantusk at Risk
					provider = { "n", 254491 },	-- Kahanea
					coord = { 40.2, 79.2, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(3, {	-- 0/1 Empty Basket investigated
							provider = { "o", 612363 },	-- Empty Basket
							coord = { 38.4, 79.4, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(93260, {	-- Caging Crawlers
					sourceQuests = { 93258 },	-- Crab Clues
					provider = { "n", 254491 },	-- Kahanea
					coord = { 40.2, 79.2, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/6 Void Artifact Shard
							providers = {
								{ "i", 264166 },	-- Void Artifact Shard
								{ "o", 614503 },	-- Crab Trap
							},
							coords = {
								{ 32.3, 84.2, MAP.MIDNIGHT.ZULAMAN },
								{ 33.3, 81.1, MAP.MIDNIGHT.ZULAMAN },
								{ 33.7, 83.3, MAP.MIDNIGHT.ZULAMAN },
								{ 34.8, 82.2, MAP.MIDNIGHT.ZULAMAN },
								{ 35.6, 81.7, MAP.MIDNIGHT.ZULAMAN },
								{ 36.3, 81.2, MAP.MIDNIGHT.ZULAMAN },
								{ 37.5, 81.2, MAP.MIDNIGHT.ZULAMAN },
							},
						}),
					},
				}),
				q(93259, {	-- Clobbering Crawlers
					sourceQuests = { 93258 },	-- Crab Clues
					provider = { "n", 254491 },	-- Kahanea
					coord = { 40.2, 79.2, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/10 Mouthwatering Crab Meat
							provider = { "i", 259471 },	-- Mouthwatering Crab Meat
							crs = {
								248460,	-- Juvenile Crawler
								254969,	-- Prowl Crawler
							},
						}),
					},
				}),
				q(93261, {	-- A Crab of Unusual Size
					sourceQuests = {
						93259,	-- Clobbering Crawlers
						93260,	-- Caging Crawlers
					},
					provider = { "n", 254491 },	-- Kahanea
					coord = { 32.2, 83.8, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Mania-Crab slain
							provider = { "n", 254805 },	-- Mania-Crab <A Crab of Unusual Size>
							coord = { 33.4, 85.8, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Chipped Twilight's Blade Artifact
							provider = { "i", 260410 },	-- Chipped Twilight's Blade Artifact
							coord = { 33.4, 85.8, MAP.MIDNIGHT.ZULAMAN },
							cr = 254805,	-- Mania-Crab <A Crab of Unusual Size>
						}),
						i(263280),	-- Tidewrought Coif
						i(263281),	-- Tidewrought Greathelm
						i(263279),	-- Tidewrought Mask
						i(263278),	-- Tidewrought Veil
					},
				}),
			}),
			header(HEADERS.AchCriteria, 61452.17, {	-- Bloodstains
				------ Stay awhile and listen ------
				--hqt(??, {	-- Stay awhile and listen: Lady Liadrin
				--	name = "Stay awhile and listen: Lady Liadrin",
				--	description = "Dialogue is available before accepting 'Personal History' (93440).",
				--	sourceQuests = { 91062 },	-- Broken Bridges
				--	provider = { "n", 258727 },	-- Lady Liadrin
				--	coord = { 45.7, 65.4, MAP.MIDNIGHT.ZULAMAN },
				--}),
				--
				q(93440, {	-- Personal History
					sourceQuests = { 91062 },	-- Broken Bridges
					provider = { "n", 249653 },	-- Zul'jarra
					coord = { 45.8, 65.5, MAP.MIDNIGHT.ZULAMAN },
				}),
				q(93432, {	-- Swords to Plowshares
					sourceQuests = { 93440 },	-- Personal History
					provider = { "n", 254783 },	-- Torundo the Grizzled
					coord = { 46.1, 47.5, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(1, {	-- 0/20 Raider Ash Remains
							provider = { "i", 259204 },	-- Raider Ash Remains
							crs = {
								254534,	-- Raiding Warrior
								254731,	-- Raiding Rogue
								254734,	-- Raiding Caster
								254851,	-- Harrison Jones
								255251,	-- Budd Nedreck
								255254,	-- Prigmon
								255255,	-- Zungam
								255881,	-- Raiding Warrior
								255882,	-- Raiding Rogue
								255883,	-- Raiding Caster
							},
						}),
					},
				}),
				q(93433, {	-- Shrine, Sealed, Delivered
					sourceQuests = { 93440 },	-- Personal History
					provider = { "n", 254827 },	-- Elder Doru
					coord = { 46.2, 47.5, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
				}),
				q(93435, {	-- Four Instigators
					sourceQuests = {
						93433,	-- Shrine, Sealed, Delivered
						93432,	-- Swords to Plowshares
					},
					provider = { "n", 254783 },	-- Torundo the Grizzled
					coord = { 45.4, 44.7, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(1, {	-- 0/1 Prigmon slain
							provider = { "n", 255254 },	-- Prigmon
							coord = { 34.6, 80.4, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						objective(2, {	-- 0/1 Zungam slain
							provider = { "n", 255255 },	-- Zungam
							coord = { 43.8, 31.6, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						objective(3, {	-- 0/1 Budd Nedreck slain
							provider = { "n", 255251 },	-- Budd Nedreck
							coord = { 10.4, 27.8, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						objective(4, {	-- 0/1 Harrison Jones slain
							provider = { "n", 254851 },	-- Harrison Jones
							coord = { 8.6, 40.6, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
					},
				}),
				q(93436, {	-- Hex the Innocent, Disrupt the Guilty
					sourceQuests = {
						93433,	-- Shrine, Sealed, Delivered
						93432,	-- Swords to Plowshares
					},
					provider = { "n", 254827 },	-- Elder Doru
					coord = { 45.2, 44.9, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					qi = 259967,	-- Amani Hex Stave (QI!)
				}),
				q(93437, {	-- In Their Own Blood
					sourceQuests = {
						93435,	-- Four Instigators
						93436,	-- Hex the Innocent, Disrupt the Guilty
					},
					provider = { "n", 254783 },	-- Torundo the Grizzled
					coord = { 45.9, 47.4, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					groups = {
						objective(2, {	-- 0/25 Slay Echoes
							providers = {
								{ "n", 254534 },	-- Raiding Warrior
								{ "n", 254734 },	-- Raiding Caster
								{ "n", 255881 },	-- Raiding Warrior
								{ "n", 255883 },	-- Raiding Caster
								{ "n", 254731 },	-- Raiding Rogue
								{ "n", 255882 },	-- Raiding Rogue
							},
						}),
						objective(4, {	-- 0/1 Raid Leader slain
							provider = { "n", 254902 },	-- Raid Leader
							coord = { 63.8, 47.2, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
						}),
						iensemble(264184, {	-- Arsenal: Heirlooms of Atal'Aman (COSMETIC!)
							i(265072),	-- Amani Fangstitch Quiver (COSMETIC!)
						}),
					},
				}),
			}),
		}),
		-- #if AFTER 12.1.0
		-- Exo Note: Blizzard created a new achievement rather than updating the existing one for 12.1.0
		header(HEADERS.Achievement, 62297, {	-- The Curse of Ula'tek
			timeline = { ADDED_12_1_0 },
		-- #else
		header(HEADERS.Achievement, 62413, {	-- The Curse of Ula'tek
			timeline = { ADDED_12_0_7 },
		-- #endif
			groups = {
				-- Exo Note: AchCriteria, 62297.01, 'Legacy of the Amani' (First Chapter of 'The Coiled Isle' campaign) happens in Zul'Aman (almost) in its entirety and was made available (timegated) 3 weeks after the launch of 12.0.7
				-- Everything else related to 'The Coiled Isle' is 12.1.0. A personal decision has been made to separate the first chapter from everything else and place it in Zul'Aman.
				-- #if AFTER 12.1.0
				header(HEADERS.AchCriteria, 62297.01, {	-- Legacy of the Amani
				-- #else
				header(HEADERS.AchCriteria, 62413.01, {	-- Legacy of the Amani
				-- #endif
					q(92897, {	-- The Preparations Are Complete
						description = YOU_CAN_GET_THIS_BREADCRUMB_QUEST_FROM_YOUR_DESCRIPTION,
						--sourceQuest = 90867,	-- From Darkness, Light (Exo Note: This should be correct as the story picks up after the main campaign)
						isBreadcrumb = true,
					}),
					q(92895, {	-- Hagar's Invitation
						sourceQuest = 92897,	-- The Preparations Are Complete
						qg = 253640,	-- Orweyna
						coord = { 45.4, 70.1, MAP.MIDNIGHT.SILVERMOON_CITY },
					}),
					q(92899, {	-- History Lesson
						sourceQuest = 92895,	-- Hagar's Invitation
						qg = 253654,	-- Orweyna
						coord = { 43.9, 53.2, 2576 },	-- The Den
						groups = { i(246731) },	-- Dusk Grimlynx (MOUNT!)
					}),
					q(92900, {	-- A Favor for Kinduru
						sourceQuest = 92899,	-- History Lesson
						qg = 253651,	-- Loa Speaker Kinduru
						coord = { 43.5, 51.1, 2576 },	-- The Den
					}),
					------ Stay awhile and listen ------
					--hqt(XXXXX, {	-- Stay awhile and listen: The Elves
					--	name = "Stay awhile and listen: The Elves",
					--	description = "Dialogue becomes available after accepting 'A Favor for Kinduru' (92900).",
					--	sourceQuest = 92899,	-- History Lesson
					--	qg = 253656,	-- Lady Liadrin
					--	coord = { 44.6, 47.7, 2576 },	-- The Den
					--}),
					--hqt(XXXXX, {	-- Stay awhile and listen: The Trolls
					--	name = "Stay awhile and listen: The Trolls",
					--	description = "Dialogue becomes available after accepting 'A Favor for Kinduru' (92900).",
					--	sourceQuest = 92899,	-- History Lesson
					--	qg = 253661,	-- Rokhan
					--	coord = { 49.5, 41.7, 2576 },	-- The Den
					--}),
					--
					q(92901, {	-- Revisionist History
						sourceQuest = 92900,	-- A Favor for Kinduru
						qg = 253675,	-- Orweyna
						coord = { 38.7, 46.8, MAP.MIDNIGHT.HARANDAR },
						groups = {
							objective(2, {	-- 0/100% Assist the Amani
								providers = {
									{ "n", 253770 },	-- Destroyer of the Amani
									{ "n", 253769 },	-- Enemy of the Amani
								},
								coords = {
									{ 35.2, 44.2, MAP.MIDNIGHT.HARANDAR },
									{ 35.4, 43.6, MAP.MIDNIGHT.HARANDAR },
								},
							}),
						},
					}),
					q(92904, {	-- Return to Zul'Aman
						sourceQuest = 92901,	-- Revisionist History
						qg = 255660,	-- Zul'jan
						coord = { 34.9, 44.0, MAP.MIDNIGHT.HARANDAR },
					}),
					q(92907, {	-- Amani Answers
						sourceQuest = 92904,	-- Return to Zul'Aman
						qg = 253788,	-- Zul'jan
						coord = { 16.4, 20.4, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					}),
					q(92955, {	-- The Tablets of Numazon
						sourceQuest = 92907,	-- Amani Answers
						qg = 256363,	-- Zul'jan
						coord = { 16.9, 20.7, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					}),
					q(92957, {	-- There's the Rub
						sourceQuest = 92955,	-- The Tablets of Numazon
						qg = 253834,	-- Zul'jan
						coord = { 39.0, 38.8, MAP.MIDNIGHT.ZULAMAN },
						groups = {
							objective(1, {	-- 0/6 Amani Tablet Rubbing
								providers = {
									{ "i", 262654 },	-- Amani Tablet Rubbing
									{ "o", 616804 },	-- Ancient Amani Tablet
								},
								coords = {
									{ 36.7, 37.0, MAP.MIDNIGHT.ZULAMAN },
									{ 36.9, 37.9, MAP.MIDNIGHT.ZULAMAN },
									{ 37.3, 36.9, MAP.MIDNIGHT.ZULAMAN },
									{ 37.7, 36.7, MAP.MIDNIGHT.ZULAMAN },
									{ 37.7, 38.7, MAP.MIDNIGHT.ZULAMAN },
									{ 37.8, 38.0, MAP.MIDNIGHT.ZULAMAN },
									{ 38.0, 35.9, MAP.MIDNIGHT.ZULAMAN },
									{ 38.0, 36.9, MAP.MIDNIGHT.ZULAMAN },
									{ 38.2, 38.0, MAP.MIDNIGHT.ZULAMAN },
									{ 38.5, 38.3, MAP.MIDNIGHT.ZULAMAN },
									{ 38.6, 36.7, MAP.MIDNIGHT.ZULAMAN },
								},
							}),
						},
					}),
					q(92958, {	-- Brain Drain
						sourceQuest = 92955,	-- The Tablets of Numazon
						qg = 253833,	-- Befuddled Amani Mask
						coord = { 39.0, 38.9, MAP.MIDNIGHT.ZULAMAN },
						groups = {
							objective(1, {	-- 0/6 Vilebranch Hex Fetish
								provider = { "i", 262659 },	-- Vilebranch Hex Fetish
								crs = {
									236184,	-- Vilebranch Siphoner
									236185,	-- Vilebranch Hexwarder
								},
							}),
						},
					}),
					q(92952, {	-- Mission to Maisara
						sourceQuests = {
							92957,	-- There's the Rub
							92958,	-- Brain Drain
						},
						qg = 253833,	-- Befuddled Amani Mask
						coord = { 39.0, 38.9, MAP.MIDNIGHT.ZULAMAN },
					}),
					------ Stay awhile and listen ------
					--hqt(XXXXX, {	-- Stay awhile and listen: Zul'jan
					--	name = "Stay awhile and listen: Zul'jan",
					--	description = "Dialogue becomes available after accepting 'Mission to Maisara' (92952).",
					--	sourceQuests = {
					--		92957,	-- There's the Rub
					--		92958,	-- Brain Drain
					--	},
					--	qg = 253834,	-- Zul'jan
					--	coord = { 39.0, 38.8, MAP.MIDNIGHT.ZULAMAN },
					--}),
					--
					q(92953, {	-- Memories of Malacrass
						sourceQuest = 92952,	-- Mission to Maisara
						qgs = {
							253805,	-- Enchanted Amani Mask
							259125,	-- Enchanted Amani Mask (mobileNPC)
						},
						coord = { 44.5, 36.7, MAP.MIDNIGHT.ZULAMAN },
					}),
					q(92951, {	-- Digging Deeper
						sourceQuest = 92952,	-- Mission to Maisara
						qg = 253806,	-- Zul'jan
						coord = { 44.5, 36.6, MAP.MIDNIGHT.ZULAMAN },
						groups = {
							objective(1, {	-- 0/8 Vilebranch Scroll
								providers = {
									{ "i", 262752 },	-- Vilebranch Scroll
									{ "o", 617077 },	-- Vilebranch Scroll
								},
							}),
						},
					}),
					q(92954, {	-- Maisara Caverns: Master of Souls
						sourceQuests = {
							92953,	-- Memories of Malacrass
							92951,	-- Digging Deeper
						},
						qg = 253806,	-- Zul'jan
						coord = { 44.5, 36.6, MAP.MIDNIGHT.ZULAMAN },
						groups = {
							objective(3, {	-- 0/1 Malacrass's Notes
								provider = { "i", 262791 },	-- Malacrass's Notes
								cr = 248595,	-- Vordaza
							}),
							objective(4, {	-- 0/1 Rak'tul slain
								provider = { "n", 248605 },	-- Rak'tul <Vessel of Souls>
							}),
						},
					}),
					------ Stay awhile and listen ------
					--hqt(XXXXX, {	-- Stay awhile and listen: Loa Speaker Kinduru
					--	name = "Stay awhile and listen: Loa Speaker Kinduru",
					--	description = "Dialogue becomes available after accepting 'Maisara Caverns: Master of Souls' (92954).",
					--	sourceQuests = {
					--		92953,	-- Memories of Malacrass
					--		92951,	-- Digging Deeper
					--	},
					--	qg = 253804,	-- Loa Speaker Kinduru
					--	coord = { 44.5, 36.7, MAP.MIDNIGHT.ZULAMAN },
					--}),
					--
					q(93010, {	-- The Serpent Shrine
						sourceQuest = 92954,	-- Maisara Caverns: Master of Souls
						qg = 253806,	-- Zul'jan
						coord = { 44.5, 36.6, MAP.MIDNIGHT.ZULAMAN },
					}),
					q(93011, {	-- Legacy of the Amani
						sourceQuest = 93010,	-- The Serpent Shrine
						qg = 253840,	-- Zul'jan
						coord = { 67.8, 47.3, MAP.MIDNIGHT.ATAL_AMAN_OUTDOOR },
					}),
					q(93012, {	-- Dead End
						sourceQuest = 93011,	-- Legacy of the Amani
						qg = 259778,	-- Orweyna
						coord = { 44.4, 66.7, MAP.MIDNIGHT.ZULAMAN },
						groups = { i(268557) },	-- Akiki (PET!)
					}),
					------ Stay awhile and listen ------
					hqt(92898, {	-- Stay awhile and listen: Zul'jara
						name = "Stay awhile and listen: Zul'jara",
						description = DIALOGUE_BECOMES_AVAILABLE_AFTER_COMPLETING_DEAD_END_DESCRIPTION,
						sourceQuest = 93012,	-- Dead End
						qg = 253848,	-- Zul'jarra
						coord = { 43.8, 68.4, MAP.MIDNIGHT.ZULAMAN },
					}),
					--
				-- These preprocessors are here so that VSC does not complain about uneven braces
				-- #if AFTER 12.1.0
				}),
				-- #else
				}),
				-- #endif
			},
		-- These preprocessors are here so that VSC does not complain about uneven braces
		-- #if AFTER 12.1.0
		}),
		-- #else
		}),
		-- #endif
		n(A_FIERY_BLAST_FROM_THE_PAST, {
			timeline = { ADDED_12_0_7 },
			groups = {
				q(94868, {	-- It Takes Two
					qg = 245512,	-- Loa Speaker Brek
					coord = { 55.1, 18.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(5, {	-- 0/1 Shaja's Cleansing Vial
							provider = { "i", 273844 },	-- Shaja's Cleansing Vial
						}),
					},
				}),
				q(94869, {	-- Hungry Hungry Hatchlings
					qg = 245512,	-- Loa Speaker Brek
					coord = { 55.1, 18.3, MAP.MIDNIGHT.ZULAMAN },
					qi = 269612,	-- Pungent Crab Tomalley (QI!)
				}),
				q(94870, {	-- Eggstra Protection Never Hurts
					sourceQuests = {
						94868,	-- It Takes Two
						94869,	-- Hungry Hungry Hatchlings
					},
					qg = 245512,	-- Loa Speaker Brek
					coord = { 55.1, 18.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/3 Feather of Jan'alai
							providers = {
								{ "i", 269666 },	-- Feather of Jan'alai
								{ "o", 639875 },	-- Feather of Jan'alai
							},
						}),
					},
				}),
				q(94882, {	-- Perfect Timing
					sourceQuest = 94870,	-- Eggstra Protection Never Hurts
					qg = 245512,	-- Loa Speaker Brek
					coord = { 55.1, 18.3, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Accept Shaja's Protection Blessing
							provider = { "n", 264710 },	-- Shaja
							coord = { 55.0, 18.4, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Listen to Loa Speaker Brek's instructions
							provider = { "n", 264718 },	-- Loa Speaker Brek <Devout of Jan'alai>
							coord = { 55.0, 18.2, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(4, {	-- 0/1 Wait for Shaja to get in position
							provider = { "n", 267982 },	-- Shaja
							coord = { 55.0, 18.2, MAP.MIDNIGHT.ZULAMAN },
						}),
					},
				}),
				q(94883, {	-- Like Dragonhawks to a Flame
					sourceQuest = 94882,	-- Perfect Timing
					qg = 264710,	-- Shaja
					coord = { 55.1, 18.4, MAP.MIDNIGHT.ZULAMAN },
					groups = {
						objective(1, {	-- 0/1 Check on a hatchling
							provider = { "n", 264507 },	-- Happy Hatchling
							coord = { 55.2, 20.2, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(2, {	-- 0/1 Check on a second hatchling
							provider = { "n", 265000 },	-- Enthralled Hatchling
							coord = { 54.8, 21.4, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(4, {	-- 0/1 Speak to Shaja
							provider = { "n", 265019 },	-- Shaja
							coord = { 54.4, 22.0, MAP.MIDNIGHT.ZULAMAN },
						}),
						objective(5, {	-- 0/1 Cinderscale Patriarch slain
							provider = { "n", 258656 },	-- Cinderscale Patriarch
							coord = { 55.1, 22.3, MAP.MIDNIGHT.ZULAMAN },
						}),
						i(271185),	-- Emberlyn (PET!)
					},
				}),
			},
		}),
		-- Altar of Blessings
		q(93792, {	-- Blessings of the Loa
			-- Exo Note: Quest completion is a criterion for ach:62270 (Altar of Blessings: One for Altar)
			sourceQuests = { 91062 },	-- Broken Bridges
			provider = { "n", 256510 },	-- Du'gal
			coord = { 43.1, 69.2, MAP.MIDNIGHT.ZULAMAN },
		}),
		--
		q(94839, {	-- Blessings of Peril
			qs = 263938,	-- Idol of Peril (QS!)
		}),
		q(94910, {	-- Blessings of Growth
			qs = 266440,	-- Idol of Growth (QS!)
		}),
	}),
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(MAP.MIDNIGHT.QUELTHALAS, {
		m(MAP.MIDNIGHT.ZULAMAN, {
			n(QUESTS, {
				--During questing
				--q(89196),	-- Zone Choice Made (spellID 1254861), after accepting questID 86708 (The Gates of Zul'Aman) // seems like also fired on any quest that are sourced from Scouting Map and then it unflagging itself at somepoint during chain?
				--Love Triangle (questID 89233), as of 63728 you can have both flagged - pick up one, cancel quest and pick another one.
				q(91965),	-- if Zak'kash was chosen
				q(91964),	-- if Kagara was chosen
			}),
		}),
	}),
}));
