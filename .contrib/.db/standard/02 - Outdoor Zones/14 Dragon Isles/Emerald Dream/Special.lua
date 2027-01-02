---------------------------------------------------
--          Z O N E S        M O D U L E         --
---------------------------------------------------

-- Descriptions used by this file.
local FOLLOW_COORDS_ATTACHED_TO_STEPS_TO_OBTAIN_WARGLAIVE_DESCRIPTION = createLocalizationString({
	readable = "Follow coords attached to steps to obtain warglaive.",
	constant = "FOLLOW_COORDS_ATTACHED_TO_STEPS_TO_OBTAIN_WARGLAIVE_DESCRIPTION",
	export = true,
	text = {
		en = "Follow coords attached to steps to obtain warglaive.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "按照各步骤附带的坐标前进以获取战刃。",
		-- TODO: tw = "",
	},
});
local THIS_IS_CRAFTED_USING_SOMNOWL_FEATHER_STRAND_AND_DESCRIPTION = createLocalizationString({
	readable = "This is crafted using Somnowl Feather Strand and a Quality 3 Runed Writhebark. To creat...",
	constant = "THIS_IS_CRAFTED_USING_SOMNOWL_FEATHER_STRAND_AND_DESCRIPTION",
	export = true,
	text = {
		en = "This is crafted using Somnowl Feather Strand and a Quality 3 Runed Writhebark.\n\nTo create the Somnowl Feather Strand, you will need to collect 5 x Soft Somnowl Feathers and bind them together using a Silken Thread (Auction House Vendor Item).\n\nTo collect the Soft Somnowl Feathers you will need to find Somnowls in the Emerald Dream sub-zone and cast Hibernate on them.\nOnce they are sleeping you can click on them to channel a short cast of Carefully Pilfering Feathers to pluck a feather.\nAfter you gather a feather, the Somnowl will get the debuff Recently Plucked, which prevents you from plucking the same Somnowl again within the next 5 minutes.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "此物品使用眠枭羽毛串和3星符文歪扭树皮制作。\n\n要制作眠枭羽毛串，你需要收集5根柔软的眠枭羽毛，并用丝线（拍卖行商人出售的物品）将它们捆在一起。\n\n要收集柔软的眠枭羽毛，你需要在翡翠梦境子区域找到眠枭并对其施放休眠。\n待它们睡着后，你可以点击它们，引导一个短暂的“小心偷取羽毛”来拔下一根羽毛。\n集齐一根羽毛后，眠枭会获得“刚被拔毛”的减益效果，使你在接下来的5分钟内无法再次从同一只眠枭身上拔毛。",
		-- TODO: tw = "",
	},
});
local GO_TO_FOLLOWING_COORDINATE_TO_FILL_THE_VIAL_DESCRIPTION = createLocalizationString({
	readable = "Go to following coordinate to fill the vial.",
	constant = "GO_TO_FOLLOWING_COORDINATE_TO_FILL_THE_VIAL_DESCRIPTION",
	export = true,
	text = {
		en = "Go to following coordinate to fill the vial.",
		-- TODO: de = "",
		-- TODO: es = "",
		-- TODO: mx = "",
		-- TODO: fr = "",
		-- TODO: it = "",
		-- TODO: ko = "",
		-- TODO: pt = "",
		-- TODO: ru = "",
		cn = "前往以下坐标以装满小瓶。",
		-- TODO: tw = "",
	},
});

