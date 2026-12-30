---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_057BA_DESCRIPTION = createLocalizationString({
	readable = "Without using the Party Sync feature, you cannot complete both this quest and More Fodd...",
	constant = "WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_057BA_DESCRIPTION",
	export = true,
	text = {
		en = "Without using the Party Sync feature, you cannot complete both this quest and |cffffff00More Fodder|r on the same character.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果不使用队伍同步功能，就无法在同一个角色上同时完成此任务和|cffffff00更多饲料|r。",
		-- TODO: tw = "",
	},
});
local WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_6FCCC_DESCRIPTION = createLocalizationString({
	readable = "Without using the Party Sync feature, you cannot complete both this quest and Helping O...",
	constant = "WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_6FCCC_DESCRIPTION",
	export = true,
	text = {
		en = "Without using the Party Sync feature, you cannot complete both this quest and |cffffff00Helping Out, Somewhere Else|r on the same character.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果不使用队伍同步功能，就无法在同一个角色上同时完成此任务和|cffffff00到别处帮忙|r。",
		-- TODO: tw = "",
	},
});
local YOU_MUST_ACCEPT_THE_STORM_AWAKENS_IN_ORDER_DESCRIPTION = createLocalizationString({
	readable = "You must accept The Storm Awakens in order for this Bonus Objective to become available.",
	constant = "YOU_MUST_ACCEPT_THE_STORM_AWAKENS_IN_ORDER_DESCRIPTION",
	export = true,
	text = {
		en = "You must accept |cffffff00The Storm Awakens|r in order for this Bonus Objective to become available.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须接受|cffffff00风暴觉醒|r，此奖励目标才会变为可用。",
		-- TODO: tw = "",
	},
});

