---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Previous zhTW text:
-- tw = "Phase Conduits",

-- Descriptions used by this file.
local RANK_RESHII_WRAPS_REQUIRED_IN_ORDER_TO_COLLECT_DESCRIPTION = createLocalizationString({
	readable = "Rank 3 Reshii Wraps required in order to collect the Orbs. Reward is based on a % chanc...",
	constant = "RANK_RESHII_WRAPS_REQUIRED_IN_ORDER_TO_COLLECT_DESCRIPTION",
	export = true,
	text = {
		en = "|cff00ccffRank 3|r |cffe6cc80Reshii Wraps|r required in order to collect the Orbs. Reward is based on a % chance. Large amount of Orbs have Fixed Coordinates.\n|cff00ccffRank 4|r |cffe6cc80Reshii Wraps|r unlock the ability for Orbs to appear after you kill an enemy.\nIt is possible to obtain more than 1 item from the same Orb, after it respawns.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要|cff00ccff3级|r |cffe6cc80雷什裹布|r才能收集宝珠。奖励基于百分比几率。大量宝珠拥有固定坐标。\n|cff00ccff4级|r |cffe6cc80雷什裹布|r解锁击杀敌人后出现宝珠的能力。\n同一颗宝珠重新刷新后，有可能从中获得多于1件物品。",
		-- TODO: tw = "",
	},
});
local IT_IS_RECOMMENDED_TO_BUY_SOME_GLIDERS_IF_DESCRIPTION = createLocalizationString({
	readable = "It is recommended to buy some Gliders if you can't glide/slow fall yourself.",
	constant = "IT_IS_RECOMMENDED_TO_BUY_SOME_GLIDERS_IF_DESCRIPTION",
	export = true,
	text = {
		en = "It is recommended to buy some Gliders if you can't glide/slow fall yourself.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你自己无法滑翔或缓落，建议购买一些滑翔伞。",
		-- TODO: tw = "",
	},
});
local REQUIRES_SOME_SERIOUS_JUMPING_PRECISION_IN_ORDER_TO_DESCRIPTION = createLocalizationString({
	readable = "Requires some serious jumping precision in order to get to it.",
	constant = "REQUIRES_SOME_SERIOUS_JUMPING_PRECISION_IN_ORDER_TO_DESCRIPTION",
	export = true,
	text = {
		en = "Requires some serious jumping precision in order to get to it.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要相当精准的跳跃技巧才能到达那里。",
		-- TODO: tw = "",
	},
});
local CAN_BE_FOUND_AT_RANDOM_LOCATIONS_THROUGH_UNTETHERED_DESCRIPTION = createLocalizationString({
	readable = "Can be found at random locations through Untethered space.",
	constant = "CAN_BE_FOUND_AT_RANDOM_LOCATIONS_THROUGH_UNTETHERED_DESCRIPTION",
	export = true,
	text = {
		en = "Can be found at random locations through Untethered space.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "可在无束空间的随机位置找到。",
		-- TODO: tw = "",
	},
});

local PHASE_CONDUITS = createHeader({
	readable = "Phase Conduits",
	icon = 6654410,
	text = {
		en = "Phase Conduits",
		--de = "Phase Conduits",
		--es = "Phase Conduits",
		--mx = "Phase Conduits",
		--fr = "Phase Conduits",
		--it = "Phase Conduits",
		--ko = "Phase Conduits",
		--pt = "Phase Conduits",
		--ru = "Phase Conduits",
		cn = "相位导管",
		tw = "相位導體",
	},
	description = {
		en = "Phase Conduits are teleporters used to enter, exit, and instantly move around the Untethered Space (Phase Diving). All but two locations (on Vanquisher's Wake) are connected with each other.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "相位导管是用于进入、退出和在无拘之域（相位潜行）中瞬间移动的传送器。除了两个位置（在征服者之痕）外，所有位置都相互连接。",
		tw = "Phase Conduits 是用來進出 Untethered Space，以及在其中各處瞬間移動的傳送裝置（Phase Diving）。除了 Vanquisher's Wake 的兩個地點外，其餘地點彼此相連。",	-- TODO: verify it.
	},
});

