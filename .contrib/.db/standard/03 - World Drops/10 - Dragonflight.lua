-----------------------------------------------------
--       W O R L D   D R O P S   M O D U L E       --
-----------------------------------------------------

-- Descriptions used by this file.
local DROPS_FROM_DECAYING_WORLD_CREATURES_DESCRIPTION = createLocalizationString({
	readable = "Drops from Decaying World Creatures.",
	constant = "DROPS_FROM_DECAYING_WORLD_CREATURES_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Decaying World Creatures.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由衰变世界生物掉落。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_EARTHEN_WORLD_CREATURES_DESCRIPTION = createLocalizationString({
	readable = "Drops from Earthen World Creatures.",
	constant = "DROPS_FROM_EARTHEN_WORLD_CREATURES_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Earthen World Creatures.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由大地世界生物掉落。",
		-- TODO: tw = "",
	},
});
local DROPS_FROM_FIERY_WORLD_CREATURES_DESCRIPTION = createLocalizationString({
	readable = "Drops from Fiery World Creatures.",
	constant = "DROPS_FROM_FIERY_WORLD_CREATURES_DESCRIPTION",
	export = true,
	text = {
		en = "Drops from Fiery World Creatures.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "由火焰世界生物掉落。",
		-- TODO: tw = "",
	},
});
local YOU_MUST_BE_A_MAGE_OR_GET_ONE_DESCRIPTION = createLocalizationString({
	readable = "You must be a mage or get one to help you. The mage character needs to have DF cooking...",
	constant = "YOU_MUST_BE_A_MAGE_OR_GET_ONE_DESCRIPTION",
	export = true,
	text = {
		en = "You must be a mage or get one to help you. The mage character needs to have DF cooking and a rare quality Chef's Splendid Rolling Pin equipped with the special tooltip \"Whenever you gain Well Fed, you conjure a DF Dessert from among the recipes you have learned.\" and at least 1 DF dessert recipe learned. The engineer needs DF engineering skill leveled to 50, 1 Light Parchment and 1 Engineer's Ink. If the engineer is close enough to the mage when they get the Well Fed buff, the engineer will get the recipe.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "你必须是一名法师，或者找一名法师来帮你。该法师角色需要学会巨龙时代烹饪，装备一根精良品质的大厨的出色的擀面杖，其特殊说明为“每当你获得进食充分效果时，你会从已学会的食谱中变出一道巨龙时代点心。”，并且至少学会 1 个巨龙时代点心食谱。工程师需要将巨龙时代工程学技能提升到 50，并准备 1 张轻羊皮纸和 1 瓶工程师墨水。如果法师获得进食充分增益时工程师离得足够近，工程师就会获得这张结构图。",
		-- TODO: tw = "",
	},
});

