-----------------------------------------------------
--       W O R L D   D R O P S   M O D U L E       --
-----------------------------------------------------

-- Descriptions used by this file.
local DROPS_OFF_HIGH_LEVEL_MOBS_IN_PANDARIA_INSTANCES_DESCRIPTION = createLocalizationString({
	readable = "Drops off high level mobs in Pandaria instances and Timeless Isle.",
	constant = "DROPS_OFF_HIGH_LEVEL_MOBS_IN_PANDARIA_INSTANCES_DESCRIPTION",
	export = true,
	text = {
		en = "Drops off high level mobs in Pandaria instances and Timeless Isle.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由潘达利亚副本和永恒岛上的高等级怪物掉落。",
		-- TODO: tw = "",
	},
});
local REQUIRES_MAXED_PANDARIA_LEATHERWORKING_SKILL_TO_DROP_DESCRIPTION = createLocalizationString({
	readable = "Requires maxed Pandaria leatherworking skill to drop.",
	constant = "REQUIRES_MAXED_PANDARIA_LEATHERWORKING_SKILL_TO_DROP_DESCRIPTION",
	export = true,
	text = {
		en = "Requires maxed Pandaria leatherworking skill to drop.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "需要满级潘达利亚制皮技能才会掉落。",
		-- TODO: tw = "",
	},
});
local PINK_TURNIP_DROPS_OFF_ANY_YAUNGOL_IN_PANDARIA_DESCRIPTION = createLocalizationString({
	readable = "Pink Turnip drops off any Yaungol in Pandaria. Located mostly in Kun-Lai Summit and Tow...",
	constant = "PINK_TURNIP_DROPS_OFF_ANY_YAUNGOL_IN_PANDARIA_DESCRIPTION",
	export = true,
	text = {
		en = "Pink Turnip drops off any Yaungol in Pandaria. Located mostly in Kun-Lai Summit and Townlong Steppes.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "潘达利亚的任何野牛人都会掉落粉色芜菁。它们主要分布在昆莱山和螳螂高原。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_JINYU_SPRITES_OR_ZANDALARI_LOCATED_IN_DESCRIPTION = createLocalizationString({
	readable = "Drops from Jinyu, Sprites or Zandalari. Located in almost every zone.",
	constant = "DROPS_FROM_JINYU_SPRITES_OR_ZANDALARI_LOCATED_IN_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Jinyu, Sprites or Zandalari. Located in almost every zone.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由锦鱼人、小精灵或赞达拉巨魔掉落。几乎每个区域都有分布。",
		-- TODO: tw = "",
	},
});

root(ROOTS.WorldDrops, applyclassicphase(MOP_PHASE_ONE, expansion(EXPANSION.MOP, {
	n(SETS, {
		i(82139),	-- Brewer's Cord
		i(82140),	-- Brewer's Cowl
		i(82141),	-- Brewer's Handwraps
		i(82142),	-- Brewer's Leggings
		i(82143),	-- Brewer's Robe
		i(82144),	-- Brewer's Sandals
		i(82145),	-- Brewer's Shoulderpads
		i(82146),	-- Brewer's Wristwraps
		i(82067),	-- Brick Breastplate
		i(82068),	-- Brick Gauntlets
		i(82069),	-- Brick Girdle
		i(82070),	-- Brick Helm
		i(82071),	-- Brick Legplates
		i(82072),	-- Brick Pauldrons
		i(82073),	-- Brick Sabatons
		i(82075),	-- Brick Vambraces
		i(82084),	-- Growing Cord
		i(82085),	-- Growing Cowl
		i(82086),	-- Growing Handwraps
		i(82087),	-- Growing Leggings
		i(82088),	-- Growing Robe
		i(82089),	-- Growing Sandals
		i(82090),	-- Growing Shoulderpads
		i(82091),	-- Growing Wristwraps
		i(82232),	-- Highpeak Breastplate
		i(82233),	-- Highpeak Gauntlets
		i(82234),	-- Highpeak Girdle
		i(82235),	-- Highpeak Helm
		i(82236),	-- Highpeak Legplates
		i(82237),	-- Highpeak Pauldrons
		i(82238),	-- Highpeak Sabatons
		i(82240),	-- Highpeak Vambraces
		i(82122),	-- Miner Breastplate
		i(82123),	-- Miner Gauntlets
		i(82124),	-- Miner Girdle
		i(82125),	-- Miner Helm
		i(82126),	-- Miner Legplates
		i(82127),	-- Miner Pauldrons
		i(82128),	-- Miner Sabatons
		i(82130),	-- Miner Vambraces
		i(82186),	-- Mountain Belt
		i(82187),	-- Mountain Bracers
		i(82188),	-- Mountain Gauntlets
		i(82189),	-- Mountain Greaves
		i(82190),	-- Mountain Helm
		i(82191),	-- Mountain Legguards
		i(82192),	-- Mountain Spaulders
		i(82193),	-- Mountain Vest
		i(82092),	-- Mushan Hide Bindings
		i(82093),	-- Mushan Hide Boots
		i(82094),	-- Mushan Hide Britches
		i(82095),	-- Mushan Hide Gloves
		i(82096),	-- Mushan Hide Hood
		i(82097),	-- Mushan Hide Jerkin
		i(82098),	-- Mushan Hide Shoulders
		i(82099),	-- Mushan Hide Waistband
		i(82029),	-- Reed Cord
		i(82030),	-- Reed Cowl
		i(82031),	-- Reed Handwraps
		i(82032),	-- Reed Leggings
		i(82033),	-- Reed Robe
		i(82034),	-- Reed Sandals
		i(82035),	-- Reed Shoulderpads
		i(82036),	-- Reed Wristwraps
		i(81982),	-- Saurok Belt
		i(81989),	-- Saurok Bracers
		i(81986),	-- Saurok Gauntlets
		i(81987),	-- Saurok Greaves
		i(81985),	-- Saurok Helm
		i(81984),	-- Saurok Legguards
		i(81983),	-- Saurok Spaulders
		i(81988),	-- Saurok Vest
		i(81981),	-- Silent Bindings
		i(81979),	-- Silent Boots
		i(81976),	-- Silent Britches
		i(81978),	-- Silent Gloves
		i(81977),	-- Silent Hood
		i(81980),	-- Silent Jerkin
		i(81975),	-- Silent Shoulders
		i(81974),	-- Silent Waistband
		i(82076),	-- Snake Belt
		i(82077),	-- Snake Bracers
		i(82078),	-- Snake Gauntlets
		i(82079),	-- Snake Greaves
		i(82080),	-- Snake Helm
		i(82081),	-- Snake Legguards
		i(82082),	-- Snake Spaulders
		i(82083),	-- Snake Vest
		i(82177),	-- Snowy Breastplate
		i(82178),	-- Snowy Gauntlets
		i(82179),	-- Snowy Girdle
		i(82180),	-- Snowy Helm
		i(82181),	-- Snowy Legplates
		i(82182),	-- Snowy Pauldrons
		i(82183),	-- Snowy Sabatons
		i(82185),	-- Snowy Vambraces
		i(82021),	-- Steppe Belt
		i(82022),	-- Steppe Bracers
		i(82023),	-- Steppe Gauntlets
		i(82024),	-- Steppe Greaves
		i(82025),	-- Steppe Helm
		i(82026),	-- Steppe Legguards
		i(82027),	-- Steppe Spaulders
		i(82028),	-- Steppe Vest
		i(81966),	-- Stitched Cord
		i(81969),	-- Stitched Cowl
		i(81970),	-- Stitched Handwraps
		i(81968),	-- Stitched Leggings
		i(81972),	-- Stitched Robe
		i(81971),	-- Stitched Sandals
		i(81967),	-- Stitched Shoulderpads
		i(81973),	-- Stitched Wristwraps
		i(82147),	-- Swamp Bindings
		i(82148),	-- Swamp Boots
		i(82149),	-- Swamp Britches
		i(82150),	-- Swamp Gloves
		i(82151),	-- Swamp Hood
		i(82152),	-- Swamp Jerkin
		i(82153),	-- Swamp Shoulders
		i(82154),	-- Swamp Waistband
		i(82287),	-- Temple Breastplate
		i(82288),	-- Temple Gauntlets
		i(82289),	-- Temple Girdle
		i(82290),	-- Temple Helm
		i(82291),	-- Temple Legplates
		i(82292),	-- Temple Pauldrons
		i(82293),	-- Temple Sabatons
		i(82295),	-- Temple Vambraces
		i(82202),	-- Thresher Bindings
		i(82203),	-- Thresher Boots
		i(82204),	-- Thresher Britches
		i(82205),	-- Thresher Gloves
		i(82206),	-- Thresher Hood
		i(82207),	-- Thresher Jerkin
		i(82208),	-- Thresher Shoulders
		i(82209),	-- Thresher Waistband
		i(82194),	-- Trellised Cord
		i(82195),	-- Trellised Cowl
		i(82196),	-- Trellised Handwraps
		i(82197),	-- Trellised Leggings
		i(82198),	-- Trellised Robe
		i(82199),	-- Trellised Sandals
		i(82200),	-- Trellised Shoulderpads
		i(82201),	-- Trellised Wristwraps
		i(82257),	-- Vine Bindings
		i(82258),	-- Vine Boots
		i(82259),	-- Vine Britches
		i(82260),	-- Vine Gloves
		i(82261),	-- Vine Hood
		i(82262),	-- Vine Jerkin
		i(82263),	-- Vine Shoulders
		i(82264),	-- Vine Waistband
		i(81996),	-- Wall Breastplate
		i(81994),	-- Wall Gauntlets
		i(81990),	-- Wall Girdle
		i(81993),	-- Wall Helm
		i(81992),	-- Wall Legplates
		i(81991),	-- Wall Pauldrons
		i(81995),	-- Wall Sabatons
		i(81997),	-- Wall Vambraces
		i(82249),	-- Waterfall Cord
		i(82250),	-- Waterfall Cowl
		i(82251),	-- Waterfall Handwraps
		i(82252),	-- Waterfall Leggings
		i(82253),	-- Waterfall Robe
		i(82254),	-- Waterfall Sandals
		i(82255),	-- Waterfall Shoulderpads
		i(82256),	-- Waterfall Wristwraps
		i(82037),	-- Whisper Bindings
		i(82038),	-- Whisper Boots
		i(82039),	-- Whisper Britches
		i(82040),	-- Whisper Gloves
		i(82041),	-- Whisper Hood
		i(82042),	-- Whisper Jerkin
		i(82043),	-- Whisper Shoulders
		i(82044),	-- Whisper Waistband
		i(82131),	-- Willow Belt
		i(82132),	-- Willow Bracers
		i(82133),	-- Willow Gauntlets
		i(82134),	-- Willow Greaves
		i(82135),	-- Willow Helm
		i(82136),	-- Willow Legguards
		i(82137),	-- Willow Spaulders
		i(82138),	-- Willow Vest
		i(82241),	-- Yak Belt
		i(82242),	-- Yak Bracers
		i(82243),	-- Yak Gauntlets
		i(82244),	-- Yak Greaves
		i(82245),	-- Yak Helm
		i(82246),	-- Yak Legguards
		i(82247),	-- Yak Spaulders
		i(82248),	-- Yak Vest
	}),
	n(ARMOR, {
		n(HEAD, {
			i(90774),	-- Vermin-Gnawed Hat
			i(90744),	-- Scruffy Cloth Hat
			i(90742),	-- Shabby Leather Helmet
			i(90775),	-- Mudsoaked Leather Helmet
			i(90741),	-- Inferior Mail Circlet
			i(90776),	-- Moist Mail Circlet
			i(90773),	-- Slipshod Plate Helmet
			i(90743),	-- Dingy Plate Helmet
			i(87450),	-- Hood of Alchemical Vapors
			i(87451),	-- Helm of Elemental Binding
			i(87452),	-- Zom's Misty Hood
			i(87453),	-- Endwyn's Toothy Visage
			i(87454),	-- Light-Sealed Casque
			i(87455),	-- Davidian's All-Seeing Eyes
			i(87456),	-- Hexu's Amplifying Helm
			i(90573),	-- Wang's Unshakable Smile
		}),
		filter(NECK_F, {
			i(82225),	-- Bejeweled Amulet
			i(90582),	-- Buc-Zakai Memento
			i(87473),	-- Necklace of the Eternal Watch
			i(90583),	-- Don Guerrero's Glorious Choker
			i(90590),	-- Dorian's Necklace of Burgeoning Dreams
			i(82060),	-- Gemmed Amulet
			i(82170),	-- Grummle Amulet
			i(82280),	-- Immaculate Amulet
			i(82007),	-- Intricate Amulet
			i(82115),	-- Shamanic Amulet
			i(87468),	-- Shiny Hozen Rock Holder
			i(87469),	-- Astrylian's Cheerful Charm
		}),
		n(SHOULDER, {
			i(90785),	-- Vermin-Gnawed Cloth Shoulderpads
			i(90767),	-- Scruffy Cloth Shoulderpads
			i(90766),	-- Shabby Shoulderpads
			i(90798),	-- Mudsoaked Shoulderpads
			i(90756),	-- Inferior Mail Shoulderpads
			i(90779),	-- Moist Mail Shoulderpads
			i(90802),	-- Slipshod Plate Shoulderpads
			i(90750),	-- Dingy Plate Shoulderpads
			i(87489),	-- Fletcher's Sharpening Shoulders
			i(87490),	-- Orb-Bound Shoulders
			i(87491),	-- Spaulders of Five Rings
			i(87492),	-- Mantle of Bestial Force
			i(87493),	-- Enokian Growth Shoulderguards
			i(87494),	-- Shoulderguards of Honest Labor
			i(90576),	-- Spaulders of the Scorned
		}),
		n(BACK, {
			i(82017),	-- Intricate Cloak
			i(82061),	-- Gemmed Cloak
			i(82116),	-- Shamanic Cloak
			i(82171),	-- Grummle Cloak
			i(82226),	-- Bejeweled Cloak
			i(82281),	-- Immaculate Cloak
			i(87427),	-- Blade-Dulling Greatcloak
			i(87428),	-- Aquino's Cloak of Unity
			i(87429),	-- Drape of Flowing Gauze
			i(87430),	-- Brilliant Cloak of Wu the Younger
			i(87431),	-- Roffle's Flowing Raiment
			i(90578),	-- Zom's Rain-Stained Cloak
			i(90580),	-- Cristof's Crushing Cloak
			i(90586),	-- Dory's Pageantry
			i(90589),	-- Dirl's Drafty Drape
		}),
		n(CHEST, {
			i(90786),	-- Vermin-Gnawed Cloth Vest
			i(90768),	-- Scruffy Cloth Vest
			i(90769),	-- Shabby Armor
			i(90796),	-- Mudsoaked Armor
			i(90780),	-- Moist Mail Armor
			i(90745),	-- Inferior Mail Armor
			i(90751),	-- Dingy Plate Chestpiece
			i(90799),	-- Slipshod Plate Chestpiece
			i(87424),	-- Cryptwarden's Breastplate
			i(87425),	-- Chestguard of the Solicitious Pandaren
			i(87426),	-- Deathspite Breastplate
			i(87484),	-- Robes of the Quiet Isle
			i(87485),	-- Robes of Forgone Hope
			i(90577),	-- Boblet's Bouncing Hauberk
			i(90585),	-- Vulajin's Vicious Breastplate
			i(90587),	-- Natli's Fireheart Robe
		}),
		n(WRIST, {
			i(90759),	-- Scruffy Cloth Bracers
			i(90793),	-- Vermin-Gnawed Cloth Bracers
			i(90763),	-- Shabby Bracers
			i(90790),	-- Mudsoaked Bracers
			i(90753),	-- Inferior Mail Bracers
			i(90803),	-- Moist Mail Bracers
			i(90749),	-- Dingy Plate Bracers
			i(90782),	-- Slipshod Plate Bracers
			i(87517),	-- Bracers of Rolling Fields
			i(87518),	-- Bracers of the Neux Dawn
			i(87519),	-- Misty Morning Wristguards
			i(87520),	-- Glowing Wind Bracers
			i(87521),	-- Zoid's Scorched Bracers
		}),
		n(HANDS, {
			i(90771),	-- Dingy Plate Gloves
			i(90754),	-- Inferior Mail Gloves
			i(90804),	-- Moist Mail Gloves
			i(90760),	-- Scruffy Cloth Gloves
			i(90783),	-- Vermin-Gnawed Cloth Gloves
			i(90764),	-- Shabby Gloves
			i(90791),	-- Mudsoaked Gloves
			i(90800),	-- Slipshod Plate Gloves
			i(87443),	-- Syrio's Gloves of Tutelage
			i(87444),	-- Wind-Kissed Handwraps
			i(87445),	-- Gauntlets of Blurring Fingers
			i(87446),	-- Gauntlets of the Solemn Charge
			i(87447),	-- Toad-Slime Gloves
			i(87448),	-- Toremu's Crackling Grips
			i(87449),	-- Errick's Woundbinder Gauntlets
			i(90574),	-- Etoshia's Elegant Gloves
			i(90588),	-- Rittsyn's Ruinblasters
		}),
		n(WAIST, {
			i(90746),	-- Inferior Mail Belt
			i(90757),	-- Scruffy Cloth Belt
			i(90777),	-- Vermin-Gnawed Cloth Belt
			i(90788),	-- Mudsoaked Belt
			i(90770),	-- Shabby Belt
			i(90781),	-- Moist Mail Belt
			i(90787),	-- Slipshod Plate Belt
			i(90747),	-- Dingy Plate Belt
			i(87501),	-- Unbreakable Waistplate
			i(87502),	-- Repression Belt
			i(87503),	-- Repin's Ammo-Laden Belt
			i(87504),	-- Waistguard of Flaming Words
			i(87505),	-- Spirit-Speaking Belt
			i(87506),	-- Cheng's Irrepressible Girdle
			i(87507),	-- Melador's Mercurial Wrap
		}),
		n(LEGS, {
			i(90784),	-- Vermin-Gnawed Cloth Pants
			i(90761),	-- Scruffy Cloth Pants
			i(90765),	-- Shabby Pants
			i(90795),	-- Mudsoaked Pants
			i(90778),	-- Moist Mail Pants
			i(90755),	-- Inferior Mail Pants
			i(90772),	-- Dingy Plate Pants
			i(90801),	-- Slipshod Plate Pants
			i(87459),	-- Dills' Primal Leggings
			i(87460),	-- Legplates of the Wandering Warrior
			i(87461),	-- Greatheart Pants
			i(87462),	-- Leggings of Perfect Balance
			i(87463),	-- Very Manly Leggings
			i(87464),	-- Leggings of the Scorched Man
			i(90570),	-- Legguards of Sleeting Arrows
			i(90572),	-- Kilt of Pandaren Promises
			i(90579),	-- Legplates of Durable Dreams
		}),
		n(FEET, {
			i(90758),	-- Scruffy Cloth Boots
			i(90792),	-- Vermin-Gnawed Cloth Boots
			i(90762),	-- Shabby Boots
			i(90789),	-- Mudsoaked Boots
			i(90752),	-- Inferior Mail Boots
			i(90794),	-- Moist Mail Boots
			i(90748),	-- Dingy Plate Boots
			i(90797),	-- Slipshod Plate Boots
			i(87432),	-- Tesslah's Ticking Treads
			i(87433),	-- Blackfooted Greatboots
			i(87434),	-- Sandals of Sympathetic Healing
			i(87435),	-- Treads of Exotic Mastery
			i(87436),	-- Sollerets of Immovability
			i(87695),	-- Treads of Edward the Odd
		}),
		filter(FINGER_F, {
			i(87437),	-- Anaxo's Multi-Layered Seal
			i(87440),	-- Band of Pricking Needles
			i(82228),	-- Bejeweled Ring
			i(82063),	-- Gemmed Ring
			i(82173),	-- Grummle Ring
			i(82283),	-- Immaculate Ring
			i(82005),	-- Intricate Ring
			i(90581),	-- Jan-Ho's Unwavering Seal
			i(90584),	-- Perculia's Peculiar Signet
			i(90591),	-- Ring of the Shipwrecked Prince
			i(82118),	-- Shamanic Ring
			i(87442),	-- Signet of the Scorned
		}),
		filter(TRINKET_F, {
			i(87497),	-- Core of Decency
			i(87500),	-- Brooch of Munificent Deeds
			i(87496),	-- Daelo's Final Words
			i(87495),	-- Gerp's Perfect Arrow
			i(87499),	-- Grakl's Gleaming Talisman
			i(87498),	-- Spiritwhisper Conch
		}),
	}),
	n(WEAPONS, {
		filter(ONE_HANDED_AXES, {
			i(90807),	-- Corroded Timber Axe
			i(82020),	-- Polished Axe
			i(82045),	-- Bronzed Axe
			i(82100),	-- Barbarian Axe
			i(82155),	-- Rigid Axe
			i(82210),	-- Inlaid Axe
			i(82265),	-- Engraved Axe
			i(87513),	-- Axe of the Iron Price
			i(87516),	-- Scalebreaker Axe
		}),
		filter(TWO_HANDED_AXES, {
			i(90812),	-- Salt-Scored Cleaver
			i(82019),	-- Polished Broadaxe
			i(82047),	-- Bronzed Broadaxe
			i(82102),	-- Barbarian Broadaxe
			i(82157),	-- Rigid Broadaxe
			i(82212),	-- Inlaid Broadaxe
			i(82267),	-- Engraved Broadaxe
			i(87421),	-- Fellworth's Repetitive Greataxe
		}),
		filter(BOWS, {
			i(90809),	-- Knog's Bow of Clumsiness
			i(82018),	-- Polished Bow
			i(82046),	-- Bronzed Bow
			i(82101),	-- Barbarian Bow
			i(82156),	-- Rigid Bow
			i(82211),	-- Inlaid Bow
			i(82266),	-- Engraved Bow
			i(87474),	-- Ennadee's Twirling Longbow
		}),
		filter(CROSSBOWS, {
			i(82016),	-- Polished Crossbow
			i(82048),	-- Bronzed Crossbow
			i(82103),	-- Barbarian Crossbow
			i(82158),	-- Rigid Crossbow
			i(82213),	-- Inlaid Crossbow
			i(82268),	-- Engraved Crossbow
		}),
		filter(DAGGERS, {
			i(90811),	-- Battered Shiv
			i(82003),	-- Intricate Spellblade
			i(82015),	-- Polished Dagger
			i(82049),	-- Bronzed Dagger
			i(82065),	-- Gemmed Spellblade
			i(82104),	-- Barbarian Dagger
			i(82120),	-- Shamanic Spellblade
			i(82159),	-- Rigid Dagger
			i(82175),	-- Grummle Spellblade
			i(82214),	-- Inlaid Dagger
			i(82230),	-- Bejeweled Spellblade
			i(82269),	-- Engraved Dagger
			i(82285),	-- Immaculate Spellblade
			i(87467),	-- Ravenclaw Harbinger
			i(87508),	-- Lhakaz's Missing Ribspreader
			i(87514),	-- Sharpened Multi-Prong Dagger
		}),
		filter(FIST_WEAPONS, {
			i(82013),	-- Polished Knuckles
			i(82054),	-- Bronzed Knuckles
			i(82109),	-- Barbarian Knuckles
			i(82164),	-- Rigid Knuckles
			i(82219),	-- Inlaid Knuckles
			i(82274),	-- Engraved Knuckles
			i(87509),	-- Fist of Fate
		}),
		filter(GUNS, {
			i(90808),	-- Bent-Barrel Rifle
			i(82012),	-- Polished Gun
			i(82051),	-- Bronzed Gun
			i(82106),	-- Barbarian Gun
			i(82161),	-- Rigid Gun
			i(82216),	-- Inlaid Gun
			i(82271),	-- Engraved Gun
			i(87476),	-- Wall Guardian's Longrifle
			i(87477),	-- Penate's Penance-Procuring Pistol
		}),
		filter(HELD_IN_OFF_HAND, {
			i(82010),	-- Intricate Crystal
			i(82062),	-- Gemmed Crystal
			i(82117),	-- Shamanic Crystal
			i(82172),	-- Grummle Crystal
			i(82227),	-- Bejeweled Crystal
			i(82282),	-- Immaculate Crystal
			i(87457),	-- Record of Mysterious Deeds
			i(87458),	-- Bone-Inlaid Fan
			i(90571),	-- Scroll of Whispered Secrets
		}),
		filter(ONE_HANDED_MACES, {
			i(90810),	-- Fireblackened Mace
			i(82009),	-- Polished Mace
			i(82011),	-- Intricate Scepter
			i(82055),	-- Bronzed Mace
			i(82064),	-- Gemmed Scepter
			i(82110),	-- Barbarian Mace
			i(82119),	-- Shamanic Scepter
			i(82165),	-- Rigid Mace
			i(82174),	-- Grummle Scepter
			i(82220),	-- Inlaid Mace
			i(82229),	-- Bejeweled Scepter
			i(82275),	-- Engraved Mace
			i(82284),	-- Immaculate Scepter
			i(87465),	-- Solianti's Insect Smasher
			i(87512),	-- Porter's Tooth-Marked Mace
			i(87515),	-- Ced's Crusher
		}),
		filter(TWO_HANDED_MACES, {
			i(90814),	-- Fractured War Mace
			i(82008),	-- Polished Hammer
			i(82052),	-- Bronzed Hammer
			i(82107),	-- Barbarian Hammer
			i(82162),	-- Rigid Hammer
			i(82217),	-- Inlaid Hammer
			i(82272),	-- Engraved Hammer
			i(87418),	-- Lerah's Ribsmasher
		}),
		filter(POLEARMS, {
			i(82006),	-- Polished Spear
			i(82056),	-- Bronzed Spear
			i(82111),	-- Barbarian Spear
			i(82166),	-- Rigid Spear
			i(82221),	-- Inlaid Spear
			i(82276),	-- Engraved Spear
			i(87420),	-- Ritter's Rat Render
		}),
		filter(SHIELDS, {
			i(82004),	-- Wall Shield
			i(82074),	-- Brick Shield
			i(82129),	-- Miner Shield
			i(82184),	-- Snowy Shield
			i(82239),	-- Highpeak Shield
			i(82294),	-- Temple Shield
			i(87486),	-- Skyrider's Shining Shield
			i(87487),	-- Turpster's Sonorous Shield
			i(87488),	-- Don Carlos' Drifting Shield
			i(90575),	-- Sutiru's Brazen Bulwark
		}),
		filter(STAVES, {
			i(90805),	-- Robble's Stabilized Staff
			i(82002),	-- Polished Staff
			i(82014),	-- Polished Staff
			i(82057),	-- Bronzed Staff
			i(82058),	-- Bronzed Staff
			i(82112),	-- Barbarian Staff
			i(82113),	-- Barbarian Staff
			i(82167),	-- Rigid Staff
			i(82168),	-- Rigid Staff
			i(82222),	-- Inlaid Staff
			i(82223),	-- Inlaid Staff
			i(82277),	-- Engraved Staff
			i(82278),	-- Engraved Staff
			i(87417),	-- Staff of Broken Hopes
			i(87419),	-- Kaleiki's Lost Training Staff
			i(87422),	-- Matsuba's Breadmaker
		}),
		filter(ONE_HANDED_SWORDS, {
			i(90806),	-- Rusted Blade
			i(82001),	-- Polished Sword
			i(82059),	-- Bronzed Sword
			i(82114),	-- Barbarian Sword
			i(82169),	-- Rigid Sword
			i(82224),	-- Inlaid Sword
			i(82279),	-- Engraved Sword
			i(87466),	-- Ritualistic Sickle
			i(87510),	-- Buc-Zakai Bugslicer
			i(87511),	-- Horrifying Meatsaw
		}),
		filter(TWO_HANDED_SWORDS, {
			i(90813),	-- Salt-Scored Greatsword
			i(82000),	-- Polished Greatsword
			i(82050),	-- Bronzed Greatsword
			i(82105),	-- Barbarian Greatsword
			i(82160),	-- Rigid Greatsword
			i(82215),	-- Inlaid Greatsword
			i(82270),	-- Engraved Greatsword
			i(87423),	-- Bjam's Door-Breaker
		}),
		filter(WANDS, {
			i(81998),	-- Intricate Wand
			i(82066),	-- Gemmed Wand
			i(82121),	-- Shamanic Wand
			i(82176),	-- Grummle Wand
			i(82231),	-- Bejeweled Wand
			i(82286),	-- Immaculate Wand
			i(87475),	-- Wand of Stultifying Smoke
			i(87478),	-- Wand of the Exiled Path
		}),
	}),
	filter(RECIPES, {
		prof(BLACKSMITHING, {
			applyclassicphase(MOP_PHASE_SIEGE_OF_ORGRIMMAR, TempForceMisc(i(100865, {	-- Plans: Balanced Trillium Ingot and Its Uses (RECIPE!)
				timeline = { ADDED_5_4_0 },
				groups = {
					r(146921),	-- Accelerated Balanced Trillium Ingot (RECIPE!)
					r(143255),	-- Balanced Trillium Ingot (RECIPE!)
				},
			}))),
		}),
		prof(ENGINEERING, {
			applyclassicphase(MOP_PHASE_SIEGE_OF_ORGRIMMAR, TempForceMisc(i(100910, {	-- Schematic: Chief Engineer Jard's Journal
				timeline = { ADDED_5_4_0 },
				groups = {
					r(139197),	-- Advanced Refrigeration Unit
					r(139176),	-- Jard's Peculiar Energy Source
					r(139196),	-- Pierre
					r(143714),	-- Rascal-Bot
					r(139192),	-- Sky Golem
				},
			}))),
			applyclassicphase(MOP_PHASE_ESCALATION, TempForceMisc(i(94847, {	-- Schematic: Chief Engineer Jard's Journal
				timeline = { CREATED_5_2_0, ADDED_5_3_0, REMOVED_5_4_0 },
				_drop = { "g" },
			}))),
			applyclassicphase(MOP_PHASE_ESCALATION, q(32630, {	-- Chief Engineer Jard's Journal
				provider = { "i", 94847 },	-- Schematic: Chief Engineer Jard's Journal
				timeline = { CREATED_5_2_0, ADDED_5_3_0, REMOVED_5_4_0 },
				_drop = { "g" },
			})),
		}),
		prof(INSCRIPTION, sharedData({ timeline = { ADDED_5_4_0 } }, {
			i(102534),	-- Technique: Crafted Malevolent Gladiator's Medallion of Tenacity
			i(104228),	-- Technique: Glyph of Angels
			i(104240, {	-- Technique: Glyph of Astral Fixation
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104212, {	-- Technique: Glyph of Divine Shield
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104239, {	-- Technique: Glyph of Elemental Familiars
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104281, {	-- Technique: Glyph of Enduring Deceit
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104215, {	-- Technique: Glyph of Eternal Earth
				timeline = { ADDED_5_4_0, REMOVED_6_0_2 },
			}),
			i(104226, {	-- Technique: Glyph of Exorcist
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104211, {	-- Technique: Glyph of Festering Blood
				timeline = { ADDED_5_4_0, REMOVED_6_0_2 },
			}),
			i(104237, {	-- Technique: Glyph of Flaming Serpent
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104213, {	-- Technique: Glyph of Hand of Sacrifice
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104233, {	-- Technique: Glyph of Improved Distraction
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104220, {	-- Technique: Glyph of Long Winter
				timeline = { ADDED_5_4_0, REMOVED_6_0_2 },
			}),
			i(104214, {	-- Technique: Glyph of Purging
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104234),	-- Technique: Glyph of Spirit Raptors
			i(104236, {	-- Technique: Glyph of Spirit Wolf
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104221, {	-- Technique: Glyph of Sprouting Mushroom
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104197, {	-- Technique: Glyph of Swift Death
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104218, {	-- Technique: Glyph of the Executor
				timeline = { ADDED_5_4_0, REMOVED_6_0_2 },
			}),
			i(104238, {	-- Technique: Glyph of the Compy
				-- #if BEFORE LEGION
				description = DROPS_OFF_HIGH_LEVEL_MOBS_IN_PANDARIA_INSTANCES_DESCRIPTION,
				-- #endif
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104242, {	-- Technique: Glyph of the Raging Whirlwind
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104229),	-- Technique: Glyph of the Sha
			i(104243, {	-- Technique: Glyph of the Subtle Defender
				timeline = { ADDED_5_4_0, REMOVED_7_0_3 },
			}),
			i(104223),	-- Technique: Glyph of (the) Unbound Elemental
		})),
		prof(JEWELCRAFTING, {
			i(83811),	-- Design: Agile Primal Diamond (RECIPE!)
			i(83815),	-- Design: Austere Primal Diamond (RECIPE!)
			i(83825),	-- Design: Burning Primal Diamond (RECIPE!)
			i(83840),	-- Design: Destructive Primal Diamond (RECIPE!)
			i(83842),	-- Design: Effulgent Primal Diamond (RECIPE!)
			i(83844),	-- Design: Ember Primal Diamond (RECIPE!)
			i(83848),	-- Design: Enigmatic Primal Diamond (RECIPE!)
			i(83851),	-- Design: Eternal Primal Diamond (RECIPE!)
			i(83859),	-- Design: Fleet Primal Diamond (RECIPE!)
			i(83862),	-- Design: Forlorn Primal Diamond (RECIPE!)
			i(83872),	-- Design: Impassive Primal Diamond (RECIPE!)
			i(83901),	-- Design: Powerful Primal Diamond (RECIPE!)
			applyclassicphase(MOP_PHASE_RISE_OF_THE_THUNDER_KING, i(95471, {timeline = { ADDED_5_2_0 } })),	-- Design: Primal Diamond (RECIPE!)
			i(83925),	-- Design: Reverberating Primal Diamond (RECIPE!)
			i(83926),	-- Design: Revitalizing Primal Diamond (RECIPE!)
			applyclassicphase(MOP_PHASE_RISE_OF_THE_THUNDER_KING, i(95470, {timeline = { ADDED_5_2_0 } })),	-- Design: Serpent's Heart (RECIPE!)
		}),
		prof(LEATHERWORKING, {
			applyclassicphase(MOP_PHASE_SIEGE_OF_ORGRIMMAR, i(102513, {	-- Pattern: Drums of Rage (RECIPE!)
				description = REQUIRES_MAXED_PANDARIA_LEATHERWORKING_SKILL_TO_DROP_DESCRIPTION,
				timeline = { ADDED_5_4_0 },
			})),
			applyclassicphase(MOP_PHASE_SIEGE_OF_ORGRIMMAR, TempForceMisc(i(100864, {	-- Pattern: Hardened Magnificent Hide and Its Uses (RECIPE!)
				description = REQUIRES_MAXED_PANDARIA_LEATHERWORKING_SKILL_TO_DROP_DESCRIPTION,
				timeline = { ADDED_5_4_0 },
				groups = {
					r(146923),	-- Accelerated Hardened Magnificent Hide (RECIPE!)
					r(142976),	-- Hardened Magnificent Hide (RECIPE!)
				},
			}))),
			i(95467, {	-- Pattern: Magnificence of Leather (RECIPE!)
				timeline = { ADDED_5_2_0 },
			}),
			i(95468, {	-- Pattern: Magnificence of Scales (RECIPE!)
				timeline = { ADDED_5_2_0 },
			}),
		}),
		prof(TAILORING, {
			applyclassicphase(MOP_PHASE_SIEGE_OF_ORGRIMMAR, TempForceMisc(i(100863, {	-- Pattern: Celestial Cloth and Its Uses
				timeline = { ADDED_5_4_0 },
				groups = {
					r(146925),	-- Accelerated Celestial Cloth (RECIPE!)
					r(143011),	-- Celestial Cloth (RECIPE!)
				},
			}))),
		}),
	}),
	filter(MISC, {
		currency(738),	-- Lesser Charm of Good Fortune
		i(89112),	-- Mote of Harmony
		i(74849, {	-- Pink Turnip
			description = PINK_TURNIP_DROPS_OFF_ANY_YAUNGOL_IN_PANDARIA_DESCRIPTION,
		}),
		i(76061, {	-- Spirit of Harmony
			cost = { { "i", 89112, 10 } },	-- 10x Mote of Harmony
		}),
		i(74844, {	-- Red Blossom Leek
			description = DROPS_FROM_JINYU_SPRITES_OR_ZANDALARI_LOCATED_IN_DESCRIPTION,
		}),
		currency(395, {	-- Justice Points
			timeline = { ADDED_4_0_3, REMOVED_6_0_2 },
		}),
		currency(396, {	-- Valor Points
			timeline = { ADDED_4_0_3, REMOVED_6_0_2 },
		}),
	}),
})));
