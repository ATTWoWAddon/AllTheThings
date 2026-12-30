-- Descriptions used by this file.
local TAKE_THIS_TO_TARUCA_IN_REVENDRETH_DESCRIPTION = createLocalizationString({
	readable = "Take this to Ta'ruca in Revendreth (51.1, 78.5).",
	constant = "TAKE_THIS_TO_TARUCA_IN_REVENDRETH_DESCRIPTION",
	export = true,
	text = {
		en = "Take this to Ta'ruca in Revendreth |cffffffff(51.1, 78.5)|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "将此物交给雷文德斯的塔鲁卡|cffffffff(51.1, 78.5)|r。",
		-- TODO: tw = "",
	},
});
local NEXT_TO_THE_FLIGHTMASTER_DESCRIPTION = createLocalizationString({
	readable = "Next to the flightmaster.",
	constant = "NEXT_TO_THE_FLIGHTMASTER_DESCRIPTION",
	export = true,
	text = {
		en = "Next to the flightmaster.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在飞行管理员旁边。",
		-- TODO: tw = "",
	},
});
local THIS_ITEM_ALLOWS_YOU_TO_TRANSFER_ANIMA_BETWEEN_DESCRIPTION = createLocalizationString({
	readable = "This item allows you to transfer anima between characters in a one-to-one ratio.",
	constant = "THIS_ITEM_ALLOWS_YOU_TO_TRANSFER_ANIMA_BETWEEN_DESCRIPTION",
	export = true,
	text = {
		en = "This item allows you to transfer anima between characters in a one-to-one ratio.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "该物品可以让你以一比一的比例在角色之间转移心能。",
		-- TODO: tw = "",
	},
});
local TAKE_THIS_TO_ACQUIRER_TAGOSH_IN_ORIBOS_DESCRIPTION = createLocalizationString({
	readable = "Take this to Acquirer Ta'gosh in Oribos (61.7, 72.3).",
	constant = "TAKE_THIS_TO_ACQUIRER_TAGOSH_IN_ORIBOS_DESCRIPTION",
	export = true,
	text = {
		en = "Take this to Acquirer Ta'gosh in Oribos |cffffffff(61.7, 72.3)|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "将此物交给奥利波斯的收购者塔戈什|cffffffff(61.7, 72.3)|r。",
		-- TODO: tw = "",
	},
});

---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- #if BEFORE 9.2.5
local ATTENDANTS_TOKEN_OF_MERIT = 187219;	-- Shadowlands S3
-- #else
local ATTENDANTS_TOKEN_OF_MERIT = 199202;	-- Shadowlands Season 4
-- #endif