maproot(KUL_TIRAS, STORMSONG_VALLEY, {
	timeline = { ADDED_8_0_1 },
	groups = {
		n(QUESTS, {
			q(50616, {	-- A Bit of a Bind
				sourceQuests = { 49818 },	-- Trouble at Fort Daelin
				provider = { "n", 131002 },	-- Lieutenant Bauer
				coord = { 30.2, 59.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Binder Sa'thress slain
						provider = { "n", 134341 },	-- Binder Sa'thress
						coord = { 27.8, 62.2, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Songstone
						provider = { "i", 156472 },	-- Songstone
						coord = { 27.8, 62.2, STORMSONG_VALLEY },
						cr = 134341,	-- Binder Sa'thress
					}),
					i(160345),	-- Zeth'jir Seacaller Signet
					i(160371),	-- Tidespeaker Belt
					i(160374),	-- Darkwater Waistcord
					i(160377),	-- Stormchaser Chain
					i(160380),	-- Dread Corsair Warbelt
				},
			}),
			q(50593, {	-- A Bloody Mess
				sourceQuests = { 49998 },	-- Voices Below
				altQuests = { 50694 },	-- A Bloody Mess (not sure under what circumstances you pick this version up)
				qs = 158195,	-- Frothing Vial (QS!)
				races = ALLIANCE_ONLY,
				crs = { 130094 },	-- Tidesage Seacaller
				groups = {
					objective(1, {	-- 0/20 Tideblood
						providers = {
							{ "i", 158139 },	-- Tideblood
							{ "o", 281708 },	-- Sealed Tideblood
						},
						coords = {
							{ 65.8, 43.4, STORMSONG_VALLEY },
							{ 65.8, 43.5, STORMSONG_VALLEY },
							{ 66.3, 45.4, STORMSONG_VALLEY },
							{ 66.3, 45.5, STORMSONG_VALLEY },
							{ 66.4, 40.8, STORMSONG_VALLEY },
							{ 66.5, 40.8, STORMSONG_VALLEY },
							{ 66.8, 42.5, STORMSONG_VALLEY },
							{ 66.9, 42.4, STORMSONG_VALLEY },
							{ 67.4, 40.0, STORMSONG_VALLEY },
							{ 67.5, 40.1, STORMSONG_VALLEY },
							{ 67.6, 41.3, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(50781, {	-- A Bridge Too Far
				sourceQuests = { 50784 },	-- Eye of the Storm
				provider = { "n", 136933 },	-- Brother Pike
				coord = { 69.8, 36.0, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(50814, {	-- A Horrible Place
				sourceQuests = {
					50704,	-- Anchors Aweigh Too Much
					50697,	-- Bomb Beats Rock
					50696,	-- Fun With Magnets
					50691,	-- Not on Our Payroll
				},
				provider = { "n", 135367 },	-- Grettle Haribull
				coord = { 44.2, 54.0, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Wetshell Turtles Collected
						provider = { "n", 135407 },	-- Wetshell Turtle
						coord = { 38.8, 53.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50612, {	-- A House Divided
				sourceQuests = { 50611 },	-- Storm's Vengeance
				provider = { "n", 134639 },	-- Brother Pike
				coord = { 66.0, 47.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(50742, {	-- All Laid Out For Us
				sourceQuests = { 50793 },	-- Cave Commotion
				provider = { "o", 290993 },	-- Irontide Loot
				coord = { 35.8, 56.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Get Toothless Eddard
						provider = { "n", 135782 },	-- Toothless Eddard
						coord = { 37.8, 54.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Get Chopper Darry
						provider = { "n", 138928 },	-- Chopper Darry
						coord = { 38.8, 58.4, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Get Big Find Balor
						provider = { "n", 138934 },	-- Big Find Balor
						coord = { 35.2, 54.8, STORMSONG_VALLEY },
					}),
					objective(4, {	-- 0/1 Take the Loot
						provider = { "o", 291072 },	-- Irontide Loot
						coord = { 36.0, 56.1, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53099, {	-- A Mote of Cosmic Truth
				sourceQuests = { 50389 },	-- Malign Inspiration
				qgs = {
					133640,	-- Wayne the Ancestral (A)
					143565,	-- Wayne the Ancestral (H)
				},
				coord = { 78.5, 54.8, STORMSONG_VALLEY },
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Voidborne Ascendant slain
						provider = { "n", 143017 },	-- Voidborne Ascendant
						coord = { 84.2, 50.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50704, {	-- Anchors Aweigh Too Much
				sourceQuests = { 50675 },	-- Treasure Hunting
				provider = { "n", 134702 },	-- Nedly Grinner
				coord = { 44.4, 55.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Old Ship Parts
						providers = {
							{ "i", 158724 },	-- Old Ship Parts
							{ "o", 287468 },	-- Old Ship Part
							{ "o", 287466 },	-- Old Ship Part
							{ "o", 287467 },	-- Old Ship Part
							{ "o", 287463 },	-- Old Ship Part
						},
						coords = {
							{ 45.3, 54.4, STORMSONG_VALLEY },
							{ 45.9, 57.4, STORMSONG_VALLEY },
							{ 47.8, 55.4, STORMSONG_VALLEY },
							{ 49.4, 58.0, STORMSONG_VALLEY },
							{ 51.0, 55.1, STORMSONG_VALLEY },
							{ 51.9, 58.9, STORMSONG_VALLEY },
							{ 47.4, 54.4, STORMSONG_VALLEY },
							{ 48.2, 58.9, STORMSONG_VALLEY },
							{ 49.1, 53.8, STORMSONG_VALLEY },
							{ 46.3, 53.7, STORMSONG_VALLEY },
						},
					}),
					i(158682),	-- Anchor-Strapped Barrier
					i(158684),	-- Salvage-Hunter's Torch
					i(160332),	-- Mud-Slicked Capote
				},
			}),
			q(50733, {	-- A New Dawn
				sourceQuests = { 50824 },	-- Storm's End
				provider = { "n", 137692 },	-- Taelia
				coord = { 78.2, 28.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(50367, {	-- Anger in a Bottle
				sourceQuests = { 50622 },	-- Deal's Off
				qs = 157849,	-- Foul-Smelling Flask (QS!)
				coord = { 42.8, 69.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				crs = {
					130075,	-- Briarback Geomancer
					130073,	-- Briarback Lookout
					130395,	-- Briarback Warcaller
					134425,	-- Hulking Kraulguard
				},
				groups = {
					objective(1, {	-- 0/10 Foul-Smelling Sample
						provider = { "i", 157850 },	-- Foul-Smelling Sample
						coords = {
							{ 47.0, 69.6, STORMSONG_VALLEY },
							{ 46.7, 69.6, STORMSONG_VALLEY },
						},
						crs = {
							130395,	-- Briarback Warcaller
							134141,	-- Briarback Packmaster
							134425,	-- Hulking Kraulguard
						},
					}),
					objective(2, {	-- 0/1 Foul-Smelling Flask
						provider = { "i", 157849 },	-- Foul-Smelling Flask
						coord = { 43.2, 70.4, STORMSONG_VALLEY },
						cr = 130073,	-- Briarback Lookout
					}),
				},
			}),
			q(49832, {	-- An Illegible Scroll
				provider = { "o", 280576 },	-- Encased Scroll
				coord = { 32.2, 40.0, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(50672, {	-- Any Ammo Will Do
				sourceQuests = {
					50644,	-- Facing the Invaders
					50653,	-- Reclaiming Our Defenses
				},
				provider = { "n", 131003 },
				coord = { 34.5, 47.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Zeth'jir Harpoon
						providers = {
							{ "i", 156482 },	-- Zeth'jir Harpoon
							{ "o", 279302 },	-- Zeth'jir Harpoon
						},
						coords = {
							{ 31.5, 47.0, STORMSONG_VALLEY },
							{ 30.7, 51.3, STORMSONG_VALLEY },
						},
						cr = 129972,	-- Shoalbreach Lance
					}),
				},
			}),
			q(50041, {	-- A Pocket Full of Shells
				sourceQuests = { 50157 },	-- There's Gold in Them There Fields
				provider = { "n", 129808 },	-- Farmer Goldfield
				coord = { 50.7, 73.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 160561,	-- Goldfield's Knife (PQI!)
				groups = {
					objective(1, {	-- 0/20 Salvaged Azerite Ammunition
						provider = { "i", 156583 },	-- Salvaged Azerite Ammunition
						crs = {
							129869,	-- Hungry Rooter
							129870,	-- Briarback Boarmaster
						},
					}),
				},
			}),
			q(50640, {	-- A Question of Quillpower
				sourceQuests = { 50368 },	-- Terror of the Kraul
				provider = { "n", 133953 },	-- Sergeant Calvin
				coord = { 44.8, 75.8, 1183 },	-- Thornheart
				races = ALLIANCE_ONLY,
			}),
			q(50065, {	-- A Reason to Stay
				provider = { "o", 244983 },	-- Dirty Pocketwatch
				coord = { 49.8, 73.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Tarnished Locket
						providers = {
							{ "i", 156578 },	-- Tarnished Locket
							{ "o", 280553 },	-- Tarnished Locket
						},
						coord = { 48.9, 71.3, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Battered Toy Sword
						providers = {
							{ "i", 156577 },	-- Battered Toy Sword
							{ "o", 280552 },	-- Battered Sword
						},
						coord = { 50.1, 71.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(49725, {	-- A Risky Ploy
				sourceQuests = { 51401 },	-- Carry On
				provider = { "n", 129999 },	-- Taelia
				coord = { 59.2, 69.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Crowd dispersed
						provider = { "i", 155859 },	-- Military Whistle
					}),
					objective(2, {	-- 0/1 Brennadam Citizen subdued
						provider = { "n", 134241 },	-- Brennadam Citizen
						coord = { 59.0, 69.0, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Stormwake Pendant
						provider = { "i", 160408 },	-- Stormwake Pendant
					}),
				},
			}),
			q(52795, {	-- A Saur Point
				sourceQuests = { 52793 },	-- Circle the Wagons (must be on quest)
				provider = { "n", 141603 },	-- Mallory Hood
				coord = { 64.8, 76.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sourtooth slain
						provider = { "n", 141599 },	-- Sourtooth
						coord = { 65.4, 77.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50705, {	-- A Snake with Three Heads
				sourceQuests = {
					50672,	-- Any Ammo Will Do
					50679,	-- Piercing the Shield
					50698,	-- Problem Solving With Gunpowder
				},
				provider = { "n", 131003 },
				coord = { 34.5, 47.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 158332,	-- Zeth'jir Channeling Rod (PQI!)
				groups = {
					objective(1, {	-- 0/1 Lady Rash'iss slain
						provider = { "n", 134401 },	-- Lady Rash'iss
						coord = { 32.0, 54.6, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Binder Ser'less slain
						provider = { "n", 134809 },	-- Binder Ser'less
						coord = { 32.6, 53.6, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Binder Nalashj slain
						provider = { "n", 134813 },	-- Binder Nalashj
						coord = { 32.4, 55.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50797, {	-- A Turtle's Invitation
				sourceQuests = { 50753 },	-- Earl-E Bot Gets the Worm
				provider = { "n", 135033 },	-- Maokka
				coord = { 42.5, 54.3, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(51205, {	-- Aww, Rats!
				provider = { "n", 136574 },	-- Charles Davenport
				coord = { 29.8, 67.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 159882,	-- Bug Zapper (PQI!)
				groups = {
					objective(1, {	-- 0/8 Bilge Rats collected
						provider = { "n", 137164 },	-- Bilge Rat
					}),
				},
			}),
			q(49908, {	-- Back to Brennadam
				sourceQuests = { 49831 },	-- From the Depths
				provider = { "n", 131000 },	-- Commander Kellam
				coord = { 34.0, 54.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(50553, {	-- Back to the Lab
				sourceQuests = {	-- popped before turning in 'free the farmhands.'  i turned in 'the bee team' last, but i'm not sure if the other 2 are actually required.
					50493,	-- Fetching Wrex
					50165,	-- The Bee Team
					50534,	-- Wendigo Away
				},
				provider = { "n", 134447 },	-- Lost Farmhand
				coord = { 72.7, 72.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					i(158558),	-- Luminous Honey Jar
				},
			}),
			q(51251, {	-- Basement Dwellers
				provider = { "n", 136574 },	-- Charles Davenport
				coord = { 29.8, 67.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Spider Silk
						provider = { "i", 159839 },	-- Spider Silk
						coord = { 29.4, 69.7, STORMSONG_VALLEY },
						crs = {
							137000,	-- Cellar Crawler
							137025,	-- Broodmother
						},
					}),
				},
			}),
			q(51386, {	-- Battle Victorious
				sourceQuests = {
					51220,	-- Deep Sea Venture
					51222,	-- What's Yours is Mined
				},
				provider = { "n", 137554 },	-- Toki
				coord = { 34.3, 26.2, STORMSONG_VALLEY },
				groups = appendGroups(bubbleDown({ races = ALLIANCE_ONLY }, {	-- even the hidden Horde appearances can only be unlocked by completing the quest on an Alliance character
					i(160335),	-- Tidespeaker Soles
					i(160338),	-- Darkwater Waders
					i(160341),	-- Stormchaser Footgear
					i(160344),	-- Dread Corsair Stompers
					i(160373),	-- Tidespeaker Waistwrap
					i(160376),	-- Darkwater Clasp
					i(160379),	-- Stormchaser Buckle
					i(160382),	-- Dread Corsair Cincture
					--
					h(i(161280)),	-- Lastwind Shoes
					h(i(161283)),	-- Exiled Veteran's Sabatons
					h(i(161282)),	-- Resilient Outcast's Footguards
					h(i(161281)),	-- Scorching Sands Treads
				}), {
					objective(1, {	-- 0/1 Ai'twen mounted
						provider = { "n", 137549 },	-- Ai'twen
					}),
					objective(2, {	-- 0/40 Venture Co. Forces Slain
						providers = {
							{ "n", 137620 },	-- Venture Co. Muscle
							{ "n", 137816 },	-- Pest Remover Mk. II
							{ "n", 138545 },	-- Venture Co. Seawrench
						},
						coord = { 36.6, 28.6, STORMSONG_VALLEY },
					}),
				}),
			}),
			q(52070, {	-- Bauer Backup
				sourceQuests = { 51712 },	-- Eye For an Eye
				provider = { "n", 138735 },	-- Felecia Gladstone
				coord = { 51.2, 36.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,	-- for "Freedom for the Sea"
			}),
			q(51214, {	-- Be A Dear
				sourceQuests = { 51218 },	-- Undelivered Package
				provider = { "n", 136658 },	-- Marie Davenport
				coord = { 30.3, 66.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(50594, {	-- Beneath the Veil
				sourceQuests = { 49998 },	-- Voices Below
				provider = { "n", 134639 },	-- Brother Pike
				coord = { 66.1, 47.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 158211,	-- Abyssal Beacon (PQI!)
				groups = {
					objective(1, {	-- 0/1 Southern Grasp dispelled
						provider = { "n", 134443 },	-- Writhing Grasp
						coord = { 67.4, 44.4, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Western Grasp dispelled
						provider = { "n", 134873 },	-- Writhing Grasp
						coord = { 66.0, 41.6, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Eastern Grasp dispelled
						provider = { "n", 134875 },	-- Writhing Grasp
						coord = { 67.6, 42.2, STORMSONG_VALLEY },
					}),
					i(155229),	-- Abyssal Beacon
					i(155228),	-- Tideguard Bulwark
					i(155231),	-- Purified Tideblood Band
				},
			}),
			q(50353, {	-- Boaring Company
				sourceQuests = { 50622 },	-- Deal's Off
				provider = { "n", 133953 },	-- Sergeant Calvin
				coord = { 44.7, 64.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/7 Farmers rescued
						provider = { "n", 130078 },	-- Captured Farmer
						coord = { 45.4, 72.4, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Farmer Deal rescued
						provider = { "n", 137459 },	-- Farmer Deal
						coord = { 46.2, 72.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50697, {	-- Bomb Beats Rock
				sourceQuests = { 50675 },	-- Treasure Hunting
				qgs = {
					134710,	-- Moxie Lockspinner
					134882,	-- Moxie Lockspinner (alternate ID)
				},
				coord = { 44.4, 55.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(3, {	-- 0/1 Eastern Cave Opened
						providers = {
							{ "n", 135015 },	-- Moxie's Bombs
							{ "n", 135487 },	-- Rock_2
						},
						coord = { 50.8, 58.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(49744, {	-- Bombs, Away
				sourceQuests = { 51552 },	-- The Days Are Just Packed
				provider = { "n", 130190 },	-- Sergeant Calvin
				coord = { 57.6, 66.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Horde Explosive
						providers = {
							{ "i", 155877 },	-- Horde Explosive
							{ "o", 278824 },	-- Horde Explosive
						},
						coords = {
							{ 54.4, 62.9, STORMSONG_VALLEY },
							{ 55.2, 65.3, STORMSONG_VALLEY },
							{ 55.4, 61.4, STORMSONG_VALLEY },
							{ 56.2, 66.8, STORMSONG_VALLEY },
							{ 56.5, 62.5, STORMSONG_VALLEY },
							{ 56.9, 61.4, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/2 Demolishers destroyed
						provider = { "n", 137622 },	-- Demolisher
						coord = { 55.6, 60.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51490, {	-- Border Issues
				sourceQuests = { 51489 },	-- Time to Leave
				provider = { "n", 137866 },	-- Taelia
				coord = { 57.9, 86.0, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Blockade cleared
						providers = {
							{ "n", 137985 },	-- Stormsong Sentinel
							{ "n", 137987 },	-- Stormsong Inspector
						},
						coords = {
							{ 57.6, 85.4, STORMSONG_VALLEY },
							{ 58.2, 84.2, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(49792, {	-- Bound and Oppressed
				sourceQuests = { 49887 },	-- Forced Labor
				provider = { "n", 130904 },	-- Samuel Williams
				coord = { 64.6, 62.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Anchor of Binding destroyed
						provider = { "n", 130895 },	-- Anchor of Binding
						coord = { 63.8, 60.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50810, {	-- Break 'Em Out
				sourceQuests = { 52069 },	-- More Fodder
				provider = { "n", 134720 },	-- Leo Shealds
				coord = { 42.9, 56.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(51545, {	-- Breaker Bad
				sourceQuests = { 51540 },	-- Explosive Situation
				provider = { "n", 137453 },	-- Loroja
				coord = { 35.7, 31.1, STORMSONG_VALLEY },
				groups = {
					objective(1, {	-- 0/1 Reef Breaker Destroyed
						provider = { "n", 137364 },	-- Reef Breaker
					}),
				},
			}),
			q(51159, {	-- Bring out the Big Gun
				sourceQuests = { 50909 },	-- Never Outgunned (in log or completed)
				provider = { "n", 136481 },	-- Cannon
				coord = { 60.2, 54.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Cannon Delivered
						provider = { "n", 136481 },	-- Cannon
					}),
				},
			}),
			q(51728, {	-- Burn It All Down
				sourceQuests = {	-- may also require 'get out of here'
					51752,	-- Grizzled
					51711,	-- Having a Blast
					51881,	-- The Mine Sweeper
				},
				provider = { "n", 138735 },	-- Felecia Gladstone
				coord = { 46.4, 36.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Lumber Pile burned
						provider = { "i", 160604 },	-- Patched Mine Sweeper
					}),
					objective(2, {	-- 0/2 Siege Tower burned
						provider = { "n", 137927 },	-- Siege Tower
						coord = { 48.8, 37.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51401, {	-- Carry On
				sourceQuests = { 51490 },	-- Border Issues
				provider = { "n", 137866 },	-- Taelia
				coord = { 57.9, 86.0, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					i(252395, {	-- Brennadam Coop (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			q(50621, {	-- Caught in the Net
				sourceQuests = { 49818 },	-- Trouble at Fort Daelin
				provider = { "n", 131002 },
				coord = { 30.2, 59.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Villagers freed
						provider = { "o", 279661 },	-- Naga Cage
						coord = { 29.2, 58.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/5 Fishbone Key
						provider = { "i", 159752 },	-- Fishbone Key
						crs = {
							131141,	-- Zeth'jir Scaleguard
							131143,	-- Zeth'jir Tidecaller
						},
					}),
				},
			}),
			q(50793, {	-- Cave Commotion
				sourceQuests = { 50774 },	-- No Bot Left Behind
				provider = { "n", 135067 },	-- Moxie Lockspinner
				coord = { 42.6, 54.3, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(51353, {	-- Cave of Ai'twen
				sourceQuests = {
					51339,	-- Cleaning Bills
					51343,	-- Swimming Lessons
				},
				provider = { "n", 135794 },	-- Scrollsage Nola
				coord = { 40.4, 37.0, STORMSONG_VALLEY },
			}),
			q(50158, {	-- Checking Out the Collapse
				sourceQuests = { 49755 },	-- Heavy Artillery
				provider = { "n", 130694 },	-- Mayor Roz
				coord = { 57.5, 66.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(52793, {	-- Circle the Wagons
				provider = { "n", 141769 },	-- Marilyn Hood
				coord = { 60.2, 70.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Lorraine Found
						provider = { "n", 141622 },	-- Lorraine Hood
						coord = { 63.6, 73.8, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Darion Found
						provider = { "n", 141604 },	-- Darion Hood
						coord = { 63.2, 77.6, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Mallory Found
						provider = { "n", 141603 },	-- Mallory Hood
						coord = { 64.8, 76.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51339, {	-- Cleaning Bills
				sourceQuests = { 49832 },	-- An Illegible Scroll
				provider = { "n", 135794 },	-- Scrollsage Nola
				coord = { 40.6, 45.5, STORMSONG_VALLEY },
				groups = {
					objective(1, {	-- 0/8 Sandbills cleaned
						provider = { "n", 137862 },	-- Oily Sandbill Piper
					}),
					objective(2, {	-- 0/1 Squirrel Scrubbing Solution
						provider = { "i", 63688 },	-- Squirrel Scrubbing Solution
					}),
					i(155237),	-- Nola's Shawl
					i(160384),	-- Tidespeaker Armbands
					i(160387),	-- Darkwater Armbands
					i(160390),	-- Stormchaser Wristguards
					i(160393),	-- Dread Corsair Wristguards
				},
			}),
			q(50359, {	-- Cleanup Duty
				sourceQuests = { 50343 },	-- Mayhem at Mildenhall Meadery
				provider = { "n", 132017 },	-- Ancel Mildenhall
				coord = { 68.5, 67.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Flowing Honey slain
						provider = { "n", 131663 },	-- Flowing Honey
						coord = { 69.8, 69.4, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/4 Bubbling Mead slain
						provider = { "n", 133429 },	-- Bubbling Mead
						coord = { 71.0, 69.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50706, {	-- Clearing the Delta
				sourceQuests = {
					50672,	-- Any Ammo Will Do
					50679,	-- Piercing the Shield
					50698,	-- Problem Solving With Gunpowder
				},
				provider = { "n", 131003 },
				coord = { 34.5, 47.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Zeth'jir Forces slain
						providers = {
							{ "n", 131313 },	-- Zeth'jir Seacaller
							{ "n", 131314 },	-- Zeth'jir Tidelord
							{ "n", 131315 },	-- Zeth'jir Enthraller
							{ "n", 134987 },	-- Zeth'jir Deepfighter
						},
						coords = {
							{ 32.0, 55.8, STORMSONG_VALLEY },
							{ 31.4, 48.2, STORMSONG_VALLEY },
							{ 32.0, 54.2, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(51504, {	-- Cookie Delivery
				sourceQuests = { 51335 },	-- Cookies and Cream
				provider = { "n", 136658 },	-- Marie Davenport
				coord = { 30.2, 66.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 160302,	-- Box of Cookies (PQI!)
			}),
			q(51335, {	-- Cookies and Cream
				sourceQuests = { 51215 },	-- Milking Goats
				provider = { "n", 136658 },	-- Marie Davenport
				coord = { 30.3, 66.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Cookies delivered
						provider = { "o", 288595 },	-- Warm Goat Milk
						coord = { 30.4, 66.9, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Sit in Dining Chair
						provider = { "n", 137863 },	-- Dining Chair
					}),
					objective(3, {	-- 0/1 Cookies
						provider = { "n", 137231 },	-- Plate of Cookies
					}),
				},
			}),
			q(51203, {	-- Cry Wolf
				provider = { "n", 136414 },
				coord = { 31.8, 69.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Feral Razorclaw slain
						providers = {
							{ "n", 136416 },	-- Feral Razorclaw
							{ "n", 136417 },	-- Razorclaw Alpha
							{ "n", 136418 },	-- Young Razorclaw
						},
						coords = {
							{ 27.8, 77.6, STORMSONG_VALLEY },
							{ 28.0, 79.4, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(50910, {	-- Dangerous Game
				sourceQuests = { 52067 },	-- Survivors
				provider = { "n", 135682 },	-- Patrick Eckhart
				coord = { 57.8, 55.3, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Forsaken Keenblade slain
						provider = { "n", 136439 },	-- Forsaken Keenblade
						coord = { 60.2, 54.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52130, {	-- Deadliest Cache: Carpe Diem
				sourceQuests = { 50418 },	-- Deadliest Cache: Sink and Swim
				provider = { "n", 133576 },	-- Coxswain Hook
				coord = { 26.0, 55.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Listen to Coxswain Hook's tale
						provider = { "n", 133576 },	-- Coxswain Hook
						coord = { 26.0, 55.2, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Northern Signal Fire lit
						provider = { "o", 296227 },	-- Signal Fire
					}),
					objective(3, {	-- 0/1 Southern Signal Fire lit
						provider = { "o", 296226 },	-- Signal Fire
					}),
					objective(6, {	-- 0/1 Jump down Barathruum's gullet
						provider = { "n", 140955 },	-- Barathruum <The Forgotten Colossus>
					}),
				},
			}),
			q(50391, {	-- Deadliest Cache: Gun Fishin'
				sourceQuests = { 50376 },	-- Deadliest Cache: Reel Big Fish
				provider = { "n", 133577 },	-- Master Gunner Line
				coord = { 25.9, 55.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Listen to Master Gunner Line's tale
						provider = { "n", 133577 },	-- Master Gunner Line
						coord = { 25.8, 55.2, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Slagshot Slammer
						providers = {
							{ "i", 157783 },	-- Slagshot Slammer
							{ "o", 281305 },	-- Slagshot Slammer
						},
						coord = { 25.9, 55.2, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/3 Mountains of fish
						provider = { "o", 281317 },	-- Slagshot Fishflayer
						coord = { 25.9, 54.6, STORMSONG_VALLEY },
					}),
					objective(4, {	-- 0/25 Drowned Horror slain
						provider = { "n", 140524 },	-- Drowned Horror
						coord = { 25.8, 54.8, STORMSONG_VALLEY },
					}),
					objective(5, {	-- 0/4 Writhing Horror slain
						provider = { "n", 133792 },	-- Writhing Horror
						coord = { 26.2, 54.0, STORMSONG_VALLEY },
					}),
					objective(6, {	-- 0/1 Ozumat slain
						provider = { "n", 133797 },	-- Ozumat <Fiend of the Dark Below>
						coord = { 25.0, 50.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50376, {	-- Deadliest Cache: Reel Big Fish
				sourceQuests = { 53045 },	-- Surveying the Wharf
				provider = { "n", 133576 },	-- Coxswain Hook
				coord = { 26.0, 55.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Listen to Coxswain Hook's tale
						provider = { "n", 133576 },	-- Coxswain Hook
						coord = { 26.0, 55.2, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/12 Land Shark slain
						provider = { "n", 133613 },	-- Land Shark
						coord = { 26.0, 55.6, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Land Shark Alpha slain
						provider = { "n", 133650 },	-- Tidemaw <Land Shark Alpha>
						coord = { 26.2, 52.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50418, {	-- Deadliest Cache: Sink and Swim
				sourceQuests = { 50391 },	-- Deadliest Cache: Gun Fishin'
				provider = { "n", 133578 },	-- "Sinker"
				coord = { 25.8, 55.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(50622, {	-- Deal's Off
				sourceQuests = {
					50136,	-- Farming Stimulator
					50088,	-- Golden Fields Forever
				},
				provider = { "n", 132118 },	-- Farmer Burton
				coord = { 51.6, 66.0, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(51220, {	-- Deep Sea Venture
				sourceQuests = { 51427 },	-- I Like Turtles
				provider = { "n", 137453 },
				coord = { 35.7, 31.2, STORMSONG_VALLEY },
				groups = {
					objective(1, {	-- 0/6 Venture Co. Seawrench slain
						provider = { "n", 137544 },	-- Venture Co. Seawrench
						coord = { 36.4, 23.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53097, {	-- Despondent Ablutions
				sourceQuests = { 50386 },	-- Flush Them Out
				qgs = {
					133640,	-- Wayne the Ancestral (A)
					143565,	-- Wayne the Ancestral (H)
				},
				coord = { 78.5, 54.8, STORMSONG_VALLEY },
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Purifying Effigy inspected
						provider = { "o", 294032 },	-- Purifying Effigy
						coord = { 76.3, 50.7, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Violent Expurgation slain
						provider = { "n", 142996 },	-- Violent Expurgation
						coord = { 76.2, 50.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50070, {	-- Detective Mildenhall
				sourceQuests = { 50343 },	-- Mayhem at Mildenhall Meadery
				provider = { "n", 132017 },	-- Ancel Mildenhall
				coord = { 68.5, 67.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Clues Found
						providers = {
							{ "o", 281213 },	-- Honey Soaked Boot
							{ "o", 281234 },	-- Misplaced Flask
							{ "o", 280929 },	-- Rough Map
							{ "o", 281235 },	-- Crystallized Honey Fragment
						},
						coords = {
							{ 68.6, 69.0, STORMSONG_VALLEY },
							{ 68.0, 70.9, STORMSONG_VALLEY },
							{ 69.2, 70.6, STORMSONG_VALLEY },
							{ 70.7, 69.6, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/1 Brewmaster's Treatise Vol. 1
						providers = {
							{ "i", 156628 },	-- Brewmaster's Treatise Vol. 1
							{ "o", 280646 },	-- Brewmaster's Treatise Vol. 1
						},
						coord = { 69.1, 69.3, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50064, {	-- Don't Go in the Basement
				sourceQuests = {
					50359,	-- Cleanup Duty
					50070,	-- Detective Mildenhall
				},
				provider = { "n", 132017 },	-- Ancel Mildenhall
				coord = { 70.6, 69.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 The Brue slain
						provider = { "n", 131861 },	-- The Brue
						coord = { 70.8, 69.0, STORMSONG_VALLEY },
					}),
					i(160331),	-- Apiarist's Protective Drape
					i(160346),	-- Honey-Artisan's Ring
				},
			}),
			q(51352, {	-- Don't Play with Matches
				provider = { "n", 135795 },	-- Toki
				coord = { 40.6, 45.5, STORMSONG_VALLEY },
				groups = {
					objective(1, {	-- 0/10 Venture Co. Firestarter slain
						providers = {
							{ "n", 137110 },	-- Venture Co. Firestarter
							{ "n", 138092 },	-- Venture Co. Firestarter
							{ "n", 138095 },	-- Venture Co. Firestarter
							{ "n", 137500 },	-- Venture Co. Firestarter
							{ "n", 138093 },	-- Venture Co. Firestarter
						},
					}),
					objective(2, {	-- 0/2 Venture Co. Oiler slain
						provider = { "n", 137065 },	-- Venture Co. Oiler
						coord = { 37.0, 40.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50741, {	-- Don't Turtle
				sourceQuests = {
					50704,	-- Anchors Aweigh Too Much
					50697,	-- Bomb Beats Rock
					50696,	-- Fun With Magnets
					50691,	-- Not on Our Payroll
				},
				provider = { "n", 134702 },	-- Nedly Grinner
				coord = { 44.4, 55.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak to Moxie
						provider = { "n", 135067 },	-- Moxie Lockspinner
						coord = { 42.6, 54.2, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Speak to Maokka
						provider = { "n", 135033 },	-- Maokka <Tortollan Seekers>
						coord = { 42.6, 54.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(49746, {	-- Dousing the Flames
				provider = { "n", 130694 },	-- Mayor Roz
				coord = { 57.6, 66.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Fires doused
						provider = { "n", 130820 },	-- Raging Fire
					}),
				},
			}),
			q(50753, {	-- Earl-E Bot Gets the Worm
				sourceQuests = { 50741 },	-- Don't Turtle
				provider = { "n", 135067 },	-- Moxie Lockspinner
				coord = { 42.6, 54.3, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 158635,	-- Remote Earl-E Designator (PQI!)
				groups = {
					objective(1, {	-- 0/8 Mud Worm Meat
						provider = { "i", 158636 },	-- Mud Worm Meat
						coord = { 40.8, 52.4, STORMSONG_VALLEY },
						cr = 135135,	-- Mud Feeder
					}),
					i(160514, {	-- Maokka's Box
						i(158679),	-- Maokka's Carving
					}),
				},
			}),
			q(50645, {	-- Eeling in a Big One
				sourceQuests = { 50635 },	-- The Shifting Tides
				provider = { "n", 131014 },	-- Rikal
				coord = { 34.9, 47.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/16 Abyssal Fang
						provider = { "i", 158181 },	-- Abyssal Fang
						coord = { 32.4, 44.8, STORMSONG_VALLEY },
						cr = 129980,	-- Abyssal Eel
					}),
				},
			}),
			q(51207, {	-- Ettin It Done
				sourceQuests = { 51335 },	-- Cookies and Cream
				provider = { "n", 136658 },	-- Marie Davenport
				coord = { 30.2, 66.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Ettin slain
						providers = {
							{ "n", 136419 },	-- Ettin Stoneflinger
							{ "n", 136421 },	-- Ettin Earthcrusher
						},
						coords = {
							{ 36.6, 72.4, STORMSONG_VALLEY },
							{ 35.2, 72.4, STORMSONG_VALLEY },
						},
					}),
					i(160052),	-- Flour Bomb (QI!)
					i(160333),	-- Tidespeaker Shoes
					i(160336),	-- Darkwater Footwraps
					i(160339),	-- Stormchaser Footguards
					i(160342),	-- Dread Corsair Footguards
					i(160383),	-- Tidespeaker Wristwraps
					i(160386),	-- Darkwater Wristwraps
					i(160389),	-- Stormchaser Bindings
					i(160392),	-- Dread Corsair Armguards
				},
			}),
			q(51540, {	-- Explosive Situation
				sourceQuests = { 51353 },	-- Cave of Ai'twen
				provider = { "o", 290138 },	-- Bot Buster Bomb
				coord = { 37.8, 28.5, STORMSONG_VALLEY },
				-- SQ needs confirmation
				groups = {
					objective(1, {	-- 0/5 Bot Buster Bomb
						providers = {
							{ "i", 160397 },	-- Bot Buster Bomb
							{ "o", 286954 },	-- Bot Buster Bomb
						},
					}),
					objective(2, {	-- 0/1 Bot Cluster Bomb
						provider = { "i", 160556 },	-- Bot Cluster Bomb
					}),
				},
			}),
			q(51712, {	-- Eye for an Eye
				sourceQuests = {
					51728,	-- Burn it All Down
					51720,	-- Get Shredded
					51723,	-- Saw Dusted
				},
				provider = { "n", 138735 },	-- Felecia Gladstone
				coord = { 51.2, 36.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Pilot Prototype Shredder
						provider = { "n", 138904 },	-- Prototype Shredder MK-03
						coord = { 51.2, 36.8, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/8 Warfang Buildings burned
						providers = {
							{ "n", 138683 },	-- General Blackstone
							{ "n", 135264 },	-- Hardened Grunt
							{ "n", 135362 },	-- Wizened Necrolyte
							{ "n", 136090 },	-- Sin'dorei Battlemage
							{ "n", 151267 },	-- Veteran Berserker
							{ "n", 135266 },	-- Wizened Shaman
							{ "n", 135754 },	-- Deathguard Shocktrooper
							{ "n", 151264 },	-- Seasoned Hunter
							{ "n", 151268 },	-- Deathguard Shocktrooper
							{ "n", 135267 },	-- Seasoned Hunter
							{ "n", 135904 },	-- Veteran Berserker
							{ "n", 151266 },	-- Wizened Shaman
						},
					}),
				},
			}),
			q(50784, {	-- Eye of the Storm
				sourceQuests = {
					50780,	-- Oathbound
					50783,	-- The Abyssal Council
				},
				provider = { "n", 136497 },	-- Tideguard Victoria
				coord = { 61.7, 36.3, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(49995, {	-- Fabricated Fabrications
				sourceQuests = { 49975 },	-- Rest in the Depths
				provider = { "n", 131248 },	-- Samuel Williams
				coord = { 66.4, 56.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Warship Blueprint
						provider = { "i", 156607 },	-- Warship Blueprint
						crs = {
							130039,	-- Brinebrawn Cannoneer
							130531,	-- Shipwright Turncoat
							139571,	-- Stormfused Strikesmith
						},
					}),
				},
			}),
			q(50644, {	-- Facing the Invaders
				sourceQuests = { 50635 },	-- The Shifting Tides
				provider = { "n", 131003 },	-- Specialist Wembley
				coord = { 34.5, 47.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Northern Naga forces slain
						providers = {
							{ "n", 130822 },	-- Zeth'jir Enthraller
							{ "n", 131084 },	-- Zeth'jir Tideguard
							{ "n", 131778 },	-- Zeth'jir Undertow
							{ "n", 130823 },	-- Zeth'jir Tidemaiden
							{ "n", 131085 },	-- Zeth'jir Tidelord
						},
					}),
				},
			}),
			q(50136, {	-- Farming Stimulator
				sourceQuests = {
					50134,	-- Gadgets and Gizmos Aplenty
					50135,	-- Stop Vining
				},
				provider = { "n", 132118 },	-- Farmer Burton
				coord = { 51.5, 65.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/30 Enemies slain
						providers = {
							{ "n", 131645 },	-- Briarback Rider
							{ "n", 132204 },	-- Razorspine Thornling
							{ "n", 132206 },	-- Grasping Thorns
						},
						coords = {
							{ 50.2, 65.4, STORMSONG_VALLEY },
							{ 49.8, 65.0, STORMSONG_VALLEY },
							{ 49.2, 65.2, STORMSONG_VALLEY },
						},
					}),
					i(155197),	-- Darkwater Bracers
					i(155195),	-- Dread Corsair Bracers
					i(155196),	-- Stormchaser Bracers
					i(155194),	-- Tidespeaker Cuffs
					i(155235),	-- Vineshaper's Grasp
				},
			}),
			q(52512, {	-- Fate's End
				sourceQuests = { 52511 },	-- Opening the Way
				provider = { "n", 141223 },	-- Brother Pike
				coord = { 21.3, 69.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(3, {	-- 0/1 Herald of Gorak Tul slain
						provider = { "n", 139993 },	-- Herald of Gorak Tul
						coord = { 6.4, 30.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50493, {	-- Fetching Wrex
				sourceQuests = { 50504 },	-- Honey Glazed Sam
				provider = { "n", 134028 },	-- Sam Robinson
				coord = { 72.7, 72.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Shatter Crystallized Honey
						provider = { "o", 281495 },	-- Crystallized Honey
						coord = { 68.8, 72.8, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Wrex rescued
						provider = { "n", 133165 },	-- Wrex
						coord = { 69.0, 79.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50649, {	-- Filching from Thieves
				sourceQuests = { 50635 },	-- The Shifting Tides
				provider = { "n", 131014 },	-- Rikal
				coord = { 34.9, 47.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/7 Tidal Beacon
						providers = {
							{ "i", 158183 },	-- Tidal Beacon
							{ "o", 281832 },	-- Tidal Beacon
						},
						coords = {
							{ 30.8, 43.7, STORMSONG_VALLEY },
							{ 32.3, 41.0, STORMSONG_VALLEY },
							{ 32.4, 44.9, STORMSONG_VALLEY },
							{ 33.2, 42.7, STORMSONG_VALLEY },
							{ 33.4, 40.7, STORMSONG_VALLEY },
							{ 33.4, 43.9, STORMSONG_VALLEY },
							{ 34.2, 41.8, STORMSONG_VALLEY },
							{ 34.6, 43.5, STORMSONG_VALLEY },
							{ 35.6, 41.7, STORMSONG_VALLEY },
							{ 36.1, 42.9, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(51371, {	-- Flavorable Offering
				sourceQuests = { 51353 },	-- Cave of Ai'twen
				provider = { "n", 137453 },	-- Loroja
				coord = { 35.7, 31.2, STORMSONG_VALLEY },
				groups = {
					objective(1, {	-- 0/50 Seaweed
						providers = {
							{ "i", 160055 },	-- Seaweed
							{ "o", 289317 },	-- Seaweed
						},
					}),
				},
			}),
			q(50386, {	-- Flush Them Out
				sourceQuests = { 50417 },	-- Ruin Has Come
				qgs = {
					133640,	-- Wayne the Ancestral (A)
					143565,	-- Wayne the Ancestral (H)
				},
				coord = { 78.6, 54.8, STORMSONG_VALLEY },
			}),
			q(49886, {	-- Follow Your Nose
				provider = { "n", 131656 },	-- Houndmaster Archibald
				coord = { 51.0, 70.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				-- UNKNOWN SOURCE. unavailable prior to doing BFA/zone intro. first noticed after doing 'heavy artillery' but could just require zone intro.
				groups = {
					objective(1, {	-- 0/5 Panicked Tunneler slain
						provider = { "n", 131646 },	-- Panicked Tunneler
						coord = { 51.4, 69.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50608, {	-- Forbidden Rites
				sourceQuests = {
					50593,	-- A Bloody Mess
					50594,	-- Beneath the Veil
					50595,	-- No Quarter
				},
				provider = { "n", 134639 },	-- Brother Pike
				coord = { 66.1, 47.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 K'thir slain
						providers = {
							{ "n", 130098 },	-- Risen Cultist
							{ "n", 134999 },	-- Brother Halsey
							{ "n", 135071 },	-- Drowned Convert
							{ "n", 134954 },	-- K'thir Seacaller
							{ "n", 135000 },	-- Abyssal Corruptor
						},
					}),
					i(158465),	-- Tidal Kris (QI!)
				},
			}),
			q(49887, {	-- Forced Labor
				sourceQuests = {
					49704,	-- Haywire Harvesters
					49706,	-- Proclamation Investigation
					49705,	-- Unnecessary Duress
				},
				provider = { "n", 130904 },	-- Samuel Williams
				coord = { 64.6, 62.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(50614, {	-- Freedom for the Sea
				sourceQuests = {
					52070,	-- Bauer Backup
					52068,	-- Helping Out, Somewhere Else
				},
				provider = { "n", 131002 },	-- Lieutenant Bauer
				coord = { 30.2, 59.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Bound Seasurge slain
						provider = { "n", 134340 },	-- Bound Seasurge
						coord = { 28.4, 60.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50264, {	-- Free the Farmhands
				sourceQuests = { 50504 },	-- Honey Glazed Sam
				provider = { "n", 134028 },	-- Sam Robinson
				coord = { 72.7, 72.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(49831, {	-- From the Depths
				sourceQuests = {
					50705,	-- A Snake With Three Heads
					50706,	-- Clearing the Delta
				},
				provider = { "n", 131000 },	-- Commander Kellam
				coord = { 34.1, 54.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Pride of Azshara slain
						provider = { "n", 131199 },	-- Pride of Azshara
						coord = { 33.4, 54.8, STORMSONG_VALLEY },
					}),
					i(160519),	-- Fort Daelin Speargun
					i(155219),	-- Zeth'jir Scaleguard Pillar
					i(160521),	-- Kellam's Longknife
					i(155198),	-- Fort Daelin Handaxe
					i(155211),	-- Storm's Wake Truncheon
					i(155217),	-- Proudmoore Battalion Pike
					i(155226),	-- Storm's Wake Baton
					i(155212),	-- Zeth'jir Tidemaiden Scepter
				},
			}),
			q(50609, {	-- From the Maw of Madness
				sourceQuests = {
					50593,	-- A Bloody Mess
					50594,	-- Beneath the Veil
					50595,	-- No Quarter
				},
				provider = { "n", 134623 },	-- Taelia
				coord = { 66.2, 47.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/1 Brother Halsey slain
						provider = { "n", 134999 },	-- Brother Halsey
						coord = { 66.4, 43.6, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Samuel Williams saved
						provider = { "n", 134983 },	-- Samuel Williams
						coord = { 66.4, 43.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50696, {	-- Fun With Magnets
				sourceQuests = { 50675 },	-- Treasure Hunting
				qgs = {
					134710,	-- Moxie Lockspinner
					134882,	-- Moxie Lockspinner (alternate ID)
				},
				coord = { 44.4, 55.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 158226,	-- Magnetized Metal Collector (PQI!)
				groups = {
					objective(1, {	-- 0/60 Lost Coin
						provider = { "i", 160668 },	-- Lost Coin
					}),
				},
			}),
			q(50134, {	-- Gadgets and Gizmos Aplenty
				sourceQuests = { 50158 },	-- Checking Out the Collapse
				provider = { "n", 132118 },	-- Farmer Burton
				coord = { 51.5, 65.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Harvester Gizmo
						provider = { "i", 156648 },	-- Harvester Gizmo
					}),
				},
			}),
			q(50610, {	-- Gathering Storm
				sourceQuests = {
					50593,	-- A Bloody Mess
					50594,	-- Beneath the Veil
					50595,	-- No Quarter
				},
				provider = { "n", 134639 },	-- Brother Pike
				coord = { 66.1, 47.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/4 Focusing Rods placed
						provider = { "n", 134980 },	-- Focusing Rod
					}),
				},
			}),
			q(51726, {	-- Get Out of Here
				provider = { "n", 138924 },	-- Holger Nash
				coord = { 67.5, 38.6, 1182 },	-- Saltstone Mine
				races = ALLIANCE_ONLY,
				-- unknown SQ. picked up after picking up "having a blast"
				groups = {
					objective(1, {	-- 0/6 Captured Miner freed
						provider = { "n", 136333 },	-- Captured Miner
						coord = { 47.6, 34.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51720, {	-- Get Shredded
				sourceQuests = {	-- may also require 'get out of here'
					51752,	-- Grizzled
					51711,	-- Having a Blast
					51881,	-- The Mine Sweeper
				},
				provider = { "n", 138735 },	-- Felecia Gladstone
				coord = { 46.4, 36.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Energized Core
						provider = { "i", 160595 },	-- Energized Core
						coord = { 49.6, 38.8, STORMSONG_VALLEY },
						cr = 137915,	-- Goblin Shredder
					}),
					objective(2, {	-- 0/1 Grizz's Key
						provider = { "i", 160593 },	-- Grizz's Key
						cr = 138582,	-- Chief Engineer Grizz
					}),
				},
			}),
			q(50069, {	-- Goldfield's War
				sourceQuests = {
					50041,	-- A Pocket Full of Shells
					50065,	-- A Reason to Stay
				},
				provider = { "n", 129808 },	-- Farmer Goldfield
				coord = { 50.7, 73.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Slay invaders
						providers = {
							{ "n", 131949 },	-- Briarback Raider
							{ "n", 138700 },	-- Briarback Shaper
							{ "n", 138734 },	-- Grasping Thorns
							{ "n", 131951 },	-- Warboar
							{ "n", 138733 },	-- Briarback Crusher
							{ "n", 131980 },	-- Brug Housesmash
						},
					}),
				},
			}),
			q(50088, {	-- Golden Fields Forever
				sourceQuests = { 50069 },	-- Goldfield's War
				provider = { "n", 129808 },	-- Farmer Goldfield
				coord = { 50.7, 73.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 River Carnations
						providers = {
							{ "i", 160558 },	-- River Carnations
							{ "o", 290820 },	-- River Carnations
						},
						coord = { 51.6, 75.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51314, {	-- Grain Drain
				provider = { "n", 137094 },	-- Farmer Max
				coord = { 55.0, 67.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Sack of Grain
						providers = {
							{ "i", 155878 },	-- Sack of Grain
							{ "o", 278827 },	-- Sack of Grain
						},
						coords = {
							{ 51.6, 63.0, STORMSONG_VALLEY },
							{ 51.7, 64.0, STORMSONG_VALLEY },
							{ 52.6, 66.4, STORMSONG_VALLEY },
							{ 52.8, 65.3, STORMSONG_VALLEY },
							{ 53.8, 65.3, STORMSONG_VALLEY },
							{ 54.4, 67.2, STORMSONG_VALLEY },
							{ 55.2, 69.4, STORMSONG_VALLEY },
							{ 55.7, 70.6, STORMSONG_VALLEY },
							{ 55.9, 67.9, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(51752, {	-- Grizzled
				sourceQuests = { 52065 },	-- Worse Than it Looks
				provider = { "n", 138735 },	-- Felecia Gladstone
				coord = { 46.9, 47.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Chief Engineer Grizz slain
						provider = { "n", 138582 },	-- Chief Engineer Grizz
					}),
					i(160348),	-- Tidespeaker Handwraps
					i(160351),	-- Darkwater Mitts
					i(160354),	-- Stormchaser Strikers
					i(160357),	-- Dread Corsair Strikers
					i(158686),	-- Tidespeaker Slippers
					i(158688),	-- Darkwater Treads
					i(158687),	-- Stormchaser Striders
					i(158685),	-- Dread Corsair Warboots
				},
			}),
			q(51492, {	-- Gunpowder Plot
				provider = { "n", 136574 },	-- Charles Davenport
				coord = { 29.8, 67.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					i(159776),	-- Gunpowder (QI!)
					i(160350),	-- Darkwater Handwraps
					i(160356),	-- Dread Corsair Gloves
					i(160353),	-- Stormchaser Handguards
					i(160347),	-- Tidespeaker Grips
					i(160362),	-- Darkwater Britches
					i(160368),	-- Dread Corsair Pants
					i(160365),	-- Stormchaser Pants
					i(160359),	-- Tidespeaker Pantaloons
				},
			}),
			q(51711, {	-- Having a Blast
				provider = { "n", 138735 },	-- Felecia Gladstone
				coord = { 46.9, 47.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				-- unknown SQ. possibly #50909, 'never outgunned'?
				groups = {
					objective(1, {	-- 0/1 Bundle of Dynamite
						providers = {
							{ "i", 160738 },	-- Bundle of Dynamite
							{ "o", 291135 },	-- Bundle of Dynamite
						},
						coords = {
							{ 46.8, 37.0, STORMSONG_VALLEY },
							{ 47.7, 38.4, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/16 Warfang Miner slain
						providers = {
							{ "n", 136015 },	-- Warfang Miner
							{ "n", 138546 },	-- Mine Excavator
						},
						coords = {
							{ 46.6, 36.2, STORMSONG_VALLEY },
							{ 46.4, 36.8, STORMSONG_VALLEY },
						},
					}),
					objective(3, {	-- 0/4 Mine Technician slain
						provider = { "n", 138521 },	-- Mine Technician
						coord = { 44.3, 35.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(49704, {	-- Haywire Harvesters
				sourceQuests = { 49703 },	-- House Stormsong
				provider = { "n", 130715 },	-- Taelia
				coord = { 63.4, 64.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Drenched Mainspring
						provider = { "i", 155829 },	-- Drenched Mainspring
						coord = { 61.7, 64.1, STORMSONG_VALLEY },
						cr = 130131,	-- Rewired Harvester
					}),
				},
			}),
			q(49755, {	-- Heavy Artillery
				sourceQuests = {
					49744,	-- Bombs, Away
					49746,	-- Dousing the Flames
					49745,	-- You Have Their Orders
				},
				provider = { "n", 130694 },	-- Mayor Roz
				coord = { 57.6, 66.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Commander Wormwood slain
						provider = { "n", 130899 },	-- Commander Wormwood
						coord = { 56.2, 58.4, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/100% Horde forces destroyed
						providers = {
							{ "n", 139170 },	-- Demolisher
							{ "n", 139176 },	-- Siege Tower
							{ "n", 139165 },	-- Orc Raider
							{ "n", 139168 },	-- Bloodthirsty Headhunter
							{ "n", 139169 },	-- Rampaging Grunt
							{ "n", 139245 },	-- Wind Rider Bombardier
							{ "n", 139167 },	-- Sapper Technician
						},
					}),
					i(158692),	-- Darkwater Cinch
					i(160364),	-- Darkwater Legwraps
					i(158689),	-- Dread Corsair Greatbelt
					i(160370),	-- Dread Corsair Wargreaves
					i(158691),	-- Stormchaser Cincture
					i(160367),	-- Stormchaser Greaves
					i(158690),	-- Tidespeaker Cord
					i(160361),	-- Tidespeaker Pants
					--
					h(i(161276)),	-- Lastwind Legguards
					h(i(161278)),	-- Resilient Outcast's Leggings
					h(i(161277)),	-- Scorching Sands Britches
				},
			}),
			q(52068, {	-- Helping Out, Somewhere Else
				description = WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_057BA_DESCRIPTION,
				sourceQuests = { 50742 },	-- All Laid Out For Us
				altQuests = { 52069 },	-- More Fodder
				provider = { "n", 134720 },	-- Leo Shealds
				coord = { 43.0, 56.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(50504, {	-- Honey Glazed Sam
				sourceQuests = {
					50168,	-- Royal Succession
					50162,	-- Sticky Situation
				},
				provider = { "n", 132292 },	-- Raimond Mildenhall
				coord = { 74.1, 72.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sam Robinson Rescued
						provider = { "n", 134013 },	-- Sam Robinson
						coord = { 72.8, 72.2, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Raimond Mildenhall slain
						provider = { "n", 132376 },	-- Raimond Mildenhall
						coord = { 65.8, 79.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(49703, {	-- House Stormsong
				sourceQuests = { 49725 },	-- A Risky Ploy
				provider = { "n", 130576 },	-- Brother Pike
				coord = { 59.2, 68.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					i(179386),	-- Tidesage Necklace
				},
			}),
			q(51427, {	-- I like Turtles
				sourceQuests = {
					51371,	-- Flavorable Offering
					51221,	-- Response Required
				},
				provider = { "n", 137453 },	-- Loroja <Watcher of Ai'twen>
				coord = { 35.7, 31.2, STORMSONG_VALLEY },
				groups = appendGroups(bubbleDown({ races = ALLIANCE_ONLY }, {	-- Horde characters do not earn appearances from this quest.
					i(160395),	-- Ai'twen's Light
					i(160396),	-- Ai'twen's Defender
					i(160352),	-- Darkwater Grasps
					i(160358),	-- Dread Corsair Grips
					i(160355),	-- Stormchaser Handcovers
					i(160349),	-- Tidespeaker Mittens
					--
					h(i(161284)),	-- Faithless Dinorider's Focus
					h(i(161286)),	-- Faithless Dinorider's Shield
				}), {
					objective(1, {	-- 0/1 Offering Placed
						provider = { "n", 137717 },	-- Seaweed offering
						coord = { 35.6, 31.2, STORMSONG_VALLEY },
					}),
				}),
			}),
			q(50385, {	-- Indefatigable Purpose
				sourceQuests = { 53105 },	-- Misplaced Faith
				qgs = {
					133640,	-- Wayne the Ancestral (A)
					143565,	-- Wayne the Ancestral (H)
				},
				coord = { 78.5, 54.8, STORMSONG_VALLEY },
				lvl = 50,
				qi = 157771,	-- Holy Water (PQI!)
				groups = {
					objective(1, {	-- 0/3 Drowned Altars cleansed
						provider = { "o", 281287 },	-- Drowned Altar
						coord = { 79.8, 55.5, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50802, {	-- Iron Low Tide
				sourceQuests = { 52069 },	-- More Fodder
				provider = { "n", 134720 },	-- Leo Shealds
				coord = { 42.9, 56.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Irontide Pirates slain
						providers = {
							{ "n", 138167 },	-- Irontide Trickshot
							{ "n", 138170 },	-- Irontide Cutthroat
							{ "n", 138755 },	-- Irontide Slaver
							{ "n", 138168 },	-- Irontide Coin Hauler
							{ "n", 138212 },	-- Irontide Keelhauler
							{ "n", 138789 },	-- Irontide Pillager
						},
					}),
				},
			}),
			q(50803, {	-- I Want It All Now
				sourceQuests = { 50793 },	-- Cave Commotion
				provider = { "n", 135330 },	-- Nedly Grinner
				coord = { 41.1, 54.0, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Irontide Coin Bag
						providers = {
							{ "i", 160481 },	-- Irontide Coin Bag
							{ "o", 290538 },	-- Irontide Coin Bag
							{ "o", 290541 },	-- Irontide Coin Bag
						},
						coords = {
							{ 40.7, 55.9, STORMSONG_VALLEY },
							{ 40.5, 55.6, STORMSONG_VALLEY },
						},
						crs = {
							138044,	-- Chief Mate Katie Six-Toes
							138167,	-- Irontide Trickshot
							138168,	-- Irontide Coin Hauler
							138170,	-- Irontide Cutthroat
							138212,	-- Irontide Keelhauler
							138350,	-- Irontide Cook
							138755,	-- Irontide Slaver
							140666,	-- Irontide Crusher
						},
					}),
				},
			}),
			q(50354, {	-- Look Out!
				sourceQuests = { 50622 },	-- Deal's Off
				provider = { "n", 133953 },	-- Mayor Roz
				coord = { 44.7, 64.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 156516,	-- Sedative Quill (PQI!)
				groups = {
					objective(1, {	-- 0/6 Briarback Lookouts slain
						provider = { "n", 130073 },	-- Briarback Lookout
						coord = { 43.2, 70.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51278, {	-- Lost and Forgotten
				sourceQuests = { 50781 },	-- A Bridge Too Far
				provider = { "n", 136933 },	-- Brother Pike
				coord = { 70.2, 36.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/100% Dead Ringer filled
						providers = {
							{ "n", 137215 },	-- Abyssal Zealot
							{ "n", 137188 },	-- Twisted Current
							{ "n", 137202 },	-- Fallen Hullwarden
							{ "n", 137212 },	-- Abyssal Prophet
							{ "n", 137189 },	-- Charged Gale
						},
					}),
				},
			}),
			q(52513, {	-- Lost in Darkness
				sourceQuests = { 52512 },	-- Fate's End
				provider = { "n", 141223 },
				coord = { 6.64, 31.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(49791, {	-- Lost, Not Forgotten
				sourceQuests = {
					49704,	-- Haywire Harvesters
					49706,	-- Proclamation Investigation
					49705,	-- Unnecessary Duress
				},
				provider = { "n", 130714 },	-- Brother Pike
				coord = { 63.4, 64.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Souls recovered
						provider = { "i", 155919 },	-- Dead Ringer
					}),
				},
			}),
			q(51582, {	-- Make it Mildenhall
				provider = { "o", 290537 },	-- Help Wanted
				coord = { 66.3, 57.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(53369, {	-- Make Loh Go
				sourceQuests = { 51352 },	-- Don't Play With Matches
				provider = { "n", 135795 },	-- Toki
				coord = { 40.2, 37.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak with Toki
						provider = { "n", 135795 },	-- Toki
						coord = { 40.2, 37.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50389, {	-- Malign Inspiration
				sourceQuests = { 50385 },	-- Indefatigable Purpose
				qgs = {
					133640,	-- Wayne the Ancestral (A)
					143565,	-- Wayne the Ancestral (H)
				},
				coord = { 78.5, 54.8, STORMSONG_VALLEY },
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Enchanting Siren slain
						provider = { "n", 133786 },	-- Enchanting Siren
						coord = { 85.2, 50.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50343, {	-- Mayhem at Mildenhall Meadery
				sourceQuests = { 51582 },	-- Make it Mildenhall
				provider = { "n", 131793 },	-- Ancel Mildenhall
				coord = { 68.8, 65.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(49793, {	-- Means to an End
				sourceQuests = {
					49704,	-- Haywire Harvesters
					49706,	-- Proclamation Investigation
					49705,	-- Unnecessary Duress
				},
				provider = { "n", 130714 },	-- Brother Pike
				coord = { 63.4, 64.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Tidal Kris
						provider = { "n", 130913 },	-- Tidal Kris
					}),
					objective(2, {	-- 0/1 Abyssal Beacon
						provider = { "n", 130915 },	-- Abyssal Beacon
					}),
					objective(3, {	-- 0/1 Wavecaller's Mantle
						provider = { "n", 130917 },	-- Wavecaller's Mantle
					}),
				},
			}),
			q(51209, {	-- Mighty Grokkfist
				sourceQuests = { 51504 },	-- Cookie Delivery
				provider = { "n", 136574 },	-- Charles Davenport
				coord = { 36.1, 74.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 160063,	-- Pack of Rats (PQI!)
				groups = {
					objective(1, {	-- 0/1 Grokkfist slain
						provider = { "n", 136420 },	-- Grokkfist
						coord = { 38.6, 71.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51215, {	-- Milking Goats
				sourceQuests = {
					51205,	-- Aww, Rats!
					51251,	-- Basement Dwellers
					51492,	-- Gunpowder Plot
				},
				provider = { "n", 136658 },	-- Marie Davenport
				coord = { 30.3, 66.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 159782,	-- Milk Pail (PQI!)
				groups = {
					objective(1, {	-- 0/6 Mountain Goat Milk
						provider = { "i", 159781 },	-- Mountain Goat Milk
					}),
				},
			}),
			q(53105, {	-- Misplaced Faith
				sourceQuests = { 50388 },	-- The Weight of My Ambition
				qgs = {
					133640,	-- Wayne the Ancestral (A)
					143565,	-- Wayne the Ancestral (H)
				},
				coord = { 78.5, 54.8, STORMSONG_VALLEY },
				lvl = 120,
				groups = { i(163212) },	-- Cleansing Thurible (QI!)
			}),
			q(52069, {	-- More Fodder
				description = WITHOUT_USING_THE_PARTY_SYNC_FEATURE_YOU_CANNOT_6FCCC_DESCRIPTION,
				sourceQuests = { 49831 },	-- From the Depths
				altQuests = { 52068 },	-- Helping Out, Somewhere Else
				provider = { "n", 131343 },	-- Williams
				coord = { 33.2, 45.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(50909, {	-- Never Outgunned
				sourceQuests = { 52067 },	-- Survivors
				provider = { "n", 135874 },	-- Lea Martinel
				coord = { 57.9, 55.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/15 Rebel Weapons
						provider = { "i", 159713 },	-- Rebel Weapons
						crs = {
							136584,	-- Horde Axethrower
							136587,	-- Horde Raider
							139570,	-- Horde Scout
							139977,	-- Outpost Assembler
						},
					}),
				},
			}),
			q(50774, {	-- No Bot Left Behind
				sourceQuests = { 50753 },	-- Earl-E Bot Gets the Worm
				provider = { "n", 135067 },	-- Moxie Lockspinner
				coord = { 42.6, 54.3, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Mud Burrow Guardian slain
						provider = { "n", 135236 },	-- Mud Burrow Guardian
						coord = { 39.6, 51.6, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Save Earl-E
						provider = { "n", 135224 },	-- Earl-E <Stolen Bot>
						coord = { 39.6, 51.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50595, {	-- No Quarter
				sourceQuests = { 49998 },	-- Voices Below
				provider = { "n", 134623 },	-- Taelia
				coord = { 66.2, 47.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Skeletons slain
						providers = {
							{ "n", 129981 },	-- Tidebound Corsair
							{ "n", 130088 },	-- Drowned Harpooner
							{ "n", 134450 },	-- Risen Bloodhound
						},
						coords = {
							{ 66.6, 42.4, STORMSONG_VALLEY },
							{ 66.8, 42.2, STORMSONG_VALLEY },
							{ 67.0, 41.2, STORMSONG_VALLEY },
						},
					}),
					objective(2, {	-- 0/4 Tidesage Seacaller slain
						providers = {
							{ "n", 130094 },	-- Tidesage Seacaller
							{ "n", 134954 },	-- K'thir Seacaller
						},
						coord = { 65.8, 42.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50691, {	-- Not On Our Payroll
				sourceQuests = { 50675 },	-- Treasure Hunting
				provider = { "n", 134702 },	-- Nedly Grinner
				coord = { 44.4, 55.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Restless Stone slain
						provider = { "n", 134966 },	-- Restless Stone
						coord = { 46.8, 53.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50780, {	-- Oathbound
				sourceQuests = { 50612 },	-- A House Divided
				provider = { "n", 135517 },	-- Tideguard Victoria
				coord = { 60.9, 41.3, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Rod of Tides claimed
						provider = { "n", 135588 },	-- Rod of Tides
					}),
					objective(2, {	-- 0/1 Rod of Tides
						providers = {
							{ "i", 159157 },	-- Rod of Tides
							{ "o", 286953 },	-- Rod of Tides
						},
						coord = { 59.1, 38.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52511, {	-- Opening the Way
				sourceQuests = { 52510 },	-- Shrine of the Storm: The Missing Ritual
				provider = { "n", 141223 },	-- Brother Pike
				coord = { 21.3, 69.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(50679, {	-- Piercing the Shield
				sourceQuests = {
					50644,	-- Facing the Invaders
					50653,	-- Reclaiming Our Defenses
				},
				provider = { "n", 131003 },
				coord = { 34.5, 47.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Zeth'jir Channeling Rod
						provider = { "i", 158200 },	-- Zeth'jir Channeling Rod
						coord = { 30.7, 51.3, STORMSONG_VALLEY },
						cr = 130824,	-- Zeth'jir Seacaller
					}),
					i(160885),	-- Fort Daelin Lantern
					i(160360),	-- Tidespeaker Legwarmers
					i(160363),	-- Darkwater Pants
					i(160366),	-- Stormchaser Leggings
					i(160369),	-- Dread Corsair Legguards
					---
					h(i(161285)),	-- Faithless Wingrider's Focus
				},
			}),
			q(50698, {	-- Problem Solving with Gunpowder
				sourceQuests = {
					50644,	-- Facing the Invaders
					50653,	-- Reclaiming Our Defenses
				},
				provider = { "n", 131003 },
				coord = { 34.5, 47.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Explosive Traps armed
						provider = { "o", 281879 },	-- Live Explosive Trap
						coord = { 30.7, 51.3, STORMSONG_VALLEY },
					}),
				},
			}),
			q(49706, {	-- Proclamation Investigation
				sourceQuests = { 49703 },	-- House Stormsong
				provider = { "n", 130714 },	-- Brother Pike
				coord = { 63.4, 64.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(51310, {	-- Raiders of the Lost Crop
				provider = { "n", 137094 },	-- Farmer Max
				coord = { 55.0, 67.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Orc Raider slain
						provider = { "n", 137104 },	-- Orc Raider
						coord = { 53.2, 66.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(49996, {	-- Rearmament
				sourceQuests = { 49975 },	-- Rest in the Depths
				provider = { "n", 131249 },	-- Taelia
				coord = { 66.4, 56.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Stormfused Weapon
						providers = {
							{ "i", 156609 },	-- Stormfused Weapon
							{ "o", 280926 },	-- Abyssal Spear
							{ "o", 280927 },	-- Thundershot Rifle
						},
						coords = {
							{ 68.1, 50.8, STORMSONG_VALLEY },
							{ 69.0, 50.5, STORMSONG_VALLEY },
							{ 69.4, 51.9, STORMSONG_VALLEY },
							{ 69.4, 53.2, STORMSONG_VALLEY },
							{ 69.8, 51.5, STORMSONG_VALLEY },
							{ 70.3, 50.4, STORMSONG_VALLEY },
							{ 70.3, 50.6, STORMSONG_VALLEY },
							{ 70.4, 51.9, STORMSONG_VALLEY },
							{ 70.6, 51.2, STORMSONG_VALLEY },
							{ 70.9, 50.4, STORMSONG_VALLEY },
						},
					}),
					--
					i(155204),	-- Brineworks Boot Knife
					i(155214),	-- Brineworks Hullcracker
					i(155199),	-- Great Sea Waraxe
					i(155221),	-- Stormfused Spire
					i(155208),	-- Stormfused Striker
					i(155216),	-- Tideguard Harpoon
					i(155224),	-- Tideguard Spellblade
					i(155209),	-- Thundershot Rifle
				},
			}),
			q(50653, {	-- Reclaiming our Defenses
				sourceQuests = { 50635 },	-- The Shifting Tides
				provider = { "n", 131003 },	-- Specialist Wembley
				coord = { 34.5, 47.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Battalion Soldiers saved
						provider = { "n", 131409 },	-- Stranded Battalion Soldier
						coord = { 32.4, 41.2, STORMSONG_VALLEY },
					}),
					i(160337),	-- Darkwater Footpads
					i(160343),	-- Dread Corsair Boots
					i(155232),	-- Proudmoore Battalion Cloak
					i(160340),	-- Stormchaser Treads
					i(160334),	-- Tidespeaker Footwraps
				},
			}),
			q(50161, {	-- Recovering Raimond
				sourceQuests = { 50064 },	-- Don't Go in the Basement
				provider = { "n", 132647 },	-- Ancel Mildenhall
				coord = { 70.6, 69.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 156717,	-- Sticky Boot (PQI!)
				groups = {
					objective(1, {	-- 0/3 Journal Pages
						providers = {
							{ "i", 156808 },	-- Journal Pages
							{ "o", 280756 },	-- Discarded Pages
						},
						coords = {
							{ 72.3, 70.4, STORMSONG_VALLEY },
							{ 72.4, 68.6, STORMSONG_VALLEY },
							{ 73.4, 72.2, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(51554, {	-- Reloading
				sourceQuests = { 50909 },	-- Never Outgunned
				provider = { "n", 135874 },	-- Lea Martinel
				coord = { 57.9, 55.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
				-- may also require 'smells like trouble' and 'dangerous game'
			}),
			q(51221, {	-- Response Required
				sourceQuests = { 51353 },	-- Cave of Ai'twen
				provider = { "n", 137453 },	-- Loroja
				coord = { 35.7, 31.2, STORMSONG_VALLEY },
				groups = {
					objective(1, {	-- 0/1 Lithia Costcutter slain
						provider = { "n", 137055 },	-- Lithia Costcutter <Cost Cutting Expert>
						coord = { 37.2, 29.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(49975, {	-- Rest in the Depths
				sourceQuests = {
					49792,	-- Bound and Oppressed
					49791,	-- Lost, Not Forgotten
					49793,	-- Means to an End
					49794,	-- The Rising Tide
				},
				provider = { "n", 130714 },	-- Brother Pike
				coord = { 66.3, 56.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Souls released
						provider = { "i", 157859 },	-- Dead Ringer
					}),
				},
			}),
			q(52508, {	-- Ritual Effects
				sourceQuests = { 52453 },	-- A Forlorn Hope
				provider = { "n", 141223 },	-- Brother Pike
				coord = { 70.3, 36.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Ritual Knife
						provider = { "i", 162423 },	-- Ritual Knife
						crs = {
							137202,	-- Fallen Hullwarden
							137212,	-- Abyssal Prophet
						},
					}),
					objective(2, {	-- 0/1 Ritual Lantern
						provider = { "i", 162425 },	-- Ritual Lantern
						crs = {
							137202,	-- Fallen Hullwarden
							137212,	-- Abyssal Prophet
						},
					}),
					objective(3, {	-- 0/1 Ritual Robes
						provider = { "i", 162429 },	-- Ritual Robes
						crs = {
							137202,	-- Fallen Hullwarden
							137212,	-- Abyssal Prophet
						},
					}),
				},
			}),
			q(50168, {	-- Royal Succession
				sourceQuests = { 50161 },	-- Recovering Raimond
				provider = { "n", 132292 },	-- Raimond Mildenhall
				coord = { 74.1, 72.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Hive Mother's Stinger
						provider = { "i", 157839 },	-- Hive Mother's Stinger
						coord = { 74.8, 71.4, STORMSONG_VALLEY },
						cr = 132341,	-- Hive Mother
					}),
					objective(2, {	-- 0/1 Raimond Mildenhall slain
						provider = { "n", 132292 },	-- Raimond Mildenhall
						coord = { 74.0, 72.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50417, {	-- Ruin Has Come
				provider = { "o", 281348 },	-- Crumbling Letter
				coords = {
					{ 59.4, 68.3, STORMSONG_VALLEY },	-- Alliance
					{ 50.0, 31.8, STORMSONG_VALLEY },	-- Horde
				},
				lvl = 120,
				-- unsure if this has any SQs or if it just requires being level 120.
			}),
			q(50365, {	-- Run For the Hills
				sourceQuests = {
					50353,	-- Boaring Company
					50354,	-- Look Out!
				},
				provider = { "n", 133953 },	-- Sergeant Calvin
				coord = { 46.7, 73.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(51723, {	-- Saw Dusted
				sourceQuests = {	-- may also require 'get out of here'
					51752,	-- Grizzled
					51711,	-- Having a Blast
					51881,	-- The Mine Sweeper
				},
				provider = { "n", 138735 },	-- Felecia Gladstone
				coord = { 46.4, 36.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/10 Warfang Lumberjack slain
						provider = { "n", 135981 },	-- Warfang Lumberjack
						coord = { 51.8, 37.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51320, {	-- Sealed Fate
				sourceQuests = { 50781 },	-- A Bridge Too Far
				provider = { "n", 136933 },	-- Brother Pike
				coord = { 70.2, 36.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Tidemother's Wrath destroyed
						provider = { "n", 137705 },	-- Tidemother's Wrath
					}),
					objective(2, {	-- 0/1 Tidemother's Radiance destroyed
						provider = { "n", 141762 },	-- Tidemother's Radiance
					}),
					objective(3, {	-- 0/1 Tidemother's Pride destroyed
						provider = { "n", 137706 },	-- Tidemother's Pride
					}),
				},
			}),
			q(51140, {	-- Share the Wealth
				sourceQuests = { 50697 },	-- Bomb Beats Rock
				provider = { "o", 290765 },	-- Large Pile of Gold
				coord = { 50.8, 56.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(52510, {	-- Shrine of the Storm: The Missing Ritual
				sourceQuests = {
					52508,	-- Ritual Effects
					52509,	-- The Strength of the Storm
				},
				provider = { "n", 137691 },	-- Brother Pike
				coord = { 78.3, 28.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 162462,	-- Staff of Storms (PQI!)
				groups = {
					objective(1, {	-- 0/1 Ritual of Safe Passage
						providers = {
							{ "i", 162456 },	-- Ritual of Safe Passage
							{ "o", 293699 },	-- Scroll of Safe Passage
						},
					}),
					objective(2, {	-- 0/1 Vol'zith the Whisperer slain
						provider = { "n", 134069 },	-- Vol'zith the Whisperer
					}),
				},
			}),
			q(50825, {	-- Shrine of the Storm: Whispers Below
				sourceQuests = { 50824 },	-- Storm's End
				provider = { "n", 137691 },	-- Brother Pike
				coord = { 78.2, 28.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(49960, {	-- Sic 'Em!
				provider = { "n", 131656 },	-- Houndmaster Archibald
				coord = { 51.0, 70.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				-- UNKNOWN SOURCE. unavailable prior to doing BFA/zone intro. first noticed after doing 'heavy artillery' but could just require zone intro.
				groups = {
					objective(1, {	-- 0/1 Foreman Razorgnarl slain
						provider = { "n", 131496 },	-- Foreman Razorgnarl
						coord = { 51.6, 68.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50908, {	-- Smells like Trouble
				sourceQuests = { 52067 },	-- Survivors
				provider = { "n", 135682 },	-- Patrick Eckhart
				coord = { 57.8, 55.3, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 159144,	-- Scent Vial (PQI!)
				groups = {
					objective(1, {	-- 0/1 Ogarth Axefall slain
						provider = { "n", 135882 },	-- Ogarth Axefall <Force Commander>
						coord = { 56.8, 47.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Durmok Darkmane slain
						provider = { "n", 135883 },	-- Durmok Darkmane <Force Commander>
						coord = { 59.0, 48.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(52796, {	-- Sometimes Less is More
				provider = { "n", 141769 },	-- Marilyn Hood
				coord = { 60.2, 70.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Stonejaw Saurolisk slain
						providers = {
							{ "n", 141641 },	-- Stonejaw Saurolisk
							{ "n", 141696 },	-- Stonejaw Matriarch
						},
						coords = {
							{ 63.6, 73.8, STORMSONG_VALLEY },
							{ 62.2, 72.2, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(50340, {	-- Steal Them Back
				sourceQuests = {
					50353,	-- Boaring Company
					50354,	-- Look Out!
				},
				provider = { "o", 282478 },	-- Empty Crate
				coord = { 46.3, 77.0, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/5 Stolen Crate
						providers = {
							{ "i", 158735 },	-- Stolen Crate
							{ "o", 282477 },	-- Stolen Stormsong Supplies
						},
						coords = {
							{ 42.7, 78.9, STORMSONG_VALLEY },
							{ 44.6, 78.7, STORMSONG_VALLEY },
							{ 46.4, 80.1, STORMSONG_VALLEY },
							{ 47.4, 77.1, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(50162, {	-- Sticky Situation
				sourceQuests = { 50161 },	-- Recovering Raimond
				provider = { "n", 132292 },	-- Raimond Mildenhall
				coord = { 74.1, 72.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/60 Royal Jelly
						providers = {
							{ "i", 156709 },	-- Royal Jelly
							{ "o", 280736 },	-- Bee Hive
						},
						coord = { 74.3, 69.6, STORMSONG_VALLEY },
						crs = {
							131377,	-- Hive Guardian
							132341,	-- Hive Mother
							134519,	-- Royal Guard
						},
					}),
				},
			}),
			q(50135, {	-- Stop Vining!
				sourceQuests = { 50158 },	-- Checking Out the Collapse
				provider = { "n", 132118 },	-- Farmer Burton
				coord = { 51.5, 65.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Vinemaster Guff slain
						provider = { "n", 132162 },	-- Vinemaster Guff
						coord = { 48.2, 63.0, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Vinemaster Orgsteen slain
						provider = { "n", 132161 },	-- Vinemaster Orgsteen
						coord = { 46.4, 64.4, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Vinemaster Smagh slain
						provider = { "n", 132160 },	-- Vinemaster Smagh
						coord = { 47.8, 67.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50824, {	-- Storm's End
				sourceQuests = { 51319 },	-- The Final Ascent
				provider = { "n", 137506 },	-- Brother Pike
				coord = { 75.5, 26.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Azshj'thul the Drowned slain
						provider = { "n", 137197 },	-- Azshj'thul the Drowned
						coord = { 76.6, 29.2, STORMSONG_VALLEY },
					}),
					azeriteItem(155180),	-- Darkwater Hood
					azeriteItem(155186),	-- Darkwater Shoulderpads
					azeriteItem(155177),	-- Dread Corsair Greathelm
					azeriteItem(155187),	-- Dread Corsair Shoulderplates
					azeriteItem(155178),	-- Tidespeaker Circlet
					azeriteItem(155188),	-- Tidespeaker Mantle
					azeriteItem(155189),	-- Stormchaser Pauldrons
					azeriteItem(155179),	-- Stormchaser Coif
					azewrongItem(175303),	-- Tidespeaker Circlet (no azerite version)
					azewrongItem(175328),	-- Tidespeaker Mantle (no azerite version)
					azewrongItem(175304),	-- Stormchaser Coif (no azerite version)
					azewrongItem(175329),	-- Stormchaser Pauldrons (no azerite version)
					azewrongItem(175305),	-- Darkwater Hood (no azerite version)
					azewrongItem(175326),	-- Darkwater Shoulderpads (no azerite version)
					azewrongItem(175302),	-- Dread Corsair Greathelm (no azerite version)
					azewrongItem(175327),	-- Dread Corsair Shoulderplates (no azerite version)
				},
			}),
			q(49997, {	-- Storm's Judgment
				sourceQuests = {
					49995,	-- Fabricated Fabrications
					49996,	-- Rearmament
					50139,	-- The Missing Link
				},
				provider = { "n", 130714 },	-- Brother Pike
				coord = { 66.4, 56.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Speak to Brother Pike
						provider = { "n", 132173 },	-- Brother Pike
						coord = { 69.2, 58.6, STORMSONG_VALLEY },
					}),
					azeriteItem(155168),	-- Darkwater Tunic
					azeriteItem(160878),	-- Darkwater Shoulderguards
					azeriteItem(155166),	-- Dread Corsair Breastplate
					azeriteItem(160880),	-- Dread Corsair Pauldrons
					azeriteItem(160877),	-- Tidespeaker Amice
					azeriteItem(155185),	-- Tidespeaker Vestments
					azeriteItem(160879),	-- Stormchaser Shoulderguards
					azeriteItem(155167),	-- Stormchaser Chainmail
					azewrongItem(175364),	-- Darkwater Tunic (no azerite version)
					azewrongItem(175343),	-- Darkwater Shoulderguards (no azerite version)
					azewrongItem(175362),	-- Dread Corsair Breastplate (no azerite version)
					azewrongItem(175345),	-- Dread Corsair Pauldrons (no azerite version)
					azewrongItem(175342),	-- Tidespeaker Amice (no azerite version)
					azewrongItem(175365),	-- Tidespeaker Vestments (no azerite version)
					azewrongItem(175344),	-- Stormchaser Shoulderguards (no azerite version)
					azewrongItem(175363),	-- Stormchaser Chainmail (no azerite version)
				},
			}),
			q(50611, {	-- Storm's Vengeance
				sourceQuests = {
					50608,	-- Forbidden Rites
					50609,	-- From the Maw of Madness
					50610,	-- Gathering Storm
				},
				provider = { "n", 134639 },	-- Brother Pike
				coord = { 66.0, 47.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					i(252655, {	-- Copper Tidesage's Sconce (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
					i(158681),	-- Lightning Tether
				},
			}),
			q(53045, {	-- Surveying the Wharf
				sourceQuests = { 49831 },	-- From the Depths
				provider = { "n", 131001 },	-- Lieutenant Harris
				coord = { 34.7, 47.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(52067, {	-- Survivors
				sourceQuests = { 49755 },	-- Heavy Artillery
				provider = { "n", 130190 },	-- Sergeant Calvin
				coord = { 57.6, 66.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(51343, {	-- Swimming Lessons
				sourceQuests = {
					49832,	-- An Illegible Scroll
					50797,	-- A Turtle's Invitation
				},
				provider = { "n", 135794 },	-- Scrollsage Nola
				coord = { 40.6, 45.5, STORMSONG_VALLEY },
				groups = {
					objective(1, {	-- 0/1 Scroll of Endless Tides
						providers = {
							{ "i", 160329 },	-- Scroll of Endless Tides
							{ "o", 290128 },	-- Tortollan Chest
						},
					}),
					objective(2, {	-- 0/1 Scroll of Graceful Breaths
						providers = {
							{ "i", 160270 },	-- Scroll of Graceful Breaths
							{ "o", 288609 },	-- Tortollan Chest
						},
					}),
					objective(3, {	-- 0/1 Scroll of Harmonious Fins
						providers = {
							{ "i", 160327 },	-- Scroll of Harmonious Fins
							{ "o", 290127 },	-- Tortollan Chest
						},
					}),
				},
			}),
			q(50368, {	-- Terror of the Kraul
				sourceQuests = {
					-- may also require 50340 'steal them back'. DOES NOT REQUIRE 'TOTEMS, TOTEMS, TOTEMS;' i picked it up before turning that one in.
					50367,	-- Anger in a Bottle (didn't appear until i turned this in, in addition to 'run for the hills' + 'war pigs')
					50363,	-- War Pigs
					50365,	-- Run For the Hills
				},
				provider = { "n", 133953 },	-- Sergeant Calvin
				coord = { 46.7, 73.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 155824,	-- Flask of Enraging Vapors (PQI!)
				groups = {
					objective(1, {	-- 0/1 Bramblefist the Maddened slain
						provider = { "n", 129847 },	-- Bramblefist the Maddened
					}),
					i(155225),	-- Bramblehulk Greatsword
					i(160522),	-- Brennadam Vinescythe
					i(155205),	-- Briarback Thornshaper
					i(160520),	-- Briarback Thornspike
					i(155210),	-- Briarback Warmace
					i(155223),	-- Kraulguard Longsword
					i(155218),	-- Kraulguard Poleaxe
					i(155203),	-- Needleshot Repeater
					i(155200),	-- Thornmatron's Vinecaller
					--
					h(i(161310)),	-- Glaive of Zak'rajan
				},
			}),
			q(50783, {	-- The Abyssal Council
				sourceQuests = {
					50777,	-- The Storm Awakens
					50778,	-- Twisted Intentions
				},
				provider = { "n", 136498 },	-- Taelia
				coord = { 59.9, 37.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Wavespeaker Reid slain
						provider = { "n", 135985 },	-- Wavespeaker Reid <Tidesage Council>
						coord = { 58.2, 35.4, STORMSONG_VALLEY },
					}),
					i(158702),	-- Darkwater Bindings
					i(158700),	-- Dread Corsair Vambraces
					i(245984, {	-- Sagehold Window (DECOR!)
						timeline = { ADDED_11_2_7 },
					}),
					i(158701),	-- Stormchaser Shackles
					i(155236),	-- Stormwarden Seal
					i(158699),	-- Tidespeaker Bindings
				},
			}),
			q(50165, {	-- The Bee Team
				sourceQuests = { 50504 },	-- Honey Glazed Sam
				provider = { "n", 134447 },	-- Lost Farmhand
				coord = { 72.7, 72.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/12 Highlands Mauler slain
						providers = {
							{ "n", 131513 },	-- Highlands Mauler
							{ "n", 131568 },	-- Honey-Crazed Mauler
						},
						coords = {
							{ 69.2, 76.8, STORMSONG_VALLEY },
							{ 69.0, 72.4, STORMSONG_VALLEY },
						},
					}),
					i(157851),	-- Bee Pheromones (QI!)
				},
			}),
			q(51200, {	-- The Black Sheep
				provider = { "n", 136414 },
				coord = { 31.8, 69.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Millie rescued
						provider = { "n", 136734 },	-- Millie
						coord = { 26.4, 75.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51552, {	-- The Days Are Just Packed
				sourceQuests = {
					49792,	-- Bound and Oppressed
					49791,	-- Lost, Not Forgotten
					49793,	-- Means to an End
					49794,	-- The Rising Tide
				},
				provider = { "n", 130786 },	-- Hobbs
				coord = { 66.7, 56.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(51319, {	-- The Final Ascent
				sourceQuests = {
					51278,	-- Lost and Forgotten
					51320,	-- Sealed Fate
				},
				provider = { "n", 137220 },	-- Brother Pike / Awakened Tidesage
				races = ALLIANCE_ONLY,
				qi = 160056,	-- Dead Ringer (PQI!)
				groups = {
					objective(1, {	-- 0/1 Tempest Gate opened
						provider = { "n", 137365 },	-- Tempest Gate
					}),
				},
			}),
			q(53476, {	-- The Great Sea Scrolls
				description = [[~L.YOU_RECEIVE_THE_ITEM_THAT_STARTS_THIS_QUEST_DESCRIPTION]],
				qs = 163856,	-- Ancient Pilgrimage Scrollcasing (QS!)
				maps = {
					NAZMIR,
					VOLDUN,
					TIRAGARDE_SOUND,
					-- STORMSONG_VALLEY,
					ZULDAZAR,
					DRUSTVAR,
				},
				_drop = { "g" },
				qi = 163853,	-- Pilgrimage Scroll (PQI!)
				groups = {
					i(163852),	-- Tortollan Pilgrimage Scroll (QI!)
					azeriteItem(163863),	-- Bartered Vrykul Cowl
					azeriteItem(163864),	-- Bartered Vrykul Facemask
					azeriteItem(163862),	-- Bartered Vrykul Hood
					azeriteItem(163865),	-- Bartered Vrykul Warhelm
					azewrongItem(180028),	-- Bartered Vrykul Cowl
					azewrongItem(180029),	-- Bartered Vrykul Facemask
					azewrongItem(180027),	-- Bartered Vrykul Hood
					azewrongItem(180030),	-- Bartered Vrykul Warhelm
				},
			}),
			q(51881, {	-- The Mine Sweeper
				provider = { "n", 146019 },	-- Cracked Mine Sweeper
				coord = { 48.1, 15.7, 1182 },
				races = ALLIANCE_ONLY,
				-- unknown SQ. picked up after picking up "having a blast"
				groups = {
					objective(1, {	-- 0/1 Cracked Mine Sweeper slain
						provider = { "n", 146019 },	-- Cracked Mine Sweeper
					}),
				},
			}),
			q(50139, {	-- The Missing Link
				sourceQuests = { 49975 },	-- Rest in the Depths
				provider = { "o", 280727 },	-- Charred Note
				coord = { 68.6, 54.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Architect's Cipher
						provider = { "i", 156629 },	-- Architect's Cipher
						coord = { 70.2, 50.2, STORMSONG_VALLEY },
						cr = 132163,	-- Tideguard Pontus
					}),
				},
			}),
			q(52132, {	-- The Proof of Piracy
				sourceQuests = { 50793 },	-- Cave Commotion
				provider = { "n", 134882 },	-- Moxie Lockspinner / Worker
				coord = { 41.1, 54.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Irontide Rum Stash destroyed
						provider = { "n", 140122 },	-- Irontide Rum Stash
					}),
				},
			}),
			q(50157, {	-- There's Gold in Them There Fields
				sourceQuests = { 49755 },	-- Heavy Artillery
				provider = { "n", 130694 },	-- Mayor Roz
				coord = { 57.5, 66.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(49794, {	-- The Rising Tide
				sourceQuests = {
					49704,	-- Haywire Harvesters
					49706,	-- Proclamation Investigation
					49705,	-- Unnecessary Duress
				},
				provider = { "n", 130715 },	-- Taelia
				coord = { 63.4, 64.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Sister Ava slain
						provider = { "n", 130952 },	-- Sister Ava
						coord = { 65.4, 60.8, STORMSONG_VALLEY },
					}),
					i(155193),	-- Darkwater Belt
					i(155190),	-- Dread Corsair Girdle
					i(155192),	-- Stormchaser Belt
					i(155191),	-- Tidespeaker Sash
					i(155184),	-- Darkwater Breeches
					i(155181),	-- Dread Corsair Greaves
					i(155183),	-- Stormchaser Legguards
					i(155182),	-- Tidespeaker Leggings
				},
			}),
			q(50635, {	-- The Shifting Tides
				sourceQuests = {
					50616,	-- A Bit of a Bind
					50621,	-- Caught in the Net
					50614,	-- Freedom For the Sea
				},
				provider = { "n", 131002 },	-- Lieutenant Bauer
				coord = { 30.2, 59.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(50777, {	-- The Storm Awakens
				sourceQuests = { 50612 },	-- A House Divided
				provider = { "n", 135534 },	-- Brother Pike
				coord = { 63.1, 43.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(2, {	-- 0/12 Locked Door slain
						provider = { "n", 135746 },	-- Locked Door
					}),
				},
			}),
			q(52509, {	-- The Strength of the Storm
				sourceQuests = { 52453 },	-- A Forlorn Hope
				provider = { "n", 141223 },	-- Brother Pike
				coord = { 70.3, 36.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/6 Stormsurge gathered
						provider = { "i", 162446 },	-- Staff of Storms
					}),
				},
			}),
			q(50388, {	-- The Weight of My Ambition
				sourceQuests = { 50387 },	-- Trinkets and Baubles
				qgs = {
					133640,	-- Wayne the Ancestral (A)
					143565,	-- Wayne the Ancestral (H)
				},
				coord = { 78.5, 54.8, STORMSONG_VALLEY },
				lvl = 120,
				groups = {
					objective(1, {	-- 0/1 Drowned Captain slain
						provider = { "n", 133785 },	-- Drowned Captain
						coord = { 79.2, 43.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50111, {	-- Totems, Totems, Totems!
				provider = { "o", 282457 },	-- Brambleguard Totem
				coord = { 44.0, 72.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Northern totem destroyed
						provider = { "o", 282452 },	-- Brambleguard Totem
						coord = { 44.0, 72.4, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Eastern totem destroyed
						provider = { "o", 294535 },	-- Brambleguard Totem
						coord = { 47.0, 70.1, STORMSONG_VALLEY },
					}),
					objective(3, {	-- 0/1 Central totem destroyed
						provider = { "o", 294536 },	-- Brambleguard Totem
						coord = { 46.4, 72.0, STORMSONG_VALLEY },
					}),
					objective(4, {	-- 0/1 Southern totem destroyed
						provider = { "o", 294537 },	-- Brambleguard Totem
						coord = { 46.0, 74.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50675, {	-- Treasure Hunting
				sourceQuests = {
					50810,	-- Break 'Em Out
					50802,	-- Iron Low Tide
					50674,	-- Two Faced Pirate Scum
				},
				provider = { "n", 134720 },	-- Leo Shealds
				coord = { 42.9, 56.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(50387, {	-- Trinkets and Baubles
				sourceQuests = { 53097 },	-- Despondent Ablutions
				qgs = {
					133640,	-- Wayne the Ancestral (A)
					143565,	-- Wayne the Ancestral (H)
				},
				coord = { 78.5, 54.8, STORMSONG_VALLEY },
				lvl = 120,
				groups = {
					objective(1, {	-- 0/3 Stolen Supplies
						providers = {
							{ "i", 157784 },	-- Stolen Supplies
							{ "o", 281312 },	-- Stolen Supplies
						},
						coords = {
							{ 84.6, 54.0, STORMSONG_VALLEY },
							{ 81.5, 49.9, STORMSONG_VALLEY },
							{ 82.8, 44.0, STORMSONG_VALLEY },
						},
					}),
				},
			}),
			q(49818, {	-- Trouble at Fort Daelin
				sourceQuests = {	-- needs confirmation. may open as early as walking across the bridge north of brennadam. it wasn't here prior to doing that, though. it was available after turning these 3 in but before picking up or doing 'heavy artillery,' so the SQ is either these 3 or walking across the brennadam bridge to pick these 3 up.
					49744,	-- Bombs, Away
					49746,	-- Dousing the Flames
					49745,	-- You Have Their Orders
				},
				provider = { "n", 131004 },	-- Squire Augustus III
				coord = { 59.4, 69.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,	-- for "A Bit of a Bind" and "Caught in the Net"
			}),
			q(50778, {	-- Twisted Intentions
				sourceQuests = { 50612 },	-- A House Divided
				provider = { "n", 136053 },	-- Samuel Williams
				coord = { 63.1, 43.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Bound Tempest slain
						provider = { "n", 135457 },	-- Bound Tempest
						coord = { 60.0, 41.4, STORMSONG_VALLEY },
					}),
					objective(2, {	-- 0/1 Enthralled Tidefury slain
						provider = { "n", 135506 },	-- Enthralled Tidefury
						coord = { 61.6, 38.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50674, {	-- Two Faced Pirate Scum
				sourceQuests = { 51554 },	-- Reloading
				provider = { "n", 134720 },	-- Leo Shealds
				coord = { 42.9, 56.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Two-Faced Tom slain
						provider = { "n", 138792 },	-- Two-Faced Tom
						coord = { 41.2, 57.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51218, {	-- Undelivered Package
				provider = { "o", 288167 },	-- Marie's Package
				coord = { 38.4, 62.9, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,	-- for "Be a Dear"
			}),
			q(49705, {	-- Unnecessary Duress
				sourceQuests = { 49703 },	-- House Stormsong
				provider = { "n", 130714 },	-- Brother Pike
				coord = { 63.4, 64.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				qi = 155893,	-- Imbued Tidewater (PQI!)
				groups = {
					objective(1, {	-- 0/8 Laborers rejuvenated
						provider = { "n", 130009 },	-- Exhausted Laborer
						coord = { 62.4, 63.4, STORMSONG_VALLEY },
					}),
					i(155173),	-- Darkwater Gloves
					i(155174),	-- Dread Corsair Gauntlets
					i(155176),	-- Stormchaser Gloves
					i(155175),	-- Tidespeaker Gloves
					i(155172),	-- Darkwater Boots
					i(155169),	-- Dread Corsair Sabatons
					i(155171),	-- Stormchaser Boots
					i(155170),	-- Tidespeaker Sandals
				},
			}),
			q(49998, {	-- Voices Below
				sourceQuests = { 49997 },	-- Storm's Judgment
				provider = { "n", 130714 },	-- Brother Pike
				coord = { 66.3, 56.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(50956, {	-- Walking-Around Money
				sourceQuests = { 50742 },	-- All Laid Out For Us
				providers = {
					{ "n", 134720 },	-- Leo Shealds
					{ "o", 297071 },	-- Small Coin Bag
				},
				coord = { 43.1, 56.5, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isWeekly = true,
			}),
			q(51204, {	-- WANTED: Razorclaw Alpha (A)
				provider = { "o", 287958 },	-- Bulletin Board
				coord = { 30.6, 68.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Razorclaw Alpha slain
						provider = { "n", 136417 },	-- Razorclaw Alpha
						coord = { 28.0, 79.4, STORMSONG_VALLEY },
					}),
				},
			}),
			q(53330, {	-- WANTED: Razorclaw Alpha (H)
				provider = { "o", 297492 },	-- Bulletin Board
				coord = { 51.0, 33.6, STORMSONG_VALLEY },
				races = HORDE_ONLY,
				-- unknown if this has any SQs
				groups = {
					objective(1, {	-- 0/1 Razorclaw Alpha Pelt
						provider = { "i", 163636 },	-- Razorclaw Alpha Pelt
						coord = { 28.0, 79.4, STORMSONG_VALLEY },
						cr = 136417,	-- Razorclaw Alpha
					}),
				},
			}),
			q(49730, {	-- WANTED: Thundersnout (A)
				provider = { "o", 287958 },	-- Bulletin Board
				coord = { 30.6, 68.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				-- unknown SQ
				groups = {
					objective(1, {	-- 0/1 Thundersnout's Snout
						provider = { "i", 158300 },	-- Thundersnout's Snout
						coord = { 40.6, 71.8, STORMSONG_VALLEY },
						cr = 135293,	-- Thundersnout <Boar Matriarch>
					}),
				},
			}),
			q(53348, {	-- WANTED: Thundersnout (H)
				provider = { "o", 297492 },	-- Bulletin Board
				coord = { 51.0, 33.6, STORMSONG_VALLEY },
				races = HORDE_ONLY,
				-- unknown if this has any SQs
				groups = {
					objective(1, {	-- 0/1 Thundersnout's Snout
						provider = { "i", 158300 },	-- Thundersnout's Snout
						coord = { 40.6, 71.8, STORMSONG_VALLEY },
						cr = 135293,	-- Thundersnout <Boar Matriarch>
					}),
				},
			}),
			q(52876, {	-- WANTED: War Gore
				provider = { "o", 293985 },	-- WANTED: War Gore
				coord = { 46.7, 48.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 War Gore slain
						provider = { "n", 141984 },	-- War Gore
						coord = { 47.6, 33.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51217, {	-- WANTED: Yarsel'ghun
				provider = { "o", 288157 },	-- Wanted: Yarsel'ghun
				coord = { 57.8, 55.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Yarsel'ghun slain
						provider = { "n", 136942 },	-- Yarsel'ghun
						coord = { 55.6, 40.0, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50363, {	-- War Pigs
				sourceQuests = {
					50353,	-- Boaring Company
					50354,	-- Look Out!
				},
				provider = { "n", 133953 },	-- Sergeant Calvin
				coord = { 46.7, 73.8, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/8 Grazing Battle-Piglets captured
						provider = { "n", 134014 },	-- Grazing Battle-Piglet
						coord = { 46.0, 77.6, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50534, {	-- Wendigo Away
				sourceQuests = { 50504 },	-- Honey Glazed Sam
				provider = { "n", 134447 },	-- Lost Farmhand
				coord = { 72.7, 72.2, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Bonerender slain
						provider = { "n", 131537 },	-- Bonerender
						coord = { 65.8, 79.2, STORMSONG_VALLEY },
					}),
				},
			}),
			q(50955, {	-- We're Not Friends
				sourceQuests = { 50793 },	-- Cave Commotion
				provider = { "n", 134882 },	-- Moxie Lockspinner
				coord = { 41.1, 54.1, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Captain Calico McGee slain
						provider = { "n", 138169 },	-- Captain Calico McGee
						coord = { 36.8, 56.8, STORMSONG_VALLEY },
					}),
				},
			}),
			q(51222, {	-- What's Yours is Mined
				sourceQuests = { 51427 },	-- I Like Turtles
				qgs = {
					137554,	-- Toki
					137677,	-- Toki
				},
				coord = { 35.7, 31.2, STORMSONG_VALLEY },
				qi = 160429,	-- Rope and Hook (PQI!)
				groups = {
					objective(1, {	-- 0/10 Steal Sea Mines
						provider = { "n", 137815 },	-- Venture Co. Sea Mine
					}),
				},
			}),
			q(51208, {	-- Wheat A Minute
				sourceQuests = { 51504 },	-- Cookie Delivery
				provider = { "n", 136574 },	-- Charles Davenport
				coord = { 36.1, 74.6, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
			}),
			q(52065, {	-- Worse Than it Looks
				sourceQuests = {
					50909,	-- Never Outgunned
					50910,	-- Dangerous Game
					50908,	-- Smells Like Trouble
				},
				provider = { "n", 135682 },	-- Patrick Eckhart
				coord = { 57.8, 55.3, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				isBreadcrumb = true,
			}),
			q(49745, {	-- You Have Their Orders
				provider = { "n", 130694 },	-- Mayor Roz
				coord = { 57.6, 66.4, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/1 Warchief's Orders
						provider = { "i", 133510 },	-- Warchief's Orders
						coord = { 54.4, 61.2, STORMSONG_VALLEY },
						cr = 138028,	-- Champion Lockjaw
					}),
				},
			}),
			q(50773, {	-- You're a Shark
				sourceQuests = {
					50645,	-- Eeling in a Big One
					50649,	-- Filching From Thieves
				},
				provider = { "n", 131014 },	-- Rikal
				coord = { 34.9, 47.7, STORMSONG_VALLEY },
				races = ALLIANCE_ONLY,
				groups = {
					objective(1, {	-- 0/20 Zeth'jir Deepfighter slain
						provider = { "n", 135125 },	-- Zeth'jir Deepfighter
						coord = { 27.2, 35.8, STORMSONG_VALLEY },
					}),
					i(158680),	-- Rikal's Ritual Beads
				},
			}),
			n(BONUS_OBJECTIVES, {
				-- #if AFTER MID
				description = [[~L.HOUSING_ENDEAVORS_E_G_THE_TORTOLLAN_ENDEAVOR_CAN_DESCRIPTION]],
				-- #endif
				groups = sharedData({
					lockCriteria = { 1, "lvl", 50 },
					races = ALLIANCE_ONLY,
				},{
					q(50779, {	-- A Clean Slate
						description = YOU_MUST_ACCEPT_THE_STORM_AWAKENS_IN_ORDER_DESCRIPTION,
						sourceQuest = 50777,	-- The Storm Awakens
						groups = {
							objective(1, {	-- 0/100% Purge the corruption
								providers = {
									{ "n", 130554 },	-- Bolstered Tideguard
									{ "n", 135511 },	-- Drowned Hierarch
									{ "n", 135585 },	-- Drowned Ascendant
									{ "n", 135418 },	-- Veiled Cutthroat
									{ "n", 135584 },	-- Drowned Hierarch
									{ "n", 135785 },	-- Drowned Harbinger
									{ "n", 135415 },	-- Umbral Hulk
									{ "n", 135670 },	-- Deep Terror
									{ "n", 135696 },	-- Wrapping Your Tentacles Around Tidal Magic
									{ "n", 135701 },	-- Lith Najz Wshhhhh: A Primer
									{ "n", 135704 },	-- The Wizard of Azshara
									{ "n", 137706 },	-- Tidemother's Pride
								},
							}),
						},
					}),
					q(51534, {	-- The Battle for Brennadam
						sourceQuest = 51401,	-- Carry On
						groups = {
							objective(1, {	-- 0/100% Resist the Horde
								providers = {
									{ "n", 129749 },	-- Rampaging Grunt
									{ "n", 134426 },	-- Sapper Technician
									{ "n", 138125 },	-- Tank Engineer
									{ "n", 129753 },	-- Bloodthirsty Headhunter
									{ "n", 137621 },	-- Wind Rider Bombardier
								},
							}),
						},
					}),
					q(50133, {	-- Weed Whacking
						sourceQuest = 49755,	-- Heavy Artillery
						groups = {
							objective(1, {	-- 0/100% Farmlands cleared
								providers = {
									{ "n", 132226 },	-- Briarback Kraultender
									{ "n", 132207 },	-- Bramble Pod
									{ "n", 129806 },	-- Grasping Thorns
									{ "n", 132204 },	-- Razorspine Thornling
									{ "n", 132206 },	-- Grasping Thorns
									{ "n", 129750 },	-- Briarback Skirmisher
									{ "n", 140629 },	-- Vine-Wrapped Farmer
								},
							}),
						},
					}),
				}),
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(KUL_TIRAS, {
		m(STORMSONG_VALLEY, {
			n(QUESTS, {
				q(51354),	-- Anger in a Bottle (seems to just be a duplicate version)
				q(51845),	-- Storm's End - completed with quest 50824
				q(51846),	-- popped with completion of (50824) [VOIDELF] [MAGE]
				q(54852),	-- naming the ship "Anduin's Wrath" during Blessing of the Tides quest to recruit Kul Tirans
				q(54853),	-- naming the ship "Dawnsailor" during Blessing of the Tides quest to recruit Kul Tirans
				q(54854),	-- naming the ship "Tiffin's Melody" during Blessing of the Tides quest to recruit Kul Tirans
				q(54855),	-- naming the ship "The Lionheart" during Blessing of the Tides quest to recruit Kul Tirans
				-- q(54775),	-- Warmode Storm's Rage
				-- q(54716),	-- Secret Chest during Stormsong Valley Incursion in Warmode
				-- q(54317),	-- BfA Alliance Stormsong "Invasion"
				q(50694),	-- triggers with / alternate way of completing 'A Bloody Mess' (50593)
				q(53202),	-- triggered when turning in #50264, "Free the Farmhands"
				q(51163),	-- ??? plays during the cutscene when you walk across the bridge north of Brennadam in Stormsong Valley
			}),
		}),
	}),
}));
