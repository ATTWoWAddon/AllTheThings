---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local USE_IT_WHILE_RIDING_THE_TAME_MAGMAMMOTH_DESCRIPTION = createLocalizationString({
	readable = "Use it while riding the Tame Magmammoth @ 33.3, 72.2",
	constant = "USE_IT_WHILE_RIDING_THE_TAME_MAGMAMMOTH_DESCRIPTION",
	export = true,
	text = {
		en = "Use it while riding the Tame Magmammoth @ 33.3, 72.2",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在33.3, 72.2处骑乘驯服的熔岩猛犸时使用它。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, THE_WAKING_SHORES, {
	timeline = { ADDED_10_0_2_LAUNCH },
	groups = {
		n(VENDORS, {
			n(193915, {	-- Emilia Bellocq
				coord = { 75.4, 34.0, THE_WAKING_SHORES },
				groups = {
					i(199900),	-- Secondhand Survey Tools
					i(198646, {	-- Ornate Dragon Statue (TOY!)
						sourceQuests = {
							70236,	-- Dislodged Dragoneye
							70207,	-- Tail Fragment
							70175,	-- Broken Banding
							70806,	-- Chunk of Sculpture
							70791,	-- Coldwashed Dragonclaw
							70789,	-- Finely Carved Wing
							70204,	-- Golden Claw
							70805,	-- Precious Stone Fragment
							70790,	-- Stone Dragontooth
							70788,	-- Wrapped Gold Band
						},
					}),
				},
			}),
			n(186752, {	-- Firstmate Kaleson
				coord = { 43.0, 67.4, THE_WAKING_SHORES },
				groups = { i(197739) },	-- Happy Trigger Sour
			}),
			n(189207, {	-- Griftah
				coord = { 25.6, 54.3, THE_WAKING_SHORES },
				groups = {
					i(27978),	-- Soap on a Rope
					i(200265),	-- Lucky Dragon's Claw
					i(200268),	-- Crumbling Elemental Stone
					i(203652),	-- Griftah's All-Purpose Embellishing Powder
					i(200269),	-- Talisman of the Dragon Hoard
					i(200271),	-- Infallible Hornswog Ward
					i(27940),	-- Marvelous Madstone of Immortality
					i(202046),	-- Lucky Tortollan Charm
					i(199177),	-- Ash Feather Amulet
					i(74918),	-- Problem Solving Pendant
					i(201410),	-- Powerful Purple Thing
					i(203652),	-- Griftah's All-Purpose Embellishing Powder
				},
			}),
			n(187412, {	-- Happy Hal <Innkeeper>
				coord = { 81.2, 31.8, THE_WAKING_SHORES },
				groups = { i(194680) },	-- Jerky Surprise
			}),
			n(186454, {	-- Kora Fullsails <Food and Provisions>
				coord = { 43.0, 67.2, THE_WAKING_SHORES },
				groups = { i(198047) },	-- Kul Tiran Red
			}),
			n(191025 , {	-- Lifecaller Tzadrak
				coord = { 61.9, 73.8, THE_WAKING_SHORES },
				groups = {
					i(246863, {	-- Open Tome of the Dragon's Dedication (DECOR!)
						cost = { { "c", DRAGON_SUPPLIES, 500 } },
						timeline = { ADDED_11_2_7 },
					}),
				},
			}),
			n(193955, {	-- Lillistrasza
				coord = { 59.8, 70.4, THE_WAKING_SHORES },
				groups = {
					i(284249, {	-- Duck-Eye Glass Bead
						sourceQuest = 70058,	-- Friend on the Mend,
						timeline = { ADDED_12_1_5 }
					}),
					i(284250, {	-- Pattern: Lillistrasza's Lucky Duck Plushie (RECIPE!)
						sourceQuest = 70058,	-- Friend on the Mend,
						cost = { { "c", DRAGON_SUPPLIES, 400 } },
						timeline = { ADDED_12_1_5 }
					}),
				},
			}),
			n(187399, {	-- Maribeth <Innkeeper>
				coord = { 47.7, 83.2, THE_WAKING_SHORES },
				groups = {
					i(197848),	-- Hearty Squash Stew
					i(197856),	-- Cup o' Wakeup
					i(197857),	-- Swog Slurp
					i(197858),	-- Salt-Baked Scalebelly
				},
			}),
			n(197510, {	-- Talon Scaralesh
				coord = { 47.0, 83.0, THE_WAKING_SHORES },
				groups = { i(200619) },	-- Scaralesh's Special
			}),
			n(191135, {	-- Yries Lightfingers <Second-Hand Supplies>
				coord = { 26.4, 55.4, THE_WAKING_SHORES },
				groups = {
					i(194884),	-- Annoy-o-Tron Gang
					i(193499),	-- Blacktalon Wingpack
					i(194679),	-- BOOM-O-MATIC 9000
					i(199326, {	-- Chip (PET!)
						cost = {
							{ "i", 198357, 1 },	-- 1x Rock of Aegis
							{ "i", 198082, 2 },	-- 2x Pre-Sentient Rock Cluster
							{ "i", 199219, 3 },	-- 3x Element-Infused Blood
						},
					}),
					i(194890),	-- GG-117 Micro-Jetpack
					i(201837, {	-- Magmammoth Harness
						description = USE_IT_WHILE_RIDING_THE_TAME_MAGMAMMOTH_DESCRIPTION,
						coord = { 33.3, 72.2, THE_WAKING_SHORES },
						cr = 198150,	-- Tame Magmammoth
						cost = {
							{ "i", 201839, 1 },	-- 1x Netherforged Lavaproof Boots
							{ "i", 201840, 1 },	-- 1x Sturdy Obsidian Glasses
						},
						groups = { i(192601) },	-- Loyal Magmammoth (MOUNT!)
					}),
					i(198452),	-- Prototype F
					i(194696),	-- Recycled Crawler Mine
					i(194887),	-- Scrap Trap
					i(194961),	-- Stolen Rocket Hop
					i(198453),	-- Unstable Azerite Grenade
					i(194889),	-- XD-57 "Bullseye" Guided Rocket Kit
				},
			}),
		}),
	},
});