maproot(SHADOWLANDS, ORIBOS, {
	timeline = { ADDED_9_0_2_LAUNCH },
	groups = {
		n(VENDORS, {
			n(169524, {	-- Acquirer Ta'gosh <Curiosity Vendor>
				coord = { 61.7, 72.3, ORIBOS },
				groups = {
					i(186684, {	-- Memories of Brighter Times
						collectible = false,
						timeline = { ADDED_9_1_0 },
					}),
					i(284216, {	-- Mysterious Imported Piranha (DECOR!)
						cost = { { "c", ANIMA, 200 } },
						timeline = { ADDED_12_1_5 }
					}),
					i(180970, {	-- Teregeer Crystal
						description = TAKE_THIS_TO_TARUCA_IN_REVENDRETH_DESCRIPTION,
					}),
				},
			}),
			n(176064, {	-- Adjutant Mikaros <Ascended Quartermaster>
				coord = { 47.6, 77.2, ORIBOS },
				sym = {{"select","npcID",160470},	-- Adjutant Nikos <Ascended Quartermaster>
							{"isnt","repeatable"},	-- Not Paragon quest
							{"pop"},
							{"isnt","decorID"}},	-- Decor is only sold by the zone quartermaster
			}),
			n(176368, {	-- Archivist Leonara <Avowed Quartermaster>
				coord = { 46.1, 77.7, ORIBOS },
				sym = {{"select","npcID",173705},	-- Archivist Janeera <Avowed Quartermaster>
							{"isnt","repeatable"},	-- Not Paragon quest
							{"pop"},
							{"isnt","decorID"}},	-- Decor is only sold by the zone quartermaster
			}),
			n(182864, {	-- Au'Dara
				description = NEXT_TO_THE_FLIGHTMASTER_DESCRIPTION,
				coord = { 59.7, 70.6, ORIBOS },
				timeline = { ADDED_9_1_5 },
				groups = {
					i(188174, {	-- Unchained Equipment Cache [PvP S2]
						timeline = { REMOVED_9_2_0 },
						cost = { { "c", CONQUEST, 375 } },
						-- #IF BEFORE 9.2.0
						skipFill = true,
						sym = { SymSelector.select("SL_PVP_SEASON_UNCHAINED_GLADIATOR"),{"pop"}},	-- SEASON_UNCHAINED/Gladiator Header
						-- #ENDIF
						-- #IF AFTER 9.2.0
						groups = { i(188759) },	-- Sealed Vintage Darkmoon Deck
						-- #ENDIF
					}),
					i(194118, {	-- Cosmic Equipment Chest [PvP S3]
						timeline = { ADDED_9_2_0, REMOVED_9_2_5 },
						cost = { { "c", CONQUEST, 375 } },
						-- #IF BEFORE 9.2.5
						skipFill = true,
						sym = { SymSelector.select("SL_PVP_SEASON_COSMIC_GLADIATOR"),{"pop"}},	-- SEASON_COSMIC/Gladiator Header
						-- #ENDIF
					}),
					i(201355, {	-- Eternal Equipment Chest [PvP S4]
						timeline = { ADDED_9_2_7, REMOVED_10_0_2_LAUNCH },
						cost = { { "c", CONQUEST, 375 } },
						-- #IF BEFORE 10.0.2
						skipFill = true,
						sym = { SymSelector.select("SL_PVP_SEASON_ETERNAL_GLADIATOR"),{"pop"}},	-- SEASON_ETERNAL/Gladiator Header
						-- #ENDIF
					}),
					i(188173, {	-- Valorous Equipment Cache [M+ S2]
						timeline = { REMOVED_9_2_0 },
						cost = { { "c", VALOR, 500 } },
						-- #IF BEFORE 9.2.0
						skipFill = true,
						sym = {{"select", "instanceID",
							-- Dungeons
							1188,	-- De Other Side
							1185,	-- Halls of Atonement
							1184,	-- Mists of Tirna Scithe
							1182,	-- Necrotic Wake
							1183,	-- Plaguefall
							1189,	-- Sanguine Depths
							1186,	-- Spires of Ascension
							1194,	-- Tazavesh, the Veiled Market
							1187,	-- Theater of Pain
							},
							{"pop"},								-- Discard the Instance Headers and acquire all of their children.
							{"where", "difficultyID", 23},			-- Select only the Mythic Difficulty Headers.
							{"extract", "itemID"},					-- Only Items!
							SYM.SUB.INVTYPE_ALL_SLOTS,
						},
						-- #ENDIF
					}),
					i(194334, {	-- Encrypted Equipment Chest [M+ S3]
						timeline = { ADDED_9_2_5, REMOVED_9_2_7 },
						cost = { { "c", VALOR, 500 } },
						-- #IF BEFORE 9.2.7
						skipFill = true,
						sym = {{"select", "instanceID",
							-- Dungeons
							1188,	-- De Other Side
							1185,	-- Halls of Atonement
							1184,	-- Mists of Tirna Scithe
							1182,	-- Necrotic Wake
							1183,	-- Plaguefall
							1189,	-- Sanguine Depths
							1186,	-- Spires of Ascension
							1194,	-- Tazavesh, the Veiled Market
							1187,	-- Theater of Pain
							},
							{"pop"},								-- Discard the Instance Headers and acquire all of their children.
							{"where", "difficultyID", 23},			-- Select only the Mythic Difficulty Headers.
							{"extract", "itemID"},					-- Only Items!
							SYM.SUB.INVTYPE_ALL_SLOTS,
						},
						-- #ENDIF
					}),
					i(201362, {	-- Fated Equipment Chest [M+ S4]
						timeline = { ADDED_9_2_7, REMOVED_10_0_2_LAUNCH },
						cost = { { "c", VALOR, 500 } },
						-- #IF BEFORE 10.0.2
						skipFill = true,
						sym = {{"select", "instanceID",
							-- Dungeons
							1188,	-- De Other Side
							1185,	-- Halls of Atonement
							1184,	-- Mists of Tirna Scithe
							1182,	-- Necrotic Wake
							1183,	-- Plaguefall
							1189,	-- Sanguine Depths
							1186,	-- Spires of Ascension
							1194,	-- Tazavesh, the Veiled Market
							1187,	-- Theater of Pain
							},
							{"pop"},								-- Discard the Instance Headers and acquire all of their children.
							{"where", "difficultyID", 23},			-- Select only the Mythic Difficulty Headers.
							{"extract", "itemID"},					-- Only Items!
							SYM.SUB.INVTYPE_ALL_SLOTS,
						},
						-- #ENDIF
					}),
					i(188198, {	-- Travlers Anima Cache
						description = THIS_ITEM_ALLOWS_YOU_TO_TRANSFER_ANIMA_BETWEEN_DESCRIPTION,
						cost = { { "c", ANIMA, 1000 } },
						groups = {
							currency(ANIMA),	-- 1000x Anima
						},
					}),
					i(188167, {	-- Broker Mark of Distinction
						cost = 5000000,	-- 500g
					}),
					i(187997, {	-- Eternal Heirloom Armor Casing
						cost = 50000000,	-- 5000g
					}),
					i(187998, {	-- Eternal Heirloom Scabbard
						cost = 75000000,	-- 7500g
					}),
					i(190184, {	-- Incense of Infinity (CI!)
						cost = 5000000,	-- 500g
						sourceAchievement = 14834,	-- Bound with Purpose
						sym = SYM.SHADOWLANDS.ALL_CONDUITS,
					}),
					i(187869, {	-- Scouting Map: Into the Shadowlands (TOY!)
						cost = 100000000,	-- 10000g
					}),
					i(188673, {	-- Timebound Runimations
						cost = { { "c", ANIMA, 10000 } },
					}),
				},
			}),
			n(176067, {	-- Dar Vattish <Undying Army Quartermaster>
				coord = { 47.8, 77.9, ORIBOS },
				sym = {{"select","npcID",173003},	-- Nalcorn Talsen <Undying Army Quartermaster>
							{"isnt","repeatable"},	-- Not Paragon quest
							{"pop"},
							{"isnt","decorID"}},	-- Decor is only sold by the zone quartermaster
			}),
			n(176066, {	-- Darvel the Frugal <Court of Harvesters Quartermaster>
				coord = { 46.6, 77.2, ORIBOS },
				sym = {{"select","npcID",156822},	-- Mistress Mihaela <Court of Harvesters Quartermaster>
							{"isnt","repeatable"},	-- Not Paragon quest
							{"pop"},
							{"isnt","decorID"}},	-- Decor is only sold by the zone quartermaster
			}),
			n(156690, {	-- Distributor Au'nagl
				coord = { 47.0, 23.6, ORIBOS },
				groups = {
					i(180136),	-- The Brokers Angle'r
				},
			}),
			n(176197, {	-- Griftah <Amazing Amulets>
				coord = { 51.0, 43.4, ORIBOS },
				timeline = { ADDED_9_1_5 },
				groups = {
					i(188226),	-- Boots o' Maw Walkin
					i(188224),	-- Darling Maldraxxi Doll
					i(188217),	-- De Purpose
					i(188221),	-- Eye of the Wailer
					i(188219),	-- Garlic Pendant of Fang-Warding
					i(188218),	-- Korthian Secret-Keeping Journal
					i(188223),	-- Stain of Domination
					i(188222),	-- Steward Wings
					i(188220),	-- Torghast Ash Globe
					i(188225),	-- Worneblade
				},
			}),
			n(156769, {	-- Keeper Ta'hult <Pet Vendor>
				coord = { 64.9, 67.3, ORIBOS },
				groups = sharedData({ timeline = { ADDED_9_1_0 } }, {
					i(185919, {	-- Flawless Amethyst Baubleworm (PET!)
						cost = { { "i", POLISHED_PET_CHARM, 10000 } },
					}),
					i(186537, {	-- Ruby Baubleworm (PET!)
						cost = {
							{ "i", 36812, 1 },	-- Ground Gear
							{ "i", 62072, 1 },	-- Robble's Wobbly Staff
							{ "i", 67410, 1 },	-- Very Unlucky Rock
						},
					}),
					i(186535, {	-- Topaz Baubleworm (PET!)
						cost = {
							{ "i", 11406, 1 },	-- Rotting Bear Carcass
							{ "i", 11944, 1 },	-- Dark Iron Baby Booties
							{ "i", 25402, 1 },	-- The Stoppable Force
						},
					}),
					i(186536, {	-- Turquoise Baubleworm (PET!)
						cost = {
							{ "i", 3300, 1 },	-- Rabbit's Foot
							{ "i", 3670, 1 },	-- Large Slimy Bone
							{ "i", 6150, 1 },	-- A Frayed Knot
						},
					}),
					i(186992, {	-- Formula: Anima-ted Leash (RECIPE!)
						cost = { { "i", POLISHED_PET_CHARM, 15 } },
					}),
				}),
			}),
			n(188391, {	-- Ko'ropo <Sire Supplier>
				coord = { 66.7, 31.6, ORIBOS },
				timeline = { ADDED_9_2_5, REMOVED_10_0_2_LAUNCH },
				--[[
				sym = {
					{"select", "instanceID", 1190},			-- Castle Nathria
					{"pop"},								-- Discard the Instance Headers and acquire all of their children.
					{"where", "difficultyID", 14},			-- Select only the Normal Difficulty Headers.
					{"pop"},								-- Discard the Difficulty Headers and acquire all of their children.
					{"is","encounterID"},					-- Only Encounter Headers
					{"pop"},								-- Discard the Encounter Headers and acquire all of their children.
					{"is", "itemID"},						-- Only Items!
					{"invtype", "INVTYPE_TRINKET", "INVTYPE_WEAPON", "INVTYPE_SHIELD", "INVTYPE_RANGED", "INVTYPE_2HWEAPON", "INVTYPE_WEAPONMAINHAND", "INVTYPE_WEAPONOFFHAND", "INVTYPE_HOLDABLE", },
				},
				--]]
			}),
			n(177829, {	-- Ko'tul <Exchange Specialist>
				coord = { 63.8, 36.0, ORIBOS },
				timeline = { ADDED_9_0_5 },
				groups = {
					i(187254, {	-- Arrangement of Anima
						timeline = { ADDED_9_1_0, REMOVED_9_2_0 },
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 1 } },
						groups = { currency(ANIMA) },
					}),
					i(191302, {	-- Bottled Night Sky
						timeline = { ADDED_9_2_0, REMOVED_10_0_2_LAUNCH },
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 1 } },
						groups = { i(188957) },	-- Genesis Mote
					}),
					i(187503, {	-- Bundle of Archived Research
						timeline = { ADDED_9_1_0, REMOVED_10_0_2_LAUNCH },
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 1 } },
						groups = { currency(1931) },	-- Cataloged Research
					}),
					i(191300, {	-- Certified Vouchsafe
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 1 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(191030, {	-- Cosmic Flux Parcel
						timeline = { ADDED_9_2_0, REMOVED_10_0_2_LAUNCH },
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 1 } },
						groups = { currency(2009) },	-- Cosmic Flux
					}),
					i(191297, {	-- Ephemera-Infused Mesh
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 6 } },
						timeline = { ADDED_9_2_0, REMOVED_9_2_5 },
					}),
					i(199112, {	-- Fated Matter Fractalizer
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 3 } },
						timeline = { ADDED_9_2_5, REMOVED_10_0_2_LAUNCH },
					}),
					i(187817, {	-- Korthite Crystal Geode
						timeline = { ADDED_9_1_0, REMOVED_10_0_2_LAUNCH },
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 3 } },
						groups = { i(186017) },	-- Korthite Crystal
					}),
					i(187817, {	-- Korthite Crystal Geode
						timeline = { ADDED_9_1_0, REMOVED_10_0_2_LAUNCH },
						cost = { { "c", VALOR, 1500 } },
						groups = { i(186017) },	-- Korthite Crystal
					}),
					i(191303, {	-- Overflowing Chest of Riches
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 3 } },
						timeline = { ADDED_9_2_0, REMOVED_10_0_2_LAUNCH },
					}),
					i(187707, {	-- Progenitor Essentia
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 3 } },
						timeline = { ADDED_9_2_0, REMOVED_10_0_2_LAUNCH },
					}),
					i(185832, {	-- Shipment of Elethium Ore
						timeline = { REMOVED_10_0_2_LAUNCH },
						cost = { { "c", VALOR, 750 } },
						groups = { i(171833) },	-- Elethium Ore
					}),
					i(185765, {	-- Shipment of Heavy Callous Hide
						timeline = { REMOVED_10_0_2_LAUNCH },
						cost = { { "c", VALOR, 750 } },
						groups = { i(172097) },	-- Heavy Callous Hide
					}),
					i(185833, {	-- Shipment of Lightless Silk
						timeline = { REMOVED_10_0_2_LAUNCH },
						cost = { { "c", VALOR, 750 } },
						groups = { i(173204) },	-- Lightless Silk
					}),
					i(187221, {	-- Soul Ash Cache
						timeline = { ADDED_9_1_0, REMOVED_10_0_2_LAUNCH },
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 1 } },
						groups = { currency(1828) },	-- Soul Ash
					}),
					i(187222, {	-- Stygic Singularity
						timeline = { ADDED_9_1_0, REMOVED_10_0_2_LAUNCH },
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 1 } },
						groups = { currency(1767) },	-- Stygia
					}),
					i(191301, {	-- Treatise on Patterns in the Purpose
						timeline = { ADDED_9_2_0, REMOVED_10_0_2_LAUNCH },
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 1 } },
						groups = { currency(1979) },	-- Cyphers of the First Ones
					}),
					i(191299, {	-- Tribute of the Enlightened
						timeline = { ADDED_9_2_0, REMOVED_10_0_2_LAUNCH },
						cost = { { "i", ATTENDANTS_TOKEN_OF_MERIT, 1 } },
					}),
				},
			}),
			n(176065, {	-- Liawyn <Wild Hunt Quartermaster>
				coord = { 47.0, 76.8, ORIBOS },
				sym = {{"select","npcID",158556},	-- Aithlyn <Wild Hunt Quartermaster>
							{"isnt","repeatable"},	-- Not Paragon quest
							{"pop"},
							{"isnt","decorID"}},	-- Decor is only sold by the zone quartermaster
			}),
			n(188377, {	-- So'turu <Fence of the First Ones>
				coord = { 67.0, 32.2, ORIBOS },
				timeline = { ADDED_9_2_5, REMOVED_10_0_2_LAUNCH },
				--[[
				sym = {
					{"select", "instanceID", 1195},			-- Sepulcher of the First Ones
					{"pop"},								-- Discard the Instance Headers and acquire all of their children.
					{"where", "difficultyID", 14},			-- Select only the Normal Difficulty Headers.
					{"pop"},								-- Discard the Difficulty Headers and acquire all of their children.
					{"is", "encounterID" },					-- Only Encounter Headers
					{"pop"},								-- Discard the Encounter Headers and acquire all of their children.
					{"is", "itemID"},						-- Only Items!
					{"invtype", "INVTYPE_TRINKET", "INVTYPE_WEAPON", "INVTYPE_SHIELD", "INVTYPE_RANGED", "INVTYPE_2HWEAPON", "INVTYPE_WEAPONMAINHAND", "INVTYPE_WEAPONOFFHAND", "INVTYPE_HOLDABLE", },
				},
				--]]
			}),
			n(188386, {	-- Ta'choso <Domination Dealer>
				coord = { 67.3, 32.7, ORIBOS },
				timeline = { ADDED_9_2_5, REMOVED_10_0_2_LAUNCH },
				--[[
				sym = {
					{"select", "instanceID", 1193},			-- Sanctum of Domination
					{"pop"},								-- Discard the Instance Headers and acquire all of their children.
					{"where", "difficultyID", 14},			-- Select only the Normal Difficulty Headers.
					{"pop"},								-- Discard the Difficulty Headers and acquire all of their children.
					{"is", "encounterID" },					-- Only Encounter Headers
					{"pop"},								-- Discard the Encounter Headers and acquire all of their children.
					{"is", "itemID"},						-- Only Items!
					{"invtype", "INVTYPE_TRINKET", "INVTYPE_WEAPON", "INVTYPE_SHIELD", "INVTYPE_RANGED", "INVTYPE_2HWEAPON", "INVTYPE_WEAPONMAINHAND", "INVTYPE_WEAPONOFFHAND", "INVTYPE_HOLDABLE", },
				},
				--]]
			}),
			n(167881, {	-- Ta'lan the Antiquary <Cartel Ta>
				coord = { 51.3, 43.0, 1672 },	-- Broker's Den
				groups = {
					i(180971, {	-- Aquamarine Cartel Chit
						description = TAKE_THIS_TO_ACQUIRER_TAGOSH_IN_ORIBOS_DESCRIPTION,
					}),
				},
			}),
			n(181681, {	-- Tu'kol <Anima Exchange Specialist>
				coord = { 63.8, 36.0, ORIBOS },
				timeline = { ADDED_9_0_5 },
				groups = {
					i(187817, {	-- Korthite Crystal Geode
						timeline = { ADDED_9_1_0 },
						cost = { { "c", ANIMA, 15000 } },
						groups = {
							i(186017),	-- Korthite Crystal
						},
					}),
					i(187707, {	-- Progenitor Essentia
						cost = { { "c", ANIMA, 25000 } },
						timeline = { ADDED_9_2_0 },
					}),
					i(185832, {	-- Shipment of Elethium Ore
						cost = { { "c", ANIMA, 7500 } },
						groups = {
							i(171833),	-- Elethium Ore
						},
					}),
					i(185765, {	-- Shipment of Heavy Callous Hide
						cost = { { "c", ANIMA, 7500 } },
						groups = {
							i(172097),	-- Heavy Callous Hide
						},
					}),
					i(185833, {	-- Shipment of Lightless Silk
						cost = { { "c", ANIMA, 7500 } },
						groups = {
							i(173204),	-- Lightless Silk
						},
					}),
				},
			}),
		}),
	},
});
