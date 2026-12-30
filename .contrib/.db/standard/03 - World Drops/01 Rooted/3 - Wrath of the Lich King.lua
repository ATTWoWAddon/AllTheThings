-----------------------------------------------------
--       W O R L D   D R O P S   M O D U L E       --
-----------------------------------------------------

-- Descriptions used by this file.
local DROPS_FROM_ANY_OF_THE_NORTHREND_RARES_CONTAINS_DESCRIPTION = createLocalizationString({
	readable = "Drops from any of the Northrend Rares. Contains some gold, Frostweave Cloth and crystal...",
	constant = "DROPS_FROM_ANY_OF_THE_NORTHREND_RARES_CONTAINS_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from any of the Northrend Rares. Contains some gold, Frostweave Cloth and crystallized motes.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由诺森德的任意稀有生物掉落。内含一些金币、霜纹布和结晶微粒。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_MECHS_IN_NORTHREND_FOR_LEVEL_CHARACTERS_DESCRIPTION = createLocalizationString({
	readable = "Drops from mechs in Northrend for level 10-12 characters. Can also drop from Mimiron in...",
	constant = "DROPS_FROM_MECHS_IN_NORTHREND_FOR_LEVEL_CHARACTERS_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from mechs in Northrend for level 10-12 characters. Can also drop from Mimiron in Ulduar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由诺森德适合等级 10-12 角色的机械生物掉落。也可由奥杜尔的米米尔隆掉落。",
		-- TODO: tw = "",
	},
});
local FROSTWEAVE_CLOTH_IS_A_VERY_COMMON_DROP_FROM_DESCRIPTION = createLocalizationString({
	readable = "Frostweave Cloth is a very common drop from WotLK humanoid and undead creatures.",
	constant = "FROSTWEAVE_CLOTH_IS_A_VERY_COMMON_DROP_FROM_DESCRIPTION",
	export = true,
	text = {
		en = "Frostweave Cloth is a very common drop from WotLK humanoid and undead creatures.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "霜纹布是巫妖王之怒类人生物和亡灵生物非常常见的掉落物。",
		-- TODO: tw = "",
	},
});
local MOST_OF_THE_GIVEN_MAPS_COORDINATES_AND_SOURCES_DESCRIPTION = createLocalizationString({
	readable = "Most of the given maps, coordinates and sources applies for how to obtain this element'...",
	constant = "MOST_OF_THE_GIVEN_MAPS_COORDINATES_AND_SOURCES_DESCRIPTION",
	export = true,
	text = {
		en = "Most of the given maps, coordinates and sources applies for how to obtain this element's crystallised form.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "所列地图、坐标和来源大部分适用于说明如何获取该元素的结晶形态。",
		-- TODO: tw = "",
	},
});
local IS_A_RARE_DROP_FROM_WATER_CREATURES_LIKE_DESCRIPTION = createLocalizationString({
	readable = "Is a rare drop from water creatures like murlocs and whales, and have a high chance of...",
	constant = "IS_A_RARE_DROP_FROM_WATER_CREATURES_LIKE_DESCRIPTION",
	export = true,
	text = {
		en = "Is a rare drop from water creatures like murlocs and whales, and have a high chance of containing pearls. Coordinates in Scholazar Basin can be disregarded for players aligned with The Oracles.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "鱼人和鲸鱼等水生生物的稀有掉落物，有很高几率内含珍珠。与神谕者阵营交好的玩家可以忽略索拉查盆地的坐标。",
		-- TODO: tw = "",
	},
});
local IS_A_COMMON_DROP_FROM_WATER_CREATURES_LIKE_DESCRIPTION = createLocalizationString({
	readable = "Is a common drop from water creatures like murlocs and whales. Coordinates in Scholazar...",
	constant = "IS_A_COMMON_DROP_FROM_WATER_CREATURES_LIKE_DESCRIPTION",
	export = true,
	text = {
		en = "Is a common drop from water creatures like murlocs and whales. Coordinates in Scholazar Basin can be disregarded for players aligned with The Oracles.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "鱼人和鲸鱼等水生生物的常见掉落物，有很高几率内含珍珠。与神谕者阵营交好的玩家可以忽略索拉查盆地的坐标。",
		-- TODO: tw = "",
	},
});
local CAN_DROP_FROM_ANY_NORTHREND_BEASTS_DESCRIPTION = createLocalizationString({
	readable = "Can drop from any Northrend beasts.",
	constant = "CAN_DROP_FROM_ANY_NORTHREND_BEASTS_DESCRIPTION",
	export = true,
	text = {
		en = "Can drop from any Northrend beasts.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "诺森德的任意野兽都可能掉落。",
		-- TODO: tw = "",
	},
});
local HAS_A_CHANCE_TO_DROP_FROM_THE_LAST_DESCRIPTION = createLocalizationString({
	readable = "Has a chance to drop from the last boss of any Heroic WotLK dungeon.",
	constant = "HAS_A_CHANCE_TO_DROP_FROM_THE_LAST_DESCRIPTION",
	export = true,
	text = {
		en = "Has a chance to drop from the last boss of any Heroic WotLK dungeon.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "有几率由英雄难度巫妖王之怒地下城的最终首领掉落。",
		-- TODO: tw = "",
	},
});