maproot(DRAGON_ISLES, EMERALD_DREAM, {
	timeline = { ADDED_10_2_0 },
	groups = {
		n(SPECIAL, {
			i(209860),	-- Thorn-Laden Heart @ 34.5, 63.2, EMERALD_DREAM [hunter only] from Envoy of Winter
			i(209861),	-- Thorn-Laden Heart @ 37.8, 46.7, EMERALD_DREAM [hunter only] from fire kitty/Keen-eyed Cian?
			i(209862),	-- Thorn-Laden Heart @ 40.2, 71.9, EMERALD_DREAM [hunter only] from some bear (Moragh included) that was on path to rare
			-- required for n: 140044 (Athainne) which should spawn in Drustvar (but wasn't up for me here)
			-- need to press "Present the thorn-laden beast heart to Athainne.", she will give instead
			-- i(209863),	-- Moontouched Thorns
			-- i(209864),	-- Moontouched Thorns
			-- i(209865),	-- Moontouched Thorns
			-- which is need to give n: 141894 (Ulfar) @ 45.2, 45.8 in Drustvar -> "I have seen some animals that look like they are part plant. Can you tell me about them?" ->
			-- "Athainne has blessed some thorns I found in a beast's heart." and he will give you knife instead
			-- i(209866),	-- Thornspeaker Ritual Knife need to be used on Argyr (crs: 210984, 210985, 210986) @ 44.0, 64.0, EMERALD_DREAM to summon tammable beast
			-- i(209867),	-- Thornspeaker Ritual Knife need to be used on Liliuna (crs: 210981, 210982, 210983) @ 57.0, 49.0, EMERALD_DREAM to summon tammable beast
			-- i(209868),	-- Thornspeaker Ritual Knife need to be used on Astera (crs: 210988, 210989, 210990) @ 36.0, 61.0, EMERALD_DREAM to summon tammable beast
			--
			header(HEADERS.Item, 210961, bubbleDownSelf({ classes = { DEMONHUNTER }}, {	-- Alara'shinu
				description = FOLLOW_COORDS_ATTACHED_TO_STEPS_TO_OBTAIN_WARGLAIVE_DESCRIPTION,
				groups = {
					n(213029, {	-- Landeron Felfury
						name = "Step 1. Talk to this npc.",
						questID = 78606,
						coord = { 50.5, 61.0, EMERALD_DREAM },
					}),
					n(213114, {	-- Memory of Landeron Felfury
						name = "Step 2. Watch RP located in cave at Broken Shore.",
						questID = 78622,
						sourceQuest = 78606,
						coord = { 71.6, 41.5, BROKEN_SHORE },
					}),
					n(213186, {	-- Memory of Landeron Felfury
						name = "Step 3. Watch RP located in Temple of Elune in Val'sharah.",
						questID = 78623,
						sourceQuest = 78622,
						coord = { 51.2, 56.8, VALSHARAH },
					}),
					n(213308, {	-- Warglaive
						name = "Step 4. Wait when deer bring warglaive and interact with it.",
						questID = 78677,
						sourceQuest = 78623,
						coord = { 51.1, 57.1, VALSHARAH },
					}),
					n(213381, {	-- Warglaive
						name = "Step 5. Interact with warglaive again and loot Alara'shinu.",
						questID = 78678,
						sourceQuest = 78677,
						coord = { 51.1, 57.1, VALSHARAH },
						groups = {
							i(210961),	-- Alara'shinu
						},
					}),
				},
			})),
			header(HEADERS.Item, 210535, {	-- Mark of the Slumbering Somnowl
				description = THIS_IS_CRAFTED_USING_SOMNOWL_FEATHER_STRAND_AND_DESCRIPTION,
				groups = {
					i(210565, {	-- Soft Somnowl Feather
					}),
					i(210566, {	-- Somnowl Feather Strand
						cost = {
							{ "i", 210565, 5 },	-- 5x Soft Somnowl Feather
							{ "i", 4291, 1 },	-- 1x Silken Thread
						},
					}),
					i(210535, {	-- Mark of the Slumbering Somnowl (CI!)
						cost = {
							{ "i", 210566, 1 },	-- 1x Somnowl Feather Strand
							{ "i", 194864, 1 },	-- 1x Runed Writhebark
						},
					}),
				},
			}),
			header(HEADERS.Item, 210728, bubbleDownSelf({ classes = { DRUID }}, {	-- Moon-Blessed Claw
				o(412995, {	-- Small Box of Vials
					coord = { 54.9, 25.4, EMERALD_DREAM },
					groups = {
						i(210991, {	-- Small Box of Vials
							i(210840),	-- Empty Vial "B"
							i(210839),	-- Empty Vial "D"
							i(210836),	-- Empty Vial "E"
							i(210835),	-- Empty Vial "K"
							i(210838),	-- Empty Vial "N"
							i(210837),	-- Empty Vial "O"
						}),
					},
				}),
				i(210880, {	-- Filled Vial "B"
					description = GO_TO_FOLLOWING_COORDINATE_TO_FILL_THE_VIAL_DESCRIPTION,
					provider = { "i", 210840 },	-- Empty Vial "B"
					coord = { 45.0, 68.3, VALSHARAH },
				}),
				i(210879, {	-- Filled Vial "D"
					description = GO_TO_FOLLOWING_COORDINATE_TO_FILL_THE_VIAL_DESCRIPTION,
					provider = { "i", 210839 },	-- Empty Vial "D"
					coord = { 29.5, 24.4, DRAENOR_SHADOWMOON_VALLEY },
				}),
				i(210875, {	-- Filled Vial "E"
					description = GO_TO_FOLLOWING_COORDINATE_TO_FILL_THE_VIAL_DESCRIPTION,
					provider = { "i", 210836 },	-- Empty Vial "E"
					coord = { 49.2, 33.3, DUSKWOOD },
				}),
				i(210874, {	-- Filled Vial "K"
					description = GO_TO_FOLLOWING_COORDINATE_TO_FILL_THE_VIAL_DESCRIPTION,
					provider = { "i", 210835 },	-- Empty Vial "K"
					coord = { 67.4, 61.1, MOONGLADE },
				}),
				i(210877, {	-- Filled Vial "N"
					description = GO_TO_FOLLOWING_COORDINATE_TO_FILL_THE_VIAL_DESCRIPTION,
					provider = { "i", 210838 },	-- Empty Vial "N"
					coord = { 29.4, 55.7, DRAGONBLIGHT },
				}),
				i(210876, {	-- Filled Vial "O"
					description = GO_TO_FOLLOWING_COORDINATE_TO_FILL_THE_VIAL_DESCRIPTION,
					provider = { "i", 210837 },	-- Empty Vial "O"
					coord = { 80.3, 65.1, ZANGARMARSH },
				}),
				i(210977, {	-- Coalesced Moonlight
					cost = {
						{ "i", 210874, 1 },	-- 1x Filled Vial
						{ "i", 210875, 1 },	-- 1x Filled Vial
						{ "i", 210876, 1 },	-- 1x Filled Vial
						{ "i", 210877, 1 },	-- 1x Filled Vial
						{ "i", 210879, 1 },	-- 1x Filled Vial
						{ "i", 210880, 1 },	-- 1x Filled Vial
					},
					providers = {
						{ "i", 210880 },	-- Filled Vial "B"
						{ "i", 210879 },	-- Filled Vial "D"
						{ "i", 210875 },	-- Filled Vial "E"
						{ "i", 210874 },	-- Filled Vial "K"
						{ "i", 210877 },	-- Filled Vial "N"
						{ "i", 210876 },	-- Filled Vial "O"
					},
				}),
				o(412950, {	-- Moon-Blessed Claw
					provider = { "i", 210977 },	-- Coalesced Moonlight
					coord = { 41.74, 67.0, EMERALD_DREAM },
					questID = 78526,
					groups = {
						i(210728),	-- Moon-Blessed Claw (CI!)
					},
				}),
			})),
			i(210669, {	-- Mark of the Evergreen Dreamsaber (CI!)
				provider = { "i", 210755 },	-- Silent Mark of the Dreamsaber
				crs = { 206551 },	-- Dreamsaber
				coord = {72.3, 49.1, EMERALD_DREAM},
			}),
			i(210738, {	-- Mark of the Loamy Umbraclaw (CI!)
				provider = { "i", 210766 },	-- Silent Mark of the Umbraclaw
				crs = { 211342 },	-- Angered Umbraclaw
				coord = {47.5, 44.0, EMERALD_DREAM},
			}),
			i(210731, {	-- Mark of the Lush Dreamstag (CI!)
				provider = { "i", 210767 },	-- Silent Mark of the Dreamstag
				crs = { 210894 },	-- Flathoof Dreamstag
				coord = {46.5, 48.4, EMERALD_DREAM},
			}),
			i(210684, {	-- Mark of the Thriving Dreamtalon (CI!)
				provider = { "i", 210764 },	-- Silent Mark of the Dreamtalon
				crs = { 210892 },	-- Striped Dreamtalon
				coord = {52.5, 47.0, EMERALD_DREAM},
			}),
			i(210753, {	-- Scale of the Prismatic Whiskerfish (CI!)
				provider = { "i", 210784 },	-- Xena, the Whimsical Whiskerfish
			}),
		}),
	},
});

root(ROOTS.HiddenQuestTriggers, expansion(EXPANSION.DF, {
	m(DRAGON_ISLES, {
		m(EMERALD_DREAM, {
			n(SPECIAL, {
				timeline = { ADDED_10_2_0 },
				groups = {
					q(78660),	-- server side script for deer that bring warglaive (spellID 427482) (I miss npcID .-.)
				},
			}),
		}),
	}),
}));
