---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local INSIDE_A_CAVE_HIDDEN_BEHIND_THE_WATERFALL_DESCRIPTION = createLocalizationString({
	readable = "Inside a cave hidden behind the waterfall.",
	constant = "INSIDE_A_CAVE_HIDDEN_BEHIND_THE_WATERFALL_DESCRIPTION",
	export = true,
	text = {
		en = "Inside a cave hidden behind the waterfall.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在瀑布后面的洞穴内。",
		-- TODO: tw = "",
	},
});
local THESE_REPEATABLE_CHESTS_SPAWN_ALL_OVER_THE_MAP_F0921_DESCRIPTION = createLocalizationString({
	readable = "These repeatable chests spawn all over the map in Suramar.",
	constant = "THESE_REPEATABLE_CHESTS_SPAWN_ALL_OVER_THE_MAP_F0921_DESCRIPTION",
	export = true,
	text = {
		en = "These repeatable chests spawn all over the map in Suramar.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "这些可重复开启的宝箱会刷新在苏拉玛地图各处。",
		-- TODO: tw = "",
	},
});
local DOES_NOT_SHOW_ON_MINIMAP_MAY_REQUIRE_DYING_DESCRIPTION = createLocalizationString({
	readable = "Does not show on minimap. May require dying to resurrect on the other side of the magic...",
	constant = "DOES_NOT_SHOW_ON_MINIMAP_MAY_REQUIRE_DYING_DESCRIPTION",
	export = true,
	text = {
		en = "Does not show on minimap.\nMay require dying to resurrect on the other side of the magic barrier. However it may be possible to bounce or phase through the wall when approached from the very edge at different angles or speeds.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "不显示在小地图上。\n可能需要死亡并在魔法屏障的另一侧复活。不过，从屏障最边缘以不同角度或速度靠近时，也许可以弹跳或穿墙而过。",
		-- TODO: tw = "",
	},
});
local DOES_NOT_SHOW_ON_MINIMAP_DESCRIPTION = createLocalizationString({
	readable = "Does not show on minimap.",
	constant = "DOES_NOT_SHOW_ON_MINIMAP_DESCRIPTION",
	export = true,
	text = {
		en = "Does not show on minimap.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "不显示在小地图上。",
		-- TODO: tw = "",
	},
});
local LOCATED_IN_A_CAVE_70260_DESCRIPTION = createLocalizationString({
	readable = "Located in a cave (19.4, 19.4).",
	constant = "LOCATED_IN_A_CAVE_70260_DESCRIPTION",
	export = true,
	text = {
		en = "Located in a cave (19.4, 19.4).",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于一个洞穴内（19.4, 19.4）。",
		-- TODO: tw = "",
	},
});
local BOTTOM_FLOOR_OF_THE_LIGHTBREAKER_DESCRIPTION = createLocalizationString({
	readable = "Bottom floor of The Lightbreaker.",
	constant = "BOTTOM_FLOOR_OF_THE_LIGHTBREAKER_DESCRIPTION",
	export = true,
	text = {
		en = "Bottom floor of |cFFFFD700The Lightbreaker|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于|cFFFFD700圣光击碎者|r的最底层。",
		-- TODO: tw = "",
	},
});