maproot(KHAZ_ALGAR, KARESH, {
	header(HEADERS.Spell, 1214374, {	-- Phase Diving
		n(ACHIEVEMENTS, {
			ach(61017, {	-- Phase-Lost-and-Found
				description = RANK_RESHII_WRAPS_REQUIRED_IN_ORDER_TO_COLLECT_DESCRIPTION,
				coords = {
					{ 43.1, 21.6, KARESH },
					{ 44.2, 16.9, KARESH },
					{ 47.2, 15.8, KARESH },
					{ 47.7, 37.3, KARESH },
					{ 48.6, 38.5, KARESH },
					{ 50.1, 36.2, KARESH },
					{ 50.5, 54.1, KARESH },
					{ 50.6, 35.1, KARESH },
					{ 51.0, 36.7, KARESH },
					{ 51.0, 69.1, KARESH },
					{ 51.2, 67.7, KARESH },
					{ 52.2, 64.9, KARESH },
					{ 53.4, 20.6, KARESH },
					{ 53.7, 48.4, KARESH },
					{ 54.3, 63.2, KARESH },
					{ 54.5, 50.1, KARESH },
					{ 54.9, 63.8, KARESH },
					{ 56.0, 21.5, KARESH },
					{ 56.5, 20.9, KARESH },
					{ 58.9, 57.5, KARESH },
					{ 59.4, 60.5, KARESH },
					{ 60.3, 28.4, KARESH },
					{ 60.5, 55.5, KARESH },
					{ 60.6, 29.7, KARESH },
					{ 60.6, 42.0, KARESH },
					{ 61.1, 27.3, KARESH },
					{ 61.2, 39.2, KARESH },
					{ 62.6, 41.6, KARESH },
					{ 64.0, 46.0, KARESH },
					{ 64.9, 52.2, KARESH },
					{ 64.9, 55.0, KARESH },
					{ 66.0, 48.8, KARESH },
					{ 69.7, 55.3, KARESH },
					{ 70.3, 32.0, KARESH },
					{ 74.0, 57.5, KARESH },
					{ 75.7, 34.4, KARESH },
					{ 76.0, 32.6, KARESH },
					{ 76.0, 58.2, KARESH },
					{ 77.3, 38.0, KARESH },
					{ 78.4, 48.9, KARESH },
					{ 34.9, 57.9, KARESH_TAZAVESH },
					{ 39.6, 32.4, KARESH_TAZAVESH },
					{ 40.2, 68.2, KARESH_TAZAVESH },
					{ 42.8, 50.3, KARESH_TAZAVESH },
					{ 44.3, 26.9, KARESH_TAZAVESH },
					{ 44.3, 34.6, KARESH_TAZAVESH },
					{ 45.2, 50.0, KARESH_TAZAVESH },
					{ 48.6, 70.2, KARESH_TAZAVESH },
					{ 53.2, 60.4, KARESH_TAZAVESH },
					{ 55.8, 33.6, KARESH_TAZAVESH },
					{ 56.5, 86.7, KARESH_TAZAVESH },
					{ 60.5, 57.2, KARESH_TAZAVESH },
					{ 60.7, 55.3, KARESH_TAZAVESH },
					{ 61.1, 89.0, KARESH_TAZAVESH },
					{ 62.1, 29.3, KARESH_TAZAVESH },
				},
				groups = {
					i(250240),	-- Phase-Lost Slateback (MOUNT!)
					--
					i(250282),	-- Phase-Lost Bardiche (COSMETIC!)
					i(250288),	-- Phase-Lost Baselard (COSMETIC!)
					i(250281),	-- Phase-Lost Battleaxe (COSMETIC!)
					i(250297),	-- Phase-Lost Beacon (COSMETIC!)
					i(250286),	-- Phase-Lost Blunderbuss (COSMETIC!)
					i(250298),	-- Phase-Lost Bulwark (COSMETIC!)
					i(250273),	-- Phase-Lost Carver (COSMETIC!)
					i(250280),	-- Phase-Lost Chopper (COSMETIC!)
					i(250295),	-- Phase-Lost Claw (COSMETIC!)
					i(250272),	-- Phase-Lost Cudgel (COSMETIC!)
					i(250289),	-- Phase-Lost Dirk (COSMETIC!)
					i(250278),	-- Phase-Lost Great Mace (COSMETIC!)
					i(250276),	-- Phase-Lost Greatsword (COSMETIC!)
					i(250271),	-- Phase-Lost Hammer (COSMETIC!)
					i(250274),	-- Phase-Lost Hatchet (COSMETIC!)
					i(250294),	-- Phase-Lost Katar (COSMETIC!)
					i(250287),	-- Phase-Lost Longbow (COSMETIC!)
					i(250269),	-- Phase-Lost Longsword (COSMETIC!)
					i(250277),	-- Phase-Lost Maul (COSMETIC!)
					i(250299),	-- Phase-Lost Pavise (COSMETIC!)
					i(250300),	-- Phase-Lost Rod (COSMETIC!)
					i(250270),	-- Phase-Lost Scimitar (COSMETIC!)
					i(250285),	-- Phase-Lost Shillelagh (COSMETIC!)
					i(250296),	-- Phase-Lost Sigil (COSMETIC!)
					i(250283),	-- Phase-Lost Spear (COSMETIC!)
					i(250284),	-- Phase-Lost Spire (COSMETIC!)
					i(250301),	-- Phase-Lost Wand (COSMETIC!)
					i(250275),	-- Phase-Lost Zweihander (COSMETIC!)
				},
			}),
		}),
		n(PHASE_CONDUITS, sharedData({
			sourceQuest = 89345,	-- The Untethered Horror
		}, {
			fp(3161, {	-- Fracture of Laacuna
				coord = { 56.2, 21.5, KARESH },
				cr = 249778,	-- Phase Conduit
			}),
			fp(3164, {	-- Hosaas' Rest
				coord = { 53.9, 63.6, KARESH },
				cr = 249841,	-- Phase Conduit
			}),
			fp(3158, {	-- Lunnall River
				coord = { 65.4, 48.0, KARESH },
				cr = 249768,	-- Phase Conduit
			}),
			fp(3160, {	-- Naakroa
				coord = { 58.9, 57.9, KARESH },
				cr = 249775,	-- Phase Conduit
			}),
			fp(3159, {	-- North Sufaad
				coord = { 77.2, 48.9, KARESH },
				cr = 249771,	-- Phase Conduit
			}),
			fp(3163, {	-- Ruins of Yaathron
				coord = { 51.4, 67.1, KARESH },
				cr = 249811,	-- Phase Conduit
			}),
			fp(3156, {	-- Serrated Peaks
				coord = { 51.2, 48.6, KARESH },
				cr = 249764,	-- Phase Conduit
			}),
			fp(3155, {	-- Shadow Point
				coord = { 45.2, 23.9, KARESH },
				cr = 249761,	-- Phase Conduit
			}),
			fp(3147, {	-- Shan'dorah
				coord = { 60.2, 29.0, KARESH },
				cr = 249754,	-- Phase Conduit
			}),
			fp(3145, {	-- Tazavesh, the Veiled Market
				coord = { 46.8, 56.9, KARESH_TAZAVESH },
				cr = 249744,	-- Phase Conduit
			}),
			fp(3146, {	-- The Oasis
				coord = { 75.9, 33.0, KARESH },
				cr = 249747,	-- Phase Conduit
			}),
			fp(3157, {	-- Overlook Zo'Shuul
				coord = { 50.4, 36.4, KARESH },
				cr = 249765,	-- Phase Conduit
			}),
			fp(3162, {	-- Untethered Space
				coord = { 53.9, 26.8, KARESH },
				cr = 249781,	-- Phase Conduit
			}),
		})),
		n(RARES, sharedData({
			isDaily = true,
		}, {
			n(232128, {	-- Ixthar the Unblinking
				coord = { 64.0, 43.6, KARESH },
				questID = 90596,
				groups = {
					i(240214),	-- Miniature Reshii Sandgarden
					i(240171),	-- Observer's Soul Fetters
					i(240213),	-- Veiling Mana Shroud
					hqt_bonusRenown_weekly(90685, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Ixthar the Unblinking
				},
			}),
			n(232077, {	-- Korgorath the Ravager
				coord = { 64.7, 43.6, KARESH },
				questID = 90586,
				groups = {
					i(239475),	-- Reshii Brute's Helmet
					i(239448),	-- Reshii Magi's Vestments
					i(239462),	-- Reshii Scout's Belt
					hqt_bonusRenown_weekly(90675, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Korgorath the Ravager
				},
			}),
			n(231981, {	-- Maw of the Sands
				isDaily = IGNORED_VALUE,
				isWeekly = true,
				coord = { 54.5, 54.5, KARESH },
				questID = 90594,
				groups = {
					i(240172),	-- Depleted K'areshi Battery
					i(240214),	-- Miniature Reshii Sandgarden
					i(240213),	-- Veiling Mana Shroud
					hqt_bonusRenown_weekly(90683, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Maw of the Sands
				},
			}),
			n(232108, {	-- Morgil the Netherspawn
				coord = { 56.1, 52.7, KARESH },
				questID = 90588,
				groups = {
					i(244915),	-- Jimmy (PET!)
					i(239472),	-- Reshii Brute's Breastplate
					i(239450),	-- Reshii Magi's Gloves
					i(239457),	-- Reshii Scout's Soles
					hqt_bonusRenown_weekly(90677, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Morgil the Netherspawn
				},
			}),
			n(232127, {	-- Orith the Dreadful
				isDaily = IGNORED_VALUE,
				isWeekly = true,
				coord = { 58.9, 20.8, KARESH },
				questID = 90595,
				groups = {
					i(240172),	-- Depleted K'areshi Battery
					i(240214),	-- Miniature Reshii Sandgarden
					hqt_bonusRenown_weekly(90684, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Orith the Dreadful
				},
			}),
			n(232182, {	-- Prototype Mk-V
				coord = { 45.8, 24.2, KARESH },
				questID = 90590,
				groups = {
					i(239478),	-- Reshii Brute's Greatbelt
					i(239449),	-- Reshii Magi's Slippers
					i(239464),	-- Reshii Skirmisher's Brigandine
					hqt_bonusRenown_weekly(90679, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Prototype Mk-V
				},
			}),
			n(232189, {	-- Revenant of the Wasteland
				coord = { 50.5, 64.6, KARESH },
				questID = 90591,
				groups = {
					i(239476),	-- Reshii Brute's Greaves
					i(239459),	-- Reshii Scout's Hood
					i(239471),	-- Reshii Skirmisher's Armguards
					hqt_bonusRenown_weekly(90680, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Revenant of the Wasteland
				},
			}),
			n(232129, {	-- Shadowhowl
				coord = { 54.1, 49.1, KARESH },
				questID = 90583,
				groups = {
					i(239474),	-- Reshii Brute's Handguards
					i(239452),	-- Reshii Magi's Leggings
					i(239469),	-- Reshii Skirmisher's Pauldrons
					hqt_bonusRenown_weekly(90674, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Shadowhowl
				},
			}),
			n(232006, {	-- Sha'ryth the Cursed
				coord = { 72.3, 55.8, KARESH },
				questID = 90585,
				groups = {
					i(239453),	-- Reshii Magi's Spines
					i(239458),	-- Reshii Scout's Grips
					i(239465),	-- Reshii Skirmisher's Boots
					hqt_bonusRenown_weekly(90673, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Sha'ryth the Cursed
				},
			}),
			n(232193, {	-- Stalker of the Wastes
				coord = { 76.7, 42.0, KARESH },
				questID = 90592,
				groups = {
					i(239461),	-- Reshii Scout's Shoulderpads
					i(239466),	-- Reshii Skirmisher's Gauntlets
					i(246063),	-- Void-Polished Warpstalker Stone
					hqt_bonusRenown_weekly(90681, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Stalker of the Wastes
				},
			}),
			n(234845, {	-- Sthaarbs <the Mindroiler>
				coord = { 74.0, 32.4, KARESH },
				questID = 91293,
				isDaily = IGNORED_VALUE,
				isWeekly = true,
				groups = {
					i(240171),	-- Observer's Soul Fetters
					i(246160),	-- Sthaarbs's Last Lunch (MOUNT!)
					i(240213),	-- Veiling Mana Shroud
					hqt_bonusRenown_weekly(91431, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Sthaarbs (TODO: swipe with rare questID if wrong)
				},
			}),
			n(232111, {	-- The Nightreaver
				coord = { 52.7, 56.5, KARESH },
				questID = 90589,
				groups = {
					i(245254),	-- Duskthief (PET!)
					i(239479),	-- Reshii Brute's Vambraces
					i(239454),	-- Reshii Magi's Cord
					i(239467),	-- Reshii Skirmisher's Cowl
					hqt_bonusRenown_weekly(90678, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: The Nightreaver
				},
			}),
			n(232195, {	-- Urmag <The Terror Below>
				coord = { 70.2, 49.7, KARESH },
				questID = 90593,
				groups = {
					i(246067),	-- Pearlescent Krolusk (MOUNT!)
					i(239473),	-- Reshii Brute's Sollerets
					i(239456),	-- Reshii Scout's Jerkin
					i(239470),	-- Reshii Skirmisher's Sash
					hqt_bonusRenown_weekly(90682, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Urmag
				},
			}),
			n(232199, {	-- Xarran the Binder
				coord = { 65.1, 50.0, KARESH },
				questID = 90584,
				groups = {
					i(239451),	-- Reshii Magi's Crown
					i(239463),	-- Reshii Scout's Bracers
					i(239468),	-- Reshii Skirmisher's Legguards
					hqt_bonusRenown_weekly(90672, FACTION_THE_KARESH_TRUST),	-- Bonus Rep: Xarran the Binder
				},
			}),
		})),
		n(TREASURES, {
			sharedDescription = "Requires the 4th Upgrade unlocked from the Reshii Wraps.",
			groups = {
				header(HEADERS.Achievement, 42741, {	-- Treasures of K'aresh
					o(548597, {	-- Bladed Rifle Of Unfettered Momentum
						description = IT_IS_RECOMMENDED_TO_BUY_SOME_GLIDERS_IF_DESCRIPTION,
						coord = { 69.9, 70.8, KARESH },
						questID = 91058,
						groups = { i(245673) },	-- Bladed Rifle of Unfettered Momentum (COSMETIC!)
					}),
					o(527414, {	-- Ethereal Voidforged Container
						questID = 89378,
						description = REQUIRES_SOME_SERIOUS_JUMPING_PRECISION_IN_ORDER_TO_DESCRIPTION,
						coord = { 52.1, 68.3, KARESH },
						groups = {
							ach(42730),	-- Jump, Jump, and Away!
							i(246293),	-- Buckler of the Last Stand (COSMETIC!)
						},
					}),
					o(529537, {	-- Efrat's Forgotten Bulwark
						coord = { 78.0, 48.9, KARESH },
						questID = 90514,
						groups = { i(243004) },	-- Efrat's Forgotten Bulwark (COSMETIC!)
					}),
					o(529669, {	-- Korgoraths Talon
						coord = { 64.4, 42.7, KARESH },
						questID = 90532,
						groups = { i(243153) },	-- Korgorath's Talon (COSMETIC!)
					}),
					o(529525, {	-- Light-Soaked Cleaver
						coord = { 52.5, 46.8, KARESH },
						questID = 90511,
						groups = { i(243002) },	-- Light-Soaked Cleaver (COSMETIC!)
					}),
					o(548001, {	-- P.O.S.T. Master's Prototype Parcel and Postage Presser
						coord = { 47.5, 70.0, KARESH_TAZAVESH },
						questID = 91056,
						groups = { i(245669) },	-- P.O.S.T. Master's Prototype Parcel and Postage Presser (COSMETIC!)
					}),
					o(529539, {	-- Petrified Branch Of Janaa
						description = IT_IS_RECOMMENDED_TO_BUY_SOME_GLIDERS_IF_DESCRIPTION,
						coord = { 78.3, 61.6, KARESH },
						questID = 90515,
						groups = { i(243006) },	-- Petrified Branch of Janaa (COSMETIC!)
					}),
					o(548010, {	-- Phaseblade Of The Void Marches
						coord = { 50.8, 35.3, KARESH },
						questID = 91057,
						groups = { i(245671) },	-- Phaseblade of the Void Marches (COSMETIC!)
					}),
					o(529664, {	-- Shadowguard Crusher
						coord = { 49.2, 18.0, KARESH },
						questID = 90527,
						groups = { i(243008) },	-- Shadowguard Crusher (COSMETIC!)
					}),
					o(529533, {	-- Spear Of Fallen Memories
						coord = { 23.7, 46.8, KARESH_TAZAVESH },
						questID = 90512,
						groups = { i(243003) },	-- Spear of Fallen Memories (COSMETIC!)
					}),
					o(529591, {	-- Sufaadi Skiff Lantern
						coord = { 80.7, 52.8, KARESH },
						questID = 90521,
						groups = { i(243009) },	-- Sufaadi Skiff Lantern (COSMETIC!)
					}),
					o(547995, {	-- Warglaive of the Audacious Hunter
						coords = {
							{ 56.8, 24.1, KARESH },	-- Voidscar Cavern Entrance
							{ 62.5, 52.2, 2477 },	-- Voidscar Cavern
						},
						questID = 91055,
						groups = { i(245667) },	-- Warglaive of the Audacious Hunter (COSMETIC!)
					}),
					o(529643, {	-- Tulwar Of The Golden Guard
						coord = { 51.0, 65.1, KARESH },
						questID = 90522,
						groups = { i(243005) },	-- Tulwar of the Golden Guard (COSMETIC!)
					}),
				}),
				header(HEADERS.Achievement, 60890, {	-- Secrets of the K'areshi
					o(558375, {	-- Checklist of Minor Pleasures
						coord = { 38.2, 45.6, KARESH_TAZAVESH },
						questID = 91687,
					}),
					o(558110, {	-- From Vengeance to Void
						coord = { 42.3, 20.9, KARESH },
						questID = 91646,
					}),
					o(558117, {	-- I Have Become Void!
						coord = { 36.7, 58.1, KARESH_TAZAVESH },
						questID = 91649,
					}),
					o(558108, {	-- Multiversal Energy Dynamics and the Murmuration Paradox
						coord = { 49.6, 26.8, KARESH },
						questID = 91643,
					}),
					o(558112, {	-- The Facets of K'aresh
						coord = { 72.1, 29.4, KARESH },
						questID = 91647,
					}),
				}),
				-- Phased
				o(549326, {	-- Phase-Lost Exchequer
					description = CAN_BE_FOUND_AT_RANDOM_LOCATIONS_THROUGH_UNTETHERED_DESCRIPTION,
					minReputation = { FACTION_THE_KARESH_TRUST, 11 },	-- The K'aresh Trust Renown 11
					maps = { KARESH_TAZAVESH, KARESH },
					-- No quest attached to them.
					sym = {	-- Zone Drop (This may need to change as the R11 Trait states "Find bigger treasures". Dunno if that means better rewards or some other reward pool.)
						{"select","mapID",KHAZ_ALGAR},{"pop"},
						{"where","mapID",KARESH},{"pop"},
						{"where","headerID",ZONE_DROPS},{"pop"},
					},
					groups = {	-- Has a chance to drop following
						i(243147),	-- Ethereal Defense Pylon
						i(243219),	-- Phased Ethereal Bow
						i(242371),	-- Untethered Xy'bucha
					},
				}),
				o(516626, {	-- Phase-Lost Pocket-Storage
					description = CAN_BE_FOUND_AT_RANDOM_LOCATIONS_THROUGH_UNTETHERED_DESCRIPTION,
					minReputation = { FACTION_THE_KARESH_TRUST, 4 },	-- The K'aresh Trust Renown 4
					lockCriteria = { 1, "renownID", FACTION_THE_KARESH_TRUST + 0.11 },	-- The K'aresh Trust Renown 11
					maps = { KARESH_TAZAVESH, KARESH },
					-- No quest attached to them.
					sym = {	-- Zone Drop
						{"select","mapID",KHAZ_ALGAR},{"pop"},
						{"where","mapID",KARESH},{"pop"},
						{"where","headerID",ZONE_DROPS},{"pop"},
					},
					groups = {	-- Has a chance to drop following
						i(243147),	-- Ethereal Defense Pylon
						i(243219),	-- Phased Ethereal Bow
						i(242371),	-- Untethered Xy'bucha
					},
				}),
				o(531961, {	-- Untethered Xy'bucha
					i(242371),	-- Untethered Xy'bucha
				}),
			},
		}),
		n(WORLD_QUESTS, {
			-- sourceQuests = {},
			groups = bubbleDownFiltered({
				isWorldQuest = true,
			},FILTERFUNC_questID,{
				q(86872, {	-- Phase Diving: Experimental Extermination
					coord = { 52.8, 61.7, KARESH },
					groups = {
						objective(2, {	-- 0/1 Ride the S.P.H.E.R.E.
							provider = { "o", 508145 },	-- Ride the S.P.H.E.R.E.
							coord = { 53.7, 63.6, KARESH },
						}),
					},
				}),
				q(85864, {	-- Phase Diving: Fractured Laacunite
					coord = { 55.2, 26.5, KARESH },
					groups = {
						objective(2, {	-- 0/40 Laacunite Shard
							provider = { "i", 232612 },	-- Laacunite Shard
						}),
						objective(3, {	-- 0/50 Phase Crystal slain
							provider = { "n", 236062 },	-- Phase Crystal
						}),
					},
				}),
				q(88904, {	-- Phase Diving: It Could Be Anything
					coord = { 68.6, 31.7, KARESH },
					groups = {
						objective(2, {	-- 0/1 Interact with the Puzzle Box
							provider = { "n", 240243 },	-- Puzzle Box
						}),
						objective(5, {	-- 0/1 Phase Disruptor
							provider = { "i", 238296 },	-- Phase Disruptor
						}),
					},
				}),
				q(89291, {	-- Phase Diving: Oath-Breaker Desamirah
					coord = { 43.7, 25.9, KARESH },
					groups = {
						objective(2, {	-- 0/1 Oath-Breaker Desamirah slain
							provider = { "n", 241384 },	-- Oath-Breaker Desamirah
							coord = { 43.6, 26.2, KARESH },
						}),
					},
				}),
				q(88902, {	-- Phase Diving: Restless Souls
					coord = { 51.2, 66.4, KARESH },
					groups = {
						objective(2, {	-- 0/15 Restless souls slain
							providers = {
								{ "n", 240130 },	-- Untethered Soul
								{ "n", 240131 },	-- Consumed Soul
								{ "n", 240134 },	-- Arcane Soul
							},
							coords = {
								{ 51.8, 67.8, KARESH },
								{ 51.0, 66.8, KARESH },
								{ 51.6, 66.4, KARESH },
							},
						}),
					},
				}),
				q(89288, {	-- Phase Diving: Riftbreaker Tza'akir
					coord = { 47.9, 15.9, KARESH },
					groups = {
						objective(2, {	-- 0/1 Riftbreaker Tza'akir slain
							provider = { "n", 241383 },	-- Riftbreaker Tza'akir
							coord = { 47.8, 15.4, KARESH },
						}),
					},
				}),
				q(86869, {	-- Phase Diving: Shan'dorah Saboteurs
					coord = { 58.9, 28.7, KARESH },
					groups = {
						objective(2, {	-- 0/100% Sabotage thwarted
							providers = {
								{ "n", 237233 },	-- Phaseblade Saboteur
								{ "n", 237302 },	-- Phasewalker Adept
								{ "o", 508124 },	-- Phase Rift
								{ "o", 507956 },	-- Phase Bomb
							},
							coords = {
								{ 60.4, 29.4, KARESH },
								{ 60.0, 28.8, KARESH },
								{ 60.0, 29.0, KARESH },
								{ 60.2, 28.5, KARESH },
							},
						}),
					},
				}),
				q(85863, {	-- Phase Diving: Strange Storms
					coord = { 75.4, 49.0, KARESH },
				}),
				q(86429, {	-- Phase Diving: The Bound Unbound
					coord = { 80.2, 49.8, KARESH },
					groups = {
						objective(2, {	-- 0/100% Release spirits
							providers = {
								{ "n", 234896 },	-- Untethered Spellweaver
								{ "n", 234894 },	-- Untethered Lasher
								{ "n", 234897 },	-- Untethered Voidshade
							},
							coords = {
								{ 77.4, 48.4, KARESH },
								{ 78.0, 49.0, KARESH },
							},
						}),
					},
				}),
				q(86821, {	-- Phase Diving: Unmoored and Unwell
					coord = { 78.8, 32.4, KARESH },
					groups = {
						objective(2, {	-- 0/8 Unmoored Phased Diver stabilized
							provider = { "n", 237208 },	-- Unmoored Phase Diver
							coord = { 78.2, 32.4, KARESH },
						}),
					},
				}),
				n(SPECIAL, {
				}),
			}),
		}),
		n(ZONE_DROPS, {
			i(246589, {	-- Half-Digested Journal
				coord = { 56.8, 24.1, KARESH },
				cr = 246608,	-- Phase-Lost Creeper
			}),
		}),
	}),
})
