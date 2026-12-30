-------------------------------------------------------------------
--      E X P A N S I O N   F E A T U R E S    M O D U L E       --
-------------------------------------------------------------------

-- Descriptions used by this file.
local NAIGTAL_IS_A_WORLD_OF_GIANT_MUSHROOMS_RICH_DESCRIPTION = createLocalizationString({
	readable = "Naigtal, is a world of giant mushrooms, rich in arcane energy, covered in vast oceans w...",
	constant = "NAIGTAL_IS_A_WORLD_OF_GIANT_MUSHROOMS_RICH_DESCRIPTION",
	export = true,
	text = {
		en = "Naigtal, is a world of giant mushrooms, rich in arcane energy, covered in vast oceans with ley lines running beneath them. The Azerothian forces on Naigtal during the War of Light and Shadow presume the natives to have been wiped out by the Legion.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "奈格塔尔是一个遍布巨型蘑菇的世界，充盈着奥术能量，浩瀚的海洋覆盖地表，魔网在海底流淌。在光与影之战期间，驻守奈格塔尔的艾泽拉斯部队推测当地原住民已被燃烧军团消灭殆尽。",
		-- TODO: tw = "",
	},
});
local PATROLS_UP_AND_DOWN_THE_CENTRAL_ROAD_DESCRIPTION = createLocalizationString({
	readable = "Patrols up and down the central road.",
	constant = "PATROLS_UP_AND_DOWN_THE_CENTRAL_ROAD_DESCRIPTION",
	export = true,
	text = {
		en = "Patrols up and down the central road.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在中央道路上来回巡逻。",
		-- TODO: tw = "",
	},
});
local ROAMS_AROUND_THE_AREA_DESCRIPTION = createLocalizationString({
	readable = "Roams around the area.",
	constant = "ROAMS_AROUND_THE_AREA_DESCRIPTION",
	export = true,
	text = {
		en = "Roams around the area.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在该区域四处游荡。",
		-- TODO: tw = "",
	},
});
local FEED_THE_SLEEPY_MANDRAKE_DIFFERENT_REDCAP_MUSHROOMS_FROM_DESCRIPTION = createLocalizationString({
	readable = "Feed the Sleepy Mandrake 5 different Redcap Mushrooms from Naigtal to wake it up and be...",
	constant = "FEED_THE_SLEEPY_MANDRAKE_DIFFERENT_REDCAP_MUSHROOMS_FROM_DESCRIPTION",
	export = true,
	text = {
		en = "Feed the Sleepy Mandrake 5 different Redcap Mushrooms from Naigtal to wake it up and become your pet.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "给沉睡的曼德拉草喂食 5 种不同的奈格塔尔红帽蘑菇，将其唤醒并让它成为你的宠物。",
		-- TODO: tw = "",
	},
});
local SPAWNS_RANDOMLY_IN_VILALDOUN_CAVE_DESCRIPTION = createLocalizationString({
	readable = "Spawns randomly in Vilaldoun cave.",
	constant = "SPAWNS_RANDOMLY_IN_VILALDOUN_CAVE_DESCRIPTION",
	export = true,
	text = {
		en = "Spawns randomly in Vilaldoun cave.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在维拉尔敦洞穴中随机生成。",
		-- TODO: tw = "",
	},
});