maproot(BROKEN_ISLES, SURAMAR, {
	n(TREASURES, {
		o(251416, {	-- Ancient Mana Chunk
			questID = 42827,
			coord = { 26.4, 41.3, SURAMAR },
		}),
		o(254023, {	-- Arcane Power Unit
			-- sourceQuest = TODO,
			coord = { 35.6, 12.1, SURAMAR },
			groups = { i(140329) }	-- Infinite Stone (CI!)
		}),
		o(246254, {	-- Dusty Coffer
			questID = 40767,
			coord = { 52.7, 31.3, SURAMAR },
		}),
		o(254006, {	-- Enchanted Burial Urn
			-- sourceQuest = TODO,
			coord = { 44.8, 31.0, SURAMAR },
			groups = { i(140326) }	-- Enchanted Burial Urn (CI!)
		}),
		o(251953, {	-- Glimmering Treasure Chest
			coord = { 22.8, 36.2, SURAMAR },
		}),
		o(252822, {	-- Glimmering Treasure Chest
			questID = 43849,
			coord = { 42.5, 20.5, SURAMAR },
		}),
		o(252831, {	-- Glimmering Treasure Chest
			questID = 43856,
			description = INSIDE_A_CAVE_HIDDEN_BEHIND_THE_WATERFALL_DESCRIPTION,
			coords = {
				{ 42.3, 30.0, SURAMAR },
				{ 44.0, 31.9, SURAMAR },
			},
		}),
		o(252884, {	-- Glimmering Treasure Chest
			questID = 43876,
			coord = { 60.4, 68.5, SURAMAR },
		}),
		o(252451, {	-- Glimmering Treasure Chest
			coord = { 22.8, 36.2, SURAMAR },
		}),
		o(252832, {	-- Small Treasure Chest
			questID = 43857,
			coord = { 63.1, 49.1, SURAMAR },
		}),
		o(248407, {	-- Kel'danath's Manaflask
			-- sourceQuest = TODO,
			coord = { 21.4, 54.4, SURAMAR },
			groups = { i(136269) }	-- Kel'danath's Manaflask (CI!)
		}),
		o(254008, {	-- Kyrtos's Research Notes
			-- sourceQuest = TODO,
			coord = { 26.9, 70.7, SURAMAR },
			groups = { i(140327) }	-- Krytos's Research Notes (CI!)
		}),
		o(257291, {	-- Nightborne Treasure Chest
			description = THESE_REPEATABLE_CHESTS_SPAWN_ALL_OVER_THE_MAP_F0921_DESCRIPTION,
			maps = { SURAMAR },
		}),
		o(251052, {	-- Protected Treasure Chest
			description = DOES_NOT_SHOW_ON_MINIMAP_MAY_REQUIRE_DYING_DESCRIPTION,
			questID = 44179,
			coord = { 38.1, 42.5, 683 },
		}),
		o(258034, {	-- Protected Treasure Chest
			description = DOES_NOT_SHOW_ON_MINIMAP_DESCRIPTION,
			questID = 43416,
			coord = { 77.0, 61.9, 683 },
		}),
		o(252447, {	-- Shimmering Ancient Mana Cluster
			questID = 43744,
			coord = { 46.6, 26.0, SURAMAR },
		}),
		o(252448, {	-- Shimmering Ancient Mana Cluster
			questID = 43746,
			coord = { 42.0, 19.2, SURAMAR },
		}),
		o(252446, {	-- Shimmering Ancient Mana Cluster
			questID = 43743,
			coord = { 49.2, 17.0, 686 },
		}),
		o(252432, {	-- Shimmering Ancient Mana Cluster
			questID = 43741,
			coord = { 79.6, 72.9, SURAMAR },
		}),
		o(252450, {	-- Shimmering Ancient Mana Cluster
			questID = 43748,
			coord = { 29.7, 88.0, SURAMAR },
		}),
		o(252449, {	-- Shimmering Ancient Mana Cluster
			questID = 43747,
			coord = { 35.5, 32.4, 685 },
		}),
		o(251954, {	-- Small Treasure Chest
			groups = {
				i(141016),	-- Scroll of Town Portal: Faronaar
				i(141015),	-- Scroll of Town Portal: Kal'delar
				i(141017),	-- Scroll of Town Portal: Lian'tril
				i(141014),	-- Scroll of Town Portal: Sashj'tar
				i(141013),	-- Scroll of Town Portal: Shala'nir
			},
		}),
		o(252810, {	-- Small Treasure Chest
			questID = 43842,
			coord = { 23.4, 48.8, SURAMAR },
		}),
		o(252819, {	-- Small Treasure Chest
			questID = 43846,
			coord = { 16.6, 29.7, SURAMAR },
		}),
		o(252803, {	-- Small Treasure Chest
			questID = 43831,
			coords = {
				{ 26.0, 85.5, SURAMAR },
				{ 32.0, 62.5, SURAMAR },
			},
		}),
		o(252802, {	-- Small Treasure Chest
			questID = 43830,
			coord = { 38.1, 87.1, SURAMAR },
		}),
		o(252860, {	-- Small Treasure Chest
			questID = 43870,
			coord = { 42.6, 76.7, SURAMAR },
		}),
		o(246524, {	-- Small Treasure Chest
			questID = 40902,
			coord = { 40.5, 28.9, 682 },
			groups = { i(133760) },	-- Bloodstained Note
		}),
		o(252806, {	-- Small Treasure Chest
			questID = 43835,
			coord = { 54.6, 37.9, 682 },
		}),
		o(252820, {	-- Small Treasure Chest
			questID = 43847,
			coord = { 26.8, 17.0, SURAMAR },
		}),
		o(252828, {	-- Small Treasure Chest
			questID = 43853,
			coord = { 48.1, 34.0, SURAMAR },
		}),
		o(252829, {	-- Small Treasure Chest
			questID = 43854,
			coord = { 52.3, 29.9, SURAMAR },
		}),
		o(252830, {	-- Small Treasure Chest
			questID = 43855,
			coord = { 51.5, 38.6, SURAMAR },
		}),
		o(252834, {	-- Small Treasure Chest
			questID = 43859,
			coord = { 71.5, 49.8, SURAMAR },
		}),
		o(252836, {	-- Small Treasure Chest
			questID = 43861,
			coord = { 82.0, 57.5, SURAMAR },
			description = [[~L.IN_AN_UNDERWATER_CAVE_DESCRIPTION]],
		}),
		o(252835, {	-- Small Treasure Chest
			questID = 43860,
			coord = { 76.9, 61.5, SURAMAR },
		}),
		o(252876, {	-- Small Treasure Chest
			questID = 43871,
			coord = { 55.7, 54.8, SURAMAR },
		}),
		o(252840, {	-- Small Treasure Chest
			questID = 43865,
			coord = { 48.1, 73.2, SURAMAR },
		}),
		o(252839, {	-- Small Treasure Chest
			questID = 43864,
			coord = { 50.0, 84.9, SURAMAR },
		}),
		o(252841, {	-- Small Treasure Chest
			questID = 43866,
			coord = { 48.3, 82.6, SURAMAR },
		}),
		o(252850, {	-- Small Treasure Chest
			questID = 43869,
			coord = { 44.4, 75.9, SURAMAR },
		}),
		o(252813, {	-- Small Treasure Chest
			description = LOCATED_IN_A_CAVE_70260_DESCRIPTION,
			questID = 43845,
			coords = {
				{ 19.8, 16.0, SURAMAR },	-- Object
				{ 19.4, 19.4, SURAMAR },	-- Cave Entrance
			},
		}),
		o(252807, {	-- Small Treasure Chest
			questID = 43838,
			coord = { 38.6, 54.2, 684 },
		}),
		o(252808, {	-- Small Treasure Chest
			questID = 43839,
			coord = { 48.6, 42.6, 685 },
		}),
		o(252842, {	-- Treasure Chest
			questID = 43867,
			coord = { 48.9, 73.8, SURAMAR },
		}),
		o(252812, {	-- Treasure Chest
			questID = 43844,
			coord = { 17.3, 54.6, SURAMAR },
		}),
		o(252805, {	-- Treasure Chest
			questID = 43834,
			coord = { 32.3, 77.1, SURAMAR },
			description = BOTTOM_FLOOR_OF_THE_LIGHTBREAKER_DESCRIPTION,
		}),
		o(252821, {	-- Treasure Chest
			questID = 43848,
			coord = { 29.3, 16.2, SURAMAR },
		}),
		o(252824, {	-- Treasure Chest
			questID = 43850,
			coord = { 44.3, 22.9, SURAMAR },
		}),
		o(252837, {	-- Treasure Chest
			questID = 43862,
			coord = { 84.0, 57.6, SURAMAR },
		}),
		o(252838, {	-- Treasure Chest
			questID = 43863,
			coord = { 83.1, 69.3, SURAMAR },
		}),
		o(252833, {	-- Treasure Chest
			questID = 43858,
			coord = { 67.3, 55.1, SURAMAR },
		}),
		o(252880, {	-- Treasure Chest
			questID = 43872,
			coord = { 61.3, 55.5, SURAMAR },
		}),
		o(252883, {	-- Treasure Chest
			questID = 43875,
			coord = { 54.3, 60.3, SURAMAR },
		}),
		o(252882, {	-- Treasure Chest
			questID = 43874,
			coord = { 57.7, 62.0, SURAMAR },
		}),
		o(252881, {	-- Treasure Chest
			questID = 43873,
			coord = { 57.3, 60.4, SURAMAR },
		}),
		o(257545, {	-- Treasure Chest
			questID = 44324,
			coord = { 48.6, 71.6, SURAMAR },
		}),
		o(257393, {	-- Treasure Chest
			questID = 44323,
			coord = { 48.6, 72.2, SURAMAR },
		}),
		o(257546, {	-- Treasure Chest
			questID = 44325,
			coord = { 50.1, 80.6, SURAMAR },
		}),
		o(252844, {	-- Treasure Chest
			questID = 43868,
			coord = { 51.9, 82.2, SURAMAR },
		}),
		o(251746, {	-- Treasure Chest
			questID = 43143,
			coord = { 22.9, 36.2, SURAMAR },
		}),
		o(252809, {	-- Treasure Chest
			questID = 43840,
			coord = { 58.4, 70.6, 685 },	-- Shattered Locus
		}),
		o(254009, {	-- Volatile Leyline Crystal
			-- sourceQuest = TODO,
			coord = { 35.5, 52.7, 684 },
			groups = { i(140328) }	-- Volatile Leyline Crystal (CI!)
		}),
		o(245941, {	-- Warp Cache
			questID = 40692,
			coord = { 58.6, 33.8, SURAMAR },
		}),
	}),
});