root(ROOTS.WorldDrops, applyclassicphase(WRATH_PHASE_ONE, expansion(EXPANSION.WRATH, {
	filter(CLOAKS, {
		i(36411),	-- Brawler's Cape
		i(36410),	-- Caribou Skin Cloak
		i(37797),	-- Cloak of the Agile Mind
		i(36409),	-- Crushed Velvet Cloak
		i(36405),	-- Double Cape
		i(36413),	-- Dyed Taffeta Cape
		i(37796),	-- Earthbound Cape
		i(36412),	-- Fleece Cloak
		i(36407),	-- Lace-Trimmed Cloak
		i(36414),	-- Mammoth Fur Cloak
		i(36416),	-- Regal Cloak
		i(36408),	-- Reversible Wool Cape
		i(36403),	-- Riding Cloak
		i(36404),	-- Suede Cloak
		i(36406),	-- Wayfarer's Cloak
		i(36415),	-- Vintage Satin Cloak
		i(37756),	-- Zoe's Comforting Cape
	}),
	filter(CLOTH, {
		i(36019),	-- Aerie Belt
		i(36020),	-- Aerie Boots
		i(36026),	-- Aerie Bracers
		i(36022),	-- Aerie Gloves
		i(36021),	-- Aerie Robe
		i(36023),	-- Aerie Headpiece
		i(36024),	-- Aerie Pants
		i(36025),	-- Aerie Shoulderpads
		i(35970),	-- Bloodspore Bracelets
		i(35966),	-- Bloodspore Gloves
		i(35967),	-- Bloodspore Hood
		i(35968),	-- Bloodspore Leggings
		i(35969),	-- Bloodspore Mantle
		i(35965),	-- Bloodspore Robe
		i(35964),	-- Bloodspore Sandals
		i(35963),	-- Bloodspore Sash
		i(35994),	-- Bristlepine Bracers
		i(35987),	-- Bristlepine Cord
		i(35990),	-- Bristlepine Handwraps
		i(35991),	-- Bristlepine Headpiece
		i(35992),	-- Bristlepine Leggings
		i(35989),	-- Bristlepine Robe
		i(35988),	-- Bristlepine Sandals
		i(35993),	-- Bristlepine Shoulderpads
		i(36066),	-- Coldwraith Bindings
		i(36060),	-- Coldwraith Boots
		i(36063),	-- Coldwraith Cowl
		i(36062),	-- Coldwraith Handwraps
		i(36065),	-- Coldwraith Mantle
		i(36064),	-- Coldwraith Pants
		i(36061),	-- Coldwraith Robe
		i(36059),	-- Coldwraith Sash
		i(36042),	-- Condor Bindings
		i(36035),	-- Condor Belt
		i(36038),	-- Condor Gloves
		i(36039),	-- Condor Headpiece
		i(36040),	-- Condor Pants
		i(36037),	-- Condor Robe
		i(36036),	-- Condor Sandals
		i(36041),	-- Condor Shoulderpads
		i(36050),	-- Crystalsong Bracelets
		i(36047),	-- Crystalsong Crown
		i(36046),	-- Crystalsong Gloves
		i(36048),	-- Crystalsong Leggings
		i(36049),	-- Crystalsong Mantle
		i(36045),	-- Crystalsong Robe
		i(36043),	-- Crystalsong Sash
		i(36044),	-- Crystalsong Slippers
		i(35955),	-- Farshire Belt
		i(35962),	-- Farshire Cuffs
		i(35956),	-- Farshire Footpads
		i(35958),	-- Farshire Gloves
		i(35959),	-- Farshire Hood
		i(35960),	-- Farshire Pants
		i(35957),	-- Farshire Robe
		i(35961),	-- Farshire Shoulderpads
		i(35979),	-- Foothold Belt
		i(35980),	-- Foothold Boots
		i(35986),	-- Foothold Cuffs
		i(35982),	-- Foothold Gloves
		i(35983),	-- Foothold Hood
		i(35984),	-- Foothold Pants
		i(35981),	-- Foothold Robe
		i(35985),	-- Foothold Shoulderpads
		i(33365),	-- Frost-Rimed Cloth Belt
		i(33366),	-- Frost-Rimed Cloth Boots
		i(33367),	-- Frost-Rimed Cloth Bracers
		i(33368),	-- Frost-Rimed Cloth Gloves
		i(33436),	-- Frost-Rimed Cloth Hat
		i(33369),	-- Frost-Rimed Cloth Pants
		i(33370),	-- Frost-Rimed Cloth Shoulderpads
		i(33371),	-- Frost-Rimed Cloth Vest
		i(36010),	-- Icemist Bracelets
		i(36007),	-- Icemist Circlet
		i(36006),	-- Icemist Gloves
		i(36009),	-- Icemist Mantle
		i(36008),	-- Icemist Pants
		i(36005),	-- Icemist Robe
		i(36003),	-- Icemist Sash
		i(36004),	-- Icemist Slippers
		i(35972),	-- Mur'ghoul Boots
		i(35975),	-- Mur'ghoul Cap
		i(35971),	-- Mur'ghoul Girdle
		i(35974),	-- Mur'ghoul Handwraps
		i(35976),	-- Mur'ghoul Leggings
		i(35973),	-- Mur'ghoul Robe
		i(35977),	-- Mur'ghoul Shoulderpads
		i(35978),	-- Mur'ghoul Wristwraps
		i(36027),	-- Oracle Belt
		i(36034),	-- Oracle Bracelets
		i(36031),	-- Oracle Circlet
		i(36030),	-- Oracle Gloves
		i(36032),	-- Oracle Leggings
		i(36033),	-- Oracle Mantle
		i(36029),	-- Oracle Robe
		i(36028),	-- Oracle Slippers
		i(36018),	-- Tethys Bracelets
		i(36014),	-- Tethys Gloves
		i(36015),	-- Tethys Hood
		i(36016),	-- Tethys Leggings
		i(36017),	-- Tethys Mantle
		i(36013),	-- Tethys Robe
		i(36011),	-- Tethys Sash
		i(36012),	-- Tethys Slippers
		i(33358),	-- Thread-Bare Cloth Belt
		i(33359),	-- Thread-Bare Cloth Boots
		i(33360),	-- Thread-Bare Cloth Bracers
		i(33361),	-- Thread-Bare Cloth Gloves
		i(33362),	-- Thread-Bare Cloth Pants
		i(33363),	-- Thread-Bare Cloth Shoulderpads
		i(33364),	-- Thread-Bare Cloth Vest
		i(33438),	-- Thread-Bare Hat
		i(36058),	-- Vizier Bracelets
		i(36054),	-- Vizier Gloves
		i(36055),	-- Vizier Hood
		i(36056),	-- Vizier Leggings
		i(36057),	-- Vizier Mantle
		i(36053),	-- Vizier Robe
		i(36051),	-- Vizier Sash
		i(36052),	-- Vizier Slippers
		i(36002),	-- Voldrune Bracelets
		i(35999),	-- Voldrune Crown
		i(35998),	-- Voldrune Gloves
		i(36000),	-- Voldrune Legs
		i(36001),	-- Voldrune Mantle
		i(35997),	-- Voldrune Robe
		i(35995),	-- Voldrune Sash
		i(35996),	-- Voldrune Slippers
	}),
	filter(LEATHER, {
		i(36106),	-- Caribou Bands
		i(36100),	-- Caribou Boots
		i(36104),	-- Caribou Britches
		i(36103),	-- Caribou Cowl
		i(36102),	-- Caribou Gloves
		i(36105),	-- Caribou Shoulders
		i(36101),	-- Caribou Vest
		i(36099),	-- Caribou Waistband
		i(36068),	-- Daggercap Boots
		i(36074),	-- Daggercap Bracers
		i(36071),	-- Daggercap Cover
		i(36070),	-- Daggercap Gloves
		i(36069),	-- Daggercap Jerkin
		i(36073),	-- Daggercap Spaulders
		i(36072),	-- Daggercap Trousers
		i(36067),	-- Daggercap Waistband
		i(33379),	-- Frozen Armor
		i(33380),	-- Frozen Belt
		i(33381),	-- Frozen Boots
		i(33382),	-- Frozen Bracers
		i(33383),	-- Frozen Gloves
		i(33434),	-- Frozen Leather Helmet
		i(33384),	-- Frozen Pants
		i(33385),	-- Frozen Shoulderpads
		i(33372),	-- Fur-Lined Armor
		i(33373),	-- Fur-Lined Belt
		i(33374),	-- Fur-Lined Boots
		i(33375),	-- Fur-Lined Bracers
		i(33376),	-- Fur-Lined Gloves
		i(33439),	-- Fur-Lined Leather Helmet
		i(33377),	-- Fur-Lined Pants
		i(33378),	-- Fur-Lined Shoulderpads
		i(36171),	-- Geist Belt
		i(36172),	-- Geist Boots
		i(36174),	-- Geist Gloves
		i(36175),	-- Geist Hood
		i(36176),	-- Geist Legguards
		i(36177),	-- Geist Shoulders
		i(36173),	-- Geist Tunic
		i(36178),	-- Geist Wristguards
		i(36139),	-- Ghrino Belt
		i(36140),	-- Ghrino Boots
		i(36146),	-- Ghrino Bracers
		i(36144),	-- Ghrino Britches
		i(36143),	-- Ghrino Cover
		i(36142),	-- Ghrino Gloves
		i(36145),	-- Ghrino Pauldrons
		i(36141),	-- Ghrino Vest
		i(36123),	-- Muradin Belt
		i(36130),	-- Muradin Bindings
		i(36124),	-- Muradin Boots
		i(36125),	-- Muradin Chestpiece
		i(36126),	-- Muradin Gloves
		i(36127),	-- Muradin Hood
		i(36128),	-- Muradin Pants
		i(36129),	-- Muradin Shoulders
		i(36147),	-- Pygmy Belt
		i(36154),	-- Pygmy Bindings
		i(36148),	-- Pygmy Boots
		i(36150),	-- Pygmy Gloves
		i(36151),	-- Pygmy Helmet
		i(36152),	-- Pygmy Pants
		i(36153),	-- Pygmy Shoulders
		i(36149),	-- Pygmy Tunic
		i(36083),	-- Riplash Belt
		i(36084),	-- Riplash Boots
		i(36087),	-- Riplash Cover
		i(36086),	-- Riplash Gloves
		i(36085),	-- Riplash Jerkin
		i(36088),	-- Riplash Leggings
		i(36089),	-- Riplash Pauldrons
		i(36090),	-- Riplash Wristguards
		i(36122),	-- Taunka Armguards
		i(36115),	-- Taunka Belt
		i(36116),	-- Taunka Boots
		i(36118),	-- Taunka Gloves
		i(36119),	-- Taunka Hat
		i(36120),	-- Taunka Legguards
		i(36121),	-- Taunka Spaulders
		i(36117),	-- Taunka Tunic
		i(36109),	-- Vileprey Armor
		i(36108),	-- Vileprey Boots
		i(36114),	-- Vileprey Bracers
		i(36107),	-- Vileprey Cord
		i(36110),	-- Vileprey Gloves
		i(36111),	-- Vileprey Hood
		i(36112),	-- Vileprey Leggings
		i(36113),	-- Vileprey Pauldrons
		i(36170),	-- Webspinner Bindings
		i(36164),	-- Webspinner Boots
		i(36163),	-- Webspinner Cord
		i(36166),	-- Webspinner Gloves
		i(36167),	-- Webspinner Hood
		i(36168),	-- Webspinner Leggings
		i(36169),	-- Webspinner Shoulderguards
		i(36165),	-- Webspinner Vest
		i(36162),	-- Wendigo Bands
		i(36156),	-- Wendigo Boots
		i(36157),	-- Wendigo Chestpiece
		i(36155),	-- Wendigo Girdle
		i(36158),	-- Wendigo Gloves
		i(36159),	-- Wendigo Hood
		i(36160),	-- Wendigo Legguards
		i(36161),	-- Wendigo Pauldrons
		i(36098),	-- Wildevar Armguards
		i(36091),	-- Wildevar Belt
		i(36092),	-- Wildevar Boots
		i(36095),	-- Wildevar Cap
		i(36094),	-- Wildevar Gloves
		i(36096),	-- Wildevar Pants
		i(36097),	-- Wildevar Shoulderguards
		i(36093),	-- Wildevar Tunic
		i(36082),	-- Winterfin Bindings
		i(36076),	-- Winterfin Boots
		i(36077),	-- Winterfin Chestpiece
		i(36075),	-- Winterfin Cord
		i(36079),	-- Winterfin Cowl
		i(36078),	-- Winterfin Gloves
		i(36080),	-- Winterfin Legguards
		i(36081),	-- Winterfin Shoulderguards
		i(36138),	-- Wolverine Armguards
		i(36132),	-- Wolverine Boots
		i(36135),	-- Wolverine Cap
		i(36131),	-- Wolverine Girdle
		i(36134),	-- Wolverine Gloves
		i(36133),	-- Wolverine Jerkin
		i(36136),	-- Wolverine Leggings
		i(36137),	-- Wolverine Shoulderguards
	}),
	filter(MAIL, {
		i(36226),	-- Amberpine Bracers
		i(36221),	-- Amberpine Chain Vest
		i(36222),	-- Amberpine Gauntlets
		i(36219),	-- Amberpine Girdle
		i(36220),	-- Amberpine Greaves
		i(36223),	-- Amberpine Helmet
		i(36224),	-- Amberpine Legguards
		i(36225),	-- Amberpine Spaulders
		i(36266),	-- Cormorant Bracelets
		i(36261),	-- Cormorant Chain Vest
		i(36260),	-- Cormorant Footwraps
		i(36262),	-- Cormorant Gloves
		i(36263),	-- Cormorant Helm
		i(36264),	-- Cormorant Leggings
		i(36265),	-- Cormorant Mantle
		i(36259),	-- Cormorant Waistband
		i(33397),	-- Frigid Mail Armor
		i(33398),	-- Frigid Mail Belt
		i(33399),	-- Frigid Mail Boots
		i(33400),	-- Frigid Mail Bracers
		i(33433),	-- Frigid Mail Circlet
		i(33401),	-- Frigid Mail Gloves
		i(33402),	-- Frigid Mail Pants
		i(33403),	-- Frigid Mail Shoulderpads
		i(36186),	-- Garmaul Bracers
		i(36181),	-- Garmaul Chestpiece
		i(36182),	-- Garmaul Fists
		i(36180),	-- Garmaul Footwraps
		i(36183),	-- Garmaul Helmet
		i(36184),	-- Garmaul Legguards
		i(36185),	-- Garmaul Shoulderguards
		i(36179),	-- Garmaul Waistband
		i(33390),	-- Icy Mail Armor
		i(33391),	-- Icy Mail Belt
		i(33392),	-- Icy Mail Boots
		i(33393),	-- Icy Mail Bracers
		i(33437),	-- Icy Mail Circlet
		i(33394),	-- Icy Mail Gloves
		i(33395),	-- Icy Mail Pants
		i(33396),	-- Icy Mail Shoulderpads
		i(36250),	-- Mammoth Bindings
		i(36244),	-- Mammoth Boots
		i(36245),	-- Mammoth Chestpiece
		i(36243),	-- Mammoth Girdle
		i(36246),	-- Mammoth Fists
		i(36247),	-- Mammoth Helm
		i(36248),	-- Mammoth Legwraps
		i(36249),	-- Mammoth Spaulders
		i(36210),	-- Nifflevar Bindings
		i(36204),	-- Nifflevar Boots
		i(36205),	-- Nifflevar Chestpiece
		i(36203),	-- Nifflevar Girdle
		i(36206),	-- Nifflevar Gloves
		i(36207),	-- Nifflevar Helmet
		i(36208),	-- Nifflevar Legguards
		i(36209),	-- Nifflevar Shoulderguards
		i(36187),	-- Njord Belt
		i(36188),	-- Njord Boots
		i(36194),	-- Njord Bracers
		i(36189),	-- Njord Chain Vest
		i(36190),	-- Njord Gauntlets
		i(36191),	-- Njord Helm
		i(36192),	-- Njord Leggings
		i(36193),	-- Njord Shoulderguards
		i(36213),	-- Orca Armor
		i(36211),	-- Orca Belt
		i(36218),	-- Orca Bindings
		i(36214),	-- Orca Fists
		i(36212),	-- Orca Footwraps
		i(36215),	-- Orca Helmet
		i(36216),	-- Orca Legwraps
		i(36217),	-- Orca Spaulders
		i(36242),	-- Shoveltusk Bindings
		i(36237),	-- Shoveltusk Breastplate
		i(36238),	-- Shoveltusk Gauntlets
		i(36236),	-- Shoveltusk Greaves
		i(36239),	-- Shoveltusk Helmet
		i(36240),	-- Shoveltusk Legguards
		i(36241),	-- Shoveltusk Mantle
		i(36235),	-- Shoveltusk Waistband
		i(36202),	-- Skom Bracers
		i(36197),	-- Skom Chain Vest
		i(36198),	-- Skom Gloves
		i(36196),	-- Skom Greaves
		i(36199),	-- Skom Helm
		i(36200),	-- Skom Leggings
		i(36201),	-- Skom Spaulders
		i(36195),	-- Skom Stitched-Belt
		i(36285),	-- Spectral Armor
		i(36290),	-- Spectral Bracelets
		i(36286),	-- Spectral Gauntlets
		i(36284),	-- Spectral Greaves
		i(36287),	-- Spectral Helmet
		i(36288),	-- Spectral Legwraps
		i(36289),	-- Spectral Mantle
		i(36283),	-- Spectral Waistband
		i(36275),	-- Spiderlord Belt
		i(36276),	-- Spiderlord Boots
		i(36282),	-- Spiderlord Bracers
		i(36277),	-- Spiderlord Chestpiece
		i(36278),	-- Spiderlord Gauntlets
		i(36279),	-- Spiderlord Helm
		i(36280),	-- Spiderlord Legguards
		i(36281),	-- Spiderlord Spaulders
		i(36227),	-- Trapper Belt
		i(36234),	-- Trapper Bracers
		i(36229),	-- Trapper Chain Vest
		i(36228),	-- Trapper Footwraps
		i(36230),	-- Trapper Gloves
		i(36231),	-- Trapper Helm
		i(36232),	-- Trapper Leggings
		i(36233),	-- Trapper Shoulderguards
		i(36274),	-- Ulduar Bracers
		i(36269),	-- Ulduar Breastplate
		i(36267),	-- Ulduar Girdle
		i(36268),	-- Ulduar Greaves
		i(36270),	-- Ulduar Gauntlets
		i(36271),	-- Ulduar Helm
		i(36272),	-- Ulduar Legguards
		i(36273),	-- Ulduar Shoulderguards
		i(36253),	-- Wolvar Armor
		i(36251),	-- Wolvar Belt
		i(36258),	-- Wolvar Bindings
		i(36252),	-- Wolvar Greaves
		i(36254),	-- Wolvar Fists
		i(36255),	-- Wolvar Helmet
		i(36256),	-- Wolvar Legguards
		i(36257),	-- Wolvar Shoulderguards
	}),
	filter(PLATE, {
		i(36309),	-- Baleheim Armor
		i(36307),	-- Baleheim Belt
		i(36313),	-- Baleheim Epaulets
		i(36310),	-- Baleheim Gloves
		i(36308),	-- Baleheim Greaves
		i(36311),	-- Baleheim Helmet
		i(36312),	-- Baleheim Legguards
		i(36314),	-- Baleheim Vambraces
		i(36341),	-- Bloodmar Breastplate
		i(36342),	-- Bloodmar Gauntlets
		i(36339),	-- Bloodmar Girdle
		i(36343),	-- Bloodmar Helm
		i(36344),	-- Bloodmar Legplates
		i(36345),	-- Bloodmar Pauldrons
		i(36340),	-- Bloodmar Sabatons
		i(36346),	-- Bloodmar Vambraces
		i(36306),	-- Coldrock Bracers
		i(36301),	-- Coldrock Breastplate
		i(36302),	-- Coldrock Gauntlets
		i(36299),	-- Coldrock Girdle
		i(36303),	-- Coldrock Helmet
		i(36304),	-- Coldrock Legplates
		i(36305),	-- Coldrock Pauldrons
		i(36300),	-- Coldrock Sabatons
		i(36357),	-- Frostpaw Armor
		i(36355),	-- Frostpaw Belt
		i(36361),	-- Frostpaw Epaulets
		i(36358),	-- Frostpaw Gauntlets
		i(36356),	-- Frostpaw Greaves
		i(36359),	-- Frostpaw Helmet
		i(36360),	-- Frostpaw Legguards
		i(36362),	-- Frostpaw Vambraces
		i(33412),	-- Frost-Worn Plate Belt
		i(33413),	-- Frost-Worn Plate Boots
		i(33414),	-- Frost-Worn Plate Bracers
		i(33415),	-- Frost-Worn Plate Chestpiece
		i(33416),	-- Frost-Worn Plate Gloves
		i(33435),	-- Frost-Worn Plate Helmet
		i(33417),	-- Frost-Worn Plate Pants
		i(33419),	-- Frost-Worn Plate Shoulderpads
		i(36381),	-- Golem Breastplate
		i(36382),	-- Golem Gauntlets
		i(36379),	-- Golem Girdle
		i(36383),	-- Golem Helmet
		i(36384),	-- Golem Legplates
		i(36385),	-- Golem Pauldrons
		i(36380),	-- Golem Sabatons
		i(36386),	-- Golem Vambraces
		i(36333),	-- Grizzlemaw Armor
		i(36331),	-- Grizzlemaw Belt
		i(36337),	-- Grizzlemaw Epaulets
		i(36334),	-- Grizzlemaw Gauntlets
		i(36335),	-- Grizzlemaw Helm
		i(36336),	-- Grizzlemaw Legplates
		i(36332),	-- Grizzlemaw Sabatons
		i(36338),	-- Grizzlemaw Vambraces
		i(36323),	-- Halgrind Belt
		i(36330),	-- Halgrind Bracers
		i(36325),	-- Halgrind Carapace
		i(36329),	-- Halgrind Epaulets
		i(36326),	-- Halgrind Gloves
		i(36324),	-- Halgrind Greaves
		i(36327),	-- Halgrind Helmet
		i(36328),	-- Halgrind Legplates
		i(33404),	-- Ice-Bound Plate Belt
		i(33405),	-- Ice-Bound Plate Boots
		i(33406),	-- Ice-Bound Plate Bracers
		i(33407),	-- Ice-Bound Plate Chestpiece
		i(33408),	-- Ice-Bound Plate Gloves
		i(33440),	-- Ice-Bound Plate Helmet
		i(33409),	-- Ice-Bound Plate Pants
		i(33410),	-- Ice-Bound Plate Shoulderpads
		i(36354),	-- Jormungar Bracers
		i(36349),	-- Jormungar Breastplate
		i(36350),	-- Jormungar Gauntlets
		i(36347),	-- Jormungar Girdle
		i(36351),	-- Jormungar Helmet
		i(36352),	-- Jormungar Legplates
		i(36353),	-- Jormungar Pauldrons
		i(36348),	-- Jormungar Sabatons
		i(36373),	-- Kraken Breastplate
		i(36377),	-- Kraken Epaulets
		i(36374),	-- Kraken Gauntlets
		i(36371),	-- Kraken Girdle
		i(36372),	-- Kraken Greaves
		i(36375),	-- Kraken Helm
		i(36376),	-- Kraken Legplates
		i(36378),	-- Kraken Vambraces
		i(36370),	-- Magnataur Bracers
		i(36365),	-- Magnataur Breastplate
		i(36366),	-- Magnataur Gauntlets
		i(36363),	-- Magnataur Girdle
		i(36367),	-- Magnataur Helm
		i(36368),	-- Magnataur Legplates
		i(36369),	-- Magnataur Pauldrons
		i(36364),	-- Magnataur Sabatons
		i(36397),	-- Necropolis Breastplate
		i(36401),	-- Necropolis Epaulets
		i(36395),	-- Necropolis Girdle
		i(36398),	-- Necropolis Gloves
		i(36399),	-- Necropolis Helm
		i(36400),	-- Necropolis Legplates
		i(36396),	-- Necropolis Sabatons
		i(36402),	-- Necropolis Vambraces
		i(36389),	-- Revenant Armor
		i(36387),	-- Revenant Belt
		i(36394),	-- Revenant Bracers
		i(36393),	-- Revenant Epaulets
		i(36390),	-- Revenant Gauntlets
		i(36388),	-- Revenant Greaves
		i(36391),	-- Revenant Helmet
		i(36392),	-- Revenant Legguards
		i(36293),	-- Westguard Armor
		i(36291),	-- Westguard Belt
		i(36298),	-- Westguard Bracers
		i(36297),	-- Westguard Epaulets
		i(36294),	-- Westguard Gloves
		i(36292),	-- Westguard Greaves
		i(36295),	-- Westguard Helm
		i(36296),	-- Westguard Legplates
		i(36322),	-- Wyrmskull Bracers
		i(36317),	-- Wyrmskull Breastplate
		i(36321),	-- Wyrmskull Epaulets
		i(36318),	-- Wyrmskull Gauntlets
		i(36315),	-- Wyrmskull Girdle
		i(36319),	-- Wyrmskull Helm
		i(36320),	-- Wyrmskull Legplates
		i(36316),	-- Wyrmskull Sabatons
	}),
	category(251, {	-- Helms
		i(37787),	-- Greathelm of the Unyielding Bull
		i(37775),	-- Helm of the Broken Ram
		i(37746),	-- Helm of the Burning Soul
		i(37767),	-- Ryft's Deathgaze
		i(37754),	-- Shimmersteel Hood
		i(37793),	-- Skullcage of Eternal Terror
	}),
	category(252, {	-- Shoulders
		i(37783),	-- Blood-Tempered Spaulders
		i(37757),	-- Charlotte's Chastizing Pauldrons
		i(37764),	-- Corehound Fang Shoulderpads
		i(37769),	-- Gnarled Shovelhorn Spaulders
		i(37779),	-- Nixod's Chain-Threshed Spaulders
		i(44312),	-- Wapach's Spaulders of Solidarity
		i(37772),	-- Wub's Electrospike Spaulders
	}),
	category(253, {	-- Chest
		i(37745),	-- Greenhealer's Garb
		i(37753),	-- Mendicant's Robe of Mendacity
		i(37770),	-- Bulge-Concealing Breastplate
		i(37780),	-- Condor-Bone Chestguard
		i(37792),	-- Agin's Crushing Carapace
	}),
	category(254, {	-- Bracers
		i(37776),	-- Bracers of Accurate Fire
		i(37777),	-- Bracers of Sizzling Heat
		i(37766),	-- Bracers of Unmitigated Larceny
		i(37760),	-- Cracklefire Wristguards
		i(37771),	-- Wristguards of Verdant Recovery
	}),
	category(255, {	-- Gauntlets
		i(37789),	-- Gauntlets of Disembowelment
		i(37782),	-- Gauntlets of the Cheerful Hearth
		i(37795),	-- Grips of the Valiant Champion
		i(37781),	-- Grips of the Warming Heart
		i(37759),	-- Rhie-Ay's Clutching Gauntlets
	}),
	category(256, {	-- Belts
		i(37790),	-- Belt of Crystalline Tears
		i(37785),	-- Girdle of the Howling Berserker
		i(37778),	-- Girdle of Unerring Flight
		i(37762),	-- Many-Pocketed Belt
		i(44309),	-- Sash of Jordan
		i(37761),	-- Shimmerthread Girdle
		i(37773),	-- Shock-Inducing Girdle
	}),
	category(257, {	-- Legs
		i(37774),	-- Leggings of Aqueous Dissolution
		i(37755),	-- Leggings of the Icy Heart
		i(37765),	-- Leggings of the Water Moccasin
		i(37768),	-- Leggings of Violent Exsanguination
		i(37743),	-- Legguards of Brutalization
		i(37786),	-- Legguards of the Forlorn Seas
	}),
	category(258, {	-- Boots
		i(37744),	-- Horrorblood Treads
		i(37752),	-- Sandals of Broken Dreams
		i(37763),	-- Treads of the Purifier
	}),
	category(227, {	-- Weapons
		filter(ONE_HANDED_AXES, {
			i(33426),	-- Chipped Timber Axe
			i(36571),	-- Splicing Axe
			i(36572),	-- Dinged Cleaver
			i(36573),	-- Primeval Adze
			i(36576),	-- Beaked Axe
			i(36578),	-- Troll Chopper
			i(36579),	-- Boreal Woodchopper
			i(36580),	-- Dire Axe
			i(36581),	-- Wolvar Handaxe
			i(36582),	-- Ice Pick
			i(36583),	-- Skeletal Hacker
			i(36584),	-- Snowy Edge
			i(36574, {	-- Bone Cleaver
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
			i(36577, {	-- Disk Axe
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
			i(36575, {	-- Dragonflayer Hatchet
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(TWO_HANDED_AXES, {
			i(33429),	-- Ice Cleaver
			i(36585),	-- Finned Battleaxe
			i(36586),	-- Wreaking Battleaxe
			i(36587),	-- Taunka Axe
			i(36588),	-- Burning Battleaxe
			i(36590),	-- Bone Plate Axe
			i(36591),	-- Winged Axe
			i(36592),	-- Deforester Axe
			i(36593),	-- Troll Decollator
			i(36594),	-- Fracturing Battleaxe
			i(36595),	-- Planate Broadaxe
			i(36596),	-- Rupturing Axe
			i(36597),	-- Ice-Splintering Axe
			i(36598),	-- Scarlet Battle Axe
			i(37811),	-- Captain Carver's Persuader
			i(36589, {	-- Segmenting Broadaxe
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(BOWS, {
			i(33422),	-- Shattered Bow
			i(36613),	-- Honorable Longbow
			i(36614),	-- Yew Bow
			i(36615),	-- Expert's Longbow
			i(36616),	-- Dutiful Longbow
			i(36619),	-- Astral Light Bow
			i(36620),	-- Tracking Bow
			i(36621),	-- Advanced Flatbow
			i(36622),	-- Acute Shortbow
			i(36623),	-- Harnessed Longbow
			i(36624),	-- Shrieking Bow
			i(36625),	-- Massive Recurved Bow
			i(36626),	-- Military Compound Bow
			i(37809),	-- Roc-Feather Longbow
			i(36618, {	-- Twisted Longbow
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
			i(36617, {	-- Yielding Bow
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(CROSSBOWS, {
			i(36627),	-- Composite Crossbow
			i(36628),	-- Under-Arm Crossbow
			i(36629),	-- Ferocious Crossbow
			i(36630),	-- Sinewed Crossbow
			i(36632),	-- Slingshot Crossbow
			i(36633),	-- Palisade Crossbow
			i(36634),	-- Pain Repeater
			i(36635),	-- Marvelous Crossbow
			i(36636),	-- Arbalest Crossbow
			i(36637),	-- Horrific Crossbow
			i(36638),	-- Bloody Crossbow
			i(36639),	-- Brutal Ballista
			i(36640),	-- Scourge Crossbow
			i(36631, {	-- Horned Crossbow
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(DAGGERS, {
			i(33428),	-- Dulled Shiv
			i(37802),	-- Elanor's Edge
			i(36474),	-- Engraved Dagger
			i(36484),	-- Etched Dagger
			i(36478),	-- Frosty Talon
			i(36669),	-- Eccentric Dagger
			i(36480),	-- Ebony Dagger
			i(36670),	-- Gypsy Blade
			i(36483),	-- Mandible Edge
			i(36680),	-- Mystic Fang
			i(44310),	-- Namlak's Supernumerary Sticker
			i(36486),	-- Ornate Pugio
			i(36482),	-- Parrying Dagger
			i(36677),	-- Levitating Dagger
			i(36473),	-- Pioneer's Dagger
			i(36678),	-- Runed Talon
			i(36485),	-- Sinuous Keris
			i(36479),	-- Snobold Ripper
			i(36679),	-- Singing Dagger
			i(36682),	-- Seduced Blade
			i(36672),	-- Strange Dagger
			i(36481),	-- Trapper Knife
			i(36475),	-- Seal Shortblade
			i(36674),	-- Old Tooth
			i(36671),	-- Ominous Dagger
			i(36476),	-- Whale Ripper
			i(36675),	-- Sockeye Dagger
			i(36477, {	-- Twin-Edged Stiletto
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
			i(36676),	-- Water Blade
			i(36681),	-- Wisdom Carver
			i(36673, {	-- Wise Dagger
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(FIST_WEAPONS, {
			i(36557),	-- Meat Ripper
			i(36558),	-- Curved Scratcher
			i(36559),	-- Prized Handscythes
			i(36560),	-- Fighter's Grip
			i(36562),	-- Blue-Nailed Claws
			i(36563),	-- Gloved Talons
			i(36564),	-- Spider Claw
			i(36565),	-- Hero's Knuckles
			i(36566),	-- Gilded Fangs
			i(36567),	-- Six-Fingered Claws
			i(36568),	-- Hollowed Bone Knuckles
			i(36569),	-- Savage Talons
			i(36570),	-- Corrupted Scythes
			i(37749),	-- Shocking Claws
			i(36561, {	-- Mummified Paw
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(GUNS, {
			i(33427),	-- Frost-Encrusted Rifle
			i(36641),	-- Bound Musket
			i(36642),	-- Flintlock Gun
			i(36643),	-- Tracker's Musket
			i(36644),	-- Inelegant Musket
			i(36646),	-- Haggard Gun
			i(36647),	-- Noisy Blaster
			i(36648),	-- Trapper's Rifle
			i(36649),	-- Tundra Rifle
			i(36650),	-- Mammoth Gun
			i(36651),	-- Muzzled Musket
			i(36652),	-- Stocky Shotgun
			i(36653),	-- Precipice Longrifle
			i(36654),	-- Harsh-Winter Rifle
			i(36645, {	-- Tuskarr Boomstick
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(ONE_HANDED_MACES, {
			i(33423),	-- Rime-Covered Mace
			i(36487),	-- Stone-Headed Gavel
			i(36488),	-- Conifer Club
			i(36489),	-- Iron Flanged Scepter
			i(36490),	-- Tuskarr Cudgel
			i(36492),	-- Peaked Club
			i(36494),	-- Barbed Star
			i(36495),	-- Ferrous Hammer
			i(36496),	-- Brass-Bound Cudgel
			i(36497),	-- Adamant Mallet
			i(36498),	-- Nerubian Mace
			i(36499),	-- Frigid War-Mace
			i(36500),	-- Gargoyle's Mace
			i(36683),	-- Enshrined Mace
			i(36684),	-- Ambrosial Hammer
			i(36685),	-- Placid Lightmace
			i(36686),	-- Harmonious Scepter
			i(36687),	-- Illuminated Scepter
			i(36688),	-- Sacrosanct Mace
			i(36689),	-- Refreshing Hammer
			i(36690),	-- Unearthly Scepter
			i(36691),	-- Dignified Hammer
			i(36692),	-- Remedial Mace
			i(36693),	-- Serene Hammer
			i(36694),	-- Beatific Mace
			i(36695),	-- Dogmatic Scepter
			i(36696),	-- Graced Scepter
			i(37805),	-- Melia's Magnificent Scepter
			i(37808),	-- Dragonjaw Mauler
			i(36505, {	-- Frosted Steel Mallet
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
			i(36493, {	-- Furbolg Truncheon
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
			i(36491, {	-- Serrated Maul
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(TWO_HANDED_MACES, {
			i(33431),	-- Icesmashing Mace
			i(36501),	-- Granite Maul
			i(36502),	-- Ungainly Mace
			i(36503),	-- Toothless Bludgeon
			i(36504),	-- Cleft-Edged Hammer
			i(36506),	-- Vaulted Mace
			i(36507),	-- Iron-Molded Fist
			i(36508),	-- Cumbersome Sledgehammer
			i(36509),	-- Femur-Shafted Mace
			i(36510),	-- Lumbering Bludgeon
			i(36511),	-- Arctic War Hammer
			i(36512),	-- Onerous Mallet
			i(36513),	-- Lode-Headed Hammer
			i(36514),	-- Kingly Battlehammer
			i(37812),	-- Petrified Ironwood Smasher
		}),
		filter(POLEARMS, {
			i(36599),	-- Ocean Trident
			i(36600),	-- Village Scythe
			i(36601),	-- Patient Harpoon
			i(36603, {	-- Archaic Longspear
				timeline = { CREATED_3_0_2, ADDED_4_0_1, REMOVED_6_0_3, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
			i(36604),	-- Grizzly Glaive
			i(36605),	-- Wind Scythe
			i(36606),	-- Rugged Polearm
			i(36607),	-- Dwarven Halberd
			i(36608),	-- Piercing Glaive
			i(36609),	-- Abandoned Spear
			i(36610),	-- Plagued Pike
			i(36611),	-- Bleak Scythe
			i(36612),	-- Scourge War Spear
			i(37813),	-- Banner Slicer
			i(36602, {	-- Rust-Covered Polearm
				timeline = { ADDED_3_0_2, REMOVED_6_0_3, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(STAVES, {
			i(33424),	-- Cracked Iron Staff
			i(36543),	-- Survival Stick
			i(36544),	-- Journeyed Staff
			i(36545),	-- Branched Stick
			i(36546),	-- Unusual Staff
			i(36548),	-- Promised Staff
			i(36550),	-- Refulgent Staff
			i(36551),	-- Ritual Greatstaff
			i(36552),	-- Spiked Greatstaff
			i(36553),	-- Desecrated Staff
			i(36554),	-- Cursed Staff
			i(36555),	-- Minion Staff
			i(36556),	-- Apocalyptic Staff
			i(36697),	-- Aquatic Greatstaff
			i(36698),	-- Conifer Cone Staff
			i(36699),	-- Iceberg Staff
			i(36700),	-- Peat Greatstaff
			i(36702),	-- Melting Icestaff
			i(36703),	-- Tusked Greatstaff
			i(36704),	-- Hive Comb Staff
			i(36705),	-- Geyser Staff
			i(36706),	-- Tenacious Vine Staff
			i(36707),	-- Cascading Water Staff
			i(36708),	-- Snow Blossom Staff
			i(36709),	-- Crystal Woodstaff
			i(36710),	-- Avalanche Staff
			i(37803),	-- Lola's Lifegiving Branch
			i(37804),	-- Bloodwood Greatstaff
			i(37806),	-- Zabra's Misplaced Staff
			i(36547, {	-- Jester's Stick
				timeline = { CREATED_2_0_3, ADDED_3_0_2, REMOVED_6_0_3, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
			i(36701, {	-- Pine Needle Staff
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
			i(36549, {	-- Pulsing Quarterstaff
				timeline = { ADDED_3_0_2, REMOVED_6_0_3, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(ONE_HANDED_SWORDS, {
			i(33425),	-- Ice-Pitted Blade
			i(36515),	-- Raider's Cutlass
			i(36516),	-- Tribal Blade
			i(36517),	-- Iron-Grip Shortsword
			i(36518),	-- Tundra's Edge
			i(36520),	-- Chopping Wideblade
			i(36521),	-- Shimmering Sabre
			i(36522),	-- Scored Blade
			i(36523),	-- Trollish Slicer
			i(36524),	-- Primitive Scimitar
			i(36525),	-- Craggy Machete
			i(36526),	-- Sleeted Longsword
			i(36527),	-- Blackened Blade
			i(36528),	-- Skeleton's Sword
			i(37807),	-- Lydia's Sharpened Swordbreaker
			i(44311),	-- Avool's Sword of Jin
			i(36519, {	-- Moonlit Katana
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		filter(TWO_HANDED_SWORDS, {
			i(33430),	-- Abandoned Greatsword
			i(36533, {	-- Adorned Broadsword
				timeline = { ADDED_3_0_2, REMOVED_6_0_3, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
			i(36529),	-- Unearthed Broadsword
			i(36530),	-- Whetted Ironblade
			i(36531),	-- Sawtooth Greatsword
			i(36532),	-- Shark Fin Blade
			i(36534),	-- Tempered-Steel Blade
			i(36535),	-- Dragon's Rib Sword
			i(36536),	-- Inlaid Greatsword
			i(36537),	-- Fur-Grip Broadsword
			i(36538),	-- Trollish Destroyer
			i(36539),	-- Chilled Warblade
			i(36540),	-- Petrified Sword
			i(36541),	-- Wintry Claymore
			i(36542),	-- Invasion Blade
		}),
		filter(WANDS, {
			i(36655),	-- Pearled Wand
			i(36656),	-- Darkened Wand
			i(36657),	-- Vicious Wand
			i(36658),	-- Extinguished Spark
			i(36660),	-- Melted Wand
			i(36661),	-- Enigmatic Wand
			i(36662),	-- Voodoo Wand
			i(36663),	-- Ancient Wand
			i(36664),	-- Chilled Wand
			i(36665),	-- Wasteland Wand
			i(36666),	-- Polar Wand
			i(36667),	-- Solid Ice Wand
			i(36668),	-- Mindless Wand
			i(37824),	-- Gwyneth's Runed Dragonwand
			i(36659, {	-- Shivery Wand
				timeline = { ADDED_3_0_2, REMOVED_6_0_2, ADDED_10_0_7 },	-- Maybe never removed, have to check in WoD Classic
			}),
		}),
		-- #if BEFORE MOP
		filter(THROWN, {
			i(36723, {	-- Clawed Shuriken
				timeline = { REMOVED_5_0_4 },
			}),
			i(36721, {	-- Dragon's Teeth
				timeline = { REMOVED_5_0_4 },
			}),
			i(36720, {	-- Flying Knives
				timeline = { REMOVED_5_0_4 },
			}),
			i(36711, {	-- Forsaken Edge
				timeline = { REMOVED_5_0_4 },
			}),
			i(36724, {	-- Frozen Throwing Blades
				timeline = { REMOVED_5_0_4 },
			}),
			i(36712, {	-- Howling Throwing Knives
				timeline = { REMOVED_5_0_4 },
			}),
			i(36719, {	-- Hunter's Scout
				timeline = { REMOVED_5_0_4 },
			}),
			i(36718, {	-- Nexus Shrike
				timeline = { REMOVED_5_0_4 },
			}),
			i(36722, {	-- Pyramid Throwing Star
				timeline = { REMOVED_5_0_4 },
			}),
			i(36713, {	-- Reaching Star
				timeline = { REMOVED_5_0_4 },
			}),
			i(36715, {	-- Runed Shuriken (TODO: May have never been implemented according to wowpedia)
				timeline = { REMOVED_5_0_4 },
			}),
			i(36716, {	-- Threatening Darts
				timeline = { REMOVED_5_0_4 },
			}),
			i(36714, {	-- Tuskarr's Piercers
				timeline = { REMOVED_5_0_4 },
			}),
			i(36717, {	-- Venture Co. Throwing Axe
				timeline = { REMOVED_5_0_4 },
			}),
		}),
		-- #endif
	}),
	filter(SHIELDS, {
		i(36445),	-- Riveted Shield
		i(36446),	-- Forged-Iron Shield
		i(36447),	-- Kaskala Buckler
		i(36448),	-- Spiked Targe
		i(36449),	-- Vrykul Shield
		i(36450),	-- Strapped Heater Shield
		i(36451),	-- Kamagua Shield
		i(36452),	-- Spoke Shield
		i(36453),	-- Embossed Brazen Shield
		i(36454, {	-- Domed Buckler [Removed from Game - Crates Only!]
			-- #if AFTER 6.0.1
			description = [[~L.DROPPED_FROM_BIG_CRATE_OF_SALVAGE_DURING_WARLORDS_DESCRIPTION]],
			-- #endif
			timeline = { CREATED_3_0_2, ADDED_6_0_2, REMOVED_7_0_3 },
		}),
		i(36455),	-- Plated Bulwark
		i(36456),	-- Icy Kite Shield
		i(36457),	-- Ivory Shield
		i(36458),	-- Frozen Shield
		i(37747),	-- Beneficent Bulwark
		i(37810),	-- Blade-Binding Bulwark
		i(44313),	-- Zom's Crackling Bulwark
	}),
	filter(HELD_IN_OFF_HAND, {
		i(36459),	-- Icy Orb
		i(36460),	-- Northern Star
		i(36461),	-- Demon-Skull Orb
		i(36462),	-- Coldarra Crystal
		i(36463),	-- Polished Orb
		i(36464),	-- Darkened Scepter
		i(36465),	-- Evergreen Branch
		i(36466),	-- Facetted Orb
		i(36467),	-- Reflecting Sphere
		i(36468),	-- Glistening Star
		i(36469),	-- Lidless Orb
		i(36470),	-- Gilded Scepter
		i(36471),	-- Ice Crystal
		i(36472),	-- Carved Rod
		i(37817),	-- Branch of Sinful Reprieve
	}),
	filter(NECK_F, {
		i(37823),	-- Draconic Choker of Ferocity
		i(36435),	-- Embroidered Pendant
		i(36437),	-- Figaro Chain
		i(36440),	-- Gold Clasped Chain
		i(36434),	-- Gold Mesh Collar
		i(36444),	-- Ice Encrusted Amulet
		i(36436),	-- Jasper Bead Necklace
		i(36431),	-- Painted Wooden Beads
		i(36441),	-- Pearl Woven Choker
		i(36443),	-- Platinum Medallion
		i(37758),	-- Raine's Choker of Combustion
		i(36439),	-- Serpentine Chain
		i(36438),	-- Shark-Toothed Necklace
		i(36442),	-- Silken Cord Amulet
		i(36432),	-- Silver Rope Chain
		i(36433),	-- Snake Entwined Necklace
		i(37794),	-- Torta's Oversized Choker
		i(37748),	-- Winterfall's Frozen Necklace
	}),
	filter(FINGER_F, {
		i(36428),	-- Bouquet Ring
		i(36424),	-- Cameo Ring
		i(36421),	-- Devotional Band
		i(36427),	-- Engraved Ring
		i(36422),	-- Filigree Ring
		i(36418),	-- Floral Loop
		i(40687),	-- Flores' Lost Seal of Approval
		i(36420),	-- Gemstone Ring
		i(36425),	-- Gold Twisted Ring
		i(36419),	-- Glass Ring
		i(37819),	-- Milan's Mastercraft Band
		i(36417),	-- Oval Ring
		i(36423),	-- Posy Ring
		i(36430),	-- Puzzle Ring
		i(37821),	-- Raine's Signet of Blasting
		i(44308),	-- Signet of Edward the Odd
		i(36429),	-- Spur Ring
		i(36426),	-- Stirrup Ring
		i(37751),	-- Tooga's Lost Toenail
		i(37822),	-- Twisted Puzzle-Ring
		i(37820),	-- Worgen's Ring of Revitalization
	}),
	filter(TRINKET_F, {
		i(37835),	-- Je'Tze's Bell
	}),
	filter(MISC, {
		i(44663, {	-- Abandoned Adventurer's Satchel
			description = DROPS_FROM_ANY_OF_THE_NORTHREND_RARES_CONTAINS_DESCRIPTION,
			crs = {
				32481,	-- Aotona
				38453,	-- Arcturis
				32409,	-- Crazed Indu'le Survivor
				32500,	-- Dirkee
				32358,	-- Fumblub Gearwind
				33776,	-- Gondria
				32471,	-- Griegen
				32422,	-- Grocklar
				32501,	-- High Thane Jorfus
				32495,	-- Hildana Deathstealer
				32361,	-- Icehorn
				32485,	-- King Krush
				32398,	-- King Ping
				32517,	-- Loque'nahak <Mate of Har'koa>
				32357,	-- Old Crystalbark
				32377,	-- Perobas the Bloodthirster
				32487,	-- Putridus the Ancient
				32417,	-- Scarlet Highlord Daion
				32429,	-- Seething Hate
				35189,	-- Skoll
				32438,	-- Syreian the Bonecarver
				32475,	-- Terror Spinner
				32491,	-- Time-Lost Proto-Drake
				32400,	-- Tukemuth
				32386,	-- Vigdis the War Maiden
				32630,	-- Vyragosa
				32447,	-- Zul'Drak Sentinel
			},
		}),
		i(43297),	-- Damaged Necklace
		i(36812, {	-- Ground Gear
			description = DROPS_FROM_MECHS_IN_NORTHREND_FOR_LEVEL_CHARACTERS_DESCRIPTION,
		}),
	}),
	filter(TOYS, {
		i(37254),	-- Super Simian Sphere (TOY!)
	}),
	filter(RECIPES, {
		prof(COOKING, {
			i(43509),	-- Recipe: Bad Clams (RECIPE!)
			i(43510),	-- Recipe: Haunted Herring (RECIPE!)
			i(43508),	-- Recipe: Last Week's Mammoth (RECIPE!)
			i(43507),	-- Recipe: Tasty Cupcake (RECIPE!)
		}),
		-- #if BEFORE 8.0.1
		prof(FIRST_AID, {
			i(39152),	-- Manual: Heavy Frostweave Bandage (RECIPE!)
		}),
		-- #endif
		prof(INSCRIPTION, {
			i(45912, {	-- Book of Glyph Mastery
				-- #if AFTER 6.0.1.18379
				-- TODO: this spell is not sourced in Retail... it probably should be but I'm not sure where that's all being done currently
				-- sym = {{"select","spellID",165465}},	-- Research: Ink of the Sea
				-- #endif
			}),
		}),
		prof(JEWELCRAFTING, {
			-- #if BEFORE CATA
			i(41818, {	-- Design: Accurate Twilight Opal (RECIPE!)
				crs = {
					28851,	-- Enraged Mammoth
					29402,	-- Ironwool Mammoth
					30448,	-- Plains Mammoth
					28379,	-- Shattertusk Mammoth
					30260,	-- Stoic Mammoth
				},
			}),
			i(41788, {	-- Design: Beaming Earthsiege Diamond (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41780, {	-- Design: Champion's Monarch Topaz (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41786, {	-- Design: Destructive Skyflare Diamond (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41777, {	-- Design: Etched Monarch Topaz (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41789, {	-- Design: Inscribed Monarch Topaz (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41781, {	-- Design: Misty Forest Emerald (RECIPE!)
				timeline = { ADDED_3_0_8, REMOVED_4_0_3 },
			}),
			i(41783, {	-- Design: Purified Twilight Opal (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41778, {	-- Design: Resolute Monarch Topaz (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41782, {	-- Design: Shining Forest Emerald (RECIPE!)
				timeline = { ADDED_3_0_3, REMOVED_4_0_3 },
			}),
			i(41784, {	-- Design: Sovereign Twilight Opal (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41779, {	-- Design: Stalwart Monarch Topaz (RECIPE!)
				timeline = { ADDED_3_0_8, REMOVED_4_0_3 },
			}),
			i(41785, {	-- Design: Tenuous Twilight Opal (RECIPE!)
				timeline = { ADDED_3_0_3, REMOVED_4_0_3 },
			}),
			i(41787, {	-- Design: Thundering Skyflare Diamond (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			-- #else
			i(41818, {	-- Design: Accurate Twilight Opal (RECIPE!)
				crs = {
					28851,	-- Enraged Mammoth
					29402,	-- Ironwool Mammoth
					30448,	-- Plains Mammoth
					28379,	-- Shattertusk Mammoth
					30260,	-- Stoic Mammoth
				},
			}),
			i(41788, {	-- Design: Beaming Earthsiege Diamond (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41780, {	-- Design: Champion's Monarch Topaz (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41786, {	-- Design: Destructive Skyflare Diamond (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41777, {	-- Design: Etched Twilight Opal (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41785, {	-- Design: Glinting Twilight Opal (RECIPE!)
				timeline = { ADDED_3_0_3, REMOVED_4_0_3 },
			}),
			i(41789, {	-- Design: Inscribed Monarch Topaz (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41782, {	-- Design: Lightning Forest Emerald (RECIPE!)
				timeline = { ADDED_3_0_8, REMOVED_4_0_3 },
			}),
			i(41781, {	-- Design: Misty Forest Emerald (RECIPE!)
				timeline = { ADDED_3_0_8, REMOVED_4_0_3 },
			}),
			i(41783, {	-- Design: Purified Twilight Opal (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41778, {	-- Design: Resolute Monarch Topaz (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41784, {	-- Design: Sovereign Twilight Opal (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			i(41779, {	-- Design: Stalwart Monarch Topaz (RECIPE!)
				timeline = { ADDED_3_0_8, REMOVED_4_0_3 },
			}),
			i(41787, {	-- Design: Thundering Skyflare Diamond (RECIPE!)
				timeline = { ADDED_3_0_8 },
			}),
			-- #endif
		}),
		prof(TAILORING, {
			i(43876, {	-- A Guide to Northern Cloth Scavenging (RECIPE!)
				-- #if NOT ANYCLASSIC
				collectible = false,
				-- #endif
			}),
			-- #if AFTER 8.0.1
			i(39152),	-- Manual: Heavy Frostweave Bandage (RECIPE!)
			-- #endif
			i(42173),	-- Pattern: Blue Lumberjack Shirt (RECIPE!)
			i(42176),	-- Pattern: Blue Workman's Shirt (RECIPE!)
			i(42175),	-- Pattern: Green Lumberjack Shirt (RECIPE!)
			i(42172),	-- Pattern: Red Lumberjack Shirt (RECIPE!)
			i(42177),	-- Pattern: Red Workman's Shirt (RECIPE!)
			i(42178),	-- Pattern: Rustic Workman's Shirt (RECIPE!)
		}),
	}),
	filter(REAGENTS, {
		groups = appendAllGroups(
			-- Table of Content:
			-- 	Cloth + Silk
			-- 	Elemental reagents
			-- 	Clams
			-- 	Cooking reagents
			-- 	Other reagents
			-- _________________________________
			--
			-- 	Cloth + Silk:
			{
				i(33470, {
					description = FROSTWEAVE_CLOTH_IS_A_VERY_COMMON_DROP_FROM_DESCRIPTION
				}),
				i(42253, {	-- Iceweb Silk
					coords = {
						{ 40.4, 78.0, THE_STORM_PEAKS },	-- Crystalweb Cavern
						{ 37.0, 56.2, ZULDRAK },	-- Heb'Valok
						{ 47.6, 83.1, ZULDRAK },	-- Drak'Sotra Fields, southeast of.
					},
					crs = {
						15975,	-- Carrion Spinner
						29412,	-- Crystalweb Spitter
						29411,	-- Crystalweb Weaver
						15974,	-- Dread Creeper
						29461,	-- Icetip Crawler
						28342,	-- Trapdoor Ambusher
						28221,	-- Trapdoor Crawler
						15976,	-- Venom Stalker
					},
					maps = { NAXXRAMAS },
				}),
			},
			-- _________________________________
			--
			-- 	Elemental reagents:
			sharedData({	-- Air
				coords = {
					{ 75.0, 54.6, GRIZZLY_HILLS },	-- Dun Argol
					{ 73.9, 58.6, ZULDRAK },	-- Altar of Quetz'lun
					{ 67.0, 44.9, THE_STORM_PEAKS },	-- The Howling Hollow
					{ 28.5, 47.3, THE_STORM_PEAKS },	-- Snowdrift Plains
					{ 51.1, 77.3, WINTERGRASP },	-- Wintergrasp South
					{ 27.6, 33.4, SHOLAZAR_BASIN },	-- The Stormwright's Shelf
					{ 44.9, 8.6, BOREAN_TUNDRA },	-- Ruins of Eldra'nath
					{ 73.0, 31.8, BOREAN_TUNDRA },	-- Steam Springs
				},
				crs = {
					28784,	-- Altar Warden
					24879,	-- Arctic Cloud (Gas cloud)
					25415,	-- Enraged Tempest
					26407,	-- Lightning Sentry
					30184,	-- Scion of Storm
					24601,	-- Steam Rager
					28858,	-- Storm Revenant
					29624,	-- Stormrider
					30875,	-- Tempest Revenant
					30848,	-- Whispering Wind
				},
				description = MOST_OF_THE_GIVEN_MAPS_COORDINATES_AND_SOURCES_DESCRIPTION,
			}, {
				i(37700),	-- Crystallized Air
				i(35623, {	-- Eternal Air
					cost = { { "i", 37700, 10 } },	-- 10x Crystallized Air
				}),
			}),
			sharedData({	-- Earth
				coords = {
					{ 64.2, 23.3, GRIZZLY_HILLS },	-- Thor Modan
					{ 15.5, 77.6, ZULDRAK },	-- Ebon Watch, south of.
					{ 58.5, 45.6, ZULDRAK },	-- Zim'Rhuk
					{ 70.0, 59.2, THE_STORM_PEAKS },	-- Frostfield Lake
					{ 56.6, 41.7, WINTERGRASP },	-- Wintergrasp East
				},
				crs = {
					30160,	-- Brittle Revenant
					30849,	-- Chilled Earth Revenant
					30876,	-- Earthbound Revenant
					28597,	-- Guardian of Zim'Rhuk
					29436,	-- Icetouched Earthrager
					26284,	-- Runic Battle Golem
				},
				description = MOST_OF_THE_GIVEN_MAPS_COORDINATES_AND_SOURCES_DESCRIPTION,
				providers = {
					{ "o", 189978 },	-- Cobalt Deposit
					{ "o", 189979 },	-- Rich Cobalt Deposit
					{ "o", 189981 },	-- Rich Saronite Deposit
					{ "o", 189980 },	-- Saronite Deposit
				},
			}, {
				i(37701),	-- Crystallized Earth
				i(35624, {	-- Eternal Earth
					cost = { { "i", 37701, 10 } },	-- 10x Crystallized Earth
				}),
			}),
			sharedData({	-- Fire
				coords = {
					{ 48.7, 14.4, BOREAN_TUNDRA },	-- Charred Rise
					{ 84.0, 71.5, WINTERGRASP },	-- The Cauldron of Flames
					{ 62.5, 41.5, THE_STORM_PEAKS },	-- Frostfloe Deep
					{ 75.5, 63.2, THE_STORM_PEAKS },	-- Fjorn's Anvil
				},
				crs = {
					32522,	-- Cinder Cloud (Gas cloud)
					30873,	-- Flame Revenant
					25417,	-- Raging Boiler
					30847,	-- Raging Flame
					30387,	-- Seething Revenant
					32544,	-- Steam Cloud (Gas cloud)
					30450,	-- Wailing Winds
				},
				description = MOST_OF_THE_GIVEN_MAPS_COORDINATES_AND_SOURCES_DESCRIPTION,
			}, {
				i(37702),	-- Crystallized Fire
				i(36860, {	-- Eternal Fire
					cost = { { "i", 37702, 10 } },	-- 10x Crystallized Fire
				}),
			}),
			sharedData({	-- Life
				coords = {
					{ 54.0, 17.6, HOWLING_FJORD },	-- The Twisted Glade
					{ 44.0, 59.3, ZULDRAK },	-- Drak'Agal
					{ 9.5, 61.6, WINTERGRASP },	-- The Steppe of Life
					{ 48.9, 54.0, SHOLAZAR_BASIN },	-- River's Heart, north of.
					{ 44.3, 69.9, SHOLAZAR_BASIN },	-- River's Heart, southwest of.
				},
				crs = {
					30845,	-- Living Lasher
					34300,	-- Mature Lasher
					28323,	-- Mossy Rampager
					29036,	-- Servant of Freya
					23874,	-- Thornvine Creeper
				},
				description = MOST_OF_THE_GIVEN_MAPS_COORDINATES_AND_SOURCES_DESCRIPTION,
				providers = {
					{ "o", 191019 },	-- Adder's Tongue
					{ "o", 191303 },	-- Firethorn
					{ "o", 189973 },	-- Goldclover
					{ "o", 190172 },	-- Icethorn
					{ "o", 190171 },	-- Lichbloom
					{ "o", 190170 },	-- Talandra's Rose
					{ "o", 190169 },	-- Tiger Lily
				},
			}, {
				i(37704),	-- Crystallized Life
				i(35625, {	-- Eternal Life
					cost = { { "i", 37704, 10 } },	-- 10x Crystallized Life
				}),
			}),
			sharedData({	-- Shadow
				coords = {
					{ 74.6, 23.2, DRAGONBLIGHT },	-- Frostmourne Cavern
					{ 18.0, 56.0, WINTERGRASP },	-- The Forest of Shadows
				},
				crs = {
					27382,	-- Deathbringer Revenant
					30872,	-- Shadow Revenant
					30842,	-- Wandering Shadow
				},
				providers = {
					{ "o", 189981 },	-- Rich Saronite Deposit
					{ "o", 189980 },	-- Saronite Deposit
				},
				description = MOST_OF_THE_GIVEN_MAPS_COORDINATES_AND_SOURCES_DESCRIPTION,
			}, {
				i(37703),	-- Crystallized Shadow
				i(35627, {	-- Eternal Shadow
					cost = { { "i", 37703, 10 } },	-- 10x Crystallized Shadow
				}),
			}),
			sharedData({	-- Water
				coords = {
					{ 27.6, 33.4, SHOLAZAR_BASIN },	-- The Stormwright's Shelf
					{ 46.3, 13.4, BOREAN_TUNDRA },	-- Blistering Pool
					{ 49.6, 54.6, WINTERGRASP },	-- Wintergrasp
					{ 9.6, 56.8, DRAGONBLIGHT },	-- Coldwind Pass
					{ 40.1, 67.7, DRAGONBLIGHT },	-- Lake Indu'le
					{ 53.1, 20.0, DRAGONBLIGHT },	-- Coldwind Heights
					{ 67.3, 53.4, DRAGONBLIGHT },	-- The Mirror of Dawn
					{ 41.7, 62.2, THE_STORM_PEAKS },	-- The Frigid Tomb
					{ 42.0, 78.0, ZULDRAK },	-- Drak'Sotra Fields
					{ 54.0, 50.3, ZULDRAK },	-- Drak'Mabwa
					{ 65.3, 69.1, GRIZZLY_HILLS },	-- The Forgotten Overlook
					{ 61.3, 23.0, HOWLING_FJORD },	-- The Frozen Glade
				},
				crs = {
					28862,	-- Aqueous Spirit
					24879,	-- Arctic Cloud (Gas cloud)
					25419,	-- Boiling Spirit
					21223,	-- Corrupted Rager
					16570,	-- Crazed Water Spirit
					26316,	-- Crystalline Ice Elemental
					28411,	-- Frozen Earth
					25715,	-- Frozen Elemental
					30846,	-- Glacial Spirit
					23919,	-- Ice Elemental
					26283,	-- Ice Revenant
					29844,	-- Icebound Revenant
					24228,	-- Iceshard Elemental
					32544,	-- Steam Cloud (Gas cloud)
					30877,	-- Water Revenant
				},
				description = MOST_OF_THE_GIVEN_MAPS_COORDINATES_AND_SOURCES_DESCRIPTION,
				providers = {
					{ "o", 189978 },	-- Cobalt Deposit
					{ "o", 189979 },	-- Rich Cobalt Deposit
				},
			}, {
				i(37705),	-- Crystallized Water
				i(35622, {	-- Eternal Water
					cost = { { "i", 37705, 10 } },	-- 10x Crystallized Water
				}),
			}),
			{
			-- _________________________________
			--
			-- 	Clams:
				i(44700, {	-- Brooding Darkwater Clam
					coords = {
						{ 60.9, 50.6, BOREAN_TUNDRA },	-- The Flood Plain, southwest
						{ 66.6, 40.7, BOREAN_TUNDRA },	-- The Flood Plain, west
						{ 72.2, 44.5, BOREAN_TUNDRA },	-- The Flood Plain, central
						{ 79.0, 41.8, BOREAN_TUNDRA },	-- The Flood Plain, east
						{ 79.6, 31.9, BOREAN_TUNDRA },	-- The Flood Plain, northeast
						{ 40.2, 19.2, BOREAN_TUNDRA },	-- Winterfin Village
						{ 21.3, 28.8, HOWLING_FJORD },	-- Onslaught Harbour
						{ 8.2, 40.5, ICECROWN },	-- Onslaught Harbour
						{ 44.5, 36.6, SHOLAZAR_BASIN },	-- Mistwhisper Refuge
						{ 32.8, 74.9, SHOLAZAR_BASIN },	-- Sparktouched Haven
					},
					crs = {
						25686,	-- Gorloc Gibberer
						25699,	-- Gorloc Mud Splasher
						25687,	-- Gorloc Steam Belcher
						25685,	-- Gorloc Waddler
						28110,	-- Mistwhisper Oracle
						28109,	-- Mistwhisper Warrior
						23645,	-- Mur'ghoul Corrupter
						23644,	-- Mur'ghoul Flesheater
						29392,	-- Ravenous Jaws
						28112,	-- Sparktouched Oracle
						28111,	-- Sparktouched Warrior
						25216,	-- Winterfin Oracle
						25215,	-- Winterfin Shorestriker
						25217,	-- Winterfin Warrior
					},
					description = IS_A_RARE_DROP_FROM_WATER_CREATURES_LIKE_DESCRIPTION,
					groups = {
						i(36782),	-- Succulent Clam Meat
						i(36783),	-- Northsea Pearl
						i(36784),	-- Siren's Tear
					},
				}),
				i(36781, {	-- Darkwater Clam
					coords = {
						{ 60.9, 50.6, BOREAN_TUNDRA },	-- The Flood Plain, southwest
						{ 66.6, 40.7, BOREAN_TUNDRA },	-- The Flood Plain, west
						{ 72.2, 44.5, BOREAN_TUNDRA },	-- The Flood Plain, central
						{ 79.0, 41.8, BOREAN_TUNDRA },	-- The Flood Plain, east
						{ 79.6, 31.9, BOREAN_TUNDRA },	-- The Flood Plain, northeast
						{ 40.2, 19.2, BOREAN_TUNDRA },	-- Winterfin Village
						{ 21.3, 28.8, HOWLING_FJORD },	-- Onslaught Harbour
						{ 8.2, 40.5, ICECROWN },	-- Onslaught Harbour
						{ 44.5, 36.6, SHOLAZAR_BASIN },	-- Mistwhisper Refuge
						{ 32.8, 74.9, SHOLAZAR_BASIN },	-- Sparktouched Haven
					},
					crs = {
						25686,	-- Gorloc Gibberer
						25699,	-- Gorloc Mud Splasher
						25687,	-- Gorloc Steam Belcher
						25685,	-- Gorloc Waddler
						28110,	-- Mistwhisper Oracle
						28109,	-- Mistwhisper Warrior
						23645,	-- Mur'ghoul Corrupter
						23644,	-- Mur'ghoul Flesheater
						29392,	-- Ravenous Jaws
						28112,	-- Sparktouched Oracle
						28111,	-- Sparktouched Warrior
						25216,	-- Winterfin Oracle
						25215,	-- Winterfin Shorestriker
						25217,	-- Winterfin Warrior
					},
					description = IS_A_COMMON_DROP_FROM_WATER_CREATURES_LIKE_DESCRIPTION,
					groups = {
						i(36782),	-- Succulent Clam Meat
						i(36783),	-- Northsea Pearl
						i(36784),	-- Siren's Tear
					},
				}),
				-- i(45909),	-- Giant Darkwater Clam > Properly sourced in Crafted Items/Fishing.
			-- _________________________________
			--
			-- 	Cooking reagents:
				i(43013, {	-- Chilled Meat
					description = CAN_DROP_FROM_ANY_NORTHREND_BEASTS_DESCRIPTION,
				}),
				i(34736, {	-- Chunk o' Mammoth
					coords = {
						{ 82.2, 31.3, BOREAN_TUNDRA },	-- Transborea
						{ 55.6, 31.9, BOREAN_TUNDRA },	-- Coldrock Quarry, east of.
						{ 65.5, 38.1, DRAGONBLIGHT },	-- The Dragon Wastes
						{ 52.0, 42.3, SHOLAZAR_BASIN },	-- THe Glimmering Pillar, southeast of.
						{ 64.5, 45.25, THE_STORM_PEAKS },	-- Plain of Echoes
						{ 58.0, 62.0, THE_STORM_PEAKS },	-- Valley of Ancient Winters
						{ 34.7, 84.9, THE_STORM_PEAKS },	-- Snowblind Hills
					},
					crs = {
						26272,	-- Emaciated Mammoth
						26271,	-- Emaciated Mammoth Bull
						26273,	-- Emaciated Mammoth Calf
						29402,	-- Ironwool Mammoth
						24613,	-- Mammoth Calf
						30448,	-- Plains Mammoth
						25452,	-- Scourged Mammoth
						28380,	-- Shattertusk Bull
						28381,	-- Shattertusk Calf
						28379,	-- Shattertusk Mammoth
						30260,	-- Stoic Mammoth
						24614,	-- Wooly Mammoth
						25743,	-- Wooly Mammoth Bull
					},
				}),
				i(43501, {	-- Northern Egg
					coords = {
						{ 59.0, 26.3, BOREAN_TUNDRA },	-- Scalding Pools
						{ 82.9, 36.4, BOREAN_TUNDRA },	-- Transborea
						{ 37.9, 60.6, GRIZZLY_HILLS },	-- Amberpine Lodge, east of.
						{ 58.3, 28.1, SHOLAZAR_BASIN },	-- The Bonefields
						{ 17.1, 58.5, ZULDRAK },	-- Thrym's End
					},
					crs = {
						26483,	-- Carrion Condor
						26174,	-- Dragonbone Condor
						27244,	-- Emerald Skytalon
						29044,	-- Goretalon Matriarch
						28004,	-- Goretalon Roc
						26369,	-- Imperial Eagle
						25748,	-- Oil-covered Hawk
						25817,	-- Oiled Fledgeling
						29453,	-- Vargul Plaguetalon
					},
					maps = { DRAGONBLIGHT },
				}),
				i(43012, {	-- Rhino Meat
					coords = {
						{ 44.7, 42.4, BOREAN_TUNDRA },	-- Amber Ledge, south of.
						{ 46.2, 72.7, BOREAN_TUNDRA },	-- Riplash Strand, north of.
						{ 26.7, 51.7, SHOLAZAR_BASIN },	-- The Suntouched Pillar, west of.
						{ 43.4, 58.6, THE_STORM_PEAKS },	-- The Foot Steppes
						{ 65.0, 43.0, THE_STORM_PEAKS },	-- Plain of Echoes
					},
					crs = {
						30445,	-- Ice Steppe Bull
						29469,	-- Ice Steppe Rhino
						30447,	-- Romping Rhino
						28009,	-- Shardhorn Rhino
						25489,	-- Wooly Rhino Bull
						25488,	-- Wooly Rhino Calf
						25487,	-- Wooly Rhino Matriarch
					},
				}),
				i(43009, {	-- Shoveltusk Flank
					crs = {
						24681,	-- Island Shoveltusk
						23690,	-- Shoveltusk
						24791,	-- Shoveltusk Calf
						29479,	-- Shoveltusk Forager
						23691,	-- Shoveltusk Stag
						29486,	-- Tamed Shoveltusk
						29487,	-- Wild Shoveltusk
					},
					maps = { HOWLING_FJORD },
				}),
				-- i(36782),	-- Succulent Clam Meat > Properly sourced under Clams listed above.
				i(43011, {	-- Worg Haunch
					coords = {
						{ 39.5, 71.8, BOREAN_TUNDRA },	-- Bloodspore Plains
						{ 48.7, 47.8, BOREAN_TUNDRA },	-- Warsong Hold, northeast of.
						{ 73.3, 32.9, GRIZZLY_HILLS },	-- Harkor's Camp, north of.
						{ 24.6, 50.3, GRIZZLY_HILLS },	-- Vordrassil's Tears, southwest of.
						{ 28.6, 6.3, GRIZZLY_HILLS },	-- Rivenwood
						{ 32.9, 3.55, HOWLING_FJORD },	-- Steel Gate, south of.
						{ 74.8, 33.4, HOWLING_FJORD },	-- Bleeding Vale
						{ 47.1, 54.9, THE_STORM_PEAKS },	-- Gimorek's Den
					},
					crs = {
						30164,	-- Cavedweller Wolf
						27408,	-- Duskhowl Prowler
						24026,	-- Fanggore Wolf
						26592,	-- Greymist Hunter
						25675,	-- Tundra Wolf
						24517,	-- Varg
						24128,	-- Wild Worg
					},
				}),
				i(43010, {	-- Worm Meat
					coords = {
						{ 82.2, 31.3, BOREAN_TUNDRA },	-- Transborea
						{ 57.3, 12.3, DRAGONBLIGHT },	-- The Crystal Vice
						{ 51.3, 23.9, DRAGONBLIGHT },	-- The Dragon Wastes
						{ 55.9, 64.2, THE_STORM_PEAKS },	-- Hibernal Cavern
						{ 47.1, 54.9, THE_STORM_PEAKS },	-- Gimorek's Den
						{ 27.6, 46.7, THE_STORM_PEAKS },	-- Snowdrift Plains
					},
					crs = {
						26293,	-- Hulking Jormungar
						26358,	-- Ice Heart Jormungar Feeder
						26359,	-- Ice Heart Jormungar Spawn
						30148,	-- Infesting Jormungar
						26467,	-- Jormungar Tunneler
						30291,	-- Ravenous Jormungar
						30422,	-- Roaming Jormungar
						29390,	-- Snowdrift Jormungar
						25454,	-- Tundra Crawler
					},
				}),
			-- __________________________________
			--
			-- Other reagents:
				i(43102, {	-- Frozen Orb
					description = HAS_A_CHANCE_TO_DROP_FROM_THE_LAST_DESCRIPTION,
				}),
			}
		),
	}),
})));
