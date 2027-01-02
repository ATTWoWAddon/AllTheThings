-- See Reference: https://www.wow-petopia.com/classic_bc/abilities.php

-- Descriptions used by this file.
local LETS_THE_HUNTER_TRAIN_THEIR_PET_WITH_VARIOUS_DESCRIPTION = createLocalizationString({
	readable = "Lets the Hunter train their pet with various abilities that they have learned.",
	constant = "LETS_THE_HUNTER_TRAIN_THEIR_PET_WITH_VARIOUS_DESCRIPTION",
	export = true,
	text = {
		en = "Lets the Hunter train their pet with various abilities that they have learned.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "让猎人可以用学到的各种技能训练自己的宠物。",
		-- TODO: tw = "",
	},
});

root(ROOTS.Character, { cl(HUNTER, { prof(261, {	-- Beast Training
	description = LETS_THE_HUNTER_TRAIN_THEIR_PET_WITH_VARIOUS_DESCRIPTION,
	classes = { HUNTER },
	lvl = 10,
	-- _teachSpell: each rank is known through the spell that teaches it to the Hunter (exported as teachSpellID).
	groups = bubbleDown({ _teachSpell = true }, {
		{
			recipeID = 24493,	-- Arcane Resistance [Rank 1]
			rank = 1,
			lvl = 20,
		},
		{
			recipeID = 24497,	-- Arcane Resistance [Rank 2]
			rank = 2,
			lvl = 30,
		},
		{
			recipeID = 24500,	-- Arcane Resistance [Rank 3]
			rank = 3,
			lvl = 40,
		},
		{
			recipeID = 24501,	-- Arcane Resistance [Rank 4]
			rank = 4,
			lvl = 50,
		},

		{
			recipeID = 17253,	-- Bite [Rank 1]
			rank = 1,
			lvl = 10,
			maps = {
				DUN_MOROGH,
				DUROTAR,
				ELWYNN_FOREST,
				MULGORE,
				TELDRASSIL,
				TIRISFAL_GLADES,
			},
			crs = {
				1509,	-- Ragged Scavenger (Wolf, 2-3, Tirisfal Glades)
				1505,	-- Night Web Spider (Spider, 3-4, Tirisfal Glades)
				2958,	-- Prairie Wolf (Wolf, 5-6, Mulgore)
				1688,	-- Night Web Matriarch (Spider, 5, Tirisfal Glades)
				1994,	-- Githyiss the Vile (Spider, 5, Teldrassil)
				30,		-- Forest Spider (Spider, 5-6, Elwynn Forest)
				1138,	-- Snow Tracker Wolf (Wolf, 6-7, Dun Morogh)
				2959,	-- Prairie Stalker (Wolf, 7-8, Mulgore)
				1922,	-- Gray Forest Wolf (Wolf, 7-8, Elwynn Forest)
				1999,	-- Webwood Venomfang (Spider, 7-8, Teldrassil)
				1131,	-- Winter Wolf (Wolf, 7-8, Dun Morogh)
				3110,	-- Dreadmaw Crocolisk (Crocolisk, 9-11, Durotar)
			},
		},
		{
			recipeID = 17255,	-- Bite [Rank 2]
			rank = 2,
			lvl = 10,
			maps = {
				DUN_MOROGH,
				ELWYNN_FOREST,
				LOCH_MODAN,
				MULGORE,
				REDRIDGE_MOUNTAINS,
				SILVERPINE_FOREST,
				TELDRASSIL,
				THE_BARRENS,
				TIRISFAL_GLADES,
				WESTFALL,
			},
			crs = {
				1133,	-- Starving Winter Wolf (Wolf, 8-9, Dun Morogh)
				2000,	-- Webwood Silkspinner (Spider, 8-9, Teldrassil)
				118,	-- Prowler (Wolf, 9-10, Elwynn Forest)
				1555,	-- Vicious Night Web Spider (Spider, 9-10, Tirisfal Glades)
				2960,	-- Prairie Wolf Alpha (Wolf, 9-10, Mulgore)
				1195,	-- Forest Lurker (Spider, 10-11, Loch Modan)
				834,	-- Coyote (Wolf, 10-11, Westfall)
				2001,	-- Giant Webwood Spider (Spider, 10-11, Teldrassil)
				1765,	-- Worg (Wolf, 10-11, Silverpine Forest)
				1132,	-- Timber (Wolf, 10, Dun Morogh)
				833,	-- Coyote Packleader (Wolf, 11-12, Westfall)
				7319,	-- Lady Sathrah (Spider, 12, Teldrassil)
				1693,	-- Loch Crocolisk (Crocolisk, 14-15, Loch Modan)
				442,	-- Tarantula (Spider, 15-16, Redridge Mountains)
				3461,	-- Oasis Snapjaw (Turtle, 15-16, The Barrens)
			},
		},
		{
			recipeID = 17256,	-- Bite [Rank 3]
			rank = 3,
			lvl = 16,
			maps = {
				ASHENVALE,
				BLACKFATHOM_DEEPS,
				DUSKWOOD,
				HILLSBRAD_FOOTHILLS,
				LOCH_MODAN,
				REDRIDGE_MOUNTAINS,
				SILVERPINE_FOREST,
				STONETALON_MOUNTAINS,
				WAILING_CAVERNS,
			},
			crs = {
				1923,	-- Bloodsnout Worg (Wolf, 16-17, Silverpine Forest)
				4005,	-- Deepmoss Creeper (Spider, 16-17, Stonetalon Mountains)
				1185,	-- Wood Lurker (Spider, 17-18, Loch Modan)
				8393,	-- Deviate Crocolisk (Crocolisk, 18-19, The Wailing Caverns)
				14266,	-- Shanda the Spinner (Spider, 19, Loch Modan)
				505,	-- Greater Tarantula (Spider, 19-20, Redridge Mountains)
				3823,	-- Ghostpaw Runner (Wolf, 19-20, Ashenvale)
				4006,	-- Deepmoss Webspinner (Spider, 19-20, Stonetalon Mountains)
				3653,	-- Kresh (Turtle, 20, The Wailing Caverns)
				2350,	-- Forest Moss Creeper (Spider, 20-21, Hillsbrad Foothills)
				569,	-- Green Recluse (Spider, 21-22, Duskwood)
				11921,	-- Besseleth (Spider, 21, Stonetalon Mountains)
				2476,	-- Large Loch Crocolisk (Crocolisk, 22, Loch Modan)
				616,	-- Chatter (Spider, 23, Redridge Mountains)
				521,	-- Lupos (Wolf, 23, Duskwood)
				4824,	-- Aku'mai Fisher (Turtle, 23-24, Blackfathom Deeps)
				14279,	-- Creepthess (Spider, 24, Hillsbrad Foothills)
			},
		},
		{
			recipeID = 17257,	-- Bite [Rank 4]
			rank = 4,
			lvl = 24,
			maps = {
				ALTERAC_MOUNTAINS,
				ASHENVALE,
				BLACKFATHOM_DEEPS,
				DUSKWOOD,
				HILLSBRAD_FOOTHILLS,
				WETLANDS,
			},
			crs = {
				628,	-- Black Ravager (Wolf, 24-25, Duskwood)
				1112,	-- Leech Widow (Spider, 24, Wetlands)
				2349,	-- Giant Moss Creeper (Spider, 24-25, Hillsbrad Foothills)
				4887,	-- Ghamoo-ra (Turtle, 25, Blackfathom Deeps)
				2089,	-- Giant Wetlands Crocolisk (Crocolisk, 25-26, Wetlands)
				1258,	-- Black Ravager Mastiff (Wolf, 25-26, Duskwood)
				4825,	-- Aku'mai Snapjaw (Turtle, 26-27, Blackfathom Deeps)
				2348,	-- Elder Moss Creeper (Spider, 26-27, Hillsbrad Foothills)
				574,	-- Naraxis (Spider, 27, Duskwood)
				3825,	-- Ghostpaw Alpha (Wolf, 27-28, Ashenvale)
				3821,	-- Wildthorn Lurker (Spider, 28-29, Ashenvale)
				2408,	-- Snapjaw (Turtle, 30-31, Hillsbrad Foothills)
				14223,	-- Cranky Benj (Turtle, 32, Alterac Mountains)
			},
		},
		{
			recipeID = 17258,	-- Bite [Rank 5]
			rank = 5,
			lvl = 32,
			maps = { ARATHI_HIGHLANDS, BADLANDS, DUSTWALLOW_MARSH, THOUSAND_NEEDLES },
			crs = {
				2563,	-- Plains Creeper (Spider, 32-33, Arathi Highlands)
				4143,	-- Sparkleshell Snapper (Turtle, 34-35, Thousand Needles)
				4413,	-- Darkfang Spider (Spider, 35-36, Dustwallow Marsh)
				2727,	-- Crag Coyote (Wolf, 35-36, Badlands)
				4341,	-- Drywallow Crocolisk (Crocolisk, 35-36, Dustwallow Marsh)
				2565,	-- Giant Plains Creeper (Spider, 35-36, Arathi Highlands)
				4396,	-- Mudrock Tortoise (Turtle, 36-37, Dustwallow Marsh)
				4411,	-- Darkfang Lurker (Spider, 36-37, Dustwallow Marsh)
				4344,	-- Mottled Drywallow Crocolisk (Crocolisk, 38-39, Dustwallow Marsh)
				4412,	-- Darkfang Creeper (Spider, 38-39, Dustwallow Marsh)
			},
		},
		{
			recipeID = 17259,	-- Bite [Rank 6]
			rank = 6,
			lvl = 38,
			maps = {
				AZSHARA,
				BADLANDS,
				DUSTWALLOW_MARSH,
				FELWOOD,
				FERALAS,
				SWAMP_OF_SORROWS,
				THE_HINTERLANDS,
			},
			crs = {
				2753,	-- Barnabus (Wolf, 38, Badlands)
				14233,	-- Ripscale (Crocolisk, 39, Dustwallow Marsh)
				4345,	-- Drywallow Daggermaw (Crocolisk, 40-41, Dustwallow Marsh)
				5286,	-- Longtooth Runner (Wolf, 40-41, Feralas)
				769,	-- Deathstrike Tarantula (Spider, 40-41, Swamp of Sorrows)
				1087,	-- Sawtooth Snapper (Crocolisk, 41-42, Swamp of Sorrows)
				4400,	-- Mudrock Snapjaw (Turtle, 41-42, Dustwallow Marsh)
				8211,	-- Old Cliff Jumper (Wolf, 42, The Hinterlands)
				5356,	-- Snarler (Wolf, 42, Feralas)
				4841,	-- Deadmire (Crocolisk, 45, Dustwallow Marsh)
				8762,	-- Timberweb Recluse (Spider, 47-48, Azshara)
				8959,	-- Felpaw Wolf (Wolf, 47-48, Felwood)
				14339,	-- Death Howl (Wolf, 49, Felwood)
			},
		},
		{
			recipeID = 17260,	-- Bite [Rank 7]
			rank = 7,
			lvl = 48,
			maps = {
				BLACKROCK_DEPTHS,
				FELWOOD,
				SEARING_GORGE,
				THE_HINTERLANDS,
				UNGORO_CRATER,
				WESTERN_PLAGUELANDS,
			},
			crs = {
				8277,	-- Rekk'tilac (Spider, 48, Searing Gorge)
				2505,	-- Saltwater Snapjaw (Turtle, 49-50, The Hinterlands)
				2681,	-- Vilebranch Raiding Wolf (Wolf, 50-51, The Hinterlands)
				8933,	-- Cave Creeper (Spider, 50-52, Blackrock Depths)
				8961,	-- Felpaw Ravager (Wolf, 51-52, Felwood)
				6585,	-- Uhk'loc (Gorilla, 52, Un'Goro Crater)
				1817,	-- Diseased Wolf (Wolf, 53-54, Western Plaguelands)
				1824,	-- Plague Lurker (Spider, 54-55, Western Plaguelands)
			},
		},
		{
			recipeID = 17261,	-- Bite [Rank 8]
			rank = 8,
			lvl = 56,
			maps = { BLACKROCK_SPIRE, MOUNT_HYJAL, WINTERSPRING },
			crs = {
				9696,	-- Bloodaxe Worg (Wolf, 56-57, Blackrock Spire)
				249225,	-- Ghostfang Alpha (Wolf, 56-57, Mount Hyjal)
				7446,	-- Rabid Shardtooth (Bear, 59, Winterspring)
			},
		},

		{
			recipeID = 7371,	-- Charge [Rank 1]
			rank = 1,
			lvl = 10,
			maps = {
				DUN_MOROGH,
				DUROTAR,
				ELWYNN_FOREST,
				LOCH_MODAN,
				MULGORE,
				TELDRASSIL,
			},
			crs = {
				1984,	-- Young Thistle Boar (Boar, 1-2, Teldrassil)
				3098,	-- Mottled Boar (Boar, 1-2, Durotar)
				1985,	-- Thistle Boar (Boar, 2-3, Teldrassil)
				2966,	-- Battleboar (Boar, 3-4, Mulgore)
				708,	-- Small Crag Boar (Boar, 3, Dun Morogh)
				2954,	-- Bristleback Battleboar (Boar, 4-5, Mulgore)
				1125,	-- Crag Boar (Boar, 5-6, Dun Morogh)
				3099,	-- Dire Mottled Boar (Boar, 6-7, Durotar)
				1126,	-- Large Crag Boar (Boar, 6-7, Dun Morogh)
				113,	-- Stonetusk Boar (Boar, 7-8, Elwynn Forest)
				390,	-- Porcine Entourage (Boar, 7, Elwynn Forest)
				1127,	-- Elder Crag Boar (Boar, 7-8, Dun Morogh)
				524,	-- Rockhide Boar (Boar, 7-8, Elwynn Forest)
				3100,	-- Elder Mottled Boar (Boar, 8-9, Durotar)
				330,	-- Princess (Boar, 9, Elwynn Forest)
				1689,	-- Scarred Crag Boar (Boar, 9-10, Dun Morogh)
				1190,	-- Mountain Boar (Boar, 10-11, Loch Modan)
				3225,	-- Corrupted Mottled Boar (Boar, 10-11, Durotar)
				119,	-- Longsnout (Boar, 10-11, Elwynn Forest)
			},
		},
		{
			recipeID = 26177,	-- Charge [Rank 2]
			rank = 2,
			lvl = 12,
			maps = { LOCH_MODAN, REDRIDGE_MOUNTAINS, WESTFALL },
			crs = {
				454,	-- Young Goretusk (Boar, 12-13, Westfall)
				157,	-- Goretusk (Boar, 14-15, Westfall)
				1191,	-- Mangy Mountain Boar (Boar, 14-15, Loch Modan)
				1192,	-- Elder Mountain Boar (Boar, 16-17, Loch Modan)
				547,	-- Great Goretusk (Boar, 16-17, Redridge Mountains)
			},
		},
		{
			recipeID = 26178,	-- Charge [Rank 3]
			rank = 3,
			lvl = 24,
			maps = { RAZORFEN_KRAUL, REDRIDGE_MOUNTAINS },
			crs = {
				345,	-- Bellygrub (Boar, 24, Redridge Mountains)
				4511,	-- Agam'ar (Boar, 24-25, Razorfen Kraul)
				4514,	-- Raging Agam'ar (Boar, 25-26, Razorfen Kraul)
				4512,	-- Rotting Agam'ar (Boar, 28, Razorfen Kraul)
			},
		},
		{
			recipeID = 26179,	-- Charge [Rank 4]
			timeline = { CREATED_1_0_1 },
			rank = 4,
			lvl = 36,
		},
		{
			recipeID = 26201,	-- Charge [Rank 5]
			rank = 5,
			lvl = 48,
			maps = { BLASTED_LANDS },
			crs = {
				5992,	-- Ashmane Boar (Boar, 48-49, Blasted Lands)
				8303,	-- Grunter (Boar, 50, Blasted Lands)
			},
		},
		{
			recipeID = 27685,	-- Charge [Rank 6]
			rank = 6,
			lvl = 60,
			maps = { EASTERN_PLAGUELANDS },
			crs = {
				16117,	-- Plagued Swine (Boar, 60, Eastern Plaguelands)
			},
		},

		{
			recipeID = 16827,	-- Claw [Rank 1]
			rank = 1,
			lvl = 10,
			maps = { DUN_MOROGH, DUROTAR, TELDRASSIL },
			crs = {
				3124,	-- Scorpid Worker (Scorpid, 3, Durotar)
				3281,	-- Sarkoth (Scorpid, 4, Durotar)
				3106,	-- Pygmy Surf Crawler (Crab, 5-6, Durotar)
				1995,	-- Strigid Owl (Owl, 5-6, Teldrassil)
				1196,	-- Ice Claw Bear (Bear, 7-8, Dun Morogh)
			},
		},
		{
			recipeID = 16828,	-- Claw [Rank 2]
			rank = 2,
			lvl = 10,
			maps = {
				DARKSHORE,
				DUN_MOROGH,
				DUROTAR,
				ELWYNN_FOREST,
				SILVERPINE_FOREST,
				TELDRASSIL,
			},
			crs = {
				822,	-- Young Forest Bear (Bear, 8-9, Elwynn Forest)
				1997,	-- Strigid Hunter (Owl, 8-9, Teldrassil)
				3108,	-- Encrusted Surf Crawler (Crab, 9-10, Durotar)
				3127,	-- Venomtail Scorpid (Scorpid, 9-10, Durotar)
				2163,	-- Thistle Bear (Bear, 11-12, Darkshore)
				1961,	-- Mangeclaw (Bear, 11, Dun Morogh)
				5823,	-- Death Flayer (Scorpid, 11, Durotar)
				1778,	-- Ferocious Grizzled Bear (Bear, 11-12, Silverpine Forest)
				1130,	-- Bjarn (Bear, 12, Dun Morogh)
				2232,	-- Tide Crawler (Crab, 12-14, Darkshore)
			},
		},
		{
			recipeID = 16829,	-- Claw [Rank 3]
			rank = 3,
			lvl = 16,
			maps = {
				ASHENVALE,
				BLACKFATHOM_DEEPS,
				DARKSHORE,
				HILLSBRAD_FOOTHILLS,
				LOCH_MODAN,
				WESTFALL,
			},
			crs = {
				1189,	-- Black Bear Patriarch (Bear, 16-17, Loch Modan)
				1216,	-- Shore Crawler (Crab, 17-18, Westfall)
				6788,	-- Den Mother (Bear, 18-19, Darkshore)
				3812,	-- Clattering Crawler (Crab, 19-20, Ashenvale)
				3619,	-- Ghost Saber (Cat, 19-20, Darkshore)
				1225,	-- Ol' Sooty (Bear, 20, Loch Modan)
				2351,	-- Gray Bear (Bear, 21-22, Hillsbrad Foothills)
				3809,	-- Ashenvale Bear (Bear, 21-22, Ashenvale)
				4821,	-- Skittering Crustacean (Crab, 22-23, Blackfathom Deeps)
				4822,	-- Snapping Crustacean (Crab, 23-24, Blackfathom Deeps)
			},
		},
		{
			recipeID = 16830,	-- Claw [Rank 4]
			rank = 4,
			lvl = 25,
			maps = { ASHENVALE, BLACKFATHOM_DEEPS, DESOLACE, THOUSAND_NEEDLES },
			crs = {
				3810,	-- Elder Ashenvale Bear (Bear, 25-26, Ashenvale)
				4823,	-- Barbed Crustacean (Crab, 25-26, Blackfathom Deeps)
				4696,	-- Scorpashi Snapper (Scorpid, 30-31, Desolace)
				4140,	-- Scorpid Reaver (Scorpid, 31-32, Thousand Needles)
			},
		},
		{
			recipeID = 16831,	-- Claw [Rank 5]
			rank = 5,
			lvl = 34,
			maps = { DESOLACE, THOUSAND_NEEDLES, ULDAMAN },
			crs = {
				4697,	-- Scorpashi Lasher (Scorpid, 34-35, Desolace)
				5937,	-- Vile Sting (Scorpid, 35, Thousand Needles)
				7022,	-- Venomlash Scorpid (Scorpid, 39-40, Uldaman)
			},
		},
		{
			recipeID = 16832,	-- Claw [Rank 6]
			rank = 6,
			lvl = 40,
			maps = { FERALAS, STRANGLETHORN_VALE, SWAMP_OF_SORROWS, TANARIS },
			crs = {
				5422,	-- Scorpid Hunter (Scorpid, 40-41, Tanaris)
				922,	-- Silt Crawler (Crab, 40-41, Swamp of Sorrows)
				5268,	-- Ironfur Bear (Bear, 41-42, Feralas)
				731,	-- King Bangalash (Cat, 43, Stranglethorn Vale)
				5352,	-- Old Grizzlegut (Bear, 43, Feralas)
				1088,	-- Monstrous Crawler (Crab, 43-44, Swamp of Sorrows)
			},
		},
		{
			recipeID = 3010,	-- Claw [Rank 7]
			rank = 7,
			lvl = 48,
			maps = {
				BLASTED_LANDS,
				BURNING_STEPPES,
				FELWOOD,
				FERALAS,
				WESTERN_PLAGUELANDS,
				WINTERSPRING,
			},
			crs = {
				5274,	-- Ironfur Patriarch (Bear, 48-49, Feralas)
				8958,	-- Angerclaw Mauler (Bear, 49-50, Felwood)
				14344,	-- Mongress (Bear, 50, Felwood)
				7099,	-- Ironbeak Hunter (Owl, 50-51, Felwood)
				14343,	-- Olm the Wise (Owl, 52, Felwood)
				8301,	-- Clack the Reaver (Scorpid, 53, Blasted Lands)
				7444,	-- Shardtooth Bear (Bear, 53-54, Winterspring)
				9695,	-- Deathlash Scorpid (Scorpid, 54-55, Burning Steppes)
				1816,	-- Diseased Grizzly (Bear, 55-56, Western Plaguelands)
			},
		},
		{
			recipeID = 3009,	-- Claw [Rank 8]
			rank = 8,
			lvl = 57,
			maps = { WINTERSPRING },
			crs = {
				7456,	-- Winterspring Screecher (Owl, 57-59, Winterspring)
				7445,	-- Elder Shardtooth (Bear, 57-58, Winterspring)
			},
		},

		{
			recipeID = 1742,	-- Cower [Rank 1]
			rank = 1,
			lvl = 10,
			maps = {
				DARKSHORE,
				DUN_MOROGH,
				DUROTAR,
				MULGORE,
				TELDRASSIL,
				THE_BARRENS,
				TIRISFAL_GLADES,
			},
			crs = {
				1199,	-- Juvenile Snow Leopard (Cat, 5-6, Dun Morogh)
				2042,	-- Nightsaber (Cat, 5-6, Teldrassil)
				1553,	-- Greater Duskbat (Bat, 6-7, Tirisfal Glades)
				3035,	-- Flatland Cougar (Cat, 7-8, Mulgore)
				3121,	-- Durotar Tiger (Cat, 7-8, Durotar)
				2957,	-- Elder Plainstrider (Tallstrider, 8-9, Mulgore)
				3068,	-- Mazzranache (Tallstrider, 9, Mulgore)
				2070,	-- Moonstalker Runt (Cat, 10-11, Darkshore)
				2321,	-- Foreststrider Fledgling (Tallstrider, 11-13, Darkshore)
				3246,	-- Fleeting Plainstrider (Tallstrider, 12-13, The Barrens)
			},
		},
		{
			recipeID = 1753,	-- Cower [Rank 2]
			rank = 2,
			lvl = 15,
			maps = { DARKSHORE, HILLSBRAD_FOOTHILLS, STONETALON_MOUNTAINS, THE_BARRENS },
			crs = {
				3241,	-- Savannah Patriarch (Cat, 15-16, The Barrens)
				3245,	-- Ornery Plainstrider (Tallstrider, 16-17, The Barrens)
				2323,	-- Giant Foreststrider (Tallstrider, 17-19, Darkshore)
				2237,	-- Moonstalker Sire (Cat, 17-18, Darkshore)
				2384,	-- Starving Mountain Lion (Cat, 23-24, Hillsbrad Foothills)
				4067,	-- Twilight Runner (Cat, 23-24, Stonetalon Mountains)
			},
		},
		{
			recipeID = 1754,	-- Cower [Rank 3]
			rank = 3,
			lvl = 25,
			maps = { HILLSBRAD_FOOTHILLS, RAZORFEN_KRAUL, STRANGLETHORN_VALE, THOUSAND_NEEDLES },
			crs = {
				4126,	-- Crag Stalker (Cat, 25-26, Thousand Needles)
				2385,	-- Feral Mountain Lion (Cat, 27-28, Hillsbrad Foothills)
				681,	-- Young Stranglethorn Tiger (Cat, 30-31, Stranglethorn Vale)
				4538,	-- Kraul Bat (Bat, 30-31, Razorfen Kraul)
				683,	-- Young Panther (Cat, 30-31, Stranglethorn Vale)
				4539,	-- Greater Kraul Bat (Bat, 32, Razorfen Kraul)
				736,	-- Panther (Cat, 32-33, Stranglethorn Vale)
			},
		},
		{
			recipeID = 1755,	-- Cower [Rank 4]
			rank = 4,
			lvl = 36,
			maps = { BADLANDS, ULDAMAN },
			crs = {
				2731,	-- Ridge Stalker (Cat, 36-37, Badlands)
				4861,	-- Shrike Bat (Bat, 38-39, Uldaman)
				2732,	-- Ridge Huntress (Cat, 38-39, Badlands)
			},
		},
		{
			recipeID = 1756,	-- Cower [Rank 5]
			rank = 5,
			lvl = 50,
			maps = { EASTERN_PLAGUELANDS, STRANGLETHORN_VALE },
			crs = {
				2522,	-- Jaguero Stalker (Cat, 50, Stranglethorn Vale)
				8600,	-- Plaguebat (Bat, 53-55, Eastern Plaguelands)
				8601,	-- Noxious Plaguebat (Bat, 54-56, Eastern Plaguelands)
			},
		},
		{
			recipeID = 16697,	-- Cower [Rank 6]
			rank = 6,
			lvl = 55,
			maps = { EASTERN_PLAGUELANDS, WINTERSPRING },
			crs = {
				7430,	-- Frostsaber Cub (Cat, 55-56, Winterspring)
				8602,	-- Monstrous Plaguebat (Bat, 56-58, Eastern Plaguelands)
			},
		},

		{
			recipeID = 23099,	-- Dash [Rank 1]
			rank = 1,
			lvl = 32,
			maps = {
				BADLANDS,
				DESOLACE,
				DUSTWALLOW_MARSH,
				SCARLET_MONASTERY,
				STRANGLETHORN_VALE,
				SWAMP_OF_SORROWS,
			},
			crs = {
				976,	-- Kurzen War Tiger (Cat, 32-33, Stranglethorn Vale)
				682,	-- Stranglethorn Tiger (Cat, 32-33, Stranglethorn Vale)
				4304,	-- Scarlet Tracking Hound (Hyena, 33-34, Scarlet Monastery)
				4688,	-- Bonepaw Hyena (Hyena, 33-35, Desolace)
				2727,	-- Crag Coyote (Wolf, 35-36, Badlands)
				4950,	-- Spot (Wolf, 35, Dustwallow Marsh)
				767,	-- Swamp Jaguar (Cat, 36-37, Swamp of Sorrows)
				4662,	-- Magram Bonepaw (Hyena, 37-38, Desolace)
				2850,	-- Broken Tooth (Cat, 37, Badlands)
				2728,	-- Feral Crag Coyote (Wolf, 37-38, Badlands)
				729,	-- Sin'Dall (Cat, 37, Stranglethorn Vale)
				2729,	-- Elder Crag Coyote (Wolf, 39-40, Badlands)
			},
		},
		{
			recipeID = 23109,	-- Dash [Rank 2]
			rank = 2,
			lvl = 40,
			maps = {
				BADLANDS,
				FERALAS,
				STRANGLETHORN_VALE,
				TANARIS,
				THE_HINTERLANDS,
			},
			crs = {
				5286,	-- Longtooth Runner (Wolf, 40-41, Feralas)
				2734,	-- Ridge Stalker Patriarch (Cat, 40-41, Badlands)
				728,	-- Bhag'thera (Cat, 40, Stranglethorn Vale)
				5425,	-- Starving Blisterpaw (Hyena, 41-42, Tanaris)
				2730,	-- Rabid Crag Coyote (Wolf, 42-43, Badlands)
				8211,	-- Old Cliff Jumper (Wolf, 42, The Hinterlands)
				1713,	-- Elder Shadowmaw Panther (Cat, 42-43, Stranglethorn Vale)
				731,	-- King Bangalash (Cat, 43, Stranglethorn Vale)
				5426,	-- Blisterpaw Hyena (Hyena, 44-45, Tanaris)
				5427,	-- Rabid Blisterpaw (Hyena, 47-48, Tanaris)
				2926,	-- Silvermane Stalker (Wolf, 47-48, The Hinterlands)
			},
		},
		{
			recipeID = 23110,	-- Dash [Rank 3]
			rank = 3,
			lvl = 50,
			maps = {
				BLACKROCK_SPIRE,
				BLASTED_LANDS,
				BURNING_STEPPES,
				THE_HINTERLANDS,
				WINTERSPRING,
				ZULGURUB,
			},
			crs = {
				2681,	-- Vilebranch Raiding Wolf (Wolf, 50-51, The Hinterlands)
				8303,	-- Grunter (Boar, 50, Blasted Lands)
				8300,	-- Ravage (Hyena, 51, Blasted Lands)
				9416,	-- Scarshield Worg (Wolf, 53-54, Blackrock Spire)
				7055,	-- Blackrock Worg (Wolf, 54-55, Burning Steppes)
				9696,	-- Bloodaxe Worg (Wolf, 56-57, Blackrock Spire)
				10200,	-- Rak'Shiri (Cat, 57, Winterspring)
				7433,	-- Frostsaber Huntress (Cat, 58-59, Winterspring)
				7432,	-- Frostsaber Stalker (Cat, 59-60, Winterspring)
				11365,	-- Zulian Panther (Cat, 60, Zul'Gurub)
			},
		},

		{
			recipeID = 1264758,	-- Dismember [Rank 1]
			rank = 1,
			lvl = 12,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { LOCH_MODAN, WETLANDS },
			crs = {
				1693,	-- Loch Crocolisk (Crocolisk, 14-15, Loch Modan)
				270693,	-- Daggerfang (Crocolisk, 15, Loch Modan)
				1417,	-- Young Wetlands Crocolisk (Crocolisk, 21-22, Wetlands)
				1400,	-- Wetlands Crocolisk (Crocolisk, 23-24, Wetlands)
			},
		},
		{
			recipeID = 1264927,	-- Dismember [Rank 2]
			rank = 2,
			lvl = 24,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { STRANGLETHORN_VALE, SWAMP_OF_SORROWS },
			crs = {
				1150,	-- River Crocolisk (Crocolisk, 30-31, Stranglethorn Vale)
				1151,	-- Saltwater Crocolisk (Crocolisk, 35-36, Stranglethorn Vale)
				1084,	-- Young Sawtooth Crocolisk (Crocolisk, 35-36, Swamp of Sorrows)
			},
		},
		{
			recipeID = 1264929,	-- Dismember [Rank 3]
			rank = 3,
			lvl = 36,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { DUSTWALLOW_MARSH, RIVERGLADES },
			crs = {
				4342,	-- Drywallow Vicejaw (Crocolisk, 36-37, Dustwallow Marsh)
				259046,	-- Freshwater Crocolisk (Crocolisk, 38-39, Riverglades)
			},
		},
		{
			recipeID = 1264930,	-- Dismember [Rank 4]
			rank = 4,
			lvl = 48,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},
		{
			recipeID = 1264933,	-- Dismember [Rank 5]
			rank = 5,
			lvl = 60,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},

		{
			recipeID = 23145,	-- Dive [Rank 1]
			rank = 1,
			lvl = 30,
			maps = {
				ARATHI_HIGHLANDS,
				BADLANDS,
				DESOLACE,
				RAZORFEN_KRAUL,
				ULDAMAN,
			},
			crs = {
				4538,	-- Kraul Bat (Bat, 30-31, Razorfen Kraul)
				2578,	-- Young Mesa Buzzard (Carrion Bird, 31-32, Arathi Highlands)
				4539,	-- Greater Kraul Bat (Bat, 32, Razorfen Kraul)
				2579,	-- Mesa Buzzard (Carrion Bird, 34-35, Arathi Highlands)
				6013,	-- Wayward Buzzard (Carrion Bird, 35-37, Badlands)
				4693,	-- Dread Flyer (Carrion Bird, 36-37, Desolace)
				4861,	-- Shrike Bat (Bat, 38-39, Uldaman)
			},
		},
		{
			recipeID = 23147,	-- Dive [Rank 2]
			rank = 2,
			lvl = 41,
			maps = { FELWOOD, FERALAS, TANARIS },
			crs = {
				5307,	-- Vale Screecher (Wind Serpent, 41-43, Feralas)
				5428,	-- Roc (Carrion Bird, 42-43, Tanaris)
				5429,	-- Fire Roc (Carrion Bird, 43-45, Tanaris)
				5308,	-- Rogue Vale Screecher (Wind Serpent, 44-46, Feralas)
				8207,	-- Greater Firebird (Carrion Bird, 46, Tanaris)
				5430,	-- Searing Roc (Carrion Bird, 47-49, Tanaris)
				7097,	-- Ironbeak Owl (Owl, 48-49, Felwood)
				5349,	-- Arash-ethis (Wind Serpent, 49, Feralas)
			},
		},
		{
			recipeID = 23148,	-- Dive [Rank 3]
			rank = 3,
			lvl = 50,
			maps = {
				BADLANDS,
				BLACKROCK_DEPTHS,
				BLASTED_LANDS,
				EASTERN_PLAGUELANDS,
				FELWOOD,
				SUNKEN_TEMPLE,
				WESTERN_PLAGUELANDS,
				WINTERSPRING,
			},
			crs = {
				8927,	-- Dark Screecher (Bat, 50-52, Blackrock Depths)
				1809,	-- Carrion Vulture (Carrion Bird, 50-52, Western Plaguelands)
				7099,	-- Ironbeak Hunter (Owl, 50-51, Felwood)
				5708,	-- Spawn of Hakkar (Wind Serpent, 51, The Temple of Atal'Hakkar)
				8299,	-- Spiteflayer (Carrion Bird, 52, Blasted Lands)
				7098,	-- Ironbeak Screecher (Owl, 52-53, Felwood)
				14343,	-- Olm the Wise (Owl, 52, Felwood)
				8600,	-- Plaguebat (Bat, 53-55, Eastern Plaguelands)
				7455,	-- Winterspring Owl (Owl, 54-56, Winterspring)
				2931,	-- Zaricotl (Carrion Bird, 55, Badlands)
			},
		},

		{
			recipeID = 1265899,	-- Dust Cloud [Rank 1]
			rank = 1,
			lvl = 12,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { DARKSHORE, THE_BARRENS },
			crs = {
				3246,	-- Fleeting Plainstrider (Tallstrider, 12-13, The Barrens)
				2322,	-- Foreststrider (Tallstrider, 14-16, Darkshore)
				2172,	-- Strider Clutchmother (Tallstrider, 20, Darkshore)
			},
		},
		{
			recipeID = 1265901,	-- Dust Cloud [Rank 2]
			rank = 2,
			lvl = 24,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { DESOLACE },
			crs = {
				4724,	-- Sandstrider (Tallstrider, 30-31, Desolace)
			},
		},
		{
			recipeID = 1265902,	-- Dust Cloud [Rank 3]
			rank = 3,
			lvl = 36,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { DESOLACE, RIVERGLADES },
			crs = {
				263348,	-- Roving Tallstrider (Tallstrider, 37-38, Riverglades)
				4725,	-- Crazed Sandstrider (Tallstrider, 37-39, Desolace)
			},
		},
		{
			recipeID = 1265903,	-- Dust Cloud [Rank 4]
			rank = 4,
			lvl = 48,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},
		{
			recipeID = 1265904,	-- Dust Cloud [Rank 5]
			rank = 5,
			lvl = 60,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MOONGLADE },
			crs = {
				272392,	-- Giant Moonstrider (Tallstrider, 60, Moonglade)
			},
		},

		{
			recipeID = 23992,	-- Fire Resistance [Rank 1]
			rank = 1,
			lvl = 20,
		},
		{
			recipeID = 24439,	-- Fire Resistance [Rank 2]
			rank = 2,
			lvl = 30,
		},
		{
			recipeID = 24444,	-- Fire Resistance [Rank 3]
			rank = 3,
			lvl = 40,
		},
		{
			recipeID = 24445,	-- Fire Resistance [Rank 4]
			rank = 4,
			lvl = 50,
		},

		{
			recipeID = 24446,	-- Frost Resistance [Rank 1]
			rank = 1,
			lvl = 20,
		},
		{
			recipeID = 24447,	-- Frost Resistance [Rank 2]
			rank = 2,
			lvl = 30,
		},
		{
			recipeID = 24448,	-- Frost Resistance [Rank 3]
			rank = 3,
			lvl = 40,
		},
		{
			recipeID = 24449,	-- Frost Resistance [Rank 4]
			rank = 4,
			lvl = 50,
		},

		{
			recipeID = 24604,	-- Furious Howl [Rank 1]
			rank = 1,
			lvl = 10,
			maps = { ASHENVALE, MULGORE, SILVERPINE_FOREST, WESTFALL },
			crs = {
				2960,	-- Prairie Wolf Alpha (Wolf, 9-10, Mulgore)
				1765,	-- Worg (Wolf, 10-11, Silverpine Forest)
				833,	-- Coyote Packleader (Wolf, 11-12, Westfall)
				10644,	-- Mist Howler (Wolf, 22, Ashenvale)
			},
		},
		{
			recipeID = 24605,	-- Furious Howl [Rank 2]
			rank = 2,
			lvl = 25,
			maps = {
				ASHENVALE,
				BADLANDS,
				DUSKWOOD,
				FERALAS,
				THE_HINTERLANDS,
			},
			crs = {
				1258,	-- Black Ravager Mastiff (Wolf, 25-26, Duskwood)
				3825,	-- Ghostpaw Alpha (Wolf, 27-28, Ashenvale)
				2729,	-- Elder Crag Coyote (Wolf, 39-40, Badlands)
				5287,	-- Longtooth Howler (Wolf, 43-44, Feralas)
				2925,	-- Silvermane Howler (Wolf, 45-46, The Hinterlands)
			},
		},
		{
			recipeID = 24603,	-- Furious Howl [Rank 3]
			rank = 3,
			lvl = 40,
			maps = { FELWOOD, FERALAS, THE_HINTERLANDS },
			crs = {
				5286,	-- Longtooth Runner (Wolf, 40-41, Feralas)
				5356,	-- Snarler (Wolf, 42, Feralas)
				2924,	-- Silvermane Wolf (Wolf, 43-44, The Hinterlands)
				8959,	-- Felpaw Wolf (Wolf, 47-48, Felwood)
				14339,	-- Death Howl (Wolf, 49, Felwood)
			},
		},
		{
			recipeID = 24597,	-- Furious Howl [Rank 4]
			rank = 4,
			lvl = 56,
			maps = { BLACKROCK_SPIRE, MOUNT_HYJAL },
			crs = {
				9696,	-- Bloodaxe Worg (Wolf, 56-57, Blackrock Spire)
				249225,	-- Ghostfang Alpha (Wolf, 56-57, Mount Hyjal)
			},
		},

		{
			recipeID = 4187,	-- Great Stamina [Rank 1]
			rank = 1,
			lvl = 10,
		},
		{
			recipeID = 4188,	-- Great Stamina [Rank 2]
			rank = 2,
			lvl = 12,
		},
		{
			recipeID = 4189,	-- Great Stamina [Rank 3]
			rank = 3,
			lvl = 18,
		},
		{
			recipeID = 4190,	-- Great Stamina [Rank 4]
			rank = 4,
			lvl = 24,
		},
		{
			recipeID = 4191,	-- Great Stamina [Rank 5]
			rank = 5,
			lvl = 30,
		},
		{
			recipeID = 4192,	-- Great Stamina [Rank 6]
			rank = 6,
			lvl = 36,
		},
		{
			recipeID = 4193,	-- Great Stamina [Rank 7]
			rank = 7,
			lvl = 42,
		},
		{
			recipeID = 4194,	-- Great Stamina [Rank 8]
			rank = 8,
			lvl = 48,
		},
		{
			recipeID = 5041,	-- Great Stamina [Rank 9]
			rank = 9,
			lvl = 54,
		},
		{
			recipeID = 5042,	-- Great Stamina [Rank 10]
			rank = 10,
			lvl = 60,
		},

		{
			recipeID = 2649,	-- Growl [Rank 1]
			rank = 1,
			lvl = 10,
		},
		{
			recipeID = 14916,	-- Growl [Rank 2]
			rank = 2,
			lvl = 10,
		},
		{
			recipeID = 14917,	-- Growl [Rank 3]
			rank = 3,
			lvl = 20,
		},
		{
			recipeID = 14918,	-- Growl [Rank 4]
			rank = 4,
			lvl = 30,
		},
		{
			recipeID = 14919,	-- Growl [Rank 5]
			rank = 5,
			lvl = 40,
		},
		{
			recipeID = 14920,	-- Growl [Rank 6]
			rank = 6,
			lvl = 50,
		},
		{
			recipeID = 14921,	-- Growl [Rank 7]
			rank = 7,
			lvl = 60,
		},

		{
			recipeID = 24844,	-- Lightning Breath [Rank 1]
			timeline = { CREATED_1_0_1, ADDED_2_0_1 },	-- No known training sources. :(
			rank = 1,
			lvl = 10,
		},
		{
			recipeID = 25008,	-- Lightning Breath [Rank 2]
			rank = 2,
			lvl = 15,
			maps = { THE_BARRENS, WAILING_CAVERNS },
			crs = {
				3630,	-- Deviate Coiler (Wind Serpent, 15-16, The Wailing Caverns)
				3631,	-- Deviate Stinglash (Wind Serpent, 16-17, The Wailing Caverns)
				3247,	-- Thunderhawk Hatchling (Wind Serpent, 18-20, The Barrens)
				3424,	-- Thunderhawk Cloudscraper (Wind Serpent, 20-22, The Barrens)
				5056,	-- Deviate Dreadfang (Wind Serpent, 20-21, The Wailing Caverns)
				5756,	-- Deviate Venomwing (Wind Serpent, 20-21, The Wailing Caverns)
				3249,	-- Greater Thunderhawk (Wind Serpent, 23-24, The Barrens)
			},
		},
		{
			recipeID = 25009,	-- Lightning Breath [Rank 3]
			rank = 3,
			lvl = 25,
			maps = { THE_BARRENS, THOUSAND_NEEDLES },
			crs = {
				4117,	-- Cloud Serpent (Wind Serpent, 25-26, Thousand Needles)
				3472,	-- Washte Pawne (Wind Serpent, 25, The Barrens)
				4118,	-- Venomous Cloud Serpent (Wind Serpent, 26-28, Thousand Needles)
				4119,	-- Elder Cloud Serpent (Wind Serpent, 27-29, Thousand Needles)
			},
		},
		{
			recipeID = 25010,	-- Lightning Breath [Rank 4]
			rank = 4,
			lvl = 41,
			maps = { FERALAS },
			crs = {
				5307,	-- Vale Screecher (Wind Serpent, 41-43, Feralas)
				5308,	-- Rogue Vale Screecher (Wind Serpent, 44-46, Feralas)
			},
		},
		{
			recipeID = 25011,	-- Lightning Breath [Rank 5]
			rank = 5,
			lvl = 49,
			maps = { FERALAS, SUNKEN_TEMPLE },
			crs = {
				8336,	-- Hakkari Sapper (Wind Serpent, 49-50, The Temple of Atal'Hakkar)
				5291,	-- Hakkari Frostwing (Wind Serpent, 49-50, The Temple of Atal'Hakkar)
				5349,	-- Arash-ethis (Wind Serpent, 49, Feralas)
				5708,	-- Spawn of Hakkar (Wind Serpent, 51, The Temple of Atal'Hakkar)
			},
		},
		{
			recipeID = 25012,	-- Lightning Breath [Rank 6]
			rank = 6,
			lvl = 60,
			maps = { ZULGURUB },
			crs = {
				11357,	-- Son of Hakkar (Wind Serpent, 60, Zul'Gurub)
			},
		},

		{
			recipeID = 1265054,	-- Mine! [Rank 1]
			rank = 1,
			lvl = 10,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { DARKSHORE, TELDRASSIL },
			crs = {
				276101,	-- Nightscreech (Owl, 10, Teldrassil)
				270298,	-- Child of Jai'vhanel (Owl, 10-12, Darkshore)
				270196,	-- Jai'vhanel (Owl, 12, Darkshore)
			},
		},
		{
			recipeID = 1265055,	-- Mine! [Rank 2]
			rank = 2,
			lvl = 20,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},
		{
			recipeID = 1265056,	-- Mine! [Rank 3]
			rank = 3,
			lvl = 30,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { ALTERAC_MOUNTAINS },
			crs = {
				272389,	-- Marsh Owl (Owl, 34-36, Alterac Mountains)
			},
		},
		{
			recipeID = 1265057,	-- Mine! [Rank 4]
			rank = 4,
			lvl = 40,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { FELWOOD, WINTERSPRING },
			crs = {
				7097,	-- Ironbeak Owl (Owl, 48-49, Felwood)
				7455,	-- Winterspring Owl (Owl, 54-56, Winterspring)
			},
		},
		{
			recipeID = 1265058,	-- Mine! [Rank 5]
			rank = 5,
			lvl = 50,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { WINTERSPRING },
			crs = {
				7456,	-- Winterspring Screecher (Owl, 57-60, Winterspring)
			},
		},

		{
			recipeID = 24545,	-- Natural Armor [Rank 1]
			rank = 1,
			lvl = 10,
		},
		{
			recipeID = 24549,	-- Natural Armor [Rank 2]
			rank = 2,
			lvl = 12,
		},
		{
			recipeID = 24550,	-- Natural Armor [Rank 3]
			rank = 3,
			lvl = 18,
		},
		{
			recipeID = 24551,	-- Natural Armor [Rank 4]
			rank = 4,
			lvl = 24,
		},
		{
			recipeID = 24552,	-- Natural Armor [Rank 5]
			rank = 5,
			lvl = 30,
		},
		{
			recipeID = 24553,	-- Natural Armor [Rank 6]
			rank = 6,
			lvl = 36,
		},
		{
			recipeID = 24554,	-- Natural Armor [Rank 7]
			rank = 7,
			lvl = 42,
		},
		{
			recipeID = 24555,	-- Natural Armor [Rank 8]
			rank = 8,
			lvl = 48,
		},
		{
			recipeID = 24629,	-- Natural Armor [Rank 9]
			rank = 9,
			lvl = 54,
		},
		{
			recipeID = 24630,	-- Natural Armor [Rank 10]
			-- No known sources?
			rank = 10,
			lvl = 60,
		},

		{
			recipeID = 24492,	-- Nature Resistance [Rank 1]
			rank = 1,
			lvl = 20,
		},
		{
			recipeID = 24502,	-- Nature Resistance [Rank 2]
			rank = 2,
			lvl = 30,
		},
		{
			recipeID = 24503,	-- Nature Resistance [Rank 3]
			rank = 3,
			lvl = 40,
		},
		{
			recipeID = 24504,	-- Nature Resistance [Rank 4]
			rank = 4,
			lvl = 50,
		},

		{
			recipeID = 1264735,	-- Pinch [Rank 1]
			rank = 1,
			lvl = 12,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { DARKSHORE, WESTFALL },
			crs = {
				2232,	-- Tide Crawler (Crab, 12-14, Darkshore)
				830,		-- Sand Crawler (Crab, 13-14, Westfall)
				2235,	-- Reef Crawler (Crab, 15-17, Darkshore)
				1216,	-- Shore Crawler (Crab, 17-18, Westfall)
				2236,	-- Raging Reef Crawler (Crab, 20-21, Darkshore)
			},
		},
		{
			recipeID = 1264736,	-- Pinch [Rank 2]
			rank = 2,
			lvl = 24,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { DESOLACE },
			crs = {
				12347,	-- Enraged Reef Crawler (Crab, 30-32, Desolace)
			},
		},
		{
			recipeID = 1264739,	-- Pinch [Rank 3]
			rank = 3,
			lvl = 36,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { RIVERGLADES, SWAMP_OF_SORROWS },
			crs = {
				255901,	-- Sand Crawler (Crab, 36-37, Riverglades)
				922,		-- Silt Crawler (Crab, 40-41, Swamp of Sorrows)
			},
		},
		{
			recipeID = 1264741,	-- Pinch [Rank 4]
			rank = 4,
			lvl = 48,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { RIVERGLADES },
			crs = {
				256807,	-- Shore Crawler (Crab, 39-40, Riverglades)
			},
		},
		{
			recipeID = 1264742,	-- Pinch [Rank 5]
			rank = 5,
			lvl = 60,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},

		{
			recipeID = 24450,	-- Prowl [Rank 1]
			rank = 1,
			lvl = 32,
			maps = { ALTERAC_MOUNTAINS, BADLANDS, STRANGLETHORN_VALE, SWAMP_OF_SORROWS },
			crs = {
				2406,	-- Mountain Lion (Cat, 32-33, Alterac Mountains)
				2731,	-- Ridge Stalker (Cat, 36-37, Badlands)
				684,	-- Shadowmaw Panther (Cat, 37-38, Stranglethorn Vale)
				768,	-- Shadow Panther (Cat, 39-40, Swamp of Sorrows)
			},
		},
		{
			recipeID = 24452,	-- Prowl [Rank 2]
			rank = 2,
			lvl = 40,
			maps = { BADLANDS, STRANGLETHORN_VALE },
			crs = {
				2734,	-- Ridge Stalker Patriarch (Cat, 40-41, Badlands)
				1713,	-- Elder Shadowmaw Panther (Cat, 42-43, Stranglethorn Vale)
			},
		},
		{
			recipeID = 24453,	-- Prowl [Rank 3]
			rank = 3,
			lvl = 50,
			maps = { STRANGLETHORN_VALE, WINTERSPRING },
			crs = {
				2522,	-- Jaguero Stalker (Cat, 50, Stranglethorn Vale)
				7432,	-- Frostsaber Stalker (Cat, 59-60, Winterspring)
			},
		},

		{
			recipeID = 1265065,	-- Savage Rend [Rank 1]
			rank = 1,
			lvl = 12,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { THE_BARRENS },
			crs = {
				3255,	-- Sunscale Screecher (Raptor, 13-15, The Barrens)
			},
		},
		{
			recipeID = 1265066,	-- Savage Rend [Rank 2]
			rank = 2,
			lvl = 24,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { STRANGLETHORN_VALE, WETLANDS },
			crs = {
				1015,	-- Highland Raptor (Raptor, 23-24, Wetlands)
				1016,	-- Highland Lashtail (Raptor, 24-25, Wetlands)
				1021,	-- Mottled Screecher (Raptor, 24-25, Wetlands)
				1017,	-- Highland Scytheclaw (Raptor, 25-26, Wetlands)
				1022,	-- Mottled Scytheclaw (Raptor, 25-26, Wetlands)
				1023,	-- Mottled Razormaw (Raptor, 26-27, Wetlands)
				1018,	-- Highland Razormaw (Raptor, 27-28, Wetlands)
				1019,	-- Elder Razormaw (Raptor, 29, Wetlands)
				855,		-- Young Stranglethorn Raptor (Raptor, 30-31, Stranglethorn Vale)
				685,		-- Stranglethorn Raptor (Raptor, 33-34, Stranglethorn Vale)
				856,		-- Young Lashtail Raptor (Raptor, 33-34, Stranglethorn Vale)
			},
		},
		{
			recipeID = 1265067,	-- Savage Rend [Rank 3]
			rank = 3,
			lvl = 36,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { ARATHI_HIGHLANDS, DUSTWALLOW_MARSH, STRANGLETHORN_VALE },
			crs = {
				2561,	-- Highland Fleshstalker (Raptor, 36-37, Arathi Highlands)
				4355,	-- Bloodfen Scytheclaw (Raptor, 37-38, Dustwallow Marsh)
				687,		-- Jungle Stalker (Raptor, 40-41, Stranglethorn Vale)
			},
		},
		{
			recipeID = 1265068,	-- Savage Rend [Rank 4]
			rank = 4,
			lvl = 48,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},
		{
			recipeID = 1265069,	-- Savage Rend [Rank 5]
			rank = 5,
			lvl = 60,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { UNGORO_CRATER },
			crs = {
				6508,	-- Venomhide Ravasaur (Raptor, 50-51, Un'Goro Crater)
			},
		},

		{
			recipeID = 24640,	-- Scorpid Poison [Rank 1]
			rank = 1,
			lvl = 10,
			maps = { DUROTAR, THE_BARRENS },
			crs = {
				3127,	-- Venomtail Scorpid (Scorpid, 9-10, Durotar)
				3226,	-- Corrupted Scorpid (Scorpid, 10-11, Durotar)
				5823,	-- Death Flayer (Scorpid, 11, Durotar)
				3250,	-- Silithid Creeper (Scorpid, 20-21, The Barrens)
				3252,	-- Silithid Swarmer (Scorpid, 21-22, The Barrens)
			},
		},
		{
			recipeID = 24583,	-- Scorpid Poison [Rank 2]
			rank = 2,
			lvl = 30,
			maps = { DESOLACE, THOUSAND_NEEDLES, ULDAMAN },
			crs = {
				4696,	-- Scorpashi Snapper (Scorpid, 30-31, Desolace)
				4140,	-- Scorpid Reaver (Scorpid, 31-32, Thousand Needles)
				4139,	-- Scorpid Terror (Scorpid, 33-34, Thousand Needles)
				7078,	-- Cleft Scorpid (Scorpid, 35-36, Uldaman)
				5937,	-- Vile Sting (Scorpid, 35, Thousand Needles)
				4699,	-- Scorpashi Venomlash (Scorpid, 38-39, Desolace)
			},
		},
		{
			recipeID = 24586,	-- Scorpid Poison [Rank 3]
			rank = 3,
			lvl = 40,
			maps = {
				BLACKROCK_DEPTHS,
				BURNING_STEPPES,
				SILITHUS,
				TANARIS,
				ULDAMAN,
			},
			crs = {
				5422,	-- Scorpid Hunter (Scorpid, 40-41, Tanaris)
				7405,	-- Deadly Cleft Scorpid (Scorpid, 42-43, Uldaman)
				5423,	-- Scorpid Tail Lasher (Scorpid, 43-44, Tanaris)
				7803,	-- Scorpid Duneburrower (Scorpid, 46-47, Tanaris)
				5424,	-- Scorpid Dunestalker (Scorpid, 46-47, Tanaris)
				8926,	-- Deep Stinger (Scorpid, 50-52, Blackrock Depths)
				9691,	-- Venomtip Scorpid (Scorpid, 52-53, Burning Steppes)
				9695,	-- Deathlash Scorpid (Scorpid, 54-55, Burning Steppes)
				11735,	-- Stonelash Scorpid (Scorpid, 54-55, Silithus)
			},
		},
		{
			recipeID = 24587,	-- Scorpid Poison [Rank 4]
			rank = 4,
			lvl = 56,
			maps = { BURNING_STEPPES, SILITHUS },
			crs = {
				14476,	-- Krellack (Scorpid, 56, Silithus)
				11736,	-- Stonelash Pincer (Scorpid, 56-57, Silithus)
				9698,	-- Firetail Scorpid (Scorpid, 56-57, Burning Steppes)
				11737,	-- Stonelash Flayer (Scorpid, 58-59, Silithus)
			},
		},

		{
			recipeID = 24423,	-- Screech [Rank 1]
			rank = 1,
			lvl = 16,
			maps = { WESTFALL },
			crs = {
				154,	-- Greater Fleshripper (Carrion Bird, 16-17, Westfall)
			},
		},
		{
			recipeID = 24577,	-- Screech [Rank 2]
			rank = 2,
			lvl = 32,
			maps = { DESOLACE, THOUSAND_NEEDLES, ULDAMAN },
			crs = {
				4158,	-- Salt Flats Vulture (Carrion Bird, 32-34, Thousand Needles)
				4861,	-- Shrike Bat (Bat, 38-39, Uldaman)
				4694,	-- Dread Ripper (Carrion Bird, 39-40, Desolace)
			},
		},
		{
			recipeID = 24578,	-- Screech [Rank 3]
			rank = 3,
			lvl = 48,
			maps = { BLACKROCK_DEPTHS, FELWOOD, WESTERN_PLAGUELANDS },
			crs = {
				7097,	-- Ironbeak Owl (Owl, 48-49, Felwood)
				1809,	-- Carrion Vulture (Carrion Bird, 50-52, Western Plaguelands)
				8927,	-- Dark Screecher (Bat, 50-52, Blackrock Depths)
			},
		},
		{
			recipeID = 24579,	-- Screech [Rank 4]
			rank = 4,
			lvl = 56,
			maps = { EASTERN_PLAGUELANDS, WINTERSPRING },
			crs = {
				8602,	-- Monstrous Plaguebat (Bat, 56-58, Eastern Plaguelands)
			},
		},

		{
			recipeID = 24488,	-- Shadow Resistance [Rank 1]
			rank = 1,
			lvl = 20,
		},
		{
			recipeID = 24505,	-- Shadow Resistance [Rank 2]
			rank = 2,
			lvl = 30,
		},
		{
			recipeID = 24506,	-- Shadow Resistance [Rank 3]
			rank = 3,
			lvl = 40,
		},
		{
			recipeID = 24507,	-- Shadow Resistance [Rank 4]
			rank = 4,
			lvl = 50,
		},

		{
			recipeID = 26064,	-- Shell Shield [Rank 1]
			rank = 1,
			lvl = 20,
			maps = { BLACKFATHOM_DEEPS, HILLSBRAD_FOOTHILLS, WAILING_CAVERNS },
			crs = {
				3653,	-- Kresh (Turtle, 20, The Wailing Caverns)
				4824,	-- Aku'mai Fisher (Turtle, 23-24, Blackfathom Deeps)
				4887,	-- Ghamoo-ra (Turtle, 25, Blackfathom Deeps)
				4825,	-- Aku'mai Snapjaw (Turtle, 26-27, Blackfathom Deeps)
				2408,	-- Snapjaw (Turtle, 30-31, Hillsbrad Foothills)
			},
		},

		{
			recipeID = 1264478,	-- Sonic Blast [Rank 1]
			rank = 1,
			lvl = 12,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { SILVERPINE_FOREST, TIRISFAL_GLADES, UNDERCITY },
			crs = {
				10357,	-- Ressan the Needler (Bat, 11-12, Tirisfal Glades)
				277882,	-- Foothills Duskbat (Bat, 12-13, Silverpine Forest / Undercity / Tirisfal Glades)
			},
		},
		{
			recipeID = 1264479,	-- Sonic Blast [Rank 2]
			rank = 2,
			lvl = 24,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { HILLSBRAD_FOOTHILLS },
			crs = {
				277881,	-- Bloodwing Bat (Bat, 24-26, Hillsbrad Foothills)
			},
		},
		{
			recipeID = 1264480,	-- Sonic Blast [Rank 3]
			rank = 3,
			lvl = 36,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},
		{
			recipeID = 1264481,	-- Sonic Blast [Rank 4]
			rank = 4,
			lvl = 48,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { EASTERN_PLAGUELANDS, SHENDRALAS },
			crs = {
				255174,	-- Blind Screecher (Bat, 41-42, Shen'dralas)
				8600,	-- Plaguebat (Bat, 53-55, Eastern Plaguelands)
			},
		},
		{
			recipeID = 1264482,	-- Sonic Blast [Rank 5]
			rank = 5,
			lvl = 60,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},

		{
			recipeID = 1264494,	-- Swipe [Rank 1]
			rank = 1,
			lvl = 12,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { LOCH_MODAN, SILVERPINE_FOREST, ZEPHRAS_ISLE },
			crs = {
				1797,	-- Giant Grizzled Bear (Bear, 12-13, Silverpine Forest)
				259388,	-- Mystmane (Bear, 13, Zephras Isle)
				1188,	-- Grizzled Black Bear (Bear, 13-14, Loch Modan)
				12432,	-- Old Vicejaw (Bear, 14, Silverpine Forest)
			},
		},
		{
			recipeID = 1264497,	-- Swipe [Rank 2]
			rank = 2,
			lvl = 24,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { ALTERAC_MOUNTAINS, ARATHI_HIGHLANDS, HILLSBRAD_FOOTHILLS, WETLANDS },
			crs = {
				2356,	-- Elder Gray Bear (Bear, 25-26, Hillsbrad Foothills / Alterac Mountains / Arathi Highlands)
				271334,	-- Maddened Rotclaw (Bear, 25-26, Wetlands)
				14280,	-- Big Samras (Bear, 27, Hillsbrad Foothills)
			},
		},
		{
			recipeID = 1264498,	-- Swipe [Rank 3]
			rank = 3,
			lvl = 36,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { FERALAS },
			crs = {
				5268,	-- Ironfur Bear (Bear, 41-42, Feralas)
			},
		},
		{
			recipeID = 1264501,	-- Swipe [Rank 4]
			rank = 4,
			lvl = 48,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { FELWOOD },
			crs = {
				8958,	-- Angerclaw Mauler (Bear, 49-50, Felwood)
			},
		},
		{
			recipeID = 1264502,	-- Swipe [Rank 5]
			rank = 5,
			lvl = 60,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { MOUNT_HYJAL, WINTERSPRING },
			crs = {
				10806,	-- Ursius (Bear, 56, Winterspring)
				7446,	-- Rabid Shardtooth (Bear, 59, Winterspring)
				251199,	-- Head Scratcher (Bear, 60, Mount Hyjal)
			},
		},

		{
			recipeID = 1265038,	-- Tendon Rip [Rank 1]
			rank = 1,
			lvl = 12,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { THE_BARRENS },
			crs = {
				4127,	-- Hecklefang Hyena (Hyena, 15-16, The Barrens)
			},
		},
		{
			recipeID = 1265039,	-- Tendon Rip [Rank 2]
			rank = 2,
			lvl = 24,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { DESOLACE, FERALAS, THOUSAND_NEEDLES },
			crs = {
				4250,	-- Galak Packhound (Hyena, 24, Thousand Needles)
				4248,	-- Pesterhide Hyena (Hyena, 26-27, Thousand Needles)
				4249,	-- Pesterhide Snarler (Hyena, 28-29, Thousand Needles / Feralas)
				14228,	-- Giggler (Hyena, 34, Desolace)
			},
		},
		{
			recipeID = 1265040,	-- Tendon Rip [Rank 3]
			rank = 3,
			lvl = 36,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { TANARIS },
			crs = {
				5426,	-- Blisterpaw Hyena (Hyena, 44-45, Tanaris)
			},
		},
		{
			recipeID = 1265041,	-- Tendon Rip [Rank 4]
			rank = 4,
			lvl = 48,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},
		{
			recipeID = 1265042,	-- Tendon Rip [Rank 5]
			rank = 5,
			lvl = 60,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},

		{
			recipeID = 26090,	-- Thunderstomp [Rank 1]
			rank = 1,
			lvl = 32,
			maps = { STRANGLETHORN_VALE },
			crs = {
				1108,	-- Mistvale Gorilla (Gorilla, 32-33, Stranglethorn Vale)
				1114,	-- Jungle Thunderer (Gorilla, 37-38, Stranglethorn Vale)
			},
		},
		{
			recipeID = 26187,	-- Thunderstomp [Rank 2]
			rank = 2,
			lvl = 40,
			maps = { FERALAS, STRANGLETHORN_VALE },
			crs = {
				1557,	-- Elder Mistvale Gorilla (Gorilla, 40-41, Stranglethorn Vale)
				5262,	-- Groddoc Thunderer (Gorilla, 49-50, Feralas)
			},
		},
		{
			recipeID = 26188,	-- Thunderstomp [Rank 3]
			rank = 3,
			lvl = 52,
			maps = { UNGORO_CRATER },
			crs = {
				6516,	-- Un'Goro Thunderer (Gorilla, 52-53, Un'Goro Crater)
				9622,	-- U'cha (Gorilla, 55, Un'Goro Crater)
			},
		},

		{
			recipeID = 1310612,	-- Trickster's Dance [Rank 1]
			rank = 1,
			lvl = 20,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { DUSKWOOD, MOUNT_HYJAL },
			crs = {
				277645,	-- Gray Fox (Fox, 22-23, Duskwood)
				249474,	-- Rustleaf Fox (Fox, 56-57, Mount Hyjal)
			},
		},

		{
			recipeID = 1265843,	-- Web [Rank 1]
			rank = 1,
			lvl = 12,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				ASHENVALE,
				DUSKWOOD,
				ELWYNN_FOREST,
				LOCH_MODAN,
				SILVERPINE_FOREST,
				STONETALON_MOUNTAINS,
				WESTFALL,
				WETLANDS,
			},
			crs = {
				1780,	-- Moss Stalker (Spider, 12-13, Silverpine Forest)
				1184,	-- Cliff Lurker (Spider, 13-14, Loch Modan)
				4007,	-- Deepmoss Venomspitter (Spider, 17-18, Stonetalon Mountains)
				539,		-- Pygmy Venom Web Spider (Spider, 18-19, Duskwood / Elwynn Forest / Westfall)
				217,		-- Venom Web Spider (Spider, 19-20, Duskwood / Elwynn Forest / Westfall)
				3819,	-- Wildthorn Stalker (Spider, 20-21, Ashenvale)
				1111,	-- Leech Stalker (Spider, 21-22, Wetlands)
			},
		},
		{
			recipeID = 1265878,	-- Web [Rank 2]
			rank = 2,
			lvl = 24,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = {
				ALTERAC_MOUNTAINS,
				ASHENVALE,
				DUSKWOOD,
				HILLSBRAD_FOOTHILLS,
				SILVERPINE_FOREST,
			},
			crs = {
				930,		-- Black Widow Hatchling (Spider, 20-25, Duskwood)
				2349,	-- Giant Moss Creeper (Spider, 24-25, Hillsbrad Foothills / Alterac Mountains / Silverpine Forest)
				3820,	-- Wildthorn Venomspitter (Spider, 24-25, Ashenvale)
				949,		-- Carrion Recluse (Spider, 25-26, Duskwood)
			},
		},
		{
			recipeID = 1265880,	-- Web [Rank 3]
			rank = 3,
			lvl = 36,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { BLASTED_LANDS, DUSTWALLOW_MARSH, SWAMP_OF_SORROWS },
			crs = {
				858,		-- Sorrow Spinner (Spider, 36-37, Swamp of Sorrows / Blasted Lands)
				4414,	-- Darkfang Venomspitter (Spider, 37-38, Dustwallow Marsh)
			},
		},
		{
			recipeID = 1265881,	-- Web [Rank 4]
			rank = 4,
			lvl = 48,
			timeline = { TIMELINE.ADDED_1_60_1 },
			maps = { SEARING_GORGE, SILITHUS, TIRISFAL_GLADES, WESTERN_PLAGUELANDS },
			crs = {
				5858,	-- Searing Lava Spider (Spider, 47-49, Searing Gorge)
				1822,	-- Venom Mist Lurker (Spider, 50-51, Western Plaguelands / Tirisfal Glades)
				1821,	-- Carrion Lurker (Spider, 52-53, Western Plaguelands)
				11738,	-- Sand Skitterer (Spider, 55-56, Silithus)
			},
		},
		{
			recipeID = 1265883,	-- Web [Rank 5]
			rank = 5,
			lvl = 60,
			timeline = { TIMELINE.CREATED_1_60_1 },	-- TODO: no beast teaches this rank on Wowhead yet
		},
	}),
})})});
