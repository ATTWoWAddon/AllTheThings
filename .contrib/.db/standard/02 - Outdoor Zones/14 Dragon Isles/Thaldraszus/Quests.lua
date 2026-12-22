---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

maproot(DRAGON_ISLES, THALDRASZUS, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(QUESTS, {
			header(HEADERS.Achievement, 16363, {	-- Just Don't Ask Me to Spell It
				------ Chapter 1 ------
				q(66244, {	-- To Valdrakken
					sourceQuests = { 66015 },	-- The Blue Dragon Oathstone
					provider = { "n", 190000 },	-- Kalecgos
					coord = { 39.5, 63.1, THE_AZURE_SPAN },
					groups = {
						objective(2, {	-- 0/1 Access teleporter to Seat of the Aspects
							provider = { "o", 378263 },	-- Teleport to Seat of the Aspects
							coord = { 61.3, 33.4, VALDRAKKEN },
						}),
					},
				}),
				q(66159, {	-- A Message Most Dire
					sourceQuests = {
						66244,	-- To Valdrakken
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 187678 },	-- Alexstrasza the Life-Binder
					coord = { 58.5, 35.7, VALDRAKKEN },
				}),
				q(66166, {	-- Eyes and Ears
					sourceQuests = { 66159 },	-- A Message Most Dire
					provider = { "n", 189842 },	-- Captain Drine
					coord = { 59.3, 34.8, VALDRAKKEN },
					groups = {
						i(195203),	-- Eavesdropper's Cap
						i(195204),	-- Eavesdropper's Coif
						i(195202),	-- Eavesdropper's Cowl
						i(195205),	-- Eavesdropper's Helm
					},
				}),
				q(66163, {	-- Nowhere to Hide
					sourceQuests = { 66159 },	-- A Message Most Dire
					provider = { "n", 189842 },	-- Captain Drine
					coord = { 59.3, 34.8, VALDRAKKEN },
					groups = {
						objective(2, {	-- 0/6 Primalist Infiltrator slain
							providers = {
								{ "n", 189930 },	-- Primalist Infiltrator
								{ "n", 191773 },	-- Primalist Infiltrator
								{ "n", 191841 },	-- Primalist Infiltrator
								{ "n", 191844 },	-- Primalist Infiltrator
							},
							coord = { 36.4, 64.0, VALDRAKKEN },
						}),
						i(198859),	-- Revealing Dragon's Eye
					},
				}),
				q(66167, {	-- Southern Exposure
					sourceQuests = {
						66163,	-- Nowhere to Hide
						66166,	-- Eyes and Ears
					},
					provider = { "n", 189842 },	-- Captain Drine
					coord = { 54.7, 47.3, VALDRAKKEN },
				}),
				q(66169, {	-- Vengeance, Served Hot
					sourceQuests = { 66167 },	-- Southern Exposure
					provider = { "n", 190180 },	-- Guardian Velomir
					coord = { 35.8, 82.6, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/12 Magmasworn Primalists slain
							providers = {
								{ "n", 187218 },	-- Magmaclaw Raider
								{ "n", 190212 },	-- Magmasworn Lavablade
								{ "n", 193414 },	-- Magmasworn Flameweaver
							},
							coords = {
								{ 35.8, 84.2, THALDRASZUS },
								{ 36.4, 85.4, THALDRASZUS },
								{ 39.0, 84.0, THALDRASZUS },
							},
						}),
						i(197110),	-- Highland Drake: Plated Head (MM!)
					},
				}),
				q(66246, {	-- The Fog of Battle
					sourceQuests = { 66167 },	-- Southern Exposure
					provider = { "n", 190180 },	-- Guardian Velomir
					coord = { 35.8, 82.6, THALDRASZUS },
				}),
				q(66245, {	-- Remember the Fallen
					sourceQuests = {
						66169,	-- Vengeance, Served Hot
						66246,	-- The Fog of Battle
					},
					provider = { "n", 190180 },	-- Guardian Velomir
					coord = { 37.6, 83.1, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/8 South Hold Garrison Signet
							provider = { "i", 191269 },	-- South Hold Garrison Signet
						}),
						objective(2, {	-- 0/8 South Hold Guardian slain
							provider = { "n", 187516 },	-- South Hold Guardian
							coord = { 38.4, 82.8, THALDRASZUS },
						}),
					},
				}),
				q(66247, {	-- Slightly Used Weapons
					sourceQuests = {
						66169,	-- Vengeance, Served Hot
						66246,	-- The Fog of Battle
					},
					provider = { "n", 190458 },	-- Dead Magmasworn Rockcleaver
					coord = { 37.9, 83.3, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/6 Magmasworn Spear
							provider = { "i", 192759 },	-- Magmasworn Spear
							coord = { 39.0, 83.8, THALDRASZUS },
							cr = 190420,	-- Magmasworn Rockcleaver
						}),
						i(195219),	-- Magmasworn Spearhead
					},
				}),
				q(66248, {	-- Tying Things Together
					sourceQuests = {
						66169,	-- Vengeance, Served Hot
						66246,	-- The Fog of Battle
					},
					provider = { "o", 377114 },	-- Coil of Heavy Rope
					coord = { 38.6, 83.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/5 Coil of Heavy Rope
							providers = {
								{ "i", 192758 },	-- Coil of Heavy Rope
								{ "o", 377115 },	-- Coil of Heavy Rope
							},
							coords = {
								{ 38.7, 82.2, THALDRASZUS },
								{ 38.9, 85.9, THALDRASZUS },
								{ 39.1, 84.0, THALDRASZUS },
							},
						}),
					},
				}),
				q(66249, {	-- Clear the Sky
					sourceQuests = {
						66245,	-- Remember the Fallen
						66247,	-- Slightly Used Weapons
						66248,	-- Tying Things Together
					},
					provider = { "n", 190180 },	-- Guardian Velomir
					coord = { 37.6, 83.1, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Siege Scorpion controlled
							provider = { "n", 194416 },	-- Siege Scorpion
						}),
						objective(2, {	-- 0/100% Magmasworn slain
							providers = {
								{ "n", 190114 },	-- Magmasworn Trueborn
								{ "n", 194543 },	-- Magmasworn Trueborn
								{ "n", 198292 },	-- Magmasworn Trueborn
							},
							coord = { 36.4, 85.6, THALDRASZUS },
						}),
						i(197126),	-- Highland Drake: Hooked Horns (MM!)
					},
				}),
				q(66250, {	-- Where's The Chief?
					sourceQuests = { 66249 },	-- Clear the Sky
					provider = { "n", 190558 },	-- Guardian Velomir
					coord = { 40.6, 85.5, THALDRASZUS },
				}),
				q(66251, {	-- Fire Fighter
					sourceQuests = { 66250 },	-- Where's The Chief?
					provider = { "n", 190562 },	-- Guardian Velomir
					coord = { 40.2, 85.1, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Magmatalon slain
							provider = { "n", 189538 },	-- Magmatalon
							coord = { 40.2, 86.6, THALDRASZUS },
						}),
						i(195224),	-- Magmatalon Bracers
						i(195221),	-- Magmatalon Wraps
						i(195223),	-- Magmatalon Wrist Scales
						i(195222),	-- Magmatalon Wristguards
					},
				}),
				q(66252, {	-- Reporting In
					sourceQuests = { 66251 },	-- Fire Fighter
					provider = { "n", 190562 },	-- Guardian Velomir
					coord = { 40.2, 85.1, THALDRASZUS },
				}),
				------ Chapter 2 ------
				q(66320, {	-- The Flow of Time
					sourceQuests = { 66252 },	-- Reporting In
					provider = { "n", 187669 },	-- Nozdormu
					coord = { 60.9, 39.0, VALDRAKKEN },
					groups = {
						objective(1, {	-- 0/1 Speak with Chromie
							provider = { "n", 187100 },	-- Chromie
							coord = { 57.4, 78.8, THALDRASZUS },
						}),
					},
				}),
				q(66080, {	-- Temporal Difficulties
					sourceQuests = { 66320 },	-- The Flow of Time
					provider = { "n", 187877 },	-- Andantenormu
					coord = { 57.5, 78.8, THALDRASZUS },
				}),
				q(70136, {	-- Haven't Got Time For the Pain
					sourceQuests = { 66080 },	-- Temporal Difficulties
					provider = { "n", 187098 },	-- Siaszerathel
					coord = { 55.0, 75.6, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Timewalker Staff
							providers = {
								{ "i", 198410 },	-- Timewalker Staff
								{ "o", 379156 },	-- Timewalker Staff
							},
							coord = { 52.7, 76.8, THALDRASZUS },
						}),
						objective(2, {	-- 0/1 Timewalker Notes
							providers = {
								{ "i", 198408 },	-- Timewalker Notes
								{ "o", 379150 },	-- Timewalker Notes
							},
							coord = { 53.2, 77.4, THALDRASZUS },
						}),
						objective(3, {	-- 0/1 Crazed Alpha slain
							provider = { "n", 194224 },	-- Crazed Alpha
							coord = { 52.8, 76.8, THALDRASZUS },
						}),
					},
				}),
				q(66082, {	-- Time in a Bottle
					sourceQuests = { 70136 },	-- Haven't Got Time For the Pain
					provider = { "n", 187098 },	-- Siaszerathel
					coord = { 55.0, 75.6, THALDRASZUS },
				}),
				q(66081, {	-- Time is Running Out
					sourceQuests = { 70136 },	-- Haven't Got Time For the Pain
					provider = { "n", 187098 },	-- Siaszerathel
					coord = { 55.0, 75.6, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/8 Temporal Collector
							providers = {
								{ "i", 192602 },	-- Temporal Collector
								{ "o", 377081 },	-- Temporal Collector
							},
							coords = {
								{ 54.2, 76.6, THALDRASZUS },
								{ 54.3, 77.9, THALDRASZUS },
								{ 55.6, 76.8, THALDRASZUS },
								{ 55.6, 79.0, THALDRASZUS },
							},
						}),
						i(195207),	-- Junior Timewarder Breeches
						i(195209),	-- Junior Timewarder Greaves
						i(195206),	-- Junior Timewarder Leggings
						i(195208),	-- Junior Timewarder Scales
					},
				}),
				q(66083, {	-- Feels Like the First Time
					sourceQuests = {
						66082,	-- Time in a Bottle
						66081,	-- Time is Running Out
					},
					provider = { "n", 187877 },	-- Andantenormu
					coord = { 57.5, 78.7, THALDRASZUS },
				}),
				q(66084, {	-- Times Like These
					sourceQuests = { 66083 },	-- Feels Like the First Time
					provider = { "n", 187877 },	-- Andantenormu
					coord = { 57.5, 78.8, THALDRASZUS },
					groups = {
						i(195212),	-- Causality Band
						i(192809),	-- Temporal Residue (QI!)
					},
				}),
				q(66085, {	-- If We Could Turn Back Time
					sourceQuests = { 66083 },	-- Feels Like the First Time
					provider = { "n", 187098 },	-- Siaszerathel
					coord = { 57.4, 78.9, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 First rift closed
							provider = { "o", 376313 },	-- Time Rift
							coord = { 58.5, 78.2, THALDRASZUS },
						}),
						objective(3, {	-- 0/1 Second rift closed
							provider = { "o", 377145 },	-- Time Rift
							coord = { 60.0, 79.3, THALDRASZUS },
						}),
						objective(4, {	-- 0/1 Third rift closed
							provider = { "o", 377146 },	-- Time Rift
							coord = { 59.9, 77.2, THALDRASZUS },
						}),
					},
				}),
				q(66087, {	-- Closing Time
					sourceQuests = {
						66084,	-- Times Like These
						66085,	-- If We Could Turn Back Time
					},
					provider = { "n", 190929 },	-- Aeonormu
					coord = { 57.5, 78.9, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/100% Timeline preserved
							providers = {
								{ "o", 377185 },	-- Time Rift
								{ "n", 187244 },	-- Time-Lost Destroyer
								{ "n", 187677 },	-- Time-Lost Murhulk
								{ "n", 195322 },	-- Qu'ruk the Time-Lost
								{ "n", 187266 },	-- Time-Lost Chieftain
								{ "n", 187232 },	-- Time-Lost Bladewing
								{ "n", 187264 },	-- Time-Lost Briarback
								{ "n", 187540 },	-- Time-Lost Mudskipper
								{ "n", 191374 },	-- Time-Lost Warcaller
								{ "n", 187239 },	-- Time-Lost Sunseeker
								{ "n", 187265 },	-- Time-Lost Geomancer
							},
						}),
						i(194520),	-- Scroll of Timewalker Knowledge (QI!)
						i(195194),	-- Time Walkers
						i(195195),	-- Time Walkers
						i(195196),	-- Time Walkers
						i(195197),	-- Time Walkers
					},
				}),
				q(65935, {	-- Catching Up to Chromie
					sourceQuests = { 66087 },	-- Closing Time
					provider = { "n", 187877 },	-- Andantenormu
					coord = { 57.5, 78.8, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Meet Chromie at the Bronze Temple
							provider = { "n", 186432 },	-- Chromie
						}),
					},
				}),
				q(65948, {	-- Cracks in Time
					sourceQuests = { 65935 },	-- Catching Up to Chromie
					provider = { "n", 186711 },	-- Chromie
					coord = { 59.6, 81.7, THALDRASZUS },
					groups = {
						i(197151),	-- Highland Drake: Spiked Tail (MM!)
					},
				}),
				q(66646, {	-- Quelling Causalities
					sourceQuests = { 65935 },	-- Catching Up to Chromie
					provider = { "n", 186433 },	-- Andantenormu
					coord = { 59.6, 82.7, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/100% Time Elementals slain
							providers = {
								{ "n", 186479 },	-- Timeling
								{ "n", 201532 },	-- Time-Lost Briarback
								{ "n", 201533 },	-- Time-Lost Sunseeker
								{ "n", 201534 },	-- Time-Lost Raptor
								{ "n", 186464 },	-- Timeless Causality
							},
						}),
						i(195184),	-- Bronze Tower
						i(195211),	-- Chromie's Spare Beacon
						i(195214),	-- Hoursteel Barrier
						i(195182),	-- Inexorable Separation
						i(195177),	-- Moment's Notice
						i(195181),	-- Rapid Fire
						i(195183),	-- Reach of Years
						i(195178),	-- Swirling Sand Fists
						i(195179),	-- Timeways Baton
						i(195180),	-- Time-Woven Blade
					},
				}),
				q(65947, {	-- Time-Locked Timewalkers
					sourceQuests = { 65935 },	-- Catching Up to Chromie
					provider = { "n", 186711 },	-- Chromie
					coord = { 59.6, 81.7, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/8 Timewalkers Freed
							providers = {
								{ "n", 189520 },	-- Suma the Guised <Innkeeper>
								{ "n", 189567 },	-- Kajithalan <Traveling Dragonbrew Vendor>
								{ "n", 189564 },	-- Amu'sha Skystrider <Leatherworking Supplies>
								{ "n", 189562 },	-- Wan'she Skystrider <Blacksmithing & Engineering Supplies>
								{ "n", 189560 },	-- Warden Krizzik <Stable Master>
								{ "n", 189558 },	-- Warden Dialash <Flight Master>
								{ "n", 189552 },	-- Warden Captain Sinjoirmi <The Timewalkers>
								{ "n", 189547 },	-- Elo'sho Skystrider <Cooking Supplies>
							},
						}),
						objective(2, {	-- 0/1 Scribe Kalve slain
							provider = { "n", 189545 },	-- Scribe Kalve <Inscription Supplies>
							coord = { 58.2, 82.8, THALDRASZUS },
						}),
						objective(3, {	-- 0/1 Historian Jum'Flitmo slain
							provider = { "n", 189549 },	-- Historian Jum'Flitmo <Historical Texts Scholar>
							coord = { 58.4, 82.2, THALDRASZUS },
						}),
						objective(4, {	-- 0/1 Timewalker Staff
							provider = { "i", 191113 },	-- Timewalker Staff
						}),
					},
				}),
				q(65938, {	-- The Once and Future Team
					sourceQuests = {
						65948,	-- Cracks in Time
						66646,	-- Quelling Causalities
						65947,	-- Time-Locked Timewalkers
					},
					provider = { "n", 186711 },	-- Chromie
					coord = { 59.6, 81.7, THALDRASZUS },
					groups = {
						i(195201),	-- Chronomental Gauntlets
						i(195200),	-- Chronomental Gloves
						i(195199),	-- Chronomental Grips
						i(195198),	-- Chronomental Halfgloves
					},
				}),
				q(65962, {	-- The Never-Final Countdown
					sourceQuests = { 65938 },	-- The Once and Future Team
					provider = { "n", 186711 },	-- Chromie
					coord = { 59.6, 81.7, THALDRASZUS },
				}),
				------ Chapter 3 ------
				q(70040, {	-- Tumbling Through Time
					sourceQuests = { 65962 },	-- The Never-Final Countdown
					provider = { "n", 186931 },	-- Nozdormu
					coord = { 60.1, 82.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Speak with Soridormi
							provider = { "n", 192403 },	-- Soridormi
							coord = { 59.4, 82.4, THALDRASZUS },
						}),
						objective(2, {	-- 0/1 Speak with Andantenormu
							provider = { "n", 185915 },	-- Andantenormu <The Timewalkers>
							coord = { 60.2, 81.8, THALDRASZUS },
						}),
						objective(3, {	-- 0/1 Speak with Siaszerathel
							provider = { "n", 192404 },	-- Siaszerathel <The Timewalkers>
							coord = { 59.2, 82.2, THALDRASZUS },
						}),
						objective(4, {	-- 0/1 Speak with Nozdormu
							provider = { "n", 186931 },	-- Nozdormu
							coord = { 60.0, 82.4, THALDRASZUS },
						}),
					},
				}),
				q(66028, {	-- To the Future!
					sourceQuests = { 70040 },	-- Tumbling Through Time
					provider = { "n", 186931 },	-- Nozdormu
					coord = { 60.1, 82.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Portal to Future Taken
							provider = { "o", 379055 },	-- Portal to the Primalist Future
							coord = { 59.8, 82.2, THALDRASZUS },
						}),
					},
				}),
				q(66029, {	-- Temporal Tuning
					sourceQuests = { 70040 },	-- Tumbling Through Time
					provider = { "n", 186931 },	-- Nozdormu
					coord = { 60.1, 82.4, THALDRASZUS },
					maps = { 2092 },	-- Azmerloth
					groups = {
						i(192749),	-- Chrono Crystal
					},
				}),
				q(66031, {	-- Making Time
					sourceQuests = { 66028 },	-- To the Future!
					provider = { "n", 186953 },	-- Possible Future You
					coord = { 61.4, 50.2, THE_PRIMALIST_FUTURE },
					groups = {
						objective(1, {	-- 0/30 Elemental Essence
							provider = { "i", 192454 },	-- Elemental Essence
						}),
						i(195185),	-- Annihilation Warder's Cloak
					},
				}),
				q(66030, {	-- Resistance Isn't Futile
					sourceQuests = { 66028 },	-- To the Future!
					provider = { "n", 183860 },	-- Soridormi
					coord = { 61.1, 50.8, THE_PRIMALIST_FUTURE },
					qi = 192467,	-- Bandages (PQI!)
					groups = {
						objective(1, {	-- 0/10 Injured Resistance Fighters healed
							provider = { "n", 187341 },	-- Injured Resistance Fighter
							coord = { 46.0, 32.6, THE_PRIMALIST_FUTURE },
						}),
						i(192467),	-- Bandages
					},
				}),
				q(66032, {	-- Return to the Present
					sourceQuests = {
						66031,	-- Making Time
						66030,	-- Resistance Isn't Futile
					},
					provider = { "n", 183860 },	-- Soridormi
					coord = { 61.1, 50.8, THE_PRIMALIST_FUTURE },
				}),
				q(66033, {	-- To the... Past?
					sourceQuests = { 66032 },	-- Return to the Present
					provider = { "n", 186931 },	-- Nozdormu
					coord = { 60.1, 82.4, THALDRASZUS },
					maps = { 2092 },	-- Azmerloth
					groups = {
						objective(1, {	-- 0/1 Portal to Azmerloth taken
							provider = { "o", 379054 },	-- Portal to Azmerloth
							coord = { 60.0, 82.2, THALDRASZUS },
						}),
					},
				}),
				q(66035, {	-- Murloc Motes
					sourceQuests = { 66033 },	-- To the... Past?
					provider = { "n", 187344 },	-- Andantenormu
					coord = { 59.8, 66.1, 2092 },	-- Azmerloth
					groups = {
						objective(1, {	-- 0/12 Temprgrlglr Motes collected
							provider = { "n", 186652 },	-- Temprgrlglr Mote
						}),
						i(195210),	-- Heart of Azmerloth
					},
				}),
				q(66036, {	-- Mugurlglrlgl! [A]
					sourceQuests = { 66033 },	-- To the... Past?
					provider = { "n", 183854 },	-- Varian Wryngrrlgulgll
					coord = { 59.9, 65.9, 2092 },	-- Azmerloth
					races = ALLIANCE_ONLY,
					groups = {
						objective(1, {	-- 0/25 Deathling slain
							providers = {
								{ "n", 187342 },	-- Deathling
								{ "n", 198937 },	-- Deathling
							},
						}),
						objective(2, {	-- 0/5 Deathling Destroyer slain
							providers = {
								{ "n", 190214 },	-- Deathling Destroyer
								{ "n", 198930 },	-- Deathling Destroyer
							},
						}),
					},
				}),
				q(66704, {	-- Mugurlglrlgl! [H]
					sourceQuests = { 66033 },	-- To the... Past?
					provider = { "n", 183855 },	-- Thrallgrulgulgul
					coord = { 60.0, 66.0, 2092 },	-- Azmerloth
					races = HORDE_ONLY,
					groups = {
						objective(1, {	-- 0/25 Deathling slain
							providers = {
								{ "n", 187342 },	-- Deathling
								{ "n", 198937 },	-- Deathling
							},
						}),
						objective(2, {	-- 0/5 Deathling Destroyer slain
							providers = {
								{ "n", 190214 },	-- Deathling Destroyer
								{ "n", 198930 },	-- Deathling Destroyer
							},
						}),
					},
				}),
				q(70373, {	-- Deathwingurlugull! [A]
					sourceQuests = {
						66035,	-- Murloc Motes
						66036,	-- Mugurlglrlgl! [A]
					},
					provider = { "n", 183854 },	-- Varian Wryngrrlgulgll
					coord = { 59.9, 66.0, 2092 },	-- Azmerloth
					races = ALLIANCE_ONLY,
				}),
				q(70371, {	-- Deathwingurlugull! [H]
					sourceQuests = {
						66035,	-- Murloc Motes
						66704,	-- Mugurlglrlgl! [H]
					},
					provider = { "n", 183855 },	-- Thrallgrulgulgul
					coord = { 60.0, 66.0, 2092 },	-- Azmerloth
					races = HORDE_ONLY,
				}),
				q(66037, {	-- Back to Reality
					sourceQuests = {
						70373,	-- Deathwingurlugull! [A]
						70371,	-- Deathwingurlugull! [H]
					},
					provider = { "n", 187344 },	-- Andantenormu
					coord = { 59.8, 66.1, 2092 },	-- Azmerloth
				}),
				q(66660, {	-- On Your Mark... Get Set...
					sourceQuests = {
						66029,	-- Temporal Tuning
						66037,	-- Back to Reality
					},
					provider = { "n", 186931 },	-- Nozdormu
					coord = { 60.1, 82.4, THALDRASZUS },
					maps = { 2090 },	-- The Gnoll War
				}),
				q(66038, {	-- Race Through Time!
					sourceQuests = { 66660 },	-- On Your Mark... Get Set...
					provider = { "n", 187435 },	-- Andantenormu
					coord = { 43.4, 69.2, 2090 },	-- The Gnoll War
					maps = { 2091, 2088, 2089 },	-- War of the Shifting Sands/Pandaren Revolution/The Black Empire
				}),
				q(66039, {	-- Chromie Time
					sourceQuests = { 66038 },	-- Race Through Time!
					provider = { "n", 187435 },	-- Andantenormu
					coord = { 52.4, 73.8, 2089 },	-- The Black Empire
				}),
				q(66040, {	-- Back to the Future
					sourceQuests = { 66039 },	-- Chromie Time
					provider = { "n", 186499 },	-- Chromie
					coord = { 53.4, 44.1, 2089 },	-- The Black Empire
					groups = {
						objective(1, {	-- 0/1 Speak with Chromie
							provider = { "n", 186499 },	-- Chromie
						}),
						objective(6, {	-- 0/1 Check in with Chromie
							provider = { "n", 183972 },	-- Chromie
							coord = { 60.0, 82.4, THALDRASZUS },
						}),
						i(194521),	-- Cliffside Wylderdrake (MOUNT!)
						i(195220),	-- Uncanny Pocketwatch
						ach(15796),	-- Cliffside Companion
					},
				}),
				q(66221, {	-- Moving On
					sourceQuests = { 66040 },	-- Back to the Future
					provider = { "n", 186931 },	-- Nozdormu
					coord = { 60.1, 82.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Speak with Alexstrasza
							provider = { "n", 187678 },	-- Alexstrasza the Life-Binder <Queen of the Dragons>
							coord = { 58.0, 35.8, VALDRAKKEN },
						}),
						i(195213),	-- Life-Binder's Band
					},
				}),
				q(71232, {	-- Renown of the Dragon Isles
					sourceQuests = {
						66221,	-- Moving On
						72293,	-- Adventuring in the Dragon Isles
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					qgs = {
						187678,	-- Alexstrasza the Life-Binder
						190902,	-- Alexstrasza the Life-Binder
					},
					coords = {
						{ 72.5, 56.2, THALDRASZUS },
						{ 57.9, 35.6, VALDRAKKEN },	-- TODO: possibly only after DF?
					},
				}),
				------ Chapter 4 ------
				q(70437, {	-- To Tyrhold
					sourceQuests = {
						66221,	-- Moving On
						66159,	-- A Message Most Dire
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 187678 },	-- Alexstrasza the Life-Binder
					coord = { 58.4, 35.4, VALDRAKKEN },
					groups = {
						objective(1, {	-- 0/1 Speak to Alexstrasza
							provider = { "n", 187678 },	-- Alexstrasza the Life-Binder <Queen of the Dragons>
							coord = { 58.0, 35.8, VALDRAKKEN },
						}),
					},
				}),
				q(66675, {	-- Aspect Power
					sourceQuests = { 70437 },	-- To Tyrhold
					provider = { "n", 187658 },	-- Alexstrasza the Life-Binder
					coord = { 57.4, 58.7, THALDRASZUS },
					groups = {
						objective(2, {	-- 0/1 Ezrigeth slain
							provider = { "n", 187666 },	-- Ezrigeth
							coord = { 57.6, 58.6, THALDRASZUS },
						}),
					},
				}),
				q(67073, {	-- Red Dawn
					sourceQuests = { 66675 },	-- Aspect Power
					provider = { "n", 192455 },	-- Nozdormu
					coord = { 57.4, 59.1, THALDRASZUS },
				}),
				q(66847, {	-- Vault of the Incarnates: Fury of the Storm-Eater
					sourceQuests = { 67073 },	-- Red Dawn
					provider = { "n", 190902 },	-- Alexstrasza the Life-Binder
					coord = { 72.4, 56.1, THALDRASZUS },
					maps = { 2119, 2120, 2121, 2122, 2123, 2124, 2125, 2126, 2135, },	-- Vault of the Incarnates
					groups = {
						objective(2, {	-- 0/1 Begin Story Raid through Kalecgos's portal
							provider = { "n", 246296 },	-- Portal to Raszageth
						}),
						i(197921),	-- Primal Infusion
					},
				}),
				------ Epilogue ------
				q(72380, {	-- Together We Are Unstoppable
					sourceQuests = { 66847 },	-- Vault of the Incarnates: Fury of the Storm-Eater
					provider = { "n", 193460 },	-- Kalecgos
					maps = { 2119, 2120, 2121, 2122, 2123, 2124, 2125, 2126, 2135, },	-- Vault of the Incarnates
				}),
				------ The End ------
			}),
			header(HEADERS.AchCriteria, 16398.01, {	-- Gelikyr Overlook
				q(71179, {	-- Look to the Overlook
					sourceQuests = { 66252 },	-- Reporting In
					provider = { "n", 189842 },	-- Captain Drine
					coord = { 56.0, 40.0, VALDRAKKEN },
					isBreadcrumb = true,	-- Probably?
				}),
				q(66468, {	-- What Once Was Ours
					sourceQuests = { 71179 },	-- Look to the Overlook
					provider = { "n", 189174 },	-- Commander Thadezus
					coord = { 52.7, 67.3, THALDRASZUS },
					groups ={
						i(197097),	-- Highland Drake: Spined Back (MM!)
						i(192795),	-- Rejuvenating Draught
					},
					groups = {
						objective(1, {	-- 0/100% Quell the Primalist threat
							providers = {
								{ "n", 190469 },	-- Injured Gelikyr Guard
								{ "n", 190470 },	-- Injured Gelikyr Investigator
								{ "n", 189042 },	-- Disquieted Frost
								{ "n", 189229 },	-- Hailbringer Theurgist
								{ "n", 189231 },	-- Earthshaker Marauder
								{ "n", 189228 },	-- Hailbringer Marauder
								{ "n", 189230 },	-- Earthshaker Theurgist
								{ "n", 190210 },	-- Magmasworn Earthshaper
							},
						}),
					},
				}),
				q(66471, {	-- Prime Planning
					sourceQuests = { 66468 },	-- What Once Was Ours
					provider = { "n", 189188 },	-- Sharnax
					coord = { 54.4, 65.2, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/7 Primalist Orders
							provider = { "i", 192808 },	-- Primalist Orders
							crs = {
								190602,	-- Hailstorm Warmonger
								190603,	-- Hailstorm Iceshot
								190604,	-- Rockguard Warmonger
								190605,	-- Rockguard Cragshaper
							},
						}),
					},
				}),
				q(66470, {	-- The Forward Push
					sourceQuests = { 66468 },	-- What Once Was Ours
					provider = { "n", 189188 },	-- Sharnax
					coord = { 54.4, 65.2, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Karthis Sleetsong slain
							provider = { "n", 189246 },	-- Karthis Sleetsong
							coord = { 53.8, 63.4, THALDRASZUS },
						}),
						objective(2, {	-- 0/1 Morgg slain
							provider = { "n", 189244 },	-- Morgg
							coord = { 54.2, 62.0, THALDRASZUS },
						}),
						objective(3, {	-- 0/1 Alora Mistbreeze slain
							provider = { "n", 189243 },	-- Alora Mistbreeze
							coord = { 54.6, 62.6, THALDRASZUS },
						}),
						objective(4, {	-- 0/1 Misttouched Gateway Stone
							provider = { "i", 200670 },	-- Misttouched Gateway Stone
							coord = { 54.6, 62.6, THALDRASZUS },
							cr = 189243,	-- Alora Mistbreeze
						}),
						objective(5, {	-- 0/1 Earthen Gateway Stone
							provider = { "i", 200671 },	-- Earthen Gateway Stone
							coord = { 54.2, 62.0, THALDRASZUS },
							cr = 189244,	-- Morgg
						}),
						objective(6, {	-- 0/1 Iceforged Gateway Stone
							provider = { "i", 200672 },	-- Iceforged Gateway Stone
							coord = { 53.8, 63.4, THALDRASZUS },
							cr = 189246,	-- Karthis Sleetsong
						}),
					},
				}),
				q(66473, {	-- The Land Awakens
					sourceQuests = {
						66471,	-- Prime Planning
						66470,	-- The Forward Push
					},
					provider = { "n", 189188 },	-- Sharnax
					coord = { 54.8, 64.3, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Primordial Wrath slain
							provider = { "n", 190579 },	-- Primordial Wrath
							coord = { 55.2, 65.4, THALDRASZUS },
						}),
						objective(2, {	-- 0/1 Primordial Hail slain
							provider = { "n", 189039 },	-- Primordial Hail
							coord = { 54.2, 65.4, THALDRASZUS },
						}),
						i(197103),	-- Highland Drake: Maned Chin (MM!)
					},
				}),
				q(66472, {	-- Primal List
					sourceQuests = { 66473 },	-- The Land Awakens
					provider = { "n", 189188 },	-- Sharnax
					coord = { 54.8, 64.3, THALDRASZUS },
					qi = 200537,	-- Bundle of Primalist Orders (PQI!)
					groups = {
						i(200537),	-- Bundle of Primalist Orders
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16398.02, {	-- Drawing Conclusions
				q(71219, {	-- The Wayward Waywatcher
					-- sourceQuests = {  },	--
					provider = { "n", 197533 },	-- Waywatcher Lorin
					coord = { 50.2, 62.4, VALDRAKKEN },
					isBreadcrumb = true,
				}),
				q(66448, {	-- The Wayward Waywatcher
					-- sourceQuests = {  },	--
					provider = { "n", 187202 },	-- Waywatcher Nori
					coord = { 52.4, 68.7, THALDRASZUS },
					isBreadcrumb = true,
				}),
				q(66230, {	-- A Sketchy Request
					sourceQuests = {
						71219,	-- The Wayward Waywatcher
						66448,	-- The Wayward Waywatcher
					},
					provider = { "n", 191753 },	-- Waywatcher Alvi
					coord = { 54.7, 69.5, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Crude Tarasek Key
							provider = { "i", 191317 },	-- Crude Tarasek Key
							crs = {
								187426,	-- Embertooth Scavenger
								187445,	-- Embertooth Pooltender
							},
						}),
						objective(2, {	-- 0/1 Alvi's "Ledger"
							providers = {
								{ "i", 191405 },	-- Alvi's "Ledger"
								{ "o", 376412 },	-- Tarasek Lockbox
							},
							coord = { 55.6, 69.3, THALDRASZUS },
						}),
						i(191405),	-- Alvi's "Ledger" [book]
					},
				}),
				q(66100, {	-- Supplying in Weight
					sourceQuests = {
						71219,	-- The Wayward Waywatcher
						66448,	-- The Wayward Waywatcher
					},
					provider = { "n", 191753 },	-- Waywatcher Alvi
					coord = { 54.7, 69.5, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/6 Waywatcher Supplies
							providers = {
								{ "i", 191852 },	-- Waywatcher Supplies
								{ "o", 376615 },	-- Waywatcher Supplies
							},
							coords = {
								{ 55.0, 68.6, THALDRASZUS },
								{ 55.2, 67.4, THALDRASZUS },
							},
						}),
					},
				}),
				q(66456, {	-- A Poisonous Palette
					sourceQuests = {
						66230,	-- A Sketchy Request
						66100,	-- Supplying in Weight
					},
					provider = { "n", 187289 },	-- Waywatcher Alvi
					coord = { 57.0, 67.7, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/8 Envenomed Spear
							provider = { "i", 191308 },	-- Envenomed Spear
							crs = {
								188725,	-- Embertooth Spearhunter
								191131,	-- Embertooth Vinewrangler
							},
						}),
					},
				}),
				q(66457, {	-- Ending the Blue Period
					sourceQuests = {
						66230,	-- A Sketchy Request
						66100,	-- Supplying in Weight
					},
					provider = { "n", 187289 },	-- Waywatcher Alvi
					coord = { 57.0, 67.7, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Bluescale slain
							provider = { "n", 188723 },	-- Bluescale
							coord = { 55.8, 71.2, THALDRASZUS },
						}),
					},
				}),
				q(66467, {	-- Art Imitates Life
					sourceQuests = {
						66456,	-- A Poisonous Palette
						66457,	-- Ending the Blue Period
					},
					provider = { "n", 187289 },	-- Waywatcher Alvi
					coord = { 57.0, 67.7, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Greater Venomsprout slain
							provider = { "n", 188814 },	-- Greater Venomsprout
							coord = { 58.2, 67.0, THALDRASZUS },
						}),
						i(195187),	-- Artist's Belt
						i(195186),	-- Artist's Cinch
						i(195188),	-- Artist's Sash
						i(195189),	-- Artist's Waistguard
					},
				}),
				q(66465, {	-- Cache and Release
					sourceQuests = {
						66456,	-- A Poisonous Palette
						66457,	-- Ending the Blue Period
					},
					provider = { "n", 187289 },	-- Waywatcher Alvi
					coord = { 57.0, 67.7, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/8 Spear Caches Destroyed
							provider = { "o", 376699 },	-- Poisoned Spear Stash
							coord = { 56.9, 66.5, THALDRASZUS },
						}),
						i(197122),	-- Highland Drake: Heavy Horns (MM!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16398.03, {	-- The Screetchflight Scramble
				q(71239, {	-- Lost to the Skies
					-- sourceQuests = {  },	--
					provider = { "n", 194578 },	-- Grimla Fizzlecrank
					coord = { 25.2, 66.1, VALDRAKKEN },
					isBreadcrumb = true,
				}),
				q(70781, {	-- Out of the Blue
					-- sourceQuests = {  },	--
					provider = { "n", 196392 },	-- Lieutenant Conure
					coord = { 50.5, 67.4, THALDRASZUS },
					isBreadcrumb = true,
				}),
				q(66071, {	-- Flying Rocs
					sourceQuests = {
						71239,	-- Lost to the Skies
						70781,	-- Out of the Blue
					},
					provider = { "n", 183912 },	-- Harleen Chirpsnide
					coord = { 50.0, 69.8, THALDRASZUS },
					qi = 189384,	-- Ornithological Medical Kit (PQI!)
					groups = {
						objective(1, {	-- 0/8 Mend Injured Bluefeather Roc
							provider = { "n", 184481 },	-- Injured Bluefeather Roc
							coord = { 49.6, 70.4, THALDRASZUS },
						}),
						i(189384),	-- Ornithological Medical Kit
					},
				}),
				q(65267, {	-- Smash'Em to Feathereens
					sourceQuests = { 71239 },	-- Lost to the Skies
					provider = { "n", 184591 },	-- Segallia
					coord = { 50.0, 69.8, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/8 Screechflight Witherer slain
							provider = { "n", 183954 },	-- Screechflight Witherer
							coord = { 50.2, 71.2, THALDRASZUS },
						}),
						objective(2, {	-- 0/10 Screechflight Hexclaw slain
							provider = { "n", 183995 },	-- Screechflight Hexclaw
							coord = { 50.4, 71.0, THALDRASZUS },
						}),
					},
				}),
				q(65313, {	-- A Roc-ing Appetite
					sourceQuests = {
						66071,	-- Flying Rocs
						65267,	-- Smash'Em to Feathereens
					},
					provider = { "n", 183912 },	-- Harleen Chirpsnide
					coords = {	-- she moves as you do her quests, in any order
						{ 43.0, 71.4, THALDRASZUS },
						{ 43.5, 70.7, THALDRASZUS },
						{ 43.5, 72.1, THALDRASZUS },
						{ 50.0, 69.8, THALDRASZUS },
					},
					groups = {
						objective(1, {	-- 0/1 Hawthia Roc Muncher slain
							provider = { "n", 184592 },	-- Hawthia Roc-Muncher
							coord = { 48.8, 75.0, THALDRASZUS },
						}),
					},
				}),
				q(65490, {	-- Explosive Excrement
					sourceQuests = {
						66071,	-- Flying Rocs
						65267,	-- Smash'Em to Feathereens
					},
					provider = { "n", 183912 },	-- Harleen Chirpsnide
					coords = {	-- she moves as you do her quests, in any order
						{ 43.0, 71.4, THALDRASZUS },
						{ 43.5, 70.7, THALDRASZUS },
						{ 43.5, 72.1, THALDRASZUS },
						{ 50.0, 69.8, THALDRASZUS },
					},
					groups = {
						i(190188),	-- The Chirpsnide Auto-Excre-Collector
					},
				}),
				q(65373, {	-- Plucking Parts
					sourceQuests = {
						66071,	-- Flying Rocs
						65267,	-- Smash'Em to Feathereens
					},
					provider = { "n", 184591 },	-- Segallia
					coords = {	-- she moves as you do her quests, in any order
						{ 43.0, 71.4, THALDRASZUS },
						{ 43.4, 72.0, THALDRASZUS },
						{ 50.0, 69.8, THALDRASZUS },
					},
					groups = {
						objective(1, {	-- 0/1 Feather-Plucker 3300 Gears
							providers = {
								{ "i", 191176 },	-- Feather-Plucker 3300 Gears
								{ "o", 376312 },	-- Feather-Plucker 3300 Gears
							},
							coord = { 48.8, 75.3, THALDRASZUS },
						}),
						objective(2, {	-- 0/1 Feather-Plucker 3300 Gasket
							providers = {
								{ "i", 189453 },	-- Feather-Plucker 3300 Gasket
								{ "o", 375182 },	-- Feather-Plucker 3300 Gasket
							},
							coord = { 51.4, 73.6, THALDRASZUS },
						}),
						objective(3, {	-- 0/1 Feather-Plucker 3300 Exhaust Pipe
							providers = {
								{ "i", 191177 },	-- Feather-Plucker 3300 Exhaust Pipe
								{ "o", 375184 },	-- Feather-Plucker 3300 Exhaust Pipe
							},
							coord = { 49.9, 76.1, THALDRASZUS },
						}),
						objective(4, {	-- 0/1 Feather-Plucker 3300 Bolts
							providers = {
								{ "i", 191178 },	-- Feather-Plucker 3300 Bolts
								{ "o", 375183 },	-- Feather-Plucker 3300 Bolts
							},
							coord = { 51.0, 74.6, THALDRASZUS },
						}),
					},
				}),
				q(65475, {	-- Rolling in the Screech
					sourceQuests = {
						66071,	-- Flying Rocs
						65267,	-- Smash'Em to Feathereens
					},
					qs = 189361,	-- Screechflight Scroll (QS!)
					coord = { 48.8, 75.1, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Screechflight Scroll
							provider = { "i", 189361 },	-- Screechflight Scroll
							coord = { 48.8, 75.0, THALDRASZUS },
							cr = 184592,	-- Hawthia Roc-Muncher
						}),
					},
				}),
				q(65371, {	-- A Nest of Our Own
					sourceQuests = {
						65313,	-- A Roc-ing Appetite
						65490,	-- Explosive Excrement
						65373,	-- Plucking Parts
						65475,	-- Rolling in the Screech
					},
					provider = { "n", 183912 },	-- Harleen Chirpsnide
					coords = {	-- she moves as you do her quests, in any order
						{ 43.0, 71.4, THALDRASZUS },
						{ 43.5, 70.7, THALDRASZUS },
						{ 43.5, 72.1, THALDRASZUS },
						{ 50.0, 69.8, THALDRASZUS },
					},
					groups = {
						objective(1, {	-- 0/20 Screechflight Talon
							provider = { "i", 189981 },	-- Screechflight Talon
							crs = {
								183888,	-- Screechflight Snatcher
								184816,	-- Screechflight Cursewife
							},
						}),
						objective(2, {	-- 0/6 Screechflight Staff
							provider = { "i", 189979 },	-- Screechflight Staff
							cr = 184816,	-- Screechflight Cursewife
						}),
						objective(3, {	-- 0/3 Creekborne's Core
							provider = { "i", 189974 },	-- Creekborne's Core
							crs = {
								185262,	-- Howling Creekborne
								199011,	-- Creekmoaner
							},
						}),
					},
				}),
				q(65374, {	-- It's Plucking Time
					sourceQuests = {
						65313,	-- A Roc-ing Appetite
						65490,	-- Explosive Excrement
						65373,	-- Plucking Parts
						65475,	-- Rolling in the Screech
					},
					provider = { "n", 184591 },	-- Segallia
					coords = {	-- she moves as you do her quests, in any order
						{ 43.0, 71.4, THALDRASZUS },
						{ 43.4, 72.0, THALDRASZUS },
						{ 50.0, 69.8, THALDRASZUS },
					},
					qi = 189454,	-- Feather-Plucker 3300 (PQI!)
					groups = {
						objective(1, {	-- 0/6 Hatchling Feather
							provider = { "i", 189751 },	-- Hatchling Feather
						}),
					},
				}),
				q(65287, {	-- Separating the Yolk
					sourceQuests = {
						65313,	-- A Roc-ing Appetite
						65490,	-- Explosive Excrement
						65373,	-- Plucking Parts
						65475,	-- Rolling in the Screech
					},
					provider = { "n", 183912 },	-- Harleen Chirpsnide
					coords = {	-- she moves as you do her quests, in any order
						{ 43.0, 71.4, THALDRASZUS },
						{ 43.5, 70.7, THALDRASZUS },
						{ 43.5, 72.1, THALDRASZUS },
						{ 50.0, 69.8, THALDRASZUS },
					},
					groups = {
						objective(1, {	-- 0/20 Bluefeather Egg
							providers = {
								{ "i", 189899 },	-- Bluefeather Egg
								{ "o", 376501 },	-- Bluefeather Roc Egg
								{ "o", 376368 },	-- Bluefeather Roc Egg
								{ "o", 374994 },	-- Bluefeather Roc Egg
							},
							coords = {
								{ 45.4, 69.7, THALDRASZUS },
								{ 45.9, 71.1, THALDRASZUS },
								{ 47.3, 68.4, THALDRASZUS },
								{ 47.3, 70.1, THALDRASZUS },
								{ 48.3, 69.0, THALDRASZUS },
								{ 43.9, 69.4, THALDRASZUS },
								{ 44.0, 70.4, THALDRASZUS },
							},
						}),
					},
				}),
				q(65778, {	-- Screechflight Potluck
					sourceQuests = {
						65371,	-- A Nest of Our Own
						65374,	-- It's Plucking Time
						65287,	-- Separating the Yolk
					},
					provider = { "n", 183912 },	-- Harleen Chirpsnide
					coords = {	-- she moves as you do her quests, in any order
						{ 43.0, 71.4, THALDRASZUS },
						{ 43.5, 70.7, THALDRASZUS },
						{ 43.5, 72.1, THALDRASZUS },
						{ 50.0, 69.8, THALDRASZUS },
					},
					groups = {
						i(191681),	-- Im-PECK-able Screechflight Disguise
					},
				}),
				q(66299, {	-- The Awaited Egg-splosion
					sourceQuests = { 65778 },	-- Screechflight Potluck
					provider = { "n", 183912 },	-- Harleen Chirpsnide
					coords = {	-- she moves as you do her quests, in any order
						{ 43.0, 71.4, THALDRASZUS },
						{ 43.5, 70.7, THALDRASZUS },
						{ 43.5, 72.1, THALDRASZUS },
						{ 50.0, 69.8, THALDRASZUS },
					},
					qi = 191763,	-- Im-PECK-able Screechflight Disguise v2 (PQI!)
					groups = {
						objective(6, {	-- 0/1 Slay the Matriarch
							provider = { "n", 184847 },	-- Matriarch Avethyra <Screechflight Matriarch>
							coord = { 44.4, 73.0, THALDRASZUS },
						}),
						i(197133),	-- Highland Drake: Spined Cheek (MM!)
						i(191891),	-- Professor Chirpsnide's Im-PECK-able Harpy Disguise (TOY!)
						i(191763),	-- Im-PECK-able Screechflight Disguise v2
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16398.04, {	-- Gardens of Unity
				q(72189, {	-- Garden Variety
					-- sourceQuests = {  },	--
					provider = { "n", 189364 },	-- Tender Xina
					coord = { 77.4, 67.3, VALDRAKKEN },
					isBreadcrumb = true,	-- unconfirmed
				}),
				q(66134, {	-- Azeroth Pest Control
					sourceQuests = { 72189 },	-- Garden Variety
					provider = { "n", 187300 },	-- Gryrmpech
					coord = { 37.9, 75.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/8 Agitated Seedling slain
							provider = { "n", 187687 },	-- Agitated Seedling
							coord = { 38.0, 75.6, THALDRASZUS },
						}),
					},
				}),
				q(66135, {	-- The Gardener's Apprentice
					sourceQuests = { 66134 },	-- Azeroth Pest Control
					provider = { "n", 187300 },	-- Gryrmpech
					coord = { 37.9, 75.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Lord Basilton Located
							providers = {
								{ "o", 376345 },	-- Scrap Wood
								{ "o", 376938 },	-- Storage Crates
								{ "o", 376937 },	-- Pile of Leaves
								{ "o", 376343 },	-- Ruined Barrel
								{ "o", 376936 },	-- Garden Junk
							},
							coords = {
								{ 38.8, 74.3, THALDRASZUS },
								{ 38.9, 74.2, THALDRASZUS },
							},
						}),
					},
				}),
				q(66278, {	-- One Drakonid's Junk
					sourceQuests = { 66134 },	-- Azeroth Pest Control
					provider = { "o", 376451 },	-- Bronze Stopwatch
					coord = { 38.9, 74.3, THALDRASZUS },
					groups = {
						i(191548),	-- Bronze Pocket Watch
					},
				}),
				q(66136, {	-- Elemental Extract
					sourceQuests = { 66278 },	-- One Drakonid's Junk
					provider = { "n", 187300 },	-- Gryrmpech
					coord = { 37.9, 75.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/5 Watery Essence
							providers = {
								{ "i", 191473 },	-- Watery Essence
								{ "o", 376337 },	-- Pile of Windswept Time Sand
							},
							coord = { 35.5, 72.8, THALDRASZUS },
							crs = {
								187318,	-- Churning Splash
								187793,	-- Hulking Wave
							},
						}),
					},
				}),
				q(66137, {	-- Lashing Out
					sourceQuests = { 66278 },	-- One Drakonid's Junk
					provider = { "n", 187300 },	-- Gryrmpech
					coord = { 37.9, 75.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/10 Lashers Slain
							providers = {
								{ "n", 186491 },	-- Furbolg Ransacker
								{ "n", 186504 },	-- Furbolg Commander
								{ "n", 187316 },	-- Invasive Deathblossom
								{ "n", 186496 },	-- Furbolg Spellcaster
								{ "n", 187885 },	-- Deathblossom Weedling
							},
						}),
					},
				}),
				q(66279, {	-- New Kid on the Clock
					sourceQuests = { 66278 },	-- One Drakonid's Junk
					provider = { "n", 187300 },	-- Gryrmpech
					coord = { 37.9, 75.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Let Basilton sniff your hand
							provider = { "n", 187400 },	-- Lord Basilton <Executive Assistant>
							coord = { 37.8, 75.4, THALDRASZUS },
						}),
						objective(2, {	-- 0/1 Take the pocket watch to Orizmu in the Gardens
							provider = { "n", 187310 },	-- Orizmu <Bronze Steward>
							coord = { 35.2, 72.6, THALDRASZUS },
						}),
						objective(3, {	-- 0/1 Bronze Pocket Watch
							provider = { "i", 191548 },	-- Bronze Pocket Watch
						}),
					},
				}),
				q(66138, {	-- Like Sands Through the Hourglass
					sourceQuests = { 66279 },	-- New Kid on the Clock
					provider = { "n", 187310 },	-- Orizmu
					coord = { 35.2, 72.6, THALDRASZUS },
				}),
				q(66139, {	-- Flame at Last
					sourceQuests = {
						66136,	-- Elemental Extract
						66137,	-- Lashing Out
						66138,	-- Like Sands Through the Hourglass
					},
					provider = { "n", 187300 },	-- Gryrmpech
					coord = { 37.9, 75.4, THALDRASZUS },
					groups = {
						objective(2, {	-- 0/1 Blazing Inferno slain
							providers = {
								{ "n", 187402 },	-- Blazing Inferno
								{ "n", 189043 },	-- Blazing Inferno
							},
							coord = { 35.6, 75.2, THALDRASZUS },
						}),
						i(191676),	-- Concentrated Essence of Water
					},
				}),
				q(66412, {	-- Carry On, Basilton
					sourceQuests = { 66139 },	-- Flame at Last
					provider = { "n", 187300 },	-- Gryrmpech
					coord = { 37.9, 75.4, THALDRASZUS },
					groups = {
						i(194098),	-- Lord Basilton (PET!)
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16398.05, {	-- Tyrhold Reservoir
				q(72190, {	-- Reservoir Reservations
					sourceQuests = {
						66244,	-- To Valdrakken
						DF_ACCOUNT_CAMPAIGN_QUEST,
					},
					sourceQuestNumRequired = 1,
					provider = { "n", 198349 },	-- Talikka
					coord = { 25.5, 40.9, VALDRAKKEN },
					isBreadcrumb = true,
				}),
				q(65913, {	-- Wotcher, Watcher?
					sourceQuests = { 72190 },	-- Reservoir Reservations
					provider = { "n", 190527 },	-- Zuttiki
					coord = { 49.5, 58.9, THALDRASZUS },
				}),
				q(65918, {	-- Preventative Maintenance
					sourceQuests = { 65913 },	-- Wotcher, Watcher?
					provider = { "n", 190527 },	-- Zuttiki
					coord = { 49.5, 58.9, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/8 Unleashed Elementals slain
							providers = {
								{ "n", 194212 },	-- Unleashed Rubble
								{ "n", 195092 },	-- Hydraulic Eroder
							},
							coords = {
								{ 48.2, 58.4, THALDRASZUS },
								{ 50.4, 59.4, THALDRASZUS },
							},
						}),
					},
				}),
				q(70139, {	-- Where There's a Ward, There's a Way
					sourceQuests = { 65913 },	-- Wotcher, Watcher?
					provider = { "n", 189045 },	-- Mara
					coord = { 49.6, 58.8, THALDRASZUS },
					groups = {
						objective(2, {	-- 0/1 North ward checked
							provider = { "o", 380872 },	-- Broken Ward Stone
							coord = { 52.2, 54.9, THALDRASZUS },
						}),
						objective(4, {	-- 0/1 East ward checked
							provider = { "o", 379662 },	-- Broken Ward Stone
							coord = { 52.4, 62.7, THALDRASZUS },
						}),
					},
				}),
				q(65921, {	-- Refti Retribution
					sourceQuests = {
						65918,	-- Preventative Maintenance
						70139,	-- Where There's a Ward, There's a Way
					},
					provider = { "n", 190527 },	-- Zuttiki
					coord = { 49.5, 58.9, THALDRASZUS },
					groups = {
						objective(2, {	-- 0/100% Take revenge against the Primalists
							providers = {
								{ "n", 191256 },	-- Primalist Guards <T1 1/1>
								{ "n", 194657 },	-- Primalist Guards
								{ "n", 198723 },	-- Primalist Floodweaver
								{ "n", 198727 },	-- Primalist Shardbreaker
								{ "n", 194302 },	-- Primalist Earthshaker
								{ "n", 194655 },	-- Primalist Floodweaver
								{ "n", 194948 },	-- Reservoir Invader
								{ "n", 198724 },	-- Primalist Surgecrusher
								{ "n", 194303 },	-- Primalist Shardbreaker
								{ "n", 194656 },	-- Primalist Surgecrusher
								{ "n", 194949 },	-- Reservoir Invader
								{ "n", 198725 },	-- Primalist Earthshaker
							},
						}),
					},
				}),
				q(65916, {	-- We Don't Negotiate with Primalists
					sourceQuests = {
						65918,	-- Preventative Maintenance
						70139,	-- Where There's a Ward, There's a Way
					},
					provider = { "n", 189045 },	-- Mara
					coord = { 49.6, 58.8, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Missing Ward Pieces
							providers = {
								{ "i", 193043 },	-- Missing Ward Pieces
								{ "o", 379204 },	-- Missing Ward Pieces
							},
							coord = { 53.4, 56.3, THALDRASZUS },
						}),
						objective(2, {	-- 0/1 Ko'jo slain
							provider = { "n", 186367 },	-- Ko'jo <Rebel Drakonid>
							coord = { 53.4, 56.2, THALDRASZUS },
						}),
					},
				}),
				q(65920, {	-- For the Ward!
					sourceQuests = {
						65921,	-- Refti Retribution
						65916,	-- We Don't Negotiate with Primalists
					},
					provider = { "n", 189045 },	-- Mara
					coord = { 49.6, 58.7, THALDRASZUS },
					groups = {
						objective(2, {	-- 0/1 West ward reactivated
							provider = { "o", 377133 },	-- Broken Ward Stone
							coord = { 46.6, 60.0, THALDRASZUS },
						}),
						objective(3, {	-- 0/1 North ward reactivated
							provider = { "o", 379285 },	-- Broken Ward Stone
							coord = { 52.2, 54.8, THALDRASZUS },
						}),
						objective(4, {	-- 0/1 East ward reactivated
							provider = { "o", 379286 },	-- Broken Ward Stone
							coord = { 52.4, 62.7, THALDRASZUS },
						}),
						objective(5, {	-- 0/1 Activate console
							provider = { "o", 378906 },	-- Warding Console
							coord = { 49.6, 58.7, THALDRASZUS },
						}),
						i(195192),	-- Sister's Gift
						i(195193),	-- Sister's Keeper
						i(195190),	-- Sister's Token
						i(195191),	-- Sister's Embrace
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16398.06, {	-- Bleeding Hearts
				q(72399, {	-- The Hermit's Garden
					provider = { "n", 198507 },	-- Agues
					coord = { 52.6, 69.9, THALDRASZUS },
					isBreadcrumb = true,
				}),
				q(69933, {	-- Curiosity's Price
					provider = { "n", 193538 },	-- Szareth
					coord = { 50.3, 67.7, THALDRASZUS },
					groups = {
						objective(2, {	-- 0/1 Snipped Vine
							provider = { "i", 198406 },	-- Snipped Vine
							coord = { 49.0, 66.8, THALDRASZUS },
							cr = 193541,	-- Laden Lasher
						}),
						objective(3, {	-- 0/1 Laden Lasher slain
							provider = { "n", 193541 },	-- Laden Lasher
							coord = { 49.0, 66.8, THALDRASZUS },
						}),
					},
				}),
				q(69932, {	-- Every Life Counts
					sourceQuests = { 72399 },	-- The Hermit's Garden
					provider = { "n", 193538 },	-- Szareth
					coord = { 50.3, 67.7, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/6 Sun-Baked Linens
							providers = {
								{ "i", 198040 },	-- Sun-Baked Linens
								{ "o", 378474 },	-- Handwoven Basket
							},
							coords = {
								{ 48.9, 66.3, THALDRASZUS },
								{ 49.3, 67.5, THALDRASZUS },
							},
						}),
						objective(2, {	-- 0/40 Anesthetic Pollen
							providers = {
								{ "i", 198042 },	-- Anesthetic Pollen
								{ "o", 378780 },	-- Magnificent Flower
							},
							coord = { 49.2, 67.4, THALDRASZUS },
							cr = 193809,	-- Productive Pollinator
						}),
					},
				}),
				q(69934, {	-- Bleeding Hearts
					sourceQuests = {
						69933,	-- Curiosity's Price
						69932,	-- Every Life Counts
					},
					provider = { "n", 193538 },	-- Szareth
					coord = { 50.3, 67.7, THALDRASZUS },
					groups = {
						objective(5, {	-- 0/1 Abandoned Scroll
							providers = {
								{ "i", 198485 },	-- Abandoned Scroll
								{ "o", 379136 },	-- Abandoned Scroll
							},
							coord = { 52.9, 67.6, THALDRASZUS },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16398.07, {	-- Serene Dreams Spa
				q(72067, {	-- Relaxation Time!
					-- sourceQuests = {  },	--
					provider = { "n", 197986 },	-- Hot Springs Spa Promoter
					coord = { 48.1, 59.6, VALDRAKKEN },
					isBreadcrumb = true,	-- Probably?
				}),
				q(72246, {	-- Serene Dreams
					sourceQuests = { 72067 },	-- Relaxation Time!
					provider = { "n", 197670 },	-- Spa Concierge
					coord = { 40.4, 49.5, THALDRASZUS },
				}),
				q(70738, {	-- Good Reviews
					sourceQuests = { 72246 },	-- Serene Dreams
					provider = { "n", 194717 },	-- Xijan Thornpaw
					coord = { 40.5, 48.9, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/6 You-ga Students Rescued
							provider = { "n", 194808 },	-- Terrorized Spa Guest
							coord = { 41.4, 47.0, THALDRASZUS },
						}),
					},
				}),
				q(70741, {	-- Some Favorite Things
					-- sourceQuests = {  },	--
					provider = { "o", 381297 },	-- Misplaced Luggage
					coord = { 41.5, 47.5, THALDRASZUS },
				}),
				q(70740, {	-- Steam Cleaning
					sourceQuests = { 72246 },	-- Serene Dreams
					provider = { "n", 196160 },	-- Quilius
					coord = { 40.5, 48.9, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/12 Elementals Slain
							providers = {
								{ "n", 194937 },	-- Steam Scaulder
								{ "n", 197346 },	-- Mudgatu
								{ "n", 197413 },	-- Flame Blister
							},
							coords = {
								{ 41.2, 48.0, THALDRASZUS },
								{ 40.4, 45.2, THALDRASZUS },
								{ 41.4, 47.2, THALDRASZUS },
							},
						}),
					},
				}),
				q(70743, {	-- Precious Baby
					sourceQuests = {
						70738,	-- Good Reviews
						70740,	-- Steam Cleaning
					},
					provider = { "n", 194812 },	-- Cae'Ryn
					coord = { 40.5, 49.0, THALDRASZUS },
					groups = {
						objective(2, {	-- 0/1 Comfort Baby
							provider = { "n", 196194 },	-- Baby
							coord = { 38.8, 45.2, THALDRASZUS },
						}),
					},
				}),
				q(70744, {	-- Look at the Bones!
					sourceQuests = { 70743 },	-- Precious Baby
					provider = { "o", 381296 },	-- Horrible Mess
					coord = { 38.9, 45.3, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/10 Cleaned Messes
							provider = { "o", 381279 },	-- More Horrible Mess
							coord = { 38.9, 45.2, THALDRASZUS },
						}),
					},
				}),
				q(70745, {	-- Enforced Relaxation
					sourceQuests = { 70744 },	-- Look at the Bones!
					provider = { "n", 196160 },	-- Quilius
					coord = { 40.5, 48.9, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Vadne Bleakheart slain
							provider = { "n", 195764 },	-- Vadne Bleakheart
							coord = { 40.0, 49.0, THALDRASZUS },
						}),
						i(256429, {	-- Valdrakken Lamppost (DECOR!)
							timeline = { ADDED_11_2_7 },
						}),
					},
				}),
			}),
			header(HEADERS.AchCriteria, 16398.08, {	-- Misty Vale
				q(71024, {	-- Chaos and Commotion
					sourceQuests = { 66252 },	-- Reporting In
					provider = { "n", 189842 },	-- Captain Drine
					coord = { 56.0, 40.0, VALDRAKKEN },
					groups = {
						objective(5, {	-- 0/1 Saboteur's Map
							providers = {
								{ "i", 200273 },	-- Saboteur's Map
								{ "o", 381702 },	-- Dropped Page
							},
							coord = { 56.8, 44.5, VALDRAKKEN },
						}),
					},
				}),
				q(70837, {	-- Follow the Clues
					sourceQuests = { 71024 },	-- Chaos and Commotion
					provider = { "n", 196984 },	-- Investigator Erima
					coord = { 56.4, 43.8, VALDRAKKEN },
				}),
				q(70842, {	-- Detonation Locations
					sourceQuests = { 70837 },	-- Follow the Clues
					provider = { "n", 196416 },	-- Investigator Erima
					coord = { 42.7, 81.9, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Mistyvale Map: Training Grounds
							providers = {
								{ "i", 200461 },	-- Mistyvale Map: Training Grounds
								{ "o", 381739 },	-- Mistyvale Map
							},
							coord = { 43.4, 81.9, THALDRASZUS },
						}),
						objective(2, {	-- 0/1 Mistyvale Map: Butterfly Garden
							providers = {
								{ "i", 200462 },	-- Mistyvale Map: Butterfly Garden
								{ "o", 381740 },	-- Mistyvale Map
							},
							coord = { 44.3, 80.9, THALDRASZUS },
						}),
						objective(3, {	-- 0/1 Mistyvale Map: Black Market Auction House
							providers = {
								{ "i", 200463 },	-- Mistyvale Map: Black Market Auction House
								{ "o", 381741 },	-- Mistyvale Map
							},
							coord = { 43.5, 81.1, THALDRASZUS },
						}),
						i(200463),	-- Mistyvale Map: Black Market Auction House
						i(200462),	-- Mistyvale Map: Butterfly Garden
						i(200461),	-- Mistyvale Map: Training Grounds
					},
				}),
				q(70838, {	-- Rebels With a Cause
					sourceQuests = { 70837 },	-- Follow the Clues
					provider = { "n", 196416 },	-- Investigator Erima
					coord = { 42.7, 81.9, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/10 Slay Rebels and Primalists
							providers = {
								{ "n", 193948 },	-- Mistyvale Mauler
								{ "n", 193970 },	-- Mistyvale Mauler
								{ "n", 193969 },	-- Mistyvale Firestarter
								{ "n", 193973 },	-- Mistyvale Splashcaster
								{ "n", 197185 },	-- Primalist Recruiter
							},
						}),
					},
				}),
				q(70843, {	-- Ruin The Runestones
					sourceQuests = { 70837 },	-- Follow the Clues
					provider = { "n", 196464 },	-- Unfinished Runestone
					coord = { 43.6, 81.0, THALDRASZUS },
				}),
				q(70850, {	-- Maldra's in Hot Water
					sourceQuests = {
						70842,	-- Detonation Locations
						70838,	-- Rebels With a Cause
						70843,	-- Ruin The Runestones
					},
					provider = { "n", 196432 },	-- Investigator Erima
					coord = { 42.6, 78.8, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Orian Darkwater slain
							provider = { "n", 196457 },	-- Orian Darkwater
							coord = { 42.8, 80.0, THALDRASZUS },
						}),
					},
				}),
				q(70873, {	-- Chasing Waterfalls
					sourceQuests = { 70850 },	-- Maldra's in Hot Water
					provider = { "n", 196562 },	-- Maldra Flametongue
					coord = { 42.7, 78.8, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/35 Fallingwater Mote
							provider = { "i", 200087 },	-- Fallingwater Mote
							crs = {
								196467,	-- Serene Fallingwater
								196469,	-- Animate Splash
							},
						}),
					},
				}),
				q(70874, {	-- To Breach a Fire Wall
					sourceQuests = { 70873 },	-- Chasing Waterfalls
					provider = { "n", 196562 },	-- Maldra Flametongue
					coord = { 42.7, 78.8, THALDRASZUS },
				}),
				q(70876, {	-- Fracture Foci
					sourceQuests = { 70874 },	-- To Breach a Fire Wall
					provider = { "n", 196566 },	-- Investigator Erima
					coord = { 42.4, 78.9, THALDRASZUS },
				}),
				q(70878, {	-- Ring of Fire
					sourceQuests = { 70874 },	-- To Breach a Fire Wall
					provider = { "n", 196608 },	-- Maldra Flametongue
					coord = { 42.3, 78.9, THALDRASZUS },
					groups = {
						objective(2, {	-- 0/1 Protect Maldra Flametongue
							provider = { "n", 196599 },	-- Magmaticus
							coord = { 44.6, 78.0, THALDRASZUS },
						}),
					},
				}),
				q(70875, {	-- Worst of the Worst
					sourceQuests = { 70874 },	-- To Breach a Fire Wall
					provider = { "n", 196566 },	-- Investigator Erima
					coord = { 42.4, 78.9, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/3 Slay Rebels
							providers = {
								{ "n", 196624 },	-- Mistyvale Stonecarver
								{ "n", 196634 },	-- Mistyvale Insurgent
							},
							coords = {
								{ 43.6, 78.2, THALDRASZUS },
								{ 44.6, 78.4, THALDRASZUS },
							},
						}),
						objective(2, {	-- 0/4 Slay Elementals
							providers = {
								{ "n", 196600 },	-- Blazing Ember
								{ "n", 196618 },	-- Shalescrap Fragment
								{ "n", 196601 },	-- Incendiary Goo
								{ "n", 197906 },	-- Flickering Ember
							},
						}),
					},
				}),
				q(70879, {	-- Report on the Rebels
					sourceQuests = {
						70876,	-- Fracture Foci
						70878,	-- Ring of Fire
						70875,	-- Worst of the Worst
					},
					provider = { "n", 196566 },	-- Investigator Erima
					coord = { 42.4, 78.9, THALDRASZUS },
				}),
			}),
			header(HEADERS.Achievement, 17734, {	-- Active Listening Skills
				timeline = { ADDED_10_1_0 },
				groups = {
					q(72411, {	-- Cause Without a Rebel
						-- sourceQuests = {  },	--
						provider = { "n", 189842 },	-- Captain Drine
						coord = { 56.5, 40.1, VALDRAKKEN },
					}),
					q(72412, {	-- Explosive Interruption
						sourceQuests = { 72411 },	-- Cause Without a Rebel
						provider = { "n", 200754 },	-- Captain Drine
						coord = { 55.5, 33.8, VALDRAKKEN },
					}),
					q(72413, {	-- Irreconcilable Differences
						sourceQuests = { 72412 },	-- Explosive Interruption
						provider = { "n", 199397 },	-- Investigator Erima
						coord = { 46.4, 50.8, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/1 Agitator Zoralek slain
								provider = { "n", 199305 },	-- Agitator Zoralek
								coord = { 44.0, 52.6, THALDRASZUS },
							}),
							objective(2, {	-- 0/1 Rebel Detonator
								provider = { "i", 204407 },	-- Rebel Detonator
								coord = { 44.0, 52.6, THALDRASZUS },
								cr = 199305,	-- Agitator Zoralek
							}),
						},
					}),
					q(72414, {	-- Know Prisoners!
						sourceQuests = { 72412 },	-- Explosive Interruption
						provider = { "n", 199396 },	-- Maldra Flametongue
						coord = { 46.3, 50.7, VALDRAKKEN },
						groups = {
							objective(1, {	-- 0/8 Rebels captured
								provider = { "i", 202855 },	-- Maldra's Ring of Elemental Binding
							}),
							i(202855),	-- Maldra's Ring of Elemental Binding
						},
					}),
					q(72415, {	-- Rebel Rousing Writings
						sourceQuests = { 72412 },	-- Explosive Interruption
						provider = { "n", 199396 },	-- Maldra Flametongue
						coord = { 46.3, 50.7, VALDRAKKEN },
						groups = {
							objective(2, {	-- 0/1 The Dragonkin Voice 4: Might & Right
								providers = {
									{ "i", 202698 },	-- The Dragonkin Voice 4: Might & Right
									{ "o", 386630 },	-- Rebel Writings
								},
							}),
							objective(3, {	-- 0/1 The Dragonkin Voice 2: 100 Centuries Abandoned
								providers = {
									{ "i", 202699 },	-- The Dragonkin Voice 2: 100 Centuries Abandoned
									{ "o", 386628 },	-- Rebel Writings
								},
							}),
							objective(4, {	-- 0/1 The Dragonkin Voice 3: 100 Centuries Independent
								providers = {
									{ "i", 202700 },	-- The Dragonkin Voice 3: 100 Centuries Independent
									{ "o", 386629 },	-- Rebel Writings
								},
							}),
							objective(5, {	-- 0/1 The Dragonkin Voice 5: The Rebel Code
								providers = {
									{ "i", 202701 },	-- The Dragonkin Voice 5: The Rebel Code
									{ "o", 386631 },	-- Rebel Writings
								},
							}),
							objective(6, {	-- 0/1 The Dragonkin Voice 1: A Dragonkin's Worth
								providers = {
									{ "i", 202702 },	-- The Dragonkin Voice 1: A Dragonkin's Worth
									{ "o", 385002 },	-- Rebel Writings
								},
							}),
							i(202702),	-- The Dragonkin Voice 1: A Dragonkin's Worth
							i(202699),	-- The Dragonkin Voice 2: 100 Centuries Abandoned
							i(202700),	-- The Dragonkin Voice 3: 100 Centuries Independent
							i(202698),	-- The Dragonkin Voice 4: Might & Right
							i(202701),	-- The Dragonkin Voice 5: The Rebel Code
						},
					}),
					q(72416, {	-- Temporary Accommodations
						sourceQuests = {
							72413,	-- Irreconcilable Differences
							72414,	-- Know Prisoners!
							72415,	-- Rebel Rousing Writings
						},
						provider = { "n", 199396 },	-- Maldra Flametongue
						coord = { 46.3, 50.7, THALDRASZUS },
					}),
					q(72417, {	-- Persistent Dissidents
						sourceQuests = { 72416 },	-- Temporary Accommodations
						provider = { "n", 199382 },	-- Alexstrasza the Life-Binder
						coord = { 38.8, 52.5, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/5 Rebel Dissident Interviewed
								providers = {
									{ "n", 201113 },	-- Steelcliff Dissident
									{ "n", 201112 },	-- Steelcliff Dissident
									{ "n", 201111 },	-- Steelcliff Dissident
									{ "n", 201130 },	-- Steelcliff Dissident
									{ "n", 201131 },	-- Steelcliff Dissident
								},
							}),
						},
					}),
					q(72418, {	-- Solicited Opinions
						sourceQuests = { 72417 },	-- Persistent Dissidents
						provider = { "n", 201211 },	-- Alexstrasza the Life-Binder
						coord = { 38.8, 52.5, THALDRASZUS },
					}),
					q(72419, {	-- Cleaning up the Cliffraff
						sourceQuests = { 72418 },	-- Solicited Opinions
						provider = { "n", 200788 },	-- Captain Drine
						coord = { 38.8, 52.6, THALDRASZUS },
					}),
					q(72422, {	-- Stop the Presses
						sourceQuests = { 72419 },	-- Cleaning up the Cliffraff
						provider = { "n", 199391 },	-- Maldra Flametongue
						coord = { 46.4, 55.9, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Belaphon confronted
								provider = { "i", 203390 },	-- Maldra's Ring of Elemental Binding
							}),
							i(203390),	-- Maldra's Ring of Elemental Binding
						},
					}),
					q(72421, {	-- The Quill to Power
						sourceQuests = { 72419 },	-- Cleaning up the Cliffraff
						provider = { "n", 199391 },	-- Maldra Flametongue
						coord = { 46.4, 55.9, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/6 Quills apprehended
								provider = { "n", 199624 },	-- Enchanted Quill
								coord = { 45.6, 56.6, THALDRASZUS },
							}),
						},
					}),
					q(72420, {	-- Wreckonciliation
						sourceQuests = { 72419 },	-- Cleaning up the Cliffraff
						provider = { "n", 199301 },	-- Investigator Erima
						coord = { 46.4, 55.9, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/12 Rebels informed of coming changes
								provider = { "i", 203383 },	-- Notes on Dragonkin Equality
							}),
							i(203383),	-- Notes on Dragonkin Equality
						},
					}),
					q(75230, {	-- Reconcilable Dissidents
						sourceQuests = {
							72422,	-- Stop the Presses
							72421,	-- The Quill to Power
							72420,	-- Wreckonciliation
						},
						provider = { "n", 200839 },	-- Alexstrasza the Life-Binder
						coord = { 76.8, 33.5, VALDRAKKEN },
						groups = {
							ach(17734),	-- Active Listening Skills
							title(498),	-- <Name> the Reconciler
						},
					}),
				},
			}),
			header(HEADERS.Quest, 70377, {	-- Derelict Fashion
				q(70377, {	-- Derelict Fashion
					description = "Drops from Mudgatu.",
					qs = 200586,	-- Derelict Sunglasses (QS!)
					coord = { 40.6, 45.4, THALDRASZUS },
				}),
				q(72270, {	-- HQT for talking to Zeldis after 'Derelict Fashion' (70377)
					name = "Talk to Zeldis",
					sourceQuests = { 70377 },	-- Derelict Fashion
					provider = { "n", 198062 },	-- Zeldis
					coord = { 39.6, 48.4, THALDRASZUS },
				}),
				q(72351, {	-- HQT for talking to Zeldis again (70377)
					name = "Talk to Zeldis again",
					sourceQuests = { 72270 },	-- HQT for talking to Zeldis after 'Derelict Fashion' (70377)
					provider = { "n", 198062 },	-- Zeldis
					coord = { 39.3, 46.8, THALDRASZUS },
				}),
				q(72352, {	-- HQT for moving closer to Sneaky Mud Mask npc
					name = "Move closer to Sneaky Mud Mask",
					sourceQuests = { 72351 },	-- HQT for talking to Zeldis again (70377)
					provider = { "n", 198590 },	-- Sneaky Mud Mask
					coord = { 38.6, 46.4, THALDRASZUS },
				}),
				q(72060, {	-- Special Treatment
					sourceQuests = { 72352 },	-- HQT for moving closer to Sneaky Mud Mask npc
					provider = { "n", 198590 },	-- Sneaky Mud Mask
					coord = { 38.6, 46.4, THALDRASZUS },
					qi = 198818,	-- Sneaky Mud Mask (PQI!)
					groups = {
						i(200872),	-- Living Mud Mask (PET!)
					},
				}),
			}),
			header(HEADERS.Achievement, 16323, {	-- Fragments of History
				q(70204, {	-- Golden Claw
					sourceQuests = { 70231 },	-- Dialogue with Emilia Bellocq
					qs = 198540,	-- Golden Claw (QS!)
					coord = { 38.8, 45.01, THALDRASZUS },
				}),
				q(70805, {	-- Precious Stone Fragment
					sourceQuests = { 70231 },	-- Dialogue with Emilia Bellocq
					qs = 199893,	-- Precious Stone Fragments (QS!)
					coord = { 57.1, 64.6, THALDRASZUS },
				}),
			}),
			header(HEADERS.Quest, 76423, {	-- No Limits
				icon = 5205847,
				timeline = { ADDED_10_1_7 },
				groups = {
					q(76423, {	-- No Limits
						qgs = {
							208035,	-- Chromie
							206086,	-- Chromie
						},
						coords = {
							{ 60.9, 40.0, VALDRAKKEN },
							{ 59.3, 81.5, THALDRASZUS },
						},
					}),
					q(77417, {	-- What Makes an Infinite
						sourceQuests = { 76423 },	-- No Limits
						provider = { "n", 207106 },	-- Nozdormu
						coord = { 65.5, 80.2, THALDRASZUS },
					}),
					q(76407, {	-- Not Today, Fate
						sourceQuests = { 77417 },	-- What Makes an Infinite
						provider = { "n", 207106 },	-- Nozdormu
						coord = { 65.5, 80.2, THALDRASZUS },
						groups = {
							objective(1, {	-- 0/1 Time Rift used
								provider = { "o", 403931 },	-- Time Rift
								coord = { 65.5, 80.2, THALDRASZUS },
							}),
							objective(3, {	-- 0/1 Help Eternus unpause time
								provider = { "n", 209086 },	-- Unpause Focus
							}),
						},
					}),
					q(76419, {	-- Violence Will Solve It
						sourceQuests = { 76407 },	-- Not Today, Fate
						provider = { "n", 207634 },	-- Eternus
						coord = { 37.5, 83.6, TANARIS },
						groups = {
							objective(3, {	-- 0/1 Vexemia confronted
								provider = { "n", 206967 },	-- Vexemia
							}),
							objective(4, {	-- 0/1 Watch Eternus pause time
								provider = { "n", 207634 },	-- Eternus
							}),
						},
					}),
					q(76420, {	-- Butterfly Effects
						sourceQuests = { 76419 },	-- Violence Will Solve It
						provider = { "n", 207634 },	-- Eternus
						coord = { 37.9, 83.2, TANARIS },
						groups = {
							objective(3, {	-- 0/6 Quickened Sand
								provider = { "i", 208099 },	-- Quickened Sand
								crs = {
									208558,	-- Timeline Fragment
									208561,	-- Timeline Fracture
								},
							}),
							objective(4, {	-- 0/4 Invulnerable Hourglass placed
								provider = { "o", 403957 },	-- Invulnerable Hourglass
							}),
						},
					}),
					q(76421, {	-- The Fate We Make
						sourceQuests = { 76420 },	-- Butterfly Effects
						provider = { "n", 207634 },	-- Eternus
						coord = { 37.4, 83.6, TANARIS },
						groups = {
							objective(3, {	-- 0/1 Ask Eternus to stop pausing
								provider = { "n", 207634 },	-- Eternus
							}),
							objective(5, {	-- 0/1 Moraidormi investigated
								provider = { "n", 208002 },	-- Moraidormi
							}),
						},
					}),
					q(76422, {	-- Infinity and Beyond
						sourceQuests = { 76421 },	-- The Fate We Make
						provider = { "n", 206971 },	-- Nozdormu
						coord = { 37.7, 83.2, TANARIS },
						groups = {
							objective(1, {	-- 0/1 Time Rift used
								provider = { "o", 403949 },	-- Time Rift
							}),
							objective(2, {	-- 0/1 Speak with Chromie
								provider = { "n", 208035 },	-- Chromie
								coord = { 65.4, 80.4, THALDRASZUS },
							}),
							iensemble(210024, {	-- Ensemble: Temporal Burdens
								extraTransmogSetSpells = {
									424247,	-- Ensemble: Temporal Burdens
								},
							}),
						},
					}),
				},
			}),
			------ Miscellaneous ------
			q(67093, {	-- An Anomalous Shrine
				sourceQuests = { 65962 },	-- The Never-Final Countdown
				provider = { "n", 192543 },	-- Archivist Areniel
				coord = { 60.3, 81.9, THALDRASZUS },
				groups = {
					objective(1, {	-- 0/1 Ancient Timekeeper slain
						provider = { "n", 192516 },	-- Ancient Timekeeper
						coord = { 59.4, 74.4, THALDRASZUS },
					}),
					objective(3, {	-- 0/1 Echo of Duty
						providers = {
							{ "i", 194687 },	-- Echo of Duty
							{ "o", 377918 },	-- Cache of the Timeless One
						},
						coord = { 59.5, 71.9, THALDRASZUS },
					}),
					i(195218),	-- Highfather's Burden
					i(195215),	-- Highfather's Cover
					i(195216),	-- Highfather's Guard
					i(195217),	-- Highfather's Legacy
				},
			}),
			q(67154, {	-- Entropic Remnants
				sourceQuests = { 65962 },	-- The Never-Final Countdown
				provider = { "n", 192543 },	-- Archivist Areniel
				coord = { 60.3, 81.9, THALDRASZUS },
				groups = {
					objective(1, {	-- 0/8 Vitrified Sand
						provider = { "i", 199064 },	-- Vitrified Sand
					}),
				},
			}),
			q(66929, {	-- Gotta Collect Them All
				provider = { "n", 191414 },	-- Yumadormu
				coord = { 59.7, 43.6, THALDRASZUS },
				groups = {
					objective(2, {	-- 0/30 Waterlogged Card
						providers = {
							{ "i", 194033 },	-- Waterlogged Card
							{ "o", 377447 },	-- Waterlogged Cards
						},
						coord = { 59.9, 43.8, THALDRASZUS },
						cr = 192684,	-- Ravenous Riversnapper
					}),
				},
			}),
			q(67167, {	-- It's Time To Duel!
				sourceQuests = { 66929 },	-- Gotta Collect Them All
				provider = { "n", 191414 },	-- Yumadormu
				coord = { 60.7, 43.3, THALDRASZUS },
				groups = {
					objective(1, {	-- 0/8 Talk to Freshscales about Hearthstone
						providers = {
							{ "n", 192857 },	-- Dracthyr Freshscale
							{ "n", 198165 },	-- Dracthyr Freshscale <Hearthstone Club>
						},
						coords = {
							{ 60.2, 41.6, THALDRASZUS },
							{ 60.6, 43.2, THALDRASZUS },
						},
					}),
				},
			}),
			q(72519, {	-- Temporal Two-ning
				sourceQuests = { 66032 },	-- Return to the Present
				provider = { "n", 186931 },	-- Nozdormu
				coord = { 60.0, 82.4, THALDRASZUS },
			}),
			q(67178, {	-- White Eyes, Blue Dragon
				sourceQuests = { 67167 },	-- It's Time To Duel!
				provider = { "n", 192733 },	-- Professor Dromokdormi
				coord = { 58.1, 40.4, THALDRASZUS },
				groups = {
					objective(2, {	-- 0/1 Help Yumadormu defeat Setogosa
						providers = {
							{ "n", 193041 },	-- Setogosa
							{ "n", 196943 },	-- Cool Stuff Goes Here
							{ "n", 197657 },	-- Kalecgos <Summoned Card>
						},
						coords = {
							{ 59.6, 43.4, THALDRASZUS },
							{ 58.2, 41.2, THALDRASZUS },
						},
					}),
				},
			}),
			n(BONUS_OBJECTIVES, {
				q(72114, {	-- Acrosoth
					provider = { "n", 193243 },	-- Acrosoth
					coord = { 39.0, 78.0, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Acrosoth slain
							provider = { "n", 193243 },	-- Acrosoth
							coord = { 40.6, 74.6, THALDRASZUS },
						}),
					},
				}),
				q(69873, {	-- Henlare
					provider = { "n", 193229 },	-- Henlare
					coord = { 55.6, 77.4, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Henlare slain
							provider = { "n", 193229 },	-- Henlare
							coord = { 55.6, 77.2, THALDRASZUS },
						}),
					},
				}),
				q(72116, {	-- Liskron the Dazzling
					provider = { "n", 193273 },	-- Liskron the Dazzling
					coord = { 36.4, 72.8, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Liskron the Dazzling slain
							provider = { "n", 193273 },	-- Liskron the Dazzling
							coord = { 36.6, 72.8, THALDRASZUS },
						}),
					},
				}),
				q(69967, {	-- Lookout Mordren
					provider = { "n", 193668 },	-- Lookout Mordren
					coord = { 36.8, 85.6, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 Lookout Mordren slain
							provider = { "n", 193668 },	-- Lookout Mordren
							coord = { 36.8, 85.6, THALDRASZUS },
						}),
					},
				}),
				q(69976, {	-- Phenran
					provider = { "n", 193688 },	-- Phenran
					coord = { 59.8, 61.0, THALDRASZUS },
					isDaily = true,
					groups = {
						objective(1, {	-- 0/1 Phenran slain
							provider = { "n", 193688 },	-- Phenran
							coord = { 60.6, 61.4, THALDRASZUS },
						}),
					},
				}),
				q(70986, {	-- Private Shikzar
					provider = { "n", 193127 },	-- Private Shikzar
					coord = { 37.6, 84.7, THALDRASZUS },
				}),
				qNYI(72806, {	-- Pleasant Alpha
					provider = { "n", 193130 },	-- Pleasant Alpha
					coord = { 37.8, 79.2, THALDRASZUS },
				}),
				q(72121, {	-- The Great Shellkhan
					provider = { "n", 191305 },	-- The Great Shellkhan
					coord = { 38.4, 68.2, THALDRASZUS },
					groups = {
						objective(1, {	-- 0/1 The Great Shellkhan slain
							provider = { "n", 191305 },	-- The Great Shellkhan
							coord = { 38.4, 68.2, THALDRASZUS },
						}),
					},
				}),
				-- NO BONUS OBJECTIVE?
				-- Enraged Sprout
				-- Goremaul the Gluttonous
				-- Innumerable Ruination
				-- Razk'vex the Untamed
				-- The Weeping Vilomah
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(THALDRASZUS, {
			n(QUESTS, {
				q(67030),	-- Unlocks access to Adventure Mode within the Dragon Isles (spellID 393788 & 377069)
				q(72366, {name = "Dragonflight Campaign Completed [Account]"}),	-- triggered after completing 'Moving On' (questID 66221)
				q(72369, {repeatable = true}),	-- flags complete while 'Aiding the Accord' is active/completed
				q(72084),	-- Triggers during 'The Fog of Battle' (questID 66246) (spellID 392476)
				q(72110),	-- when delivering Gleamfish to spawn 'The Great Shellkhan' (spellID 392694)
				q(72125),	-- Triggers during 'Tying Things Together' (questID 66248) (spellID 392925)
				-- During Solicited Opinions (72418)
				q(75199, {timeline = {ADDED_10_1_0}}),	-- Solicited Opinions question 3 answer 3
				q(75198, {timeline = {ADDED_10_1_0}}),	-- Solicited Opinions question 3 answer 2
				q(75197, {timeline = {ADDED_10_1_0}}),	-- Solicited Opinions question 3 answer 1
				q(75196, {timeline = {ADDED_10_1_0}}),	-- Solicited Opinions question 2 answer 3
				q(75195, {timeline = {ADDED_10_1_0}}),	-- Solicited Opinions question 2 answer 2
				q(75194, {timeline = {ADDED_10_1_0}}),	-- Solicited Opinions question 2 answer 1
				q(75193, {timeline = {ADDED_10_1_0}}),	-- Solicited Opinions question 1 answer 3
				q(75192, {timeline = {ADDED_10_1_0}}),	-- Solicited Opinions question 1 answer 2
				q(75191, {timeline = {ADDED_10_1_0}}),	-- Solicited Opinions question 1 answer 1
				------ Stay awhile and listen ------
				hqt(73960),	-- Stay awhile and listen (spellID 406027)
				-- 10.1.7
				-- Nozdormu & Eternus
				q(77422, {timeline = {ADDED_10_1_7}}),	-- qID 76407 - Timeport to Tanaris (spellID 414260)
				q(77612, {timeline = {ADDED_10_1_7}}),	-- Dialog option 1 during qID 76421 - (spellID 419463 - Option 1 [DNT])
				q(77613, {timeline = {ADDED_10_1_7}}),	-- Dialog option 2 during qID 76421 - <Well, your way hasn't worked so far...> - (spellID 419464 - Option 2 [DNT])
				q(77614, {timeline = {ADDED_10_1_7}}),	-- Dialog option 3 during qID 76421 - (spellID 419466 - Option 3 [DNT])
				-- q(78173, {timeline = {ADDED_10_1_7}}),	-- Ensemble: Temporal Burdens (itemID 210024) (spellID 424097) (automated)
				-- q(78191, {timeline = {ADDED_10_1_7}}),	-- Ensemble: Temporal Burdens (itemID 210024) (spellID 424247) (automated)
			}),
		}),
	}),
}));
