---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local OBTAINED_FROM_THE_12TH_ARCANE_CHEST_YOU_OPEN_DESCRIPTION = createLocalizationString({
	readable = "Obtained from the 12th Arcane Chest you open.",
	constant = "OBTAINED_FROM_THE_12TH_ARCANE_CHEST_YOU_OPEN_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from the 12th |cFFFFD700Arcane Chest|r you open.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "从你打开的第 12 个|cFFFFD700奥术宝箱|r中获得。",
		-- TODO: tw = "",
	},
});
local OBTAINED_FROM_LOOTING_ALL_ARCANE_CHESTS_DESCRIPTION = createLocalizationString({
	readable = "Obtained from looting all 20 Arcane Chests.",
	constant = "OBTAINED_FROM_LOOTING_ALL_ARCANE_CHESTS_DESCRIPTION",
	export = true,
	text = {
		en = "Obtained from looting all 20 |cFFFFD700Arcane Chests|r.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "拾取全部 20 个|cFFFFD700奥术宝箱|r后获得。",
		-- TODO: tw = "",
	},
});
local AT_THE_BACK_OF_A_CAVE_DESCRIPTION = createLocalizationString({
	readable = "At the back of a cave.",
	constant = "AT_THE_BACK_OF_A_CAVE_DESCRIPTION",
	export = true,
	text = {
		en = "At the back of a cave.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "在洞穴深处。",
		-- TODO: tw = "",
	},
});
local USE_A_GOBLIN_GLIDER_DEEPCORAL_POD_OR_FLY_DESCRIPTION = createLocalizationString({
	readable = "Use a Goblin Glider, Deepcoral Pod, or fly on top of the rocks.",
	constant = "USE_A_GOBLIN_GLIDER_DEEPCORAL_POD_OR_FLY_DESCRIPTION",
	export = true,
	text = {
		en = "Use a |cFFFFD700Goblin Glider|r, |cFFFFD700Deepcoral Pod|r, or fly on top of the rocks.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用|cFFFFD700地精滑翔器|r、|cFFFFD700深珊瑚荚|r，或飞到岩石顶端。",
		-- TODO: tw = "",
	},
});
local AT_THE_VERY_TOP_OF_THE_MOUNTAIN_FLYING_DESCRIPTION = createLocalizationString({
	readable = "At the very top of the mountain. Flying is recommended, but it's possible with a Deepco...",
	constant = "AT_THE_VERY_TOP_OF_THE_MOUNTAIN_FLYING_DESCRIPTION",
	export = true,
	text = {
		en = "At the very top of the mountain. Flying is recommended, but it's possible with a |cFFFFD700Deepcoral Pod|r, but very tricky.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "位于山的最顶端。建议飞行前往；使用|cFFFFD700深珊瑚荚|r也能上去，但非常困难。",
		-- TODO: tw = "",
	},
});
local MATCH_RED_RUNES_DESCRIPTION = createLocalizationString({
	readable = "Match 3 Red runes.",
	constant = "MATCH_RED_RUNES_DESCRIPTION",
	export = true,
	text = {
		en = "Match 3 Red runes.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "匹配 3 个红色符文。",
		-- TODO: tw = "",
	},
});
local MATCH_CYAN_RUNES_DESCRIPTION = createLocalizationString({
	readable = "Match 4 Cyan runes.",
	constant = "MATCH_CYAN_RUNES_DESCRIPTION",
	export = true,
	text = {
		en = "Match 4 Cyan runes.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "匹配 4 个青色符文。",
		-- TODO: tw = "",
	},
});
local USE_A_DEEPCORAL_POD_OR_FLY_TO_GET_DESCRIPTION = createLocalizationString({
	readable = "Use a Deepcoral Pod or fly to get on the roof.",
	constant = "USE_A_DEEPCORAL_POD_OR_FLY_TO_GET_DESCRIPTION",
	export = true,
	text = {
		en = "Use a |cFFFFD700Deepcoral Pod|r or fly to get on the roof.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "使用|cFFFFD700深珊瑚荚|r或飞行到屋顶上。",
		-- TODO: tw = "",
	},
});