root(ROOTS.WorldDrops, expansion(EXPANSION.DF, {
	i(201470),	-- Story of a Memorable Victory
	n(ARMOR, {
		i(199019),	-- Aerodynamic Cape
		i(199018),	-- Bejeweled Stonewatcher's Pendant
		i(199017),	-- Claw-Marked Signet
		i(188718),	-- Corroded Plate Chestpiece
		i(188716),	-- Corroded Plate Faceguard
		i(188717),	-- Corroded Plate Gloves
		i(188719),	-- Corroded Plate Greatbelt
		i(188715),	-- Corroded Plate Legguards
		i(188714),	-- Corroded Plate Shoulderguards
		i(188712),	-- Corroded Plate Vambraces
		i(188713),	-- Corroded Plate Warboots
		i(198990),	-- Drakewatcher's Cord
		i(198987),	-- Drakewatcher's Handwraps
		i(198988),	-- Drakewatcher's Hood
		i(198989),	-- Drakewatcher's Pantaloons
		i(198986),	-- Drakewatcher's Sandals
		i(199016),	-- Drakewatcher's Shoulderpads
		i(198985),	-- Drakewatcher's Vestment
		i(198991),	-- Drakewatcher's Wristwraps
		i(198999),	-- Hornstrider's Boots
		i(199005),	-- Hornstrider's Bracers
		i(198998),	-- Hornstrider's Chainmail
		i(199004),	-- Hornstrider's Cinch
		i(199000),	-- Hornstrider's Gloves
		i(199001),	-- Hornstrider's Helm
		i(199002),	-- Hornstrider's Leggings
		i(199003),	-- Hornstrider's Shoulderguards
		i(198996),	-- Isle Trapper's Belt
		i(198997),	-- Isle Trapper's Bindings
		i(198995),	-- Isle Trapper's Breeches
		i(199015),	-- Isle Trapper's Epaulets
		i(198993),	-- Isle Trapper's Grips
		i(198994),	-- Isle Trapper's Helm
		i(198992),	-- Isle Trapper's Treads
		i(199014),	-- Isle Trapper's Tunic
		i(188711),	-- Rotten Leather Bracers
		i(188704),	-- Rotten Leather Cinch
		i(188705),	-- Rotten Leather Footwraps
		i(188707),	-- Rotten Leather Guise
		i(188706),	-- Rotten Leather Handwraps
		i(188710),	-- Rotten Leather Jerkin
		i(188708),	-- Rotten Leather Leggings
		i(188709),	-- Rotten Leather Shoulderpads
		i(199013),	-- Shorebreaker's Armplates
		i(199007),	-- Shorebreaker's Breastplate
		i(199012),	-- Shorebreaker's Cincture
		i(199008),	-- Shorebreaker's Footguards
		i(199009),	-- Shorebreaker's Gauntlets
		i(199006),	-- Shorebreaker's Helm
		i(199010),	-- Shorebreaker's Legguards
		i(199011),	-- Shorebreaker's Pauldrons
		i(188720),	-- Singed Cloth Armbands
		i(188726),	-- Singed Cloth Cincture
		i(188722),	-- Singed Cloth Footpads
		i(188724),	-- Singed Cloth Grips
		i(188725),	-- Singed Cloth Hood
		i(188723),	-- Singed Cloth Legwraps
		i(188727),	-- Singed Cloth Mantle
		i(188721),	-- Singed Cloth Vestments
		i(199031),	-- Stonewatcher's Eye
		i(199030),	-- Stonewatcher's Thumb
		i(199029),	-- Stonewatcher's Toe
		i(188728),	-- Timeworn Chain Armguards
		i(188731),	-- Timeworn Chain Breeches
		i(188735),	-- Timeworn Chain Clasp
		i(188730),	-- Timeworn Chain Footguards
		i(188733),	-- Timeworn Chain Gauntlets
		i(188734),	-- Timeworn Chain Helm
		i(188729),	-- Timeworn Chain Spaulders
		i(188732),	-- Timeworn Chain Vest
	}),
	n(PROFESSIONS, {
		prof(ALCHEMY, sharedData({ requireSkill = ALCHEMY, },{
			i(198963),	-- Decaying Phlegm
			i(198964),	-- Elementious Splinter
		})),
		prof(BLACKSMITHING, sharedData({ requireSkill = BLACKSMITHING, },{
			i(198966),	-- Molten Globule
			i(198965),	-- Primeval Earth Fragment
		})),
		prof(ENCHANTING, sharedData({ requireSkill = ENCHANTING, },{
			i(198968),	-- Primalist Charm
			i(198967),	-- Primordial Aether

			-- Enchanting drops (disenchant items)
			i(200947),	-- Carving of Awakening
			i(200939),	-- Chromatic Pocketwatch
			i(200940),	-- Everflowing Inkwell
			i(200941),	-- Seal of Order
			i(200946),	-- Thunderous Blade
			i(200945),	-- Valiant Hammer
			i(200942),	-- Vibrant Emulsion
			i(200943),	-- Whispering Band
		})),
		prof(ENGINEERING, sharedData({ requireSkill = ENGINEERING, },{
			i(198969),	-- Keeper's Mark
			i(198970),	-- Infitely Attachable Pair o' Docks
		})),
		prof(INSCRIPTION, sharedData({ requireSkill = INSCRIPTION, },{
			i(198972),	-- Draconic Glamour
			i(198971),	-- Curious Djaradin Rune
		})),
		prof(JEWELCRAFTING, sharedData({ requireSkill = JEWELCRAFTING, },{
			i(198974),	-- Elegantly Engraved Embellishment
			i(198973),	-- Incandescent Curio
		})),
		prof(LEATHERWORKING, sharedData({ requireSkill = LEATHERWORKING, },{
			i(198976),	-- Exceedingly Soft Skin
			i(198975),	-- Ossified Hide
		})),
		prof(TAILORING, sharedData({ requireSkill = TAILORING, },{
			i(198978),	-- Stupidly Effective Stitchery
			i(198977),	-- Ohn'arhan Weave
		})),
	}),
	filter(REAGENTS, {
		i(201400),	-- Aquatic Maw
		i(193053),	-- Contoured Fowlfeather
		i(199219),	-- Element-Infused Blood
		i(201406),	-- Glowing Titan Orb
		i(201401),	-- Iridescent Plume
		i(201402),	-- Large Sturdy Femur
		i(201403),	-- Mastodon Tusk
		i(198082),	-- Pre-Sentient Rock Cluster
		i(201399),	-- Primal Bear Spine
		i(201404),	-- Tallstrider Sinew
		i(201405),	-- Tuft of Primal Wool
		i(194727),	-- Fiery Spirit+
		i(194728),	-- Fiery Spirit++
		i(194729),	-- Fiery Spirit+++
		-- Awakened
		i(190327, {	-- Awakened Air
			cost = { { "i", 190326, 10 } },	-- 10x Rousing Air
		}),
		i(190331, {	-- Awakened Decay
			cost = { { "i", 190330, 10 } },	-- 10x Rousing Decay
		}),
		i(190316, {	-- Awakened Earth
			cost = { { "i", 190315, 10 } },	-- 10x Rousing Earth
		}),
		i(190321, {	-- Awakened Fire
			cost = { { "i", 190320, 10 } },	-- 10x Rousing Fire
		}),
		i(190329, {	-- Awakened Frost
			cost = { { "i", 190328, 10 } },	-- 10x Rousing Frost
		}),
		i(190324, {	-- Awakened Order
			cost = { { "i", 190322, 10 } },	-- 10x Rousing Order
		}),
		-- Rousing
		i(190326),	-- Rousing Air
		i(190330),	-- Rousing Decay
		i(190315),	-- Rousing Earth
		i(190320),	-- Rousing Fire
		i(190328),	-- Rousing Frost
		i(190322),	-- Rousing Order
		-- Cloth
		i(193050),	-- Tattered Wildercloth
		i(193922),	-- Wildercloth
		i(193923),	-- Decayed Wildercloth
		i(193924),	-- Frostbitten Wildercloth
		i(193925),	-- Singed Wildercloth
		-- Meat
		i(197745),	-- Basilisk Eggs
		i(197746),	-- Bruffalon Flank
		i(197748),	-- Burly Bear Meat
		i(197744),	-- Hornswog Hunk
		i(197741),	-- Maybe Meat
		i(197747),	-- Mighty Mammoth Ribs
		i(197742),	-- Ribbed Mollusk Meat
		i(197743),	-- Waterfowl Filet
		--
		i(192615),	-- Fluorescent Fluid
		i(192658, {	-- High-Fiber Leaf
			crs = {
				194588,	-- Giant Lasher
				187545,	-- Vigorous Lasher
				190198,	-- Vigorous Lasher
				187546,	-- Sprouting Lasher
			},
			coords = {
				{ 29.7, 52.6, OHNAHRAN_PLAINS },
			},
		}),
		i(192636),	-- Woolly Mountain Pelt
	}),
	filter(RECIPES, {
		i(194298, {	-- Pattern: Forlorn Funeral Pall (RECIPE!)
			description = DROPS_FROM_DECAYING_WORLD_CREATURES_DESCRIPTION,
		}),
		i(194267),	-- Pattern: Shimmering Embroidery Thread (RECIPE!)
		i(194486),	-- Plans: Shield of the Hearth (RECIPE!)
		i(191580, {	-- Recipe: Transmute: Awakened Earth (RECIPE!)
			description = DROPS_FROM_EARTHEN_WORLD_CREATURES_DESCRIPTION,
		}),
		i(191578, {	-- Recipe: Transmute: Awakened Fire (RECIPE!)
			description = DROPS_FROM_FIERY_WORLD_CREATURES_DESCRIPTION,
		}),
		i(198876),	-- Technique: Weathered Explorer's Stave (RECIPE!)
		i(207461, {	-- Schematic: Portable Party Platter (RECIPE!)
			description = YOU_MUST_BE_A_MAGE_OR_GET_ONE_DESCRIPTION,
		}),
	}),
	n(WEAPONS, {symselector=SymSelector.DRAGONFLIGHT_WORLDDROP_WEAPONS}),
	n(WEAPONS, {
		i(199020),	-- Drake Racing Starter Pistol
		i(199027),	-- Drakeslayer's Greatsword
		i(199032),	-- Drakescale Shield
		i(199039),	-- Drakewatcher's Beacon
		i(199033),	-- Drakewatcher's Scriptures
		i(199045),	-- Earth-Blessed Mace
		i(199026),	-- Fire-Blessed Blade
		i(199049),	-- Fire-Blessed Greatsword
		i(199042),	-- Hornstrider's Crossbow
		i(199025),	-- Hornstrider's Mace
		i(199028),	-- Hornstrider's Pike
		i(199044),	-- Isle Trapper's Axe
		i(199035),	-- Isle Trapper's Crook
		i(199022),	-- Isle Trapper's Dagger
		i(199023),	-- Isle Trapper's Sword
		i(199038),	-- Runecarving Knife
		i(199046),	-- Shorebreaker's Greataxe
		i(199037),	-- Shorebreaker's Poleaxe
		i(199021),	-- Shorebreaker's Sword
		i(199043),	-- Skullsplitting Axe
		i(197954),	-- Stonewatcher's Buckler
		i(199024),	-- Talon Sharpening Axe
		i(199047),	-- Wind-Blessed Claw
		i(199040),	-- Wind-Blessed Hammer
	}),
}));
