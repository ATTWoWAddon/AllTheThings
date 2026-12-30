-------------
-- COOKING --
-------------

-- Descriptions used by this file.
local THIS_CAN_DROP_FROM_ANY_WARLORDS_OF_DRAENOR_DESCRIPTION = createLocalizationString({
	readable = "This can drop from any Warlords of Draenor mob if you don't already have it learned.",
	constant = "THIS_CAN_DROP_FROM_ANY_WARLORDS_OF_DRAENOR_DESCRIPTION",
	export = true,
	text = {
		en = "This can drop from any Warlords of Draenor mob if you don't already have it learned.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "如果你尚未学会，这可以由《德拉诺之王》中的任意怪物掉落。",
		-- TODO: tw = "",
	},
});

CLASSIC_COOKING = {
	r(2550,	{	-- Cooking (Apprentice)
		-- #if NOT ANYCLASSIC
		collectible = false,
		-- #else
		lvl = 5,
		-- #endif
		rank = 1,
	}),
	r(3102,	{	-- Cooking (Journeyman)
		timeline = { REMOVED_8_0_1_LAUNCH },
		-- #if NOT ANYCLASSIC
		collectible = false,
		-- #else
		lvl = 10,
		-- #endif
		rank = 2,
	}),
	r(3413, {	-- Cooking (Expert)
		timeline = { ADDED_3_1_0, REMOVED_8_0_1_LAUNCH },
		-- #if NOT ANYCLASSIC
		collectible = false,
		-- #else
		lvl = 20,
		-- #endif
		rank = 3,
	}),
	r(18260, {	-- Cooking (Artisan)
		timeline = { ADDED_3_1_0, REMOVED_8_0_1_LAUNCH },
		-- #if NOT ANYCLASSIC
		collectible = false,
		-- #else
		lvl = 35,
		-- #endif
		rank = 4,
	}),
	applyclassicphase(BFA_PHASE_ONE, r(264632, {timeline = {ADDED_8_0_1_LAUNCH}})),	-- Classic Cooking
	-- #if FOREVER
	r(1229737),	-- Basic Campfire Kit
	-- #else
	r(818),	-- Cooking Fire
	-- #endif
	r(6499),	-- Boiled Clams
	r(46684, {timeline = {ADDED_4_1_0}}),	-- Charred Bear Kabobs
	r(2538),	-- Charred Wolf Meat
	r(2541),	-- Coyote Steak
	r(2544),	-- Crab Cake
	r(2546),	-- Dry Pork Ribs
	r(6415, {timeline = {ADDED_4_0_3}}),	-- Fillet of Frenzy
	r(6500),	-- Goblin Deviled Clams
	r(18240, {timeline = {ADDED_4_0_3}}),	-- Grilled Squid
	r(8604),	-- Herb Baked Egg
	r(46688, {timeline = {ADDED_4_1_0}}),	-- Juicy Bear Burger
	r(6412, {timeline = {ADDED_4_0_3}}),	-- Kaldorei Spider Kabob
	r(18243, {timeline = {ADDED_4_0_3}}),	-- Nightfin Soup
	r(18244, {timeline = {ADDED_4_0_3}}),	-- Poached Sunscale Salmon
	r(2540),	-- Roasted Boar Meat
	r(3400, {timeline = {ADDED_4_0_3}}),	-- Soothing Turtle Bisque
	r(37836, {timeline = {ADDED_2_0_5}}),	-- Spice Bread
	r(2539),	-- Spiced Wolf Meat
	r(21175),	-- Spider Sausage
	r(18238, {timeline = {ADDED_4_0_3}}),	-- Spotted Yellowtail
	r(3399, {timeline = {ADDED_4_0_3}}),	-- Tasty Lion Steak
	r(93741, {timeline = {ADDED_4_0_3}}),	-- Venison Jerky
};
TBC_COOKING = applyclassicphase(WRATH_PHASE_ONE, bubbleDownFiltered({ timeline = { ADDED_3_1_0 } },FILTERFUNC_recipeID, {
	r(33359, {	-- Cooking (Master)
		timeline = { ADDED_2_0_5, REMOVED_8_0_1_LAUNCH },
		-- #if NOT ANYCLASSIC
		collectible = false,
		-- #else
		lvl = 50,
		-- #endif
		rank = 5,
	}),
	applyclassicphase(BFA_PHASE_ONE, r(264634, {timeline = {ADDED_8_0_1_LAUNCH}})),	-- Outland Cooking
	r(818),	-- Cooking Fire
	r(42302, {timeline = {ADDED_4_0_1}}),	-- Fisherman's Feast
	r(42305, {timeline = {ADDED_4_0_1}}),	-- Hot Buttered Trout
	r(42296, {timeline = {ADDED_4_0_1}}),	-- Stewed Trout
}));
WRATH_COOKING = applyclassicphase(WRATH_PHASE_ONE, bubbleDownFiltered({ timeline = { ADDED_3_0_3 } },FILTERFUNC_recipeID, {
	r(51296, {	-- Cooking (Grand Master)
		timeline = { ADDED_3_0_3, REMOVED_8_0_1_LAUNCH },
		-- #if NOT ANYCLASSIC
		collectible = false,
		-- #else
		lvl = 65,
		-- #endif
		rank = 6,
	}),
	applyclassicphase(BFA_PHASE_ONE, r(264636, {timeline = {ADDED_8_0_1_LAUNCH}})),	-- Northrend Cooking
	r(818),	-- Cooking Fire
	r(45569),	-- Baked Manta Ray
	r(64358, {timeline = {ADDED_3_1_0}}),	-- Black Jelly
	r(58065),	-- Dalaran Clam Chowder
	r(45554),	-- Great Feast
	r(45561),	-- Grilled Bonescale
	r(45563),	-- Grilled Sculpin
	r(45549),	-- Mammoth Meal
	r(45566),	-- Pickled Fangtooth
	r(45565),	-- Poached Nettlefish
	r(45553),	-- Rhino Dogs
	r(45552),	-- Roasted Worg
	r(45562),	-- Sauteed Goby
	r(45550),	-- Shoveltusk Steak
	r(45560),	-- Smoked Rockfin
	r(45564),	-- Smoked Salmon
	r(45551),	-- Worm Delight
}));
CATA_COOKING = applyclassicphase(CATA_PHASE_ONE, bubbleDownFiltered({ timeline = { ADDED_4_0_3_LAUNCH } },FILTERFUNC_recipeID, {
	r(88053, {	-- Cooking (Illustrious)
		timeline = { ADDED_4_0_3_LAUNCH, REMOVED_8_0_1_LAUNCH },
		-- #if NOT ANYCLASSIC
		collectible = false,
		-- #endif
		rank = 7,
	}),
	applyclassicphase(BFA_PHASE_ONE, r(264638, {timeline = {ADDED_8_0_1_LAUNCH}})),	-- Cataclysm Cooking
	r(88006),	-- Blackened Surprise
	r(88015),	-- Darkbrew Lager
}));
CLASSIC_CATA_COOKING = appendGroups(CLASSIC_COOKING,
-- #if AFTER CATA
CATA_COOKING
-- #else
{}
-- #endif
);
CATA_COOKING_SUPPLIES = applyclassicphase(CATA_PHASE_ONE, sharedData({
	providers = {
		{ "n", 5160},	-- Emrul Riknussun <Cooking Supplier>
		{ "n", 4223},	-- Fyldan <Cooking Supplies> [TBC+] / <Cooking Supplier>
		{ "n", 49701},	-- Jon Casper <Sous Chef>
		{ "n", 3027},	-- Naal Mistrunner <Cooking Supplies>
		{ "n", 4553},	-- Ronald Burch <Cooking Supplies> [TBC+] / <Cooking Supplier>
		{ "n", 49737},	-- Shazdar <Sous Chef>
	},
	timeline = { ADDED_4_0_3 },
},{
	chefsaward(2, i(65513, {	-- Crate of Tasty Meat
		-- i(62786),	-- Cocoa Beans
	})),
	chefsaward(1, i(68689, {	-- Imported Supplies
		i(62786),	-- Cocoa Beans
	})),
	chefsaward(3, i(65426)),	-- Recipe: Baked Rockfish (RECIPE!)
	chefsaward(3, i(65427)),	-- Recipe: Basilisk Liverdog (RECIPE!)
	chefsaward(3, i(65429)),	-- Recipe: Beer-Basted Crocolisk (RECIPE!)
	chefsaward(3, i(65424)),	-- Recipe: Blackbelly Sushi (RECIPE!)
	chefsaward(3, i(65411)),	-- Recipe: Broiled Mountain Trout (RECIPE!)
	chefsaward(3, i(65431)),	-- Recipe: Chocolate Cookie (RECIPE!)
	chefsaward(3, i(65430)),	-- Recipe: Crocolisk Au Gratin (RECIPE!)
	chefsaward(3, i(65422)),	-- Recipe: Delicious Sagefish Tail (RECIPE!)
	chefsaward(3, i(65408)),	-- Recipe: Feathered Lure (RECIPE!)
	chefsaward(3, i(65423)),	-- Recipe: Fish Fry (RECIPE!)
	chefsaward(5, i(65432)),	-- Recipe: Fortune Cookie (RECIPE!)
	chefsaward(3, i(65428)),	-- Recipe: Grilled Dragon (RECIPE!)
	chefsaward(3, i(65418)),	-- Recipe: Hearty Seafood Soup (RECIPE!)
	chefsaward(3, i(65415)),	-- Recipe: Highland Spirits (RECIPE!)
	chefsaward(3, i(65407)),	-- Recipe: Lavascale Fillet (RECIPE!)
	chefsaward(3, i(65409)),	-- Recipe: Lavascale Minestrone (RECIPE!)
	chefsaward(3, i(65412)),	-- Recipe: Lightly Fried Lurker (RECIPE!)
	chefsaward(3, i(65416)),	-- Recipe: Lurker Lunch (RECIPE!)
	chefsaward(3, i(65420)),	-- Recipe: Mushroom Sauce Mudfish (RECIPE!)
	chefsaward(3, i(65417)),	-- Recipe: Pickled Guppy (RECIPE!)
	chefsaward(3, i(65410)),	-- Recipe: Salted Eye (RECIPE!)
	chefsaward(3, i(68688, {	-- Recipe: Scalding Murglesnout (RECIPE!)
		timeline = { ADDED_4_0_6 },
	})),
	chefsaward(3, i(65413)),	-- Recipe: Seasoned Crab (RECIPE!)
	chefsaward(3, i(65421)),	-- Recipe: Severed Sagefish Head (RECIPE!)
	chefsaward(3, i(65425)),	-- Recipe: Skewered Eel (RECIPE!)
	chefsaward(5, i(65433)),	-- Recipe: South Island Iced Tea (RECIPE!)
	chefsaward(3, i(65414)),	-- Recipe: Starfire Espresso (RECIPE!)
	chefsaward(3, i(65419)),	-- Recipe: Tender Baked Turtle (RECIPE!)
	chefsaward(3, i(65406)),	-- Recipe: Whitecrest Gumbo (RECIPE!)
}));
MOP_COOKING = applyclassicphase(MOP_PHASE_LANDFALL, bubbleDownFiltered({ timeline = { ADDED_5_0_4 } },FILTERFUNC_recipeID, {
	r(104381, {	-- Cooking (Zen Master)
		timeline = { ADDED_5_0_4, REMOVED_8_0_1_LAUNCH },
		-- #if NOT ANYCLASSIC
		collectible = false,
		-- #endif
		rank = 8,
	}),
	applyclassicphase(BFA_PHASE_ONE, r(264640, {timeline = {ADDED_8_0_1_LAUNCH}})),	-- Pandaria Cooking
	r(124233),	-- Blanched Needle Mushrooms
	r(124228),	-- Boiled Silkworm Pupa
	r(124227),	-- Dried Needle Mushrooms
	r(124226),	-- Dried Peaches
	r(104297),	-- Fish Cake
	r(104237),	-- Golden Carp Consomme
	r(124231),	-- Green Curry Fish
	r(124232),	-- Peach Pie
	r(125080),	-- Pearl Milk Tea
	r(125067),	-- Perfectly Cooked Instant Noodles
	r(124223),	-- Pounded Rice Cake
	r(124229),	-- Red Bean Bun
	r(125122),	-- Rice Pudding
	r(125078),	-- Roasted Barley Tea
	r(124234),	-- Skewered Peanut Chicken
	r(125117),	-- Sliced Peaches
	r(124230),	-- Tangy Yogurt
	r(124225),	-- Toasted Fish Jerky
	r(125121),	-- Wildfowl Ginseng Soup
	r(124224),	-- Yak Cheese Curds
}));
WAY_OF_THE_BREW = applyclassicphase(MOP_PHASE_LANDFALL, bubbleDownFiltered({ timeline = { ADDED_5_0_4 }, sourceQuests = { 31479 } },FILTERFUNC_recipeID, {
	r(125602),	-- Banquet of the Brew
	r(124052),	-- Ginseng Tea
	r(125603),	-- Great Banquet of the Brew
	r(124053),	-- Jade Witch Brew
	r(124054),	-- Mad Brewer's Breakfast
}));
WAY_OF_THE_GRILL = applyclassicphase(MOP_PHASE_LANDFALL, bubbleDownFiltered({ timeline = { ADDED_5_0_4 }, sourceQuests = { 31311 } },FILTERFUNC_recipeID, {
	r(125141),	-- Banquet of the Grill
	r(104300),	-- Black Pepper Ribs and Shrimp
	r(104298),	-- Charbroiled Tiger Steak
	r(104299),	-- Eternal Blossom Fish
	r(125142),	-- Great Banquet of the Grill
}));
WAY_OF_THE_OVEN = applyclassicphase(MOP_PHASE_LANDFALL, bubbleDownFiltered({ timeline = { ADDED_5_0_4 }, sourceQuests = { 31478 } },FILTERFUNC_recipeID, {
	r(125600),	-- Banquet of the Oven
	r(104312),	-- Chun Tian Spring Rolls
	r(125601),	-- Great Banquet of the Oven
	r(104311),	-- Twin Fish Platter
	r(104310),	-- Wildfowl Roast
}));
WAY_OF_THE_POT = applyclassicphase(MOP_PHASE_LANDFALL, bubbleDownFiltered({ timeline = { ADDED_5_0_4 }, sourceQuests = { 31472 } },FILTERFUNC_recipeID, {
	r(125596),	-- Banquet of the Pot
	r(104305),	-- Braised Turtle
	r(125597),	-- Great Banquet of the Pot
	r(104306),	-- Mogu Fish Stew
	r(104307),	-- Shrimp Dumplings
}));
WAY_OF_THE_STEAMER = applyclassicphase(MOP_PHASE_LANDFALL, bubbleDownFiltered({ timeline = { ADDED_5_0_4 }, sourceQuests = { 31475 } },FILTERFUNC_recipeID, {
	n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
		r(1266563),	-- Mushan Dumpling Stack
	})),
	r(125598),	-- Banquet of the Steamer
	r(104308),	-- Fire Spirit Salmon
	r(125599),	-- Great Banquet of the Steamer
	r(104309),	-- Steamed Crab Surprise
	r(104304),	-- Swirling Mist Soup
}));
WAY_OF_THE_WOK = applyclassicphase(MOP_PHASE_LANDFALL, bubbleDownFiltered({ timeline = { ADDED_5_0_4 }, sourceQuests = { 31470 } },FILTERFUNC_recipeID, {
	r(125594),	-- Banquet of the Wok
	r(125595),	-- Great Banquet of the Wok
	r(104301),	-- Sauteed Carrots
	r(104303),	-- Sea Mist Rice Noodles
	r(104302),	-- Valley Stir Fry
}));
DRAENOR_COOKING = applyclassicphase(WOD_PHASE_ONE, i(111387, {
	description = THIS_CAN_DROP_FROM_ANY_WARLORDS_OF_DRAENOR_DESCRIPTION,
	timeline = { ADDED_6_0_3_LAUNCH },
	groups = {
		r(158765, {	-- Cooking (Draenor Master)
			timeline = { ADDED_6_0_3_LAUNCH, REMOVED_8_0_1_LAUNCH },
			-- #if NOT ANYCLASSIC
			collectible = false,
			-- #endif
			rank = 9,
		}),
		applyclassicphase(BFA_PHASE_ONE, r(264642, {timeline = {ADDED_8_0_1_LAUNCH}})),	-- Draenor Cooking
		r(161002),	-- Grilled Saberfish
		r(161001),	-- Saberfish Broth
	},
}));
BFA_COOKING = applyclassicphase(BFA_PHASE_ONE, bubbleDownFiltered({ timeline = { ADDED_8_0_1_LAUNCH } },FILTERFUNC_recipeID, {
	r(818),	-- Cooking Fire
	n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
		r(1260337),	-- Boralus-Style Lobster Platter
	})),
	r(290471, {timeline = {ADDED_8_1_0}}),	-- Boralus Blood Sausage [Rank 1]
	r(259421),	-- Bountiful Captain's Feast [Rank 1]
	r(259418),	-- Galley Banquet [Rank 1]
	r(259419),	-- Galley Banquet [Rank 2]
	r(259430),	-- Grilled Catfish [Rank 1]
	r(259431),	-- Grilled Catfish [Rank 2]
	r(286381, {timeline = {ADDED_8_1_0}}),	-- Honey Potpie
	r(259414),	-- Honey-Glazed Haunches [Rank 1]
	r(259415),	-- Honey-Glazed Haunches [Rank 2]
	r(259411),	-- Kul Tiramisu [Rank 1]
	r(259412),	-- Kul Tiramisu [Rank 2]
	r(259436),	-- Loa Loaf [Rank 1]
	r(259437),	-- Loa Loaf [Rank 2]
	r(259442),	-- Mon'Dazi [Rank 1]
	r(259443),	-- Mon'Dazi [Rank 2]
	r(259424),	-- Ravenberry Tarts [Rank 1]
	r(259425),	-- Ravenberry Tarts [Rank 2]
	r(287108, {timeline = {ADDED_8_1_0}}),	-- Sanguinated Feast [Rank 1]
	r(259439),	-- Sailor's Pie [Rank 1]
	r(259440),	-- Sailor's Pie [Rank 2]
	r(259433),	-- Seasoned Loins [Rank 1]
	r(259434),	-- Seasoned Loins [Rank 2]
	r(288030, {timeline = {ADDED_8_1_0}}),	-- Seasoned Steak and Potatoes [Rank 1]
	r(288032, {timeline = {ADDED_8_1_0}}),	-- Seasoned Steak and Potatoes [Rank 2]
	r(259445),	-- Spiced Snapper [Rank 1]
	r(259446),	-- Spiced Snapper [Rank 2]
	r(259427),	-- Swamp Fish 'n Chips [Rank 1]
	r(259428),	-- Swamp Fish 'n Chips [Rank 2]
	r(288027, {timeline = {ADDED_8_1_0}}),	-- Wild Berry Bread [Rank 1]
	r(288028, {timeline = {ADDED_8_1_0}}),	-- Wild Berry Bread [Rank 2]
}));
NAZJATAR_COOKING = applyclassicphase(BFA_PHASE_THREE, bubbleDownFiltered({ timeline = { ADDED_8_2_0 } },FILTERFUNC_recipeID, {
	r(297084),	-- Abyssal-Fried Rissole [Rank 1]
	r(297085),	-- Abyssal-Fried Rissole [Rank 2]
	r(297081),	-- Baked Port Tato [Rank 1]
	r(297082),	-- Baked Port Tato [Rank 2]
	r(297087),	-- Bil'Tong [Rank 1]
	r(297088),	-- Bil'Tong [Rank 2]
	r(297105),	-- Famine Evaluator And Snack Table [Rank 1]
	r(297077),	-- Fragrant Kakavia [Rank 1]
	r(297075),	-- Fragrant Kakavia [Rank 2]
	r(297078),	-- Mech-Dowel's "Big Mech" [Rank 1]
	r(297079),	-- Mech-Dowel's "Big Mech" [Rank 2]
}));
SL_COOKING = applyclassicphase(SL_PHASE_ONE, bubbleDownFiltered({ timeline = { ADDED_9_0_2_LAUNCH } },FILTERFUNC_recipeID, {
	r(309830),	-- Shadowlands Cooking
	r(818),	-- Cooking Fire
	n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
		r(1260334),	-- Caramel Mint Noodle Dish
	})),
	r(308415),	-- Banana Beef Pudding
	r(308410),	-- Biscuits and Caviar
	r(308397),	-- Butterscotch Marinated Ribs
	r(308411),	-- Candied Amberjack Cakes
	r(308404),	-- Cinnamon Bonefish Stew
	r(308420),	-- Fried Bonefish
	r(308413),	-- Iridescent Ravioli with Apple Sauce
	r(308412),	-- Meaty Apple Dumplings
	r(308414),	-- Pickled Meat Smoothie
	r(308417),	-- Seraph Tenders
	r(308419),	-- Smothered Shank
	r(308400),	-- Spinefin Souffle and Fries
	r(308426),	-- Steak a la Mode
	r(308402),	-- Surprisingly Palatable Feast
	r(308425),	-- Sweet Silvergill Sausages
	r(308405),	-- Tenebrous Crown Roast Aspic
}));
DF_COOKING = applyclassicphase(DF_PHASE_ONE, bubbleDownFiltered({ timeline = { ADDED_10_0_2_LAUNCH } },FILTERFUNC_recipeID, {
	r(366256),	-- Dragon Isles Cooking
	r(818),	-- Cooking Fire
	n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
		r(1260333),	-- Bruffalon Rib Platter
		r(1266555),	-- Drake Kebab Platter
		r(1260331),	-- Valdrakken Blossomfruit Platter
	})),
	r(381364),	-- Assorted Exotic Spices
	r(381371),	-- Breakfast of Draconic Champions
	r(381367),	-- Cheese and Quackers
	r(381382),	-- Delicious Dragon Spittle
	r(381389),	-- Hopefully Healthy
	r(381368),	-- Mackerel Snackerel
	r(381363),	-- Pebbled Rock Salts
	r(381369),	-- Probably Protein
	r(381411),	-- Salted Meat Mash
	r(381386),	-- Scrambled Basilisk Eggs
	r(381370),	-- Sweet and Sour Clam Chowder
	r(381365),	-- Twice-Baked Potato
	r(381381),	-- Zesty Water
}));
TWW_COOKING = bubbleDownFiltered({ timeline = { ADDED_11_0_2 } },FILTERFUNC_recipeID, {
	r(423333),	-- Khaz Algar Cooking
	r(818),	-- Cooking Fire
	n(DECOR, sharedDataSelf({timeline = { ADDED_11_2_7 }}, {
		r(1245995),	-- Dornic Sliced Mineloaf
		r(1245994),	-- Earthen Hospitality Cheese-Like Brick
		r(1266541),	-- Kaheti Predator's Assortment
	})),
	r(445107),	-- Angler's Delight
	r(445116),	-- Chippy Tea
	r(445117),	-- Chopped Mycobloom
	r(445088),	-- Coreway Kabob
	r(445098),	-- Deepfin Patty
	r(445095),	-- Fiery Fish Sticks
	r(445101),	-- Fish and Chips
	r(445089),	-- Flashfire Fillet
	r(445127),	-- Fresh Fillet
	r(445096),	-- Ginger-Glazed Fillet
	r(445087),	-- Hallowfall Chili
	r(462857),	-- Hearty Feast
	r(445120),	-- Hearty Food
	r(445110),	-- Jester's Board
	r(445103),	-- Marinated Tenderloins
	r(445090),	-- Meat and Potatoes
	r(445105),	-- Mycobloom Risotto
	r(445086),	-- Pan-Seared Mycobloom
	r(445118),	-- Portioned Steak
	r(445091),	-- Rib Stickers
	r(445085),	-- Roasted Mycobloom
	r(445102),	-- Salt Baked Seafood
	r(445097),	-- Salty Dog
	r(445083),	-- Simple Stew
	r(445104),	-- Sizzling Honey Roast
	r(445082),	-- Skewered Fillet
	r(445119),	-- Spiced Meat Stock
	r(445106),	-- Stuffed Cave Peppers
	r(445092),	-- Sweet and Sour Meatballs
	r(445099),	-- Sweet and Spicy Soup
	r(445093),	-- Tender Twilight Jerky
	r(445100),	-- The Sushi Special
	r(445084),	-- Unseasoned Field Steak
	r(445094),	-- Zesty Nibblers
});
MID_COOKING = bubbleDownFiltered({ timeline = { ADDED_12_0_1_LAUNCH } },FILTERFUNC_recipeID, {
	r(471005),	-- Midnight Cooking
	r(818),	-- Cooking Fire
	r(1295534, {timeline = { ADDED_12_1_0 }}),	-- Amani Cornucopia
	r(1226183),	-- Arcano Cutlets
	r(1226194),	-- Argentleaf Tea
	r(1226197),	-- Azeroot Tea
	r(1226192),	-- Bloodthistle-Wrapped Cutlets
	r(1226198),	-- Bloom Skewers
	r(1226169),	-- Blooming Feast
	r(1226172),	-- Braised Blood Hunter
	r(1226176),	-- Buttered Root Crab
	r(1226170),	-- Champion's Bento
	r(1226173),	-- Crimson Calamari
	r(1226188),	-- Eversong Pudding
	r(1226166),	-- Farstrider Rations
	r(1226182),	-- Fel-Kissed Filet
	r(1226190),	-- Felberry Figs
	r(1226202),	-- Forager's Medley
	r(1226187),	-- Fried Bloomtail
	r(1226177),	-- Glitter Skewers
	r(1226175),	-- Harandar Celebration
	r(1226191),	-- Hearthflame Supper
	r(1232247),	-- Hearty Feast
	r(1226167),	-- Hearty Food
	r(1259654),	-- Impossibly Royal Roast
	r(1226193),	-- Mana Lily Tea
	r(1226199),	-- Mana-Infused Stew
	r(1265601),	-- Multicraft
	r(1226178),	-- Null and Void Plate
	r(1296450, {timeline = { ADDED_12_1_0 }}),	-- Plant Protein
	r(1226204),	-- Portable Snack
	r(1296449, {timeline = { ADDED_12_1_0 }}),	-- Practically Pork
	r(1226168),	-- Quel'dorei Medley
	r(1226203),	-- Quick Sandwich
	r(1265693),	-- Resourcefulness
	r(1226171),	-- Royal Roast
	r(1226195),	-- Sanguithorn Tea
	r(1257796),	-- Silvermoon Parade
	r(1226201),	-- Silvermoon Standard
	r(1265687),	-- Skill
	r(1226185),	-- Spellfire Filet
	r(1226200),	-- Spiced Biscuits
	r(1226179),	-- Sun-Seared Lumifin
	r(1226189),	-- Sunwell Delight
	r(1226174),	-- Tasty Smoked Tetra
	r(1259655),	-- Thalassian Fillet
	r(1226196),	-- Tranquility Bloom Tea
	r(1226184),	-- Twilight Angler's Medley
	r(1226180),	-- Void-Kissed Fish Rolls
	r(1226181),	-- Warped Wise Wings
	r(1226186),	-- Wise Tails
});
