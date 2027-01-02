---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local TALK_TO_DROMAN_DAWNBLOSSOM_THEN_PICK_UP_THE_DESCRIPTION = createLocalizationString({
	readable = "Talk to Droman Dawnblossom. Then pick up the Fae Net item that is leaning against a tab...",
	constant = "TALK_TO_DROMAN_DAWNBLOSSOM_THEN_PICK_UP_THE_DESCRIPTION",
	export = true,
	text = {
		en = "Talk to Droman Dawnblossom. Then pick up the Fae Net item that is leaning against a table to the right of Droman.\nThen either travel to Val'sharah or summon a Vale Flitter Pet and use the Fae Net on the battle pet until you get a buff called Glowing Moth.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "与德鲁曼·晨花交谈。然后捡起靠在德鲁曼右侧桌子旁的仙灵网物品。\n接着前往瓦尔莎拉，或者召唤一只谷地飞蛾宠物，对这只战斗宠物使用仙灵网，直到获得名为“发光蛾”的增益效果。",
		-- TODO: tw = "",
	},
});

maproot(SHADOWLANDS, ARDENWEALD, {
	n(VENDORS, {
		n(172634, {	-- Brightgleam
			coord = { 33.2, 51.6, ARDENWEALD },
			groups = {
				i(180782),	-- Technique: Fae Revel Masque (RECIPE!)
			},
		}),
		n(165341, {	-- Droman Dawnblossom
			coord = { 38.0, 36.8, ARDENWEALD },
			groups = {
				r(360545, {	-- Mark of the Shimmering Ardenmoth (RECIPE!)
					description = TALK_TO_DROMAN_DAWNBLOSSOM_THEN_PICK_UP_THE_DESCRIPTION,
					cost = { { "i", 187943, 1 } },	-- 1x Fae Net
					timeline = { ADDED_9_1_5 },
				}),
			},
		}),
		n(175419, {	-- Lunelle <Decor Specialist>
			coords = {
				{ 48.9, 53.1, ARDENWEALD },
				{ 46.6, 56.6, THE_TRUNK },
			},
			groups = sharedData({ timeline = { ADDED_12_1_5 } }, {
				i(281670, { cost = { { "c", ANIMA, 200 } } }),	-- Anima-Infused Dreamcatcher (DECOR!)
				i(283267, { cost = { { "c", ANIMA, 200 } } }),	-- Celestial Grovebush (DECOR!)
				i(283341, { cost = { { "c", ANIMA, 500 } } }),	-- Dormant Wildseed (DECOR!)
				i(282714, { cost = { { "c", ANIMA, 300 } } }),	-- Fae Anima Wall Lantern (DECOR!)
				i(282327, { cost = { { "c", ANIMA, 500 } } }),	-- Fae Animashroom (DECOR!)
				i(283385, { cost = { { "c", ANIMA, 500 } } }),	-- Fae Animashroom Circle (DECOR!)
				i(283273, { cost = { { "c", ANIMA, 300 } } }),	-- Fae Moonbough Table (DECOR!)
				i(283379, { cost = { { "c", ANIMA, 200 } } }),	-- Hanging Wildgrove Ivy (DECOR!)
				i(283383, { cost = { { "c", ANIMA, 200 } } }),	-- Leaning Celestial Orchid (DECOR!)
				i(283381, { cost = { { "c", ANIMA, 500 } } }),	-- Lush Celestial Moonbough (DECOR!)
				i(283285, { cost = { { "c", ANIMA, 200 } } }),	-- Lush Wildgrove Fern (DECOR!)
				i(283262, { cost = { { "c", ANIMA, 500 } } }),	-- Restored Night Fae Sigil (DECOR!)
				i(283339, { cost = { { "c", ANIMA, 200 } } }),	-- Starseed Sapling (DECOR!)
				i(283281, { cost = { { "c", ANIMA, 200 } } }),	-- Wildgrove Leaf Pile (DECOR!)
			}),
		}),
		n(163714, {	-- Master Clerk Salorn <Tickets and Patron Rewards>
			coord = { 43.0, 47.0, ARDENWEALD },
			groups = {
				i(180748, {	-- Silky Shimmermoth (MOUNT!)
					cost = { { "c", ANIMA, 5000 } },
				}),
				i(175095),	-- Book of Tickets
				i(180634, {	-- Gloober, as G'huun (PET!)
					cost = { { "i", POLISHED_PET_CHARM, 250 } },
				}),
				i(180416),	-- Mistcaller's Aria
				i(180417),	-- Mistcaller's Ballad
				i(180418),	-- Mistcaller's March
				i(180419),	-- Mistcaller's Dirge
				i(183969, {	-- Theater Prop Kris
					cost = { { "c", ANIMA, 500 } },
				}),
				i(175069),	-- Theater Ticket
				n(NIGHT_FAE, sharedData({customCollect = { "SL_COV_NFA" }},{
					i(187901, {	-- Eagle Soul (SS!)
						timeline = { ADDED_9_1_5 },
						cost = { { "c", ANIMA, 20000 } },
					}),
					i(182662, {	-- Leafadore (PET!)
						cost = { { "i", POLISHED_PET_CHARM, 250 } },
					}),
					i(182175, {	-- Moose Soul (SS!)
						cost = { { "c", ANIMA, 1500 } },
					}),
					i(187873, {	-- Prairie Dog Soul (SS!)
						timeline = { ADDED_9_1_5 },
						cost = { { "c", ANIMA, 10000 } },
					}),
					i(181304, {	-- Winterwoven Branches
						cost = { { "c", ANIMA, 3500 } },
					}),
				})),
			},
		}),
		n(164725, {	-- Tanor <Food & Drink>
			coord = { 65.0, 19.6, ARDENWEALD },
			groups = {
				i(173759),	-- Candied Brightbark
				i(178226),	-- Charred Runeflank
				i(173762),	-- Flask of Ardendew
				i(173761),	-- Glazed Glowberries
				i(178228),	-- Glittersnap Snowpeas
				i(178216),	-- Grilled Slumbershrooms
				i(178222),	-- Honeyplum Pie
				i(178227),	-- Midnight Starpepper
				i(178219),	-- Mulled Faewine
				i(178223),	-- Poached Strider Egg
				i(178247),	-- Ripe Wintermelon
				i(178224),	-- Steamed Gorm Tail
				i(173760),	-- Sylberry Snowcake
				i(178252),	-- Torchberry Bundle
				i(178225),	-- Wild Hunter's Stew
				i(178218),	-- Wintermelon Brandy
			},
		}),
	}),
});