root(ROOTS.ExpansionFeatures, expansion(EXPANSION.MID, {
	n(SHOWDOWN, {
		timeline = { ADDED_12_0_7 },
		groups = {
			m(NAIGTAL, {
				description = NAIGTAL_IS_A_WORLD_OF_GIANT_MUSHROOMS_RICH_DESCRIPTION,
				icon = 775461,
				cr = 264322,	-- Greater Void Portal
				coord = { 51.4, 71.3, MAP.MIDNIGHT.VOIDSTORM },
				maps = {
					2646,	-- Vilaldoun
				},
				groups = {
					n(ACHIEVEMENTS, {
						ach(63385),	-- A Hal'hadar Walks into a Swamp
						ach(62904),	-- Climate Strange: Naigtal
						ach(62919),	-- Heroic Climate Strange: Naigtal
						ach(62883),	-- Showdown Slugger: Naigtal
						ach(62882),	-- Showdown Success: Naigtal
					}),
					-- Previous zhTW text:
					-- tw = "Manaforge Translocators",
					n(createHeader({
						readable = "Manaforge Translocators",
						icon = 6654410,
						text = {
							en = "Manaforge Translocators",
							--de = "Manaforge Translocators",
							--es = "Manaforge Translocators",
							--mx = "Manaforge Translocators",
							--fr = "Manaforge Translocators",
							--it = "Manaforge Translocators",
							--ko = "Manaforge Translocators",
							--pt = "Manaforge Translocators",
							--ru = "Manaforge Translocators",
							cn = "法力熔炉传送器",
							tw = "法力熔爐移位裝置",
						},
						description = {
							en = "Manaforge Translocators are teleporters used to instantly move around Naigtal.",
							-- TODO: de = "",
							-- TODO: es = "",
							-- TODO: mx = "",
							-- TODO: fr = "",
							-- TODO: it = "",
							-- TODO: ko = "",
							-- TODO: pt = "",
							-- TODO: ru = "",
							cn = "法力熔炉传送器是一种传送装置，可让你在奈格塔尔各地瞬间移动。",
							tw = "法力熔爐移位裝置是可讓你在奈格塔各處瞬間移動的傳送裝置。",
						},
					}), {
						groups = sharedData({
							sourceQuest = 96809,	-- Exterior Manaforge Translocator
						}, {
							fp(3280, {	-- Extraction Coast
								coord = { 32.3, 46.1, NAIGTAL },
								cr = 266519,	-- Manaforge Translocator
							}),
							fp(3279, {	-- Nexus Port
								coord = { 55.0, 47.0, NAIGTAL },
								cr = 266518,	-- Manaforge Translocator
							}),
							fp(3278, {	-- Sporeforge
								coord = { 77.3, 42.9, NAIGTAL },
								cr = 266517,	-- Manaforge Translocator
							}),
							fp(3277, {	-- Umbral Base Camp
								coord = { 46.7, 82.9, NAIGTAL },
								cr = 266515,	-- Manaforge Translocator
							}),
						}),
					}),
					n(QUESTS, {
						q(96052, {	-- Through the Mana Rift
							sourceQuest = 96708,	-- To the Voidstorm and Beyond!
							qg = 263480,	-- Riftblade Maella
							coord = { 51.6, 71.1, MAP.MIDNIGHT.VOIDSTORM },
						}),
						q(96054, {	-- Surveying the Mana-Bog
							sourceQuest = 96052,	-- Through the Mana Rift
							qg = 264024,	-- Riftblade Maella
							coord = { 48.1, 81.1, NAIGTAL },
							groups = {
								objective(1, {	-- 0/1 Speak to Allari the Souleater
									provider = { "n", 263989 },	-- Allari the Souleater <Illidari>
									coord = { 44.8, 75.8, NAIGTAL },
								}),
							},
						}),
						q(97256, {	-- Knocking Off the Top (Heroic!)
							sourceQuests = {
								96052,	-- Through the Mana Rift (Naigtal)
								96051,	-- Through the Cold Rift (Val)
							},
							sourceQuestNumRequired = 1,
							qgs = {
								264879,	-- Decimus
								265303,	-- Decimus
							},
							coords = {
								{ 48.2, 81.2, NAIGTAL },
								{ 48.5, 81.9, NAIGTAL },
								{ 60.0, 22.1, VAL },
							},
							groups = appendGroups(sharedData({ modID = 6 }, {
								-- Mythic appearances
								i(276794),	-- Archmage's Cord of Light
								i(276792),	-- Belt of the Illidari Vanguard
								i(276788),	-- Kifaan's Spare Bindings
								i(276789),	-- Lightveil Watcher's Vambraces
								i(276793),	-- Longshot's Fletched Girdle
								i(276787),	-- Reinforced Expedition Bands
								i(276799),	-- Riftstalker's Shade Cloak
								i(276790),	-- Runed Illidari Wraps
								i(276791),	-- Tala'saan's Training Belt
								-- Automatically rewards all Normal version appearances
								i(276794, {modID = 3 }),	-- Archmage's Cord of Light
								i(276792, {modID = 3 }),	-- Belt of the Illidari Vanguard
								i(276788, {modID = 3 }),	-- Kifaan's Spare Bindings
								i(276789, {modID = 3 }),	-- Lightveil Watcher's Vambraces
								i(276793, {modID = 3 }),	-- Longshot's Fletched Girdle
								i(276787, {modID = 3 }),	-- Reinforced Expedition Bands
								i(276799, {modID = 3 }),	-- Riftstalker's Shade Cloak
								i(276790, {modID = 3 }),	-- Runed Illidari Wraps
								i(276791, {modID = 3 }),	-- Tala'saan's Training Belt
							}), {
								objective(1, {	-- 0/4 Void Commander's Emblem
									provider = { "i", 277554 },	-- Void Commander's Emblem
									coord = { 77.1, 70.8, NAIGTAL },
									cr = 260875,	-- Nexus-Captain Leth'ir
								}),
							}),
						}),
						q(97072, {	-- A Swampy Welcome to Naigtal
							sourceQuest = 96054,	-- Surveying the Mana-Bog
							qg = 264028,	-- Commander Tala'saan
							coord = { 70.8, 62.2, NAIGTAL },
							groups = {
								objective(1, {	-- 0/1 Use the Lightveil Recall Beacon to return to Camp
									provider = { "i", 276372 },	-- Lightveil Recall Beacon
								}),
								i(276371),	-- Lightveil Recall Beacon (TOY!)
							},
						}),
						hqt(97293, {	-- Stay awhile and listen: Riftblade Maella
							sourceQuest = 96052,	-- Through the Mana Rift
							name = "Stay awhile and listen: Riftblade Maella",
							qg = 264024,	-- Riftblade Maella
							coord = { 48.5, 82.1, NAIGTAL },
						}),
						q(96744, {	-- Bouncy Mushrooms
							sourceQuest = 96054,	-- Surveying the Mana-Bog
							qg = 265559,	-- Kifaan
							coord = { 47.7, 81.2, NAIGTAL },
							groups = {
								objective(2, {	-- 0/3 Canopy Specimen
									provider = { "i", 275256 },	-- Canopy Specimen
									crs = {
										265791,	-- Sporeray Elder
										265792,	-- Sporeray Hunter
										265795,	-- Redcap Lasher
									},
								}),
							},
						}),
						q(96745, {	-- Aerospores
							sourceQuest = 96744,	-- Bouncy Mushrooms
							qg = 265559,	-- Kifaan
							coord = { 47.7, 81.2, NAIGTAL },
						}),
						q(96845, {	-- The Grappler
							sourceQuest = 96745,	-- Aerospores
							qg = 265581,	-- Zuronar <Lightveil Artificer>
							coord = { 48.1, 83.2, NAIGTAL },
						}),
						q(96472, {	-- The Nexus-Captain
							sourceQuest = 96054,	-- Surveying the Mana-Bog
							qg = 264028,	-- Commander Tala'saan
							coord = { 70.8, 62.2, NAIGTAL },
							groups = {
								objective(1, {	-- 0/1 Nexus-Captain Leth'ir slain
									provider = { "n", 260875 },	-- Nexus-Captain Leth'ir
									coord = { 77.1, 70.8, NAIGTAL },
								}),
							},
						}),
						q(96534, {	-- Preparing for Threats
							sourceQuest = 96054,	-- Surveying the Mana-Bog
							qg = 265558,	-- Veraan
							coord = { 47.9, 81.4, NAIGTAL },
							groups = {
								objective(1, {	-- 0/1 Ethereal Bandage
									provider = { "i", 274772 },	-- Ethereal Bandage
								}),
							},
						}),
						q(96809, {	-- Exterior Manaforge Translocator
							sourceQuest = 96054,	-- Surveying the Mana-Bog
							qg = 265559,	-- Kifaan
							coord = { 47.7, 81.2, NAIGTAL },
						}),
						q(96567, {	-- Data Decryption Disaster
							sourceQuest = 97072,	-- A Swampy Welcome to Naigtal
							qg = 266034,	-- Archmage Y'mera
							coord = { 47.8, 82.0, NAIGTAL },
							groups = {
								objective(1, {	-- 0/3 Decrypted Intel Sphere
									provider = { "i", 275686 },	-- Decrypted Intel Sphere
								}),
								objective(2, {	-- 0/1 Firewall Decryption Key
									provider = { "i", 275135 },	-- Firewall Decryption Key
									coord = { 69.9, 34.9, NAIGTAL },
									cr = 266047,	-- Hal'hadar Firewall Protocol
								}),
								objective(3, {	-- 0/1 Ignore Security Warning
									provider = { "i", 275391 },	-- Lightveil Data Decrypter
								}),
								objective(4, {	-- 0/3 Decrypted Data Record
									provider = { "n", 266038 },	-- Encrypted Data Collator
								}),
							},
						}),
						q(96568, {	-- Hal'hadon't You Dare!
							sourceQuest = 97072,	-- A Swampy Welcome to Naigtal
							qg = 265950,	-- Commander Tala'saan
							coord = { 47.5, 82.1, NAIGTAL },
						}),
						q(96569, {	-- Conductive Crystals
							sourceQuest = 97072,	-- A Swampy Welcome to Naigtal
							provider = { "o", 654497 },	-- Energized Crystal Conductor
							coords = {
								{ 70.4, 48.5, NAIGTAL },
								{ 72.7, 39.6, NAIGTAL },
								{ 75.1, 44.3, NAIGTAL },
							},
							groups = {
								objective(1, {	-- 0/6 Energized Crystal Conductor
									providers = {
										{ "i", 274936 },	-- Energized Crystal Conductor
										{ "o", 654422 },	-- Energized Crystal Conductor
									},
								}),
							},
						}),
						q(96570, {	-- Technological Transference
							sourceQuests = {
								96567,	-- Data Decryption Disaster
								96568,	-- Hal'hadon't You Dare!
								96569,	-- Conductive Crystals
							},
							qg = 266034,	-- Archmage Y'mera
							coord = { 47.8, 82.0, NAIGTAL },
							groups = {
								objective(1, {	-- 0/4 Pilfered Technology recovered
									providers = {
										{ "n", 265858 },	-- Confiscated Domanaar Forge
										{ "n", 265859 },	-- Deconstructed Vigilant <Ortaal's Chassis>
										{ "n", 265857 },	-- Shattered Defense Crystal
										{ "n", 265860 },	-- Salvaged Command Orb
									},
									coords = {
										{ 64.4, 71.8, NAIGTAL },
										{ 67.4, 76.2, NAIGTAL },
									},
								}),
							},
						}),
						q(96571, {	-- The Node Knows
							sourceQuests = {
								96567,	-- Data Decryption Disaster
								96568,	-- Hal'hadon't You Dare!
								96569,	-- Conductive Crystals
							},
							qg = 265950,	-- Commander Tala'saan
							coord = { 47.5, 82.1, NAIGTAL },
							groups = {
								objective(1, {	-- 0/12 Infantry's Data-Node
									provider = { "i", 274990 },	-- Infantry's Data-Node
									crs = {
										265536,	-- Hal'hadar Artificer
										265537,	-- Hal'hadar Forge-Grunt
										265580,	-- Hal'hadar Tech-Cadet
									},
								}),
								objective(2, {	-- 0/1 Nullframe Holoprint
									providers = {
										{ "i", 275477 },	-- Nullframe Holoprint
										{ "o", 655738 },	-- Nullframe Holoprint
									},
									coord = { 65.8, 74.5, NAIGTAL },
								}),
								objective(3, {	-- 0/1 Soul Lattice Holoprint
									providers = {
										{ "i", 275687 },	-- Soul Lattice Holoprint
										{ "o", 656141 },	-- Soul Lattice Holoprint
									},
									coord = { 77.1, 77.9, NAIGTAL },
								}),
								objective(4, {	-- 0/1 Glittering Crypt Holoprint
									providers = {
										{ "i", 275689 },	-- Glittering Crypt Holoprint
										{ "o", 656142 },	-- Glittering Crypt Holoprint
									},
									coord = { 73.2, 75.4, NAIGTAL },
								}),
							},
						}),
						q(96572, {	-- Malfunctioning Nullframe
							sourceQuests = {
								96567,	-- Data Decryption Disaster
								96568,	-- Hal'hadon't You Dare!
								96569,	-- Conductive Crystals
							},
							qs = 275520,	-- Technoseer's Communique (QS!)
							coord = { 74.2, 73.5, NAIGTAL },
							groups = {
								objective(1, {	-- 0/1 Translocator Applied to the Nullframe
									provider = { "n", 265975 },	-- Malfunctioning Nullframe
									coord = { 54.8, 34.4, NAIGTAL },
								}),
								objective(2, {	-- 0/1 Nullframe intercepted
									provider = { "n", 265975 },	-- Malfunctioning Nullframe
									coord = { 54.8, 34.4, NAIGTAL },
								}),
							},
						}),
						q(96573, {	-- Soul Lattice Revealed
							qg = 265558,	-- Veraan
							coord = { 48.1, 81.5, NAIGTAL },
							groups = {
								objective(1, {	-- 0/1 Speak with Archmage Y'mera
									provider = { "i", 275699 },	-- Veraan's Soul Lattice Report
								}),
							},
						}),
						q(96574, {	-- Cryptside Rendezvous
							sourceQuest = 96573,	-- Soul Lattice Revealed
							qg = 265950,	-- Commander Tala'saan
							coord = { 47.5, 82.0, NAIGTAL },
						}),
						q(96576, {	-- Mementos of the Dead
							sourceQuest = 96574,	-- Cryptside Rendezvous
							qg = 266829,	-- Allari the Souleater
							coord = { 75.5, 44.7, 2646 },	-- Vilaldoun
							groups = {
								objective(1, {	-- 0/30 Forgotten Memorial Tribute
									providers = {
										{ "i", 276255 },	-- Forgotten Memorial Tribute
										{ "o", 657959 },	-- Crate of Pilfered Tributes
									},
									crs = {
										265766,	-- Crypt Raider
										266673,	-- Focused Soul Artificer
										267542,	-- Artificer's Haulnaught
									},
								}),
							},
						}),
						q(96575, {	-- Cages of the Soul
							sourceQuest = 96574,	-- Cryptside Rendezvous
							qg = 266541,	-- Archmage Y'mera
							coord = { 75.3, 43.8, 2646 },	-- Vilaldoun
							groups = {
								objective(1, {	-- 0/10 Energy Cages Opened
									provider = { "n", 266551 },	-- Energized Soul Cage
								}),
								objective(2, {	-- 0/15 Draenei Spirits freed
									provider = { "n", 265898 },	-- Draenei Spirit
								}),
								objective(3, {	-- 0/4 Vilaldoun Defense Wards repaired
									provider = { "n", 267875 },	-- Vilaldoun Defense Ward
								}),
							},
						}),
						q(97031, {	-- Vilaldoun Valediction
							sourceQuest = 96574,	-- Cryptside Rendezvous
							provider = { "o", 658789 },	-- Dust-Covered Hologem
							coords = {
								{ 25.1, 79.1, 2646 },	-- Vilaldoun
								{ 67.4, 79.5, 2646 },	-- Vilaldoun
							},
						}),
						q(96577, {	-- The Soul Architect
							sourceQuests = {
								96575,	-- Cages of the Soul
								96576,	-- Mementos of the Dead
							},
							qg = 266540,	-- Commander Tala'saan
							coord = { 36.7, 73.1, 2646 },	-- Vilaldoun
							groups = {
								objective(1, {	-- 0/1 Artiseer Ahl'syraz defeated
									provider = { "n", 266831 },	-- Artiseer Ahl'syraz <The Null Architect>
								}),
								objective(2, {	-- 0/1 Fragmented Soul Lattice
									provider = { "i", 276342 },	-- Fragmented Soul Lattice
									cr = 266832,	-- Vigilant Khirsalya <Soul-Latticed Construct>
								}),
							},
						}),
						q(96578, {	-- Cryptic Departure
							sourceQuest = 96577,	-- The Soul Architect
							qg = 266540,	-- Commander Tala'saan
							coord = { 36.7, 73.1, 2646 },	-- Vilaldoun
						}),
						q(97037, {	-- Stargrim Revelations
							sourceQuest = 96578,	-- Cryptic Departure
							qg = 265950,	-- Commander Tala'saan
							coord = { 47.5, 82.1, NAIGTAL },
						}),
						-- Repeatable
						q(96720, {	-- Showdown on Naigtal (Low Level)
							sourceQuest = 96052,	-- Through the Mana Rift
							qgs = {
								265303,	-- Decimus
								263531,	-- Projected Image of Decimus
							},
							coords = {
								{ 47.7, 51.1, MAP.MIDNIGHT.SILVERMOON_CITY },
								{ 48.2, 81.2, NAIGTAL },
								{ 48.5, 81.9, NAIGTAL },
							},
							isWeekly = true,
							groups = { i(272125) },	-- Recruit's Cache
						}),
						q(96717, {	-- Showdown on Naigtal
							sourceQuest = 96052,	-- Through the Mana Rift
							qgs = {
								265303,	-- Decimus
								263531,	-- Projected Image of Decimus
							},
							coords = {
								{ 47.7, 51.1, MAP.MIDNIGHT.SILVERMOON_CITY },
								{ 48.2, 81.2, NAIGTAL },
								{ 48.5, 81.9, NAIGTAL },
							},
							Level = 90,
							isWeekly = true,
							groups = { i(275690) },	-- Riftstalker's Cache
						}),
						q(96718, {	-- Showdown on Naigtal (Heroic)
							sourceQuest = 96052,	-- Through the Mana Rift
							qgs = {
								265303,	-- Decimus
								263531,	-- Projected Image of Decimus
							},
							coords = {
								{ 47.7, 51.1, MAP.MIDNIGHT.SILVERMOON_CITY },
								{ 48.2, 81.2, NAIGTAL },
								{ 48.5, 81.9, NAIGTAL },
							},
							Level = 90,
							isWeekly = true,
							groups = { i(275691) },	-- Riftstalker's Overflowing Cache
						}),
						q(97084, {	-- More Disruption: Naigtal
							sourceQuest = 96717,	-- Showdown on Naigtal
							qg = 265303,	-- Decimus
							coords = {
								{ 48.2, 81.2, NAIGTAL },
								{ 48.5, 81.9, NAIGTAL },
							},
							isWeekly = true,
							groups = { i(276387) },	-- Riftstalker's Favor
						}),
						q(97087, {	-- More Disruption: Naigtal (Heroic)
							sourceQuest = 96718,	-- Showdown on Naigtal (Heroic)
							qg = 265303,	-- Decimus
							coords = {
								{ 48.2, 81.2, NAIGTAL },
								{ 48.5, 81.9, NAIGTAL },
							},
							isWeekly = true,
							groups = { i(276388) },	-- Riftstalker's Overflowing Favor
						}),
						q(97085, {	-- Dangerous Enemies: Naigtal
							sourceQuest = 96717,	-- Showdown on Naigtal
							qg = 265303,	-- Decimus
							coords = {
								{ 48.2, 81.2, NAIGTAL },
								{ 48.5, 81.9, NAIGTAL },
							},
							isWeekly = true,
							groups = { i(276389) },	-- Riftstalker's Prize
						}),
						q(97086, {	-- Dangerous Enemies: Naigtal (Heroic)
							sourceQuest = 96718,	-- Showdown on Naigtal (Heroic)
							qg = 265303,	-- Decimus
							coords = {
								{ 48.2, 81.2, NAIGTAL },
								{ 48.5, 81.9, NAIGTAL },
							},
							isWeekly = true,
							groups = { i(276390) },	-- Riftstalker's Overflowing Prize
						}),
					}),
					n(RARES, {
						symselector = SymSelector.MID_SHOWDOWN_NAIGTAL_RARES,
						groups = sharedData({ isRepeatable = true }, {
							n(264569, {	-- Auredar's Chassis <The Vacant Vigilant>
								coord = { 28.8, 62.9, NAIGTAL },
								questID = 96316,
								sym = {{"select","itemID",
									274827,	-- Draenic Drive Chain
									274873,	-- Funeral Attendant's Spire
								}},
								groups = {	-- Wrists
									i(275151),	-- Bands of Draenic Mourning
									i(275159),	-- Construct Manipulator Bracers
									i(275143),	-- Draeni Ceremonial Cuffs
									i(275167),	-- Intact Construct Plates
								},
							}),
							n(263950, {	-- Broxion <Contagious Anomaly>
								coord = { 44.2, 51.0, NAIGTAL },
								questID = 96206,
								sym = {{"select","itemID",
									274890,	-- Enchanted Spore
								}},
								groups = {	-- Hands
									i(275138),	-- Spore-Handler's Handwraps
									i(275146),	-- Spore-Membrane Gloves
									i(275162),	-- Spore-Shined Gloves
									i(275154),	-- Swamp Trekker's Grips
								},
							}),
							n(264571, {	-- Indomitable Mk XII <Blazing Reaver>
								description = PATROLS_UP_AND_DOWN_THE_CENTRAL_ROAD_DESCRIPTION,
								coord = { 53.8, 51.6, NAIGTAL },
								questID = 96317,
								sym = {{"select","itemID",
									274891,	-- Mk XII Gear Drive
								}},
								groups = {	-- Legs
									i(275164),	-- Indomitable Mechanized Legplates
									i(275156),	-- Gear-Linked Leggings
									i(275140),	-- Leggings of Tainted Stuffing
									i(275148),	-- Reaver's Padded Trousers
								},
							}),
							n(263947, {	-- Interminable Uarn <The Undying Stalk>
								coord = { 37.6, 61.8, NAIGTAL },
								questID = 96205,
								sym = {{"select","itemID",
									274862,	-- Corrupted Draenei Priest's Kris
									274876,	-- Reinforced Fungalhide Bulwark
								}},
								groups = {	-- Head
									i(275147),	-- Bioluminescent Swamp Mask
									i(275139),	-- Crown of Fungal Spores
									i(275155),	-- Interminable Fungal Helmet
									i(275163),	-- Uarn's Reinforced Headplate
								},
							}),
							n(263955, {	-- Lomelith <The Bogshaker>
								description = ROAMS_AROUND_THE_AREA_DESCRIPTION,
								coord = { 67.7, 62.9, NAIGTAL },
								questID = 96208,
								sym = {{"select","itemID",
									274860,	-- Ancient Spore-Coated Axe
									274819,	-- Fungle Fold Frock
									274823,	-- Spongy Gill Loop
								}},
							}),
							n(263954, {	-- Swalewing Matriarch <The Manabog Apex>
								description = ROAMS_AROUND_THE_AREA_DESCRIPTION,
								coord = { 77.7, 38.0, NAIGTAL },
								questID = 96207,
								sym = {{"select","itemID",
									274874,	-- Flickering Wing Separator
								}},
								groups = {	-- Feet
									i(275153),	-- Flickering Scale Sabatons
									i(275137),	-- Flickering Soft-Steppers
									i(275145),	-- Swalewing Skin Footpads
									i(275161),	-- Swamp-Resistant Stompers
								},
							}),
							n(264576, {	-- Slaipaan <The Fel-Gorged>
								description = ROAMS_AROUND_THE_AREA_DESCRIPTION,
								coord = { 56.1, 61.4, NAIGTAL },
								questID = 96320,
								sym = {{"select","itemID",
									274871,	-- Giant Worm Piercer
								}},
								groups = {	-- Chests
									i(275152),	-- Burrower's Linked Hauberk
									i(275136),	-- Leaf-Woven Blouse
									i(275144),	-- Leafy-Hide Coat
									i(275160),	-- Slaipaan's Carapace
								},
							}),
							n(265698, {	-- Voidwarped Sporebat
								coord = { 48.8, 47.4, NAIGTAL },
								questID = 96566,
								sym = {{"select","itemID",
									274866,	-- Voidwarped Edge
								}},
								groups = {	-- Waists
									i(275166),	-- Voidwarped Greatbelt
									i(275142),	-- Voidwarped Sash
									i(275158),	-- Voidwarped Scale Girdle
									i(275150),	-- Sporebat Leather Belt
								},
							}),
							n(267422, {	-- Warbringer Thal'kuur <The Mutinied>
								description = ROAMS_AROUND_THE_AREA_DESCRIPTION,
								coord = { 56.1, 61.4, NAIGTAL },
								questID = 97014,
								sym = {{"select","itemID",
									274864,	-- Sporebloom Gavel
								}},
								groups = {	-- Shoulders
									i(275149),	-- Fungal Draped Epaulets
									i(275165),	-- Petrified Mushroom Shoulderplates
									i(275141),	-- Spore-Speckled Shoulderpads
									i(275157),	-- Swampwalker's Spaulders
								},
							}),
							n(264574, {	-- Warp Agent Xi'grivr <Ky'veza's Second>
								coord = { 70.3, 76.4, NAIGTAL },
								questID = 96319,
								sym = {{"select","itemID",
									274821,	-- Drape of the Hal'hadar Assassin
									274825,	-- Hal'hadar Assassin's Signet
									274870,	-- Assassin's Void-String Bow
								}},
							}),
						}),
					}),
					-- Elite Patrols
					n(SPECIAL, {
						n(265882),	-- Spellslinger Rem'lazar <Warp Rider>
						n(265881),	-- Renegade Kulivero <Warp Rider>
						n(265879),	-- Guardian Halazir <Warp Rider>
						n(265880),	-- Techno-Medic Alazj <Warp Rider>
						n(264769),	-- Ethereal Adjutant
					}),
					n(REWARDS, {
						i(276089),	-- Field Accolades (Normal)
						i(276090),	-- Field Accolades (Heroic)
						i(276097),	-- Lost Armaments (Low Level)
						i(276091),	-- Lost Armaments (Normal)
						i(276092),	-- Lost Armaments (Heroic)
						i(276093),	-- Nexus-Captain Leth'ir (Normal)
						i(276094),	-- Nexus-Captain Leth'ir (Heroic)
						i(276098),	-- Raided Items (Low Level)
					}),
					n(SPECIAL, {
						n(267910, {	-- Sleepy Mandrake
							sourceQuests = {
								97091,	-- Feed the Sleepy Mandrake a Highland Redcap
								97092,	-- Feed the Sleepy Mandrake a Dusty Redcap
								97093,	-- Feed the Sleepy Mandrake a Marshy Redcap
								97094,	-- Feed the Sleepy Mandrake a Partially-Digested Redcap
								97095,	-- Feed the Sleepy Mandrake an Airy Redcap
							},
							description = FEED_THE_SLEEPY_MANDRAKE_DIFFERENT_REDCAP_MUSHROOMS_FROM_DESCRIPTION,
							coord = { 68.2, 51.6, NAIGTAL },
							groups = { i(262768) },	-- Sleepy Mandrake (PET!)
						}),
						hqt(97091, {	-- Feed the Sleepy Mandrake a Highland Redcap
							name = "Feed the Sleepy Mandrake a Highland Redcap",
							coord = { 68.2, 51.6, NAIGTAL },
							cost = { { "i", 276365, 1 } },	-- 1x Highland Redcap
						}),
						hqt(97092, {	-- Feed the Sleepy Mandrake a Dusty Redcap
							name = "Feed the Sleepy Mandrake a Dusty Redcap",
							coord = { 68.2, 51.6, NAIGTAL },
							cost = { { "i", 276366, 1 } },	-- 1x Dusty Redcap
						}),
						hqt(97093, {	-- Feed the Sleepy Mandrake a Marshy Redcap
							name = "Feed the Sleepy Mandrake a Marshy Redcap",
							coord = { 68.2, 51.6, NAIGTAL },
							cost = { { "i", 276367, 1 } },	-- 1x Marshy Redcap
						}),
						hqt(97094, {	-- Feed the Sleepy Mandrake a Partially-Digested Redcap
							name = "Feed the Sleepy Mandrake a Partially-Digested Redcap",
							coord = { 68.2, 51.6, NAIGTAL },
							cost = { { "i", 276368, 1 } },	-- 1x Partially-Digested Redcap
						}),
						hqt(97095, {	-- Feed the Sleepy Mandrake an Airy Redcap
							name = "Feed the Sleepy Mandrake an Airy Redcap",
							coord = { 68.2, 51.6, NAIGTAL },
							cost = { { "i", 276369, 1 } },	-- 1x Airy Redcap
						}),
					}),
					n(TREASURES, {
						o(659304, {	-- Airy Redcap
							coord = { 94.9, 26.7, NAIGTAL },
							groups = { i(276369) },	-- Airy Redcap
						}),
						o(658802, {	-- Ancient Crypt Reliquary
							description = SPAWNS_RANDOMLY_IN_VILALDOUN_CAVE_DESCRIPTION,
							groups = {
								i(276292),	-- Ancient Anchorite's Beacon (COSMETIC!)
								i(276303),	-- Blessed Blade of Taalvilor (COSMETIC!)
								i(276285),	-- Elonath's Defender's Sword (COSMETIC!)
								i(276302),	-- Taalvilor Crystalsmith's Mace (COSMETIC!)
							},
						}),
						o(659303, {	-- Dusty Redcap
							coord = { 22.9, 61.3, 2646 },	-- Vilaldoun
							groups = { i(276366) },	-- Dusty Redcap
						}),
						o(655271, {	-- Hal'hadar Pocket-Storage
							description = [[~L.SPAWNS_RANDOMLY_THROUGHOUT_THE_ZONE_DESCRIPTION]],
							sym = {{"select","itemID",278026},{"pop"}},	-- TODO: use source tech eventually
						}),
						o(659301, {	-- Highland Redcap
							coord = { 29.0, 61.8, NAIGTAL },
							groups = { i(276365) },	-- Highland Redcap
						}),
						o(659302, {	-- Marshy Redcap
							coords = {
								{ 74.9, 38.2, NAIGTAL },
								{ 71.5, 37.3, NAIGTAL }
							},
							groups = { i(276367) },	-- Marshy Redcap
						}),
						o(658803, {	-- Spiked Shell
							coord = { 29.8, 29.1, NAIGTAL },
							groups = { i(235986) },	-- Pointy Half-Shell (COSMETIC!)
						}),
						o(659300, {	-- Squirming Mollusk
							coords = {
								{ 24.7, 55.0, NAIGTAL },
								{ 26.3, 47.1, NAIGTAL },
								{ 37.3, 23.7, NAIGTAL },
								{ 61.3, 72.1, NAIGTAL },
								{ 61.5, 71.8, NAIGTAL },
								{ 72.6, 31.3, NAIGTAL },
								{ 76.2, 50.7, NAIGTAL },
								{ 78.4, 68.8, NAIGTAL },
							},
							groups = { i(276296), },	-- Soltian Wrangler's Grip (COSMETIC!)
						}),
					}),
					n(WORLD_QUESTS, bubbleDownFiltered({	-- Bonus Objectives in this case behave like (repeatable) World Quests
						isWorldQuest = true,
					}, FILTERFUNC_questID, {
						q(96696, { coord = { 45.6, 78.9, NAIGTAL } }),	-- Base Camp Tendril Sling (Bonus Objective)
						q(96623, { coord = { 63.5, 60.9, NAIGTAL } }),	-- Capsized Compost
						q(96691, { coord = { 72.5, 80.6, NAIGTAL } }),	-- Command Point Tendril Sling (Bonus Objective)
						q(96600, { coord = { 28.1, 50.6, NAIGTAL } }),	-- Crypt Culling
						q(96697, { coord = { 29.0, 60.6, NAIGTAL } }),	-- Extraction Coast Tendril Sling (Bonus Objective)
						q(96557, { coord = { 54.9, 33.6, NAIGTAL } }),	-- Flying Debris
						q(95575, {	-- Forest Mana Spores
							coord = { 48.0, 65.3, NAIGTAL },
							groups = {
								objective(2, {	-- 0/5 Mana Spore
									providers = {
										{ "i", 269934 },	-- Mana Spore
										{ "o", 657946 },	-- Mana Spore Sac
									},
									coords = {
										{ 43.2, 57.3, NAIGTAL },
										{ 44.0, 62.9, NAIGTAL },
										{ 46.4, 63.8, NAIGTAL },
										{ 48.0, 65.4, NAIGTAL },
										{ 50.1, 60.8, NAIGTAL },
									},
								}),
							},
						}),
						q(96695, { coord = { 34.0, 60.3, NAIGTAL } }),	-- Holding Pens Tendril Sling (Bonus Objective)
						q(96548, { coord = { 53.1, 67.0, NAIGTAL } }),	-- High Spore (Bonus Objective)
						q(96268, {	-- Marsh Mana Spores
							coord = { 63.1, 55.0, NAIGTAL },
							groups = {
								objective(2, {	-- 0/5 Mana Spore
									providers = {
										{ "i", 276276 },	-- Mana Spore
										{ "o", 657951 },	-- Mana Spore Sac
									},
								}),
							},
						}),
						q(96272, { coord = { 29.8, 53.2, NAIGTAL } }),	-- Mashing Mushroom Mana Machines
						q(96293, { coord = { 34.2, 45.9, NAIGTAL } }),	-- Mush-Vroom!
						q(96699, { coord = { 47.5, 60.6, NAIGTAL } }),	-- Mushroom Top Tendril Sling (Bonus Objective)
						q(96698, { coord = { 58.9, 56.6, NAIGTAL } }),	-- Naigtal Tendril Sling
						q(96693, { coord = { 54.3, 69.8, NAIGTAL } }),	-- Nexus Port Tendril Sling
						q(96522, {	-- Oh Captain, Die Captain!
							coord = { 77.0, 75.7, NAIGTAL },
							crs = {
								260875,	-- Nexus-Captain Leth'ir
								260833,	-- Adjutant Mertei
							},
							groups = {
								objective(1, {	-- 0/1 Nexus-Captain Leth'ir slain
									provider = { "n", 260875 },	-- Nexus-Captain Leth'ir
									coord = { 77.1, 70.8, NAIGTAL },
								}),
								objective(2, {	-- 0/1 Adjutant Mertei slain
									provider = { "n", 260833 },	-- Adjutant Mertei
									coord = { 77.1, 70.8, NAIGTAL },
								}),
							},
						}),
						q(96942, {	-- Oh Captain, Die Captain! (Heroic)
							coord = { 77.0, 75.7, NAIGTAL },
							crs = {
								260875,	-- Nexus-Captain Leth'ir
								260833,	-- Adjutant Mertei
							},
							groups = {
								objective(1, {	-- 0/1 Nexus-Captain Leth'ir slain
									provider = { "n", 260875 },	-- Nexus-Captain Leth'ir
									coord = { 77.1, 70.8, NAIGTAL },
								}),
								objective(2, {	-- 0/1 Adjutant Mertei slain
									provider = { "n", 260833 },	-- Adjutant Mertei
									coord = { 77.1, 70.8, NAIGTAL },
								}),
							},
						}),
						q(96432, {	-- Power Overload
							coord = { 70.7, 44.2, NAIGTAL },
							qi = 274407,	-- Hal'hadar Automaton Fuel Cell (QI!)
						}),
						q(96210, { coord = { 41.8, 61.0, NAIGTAL } }),	-- Scrubbing Troubles
						q(96000, { coord = { 62.1, 58.5, NAIGTAL } }),	-- Skiff Joyride
						q(96217, {	-- Sporadic Power Drain
							coord = { 84.1, 36.8, NAIGTAL },
							qi = 272975,	-- Hal'hadar Keeper Keycode (QI!)
							groups = {
								objective(1, {	-- 0/100% Hal'hadar Keeper Keycodes acquired
									provider = { "o", 650224 },	-- Cage Controls
									coord = { 81.7, 38.6, NAIGTAL },
								}),
							},
						}),
						q(96688, { coord = { 85.9, 42.9, NAIGTAL } }),	-- Sporeforge Tendril Sling
						q(96689, { coord = { 65.2, 73.7, NAIGTAL } }),	-- Staging Grounds Tendril Sling
						q(96650, { coord = { 51.6, 58.1, NAIGTAL } }),	-- Subdue the Spore Storm (Bonus Objective)
						q(96651, { coord = { 32.2, 45.0, NAIGTAL } }),	-- Subdue the Spore Storm (Bonus Objective)
						q(96668, { coord = { 78.9, 41.0, NAIGTAL } }),	-- Subdue the Spore Storm (Bonus Objective)
						q(96547, { coord = { 76.3, 75.9, NAIGTAL } }),	-- Weaken Their Forces
						q(96660, { coord = { 34.8, 31.6, NAIGTAL } }),	-- Wreckage Tendril Sling
					})),
					n(ZONE_DROPS, {
						i(276288),	-- Forgotten Sword of Vilaldoun (COSMETIC!)
						i(276368),	-- Partially-Digested Redcap
						i(275520, {	-- Technoseer's Communique (QS!)
							provider = { "n", 265537 },	-- Hal'hadar Forge-Grunt
							coord = { 74.2, 73.5, NAIGTAL },
						}),
						i(276300),	-- Vilaldoun Anchorite's Scepter (COSMETIC!)
					}),
				},
			}),
		},
	}),
}));

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.MID, {
	m(NAIGTAL, {
		timeline = { ADDED_12_0_7 },
		groups = {
			n(QUESTS, {
				q(96679),	-- Completes with 'Bouncy Mushrooms' (questID 96744)
				q(96680),	-- Completes with 'Aerospores' (questID 96745)
				q(96681),	-- Completes with 'The Grappler' (questID 96845)
				q(95889),	-- Completes with 'Forest Mana Spores' (questID 95575)
				q(95890),	-- Completes with 'Forest Mana Spores' (questID 95575)
				q(95891),	-- Completes with 'Forest Mana Spores' (questID 95575)
				q(95892),	-- Completes with 'Forest Mana Spores' (questID 95575)
				q(95895),	-- Completes with 'Forest Mana Spores' (questID 95575)
				q(95897),	-- Completes with 'Forest Mana Spores' (questID 95575)
				q(95904),	-- Completes with 'Forest Mana Spores' (questID 95575)
				q(95905),	-- Completes with 'Forest Mana Spores' (questID 95575)
				q(95888),	-- Completes with 'Marsh Mana Spores' (questID 96268)
				q(95893),	-- Completes with 'Marsh Mana Spores' (questID 96268)
				q(95894),	-- Completes with 'Marsh Mana Spores' (questID 96268)
				q(95896),	-- Completes with 'Marsh Mana Spores' (questID 96268)
				q(95898),	-- Completes with 'Marsh Mana Spores' (questID 96268)
				q(95899),	-- Completes with 'Marsh Mana Spores' (questID 96268)
				q(95902),	-- Completes with 'Marsh Mana Spores' (questID 96268)
				q(97473),	-- Looting 1st 'Void Commander's Emblem' (itemID 277554) for 'Knocking Off the Top' (questID 97256)
				q(97474),	-- Looting 2nd 'Void Commander's Emblem' (itemID 277554) for 'Knocking Off the Top' (questID 97256)
				q(97475),	-- Looting 3rd 'Void Commander's Emblem' (itemID 277554) for 'Knocking Off the Top' (questID 97256)
				q(97476),	-- Looting 4th 'Void Commander's Emblem' (itemID 277554) for 'Knocking Off the Top' (questID 97256)
				q(97320),	-- Completes with 'Vilaldoun Valediction' (questID 97031)
				q(98292),	-- Killing 'Nexus-Captain Leth'ir' (npcID 260875) or 'Imperator Pertinax' (npcID 261072) on Heroic
				q(96791),	-- Killing 'Nexus-Captain Leth'ir' (npcID 260875) on Heroic
				q(98588),	-- Killing 'Nexus-Captain Leth'ir' (npcID 260875) or 'Imperator Pertinax' (npcID 261072) on Normal or Heroic
				q(98587),	-- Killing 'Nexus-Captain Leth'ir' (npcID 260875) or 'Imperator Pertinax' (npcID 261072) on Heroic
			}),
		},
	}),
}));