maproot(NAZJATAR, {
	timeline = { ADDED_8_2_0 },
	groups = {
		n(TREASURES, {
			o_repeated({	-- Arcane Chest
				sourceQuests = {
					56156,	-- A Tempered Blade (A)
					55500,	-- Save a Friend (H)
				},
				groups = {
					-- Drops
					i(170198, {	-- Eternal Palace Dining Set (TOY!)
						description = OBTAINED_FROM_THE_12TH_ARCANE_CHEST_YOU_OPEN_DESCRIPTION,
					}),
					i(168824, {	-- Ocean Simulator (TOY!)
						description = OBTAINED_FROM_LOOTING_ALL_ARCANE_CHESTS_DESCRIPTION,
					}),
					i(169215),	-- Silver Knife (A)
					i(169216),	-- Silver Knife (H)
					-- Objects
					o(326394, {	-- Arcane Chest
						questID = 55954,
						coord = { 34.5, 40.4, NAZJATAR },
					}),
					o(326402, {	-- Arcane Chest
						questID = 55945,
						coord = { 52.8, 49.8, NAZJATAR },
					}),
					o(326403, {	-- Arcane Chest
						questID = 55949,
						coord = { 49.6, 64.5, NAZJATAR },
					}),
					o(326404, {	-- Arcane Chest
						questID = 55951,
						coord = { 48.5, 87.4, NAZJATAR },
					}),
					o(326405, {	-- Arcane Chest
						questID = 55938,
						coord = { 85.3, 38.6, NAZJATAR },
					}),
					o(326406, {	-- Arcane Chest
						questID = 55948,
						coord = { 43.4, 58.2, NAZJATAR },
					}),
					o(326407, {	-- Arcane Chest
						questID = 55957,
						coord = { 37.9, 60.5, NAZJATAR },
					}),
					o(326408, {	-- Arcane Chest
						questID = 55941,
						coord = { 73.2, 35.8, NAZJATAR },
					}),
					o(326409, {	-- Arcane Chest
						questID = 55942,
						coord = { 79.5, 27.2, NAZJATAR },
					}),
					o(326410, {	-- Arcane Chest
						questID = 55939,
						coord = { 80.4, 29.8, NAZJATAR },
					}),
					o(326411, {	-- Arcane Chest
						questID = 55947,
						coord = { 44.7, 48.9, NAZJATAR },
					}),
					o(326412, {	-- Arcane Chest
						questID = 55946,
						coord = { 58.0, 35.0, NAZJATAR },
						description = [[~L.IN_AN_UNDERWATER_CAVE_DESCRIPTION]],
					}),
					o(326413, {	-- Arcane Chest
						questID = 55952,
						coords = {
							{ 37.4, 42.8, NAZJATAR },	-- cave
							{ 34.6, 43.6, NAZJATAR },	-- treasure
						},
						description = AT_THE_BACK_OF_A_CAVE_DESCRIPTION,
					}),
					o(326414, {	-- Arcane Chest
						questID = 55940,
						coord = { 74.8, 53.2, NAZJATAR },
					}),
					o(326415, {	-- Arcane Chest
						questID = 55953,
						coord = { 26.0, 32.4, NAZJATAR },
					}),
					o(326416, {	-- Arcane Chest
						questID = 55956,
						coord = { 39.8, 49.2, NAZJATAR },
					}),
					o(326417, {	-- Arcane Chest
						questID = 55955,
						coord = { 50.6, 50.0, NAZJATAR },
					}),
					o(326401, {	-- Arcane Chest
						questID = 55950,
						coord = { 38.7, 74.4, NAZJATAR },
						description = USE_A_GOBLIN_GLIDER_DEEPCORAL_POD_OR_FLY_DESCRIPTION,
					}),
					o(326418, {	-- Arcane Chest
						questID = 55943,
						coord = { 64.3, 33.3, NAZJATAR },
					}),
					o(326419, {	-- Arcane Chest
						questID = 55944,
						coord = { 56.3, 33.8, NAZJATAR },
						description = AT_THE_VERY_TOP_OF_THE_MOUNTAIN_FLYING_DESCRIPTION
					}),
				},
			}),
			o_repeated({	-- Glowing Arcane Trunk
				sourceQuests = {
					56156,	-- A Tempered Blade (A)
					55500,	-- Save a Friend (H)
				},
				groups = {
					-- Drops
					i(170489),	-- Mardivas's Handmade Handbag
					i(170475),	-- Mardivas's Retention Dimension Invention
					i(170068),	-- Mardivas's Magnificent Desalinating Pouch
					i(169763, {	-- Mardivas's Magnificent Desalinating Pouch
						cost = { { "i", 170068, 1 } },	-- 1x Mardivas's Magnificent Desalinating Pouch
					}),
					i(170477),	-- Mardivas's Universally Lauded Tote
					i(169215),	-- Silver Knife (A)
					i(169216),	-- Silver Knife (H)
					-- Objects
					o(326395, {	-- Glowing Arcane Trunk
						questID = 55959,
						coord = { 37.9, 6.4, NAZJATAR },
					}),
					o(326396, {	-- Glowing Arcane Trunk
						questID = 55963,
						coord = { 43.8, 16.5, NAZJATAR },
					}),
					o(326397, {	-- Glowing Arcane Trunk
						questID = 56912,
						coord = { 24.8, 35.2, NAZJATAR },
					}),
					o(326398, {	-- Glowing Arcane Trunk
						questID = 55961,
						coord = { 55.7, 14.5, NAZJATAR },
						description = MATCH_RED_RUNES_DESCRIPTION,
					}),
					o(326399, {	-- Glowing Arcane Trunk
						questID = 55958,
						coord = { 61.4, 22.9, NAZJATAR },
					}),
					o(326400, {	-- Glowing Arcane Trunk
						questID = 55962,
						coord = { 64.1, 28.6, NAZJATAR },
					}),
					o(329783, {	-- Glowing Arcane Trunk
						questID = 55960,
						coord = { 37.2, 19.2, NAZJATAR },
						description = MATCH_CYAN_RUNES_DESCRIPTION,
					}),
					o(332220, {	-- Glowing Arcane Trunk
						questID = 56547,
						coord = { 80.5, 31.9, NAZJATAR },
						description = USE_A_DEEPCORAL_POD_OR_FLY_TO_GET_DESCRIPTION,
					}),
				},
			}),
			o(322413, {	-- Glimmering Chest
				cost = { { "i", 167077, 1 } },	-- Scrying Stone
				-- Symlink in other Zone Drops instead of Sourcing again
				sym = {{"select","itemID",
					168161,	-- Molted Shell
					170189,	-- Blind Eye
					170081,	-- Abyssal Conch (A)
					170079,	-- Abyssal Conch (H)
					169945,	-- Naga Deployment Orders
					170472,	-- Encrusted Coin
					170191,	-- Skeletal Hand
					170177,	-- Exposed Fish
					170170,	-- Fermented Deviate Fish
					170186,	-- Abyss Pearl
					170192,	-- Mudwrap
					170194,	-- Storm Totem
					170178,	-- Alpha Fin
					169478,	-- Benthic Bracers
					169480,	-- Benthic Chestguard
					169481,	-- Benthic Cloak
					169485,	-- Benthic Gauntlets
					169477,	-- Benthic Girdle
					169479,	-- Benthic Helm
					169482,	-- Benthic Leggings
					169484,	-- Benthic Spaulders
					169483,	-- Benthic Treads
				}},
				groups = {
					i(169351),	-- Sandclaw Nestseeker (PET!)
				},
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.BFA, {
	m(NAZJATAR, {
		timeline = { ADDED_8_2_0 },
		groups = {
			n(TREASURES, {
				q(57055),	-- Last Glowing Arcane Trunk or by using the rewarded item 'Mardivas's Universally Lauded Tote' (ID: 170477)
				q(56897),	-- Upon looting Naga Deployment Orders (170085) from the Scrying treasure
				q(56974),	-- Triggers when receiving "Mardivas's Handemade Handbag" (itemID 170489) from a Glowing Arcane Trunk
				q(56975),	-- Triggers when receiving "Mardivas's Retention Dimension Invention (itemID 170475) from a Glowing Arcane Trunk
				q(56976),	-- Triggers when receiving "Mardivas's Magnificent Desalinating Pouch (itemID 170068) from a Glowing Arcane Trunk
				q(56977),	-- Triggers when receiving "Mardivas's Universally Lauded Tote" (itemID 170477) from a Glowing Arcane Trunk
			}),
		},
	}),
}))
